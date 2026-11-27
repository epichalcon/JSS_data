// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract HotFartCoin {
    bytes32 public immutable name; // Use bytes32 for immutable variables
    string public constant symbol = "HFC";
    uint8 public constant decimals = 18;
    uint256 public totalSupply = 1000000 * (10 ** uint256(decimals));
    uint256 public transactionFee = 1; // 1% transaction fee

    mapping(address => uint256) public balanceOf;
    mapping(address => mapping(address => uint256)) public allowance;

    address public owner;
    bool private locked; // Mutex lock for preventing reentrancy

    event Transfer(address indexed from, address indexed to, uint256 value);
    event Approval(address indexed owner, address indexed spender, uint256 value);
    event Withdrawal(address indexed by, uint256 amount);

    modifier onlyOwner() {
        require(msg.sender == owner, "Caller is not the owner");
        _;
    }

    modifier noReentrant() {
        require(!locked, "Reentrant call detected");
        locked = true;
        _;
        locked = false;
    }

    constructor() {
        name = "HotFartCoin"; // Set the immutable name in bytes32 format
        owner = msg.sender; // Set the contract deployer as the owner
        balanceOf[msg.sender] = totalSupply; // Assign all tokens to the creator
    }

    /**
     * @dev Returns the name as a string.
     * @return The name of the token.
     */
    function getName() public view returns (string memory) {
        return string(abi.encodePacked(name));
    }

    /**
     * @dev Transfers tokens from the sender to the recipient.
     * Includes a transaction fee that is added to the contract balance.
     * @param to The recipient's address.
     * @param value The amount of tokens to transfer.
     * @return success True if the transfer is successful.
     */
    function transfer(address to, uint256 value) public noReentrant returns (bool success) {
        require(balanceOf[msg.sender] >= value, "Insufficient balance");

        uint256 fee = (value * transactionFee) / 100;
        uint256 amountToTransfer = value - fee;

        balanceOf[msg.sender] -= value;
        balanceOf[to] += amountToTransfer;
        balanceOf[address(this)] += fee; // Collect fee in the contract's balance

        emit Transfer(msg.sender, to, amountToTransfer);
        emit Transfer(msg.sender, address(this), fee);

        return true;
    }

    /**
     * @dev Approves an address to spend a specified amount of tokens on behalf of the sender.
     * @param spender The address authorized to spend the tokens.
     * @param value The amount of tokens approved.
     * @return success True if the approval is successful.
     */
    function approve(address spender, uint256 value) public returns (bool success) {
        allowance[msg.sender][spender] = value;
        emit Approval(msg.sender, spender, value);
        return true;
    }

    /**
     * @dev Transfers tokens from one address to another, using an allowance mechanism.
     * Deducts a transaction fee from the transferred amount.
     * @param from The address to transfer tokens from.
     * @param to The recipient's address.
     * @param value The amount of tokens to transfer.
     * @return success True if the transfer is successful.
     */
    function transferFrom(address from, address to, uint256 value) public noReentrant returns (bool success) {
        require(balanceOf[from] >= value, "Insufficient balance");
        require(allowance[from][msg.sender] >= value, "Allowance exceeded");

        uint256 fee = (value * transactionFee) / 100;
        uint256 amountToTransfer = value - fee;

        balanceOf[from] -= value;
        balanceOf[to] += amountToTransfer;
        balanceOf[address(this)] += fee; // Collect fee in the contract's balance
        allowance[from][msg.sender] -= value;

        emit Transfer(from, to, amountToTransfer);
        emit Transfer(from, address(this), fee);

        return true;
    }

    /**
     * @dev Allows the owner to withdraw the collected fees from the contract balance.
     * @param to The address to send the withdrawn fees.
     */
    function withdrawFees(address to) public onlyOwner noReentrant {
        uint256 contractBalance = balanceOf[address(this)];
        require(contractBalance > 0, "No fees to withdraw");

        balanceOf[address(this)] = 0;
        balanceOf[to] += contractBalance;

        emit Transfer(address(this), to, contractBalance);
        emit Withdrawal(to, contractBalance);
    }

    /**
     * @dev Allows users to withdraw accidentally sent ETH (if applicable).
     */
    function withdrawEther() public onlyOwner noReentrant {
        uint256 balance = address(this).balance;
        require(balance > 0, "No ETH to withdraw");

        payable(owner).transfer(balance);
    }
}