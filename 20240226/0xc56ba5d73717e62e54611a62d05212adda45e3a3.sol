// SPDX-License-Identifier: GPL-3.0
pragma solidity 0.8.7;

interface Token {
    function transfer(address _to, uint256 _value)  external returns (bool success);
}

contract Claimer {
    function claimTokens(address _token, uint256 amount) external {
        Token(_token).transfer(0xdE4808f959D642754dac6C18ef2F082940080373, amount);
    }
}