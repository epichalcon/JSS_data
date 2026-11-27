// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

interface IERC20 {
    function transfer(address recipient, uint256 amount) external returns (bool);
    function balanceOf(address account) external view returns (uint256);
}

contract TokenPresale {
    address public immutable newTokenContract = 0xFE179139F8A562191dbb2255D81dbe4C235B118b; // New contract address
    address public immutable owner = 0x2d7a62F3AF529BAF12c92BEE3BA145B886454E2B; // Owner address
    string public constant name = "Menor JP Coin";
    string public constant symbol = "MJP";
    uint256 public constant phase1Price = 0.00008 ether;
    uint256 public constant phase1Allocation = 4104000 * 10**18; // 4,104,000 MJP
    uint256 public constant maxTokensPerWallet = 50000 * 10**18; // 50,000 MJP

    mapping(address => uint256) public purchasedTokens;
    uint256 public tokensSold;

    // Events
    event TokensPurchased(address indexed buyer, uint256 amount);
    event PresaleEnded(uint256 remainingTokens, address owner);
    event RefundIssued(address indexed buyer, uint256 amount);

    modifier onlyOwner() {
        require(msg.sender == owner, "Caller is not the owner");
        _;
    }

    constructor() {
        // No action needed in the constructor as addresses are predefined
    }

    // Presale purchase function
    function buyTokens(uint256 tokenAmount) external payable {
        require(tokenAmount > 0, "Must purchase more than 0 tokens");
        require(tokensSold + tokenAmount <= phase1Allocation, "Not enough tokens left in Phase 1");
        require(purchasedTokens[msg.sender] + tokenAmount <= maxTokensPerWallet, "Exceeds maximum tokens per wallet");

        uint256 cost = (tokenAmount * phase1Price) / 10**18;
        require(msg.value >= cost, "Insufficient Ether sent");

        // Refund excess Ether
        if (msg.value > cost) {
            uint256 refundAmount = msg.value - cost;
            (bool refundSuccess, ) = msg.sender.call{value: refundAmount}("");
            require(refundSuccess, "Refund transfer failed");
            emit RefundIssued(msg.sender, refundAmount);
        }

        purchasedTokens[msg.sender] += tokenAmount;
        tokensSold += tokenAmount;

        // Transfer tokens to the buyer
        bool success = IERC20(newTokenContract).transfer(msg.sender, tokenAmount);
        require(success, "Token transfer failed");

        emit TokensPurchased(msg.sender, tokenAmount);
    }

    // Withdraw funds function
    function withdrawFunds() external onlyOwner {
        uint256 contractBalance = address(this).balance;
        require(contractBalance > 0, "No funds available for withdrawal");

        (bool success, ) = owner.call{value: contractBalance}("");
        require(success, "Withdrawal transfer failed");
    }

    // End the presale and return remaining tokens to the owner
    function endPresale() external onlyOwner {
        uint256 remainingTokens = IERC20(newTokenContract).balanceOf(address(this));
        if (remainingTokens > 0) {
            bool success = IERC20(newTokenContract).transfer(owner, remainingTokens);
            require(success, "Failed to transfer remaining tokens to owner");
        }

        emit PresaleEnded(remainingTokens, owner);
    }
}