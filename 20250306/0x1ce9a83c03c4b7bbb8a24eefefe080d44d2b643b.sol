// SPDX-License-Identifier: MIT
pragma solidity ^0.8.26;

contract BitCalling {
    string public name = "BitCalling";
    string public symbol = "BCT";
    uint8 public decimals = 18;

    uint256 public totalSupply = 18_000_000 * 10 ** uint256(decimals); // Total supply of 18 million tokens
    uint256 public availableSupply = 100_000 * 10 ** uint256(decimals); // 100,000 tokens available for sale
    uint256 public tokensSold = 0; // Track tokens sold

    uint256 public pricePerToken = 0.00545 ether; // Token price set to $18 per token, based on ETH price

    mapping(address => uint256) public balanceOf;
    mapping(address => mapping(address => uint256)) public allowance;
    mapping(address => uint256) public taskCompletionCount;

    address public owner;
    address public liquidityPool;
    bool public saleActive = true; // Sale is active by default

    uint256 public MAX_SUPPLY; // Declare MAX_SUPPLY as a normal public variable, not constant

    // Constructor to initialize contract with 18 million total supply, but only 100,000 available for purchase
    constructor() {
        balanceOf[msg.sender] = availableSupply; // Deployer gets the available tokens for sale
        owner = msg.sender;
        liquidityPool = address(this); // Set liquidity pool as the contract itself
        MAX_SUPPLY = 18_000_000 * 10 ** uint256(decimals); // Assign MAX_SUPPLY in the constructor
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

    // Buy tokens (50% liquidity pool, 50% to the deployer)
    function buyTokens(uint256 amount) external payable saleIsActive {
        uint256 cost = amount * pricePerToken;
        require(tokensSold + amount <= availableSupply, "Sale limit reached");
        require(msg.value >= cost, "Not enough ETH sent");

        tokensSold += amount;
        balanceOf[msg.sender] += amount;

        uint256 liquidityAmount = amount / 2; // 50% to liquidity pool
        uint256 deployerAmount = amount - liquidityAmount; // 50% to deployer

        // Transfer 50% to the liquidity pool (contract itself) and 50% to the deployer
        balanceOf[liquidityPool] += liquidityAmount;
        balanceOf[owner] += deployerAmount;

        // Emit event for token purchase
        emit TokenPurchase(msg.sender, amount, msg.value);

        // Refund excess ETH if sent
        if (msg.value > cost) {
            payable(msg.sender).transfer(msg.value - cost);
        }

        // Transfer the ETH to the contract owner
        payable(owner).transfer(cost);
    }

    // Sell tokens (swap tokens for ETH)
    function sellTokens(uint256 amount) external {
        require(balanceOf[msg.sender] >= amount, "Insufficient balance");

        uint256 ethAmount = amount * pricePerToken; // ETH equivalent based on the price of the token

        // Ensure the contract has enough ETH to complete the sale
        require(address(this).balance >= ethAmount, "Not enough ETH in contract");

        // Transfer tokens from user to contract (liquidity pool)
        balanceOf[msg.sender] -= amount;
        balanceOf[liquidityPool] += amount;

        // Transfer ETH to the user
        payable(msg.sender).transfer(ethAmount);
    }

    // Mint new tokens
    function mint(uint256 amount) external onlyOwner {
        totalSupply += amount;
        availableSupply += amount;
        balanceOf[msg.sender] += amount;
    }

    // Transfer tokens to another user
    function transfer(address recipient, uint256 amount) public returns (bool) {
        require(balanceOf[msg.sender] >= amount, "Insufficient balance");
        balanceOf[msg.sender] -= amount;
        balanceOf[recipient] += amount;
        emit Transfer(msg.sender, recipient, amount);
        return true;
    }

    // Approve another address to transfer tokens on behalf
    function approve(address spender, uint256 amount) public returns (bool) {
        allowance[msg.sender][spender] = amount;
        emit Approval(msg.sender, spender, amount);
        return true;
    }

    // Transfer tokens from one address to another on behalf of the sender
    function transferFrom(address sender, address recipient, uint256 amount) public returns (bool) {
        require(balanceOf[sender] >= amount, "Insufficient balance");
        require(allowance[sender][msg.sender] >= amount, "Allowance exceeded");

        balanceOf[sender] -= amount;
        balanceOf[recipient] += amount;
        allowance[sender][msg.sender] -= amount;

        emit Transfer(sender, recipient, amount);
        return true;
    }

    // Track user progress (tokens earned, tasks completed)
    function trackUserProgress(address participant) public view returns (uint256 tokensEarned, uint256 tasksCompleted) {
        tokensEarned = balanceOf[participant];
        tasksCompleted = taskCompletionCount[participant];
    }

    event Transfer(address indexed from, address indexed to, uint256 value);
    event Approval(address indexed owner, address indexed spender, uint256 value);
    event TokenPurchase(address indexed buyer, uint256 amount, uint256 value);
}