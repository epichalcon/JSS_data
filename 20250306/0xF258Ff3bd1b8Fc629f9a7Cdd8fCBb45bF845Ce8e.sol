// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

interface IERC20 {
    function transferFrom(address sender, address recipient, uint256 amount) external returns (bool);
    function balanceOf(address account) external view returns (uint256);
    function transfer(address recipient, uint256 amount) external returns (bool);
}

contract TokenPresale {
    address public tokenContract = 0xC8Ee71c06d991b01342f83Fc810546856Dd42eE6;
    address public owner = 0x2d7a62F3AF529BAF12c92BEE3BA145B886454E2B;
    string public name = "Menor JP Coin";
    string public symbol = "MJP";
    uint256 public totalSupply = 22800000 * 10**18; // 22,800,000 MJP
    uint256 public phase1Price = 0.00008 ether;
    uint256 public phase1Allocation = 4104000 * 10**18; // 4,104,000 MJP
    uint256 public maxTokensPerWallet = 50000 * 10**18; // 50,000 MJP
    
    mapping(address => uint256) public purchasedTokens;
    uint256 public tokensSold;

    event TokensPurchased(address indexed buyer, uint256 amount);

    modifier onlyOwner() {
        require(msg.sender == owner, "Caller is not the owner");
        _;
    }

    function buyTokens(uint256 tokenAmount) external payable {
        require(tokenAmount > 0, "Must purchase more than 0 tokens");
        require(tokensSold + tokenAmount <= phase1Allocation, "Not enough tokens left in Phase 1");
        require(purchasedTokens[msg.sender] + tokenAmount <= maxTokensPerWallet, "Exceeds maximum tokens per wallet");

        uint256 cost = (tokenAmount * phase1Price) / 10**18;
        require(msg.value >= cost, "Insufficient Ether sent");

        purchasedTokens[msg.sender] += tokenAmount;
        tokensSold += tokenAmount;

        IERC20(tokenContract).transferFrom(owner, msg.sender, tokenAmount);

        emit TokensPurchased(msg.sender, tokenAmount);
    }

    function withdrawFunds() external onlyOwner {
        payable(owner).transfer(address(this).balance);
    }

    function endPresale() external onlyOwner {
        uint256 remainingTokens = phase1Allocation - tokensSold;
        if (remainingTokens > 0) {
            IERC20(tokenContract).transfer(owner, remainingTokens);
        }
    }
}