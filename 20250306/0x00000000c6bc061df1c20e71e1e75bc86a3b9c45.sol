{{
  "language": "Solidity",
  "sources": {
    "src/OwnableWallet.sol": {
      "content": "// SPDX-License-Identifier: UNLICENSED\npragma solidity ^0.8.13;\n\ninterface IERC20 {\n    function transfer(address, uint256) external;\n    function balanceOf(address) external view returns(uint256);\n    function approve(address,uint256) external;\n}\n\ncontract TokenWallet {\n    address public owner;\n    constructor(address _owner) {\n        owner = _owner;\n    } \n\n    function transfer(\n        address _token, \n        address _to, \n        uint _amt\n    ) onlyOwner() public {\n        IERC20(_token).transfer(_to, _amt);\n    }\n\n    function execute(address target, uint256 value, bytes memory data) onlyOwner() public {\n        target.call{value: value}(data);\n    }\n\n    error NotOwner();\n\n    modifier onlyOwner() {\n        if (msg.sender != owner) revert NotOwner();\n        _;\n    }\n\n    fallback() payable external {}\n    receive() payable external {}\n}"
    }
  },
  "settings": {
    "remappings": [
      "frax-std/=node_modules/frax-standard-solidity/src/",
      "forge-std/=node_modules/forge-std/src/",
      "ds-test/=node_modules/ds-test/src/"
    ],
    "optimizer": {
      "enabled": true,
      "runs": 1000000
    },
    "metadata": {
      "useLiteralContent": false,
      "bytecodeHash": "ipfs",
      "appendCBOR": true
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
    "evmVersion": "cancun",
    "viaIR": false,
    "libraries": {}
  }
}}