// SPDX-License-Identifier: AGPL-3.0
pragma solidity 0.8.18;

interface IOracle {
    function aprAfterDebtChange(address _strategy, int256 _delta)
        external
        view
        returns (uint256);
}

interface PotLike {
    function dsr() external view returns (uint256);
}

/**
 *  @title Savings Dai APR Oracle
 *  @author Yearn.finance
 *  @dev Contract to get the current DSR compatible with the APR
 *  Oracle
 *
 *  NOTE: All values are just at the specific time called and subject
 *  to change.
 */
contract SavingsDaiAprOracle is IOracle {
    address constant SDAI = 0x83F20F44975D03b1b09e64809B757c47f942BEeA;
    address constant POT = 0x197E90f9FAD81970bA7976f33CbD77088E5D7cf7;
    uint256 constant SECONDS_PER_YEAR = 365 * 24 * 60 * 60;
    uint256 constant ONE_RAY = 1e27;
    uint256 constant ONE_WAD_TO_RAY = 1e9;

    // Copied from https://github.com/makerdao/dss/blob/3f30552a586264b32ebdb5bac94ba67020282e53/src/pot.sol#L85
    function rpow(uint x, uint n, uint base) internal pure returns (uint z) {
        assembly {
            switch x case 0 {switch n case 0 {z := base} default {z := 0}}
            default {
                switch mod(n, 2) case 0 { z := base } default { z := x }
                let half := div(base, 2)  // for rounding.
                for { n := div(n, 2) } n { n := div(n,2) } {
                    let xx := mul(x, x)
                    if iszero(eq(div(xx, x), x)) { revert(0,0) }
                    let xxRound := add(xx, half)
                    if lt(xxRound, xx) { revert(0,0) }
                    x := div(xxRound, base)
                    if mod(n,2) {
                        let zx := mul(z, x)
                        if and(iszero(iszero(x)), iszero(eq(div(zx, x), z))) { revert(0,0) }
                        let zxRound := add(zx, half)
                        if lt(zxRound, zx) { revert(0,0) }
                        z := div(zxRound, base)
                    }
                }
            }
        }
    }

    function aprAfterDebtChange(address _strategy, int256)
        external
        view
        returns (uint256 _apr)
    {
        require(_strategy == SDAI, "not sdai");
        uint256 dsr = PotLike(POT).dsr();

        return
            (rpow(dsr, SECONDS_PER_YEAR, ONE_RAY) - ONE_RAY) / ONE_WAD_TO_RAY;
    }
}