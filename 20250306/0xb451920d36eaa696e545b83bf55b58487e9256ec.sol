pragma solidity ^0.8.0;

contract Counter {
    uint256 internal counter;
    function increment() external {
        unchecked {// SPDX-License-Identifier: MIT

            ++counter;
        }
    }

    function getCurrent() external view returns(uint256) {
        return counter;
    }
}