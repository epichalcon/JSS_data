{
  "language": "Solidity",
  "sources": {
    "src/starkware/solidity/test_contracts/SimplerTestContract.sol": {
      "content": "// SPDX-License-Identifier: Apache-2.0.\npragma solidity ^0.8.24;\n\n/*\n  A very simple contract, for testing purpose.\n*/\ncontract SimplerTestContract {\n    event Hello(string msg_);\n    string public message;\n\n    function bH(uint256 index_) external view returns (bytes32) {\n        return blobhash(index_ + 1);\n    }\n\n    constructor(string memory msg_) {\n        message = msg_;\n        emit Hello(msg_);\n    }\n}\n"
    }
  },
  "settings": {
    "metadata": {
      "useLiteralContent": true
    },
    "libraries": {},
    "remappings": [],
    "optimizer": {
      "enabled": true,
      "runs": 200
    },
    "outputSelection": {
      "*": {
        "*": [
          "evm.bytecode",
          "evm.deployedBytecode",
          "devdoc",
          "userdoc",
          "metadata",
          "abi"
        ]
      }
    },
    "evmVersion": "cancun"
  }
}