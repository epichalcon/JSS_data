// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

interface IERC20 {
    function transfer(address recipient, uint256 amount) external returns (bool);
    function transferFrom(address sender, address recipient, uint256 amount) external returns (bool);
    function balanceOf(address account) external view returns (uint256);
}

contract MyContract {
    IERC20 public usdt;

    constructor(address _usdtAddress) {
        usdt = IERC20(_usdtAddress); // Dirección del contrato de USDT en Ethereum
    }

    function deposit(uint256 _amount) external {
        require(usdt.transferFrom(msg.sender, address(this), _amount), "Transfer failed");
    }

    function withdraw(uint256 _amount) external {
        require(usdt.transfer(msg.sender, _amount), "Transfer failed");
    }
}