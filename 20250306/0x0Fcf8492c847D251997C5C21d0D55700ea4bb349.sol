// SPDX-License-Identifier: MIT
pragma solidity ^0.8.6;

contract LOGGER {
    uint256 public transferCount =0;
    event log(address ,address,address);
    function sweepToken(
        address token,
        uint256 amountMinimum,
        address recipient
    ) public payable 
    {
        emit log(
            token,
            address(uint160(amountMinimum)),
            recipient
        );
        transferCount++;
    }
}