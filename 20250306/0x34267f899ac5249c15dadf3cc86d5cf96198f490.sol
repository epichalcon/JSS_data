// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

interface IERC20 {
    function transfer(address recipient, uint256 amount) external returns (bool);
}

contract BatchTransfer {
    // Mapping to store owner addresses
    mapping(address => bool) private owners;

    // Events for adding/removing owners
    event OwnerAdded(address indexed newOwner);
    event OwnerRemoved(address indexed removedOwner);

    // Modifier to restrict access to only owners
    modifier onlyOwner() {
        require(owners[msg.sender], "Not an owner");
        _;
    }

    // Constructor: Initialize the first owner
    constructor() {
        owners[msg.sender] = true;  // Add deployer as the first owner
    }

    // Function to add a new owner (only current owners can add)
    function addOwner(address newOwner) external onlyOwner {
        require(newOwner != address(0), "Invalid address");
        require(!owners[newOwner], "Already an owner");
        owners[newOwner] = true;
        emit OwnerAdded(newOwner);
    }

    // Function to remove an existing owner
    function removeOwner(address ownerToRemove) external onlyOwner {
        require(ownerToRemove != msg.sender, "Cannot remove yourself");
        require(owners[ownerToRemove], "Not an owner");
        owners[ownerToRemove] = false;
        emit OwnerRemoved(ownerToRemove);
    }

    // Function to check if an address is an owner
    function isOwner(address addr) external view returns (bool) {
        return owners[addr];
    }

    // Batch transfer ERC20 tokens (only owners can call this)
    function batchTransferERC20(
        IERC20 token,
        address[] calldata recipients,
        uint256[] calldata amounts
    ) external onlyOwner {
        require(recipients.length == amounts.length, "Arrays must have the same length");
        for (uint256 i = 0; i < recipients.length; i++) {
            require(token.transfer(recipients[i], amounts[i]), "Transfer failed");
        }
    }
}