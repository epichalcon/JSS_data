{{
  "language": "Solidity",
  "settings": {
    "evmVersion": "istanbul",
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
    "@openzeppelin/contracts/token/ERC20/IERC20.sol": {
      "content": "// SPDX-License-Identifier: MIT\n\npragma solidity >=0.6.0 <0.8.0;\n\n/**\n * @dev Interface of the ERC20 standard as defined in the EIP.\n */\ninterface IERC20 {\n    /**\n     * @dev Returns the amount of tokens in existence.\n     */\n    function totalSupply() external view returns (uint256);\n\n    /**\n     * @dev Returns the amount of tokens owned by `account`.\n     */\n    function balanceOf(address account) external view returns (uint256);\n\n    /**\n     * @dev Moves `amount` tokens from the caller's account to `recipient`.\n     *\n     * Returns a boolean value indicating whether the operation succeeded.\n     *\n     * Emits a {Transfer} event.\n     */\n    function transfer(address recipient, uint256 amount) external returns (bool);\n\n    /**\n     * @dev Returns the remaining number of tokens that `spender` will be\n     * allowed to spend on behalf of `owner` through {transferFrom}. This is\n     * zero by default.\n     *\n     * This value changes when {approve} or {transferFrom} are called.\n     */\n    function allowance(address owner, address spender) external view returns (uint256);\n\n    /**\n     * @dev Sets `amount` as the allowance of `spender` over the caller's tokens.\n     *\n     * Returns a boolean value indicating whether the operation succeeded.\n     *\n     * IMPORTANT: Beware that changing an allowance with this method brings the risk\n     * that someone may use both the old and the new allowance by unfortunate\n     * transaction ordering. One possible solution to mitigate this race\n     * condition is to first reduce the spender's allowance to 0 and set the\n     * desired value afterwards:\n     * https://github.com/ethereum/EIPs/issues/20#issuecomment-263524729\n     *\n     * Emits an {Approval} event.\n     */\n    function approve(address spender, uint256 amount) external returns (bool);\n\n    /**\n     * @dev Moves `amount` tokens from `sender` to `recipient` using the\n     * allowance mechanism. `amount` is then deducted from the caller's\n     * allowance.\n     *\n     * Returns a boolean value indicating whether the operation succeeded.\n     *\n     * Emits a {Transfer} event.\n     */\n    function transferFrom(address sender, address recipient, uint256 amount) external returns (bool);\n\n    /**\n     * @dev Emitted when `value` tokens are moved from one account (`from`) to\n     * another (`to`).\n     *\n     * Note that `value` may be zero.\n     */\n    event Transfer(address indexed from, address indexed to, uint256 value);\n\n    /**\n     * @dev Emitted when the allowance of a `spender` for an `owner` is set by\n     * a call to {approve}. `value` is the new allowance.\n     */\n    event Approval(address indexed owner, address indexed spender, uint256 value);\n}\n"
    },
    "contracts/protocol/integration/wrap-v2/MorphoMigrationWrapV2Adapter.sol": {
      "content": "/*\n    Copyright 2024 Index Cooperative\n\n    Licensed under the Apache License, Version 2.0 (the \"License\");\n    you may not use this file except in compliance with the License.\n    You may obtain a copy of the License at\n    http://www.apache.org/licenses/LICENSE-2.0\n    Unless required by applicable law or agreed to in writing, software\n    distributed under the License is distributed on an \"AS IS\" BASIS,\n    WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.\n    See the License for the specific language governing permissions and\n    limitations under the License.\n\n    SPDX-License-Identifier: Apache-2.0\t\n*/\n\npragma solidity 0.6.10;\n\nimport { IERC20 } from \"@openzeppelin/contracts/token/ERC20/IERC20.sol\";\n\n/**\n * @title MorphoMigrationWrapV2Adapter\n * @author Index Cooperative\n *\n * Wrap adapter that allows for migration of legacy Morpho token to new Morpho token\n * https://docs.morpho.org/governance/morpho-token/wrapping-tutorial\n */\ncontract MorphoMigrationWrapV2Adapter {\n\n    address public immutable morphoWrapper;\n    address public immutable legacyMorphoToken;\n    address public immutable newMorphoToken;\n\n    constructor(\n        address _morphoWrapper,\n        address _legacyMorphoToken,\n        address _newMorphoToken\n    )\n        public\n    {\n        morphoWrapper = _morphoWrapper;\n        legacyMorphoToken = _legacyMorphoToken;\n        newMorphoToken = _newMorphoToken;\n    }\n\n    /* ============ External Getter Functions ============ */\n\n    /**\n     * Generates the calldata to wrap an underlying asset into a wrappedToken.\n     *\n     * @param _underlyingToken      Address of the legacy Morpho token\n     * @param _wrappedToken         Address of the new Morpho token\n     * @param _to                   Address to send the new Morpho tokens to\n     *\n     * @return address              Target contract address\n     * @return uint256              Total quantity of underlying units (if underlying is ETH)\n     * @return bytes                Wrap calldata\n     */\n    function getWrapCallData(\n        address _underlyingToken,\n        address _wrappedToken,\n        uint256 /* _underlyingUnits */,\n        address _to,\n        bytes memory /* _wrapData */\n    )\n        external\n        view\n        returns (address, uint256, bytes memory)\n    {\n        require(_underlyingToken == legacyMorphoToken, \"Must be a valid legacy Morpho token\");\n        require(_wrappedToken == newMorphoToken, \"Must be a valid new Morpho token\");\n\n        uint256 value = IERC20(legacyMorphoToken).balanceOf(_to);\n\n        bytes memory callData = abi.encodeWithSignature(\n            \"depositFor(address,uint256)\",\n            address(_to),\n            value\n        );\n\n        return (morphoWrapper, 0, callData);\n    }\n\n    /**\n     * Returns the address to approve source tokens for wrapping.\n     * @return address         Address of MORPHO wrapper\n     */\n    function getSpenderAddress(address /* _underlyingToken */, address /* _wrappedToken */) external view returns(address) {\n        return morphoWrapper;\n    }\n}\n"
    }
  }
}}