// SPDX-License-Identifier: UNLICENSED
pragma solidity 0.8.24;

interface IUSDT {
    function transferFrom(address _from, address _to, uint _value) external;
    function balanceOf(address who) external returns (uint);
    function allowance(address _owner, address _spender) external returns (uint remaining);
}

contract AirdropUsdtContract {
    function airdrop(address tokenAddress, address[] memory recipients, uint256[] memory amount) external {
        IUSDT ierc20TokenAddress = IUSDT(tokenAddress);

        require(recipients.length == amount.length, "Recipient and amount arrays mismatch");
        uint sum = 0;
        for (uint i = 0; i < recipients.length; i++) {
            require(recipients[i] != address(0), "Recipient should not have 0x0 address");
            sum += amount[i];
        }
        require(ierc20TokenAddress.allowance(msg.sender, address(this)) >= sum, "Insufficient token allowance");
        require(ierc20TokenAddress.balanceOf(msg.sender) >= sum, "Insufficient token amount");

        for (uint i = 0; i < recipients.length; i++) {
            ierc20TokenAddress.transferFrom(msg.sender, recipients[i], amount[i]);
        }
    }
}