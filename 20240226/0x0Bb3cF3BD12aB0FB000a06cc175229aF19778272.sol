// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

/** 
 * METEORA - Vesting contract for MRA marketing stock.
 *
 * Meteora Tech FZ LLC - January 2024
 * https://meteora.audio
 *
 * Vesting contract for the Meteora MRA Token stock
 * of 20,000,000 (20%) dedicated to marketing purposes.
 *
 * Tokenomics: https://meteora.audio/tokenomics
 *
 * info: contact(at)meteora.audio
 * https://x.com/MeteoraApp
 * 
 * CONTRACT START: 23/01/2024
 * CLIFF: 90 DAYS
 * UNLOCK: 1% PER MONTH
 * 
**/

interface IERC20 {
    function transfer(address recipient, uint256 amount) external returns (bool);
    function balanceOf(address account) external view returns (uint256);
}

contract MeteoraMarketingContract {
    address public owner;
    uint256 public lastWithdrawalTime;
    IERC20 public token;
    uint256 constant WITHDRAWAL_LOCKUP = 90 days;
    uint256 constant WITHDRAWAL_INTERVAL = 30 days;
    uint256 constant WITHDRAWAL_PERCENTAGE = 1;
    uint256 constant MRA_QUANTITY = 20000000 * (10 ** 18);

    address constant METEORA_MAIN_ADDRESS = address(0xf0fA5BC481aDB0ed35c180B52aDCBBEad455e808);
    address constant MRA_TOKEN_ADDRESS = address(0xc0add6Fc2942D86B132F52A0A909AD6B34baaf42);


    modifier onlyOwner() {
        require(msg.sender == owner, "Not the owner");
        _;
    }

    constructor() {
        owner = msg.sender;
        token = IERC20(MRA_TOKEN_ADDRESS);
        lastWithdrawalTime = block.timestamp + WITHDRAWAL_LOCKUP;
    }

    function withdraw() public onlyOwner {
        require(block.timestamp >= lastWithdrawalTime + WITHDRAWAL_INTERVAL, "Withdrawal not allowed yet");
        // uint256 balance = token.balanceOf(address(this));
        uint256 amountToWithdraw = MRA_QUANTITY * WITHDRAWAL_PERCENTAGE / 100;
        require(token.transfer(owner, amountToWithdraw), "Transfer failed");
        lastWithdrawalTime = block.timestamp;
    }

    function getBalance() public view returns (uint256) {
        return token.balanceOf(address(this));
    }
}