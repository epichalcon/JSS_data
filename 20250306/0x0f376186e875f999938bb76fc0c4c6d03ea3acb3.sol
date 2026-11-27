// SPDX-License-Identifier: MIT
pragma solidity ^0.8.17;

/*
░▒▓███████▓▒░ ░▒▓█▓▒░       ░▒▓██████▓▒░  ░▒▓██████▓▒░ ░▒▓█▓▒░░▒▓█▓▒░      ░▒▓███████▓▒░ ░▒▓█▓▒░ ░▒▓██████▓▒░ ░▒▓████████▓▒░ 
░▒▓█▓▒░░▒▓█▓▒░░▒▓█▓▒░      ░▒▓█▓▒░░▒▓█▓▒░░▒▓█▓▒░░▒▓█▓▒░░▒▓█▓▒░░▒▓█▓▒░      ░▒▓█▓▒░░▒▓█▓▒░░▒▓█▓▒░░▒▓█▓▒░░▒▓█▓▒░░▒▓█▓▒░        
░▒▓█▓▒░░▒▓█▓▒░░▒▓█▓▒░      ░▒▓█▓▒░░▒▓█▓▒░░▒▓█▓▒░       ░▒▓█▓▒░░▒▓█▓▒░      ░▒▓█▓▒░░▒▓█▓▒░░▒▓█▓▒░░▒▓█▓▒░       ░▒▓█▓▒░        
░▒▓███████▓▒░ ░▒▓█▓▒░      ░▒▓█▓▒░░▒▓█▓▒░░▒▓█▓▒░       ░▒▓███████▓▒░       ░▒▓█▓▒░░▒▓█▓▒░░▒▓█▓▒░░▒▓█▓▒░       ░▒▓██████▓▒░   
░▒▓█▓▒░░▒▓█▓▒░░▒▓█▓▒░      ░▒▓█▓▒░░▒▓█▓▒░░▒▓█▓▒░       ░▒▓█▓▒░░▒▓█▓▒░      ░▒▓█▓▒░░▒▓█▓▒░░▒▓█▓▒░░▒▓█▓▒░       ░▒▓█▓▒░        
░▒▓█▓▒░░▒▓█▓▒░░▒▓█▓▒░      ░▒▓█▓▒░░▒▓█▓▒░░▒▓█▓▒░░▒▓█▓▒░░▒▓█▓▒░░▒▓█▓▒░      ░▒▓█▓▒░░▒▓█▓▒░░▒▓█▓▒░░▒▓█▓▒░░▒▓█▓▒░░▒▓█▓▒░        
░▒▓███████▓▒░ ░▒▓████████▓▒░░▒▓██████▓▒░  ░▒▓██████▓▒░ ░▒▓█▓▒░░▒▓█▓▒░      ░▒▓███████▓▒░ ░▒▓█▓▒░ ░▒▓██████▓▒░ ░▒▓████████▓▒░ 


    🎲 WELCOME TO BLOCK DICE ! 🎲
    No web site, no token, no coin, no stinky human sweat and no lies.
    I give you this ✨blessed✨ contract to interact with.

    🕹️ HOW TO PLAY 🕹️
    1️⃣ Pick a number between 1 and 6.
    2️⃣ Pay the entry amount. (Don’t worry, it's just your coffee money!)
    3️⃣ Roll the dice and pray to the blockchain gods.
    4️⃣ Guess correctly? 💸 Win your prize with multipliers!
    5️⃣ Lose? Well, at least you tried.

    🎯 RULES 🎯
    - Only one game per block! (No spammy spam!)
    - Contracts are NOT allowed to play. (All bots needs work for Elon 🤖!)
    - Keep it fair, keep it fun, and may the odds be ever in your favor!

    🌟 Good luck ! 🌟


    Block Dice brought to you by .:: Crying McDonald's Employee ::..

*/                                                                                                                          
                                                                                                                             

contract LETS_PLAY_BLOCK_DICE {

    address internal Owner; 
    uint256 internal Min = 0.01 ether; 
    uint256 internal Max = 1.00 ether; 

    uint256 internal constant MaxRoll = 6; 
    uint256 public RewardMultiplier = 2 * 100; // 2X
   
    mapping(address => uint256) internal LastPlayed;
    
    uint256 public PlayCount; 
    struct Game {
        uint256 guess;
        uint256 roll;
        bool won;
        uint256 reward;
    }
    mapping(address => mapping(uint256 => Game)) public Plays;


    bool private Lock;   
    modifier NonReentrancy() {
        require(!Lock, "Reentrancy!");
        Lock = true;
        _;
        Lock = false;
    }
    modifier OnlyEOA() {
        require(msg.sender == tx.origin, "No contracts!");
        _;
    }

    modifier OnlyOwner() {
        require(msg.sender == Owner, "Only owner!");
        _;
    }

    constructor() {
        Owner = msg.sender; 
    }

    function Play(uint256 guess) OnlyEOA NonReentrancy external payable {
        
        require(msg.value >= Min, "Minimum");
        require(msg.value <= Max, "Maximum");
        require(guess >= 1 && guess <= MaxRoll, "Choose between 1 >< 6" );
        require(LastPlayed[msg.sender] < block.number, "One play per block");

        LastPlayed[msg.sender] = block.number;

        // Rolling...
        uint256 roll = (uint256(keccak256(abi.encodePacked(block.prevrandao, block.timestamp, msg.sender))) % MaxRoll) + 1;

        bool won;
        uint256 reward; 

        if (guess == roll) {
            // Player Wins...
            reward = (msg.value * RewardMultiplier) / 100;
            (bool sent, ) = payable(msg.sender).call{value: reward}("");
            require(sent, "Transfer failed");
            won = true;
        } 

        // Save Play
        Plays[msg.sender][PlayCount] = Game({
            guess: guess,
            roll: roll,
            won: won,
            reward: reward
        });
        PlayCount++;

    }

    function UpdateMinMax(uint256 min, uint256 max) OnlyOwner external {
        Min = min;
        Max = max;
    }

    function UpdateRewardMultiplier(uint256 rewardMultiplier) OnlyOwner external {
        RewardMultiplier = rewardMultiplier;
    }

    function RecoverAmount(uint256 amount) OnlyOwner external {
        payable(Owner).transfer(amount);
    }

    function RecoverAll() OnlyOwner external {
        payable(Owner).transfer(address(this).balance);
    }

    receive() external payable {}
}