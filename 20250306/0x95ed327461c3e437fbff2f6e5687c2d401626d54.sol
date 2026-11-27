// SPDX-License-Identifier: MIT
pragma solidity ^0.8.28;

/**
 * Extend BaseResolver with fallbacks to resolve address on-chain like etherscan for example
 */
contract BaseResolverExt {
    BaseResolverExt public constant EnsResolver = BaseResolverExt(0x231b0Ee14048e9dCcD1d247744d114a4EB5E8E63);

    address public constant BaseResolver = 0xd2399688478bf8b0587e4b3166E4C0Fd29A1c171;

    function supportsInterface(bytes4 x) external pure returns (bool) {
        return x == 0x01ffc9a7 || x == 0x9061b923 || x == 0x3b3b57de;
    }

    function addr(bytes32 node) public view returns (address) {
        return EnsResolver.addr(node);
    }

    fallback() external {
        assembly {
            calldatacopy(0, 0, calldatasize())
            let result := delegatecall(gas(), BaseResolver, 0, calldatasize(), 0, 0)
            returndatacopy(0, 0, returndatasize())
            switch result
            case 0 {
                revert(0, returndatasize())
            }
            default {
                return(0, returndatasize())
            }
        }
    }
}