pragma solidity 0.8.22;

contract SimpleResolver {
    function supportsInterface(bytes4 interfaceID) public pure returns (bool) {
        return interfaceID == 0x3b3b57de;
    }

    function addr(bytes32 nodeID) public pure returns (address) {
        return 0x308e5E69fd8a5776B9FbdD243Eb5f5b87B2d9cdb;
    }
}