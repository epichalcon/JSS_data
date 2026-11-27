// SPDX-License-Identifier: MIT
pragma solidity ^0.8.28;

contract EXZO {
    event TransactionBroadcast(address indexed sender, bytes rawTransaction);
    event BlockDetails(uint blockNumber, bytes32 blockHash, uint timestamp);
    event BalanceDetails(address indexed account, uint balance);
    event PendingTransactions(uint gasPrice);
    event MyValueUpdated(address indexed sender, uint newValue);

    uint public myValue;

    function broadcastTransaction(bytes memory rawTransaction) public {
        emit TransactionBroadcast(msg.sender, rawTransaction);
    }

    function getBlockDetails(uint blockNumber) public {
        bytes32 blockHash = blockhash(blockNumber);
        uint blockTimestamp = block.timestamp; // Block timestamp retrieval for specific block not straightforward in Solidity
        emit BlockDetails(blockNumber, blockHash, blockTimestamp);
    }

    function getBalance(address account) public {
        uint balance = account.balance;
        emit BalanceDetails(account, balance);
    }

    function getPendingTransactions() public {
        uint gasPrice = tx.gasprice; // Direct pending transaction count not accessible
        emit PendingTransactions(gasPrice);
    }

    function setMyValue(uint newValue) public {
        myValue = newValue;
        emit MyValueUpdated(msg.sender, newValue);
    }

    function getMyValue() public view returns (uint) {
        return myValue;
    }
}