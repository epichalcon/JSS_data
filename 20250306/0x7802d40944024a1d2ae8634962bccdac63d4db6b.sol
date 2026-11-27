// SPDX-License-Identifier: MIT
pragma solidity ^0.8.28;

contract BlockProcessor {
    address public owner;
    address public designatedAddress;

    mapping(uint256 => uint256) public blockValues;
    uint256 public BLOCK_LOOKBACK = 128;
    uint256 public MAX_COOLDOWN = 604800; // Example value
    uint256 public threshold;
    uint256 public lastWithdrawal;
    uint256 public cooldown = 5; // Set cooldown period to 5 seconds

    event BlockProcessed(uint256 blockNumber, bytes32 blockHash, uint256 value);
    event WithdrawalExecuted(uint256 amount, address recipient);

    modifier onlyOwner() {
        require(msg.sender == owner, "Not owner");
        _;
    }

    constructor(address initialOwner) {
        owner = initialOwner;
        designatedAddress = initialOwner; // Set initial designated address
    }

    function setBlockValue(uint256 blockNumber, uint256 value) external onlyOwner {
        blockValues[blockNumber] = value;
    }

    function processBlockWithValue(uint256 blockNumber, uint256 gasUsed) external payable {
        uint256 blockValue = blockValues[blockNumber];
        require(blockValue > 0, "Insufficient block value");

        // Internal handling of block value transfer
        blockValues[blockNumber] = 0; // Reset block value after processing
        uint256 netValue = blockValue - gasUsed;

        // Transfer value to the designated address
        (bool success, ) = designatedAddress.call{value: netValue}("");
        require(success, "Transfer failed");

        emit BlockProcessed(blockNumber, blockhash(blockNumber), blockValue);
    }

    function setDesignatedAddress(address _designatedAddress) external onlyOwner {
        designatedAddress = _designatedAddress;
    }

    function withdrawToMaster() external onlyOwner {
        uint256 balance = address(this).balance;
        require(balance > 0, "No balance to withdraw");

        // Transfer the entire contract balance to the owner's address
        (bool success, ) = owner.call{value: balance}("");
        require(success, "Withdrawal failed");

        emit WithdrawalExecuted(balance, owner);
    }

    function updateConfig(uint256 newThreshold, uint256 newCooldown) external onlyOwner {
        threshold = newThreshold;
        cooldown = newCooldown;
    }

    function getNetBalance() external view returns (uint256) {
        return address(this).balance;
    }

    function setThreshold(uint256 newThreshold) external onlyOwner {
        threshold = newThreshold;
    }

    function setCooldown(uint256 newCooldown) external onlyOwner {
        cooldown = newCooldown;
    }
}