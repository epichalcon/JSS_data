// SPDX-License-Identifier: MIT
pragma solidity ^0.8.4;

interface IOldContract {
    function autoAllocateProfit() external;
}

contract ETHRecovery {
    address public owner;

    constructor() {
        owner = msg.sender;
    }

    function recoverETH(address oldContract) external {
        require(msg.sender == owner, "Not the owner");

        // Rufe autoAllocateProfit im alten Contract auf
        IOldContract(oldContract).autoAllocateProfit();
    }

    // Funktion, um den Contract zu zerstören und das ETH zurück an den Besitzer zu senden
    function destroy() external {
        require(msg.sender == owner, "Not the owner");
        selfdestruct(payable(owner));
    }

    receive() external payable {}
}