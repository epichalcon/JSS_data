// SPDX-License-Identifier: MIT
pragma solidity >=0.8.2 <0.9.0;

contract FATstacks {

    address payable public owner; 
    
    constructor() {
        owner = payable(msg.sender); 
    }

    function deposit() public payable {
        // No specific action needed for deposit, funds are automatically added to the contract balance
    }

    function getBalance() public view returns (uint) {
        return address(this).balance;
    }
}