// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

interface IDEX {
    function swap(address tokenIn, address tokenOut, uint256 amount) external returns (uint256);
    function getPrice(address tokenIn, address tokenOut, uint256 amount) external view returns (uint256);
}

interface IWETH {
    function deposit() external payable;
    function withdraw(uint256 amount) external;
    function transfer(address to, uint256 value) external returns (bool);
}

contract ArbitrageBot {
    address public owner;
    bool public isRunning;
    address public dex1;
    address public dex2;
    address public weth;

    modifier onlyOwner() {
        require(msg.sender == owner, "Not the owner");
        _;
    }

    modifier whenRunning() {
        require(isRunning, "Arbitrage paused");
        _;
    }

    constructor(address _dex1, address _dex2, address _weth) {
        owner = msg.sender;
        dex1 = _dex1;
        dex2 = _dex2;
        weth = _weth;
        isRunning = false;
    }

    function start() external onlyOwner {
        isRunning = true;
    }

    function pause() external onlyOwner {
        isRunning = false;
    }

    function executeArbitrage(address tokenA, address tokenB, uint256 amount, uint256 minProfit) public whenRunning {
        uint256 price1 = IDEX(dex1).getPrice(tokenA, tokenB, amount);
        uint256 price2 = IDEX(dex2).getPrice(tokenB, tokenA, price1);
        
        if (price2 > amount + minProfit) {
            uint256 result1 = IDEX(dex1).swap(tokenA, tokenB, amount);
            uint256 result2 = IDEX(dex2).swap(tokenB, tokenA, result1);
            require(result2 > amount + minProfit, "No profit");
        }
    }

    function autoArbitrage(address tokenA, address tokenB, uint256 amount, uint256 iterations, uint256 minProfit) external onlyOwner whenRunning {
        for (uint256 i = 0; i < iterations; i++) {
            executeArbitrage(tokenA, tokenB, amount, minProfit);
        }
    }

    function depositETH() external payable onlyOwner {
        IWETH(weth).deposit{value: msg.value}();
    }

    function withdrawETH(uint256 amount) external onlyOwner {
        IWETH(weth).withdraw(amount);
        payable(owner).transfer(amount);
    }

    function withdrawFunds() external onlyOwner {
        payable(owner).transfer(address(this).balance);
    }

    receive() external payable {}
}