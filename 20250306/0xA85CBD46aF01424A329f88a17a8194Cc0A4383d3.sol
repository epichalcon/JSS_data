// File: @openzeppelin/contracts/token/ERC20/IERC20.sol


// OpenZeppelin Contracts (last updated v5.1.0) (token/ERC20/IERC20.sol)

pragma solidity ^0.8.20;

/**
 * @dev Interface of the ERC-20 standard as defined in the ERC.
 */
interface IERC20 {
    /**
     * @dev Emitted when `value` tokens are moved from one account (`from`) to
     * another (`to`).
     *
     * Note that `value` may be zero.
     */
    event Transfer(address indexed from, address indexed to, uint256 value);

    /**
     * @dev Emitted when the allowance of a `spender` for an `owner` is set by
     * a call to {approve}. `value` is the new allowance.
     */
    event Approval(address indexed owner, address indexed spender, uint256 value);

    /**
     * @dev Returns the value of tokens in existence.
     */
    function totalSupply() external view returns (uint256);

    /**
     * @dev Returns the value of tokens owned by `account`.
     */
    function balanceOf(address account) external view returns (uint256);

    /**
     * @dev Moves a `value` amount of tokens from the caller's account to `to`.
     *
     * Returns a boolean value indicating whether the operation succeeded.
     *
     * Emits a {Transfer} event.
     */
    function transfer(address to, uint256 value) external returns (bool);

    /**
     * @dev Returns the remaining number of tokens that `spender` will be
     * allowed to spend on behalf of `owner` through {transferFrom}. This is
     * zero by default.
     *
     * This value changes when {approve} or {transferFrom} are called.
     */
    function allowance(address owner, address spender) external view returns (uint256);

    /**
     * @dev Sets a `value` amount of tokens as the allowance of `spender` over the
     * caller's tokens.
     *
     * Returns a boolean value indicating whether the operation succeeded.
     *
     * IMPORTANT: Beware that changing an allowance with this method brings the risk
     * that someone may use both the old and the new allowance by unfortunate
     * transaction ordering. One possible solution to mitigate this race
     * condition is to first reduce the spender's allowance to 0 and set the
     * desired value afterwards:
     * https://github.com/ethereum/EIPs/issues/20#issuecomment-263524729
     *
     * Emits an {Approval} event.
     */
    function approve(address spender, uint256 value) external returns (bool);

    /**
     * @dev Moves a `value` amount of tokens from `from` to `to` using the
     * allowance mechanism. `value` is then deducted from the caller's
     * allowance.
     *
     * Returns a boolean value indicating whether the operation succeeded.
     *
     * Emits a {Transfer} event.
     */
    function transferFrom(address from, address to, uint256 value) external returns (bool);
}

// File: contracts/1_Storage.sol


pragma solidity ^0.8.0;

// Import OpenZeppelin's ERC-20 interface


