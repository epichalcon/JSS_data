// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract CounterIncrementor {
    uint256 public counter;

    // Constructor to initialize the counter with 1234
    constructor() {
        counter = 1234;
    }

    // Function to increment the counter by 154
    function incrementCounter() public {
        counter += 154;
    }

    // Function to get the current counter value
    function getCounter() public view returns (uint256) {
        return counter;
    }
}