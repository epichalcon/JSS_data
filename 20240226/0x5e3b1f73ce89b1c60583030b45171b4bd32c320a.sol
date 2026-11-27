{
  "language": "Solidity",
  "sources": {
    "contracts/signIn/DefusionSignIn.sol": {
      "content": "pragma solidity ^0.8.0;\n\n// SPDX-License-Identifier: MIT\n\ncontract DefusionSignIn {\n    mapping(address => mapping(uint256 => bool)) public _signIn;\n\n    event eveSignIn(address indexed operator, uint256 indexed date);\n\n    function signIn(uint256 date) external {\n        require(\n            _signIn[msg.sender][date] == false,\n            \"Defusion: You have signed in!\"\n        );\n        _signIn[msg.sender][date] = true;\n        emit eveSignIn(msg.sender, date);\n    }\n}\n"
    }
  },
  "settings": {
    "optimizer": {
      "enabled": true,
      "runs": 200
    },
    "outputSelection": {
      "*": {
        "*": [
          "evm.bytecode",
          "evm.deployedBytecode",
          "abi"
        ]
      }
    },
    "remappings": []
  }
}