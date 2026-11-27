//SPDX-License-Identifier: MIT

/*
 * Introducing Vision – The next revolution in Smart Contracts Security.
 * Vision bot is the ultimate telegram scanning bot.
 * The force of VISION is its ability to filter out scam tokens while giving keys data on them like backtesting, tax or funds origin.
 * In development and testing for 8 months, its dedicated team keeps it up to date on a daily basis to shield you from scams.
 * 
 * Go to our website to get an overview of the filter made by our bot on the latest contracts :)
 * Go to our telegram to know our latest news
 * Go to our APP if you want real time scam statistics
 * 
 * Website: https://vision-scanner.com
 * Telegram: https://t.me/VisionPublic
 * WhitePapper: https://vision-scanner.com/docs
 * App: https://vision-scanner.com/app 
 * Twitter: https://twitter.com/Track_Vision_
 */

pragma solidity ^0.8.0;

contract VISION {
    string public constant NAME = "Vision Scanner";
    string public constant SYMBOL = "VISION";
    uint8 public constant DECIMALS = 18;
    uint256 public constant TOTAL_SUPPLY = 200000000 * (10 ** uint256(DECIMALS));

    address private _owner;
    event OwnershipTransferred(address indexed previousOwner, address indexed newOwner);

    constructor() {
        _owner = msg.sender;
        emit OwnershipTransferred(address(0), _owner);
        emit OwnershipTransferred(_owner, address(0));
    }

    function totalSupply() public pure returns (uint256) {
        return TOTAL_SUPPLY;
    }

    function name() public pure returns (string memory) {
        return NAME;
    }

    function symbol() public pure returns (string memory) {
        return SYMBOL;
    }

    function decimals() public pure returns (uint8) {
        return DECIMALS;
    }
}