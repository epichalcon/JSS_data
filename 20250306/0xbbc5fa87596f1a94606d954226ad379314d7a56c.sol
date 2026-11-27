// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract TheFelon {
    string public name = "THE FELON";
    string public symbol = "FELON";
    uint8 public decimals = 18;
    uint256 public totalSupply = 500000000000 * (10 ** uint256(decimals)); // 500 billion tokens

    mapping(address => uint256) public balanceOf;
    address public owner;

    constructor() {
        owner = msg.sender; // The contract creator is the owner
        balanceOf[owner] = 100000000000 * (10 ** uint256(decimals)); // 100 billion tokens to the creator
        balanceOf[address(this)] = totalSupply - balanceOf[owner]; // Remaining tokens stay in the contract
    }

    event Transfer(address indexed from, address indexed to, uint256 value);

    function transfer(address to, uint256 value) public returns (bool success) {
        require(balanceOf[msg.sender] >= value, "Insufficient balance");
        balanceOf[msg.sender] -= value;
        balanceOf[to] += value;
        emit Transfer(msg.sender, to, value);
        return true;
    }
}