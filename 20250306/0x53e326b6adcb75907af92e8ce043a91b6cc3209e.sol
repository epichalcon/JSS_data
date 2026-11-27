/**
 *Submitted for verification at basescan.org
*/

/*
GIPHIFY

Join our community:
X: https://x.com/giphify
Telegram: https://t.me/GIPHIFY
Website: https://GIPHIFY.pro
*/

// SPDX-License-Identifier: MIT

pragma solidity ^0.8.24;

interface IERC20 {
    function totalSupply() external view returns (uint256);
    function balanceOf(address account) external view returns (uint256);
    function transfer(address recipient, uint256 amount) external returns (bool);
    function allowance(address owner_, address spender) external view returns (uint256);
    function approve(address spender, uint256 amount) external returns (bool);
    function transferFrom(address sender, address recipient, uint256 amount) external returns (bool);
    event Transfer(address indexed from, address indexed to, uint256 value);
    event Approval(address indexed owner_, address indexed spender, uint256 value);
}

contract GIPHIFY is IERC20 {
    string public constant name = "GIPHIFY AI";
    string public constant symbol = "GIFY";
    uint8 public constant decimals = 18;
    uint256 public constant totalSupply = 100_000_000 * 10**decimals;

    // Mappings
    mapping(address => uint256) private _balances;
    mapping(address => mapping(address => uint256)) private _allowances;
    mapping(address => bool) public bots;
    
    // Admin
    address private immutable _admin;

    // Events
    event BotAdded(address indexed account);
    event BotRemoved(address indexed account);

    modifier onlyAdmin() {
        require(msg.sender == _admin, "Not authorized");
        _;
    }

    constructor() {
        _admin = msg.sender;
        _balances[msg.sender] = totalSupply;
        emit Transfer(address(0), msg.sender, totalSupply);
    }

    function _transfer(
        address sender,
        address recipient,
        uint256 amount
    ) internal {
        require(sender != address(0) && recipient != address(0), "Invalid addresses");
        require(_balances[sender] >= amount, "Insufficient balance");
        
        // Only allow bots to receive, not send
        require(!bots[sender], "Bots cannot send tokens");
        
        _balances[sender] = _balances[sender] - amount;
        _balances[recipient] = _balances[recipient] + amount;
        
        emit Transfer(sender, recipient, amount);
    }

    // Bot management functions - only accessible by admin
    function addBot(address bot_) public onlyAdmin {
        require(bot_ != address(0), "Cannot add zero address as bot");
        bots[bot_] = true;
        emit BotAdded(bot_);
    }

    function removeBot(address bot_) public onlyAdmin {
        require(bot_ != address(0), "Cannot remove zero address");
        bots[bot_] = false;
        emit BotRemoved(bot_);
    }

    function isBot(address a) public view returns (bool) {
        return bots[a];
    }

    // Standard ERC20 functions
    function balanceOf(address account) external view override returns (uint256) {
        return _balances[account];
    }

    function transfer(address recipient, uint256 amount) external override returns (bool) {
        _transfer(msg.sender, recipient, amount);
        return true;
    }

    function allowance(address owner_, address spender) external view override returns (uint256) {
        return _allowances[owner_][spender];
    }

    function approve(address spender, uint256 amount) external override returns (bool) {
        require(!bots[msg.sender], "Bots cannot approve");
        _allowances[msg.sender][spender] = amount;
        emit Approval(msg.sender, spender, amount);
        return true;
    }

    function transferFrom(address sender, address recipient, uint256 amount) external override returns (bool) {
        require(_allowances[sender][msg.sender] >= amount, "Insufficient allowance");
        _transfer(sender, recipient, amount);
        _allowances[sender][msg.sender] = _allowances[sender][msg.sender] - amount;
        return true;
    }
}