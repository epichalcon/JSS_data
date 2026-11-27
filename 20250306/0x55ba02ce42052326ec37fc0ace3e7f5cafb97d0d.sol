// SPDX-License-Identifier: MIT
pragma solidity ^0.8.26;

contract BitCalling {
    string public name = "BitCalling";
    string public symbol = "BCT";
    uint8 public decimals = 18;

    uint256 public totalSupply = 18000000 * 10 ** uint256(decimals); // Total supply of 18 million coins
    uint256 public availableSupply = 100000 * 10 ** uint256(decimals); // 100,000 available for sale or use in the app

    mapping(address => uint256) public balanceOf;
    mapping(address => mapping(address => uint256)) public allowance;
    mapping(address => uint256) public taskCompletionCount; // Track completed tasks
    mapping(address => address) public referrerOf; // Store referrers

    address public owner;
    bool public saleActive = true; // Sale is active on launch day

    address[] public participants; // Array to track participants

    // Constructor to initialize contract with 18 million total supply, but only 100,000 available for purchase
    constructor() {
        balanceOf[msg.sender] = availableSupply; // Deployer gets the available coins for sale or use
        owner = msg.sender; // Set the deployer as the owner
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

    // Function to mint more tokens (owner only), once initial batch is sold out
    function mint(uint256 amount) external onlyOwner {
        totalSupply += amount;
        availableSupply += amount;
        balanceOf[msg.sender] += amount;
    }

    // Function to make a call and pay for minutes (Price is set in the app, not hardcoded)
    function makeCall(address recipient, uint256 amount) external saleIsActive {
        // The cost per minute is determined in the app and passed as 'amount' here
        require(balanceOf[msg.sender] >= amount, "Insufficient balance");

        balanceOf[msg.sender] -= amount;
        balanceOf[recipient] += amount; // Transfer the tokens for the call

        // Logic for making the call (if needed) could go here
    }

    // Function to refer a user and track referrer
    function refer(address referredUser) external saleIsActive {
        referrerOf[referredUser] = msg.sender; // Assign referrer
    }

    // Function to reward the referrer (mint tokens for the referrer for each successful referral)
    // Reward will be set by app logic later
    function rewardReferral(address referredUser, uint256 rewardAmount) public saleIsActive {
        address referrer = referrerOf[referredUser];
        require(referrer != address(0), "No referrer found");

        balanceOf[referrer] += rewardAmount * (10 ** uint256(decimals)); // Transfer custom reward amount to referrer
    }

    // Function to allow users to complete tasks and earn tokens (mining)
    // Task reward is also set by app logic later
    function completeTask(address user, uint256 taskReward) public saleIsActive {
        require(taskCompletionCount[user] < 5, "Maximum tasks completed");

        balanceOf[user] += taskReward * (10 ** uint256(decimals)); // Reward for completing a task
        taskCompletionCount[user]++;
    }

    // Function to track and update the progress of each user (e.g., calls made, tokens earned)
    function trackUserProgress(address participant) public view returns (uint256 tokensEarned, uint256 tasksCompleted) {
        tokensEarned = balanceOf[participant];
        tasksCompleted = taskCompletionCount[participant];
    }
}