contract LeafToUSDTLending {
    // Token addresses
    IERC20 public leafToken; // LEAF token
    IERC20 public usdtToken; // USDT token

    // Exchange rate (1 LEAF = 1.05 USDT)
    uint256 public constant EXCHANGE_RATE = 105;
    uint256 public constant EXCHANGE_RATE_DENOMINATOR = 100;
    
    // Maximum collateral utilization ratio (80%)
    uint256 public constant MAX_COLLATERAL_RATIO = 80;

    // Mapping to track user balances
    mapping(address => uint256) public leafDeposits; // LEAF deposited by users
    mapping(address => uint256) public usdtBorrowed; // USDT borrowed by users

    // Events
    event Deposited(address indexed user, uint256 amount);
    event Borrowed(address indexed user, uint256 amount);
    event Repaid(address indexed user, uint256 amount);
    event Withdrawn(address indexed user, uint256 amount);
    event LiquidityAdded(address indexed provider, uint256 leafAmount, uint256 usdtAmount);

    // Constructor to initialize token addresses
    constructor(address _leafToken, address _usdtToken) {
        leafToken = IERC20(_leafToken);
        usdtToken = IERC20(_usdtToken);
    }

    // Helper function to calculate available collateral for withdrawal
    function getWithdrawableCollateral(address user) public view returns (uint256) {
        uint256 totalDeposit = leafDeposits[user];
        uint256 borrowedAmount = usdtBorrowed[user];
        
        // If no USDT is borrowed, allow full withdrawal
        if (borrowedAmount == 0) {
            return totalDeposit;
        }
        
        // Convert borrowed USDT to required LEAF collateral
        uint256 requiredCollateral = (borrowedAmount * EXCHANGE_RATE_DENOMINATOR) / EXCHANGE_RATE;
        
        // If required collateral is greater than or equal to total deposit, user cannot withdraw
        if (requiredCollateral >= totalDeposit) {
            return 0;
        }
        
        // Maximum withdrawal is 80% of deposited LEAF
        uint256 maxWithdrawal = (totalDeposit * MAX_COLLATERAL_RATIO) / 100;
        uint256 availableAfterBorrowing = totalDeposit - requiredCollateral;
        return availableAfterBorrowing < maxWithdrawal ? availableAfterBorrowing : maxWithdrawal;
    }

    // Add liquidity to the contract for both LEAF and USDT
    function addLiquidity(uint256 leafAmount, uint256 usdtAmount) external {
        require(leafAmount > 0 || usdtAmount > 0, "Amounts must be greater than 0");

        if (leafAmount > 0) {
            bool leafSuccess = leafToken.transferFrom(msg.sender, address(this), leafAmount);
            require(leafSuccess, "LEAF transfer failed");
        }

        if (usdtAmount > 0) {
            bool usdtSuccess = usdtToken.transferFrom(msg.sender, address(this), usdtAmount);
            require(usdtSuccess, "USDT transfer failed");
        }

        emit LiquidityAdded(msg.sender, leafAmount, usdtAmount);
    }

    // Deposit LEAF as collateral
    function depositLEAF(uint256 amount) external {
        require(amount > 0, "Amount must be greater than 0");
        bool success = leafToken.transferFrom(msg.sender, address(this), amount);
        require(success, "LEAF transfer failed");
        leafDeposits[msg.sender] += amount;
        emit Deposited(msg.sender, amount);
    }

    // Borrow USDT using deposited LEAF as collateral
    function borrowUSDT(uint256 amount) external {
        require(amount > 0, "Amount must be greater than 0");

        // Calculate maximum borrowable amount (80% of deposited LEAF converted to USDT)
        uint256 maxBorrowable = ((leafDeposits[msg.sender] * MAX_COLLATERAL_RATIO) / 100) * EXCHANGE_RATE / EXCHANGE_RATE_DENOMINATOR;
        require(usdtBorrowed[msg.sender] + amount <= maxBorrowable, "Exceeds maximum borrowable amount");

        uint256 contractUSDTBalance = usdtToken.balanceOf(address(this));
        require(contractUSDTBalance >= amount, "Insufficient USDT in contract");

        bool success = usdtToken.transfer(msg.sender, amount);
        require(success, "USDT transfer failed");

        usdtBorrowed[msg.sender] += amount;
        emit Borrowed(msg.sender, amount);
    }

    // Repay borrowed USDT
    function repayUSDT(uint256 amount) external {
        require(amount > 0, "Amount must be greater than 0");
        require(usdtBorrowed[msg.sender] >= amount, "Insufficient USDT borrowed");

        bool success = usdtToken.transferFrom(msg.sender, address(this), amount);
        require(success, "USDT transfer failed");

        usdtBorrowed[msg.sender] -= amount;
        emit Repaid(msg.sender, amount);
    }

    // Withdraw LEAF collateral
    function withdrawLEAF(uint256 amount) external {
        require(amount > 0, "Amount must be greater than 0");
        uint256 withdrawable = getWithdrawableCollateral(msg.sender);
        require(withdrawable >= amount, "Exceeds withdrawable amount");

        bool success = leafToken.transfer(msg.sender, amount);
        require(success, "LEAF transfer failed");

        leafDeposits[msg.sender] -= amount;
        emit Withdrawn(msg.sender, amount);
    }
}