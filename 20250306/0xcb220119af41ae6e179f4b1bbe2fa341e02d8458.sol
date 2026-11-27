// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

// ✅ Include IERC20 Interface Instead of Import
interface IERC20 {
    function totalSupply() external view returns (uint256);
    function balanceOf(address account) external view returns (uint256);
    function transfer(address recipient, uint256 amount) external returns (bool);
    function allowance(address owner, address spender) external view returns (uint256);
    function approve(address spender, uint256 amount) external returns (bool);
    function transferFrom(address sender, address recipient, uint256 amount) external returns (bool);

    event Transfer(address indexed from, address indexed to, uint256 value);
    event Approval(address indexed owner, address indexed spender, uint256 value);
}

contract USDTReceiver {
    address public owner;
    IERC20 public usdt;

    event TransferReceived(address indexed from, uint256 amount);
    event TransferSent(address indexed from, address indexed to, uint256 amount);

    constructor(address _usdtAddress) {
        owner = msg.sender;
        usdt = IERC20(_usdtAddress);
    }

    function depositUSDT(uint256 amount) external {
        require(usdt.allowance(msg.sender, address(this)) >= amount, "USDT allowance too low");
        require(usdt.transferFrom(msg.sender, address(this), amount), "Transfer failed");
        emit TransferReceived(msg.sender, amount);
    }

    function withdrawUSDT(address to, uint256 amount) external {
        require(msg.sender == owner, "Only owner can withdraw");
        require(usdt.balanceOf(address(this)) >= amount, "Insufficient USDT balance");
        require(usdt.transfer(to, amount), "Transfer failed");
        emit TransferSent(address(this), to, amount);
    }

    function getContractUSDTBalance() external view returns (uint256) {
        return usdt.balanceOf(address(this));
    }
}