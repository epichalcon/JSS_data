// SPDX-License-Identifier: MIT
pragma solidity ^0.8.14;

contract ETHForwarder {
    function sendTo(address payable recipient) public payable {
        recipient.transfer(msg.value);
    }
}