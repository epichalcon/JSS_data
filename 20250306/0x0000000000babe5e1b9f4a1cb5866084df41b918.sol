// SPDX-License-Identifier: AGPL-3.0-only
pragma solidity ^0.8.19;

/// @notice NANI LP ZAP VIA SWAP & ADD
contract NANI_LP_ZAP {
    address constant NANI = 0x00000000000007C8612bA63Df8DdEfD9E6077c97;
    address constant WETH = 0xC02aaA39b223FE8D0A0e5C4F27eAD9083C756Cc2;
    address constant LP = 0x58Cf91C080F7052f6dA209BF605D6Cf1cefD65F3;
    address constant POS_MNGR = 0xC36442b4a4522E871399CD717aBDD847Ab11FE88;

    uint160 constant MAX_SQRT_RATIO_MINUS_ONE = 1461446703485210103287273052203988822378723970341;
    int24 constant MIN_TICK = -887220;
    int24 constant MAX_TICK = -MIN_TICK;

    error TransferFailed();
    error InsufficientOut();

    constructor() payable {
        IERC20(NANI).approve(POS_MNGR, type(uint256).max);
        IERC20(WETH).approve(POS_MNGR, type(uint256).max);
    }

    function contribute(address to, uint256 minNaniOut) public payable returns (uint256 tokenId) {
        unchecked {
            // Convert all ETH to WETH initially.
            assembly ("memory-safe") {
                pop(call(gas(), WETH, callvalue(), codesize(), 0x00, codesize(), 0x00))
            }

            // Use 45% for swap instead of 50% to leave buffer for price impact:
            uint256 swapAmount = (msg.value * 45) / 100;
            uint256 remainingWETH = msg.value - swapAmount;

            // Swap halfish ETH for at least `minNaniOut` NANI.
            (int256 naniReceived,) = ISwap(LP).swap(
                address(this), false, int256(swapAmount), MAX_SQRT_RATIO_MINUS_ONE, ""
            );

            // Verify we received at least `minNaniOut`.
            uint256 naniAmount = uint256(-naniReceived);
            if (naniAmount < minNaniOut) revert InsufficientOut();

            // Get current tick for position range.
            (, int24 currentTick,,,,,) = IUniswapV3Pool(LP).slot0();

            // Create LP position with received NANI and remaining WETH:
            INonfungiblePositionManager.MintParams memory params = INonfungiblePositionManager
                .MintParams({
                token0: NANI,
                token1: WETH,
                fee: 3000,
                tickLower: (currentTick - 600) / 60 * 60,
                tickUpper: (currentTick + 600) / 60 * 60,
                amount0Desired: naniAmount,
                amount1Desired: remainingWETH,
                amount0Min: 0,
                amount1Min: 0,
                recipient: to,
                deadline: block.timestamp
            });

            (tokenId,,,) = INonfungiblePositionManager(POS_MNGR).mint(params);

            // Return any excess NANI or WETH (recycle `remainingWETH` for optimization):
            if ((remainingWETH = _balanceOfThis(NANI)) != 0) _transferToken(NANI, remainingWETH);
            if ((remainingWETH = _balanceOfThis(WETH)) != 0) _transferToken(WETH, remainingWETH);
        }
    }

    function contributeFullRange(address to, uint256 minNaniOut)
        public
        payable
        returns (uint256 tokenId)
    {
        unchecked {
            // Convert all ETH to WETH initially.
            assembly ("memory-safe") {
                pop(call(gas(), WETH, callvalue(), codesize(), 0x00, codesize(), 0x00))
            }

            // Use 45% for swap instead of 50% to leave buffer for price impact:
            uint256 swapAmount = (msg.value * 45) / 100;
            uint256 remainingWETH = msg.value - swapAmount;

            // Swap halfish ETH for at least `minNaniOut` NANI.
            (int256 naniReceived,) = ISwap(LP).swap(
                address(this), false, int256(swapAmount), MAX_SQRT_RATIO_MINUS_ONE, ""
            );

            // Verify we received at least `minNaniOut`.
            uint256 naniAmount = uint256(-naniReceived);
            if (naniAmount < minNaniOut) revert InsufficientOut();

            // Create LP position with received NANI and remaining WETH:
            INonfungiblePositionManager.MintParams memory params = INonfungiblePositionManager
                .MintParams({
                token0: NANI,
                token1: WETH,
                fee: 3000,
                tickLower: MIN_TICK,
                tickUpper: MAX_TICK,
                amount0Desired: naniAmount,
                amount1Desired: remainingWETH,
                amount0Min: 0,
                amount1Min: 0,
                recipient: to,
                deadline: block.timestamp
            });

            (tokenId,,,) = INonfungiblePositionManager(POS_MNGR).mint(params);

            // Return any excess NANI or WETH (recycle `remainingWETH` for optimization):
            if ((remainingWETH = _balanceOfThis(NANI)) != 0) _transferToken(NANI, remainingWETH);
            if ((remainingWETH = _balanceOfThis(WETH)) != 0) _transferToken(WETH, remainingWETH);
        }
    }

    fallback() external payable {
        assembly ("memory-safe") {
            let amount1Delta := calldataload(0x24)
            mstore(0x00, 0xa9059cbb000000000000000000000000)
            mstore(0x14, LP)
            mstore(0x34, amount1Delta)
            pop(call(gas(), WETH, 0, 0x10, 0x44, codesize(), 0x00))
        }
    }

    receive() external payable {
        contributeFullRange(msg.sender, 0);
    }

    function _balanceOfThis(address token) internal view returns (uint256 amount) {
        assembly ("memory-safe") {
            mstore(0x14, address())
            mstore(0x00, 0x70a08231000000000000000000000000)
            amount :=
                mul(
                    mload(0x20),
                    and(gt(returndatasize(), 0x1f), staticcall(gas(), token, 0x10, 0x24, 0x20, 0x20))
                )
        }
    }

    function _transferToken(address token, uint256 amount) internal {
        assembly ("memory-safe") {
            mstore(0x14, caller())
            mstore(0x34, amount)
            mstore(0x00, 0xa9059cbb000000000000000000000000)
            let success := call(gas(), token, 0, 0x10, 0x44, 0x00, 0x20)
            if iszero(and(eq(mload(0x00), 1), success)) {
                if iszero(lt(or(iszero(extcodesize(token)), returndatasize()), success)) {
                    mstore(0x00, 0x90b8ec18)
                    revert(0x1c, 0x04)
                }
            }
            mstore(0x34, 0)
        }
    }
}

interface IERC20 {
    function approve(address, uint256) external returns (bool);
}

interface INonfungiblePositionManager {
    struct MintParams {
        address token0;
        address token1;
        uint24 fee;
        int24 tickLower;
        int24 tickUpper;
        uint256 amount0Desired;
        uint256 amount1Desired;
        uint256 amount0Min;
        uint256 amount1Min;
        address recipient;
        uint256 deadline;
    }

    function mint(MintParams calldata)
        external
        payable
        returns (uint256, uint128, uint256, uint256);
}

interface IUniswapV3Pool {
    function slot0() external view returns (uint160, int24, uint16, uint16, uint16, uint8, bool);
}

interface ISwap {
    function swap(address, bool, int256, uint160, bytes calldata)
        external
        returns (int256, int256);
}