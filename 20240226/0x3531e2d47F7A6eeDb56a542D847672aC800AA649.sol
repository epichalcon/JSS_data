{
  "language": "Solidity",
  "settings": {
    "evmVersion": "paris",
    "libraries": {},
    "metadata": {
      "bytecodeHash": "ipfs",
      "useLiteralContent": true
    },
    "optimizer": {
      "enabled": true,
      "runs": 200
    },
    "remappings": [],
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
    }
  },
  "sources": {
    "contracts/Distribution.sol": {
      "content": "// SPDX-License-Identifier: MIT\npragma solidity ^0.8.0;\n\ncontract Distribution {\n    address public owner;\n    address public account0;\n    address public account1;\n\n    constructor() {\n        owner = msg.sender;\n        account0 = msg.sender;\n        account1 = 0xBD25144df9D04711e681551521A15630714eC966;\n    }\n\n    function setOwner(address _owner) external {\n        if (msg.sender != owner) revert();\n        owner = _owner;\n    }\n\n    function setAccount0(address _account0) external {\n        if (msg.sender != owner) revert();\n        account0 = _account0;\n    }\n\n    function setAccount1(address _account1) external {\n        if (msg.sender != owner) revert();\n        account1 = _account1;\n    }\n\n    receive() external payable {\n        payable(account0).transfer((msg.value * 1) / 10);\n        payable(account1).transfer((msg.value * 9) / 10);\n    }\n}\n"
    }
  }
}