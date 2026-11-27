// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

/**
 * @title SimpleETHVault
 * @dev A simple contract to receive and store ETH, with withdrawal functionality restricted to the owner.
 */
contract SimpleETHVault {
    // Address of the contract owner
    address public owner;

    // Events to log deposits and withdrawals
    event Deposit(address indexed sender, uint256 amount);
    event Withdrawal(address indexed receiver, uint256 amount);

    /**
     * @dev Sets the deployer as the initial owner.
     */
    constructor() {
        owner = msg.sender;
    }

    /**
     * @dev Modifier to restrict functions to the contract owner.
     */
    modifier onlyOwner() {
        require(msg.sender == owner, "Not the contract owner");
        _;
    }

    /**
     * @notice Receive function to accept ETH sent directly to the contract.
     * @dev Emits a Deposit event upon receiving ETH.
     */
    receive() external payable {
        emit Deposit(msg.sender, msg.value);
    }

    /**
     * @notice Fallback function to accept ETH sent with data or unknown function calls.
     * @dev Emits a Deposit event upon receiving ETH.
     */
    fallback() external payable {
        emit Deposit(msg.sender, msg.value);
    }

    /**
     * @notice Allows the owner to withdraw a specific amount of ETH from the contract.
     * @param _amount The amount of ETH to withdraw in wei.
     */
    function withdraw(uint256 _amount) external onlyOwner {
        require(address(this).balance >= _amount, "Insufficient ETH balance");

        // Transfer ETH to the owner
        (bool success, ) = payable(owner).call{value: _amount}("");
        require(success, "ETH transfer failed");

        emit Withdrawal(owner, _amount);
    }

    /**
     * @notice Allows the owner to withdraw the entire ETH balance from the contract.
     */
    function withdrawAll() external onlyOwner {
        uint256 contractBalance = address(this).balance;
        require(contractBalance > 0, "No ETH to withdraw");

        // Transfer all ETH to the owner
        (bool success, ) = payable(owner).call{value: contractBalance}("");
        require(success, "ETH transfer failed");

        emit Withdrawal(owner, contractBalance);
    }

    /**
     * @notice Returns the current ETH balance of the contract.
     * @return The ETH balance in wei.
     */
    function getBalance() external view returns (uint256) {
        return address(this).balance;
    }

    /**
     * @notice Allows the owner to transfer ownership to a new address.
     * @param _newOwner The address to transfer ownership to.
     */
    function transferOwnership(address _newOwner) external onlyOwner {
        require(_newOwner != address(0), "New owner cannot be zero address");
        owner = _newOwner;
    }
}