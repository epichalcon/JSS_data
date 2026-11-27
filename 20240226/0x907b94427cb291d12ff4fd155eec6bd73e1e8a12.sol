pragma solidity ^0.5.10;

contract THBN {

    function hello() external pure returns(string memory) {
        return "hello";
    }

    function release() external {
        selfdestruct((msg.sender));
    } 
    
}