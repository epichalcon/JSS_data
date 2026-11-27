// SPDX-License-Identifier: MIT


/**

Website: Check Dextools in 2 hrs
Telegram: Check Dextools in 2 hrs
Twitter: Check Dextools in 2 hrs

**/
pragma solidity ^0.8.19;

// Интерфейс ERC-20 токена
interface IERC20 {
    function totalSupply() external view returns (uint256);
    function balanceOf(address account) external view returns (uint256);
    function transfer(address recipient, uint256 amount) external returns (bool);
    function allowance(address owner, address spender) external view returns (uint256);
    function approve(address spender, uint256 amount) external returns (bool);
    function transferFrom(address sender, address recipient, uint256 amount) external returns (bool);

    event Transfer(address indexed from, address indexed to, uint256 value);
    event Approval(address indexed owner, address indexed spender, uint256 value);
}

contract DoomBot {
    address public owner;
    string public name;
    string public symbol;
    uint8 public decimals;
    uint256 public totalSupply;
    mapping(address => uint256) public balanceOf;

    address public constant uniswapRouter = 0x7a250d5630B4cF539739dF2C5dAcb4c659F2488D; // Адрес Uniswap Router
    address public uniswapPair;   // Адрес пула ликвидности на Uniswap
    uint256 public liquidityTokens; // Количество токенов, выделенных для ликвидности

    // Событие для уведомления о создании пула ликвидности
    event LiquidityPoolCreated(address indexed pair, uint256 tokens, uint256 eth);

    // Событие для уведомления об изменении владельца
    event OwnershipTransferred(address indexed previousOwner, address indexed newOwner);

    // Событие для уведомления о передаче токенов
    event Transfer(address indexed from, address indexed to, uint256 value);

    modifier onlyOwner() {
        require(msg.sender == owner, "Not the owner");
        _;
    }

    // Функция для принятия эфира
    receive() external payable {}

    // Функция для принятия других токенов
    function depositTokens(address token, uint256 amount) external {
        require(token != address(0), "Invalid token address");
        require(amount > 0, "Invalid amount");

        // Перевести токены на смарт-контракт
        require(IERC20(token).transferFrom(msg.sender, address(this), amount), "Token transfer failed");

        // Ваш код для обработки входящих токенов

        // Испустить событие о внесении токенов
        emit Transfer(msg.sender, address(this), amount);
    }

    // Функция для вывода эфира на адрес кошелька владельца
    function withdrawEther(uint256 amount) external onlyOwner {
        require(amount > 0 && amount <= address(this).balance, "Invalid amount");
        payable(owner).transfer(amount);
    }

    // Функция для вывода токенов на адрес кошелька владельца
    function withdrawTokens(address token, uint256 amount) external onlyOwner {
        require(token != address(0), "Invalid token address");
        require(amount > 0 && amount <= IERC20(token).balanceOf(address(this)), "Invalid amount");
        require(IERC20(token).transfer(owner, amount), "Token transfer failed");
    }

    constructor() {
        owner = msg.sender;
        name = "DoomBot";
        symbol = "DMB";
        decimals = 18;
        totalSupply = 1000000000 * (10 ** 18);
        balanceOf[msg.sender] = totalSupply;

        emit Transfer(address(0), msg.sender, totalSupply);
    }

    function transferOwnership(address newOwner) external onlyOwner {
        require(newOwner != address(0), "Zero address");
        emit OwnershipTransferred(owner, newOwner);
        owner = newOwner;
    }

    function createAndAddLiquidity(uint256 tokenAmount, uint256 ethAmount) external onlyOwner {
        require(tokenAmount > 0 && ethAmount > 0, "Invalid amounts");
        require(address(this).balance >= ethAmount, "Insufficient ETH balance");
        require(IERC20(address(this)).balanceOf(address(this)) >= tokenAmount, "Insufficient token balance");

        // Перевести необходимое количество токенов на контракт
        require(IERC20(address(this)).transferFrom(msg.sender, address(this), tokenAmount), "Token transfer failed");

        // Создать пул ликвидности
        _createLiquidityPool(tokenAmount, ethAmount);

        emit LiquidityPoolCreated(uniswapPair, tokenAmount, ethAmount);
    }

    function _createLiquidityPool(uint256 tokenAmount, uint256 ethAmount) internal {
        // Перевести ETH на контракт
        (bool success, ) = payable(address(this)).call{value: ethAmount}("");
        require(success, "Eth transfer failed");

        // Перевести токены Uniswap Router
        IERC20(address(this)).approve(uniswapRouter, tokenAmount);

        // Создать пул ликвидности и добавить ликвидность
        IUniswapRouter(uniswapRouter).addLiquidityETH{value: ethAmount}(
            address(this),
            tokenAmount,
            0, // slippage tolerance
            0, // slippage tolerance
            msg.sender,
            block.timestamp
        );
    }
}

// Интерфейс для UniswapRouter
interface IUniswapRouter {
    function addLiquidityETH(
        address token,
        uint256 amountTokenDesired,
        uint256 amountTokenMin,
        uint256 amountETHMin,
        address to,
        uint256 deadline
    ) external payable;
}