// SPDX-License-Identifier: MIT
pragma solidity ^0.8.28;

/**
 * Extend BasenameResolver with fallbacks to resolve address on-chain like etherscan for example
 */
contract BasenameResolverExt {
    BasenameResolverExt public constant EnsResolver = BasenameResolverExt(0x231b0Ee14048e9dCcD1d247744d114a4EB5E8E63);

    address public constant BasenameResolver = 0x3722662D8AaB07B216B14C02eF0ee940d14A4200;

    function supportsInterface(bytes4 x) external pure returns (bool) {
        return x == 0x01ffc9a7 || x == 0x9061b923 || x == 0x3b3b57de || x == 0xf1cb7e06 || x == 0x691f3431;
    }

    function addr(bytes32 node, uint coinType) public view returns (bytes memory) {
        return EnsResolver.addr(node, coinType);
    }

    function addr(bytes32 node) public view returns (address) {
        return EnsResolver.addr(node);
    }

    function name(bytes32 node) public view returns (string memory) {
        return EnsResolver.name(node);
    }

    fallback() external {
        assembly {
            calldatacopy(0, 0, calldatasize())
            let result := delegatecall(gas(), BasenameResolver, 0, calldatasize(), 0, 0)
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