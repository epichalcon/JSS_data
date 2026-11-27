// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract Presale {
    uint256 public constant TOKEN_PRICE = 0.00008 ether; // Preis pro MJP Token
    uint256 public constant MAX_TOKENS = 4104000 * 10**18; // Maximale Anzahl an Tokens (4104000 MJP)
    uint256 public totalTokensSold;

    address public owner;
    IERC20 public token;

    event TokensPurchased(address indexed buyer, uint256 amountSpent, uint256 tokensReceived);

    constructor() {
        owner = msg.sender;
        token = IERC20(0xC8Ee71c06d991b01342f83Fc810546856Dd42eE6); // Token-Contract Adresse
    }

    // Funktion zum Kauf von Tokens
    function buyTokens() external payable {
        uint256 amountSpent = msg.value; // ETH, die der Käufer überweist
        uint256 tokensToBuy = amountSpent / TOKEN_PRICE; // Anzahl der Tokens, die der Käufer erhält

        require(tokensToBuy <= MAX_TOKENS - totalTokensSold, "Not enough tokens left for sale");
        require(amountSpent > 0, "Must send ETH to buy tokens");

        totalTokensSold += tokensToBuy;

        // Token an den Käufer überweisen
        require(token.transfer(msg.sender, tokensToBuy), "Token transfer failed");

        emit TokensPurchased(msg.sender, amountSpent, tokensToBuy);
    }

    // Funktion, um ETH an den Besitzer zu senden
    function withdrawETH() external {
        require(msg.sender == owner, "Only the owner can withdraw");
        payable(owner).transfer(address(this).balance);
    }

    // Funktion, um die restlichen Tokens zurückzugeben
    function remainingTokens() external view returns (uint256) {
        return MAX_TOKENS - totalTokensSold;
    }

    // Notfallfunktion, falls etwas schief geht
    function emergencyWithdraw() external {
        require(msg.sender == owner, "Only the owner can withdraw");
        payable(owner).transfer(address(this).balance);
    }
}

// Interface für das ERC20 Token, das im Presale verwendet wird
interface IERC20 {
    function transfer(address recipient, uint256 amount) external returns (bool);
}