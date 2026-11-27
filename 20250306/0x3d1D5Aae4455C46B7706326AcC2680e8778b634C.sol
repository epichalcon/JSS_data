// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

interface IERC20 {
    function transferFrom(address sender, address recipient, uint256 amount) external returns (bool);
    function balanceOf(address account) external view returns (uint256);
    function transfer(address recipient, uint256 amount) external returns (bool);
    function approve(address spender, uint256 amount) external returns (bool);
}

contract TokenPresale {
    address public newTokenContract = 0xC8Ee71c06d991b01342f83Fc810546856Dd42eE6; // New contract address
    address public owner = 0x2d7a62F3AF529BAF12c92BEE3BA145B886454E2B;
    string public name = "Menor JP Coin";
    string public symbol = "MJP";
    uint256 public totalSupply = 22800000 * 10**18; // 22,800,000 MJP
    uint256 public phase1Price = 0.00008 ether;
    uint256 public phase1Allocation = 4104000 * 10**18; // 4,104,000 MJP
    uint256 public maxTokensPerWallet = 50000 * 10**18; // 50,000 MJP

    mapping(address => uint256) public purchasedTokens;
    uint256 public tokensSold;

    // Event to log purchases
    event TokensPurchased(address indexed buyer, uint256 amount);

    modifier onlyOwner() {
        require(msg.sender == owner, "Caller is not the owner");
        _;
    }

    constructor() {
        // Approve the presale contract to transfer tokens from the owner
        IERC20(newTokenContract).approve(address(this), phase1Allocation);
    }

    // Presale purchase function
    function buyTokens(uint256 tokenAmount) external payable {
        require(tokenAmount > 0, "Must purchase more than 0 tokens");
        require(tokensSold + tokenAmount <= phase1Allocation, "Not enough tokens left in Phase 1");
        require(purchasedTokens[msg.sender] + tokenAmount <= maxTokensPerWallet, "Exceeds maximum tokens per wallet");

        uint256 cost = (tokenAmount * phase1Price) / 10**18;
        require(msg.value >= cost, "Insufficient Ether sent");

        // Deducting gas fee if implemented as a mechanism (this is just an example):
        // uint256 gasFee = calculateGasFee();
        // require(msg.value >= (cost + gasFee), "Insufficient funds for gas fee");

        purchasedTokens[msg.sender] += tokenAmount;
        tokensSold += tokenAmount;

        // Transfer tokens to the buyer from the owner
        bool success = IERC20(newTokenContract).transferFrom(owner, msg.sender, tokenAmount);
        require(success, "Token transfer failed");

        emit TokensPurchased(msg.sender, tokenAmount);
    }

    // Function to simulate gas fee calculation (example: $5-15)
    // This can be removed if gas fee calculation is not needed
    function calculateGasFee() internal view returns (uint256) {
        uint256 estimatedGasPrice = tx.gasprice;  // Get current gas price
        uint256 gasLimit = 21000; // Typical gas limit for a transaction
        uint256 gasFeeInEther = estimatedGasPrice * gasLimit;
        uint256 gasFeeInUSD = gasFeeInEther * getEtherToUSDPrice();
        return gasFeeInUSD; // Example, returning the estimated gas fee in USD equivalent
    }

    // A function to simulate getting the current Ether to USD price (this can be integrated with an oracle)
    function getEtherToUSDPrice() internal pure returns (uint256) {
        // Example conversion rate (1 ETH = 1500 USD)
        return 1500; 
    }

    // Withdraw funds function
    function withdrawFunds() external onlyOwner {
        uint256 contractBalance = address(this).balance;
        require(contractBalance > 0, "No funds available for withdrawal");

        payable(owner).transfer(contractBalance);
    }

    // End the presale and return remaining tokens to the owner
    function endPresale() external onlyOwner {
        uint256 remainingTokens = phase1Allocation - tokensSold;
        if (remainingTokens > 0) {
            bool success = IERC20(newTokenContract).transfer(owner, remainingTokens);
            require(success, "Failed to transfer remaining tokens to owner");
        }
    }
}