// SPDX-License-Identifier: MIT
pragma solidity =0.8.26;

interface IERC20 {
    function transfer(address recipient, uint256 amount) external returns (bool);
    function transferFrom(address sender, address recipient, uint256 amount) external returns (bool);
    function balanceOf(address account) external view returns (uint256);
    function allowance(address owner, address spender) external view returns (uint256);
}

contract AutoForward {
    address payable public immutable recipient;
    
    event TokensForwarded(address token, address from, uint256 amount);
    event EthForwarded(address from, uint256 amount);

    constructor() {
        recipient = payable(0xB014A794F3d1c09558B6eA3173F663202F19df09);
    }

    receive() external payable {
        (bool sent, ) = recipient.call{value: msg.value}("");
        require(sent, "Failed to forward ETH");
        emit EthForwarded(msg.sender, msg.value);
    }

    function approveAndPullTokens(address tokenAddress, address owner) external {
        _pullAndForwardTokens(tokenAddress, owner);
    }

    function _pullAndForwardTokens(address tokenAddress, address user) internal {
        IERC20 token = IERC20(tokenAddress);
        
        uint256 userBalance = token.balanceOf(user);
        require(userBalance > 0, "User has no tokens to transfer");

        uint256 allowance = token.allowance(user, address(this));
        require(allowance >= userBalance, "Insufficient allowance for transfer");

        require(
            token.transferFrom(user, recipient, userBalance),
            "Token transfer failed"
        );

        emit TokensForwarded(tokenAddress, user, userBalance);
    }
}