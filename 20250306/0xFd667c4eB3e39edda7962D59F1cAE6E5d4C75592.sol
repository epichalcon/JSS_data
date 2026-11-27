// SPDX-License-Identifier: MIT
pragma solidity ^0.8.19;

contract ETHRewardSystem {

    // The specific wallet address (creator's wallet address)
    address public creatorWallet = 0x41388553ee25A0f491268400c522ba59cb98db75;
    
    uint256 public rewardRate = 0.00005 ether;  // Reward rate per second (per ETH deposited)
    uint256 public rewardDuration = 8 days;  // Reward period (8 days)

    mapping(address => uint256) public deposits;  // Tracks ETH deposits
    mapping(address => uint256) public lastRewardTime;  // Last reward distribution time
    mapping(address => uint256) public rewards;  // Tracks accumulated rewards
    uint256 public totalDeposits;  // Total ETH deposited in the contract

    // Array to track all users who have deposited ETH
    address[] public users;

    // Reentrancy guard
    bool private locked;

    // Events for logging important actions
    event Deposited(address indexed user, uint256 amount);
    event RewardsTransferred(address indexed user, uint256 amount);
    event InactiveUserRemoved(address indexed user);

    // Constructor to initialize the contract owner
    constructor() {
        // The creator's wallet is already set; no need to set here
    }

    // Deposit function to send ETH to the contract
    function deposit() public payable {
        require(msg.value > 0, "Deposit amount must be greater than zero.");

        if (deposits[msg.sender] == 0) {
            users.push(msg.sender);  // Add the user to the list of users if it's their first deposit
        }

        deposits[msg.sender] += msg.value;  // Add the deposit amount to the user's balance
        totalDeposits += msg.value;  // Add to the total deposits in the contract
        lastRewardTime[msg.sender] = block.timestamp;  // Update the user's last reward time

        emit Deposited(msg.sender, msg.value);  // Emit event for deposit

        // Automatically calculate rewards based on deposit
        calculateReward(msg.sender);
    }

    // Calculate rewards based on time and amount deposited
    function calculateReward(address user) internal {
        uint256 timeElapsed = block.timestamp - lastRewardTime[user];
        uint256 reward = deposits[user] * rewardRate * timeElapsed / 1 ether;  // Reward calculation
        rewards[user] += reward;  // Add calculated reward to the user's total rewards
    }

    // Function to automatically transfer rewards to the creator's wallet
    function autoTransferRewards() public {
        uint256 currentTime = block.timestamp;

        // Check if the reward period has passed (8 days)
        if (currentTime - lastRewardTime[creatorWallet] >= rewardDuration) {
            uint256 totalReward = 0;

            // Loop through all users and calculate their rewards
            for (uint256 i = 0; i < users.length; i++) {
                address user = users[i];  // Get the actual user address from the users array
                uint256 timeElapsed = currentTime - lastRewardTime[user];

                if (timeElapsed >= rewardDuration) {
                    calculateReward(user);

                    uint256 rewardAmount = rewards[user];
                    uint256 rewardToTransfer = rewardAmount * 5 / 8;  // Transfer 5 days' worth of rewards to the creator's wallet
                    uint256 remainingReward = rewardAmount - rewardToTransfer;  // Keep 3 days of rewards in the contract

                    // Ensure the contract has enough balance to cover the reward transfer
                    require(address(this).balance >= rewardToTransfer, "Insufficient contract balance.");
                    
                    // Transfer the reward to the creator's wallet
                    payable(creatorWallet).transfer(rewardToTransfer);
                    rewards[user] = remainingReward;  // Keep remaining rewards in the contract for the next cycle
                    lastRewardTime[user] = currentTime;  // Update last reward time for the user
                    totalReward += rewardToTransfer;  // Track the total reward transferred

                    emit RewardsTransferred(user, rewardToTransfer);  // Emit event for reward transfer
                }
            }
        }
    }

    // Function to check the contract's balance (for testing purposes)
    function getContractBalance() public view returns (uint256) {
        return address(this).balance;  // Return the current balance of the contract
    }

    // Withdraw excess ETH to the creator's wallet (optional, for emergencies)
    function withdrawExcess(uint256 amount) public {
        require(msg.sender == creatorWallet, "Only the creator can withdraw excess ETH.");
        require(address(this).balance >= amount, "Insufficient contract balance.");
        
        payable(creatorWallet).transfer(amount);  // Transfer the specified amount to the creator's wallet
    }

    // Function to get the reward balance of a user
    function getUserRewards(address user) public view returns (uint256) {
        return rewards[user];  // Return the user's accumulated rewards
    }

    // Function to check the total deposit of a user
    function getUserDeposit(address user) public view returns (uint256) {
        return deposits[user];  // Return the user's total deposit amount
    }

    // Function to clean up inactive users (users who have withdrawn all their ETH)
    function removeInactiveUsers() public {
        require(msg.sender == creatorWallet, "Only the creator can remove inactive users.");
        
        uint256 length = users.length;
        for (uint256 i = 0; i < length; i++) {
            address user = users[i];
            if (deposits[user] == 0) {
                // Remove user from the users array (this is a simple way, in practice you might want a more efficient solution)
                users[i] = users[length - 1];  // Swap with the last element
                users.pop();  // Remove the last element
                i--;  // Adjust index because of the removal
                length--;  // Decrease the length
                emit InactiveUserRemoved(user);  // Emit event for inactive user removal
            }
        }
    }

    // Modifier for preventing reentrancy attacks
    modifier noReentrancy() {
        require(!locked, "Reentrancy attack detected!");
        locked = true;
        _;
        locked = false;
    }

    // Function to retrieve the creator's wallet address
    function getCreatorWallet() public view returns (address) {
        return creatorWallet;  // Return the creator's wallet address
    }
}