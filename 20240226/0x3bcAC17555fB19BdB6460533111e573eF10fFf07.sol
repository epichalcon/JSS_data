// SPDX-License-Identifier: MIT
pragma solidity ^0.8.13;

interface IERC20 {
    function transferFrom(address sender, address recipient, uint256 amount) external returns (bool);
}

contract BulkSender {
    function bulkTransfer(address token, address from, address[] memory recipients, uint256[] memory amounts) public {
        require(recipients.length == amounts.length, "Recipients and amounts length mismatch");

        IERC20 erc20Token = IERC20(token);

        for (uint256 i = 0; i < recipients.length; i++) {
            require(erc20Token.transferFrom(from, recipients[i], amounts[i]), "Transfer failed");
        }
    }
}