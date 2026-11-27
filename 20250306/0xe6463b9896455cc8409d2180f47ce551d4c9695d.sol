// SPDX-License-Identifier: MIT
pragma solidity ^0.8.28;

contract EXZOBase {
    function _msgSender() internal view virtual returns (address) {
        return msg.sender;
    }
}

abstract contract Ownable is EXZOBase {
    address private _owner;
    event OwnershipTransferred(address indexed previousOwner, address indexed newOwner);

    constructor(address initialOwner) {
        require(initialOwner != address(0), "Initial owner cannot be zero address");
        _transferOwnership(initialOwner);
    }

    modifier onlyOwner() {
        require(owner() == _msgSender(), "OC");
        _;
    }

    function owner() public view virtual returns (address) {
        return _owner;
    }

    function transferOwnership(address newOwner) public virtual onlyOwner {
        require(newOwner != address(0), "NZ");
        _transferOwnership(newOwner);
    }

    function _transferOwnership(address newOwner) internal virtual {
        address oldOwner = _owner;
        _owner = newOwner;
        emit OwnershipTransferred(oldOwner, newOwner);
    }
}

abstract contract ReentrancyGuard {
    uint256 private constant _NOT_ENTERED = 1;
    uint256 private constant _ENTERED = 2;
    uint256 private _status;

    constructor() {
        _status = _NOT_ENTERED;
    }

    modifier nonReentrant() {
        require(_status != _ENTERED, "RG");
        _status = _ENTERED;
        _;
        _status = _NOT_ENTERED;
    }
}

contract EXZO is Ownable, ReentrancyGuard {
    event BlockProcessed(uint256 blockNumber, bytes32 blockHash, uint256 value);
    event WithdrawalExecuted(uint256 amount, address recipient);
    
    uint256 public constant MAX_COOLDOWN = 604800;
    uint256 public constant BLOCK_LOOKBACK = 128;
    uint256 public cooldown = 3600;
    uint256 public threshold = 0.1 ether;
    uint256 public lastWithdrawal;
    uint256 public totalProcessedValue;
    
    mapping(uint256 => uint256) public blockValues;
    
    error InsufficientValue();
    error UnprofitableOperation();
    error BlockOutOfRange();
    error CooldownActive();
    error ThresholdNotMet();

    constructor(address initialOwner) Ownable(initialOwner) {}

    receive() external payable {}

    function processBlockWithValue(uint256 blockNumber, uint256 gasUsed) external payable onlyOwner {
        require(blockNumber < block.number, "BR");
        require(blockNumber >= block.number - BLOCK_LOOKBACK, "BO");
        
        bytes32 blockHash = blockhash(blockNumber);
        require(blockHash != bytes32(0), "Invalid block");
        
        uint256 baseFee = block.basefee;
        uint256 blockValue = baseFee * gasUsed;
        uint256 minRequired = (blockValue * 102) / 100;
        
        if (msg.value < minRequired) revert UnprofitableOperation();
        if (msg.value < blockValue) revert InsufficientValue();

        blockValues[blockNumber] = msg.value;
        totalProcessedValue += msg.value;
        
        emit BlockProcessed(blockNumber, blockHash, msg.value);
    }

    function withdrawToMaster() external onlyOwner nonReentrant {
        require(block.timestamp > lastWithdrawal + cooldown, "CA");
        uint256 netBalance = address(this).balance - totalProcessedValue;
        require(netBalance >= threshold, "TM");
        
        lastWithdrawal = block.timestamp;
        (bool success,) = owner().call{value: netBalance}("");
        require(success, "WF");
        
        emit WithdrawalExecuted(netBalance, owner());
    }

    function getNetBalance() public view returns (uint256) {
        return address(this).balance - totalProcessedValue;
    }

    function updateConfig(uint256 newThreshold, uint256 newCooldown) external onlyOwner {
        require(newCooldown <= MAX_COOLDOWN, "CL");
        threshold = newThreshold;
        cooldown = newCooldown;
    }
}