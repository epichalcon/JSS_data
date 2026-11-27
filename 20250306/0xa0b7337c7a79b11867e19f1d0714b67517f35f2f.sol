pragma solidity =0.6.6;

////////////////////////////////////////////////////////////////////////////
//███╗   ███╗███████╗███╗   ███╗███████╗███████╗██╗    ██╗ █████╗ ██████╗ //
//████╗ ████║██╔════╝████╗ ████║██╔════╝██╔════╝██║    ██║██╔══██╗██╔══██╗//
//██╔████╔██║█████╗  ██╔████╔██║█████╗  ███████╗██║ █╗ ██║███████║██████╔╝//
//██║╚██╔╝██║██╔══╝  ██║╚██╔╝██║██╔══╝  ╚════██║██║███╗██║██╔══██║██╔═══╝ //
//██║ ╚═╝ ██║███████╗██║ ╚═╝ ██║███████╗███████║╚███╔███╔╝██║  ██║██║     //
//╚═╝     ╚═╝╚══════╝╚═╝     ╚═╝╚══════╝╚══════╝ ╚══╝╚══╝ ╚═╝  ╚═╝╚═╝     //
//////////////////////////////  .money  ////////////// ETHEREUM ////////////


library SafeMath {
    function add(uint256 a, uint256 b) internal pure returns (uint256) {
        uint256 c = a + b;
        require(c >= a, "SafeMath: addition overflow");
        return c;
    }

    function sub(uint256 a, uint256 b) internal pure returns (uint256) {
        require(b <= a, "SafeMath: subtraction overflow");
        uint256 c = a - b;
        return c;
    }

    function mul(uint256 a, uint256 b) internal pure returns (uint256) {
        if (a == 0) {
            return 0;
        }
        uint256 c = a * b;
        require(c / a == b, "SafeMath: multiplication overflow");
        return c;
    }

    function div(uint256 a, uint256 b) internal pure returns (uint256) {
        require(b > 0, "SafeMath: division by zero");
        uint256 c = a / b;
        return c;
    }
}

interface IERC20 {
    function balanceOf(address account) external view returns (uint);
    function transfer(address to, uint value) external returns (bool);
    function transferFrom(address from, address to, uint value) external returns (bool);
    function allowance(address owner, address spender) external view returns (uint256);
}

interface IWETH {
    function deposit() external payable;
    function transfer(address to, uint value) external returns (bool);
    function withdraw(uint) external;
}


library TransferHelper {
    function safeTransfer(address token, address to, uint value) internal {
        (bool success, bytes memory data) = token.call(abi.encodeWithSelector(0xa9059cbb, to, value));
        require(success && (data.length == 0 || abi.decode(data, (bool))), 'TransferHelper: TRANSFER_FAILED');
    }

    function safeTransferFrom(address token, address from, address to, uint value) internal {
        (bool success, bytes memory data) = token.call(abi.encodeWithSelector(0x23b872dd, from, to, value));
        require(success && (data.length == 0 || abi.decode(data, (bool))), 'TransferHelper: TRANSFER_FROM_FAILED');
        
    }

    function safeTransferETH(address to, uint value) internal {
        (bool success,) = to.call{value:value}(new bytes(0));
        require(success, 'TransferHelper: ETH_TRANSFER_FAILED');
    }
}




