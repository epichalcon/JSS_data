{
  "language": "Solidity",
  "settings": {
    "optimizer": {
      "enabled": true,
      "runs": 200
    },
    "viaIR": false,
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
  },
  "sources": {
    "Burn404.sol": {
      "content": "//SPDX-License-Identifier: MIT\r\npragma solidity 0.8.20;\r\n\r\ncontract Burn404 {\r\n\r\n    // This contract literally does nothing.\r\n    // It's only purpose for existing is to receive DN404 tokens \r\n    // in a way that they can never be transferred back out...\r\n    // effectively \"burning\" them.\r\n    // It is more efficient than sending to the 0xdEaD address\r\n    // because it will be recognized as a contract instead of \r\n    // an EOA and will not attempt to mint and track new NFTs.\r\n\r\n}"
    }
  }
}