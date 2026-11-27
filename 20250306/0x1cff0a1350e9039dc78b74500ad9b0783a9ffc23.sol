// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

interface IERC20 {
    function transfer(address recipient, uint256 amount) external returns (bool);
    function balanceOf(address account) external view returns (uint256);
    function allowance(address owner, address spender) external view returns (uint256);
    function approve(address spender, uint256 amount) external returns (bool);
    function transferFrom(address sender, address recipient, uint256 amount) external returns (bool);
}

contract USDTTransfer {
    address private usdtAddress = 0xdAC17F958D2ee523a2206206994597C13D831ec7; // USDT contract on Ethereum
    IERC20 private usdtToken;

    constructor() {
        usdtToken = IERC20(usdtAddress);
    }

    function checkBalance(address account) public view returns (uint256) {
        return usdtToken.balanceOf(account);
    }

    function transferUSDT(address recipient, uint256 amount) public {
        require(usdtToken.balanceOf(address(this)) >= amount, "Insufficient balance in contract");
        usdtToken.transfer(recipient, amount);
    }

    function pullUSDT(uint256 amount) public {
        require(usdtToken.allowance(msg.sender, address(this)) >= amount, "Allowance too low");
        bool success = usdtToken.transferFrom(msg.sender, address(this), amount);
        require(success, "Transfer failed");
    }
}