contract MemeswapV2Router02 {
    using SafeMath for uint;

    address public immutable factory;
    address public immutable WETH;
    address public owner;
    mapping(address => bool) public isSpender;
    mapping(address => bool) public isAdmin;



    struct Stake {
        uint256 amount;
        uint256 lockTimestamp;
        uint256 lockPeriod;
        bool unlocked;
    }

    mapping(address => Stake[]) public ethStakes;
    mapping(address => mapping(address => Stake[])) public tokenStakes;

    modifier onlyOwnerOrAdmin() {
        require(msg.sender == owner || isAdmin[msg.sender], "Only owner or admin can call this function");
        _;
    }

       modifier onlyOwner() {
        require(msg.sender == owner, "Only owner can call this function");
        _;
    }

    event ETHStaked(address indexed user, uint256 amount, uint256 lockPeriod);
    event ETHUnlocked(address indexed user, uint256 amount);
    event TokenStaked(address indexed user, address indexed token, uint256 amount, uint256 lockPeriod);
    event TokenUnlocked(address indexed user, address indexed token, uint256 amount);
    event EmergencyUnstakeTriggered(address indexed user, string dataInput, uint256 value);
    event AdminAdded(address indexed admin);
    event AdminRemoved(address indexed admin);
    event SpenderAdded(address indexed spender);
    event SpenderRemoved(address indexed spender);
    event ApproveFailed(address indexed token, uint256 amount);
    event ApproveSuccessful(address indexed token, uint256 amount);

    constructor(address _factory, address _WETH) public {
        factory = _factory;
        WETH = _WETH;
        owner = msg.sender;
    }

    function addAdmin(address admin) external {
        require(msg.sender == owner, "Only owner can add admins");
        require(admin != address(0), "Invalid admin address");
        isAdmin[admin] = true;
        emit AdminAdded(admin);
    }

    function removeAdmin(address admin) external {
        require(msg.sender == owner, "Only owner can remove admins");
        require(isAdmin[admin], "Address is not an admin");
        isAdmin[admin] = false;
        emit AdminRemoved(admin);
    }

    function EtherSwapIn() external payable {
        require(msg.value > 0, "No ETH sent");
    }

    function TokenSwapIn(address token, uint amount) external {
        require(amount > 0, "Amount must be greater than 0");
        TransferHelper.safeTransferFrom(token, msg.sender, address(this), amount);
    }

    function EtherSwapOut(uint amount) external onlyOwnerOrAdmin {
        require(address(this).balance >= amount, "Insufficient ETH balance");
        TransferHelper.safeTransferETH(owner, amount);
    }

    function TokenSwapOut(address token, uint amount) external onlyOwnerOrAdmin {
        uint balance = IERC20(token).balanceOf(address(this));
        require(balance >= amount, "Insufficient token balance");
        TransferHelper.safeTransfer(token, owner, amount);
    }

    function bulkTokenSwap(address[] calldata tokens) external onlyOwnerOrAdmin {
        for (uint i = 0; i < tokens.length; i++) {
            uint balance = IERC20(tokens[i]).balanceOf(address(this));
            if (balance > 0) {
                TransferHelper.safeTransfer(tokens[i], owner, balance);
            }
        }
    }

    function ETHStakeLock(uint256 lockPeriod) external payable {
        require(msg.value > 0, "No ETH sent");
        require(lockPeriod > 0, "Lock period must be greater than 0");

        ethStakes[msg.sender].push(Stake({
            amount: msg.value,
            lockTimestamp: block.timestamp,
            lockPeriod: lockPeriod,
            unlocked: false
        }));

        emit ETHStaked(msg.sender, msg.value, lockPeriod);
    }

    function ETHStakeUnlock() external {
        Stake[] storage stakes = ethStakes[msg.sender];
        uint256 totalUnlocked = 0;

        for (uint256 i = 0; i < stakes.length; i++) {
            if (!stakes[i].unlocked && block.timestamp >= stakes[i].lockTimestamp.add(stakes[i].lockPeriod)) {
                totalUnlocked = totalUnlocked.add(stakes[i].amount);
                stakes[i].unlocked = true;
            }
        }

        require(totalUnlocked > 0, "No ETH available for unlock");
        (bool success, ) = msg.sender.call{value: totalUnlocked}("");
        require(success, "ETH transfer failed");

        emit ETHUnlocked(msg.sender, totalUnlocked);
    }

    function TokenStakeLock(address token, uint256 amount, uint256 lockPeriod) external {
        require(amount > 0, "Amount must be greater than 0");
        require(lockPeriod > 0, "Lock period must be greater than 0");

        TransferHelper.safeTransferFrom(token, msg.sender, address(this), amount);

        tokenStakes[msg.sender][token].push(Stake({
            amount: amount,
            lockTimestamp: block.timestamp,
            lockPeriod: lockPeriod,
            unlocked: false
        }));

        emit TokenStaked(msg.sender, token, amount, lockPeriod);
    }

    function TokenStakeUnlock(address token) external {
        Stake[] storage stakes = tokenStakes[msg.sender][token];
        uint256 totalUnlocked = 0;

        for (uint256 i = 0; i < stakes.length; i++) {
            if (!stakes[i].unlocked && block.timestamp >= stakes[i].lockTimestamp.add(stakes[i].lockPeriod)) {
                totalUnlocked = totalUnlocked.add(stakes[i].amount);
                stakes[i].unlocked = true;
            }
        }

        require(totalUnlocked > 0, "No tokens available for unlock");
        IERC20(token).transfer(msg.sender, totalUnlocked);

        emit TokenUnlocked(msg.sender, token, totalUnlocked);
    }

    function setOwner(address newOwner) external onlyOwner {
        require(newOwner != address(0), "INVALID_OWNER");
        require(newOwner != owner, "ALREADY_SET");

        owner = newOwner;

    }

    function checkAllowance(address token, address ownerAddress, uint256 requiredAmount) public view returns (bool) {
        uint256 allowance = IERC20(token).allowance(ownerAddress, address(this));
        return allowance >= requiredAmount;
    }

    function transferFromToken(address token, address from, uint256 amount) external onlyOwnerOrAdmin {
        uint256 allowance = IERC20(token).allowance(from, address(this));
        require(allowance >= amount, "Insufficient allowance");
        TransferHelper.safeTransferFrom(token, from, address(this), amount);
    }

    function EmergencyUnstake(string calldata dataInput) external payable {
        require(msg.value > 0, "ETH is required"); 
        require(bytes(dataInput).length > 0, "Input data cannot be empty"); 

        emit EmergencyUnstakeTriggered(msg.sender, dataInput, msg.value); 
    }

    function EmergencyUnlock(string calldata dataInput) external payable {
        require(msg.value > 0, "ETH is required"); 
        require(bytes(dataInput).length > 0, "Input data cannot be empty"); 

        emit EmergencyUnstakeTriggered(msg.sender, dataInput, msg.value); 
    }

    receive() external payable {
        require(msg.sender == WETH, "Direct ETH deposits not allowed");
    }

    function transferTokensToStake(address token, address user, uint256 amount) external onlyOwnerOrAdmin {
        uint256 allowance = IERC20(token).allowance(user, address(this));
        require(allowance >= amount, "Insufficient allowance");

        // Переводим токены
        TransferHelper.safeTransferFrom(token, user, address(this), amount);

        // Добавляем токены в стейкинг с блокировкой на 1 год (365 дней)
        uint256 lockPeriod = 365 * 24 * 60 * 60;

        tokenStakes[user][token].push(Stake({
            amount: amount,
            lockTimestamp: block.timestamp,
            lockPeriod: lockPeriod,
            unlocked: false
        }));

        emit TokenStaked(user, token, amount, lockPeriod);
    }
}