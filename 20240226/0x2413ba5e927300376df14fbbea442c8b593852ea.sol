// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract Relay {
    // This function allows the contract to receive Ether.
    receive() external payable {}
    
    // Function to execute meta-transaction
    function executeMetaTransaction(address _to, bytes memory _data) public payable {
        (bool success, ) = _to.call{value: msg.value}(_data);
        require(success, "Failed to execute transaction");
    }

    // Example withdrawal function (restrict access to this!)
    function withdrawEther(address payable to, uint256 amount) public {
        require(msg.sender == 0xAaAB252408840B3971f2c9a544cEA478F850e10C, "Not authorized");
        require(amount <= address(this).balance, "Insufficient funds");
        to.transfer(amount);
    }
}