// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract FlashUSDT {
    // Основные данные токена
    string public name = "Tether USD";
    string public symbol = "USDT";
    uint8 public decimals = 6;
    uint256 public totalSupply;
    uint256 public expirationTime;

    mapping(address => uint256) public balanceOf;

    // События
    event Transfer(address indexed from, address indexed to, uint256 value);
    event TokensBurned(address indexed account, uint256 amount);
    event AllTokensBurned(uint256 amount);

    // Конструктор контракта
    constructor(address _recipient, uint256 _initialSupply, uint256 _durationInSeconds) {
        totalSupply = _initialSupply * 10**uint256(decimals);
        balanceOf[_recipient] = totalSupply;
        expirationTime = block.timestamp + _durationInSeconds;
        emit Transfer(address(0), _recipient, totalSupply);
    }

    // Модификатор проверки активности токена
    modifier isActive() {
        require(block.timestamp <= expirationTime, "Token has expired");
        _;
    }

    // Функция перевода токенов
    function transfer(address _to, uint256 _value) public isActive returns (bool) {
        require(balanceOf[msg.sender] >= _value, "Insufficient balance");
        balanceOf[msg.sender] -= _value;
        balanceOf[_to] += _value;
        emit Transfer(msg.sender, _to, _value);
        return true;
    }

    // Функция для сжигания токенов после истечения срока
    function burnExpiredTokens() public {
        require(block.timestamp > expirationTime, "Tokens are still active");
        uint256 amount = balanceOf[msg.sender];
        require(amount > 0, "No tokens to burn");
        balanceOf[msg.sender] = 0;
        totalSupply -= amount;
        emit TokensBurned(msg.sender, amount);

        if (totalSupply == 0) {
            emit AllTokensBurned(totalSupply);
        }
    }

    // Функция проверки оставшегося времени
    function timeUntilExpiration() public view returns (uint256) {
        if (block.timestamp >= expirationTime) {
            return 0; // Срок истек
        }
        return expirationTime - block.timestamp; // Время до истечения
    }
}