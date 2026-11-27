// SPDX-License-Identifier: MIT
pragma solidity ^0.8.28;

contract Forwarder {
    address public owner;
    address public destinationAddress;
    
    constructor(address _destinationAddress) {
        owner = msg.sender;
        destinationAddress = _destinationAddress;
    }
    
    receive() external payable {
        payable(destinationAddress).transfer(msg.value);
    }
}