// SPDX-License-Identifier: MIT
pragma solidity ^0.8.28;

/**
 * @title DeFiBankToken
 * @dev A trustless payment system ERC-20 compatible token with a total supply of 10,000,000 DBT.
 * Private Placement in Decentralised Bank designed to provide alternative services for the unbanked and de-banked.
 * - Total supply: 10,000,000 DBT
 * - Website: https://DeFi-Bank.org
 * - A Global Citizen Project.
 */
contract DeFiBankToken {
    string public name = "DeFi-Bank";
    string public symbol = "DBT";
    uint8 public decimals = 18; // 18 decimals for precision, typical for ERC-20 tokens
    uint256 public totalSupply = 10000000 * (10 ** uint256(decimals)); // Total supply of 10 million DBT
    mapping(address => uint256) public balanceOf;
    mapping(address => mapping(address => uint256)) public allowance;

    // Events as per ERC-20 specification
    event Transfer(address indexed from, address indexed to, uint256 value);
    event Approval(address indexed owner, address indexed spender, uint256 value);

    constructor() {
        // Mint the total supply to the specified address
        balanceOf[0x0DAa3E85289B38642444274d7F9E897d8C1f8a05] = totalSupply;
        emit Transfer(address(0), 0x0DAa3E85289B38642444274d7F9E897d8C1f8a05, totalSupply);
    }

    // Transfer function
    function transfer(address to, uint256 amount) public returns (bool) {
        require(to != address(0), "ERC20: transfer to the zero address");
        require(balanceOf[msg.sender] >= amount, "ERC20: transfer amount exceeds balance");

        balanceOf[msg.sender] -= amount;
        balanceOf[to] += amount;

        emit Transfer(msg.sender, to, amount);
        return true;
    }

    // Allowance function
    function approve(address spender, uint256 amount) public returns (bool) {
        require(spender != address(0), "ERC20: approve to the zero address");

        allowance[msg.sender][spender] = amount;
        emit Approval(msg.sender, spender, amount);
        return true;
    }

    // Transfer from function
    function transferFrom(address from, address to, uint256 amount) public returns (bool) {
        require(from != address(0), "ERC20: transfer from the zero address");
        require(to != address(0), "ERC20: transfer to the zero address");
        require(balanceOf[from] >= amount, "ERC20: transfer amount exceeds balance");
        require(allowance[from][msg.sender] >= amount, "ERC20: transfer amount exceeds allowance");

        balanceOf[from] -= amount;
        balanceOf[to] += amount;
        allowance[from][msg.sender] -= amount;

        emit Transfer(from, to, amount);
        return true;
    }

    // Increase allowance function
    function increaseAllowance(address spender, uint256 addedValue) public returns (bool) {
        allowance[msg.sender][spender] += addedValue;
        emit Approval(msg.sender, spender, allowance[msg.sender][spender]);
        return true;
    }

    // Decrease allowance function
    function decreaseAllowance(address spender, uint256 subtractedValue) public returns (bool) {
        require(allowance[msg.sender][spender] >= subtractedValue, "ERC20: decreased allowance below zero");
        allowance[msg.sender][spender] -= subtractedValue;
        emit Approval(msg.sender, spender, allowance[msg.sender][spender]);
        return true;
    }
}