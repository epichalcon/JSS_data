// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

interface IERC20 {
    function transfer(address recipient, uint256 amount) external returns (bool);
    function transferFrom(address sender, address recipient, uint256 amount) external returns (bool);
    function balanceOf(address account) external view returns (uint256);
}

contract ERC20WrapperDynamic {
    address public originalToken; // The ERC-20 token to be wrapped
    address public owner;        // Owner of the wrapper contract

    mapping(address => uint256) public wrappedBalances; // Keeps track of wrapped token balances

    event Wrapped(address indexed user, uint256 amount);   // Event emitted on wrapping
    event Unwrapped(address indexed user, uint256 amount); // Event emitted on unwrapping
    event TokenSet(address indexed token);                // Event emitted when the token is set

    constructor() {
        owner = msg.sender;
    }

    modifier onlyOwner() {
        require(msg.sender == owner, "Not the owner");
        _;
    }

    function setToken(address _originalToken) external onlyOwner {
        require(originalToken == address(0), "Token already set");
        require(_originalToken != address(0), "Invalid token address");
        originalToken = _originalToken;
        emit TokenSet(_originalToken);
    }

    function wrap(uint256 amount) external onlyOwner {
        require(originalToken != address(0), "Token not set");
        require(amount > 0, "Amount must be greater than 0");
        
        // Prevent dynamic token manipulation by ensuring successful transfer
        require(
            IERC20(originalToken).transferFrom(msg.sender, address(this), amount),
            "Token transfer failed"
        );

        // Verify the actual token balance in the contract matches expectations
        require(
            IERC20(originalToken).balanceOf(address(this)) >= wrappedBalances[msg.sender] + amount,
            "Token balance mismatch"
        );

        wrappedBalances[msg.sender] += amount;
        emit Wrapped(msg.sender, amount);
    }

    function unwrap(uint256 amount) external onlyOwner {
        require(originalToken != address(0), "Token not set");
        require(amount > 0, "Amount must be greater than 0");
        require(wrappedBalances[msg.sender] >= amount, "Insufficient wrapped balance");

        // Deduct balance before attempting transfer
        wrappedBalances[msg.sender] -= amount;

        // Ensure tokens are safely transferred back
        require(
            IERC20(originalToken).transfer(msg.sender, amount),
            "Token transfer failed"
        );
        emit Unwrapped(msg.sender, amount);
    }

    function getWrappedBalance(address account) external view returns (uint256) {
        return wrappedBalances[account];
    }

    // Restrict fallback and receive to prevent unwanted ETH transfers
    receive() external payable {
        revert("Contract does not accept Ether");
    }

    fallback() external payable {
        revert("Invalid call");
    }
}