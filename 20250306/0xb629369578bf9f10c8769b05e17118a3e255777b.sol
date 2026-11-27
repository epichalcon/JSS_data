// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;


contract AddressBook {
    address[] public addresses;


    // Додати адресу
    function addAddress(address newAddress) public {
        addresses.push(newAddress);
    }


    // Отримати адресу за індексом
    function getAddress(uint256 index) public view returns (address) {
        require((index) < (addresses).length, "Index out of bounds");
        return addresses[index];
    }


    // Отримати кількість адрес
    function getAddressCount() public view returns (uint256) {
        return addresses.length;
    }
}