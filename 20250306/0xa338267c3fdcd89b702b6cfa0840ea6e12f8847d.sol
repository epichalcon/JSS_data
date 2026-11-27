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

    modifier onlyOwner() {
        require(msg.sender == owner, "Only owner can perform this action");
        _;
    }

    modifier saleIsActive() {
        require(saleActive, "Sale is not active");
        _;
    }

    function toggleSale() external onlyOwner {
        saleActive = !saleActive;
    }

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

    function mint(uint256 amount) external onlyOwner {
        totalSupply += amount;
        availableSupply += amount;
        balanceOf[msg.sender] += amount;
    }

    function refer(address referredUser) external saleIsActive {
        referrerOf[referredUser] = msg.sender;
    }

    function rewardReferral(address referredUser, uint256 rewardAmount) public saleIsActive {
        address referrer = referrerOf[referredUser];
        require(referrer != address(0), "No referrer found");

        balanceOf[referrer] += rewardAmount * (10 ** uint256(decimals)); // Transfer custom reward amount to referrer
    }

    function completeTask(address user, uint256 taskReward) public saleIsActive {
        require(taskCompletionCount[user] < 5, "Maximum tasks completed");

        balanceOf[user] += taskReward * (10 ** uint256(decimals)); // Reward for completing a task
        taskCompletionCount[user]++;
    }

    function transfer(address recipient, uint256 amount) public returns (bool) {
        require(balanceOf[msg.sender] >= amount, "Insufficient balance");
        balanceOf[msg.sender] -= amount;
        balanceOf[recipient] += amount;
        emit Transfer(msg.sender, recipient, amount);
        return true;
    }

    function approve(address spender, uint256 amount) public returns (bool) {
        allowance[msg.sender][spender] = amount;
        emit Approval(msg.sender, spender, amount);
        return true;
    }

    function transferFrom(address sender, address recipient, uint256 amount) public returns (bool) {
        require(balanceOf[sender] >= amount, "Insufficient balance");
        require(allowance[sender][msg.sender] >= amount, "Allowance exceeded");

        balanceOf[sender] -= amount;
        balanceOf[recipient] += amount;
        allowance[sender][msg.sender] -= amount;

        emit Transfer(sender, recipient, amount);
        return true;
    }

    function trackUserProgress(address participant) public view returns (uint256 tokensEarned, uint256 tasksCompleted) {
        tokensEarned = balanceOf[participant];
        tasksCompleted = taskCompletionCount[participant];
    }

    function buyPercentage(uint256 percentage) external payable saleIsActive {
        require(percentage > 0 && percentage <= 100, "Percentage must be between 1 and 100");

        uint256 tokensToBuy = (availableSupply * percentage) / 100;
        uint256 cost = tokensToBuy * pricePerToken;

        require(tokensSold + tokensToBuy <= availableSupply, "Sale limit reached");
        require(msg.value >= cost, "Not enough ETH sent");

        tokensSold += tokensToBuy;
        balanceOf[msg.sender] += tokensToBuy;

        if (msg.value > cost) {
            payable(msg.sender).transfer(msg.value - cost);
        }

        payable(owner).transfer(cost);
    }

    event Transfer(address indexed from, address indexed to, uint256 value);
    event Approval(address indexed owner, address indexed spender, uint256 value);
    event TokenPurchase(address indexed buyer, uint256 amount, uint256 value);
}