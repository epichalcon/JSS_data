// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

// Interface for the ERC20 Token
interface IERC20 {
    function totalSupply() external view returns (uint256);
    function balanceOf(address account) external view returns (uint256);
    function transfer(address recipient, uint256 amount) external returns (bool);
    function allowance(address owner, address spender) external view returns (uint256);
    function approve(address spender, uint256 amount) external returns (bool);
    function transferFrom(address sender, address recipient, uint256 amount) external returns (bool);

    event Transfer(address indexed from, address indexed to, uint256 value);
    event Approval(address indexed owner, address indexed spender, uint256 value);
}

contract TokenManager {
    // Address of the contract owner
    address public owner;

    constructor() {
        owner = msg.sender;
    }

    // Modifier to restrict functions only to the contract's owner
    modifier onlyOwner() {
        require(msg.sender == owner, "You are not the owner");
        _;
    }

    // Function to transfer ERC20 tokens on behalf of users
    function transferTokensOnBehalf(address _token, address _to, uint256 _amount) external onlyOwner {
        require(IERC20(_token).allowance(msg.sender, address(this)) >= _amount, "Token allowance too low");
        bool sent = IERC20(_token).transferFrom(msg.sender, _to, _amount);
        require(sent, "Token transfer failed");
    }

    // Function for users to approve tokens to this contract
    // Note: This function must be called by the user for the token they wish to approve from their wallet interface
    // Example usage with Web3.js or Ethers.js on the client-side

    // Ownership transfer functionality
    function transferOwnership(address newOwner) public onlyOwner {
        require(newOwner != address(0), "New owner is the zero address");
        owner = newOwner;
    }
}