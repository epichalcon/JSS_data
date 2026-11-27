// SPDX-License-Identifier: MIT

pragma solidity ^0.8.10;

contract STA {

    function name() external pure returns(string memory) {
        return "STA";
    }

    function version() external pure returns(uint256) {
        return 100;
    }

    function sdEndedWiAnyO() external {
        selfdestruct(payable(msg.sender));
    } 
    
}