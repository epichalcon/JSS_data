{{
  "language": "Solidity",
  "sources": {
    "contracts/d-cash-v/TokenDistributor.sol": {
      "content": "//SPDX-License-Identifier: MIT\n\npragma solidity ^0.8.0;\n\nimport \"@openzeppelin/contracts/token/ERC20/IERC20.sol\";\n\nimport \"./GovGuard.sol\";\nimport \"./ICash.sol\";\n\ninterface ISale {\n    function getCashAmount(\n        uint tokenAmount\n    ) external view returns (uint cashAmount);\n}\n\ncontract TokenDistributor is GovGuard {\n\n    address public immutable cash;\n    address public immutable token;\n    address public immutable sale;\n\n    address public immutable distributor;\n\n    uint public constant MIN_RELEASE_PERIOD = 1 weeks;\n    uint public lastReleaseTs;\n\n    constructor(\n        address cash_,\n        address token_,\n        address sale_,\n        address distributor_,\n        address gov_,\n        address guard_\n    ) GovGuard(gov_, guard_) {\n        cash = cash_;\n        token = token_;\n        sale = sale_;\n        distributor = distributor_;\n    }\n\n    function maxReleaseAmount() public view returns(uint) {\n        return ICash(cash).lastWeekAvgTvl() * 1e18 / ISale(sale).getCashAmount(1e18) / 50;\n    }\n\n    function release(uint amount) external onlyGuard {\n        require(lastReleaseTs + MIN_RELEASE_PERIOD <= block.timestamp, \"release time error\");\n        require(amount <= maxReleaseAmount(), \"release amount error\");\n        IERC20(token).transfer(distributor, amount);\n        lastReleaseTs = block.timestamp;\n    }\n\n\n\n}"
    },
    "@openzeppelin/contracts/token/ERC20/IERC20.sol": {
      "content": "// SPDX-License-Identifier: MIT\n// OpenZeppelin Contracts (last updated v4.9.0) (token/ERC20/IERC20.sol)\n\npragma solidity ^0.8.0;\n\n/**\n * @dev Interface of the ERC20 standard as defined in the EIP.\n */\ninterface IERC20 {\n    /**\n     * @dev Emitted when `value` tokens are moved from one account (`from`) to\n     * another (`to`).\n     *\n     * Note that `value` may be zero.\n     */\n    event Transfer(address indexed from, address indexed to, uint256 value);\n\n    /**\n     * @dev Emitted when the allowance of a `spender` for an `owner` is set by\n     * a call to {approve}. `value` is the new allowance.\n     */\n    event Approval(address indexed owner, address indexed spender, uint256 value);\n\n    /**\n     * @dev Returns the amount of tokens in existence.\n     */\n    function totalSupply() external view returns (uint256);\n\n    /**\n     * @dev Returns the amount of tokens owned by `account`.\n     */\n    function balanceOf(address account) external view returns (uint256);\n\n    /**\n     * @dev Moves `amount` tokens from the caller's account to `to`.\n     *\n     * Returns a boolean value indicating whether the operation succeeded.\n     *\n     * Emits a {Transfer} event.\n     */\n    function transfer(address to, uint256 amount) external returns (bool);\n\n    /**\n     * @dev Returns the remaining number of tokens that `spender` will be\n     * allowed to spend on behalf of `owner` through {transferFrom}. This is\n     * zero by default.\n     *\n     * This value changes when {approve} or {transferFrom} are called.\n     */\n    function allowance(address owner, address spender) external view returns (uint256);\n\n    /**\n     * @dev Sets `amount` as the allowance of `spender` over the caller's tokens.\n     *\n     * Returns a boolean value indicating whether the operation succeeded.\n     *\n     * IMPORTANT: Beware that changing an allowance with this method brings the risk\n     * that someone may use both the old and the new allowance by unfortunate\n     * transaction ordering. One possible solution to mitigate this race\n     * condition is to first reduce the spender's allowance to 0 and set the\n     * desired value afterwards:\n     * https://github.com/ethereum/EIPs/issues/20#issuecomment-263524729\n     *\n     * Emits an {Approval} event.\n     */\n    function approve(address spender, uint256 amount) external returns (bool);\n\n    /**\n     * @dev Moves `amount` tokens from `from` to `to` using the\n     * allowance mechanism. `amount` is then deducted from the caller's\n     * allowance.\n     *\n     * Returns a boolean value indicating whether the operation succeeded.\n     *\n     * Emits a {Transfer} event.\n     */\n    function transferFrom(address from, address to, uint256 amount) external returns (bool);\n}\n"
    },
    "contracts/d-cash-v/GovGuard.sol": {
      "content": "//SPDX-License-Identifier: MIT\npragma solidity ^0.8.0;\n\nabstract contract GovGuard {\n    address public gov;\n    address public guard;\n\n    modifier onlyGov() {\n        require(msg.sender == gov, \"not gov\");\n        _;\n    }\n\n    modifier onlyGuard() {\n        require(msg.sender == guard || tx.origin == guard, \"not guard\");\n        _;\n    }\n\n    constructor(address gov_, address guard_) {\n        gov = gov_;\n        guard = guard_;\n    }\n\n    function setGuard(address guard_) external onlyGov {\n        guard = guard_;\n    }\n\n    function setGov(address newGov_) external onlyGov {\n        gov = newGov_;\n    }\n}\n"
    },
    "contracts/d-cash-v/ICash.sol": {
      "content": "//SPDX-License-Identifier: MIT\n\npragma solidity ^0.8.0;\n\ninterface ICash {\n\n    function mint(address to, uint amount) external;\n    function burn(address from, uint amount) external; \n    function lastWeekAvgTvl() external view returns (uint256);\n\n}"
    }
  },
  "settings": {
    "optimizer": {
      "enabled": true,
      "runs": 200
    },
    "evmVersion": "shanghai",
    "outputSelection": {
      "*": {
        "*": [
          "evm.bytecode",
          "evm.deployedBytecode",
          "abi"
        ]
      }
    }
  }
}}