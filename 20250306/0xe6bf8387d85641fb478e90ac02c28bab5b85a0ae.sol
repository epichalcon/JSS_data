// SPDX-License-Identifier: MIT
pragma solidity ^0.8.26;

contract BitCalling {
    string public name = "BitCalling";
    string public symbol = "BCT";
    uint8 public decimals = 18;

    uint256 public totalSupply = 18000000 * 10 ** uint256(decimals); // Total supply of 18 million tokens
    uint256 public availableSupply = 100000 * 10 ** uint256(decimals); // 100,000 tokens available for sale
    uint256 public tokensSold = 0; // Track tokens sold

    uint256 public pricePerToken = 0.00545 ether; // Token price set to $18 per token, based on ETH price

    mapping(address => uint256) public balanceOf;
    mapping(address => mapping(address => uint256)) public allowance;
    mapping(address => uint256) public taskCompletionCount;
    mapping(address => address) public referrerOf;

    address public owner;
    bool public saleActive = true; // Sale is active by default

    // Constructor to initialize contract with 18 million total supply, but only 100,000 available for purchase
    constructor() {
        balanceOf[msg.sender] = availableSupply; // Deployer gets the available tokens for sale
        owner = msg.sender;
    }

    // Modifier to restrict actions to only the owner (deployer)
    modifier onlyOwner() {
        require(msg.sender == owner, "Only owner can perform this action");
        _;
    }

    // Modifier to check if the sale is active
    modifier saleIsActive() {
        require(saleActive, "Sale is not active");
        _;
    }

    // Function to toggle sale status (e.g., end the sale after the first batch is sold)
    function toggleSale() external onlyOwner {
        saleActive = !saleActive;
    }

    // Function to purchase tokens based on ETH value, allows fractional purchases
    function buyTokens(uint256 amount) external payable saleIsActive {
        uint256 cost = amount * pricePerToken;
        require(tokensSold + amount <= availableSupply, "Sale limit reached");
        require(msg.value >= cost, "Not enough ETH sent");

        tokensSold += amount;
        balanceOf[msg.sender] += amount;

        // Emit event for token purchase
        emit TokenPurchase(msg.sender, amount, msg.value);

        // Refund excess ETH if sent
        if (msg.value > cost) {
            payable(msg.sender).transfer(msg.value - cost);
        }

        // Transfer the ETH to the contract owner
        payable(owner).transfer(cost);
    }

    // Function to mint more tokens (owner only), once initial batch is sold out
    function mint(uint256 amount) external onlyOwner {
        totalSupply += amount;
        availableSupply += amount;
        balanceOf[msg.sender] += amount;
    }

    // Function to refer a user and track referrer
    function refer(address referredUser) external saleIsActive {
        referrerOf[referredUser] = msg.sender;
    }

    // Function to reward the referrer (mint tokens for the referrer for each successful referral)
    function rewardReferral(address referredUser, uint256 rewardAmount) public saleIsActive {
        address referrer = referrerOf[referredUser];
        require(referrer != address(0), "No referrer found");

        balanceOf[referrer] += rewardAmount * (10 ** uint256(decimals)); // Transfer custom reward amount to referrer
    }

    // Function to allow users to complete tasks and earn tokens (mining)
    function completeTask(address user, uint256 taskReward) public saleIsActive {
        require(taskCompletionCount[user] < 5, "Maximum tasks completed");

        balanceOf[user] += taskReward * (10 ** uint256(decimals)); // Reward for completing a task
        taskCompletionCount[user]++;
    }

    // Transfer function to handle token transfers (ERC20 standard)
    function transfer(address recipient, uint256 amount) public returns (bool) {
        require(balanceOf[msg.sender] >= amount, "Insufficient balance");
        balanceOf[msg.sender] -= amount;
        balanceOf[recipient] += amount;
        emit Transfer(msg.sender, recipient, amount);
        return true;
    }

    // Function to allow users to approve other addresses to spend tokens on their behalf (ERC20 approve)
    function approve(address spender, uint256 amount) public returns (bool) {
        allowance[msg.sender][spender] = amount;
        emit Approval(msg.sender, spender, amount);
        return true;
    }

    // Function to allow an approved address to transfer tokens on behalf of the token holder (ERC20 transferFrom)
    function transferFrom(address sender, address recipient, uint256 amount) public returns (bool) {
        require(balanceOf[sender] >= amount, "Insufficient balance");
        require(allowance[sender][msg.sender] >= amount, "Allowance exceeded");

        balanceOf[sender] -= amount;
        balanceOf[recipient] += amount;
        allowance[sender][msg.sender] -= amount;

        emit Transfer(sender, recipient, amount);
        return true;
    }

    // Function to check the progress of each user (e.g., calls made, tokens earned)
    function trackUserProgress(address participant) public view returns (uint256 tokensEarned, uint256 tasksCompleted) {
        tokensEarned = balanceOf[participant];
        tasksCompleted = taskCompletionCount[participant];
    }

    // Function to purchase a percentage of available tokens
    function buyPercentage(uint256 percentage) external payable saleIsActive {
        require(percentage > 0 && percentage <= 100, "Percentage must be between 1 and 100");
        
        uint256 tokensToBuy = (availableSupply * percentage) / 100;
        uint256 cost = tokensToBuy * pricePerToken;

        require(tokensSold + tokensToBuy <= availableSupply, "Sale limit reached");
        require(msg.value >= cost, "Not enough ETH sent");

        tokensSold += tokensToBuy;
        balanceOf[msg.sender] += tokensToBuy;

        // Refund excess ETH if sent
        if (msg.value > cost) {
            payable(msg.sender).transfer(msg.value - cost);
        }

        // Transfer the ETH to the contract owner
        payable(owner).transfer(cost);
    }

    // Standard ERC20 events
    event Transfer(address indexed from, address indexed to, uint256 value);
    event Approval(address indexed owner, address indexed spender, uint256 value);
    event TokenPurchase(address indexed buyer, uint256 amount, uint256 value);
}