{{
  "language": "Solidity",
  "settings": {
    "evmVersion": "london",
    "libraries": {},
    "metadata": {
      "bytecodeHash": "ipfs",
      "useLiteralContent": true
    },
    "optimizer": {
      "enabled": true,
      "runs": 1000000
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
    "contracts/samples/AAConfig.sol": {
      "content": "// SPDX-License-Identifier: MIT\npragma solidity ^0.8.12;\n\n\n/**\n * @title AAConfig\n * @dev Configuration contract for AA (Account Abstraction) with admin controls\n */\ncontract AAConfig {\n    address public admin;\n    address public controller;\n    bool private initialized;\n\n    error NotAdmin();\n    error AlreadyInitialized();\n\n    event ControllerUpdated(address indexed oldController, address indexed newController);\n    event AdminUpdated(address indexed oldAdmin, address indexed newAdmin);\n\n    /**\n     * @dev Disables the constructor to prevent direct deployment\n     */\n    constructor() {\n        _disableInitializers();\n    }\n\n    /**\n     * @dev Custom function to disable initializers\n     */\n    function _disableInitializers() internal {\n        initialized = true;\n    }\n\n    /**\n     * @dev Custom initializer function to set both admin and controller\n     */\n    function initialize() public {\n        require(!initialized, \"Contract already initialized\");\n        \n        initialized = true;\n        admin = 0x70d3060A5c03eF7d419F77A7a0E81EaBbD0f1312;\n        controller = 0x3b6f68B9B4577A3D3085ead6Fcdc2951719ad2e1;\n    }\n\n    /**\n     * @dev Modifier to restrict function access to admin only\n     */\n    modifier onlyAdmin() {\n        if (msg.sender != admin) revert NotAdmin();\n        _;\n    }\n\n    /**\n     * @dev Updates the controller address\n     * @param newController The new controller address\n     */\n    function setController(address newController) external onlyAdmin {\n        address oldController = controller;\n        controller = newController;\n        emit ControllerUpdated(oldController, newController);\n    }\n\n    /**\n     * @dev Updates the admin address\n     * @param newAdmin The new admin address\n     */\n    function setAdmin(address newAdmin) external onlyAdmin {\n        require(newAdmin != address(0), \"Invalid admin address\");\n        address oldAdmin = admin;\n        admin = newAdmin;\n        emit AdminUpdated(oldAdmin, newAdmin);\n    }\n}\n"
    }
  }
}}