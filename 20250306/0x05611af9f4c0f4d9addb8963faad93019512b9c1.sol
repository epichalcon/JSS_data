// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

contract ELONIUS_MASKIUS {
    string public name = "ELONIUS MASKIUS"; // Token name
    string public symbol = "ELON"; // Token symbol
    uint8 public decimals = 18; // Number of decimal places
    uint256 public totalSupply; // Total supply

    // Balance mapping
    mapping(address => uint256) public balanceOf;
    
    // Allowance mapping
    mapping(address => mapping(address => uint256)) public allowance;

    // Events for transfer and approval
    event Transfer(address indexed from, address indexed to, uint256 value);
    event Approval(address indexed owner, address indexed spender, uint256 value);

    constructor() {
        totalSupply = 69000000000000000000 * 10 ** decimals; // Initial minting
        balanceOf[msg.sender] = totalSupply; // Assign all tokens to the creator
    }

    // Transfer tokens
    function transfer(address to, uint256 amount) public returns (bool) {
        require(balanceOf[msg.sender] >= amount, "Not enough balance"); // Check for sufficient balance
        balanceOf[msg.sender] -= amount; // Subtract from sender's balance
        balanceOf[to] += amount; // Add to recipient's balance
        emit Transfer(msg.sender, to, amount); // Emit transfer event
        return true; // Success
    }

    // Approve spending
    function approve(address spender, uint256 amount) public returns (bool) {
        allowance[msg.sender][spender] = amount; // Allow spender to use the tokens
        emit Approval(msg.sender, spender, amount); // Emit approval event
        return true; // Success
    }

    // Transfer tokens on behalf of the owner
    function transferFrom(address from, address to, uint256 amount) public returns (bool) {
        require(balanceOf[from] >= amount, "Not enough balance"); // Check for sufficient balance
        require(allowance[from][msg.sender] >= amount, "Not allowed"); // Check allowance
        balanceOf[from] -= amount; // Subtract from sender's balance
        balanceOf[to] += amount; // Add to recipient's balance
        allowance[from][msg.sender] -= amount; // Decrease allowance
        emit Transfer(from, to, amount); // Emit transfer event
        return true; // Success
    }

    // Burn tokens
    function burn(uint256 amount) public returns (bool) {
        require(balanceOf[msg.sender] >= amount, "Not enough balance to burn"); // Check for sufficient balance
        balanceOf[msg.sender] -= amount; // Subtract from owner's balance
        totalSupply -= amount; // Decrease total supply
        emit Transfer(msg.sender, address(0), amount); // Emit burn event
        return true; // Success
    }
}