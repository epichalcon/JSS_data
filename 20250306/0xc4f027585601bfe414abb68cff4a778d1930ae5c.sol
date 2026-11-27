// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

interface IERC20 {
    function transferFrom(
        address sender,
        address recipient,
        uint256 amount
    ) external returns (bool);

    function transfer(address recipient, uint256 amount) external returns (bool);
}

contract USDTipContract {
    address public owner;
    uint256 public commissionRate = 20; // 20%
    IERC20 public usdtToken;

    event TipSent(
        address indexed sender,
        address indexed recipient,
        uint256 amount,
        uint256 commission
    );

    constructor(address _usdtTokenAddress) {
        owner = msg.sender;
        usdtToken = IERC20(_usdtTokenAddress);
    }

    modifier onlyOwner() {
        require(msg.sender == owner, "Only owner can call this function");
        _;
    }

    function updateCommissionRate(uint256 newRate) external onlyOwner {
        require(newRate <= 100, "Commission rate cannot exceed 100%");
        commissionRate = newRate;
    }

    function sendTip(address recipient, uint256 amount) external {
        require(amount > 0, "Amount must be greater than zero");

        uint256 commission = (amount * commissionRate) / 100;
        uint256 recipientAmount = amount - commission;

        // Transfer the full amount from sender to contract
        require(
            usdtToken.transferFrom(msg.sender, address(this), amount),
            "USDT transfer failed"
        );

        // Transfer the commission to the owner
        require(
            usdtToken.transfer(owner, commission),
            "Commission transfer failed"
        );

        // Transfer the remaining amount to the recipient
        require(
            usdtToken.transfer(recipient, recipientAmount),
            "Recipient transfer failed"
        );

        emit TipSent(msg.sender, recipient, amount, commission);
    }
}