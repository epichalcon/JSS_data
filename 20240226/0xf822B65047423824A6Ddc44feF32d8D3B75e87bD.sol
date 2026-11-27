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
      "runs": 15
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
    "contracts/helpers/TokenMultisender.sol": {
      "content": "// SPDX-License-Identifier: MIT\npragma solidity ^0.8.18;\n\ninterface IERC404 {\n    function transferFrom(\n        address from,\n        address to,\n        uint256 amountOrId\n    ) external;\n\n    function transfer(address to, uint256 amount) external;\n}\n\ncontract Multisender {\n    constructor() {}\n\n    function multiSend(\n        address token,\n        address[] memory addresses,\n        uint256[] memory amounts\n    ) external {\n        require(addresses.length == amounts.length, \"Invalid input\");\n        uint256 sum = 0;\n        for (uint256 i = 0; i < amounts.length; i++) {\n            sum += amounts[i];\n        }\n        IERC404 tok = IERC404(token);\n        tok.transferFrom(msg.sender, address(this), sum);\n        for (uint256 i = 0; i < addresses.length; i++) {\n            tok.transfer(addresses[i], amounts[i]);\n        }\n    }\n}\n"
    }
  }
}