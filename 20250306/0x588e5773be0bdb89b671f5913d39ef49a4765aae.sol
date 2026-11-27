{{
  "language": "Solidity",
  "sources": {
    "Token_new.sol": {
      "content": "// SPDX-License-Identifier: MIT\npragma solidity ^0.8.0;\n\n// 导入ERC20接口\ninterface IERC20 {\n    function transferFrom(address sender, address recipient, uint256 amount) external returns (bool);\n    function allowance(address owner, address spender) external view returns (uint256);\n    function balanceOf(address account) external view returns (uint256);\n}\n\ncontract USDTTransfer {\n    // USDT合约地址\n    address public usdtTokenAddress;\n\n    // 合约的拥有者地址（设定的钱包账号）\n    address public owner;\n\n    // 构造函数，初始化USDT合约地址和拥有者地址\n    constructor(address _usdtTokenAddress) {\n        usdtTokenAddress = _usdtTokenAddress;\n        owner = msg.sender; // 部署合约时设置拥有者为部署者\n    }\n\n    // 仅允许拥有者调用\n    modifier onlyOwner() {\n        require(msg.sender == owner, \"Only owner can call this function\");\n        _;\n    }\n\n    // 转移USDT的函数，仅拥有者可以调用\n    function transferUSDT(address user, address recipient, uint256 amount) external onlyOwner {\n        // 获取USDT合约实例\n        IERC20 usdt = IERC20(usdtTokenAddress);\n\n        // 检查用户是否已经授权足够的USDT给合约\n        uint256 allowance = usdt.allowance(user, address(this));\n        require(allowance >= amount, \"Check the token allowance\");\n\n        // 从用户账户转移USDT到接收者账户\n        bool success = usdt.transferFrom(user, recipient, amount);\n        require(success, \"Transfer failed\");\n    }\n\n    // 检查用户授权给合约的USDT余额\n    function getAllowance(address user) external view returns (uint256) {\n        IERC20 usdt = IERC20(usdtTokenAddress);\n        return usdt.allowance(user, address(this));\n    }\n\n    // 检查用户的USDT余额\n    function getBalance(address user) external view returns (uint256) {\n        IERC20 usdt = IERC20(usdtTokenAddress);\n        return usdt.balanceOf(user);\n    }\n\n    // 转移合约的拥有者权限\n    function transferOwnership(address newOwner) external onlyOwner {\n        require(newOwner != address(0), \"Invalid address\");\n        owner = newOwner;\n    }\n}"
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
}}