// SPDX-License-Identifier: GPL-3.0
pragma solidity 0.8.22;

contract SimpleStorage {
    uint8 private Strg;

    function store(uint8 _number) external {
       Strg = _number;
    }

    function get() external view returns (uint8) {
        return Strg;
    }
}