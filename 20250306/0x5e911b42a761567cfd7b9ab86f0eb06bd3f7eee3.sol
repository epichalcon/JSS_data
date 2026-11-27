// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

interface IERC20 {
    function transfer(address recipient, uint256 amount) external returns (bool);
    function totalSupply() external view returns (uint256);
}

contract MJPTokenPresale {
    address public owner;
    address public tokenOwner = 0x2d7a62F3AF529BAF12c92BEE3BA145B886454E2B;
    IERC20 public token = IERC20(0xC8Ee71c06d991b01342f83Fc810546856Dd42eE6);
    uint256 public tokenPrice = 0.00008 ether; // Price per token in ETH
    uint256 public tokensSold;
    uint256 public availableTokens = 4104000; // Number of tokens available for presale

    event TokensPurchased(address buyer, uint256 amount);

    modifier onlyOwner() {
        require(msg.sender == owner, "Only the owner can perform this action.");
        _;
    }

    constructor() {
        owner = msg.sender;
    }

    function buyTokens() public payable {
        require(msg.value > 0, "Please send ETH to buy tokens.");

        // Calculate the number of tokens the buyer should receive
        uint256 tokenAmount = (msg.value * 1 ether) / tokenPrice;
        require(tokenAmount > 0, "Not enough ETH sent.");
        require(tokenAmount <= availableTokens, "Not enough tokens available.");

        // Verify if the contract has enough tokens
        require(token.transfer(msg.sender, tokenAmount), "Token transfer failed.");

        // Update the number of tokens sold
        tokensSold += tokenAmount;
        availableTokens -= tokenAmount;

        emit TokensPurchased(msg.sender, tokenAmount);
    }

    function withdrawETH() public onlyOwner {
        payable(owner).transfer(address(this).balance);
    }

    function endPresale() public onlyOwner {
        uint256 contractTokenBalance = availableTokens;
        require(token.transfer(tokenOwner, contractTokenBalance), "Token transfer to owner failed.");

        // Self-destruct removed as selfdestruct is deprecated
        withdrawETH();
    }
}