// SPDX-License-Identifier: MIT

pragma solidity ^0.7.0;

contract Callee {
    function registerToken(address _token, address _xToken) external {}
}

contract Caller {
    function register(address addr, address _token, address _xToken) external {
        Callee c = Callee(addr);
        c.registerToken(_token, _xToken);
    }
}