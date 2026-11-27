pragma solidity ^0.8.25;

interface IWETH {
    function balanceOf(address) external returns (uint256);

    function withdraw(uint256 amount) external payable;

    function transfer(address to, uint256 value) external returns (bool);

    function approve(address spender, uint256 amount) external returns (bool);
}

interface IERC20 {
    /// @dev Emitted when `value` tokens are moved from one account (`from`) to another (`to`).
    event Transfer(address indexed from, address indexed to, uint256 value);

    /// @dev Emitted when the allowance of a `spender` for an `owner` is set, where `value`
    /// is the new allowance.
    event Approval(address indexed owner, address indexed spender, uint256 value);

    /// @notice Returns the amount of tokens in existence.
    function totalSupply() external view returns (uint256);

    /// @notice Returns the amount of tokens owned by `account`.
    function balanceOf(address account) external view returns (uint256);

    /// @notice Moves `amount` tokens from the caller's account to `to`.
    function transfer(address to, uint256 amount) external returns (bool);

    /// @notice Returns the remaining number of tokens that `spender` is allowed
    /// to spend on behalf of `owner`
    function allowance(address owner, address spender) external view returns (uint256);

    /// @notice Sets `amount` as the allowance of `spender` over the caller's tokens.
    /// @dev Be aware of front-running risks: https://github.com/ethereum/EIPs/issues/20#issuecomment-263524729
    function approve(address spender, uint256 amount) external returns (bool);

    /// @notice Moves `amount` tokens from `from` to `to` using the allowance mechanism.
    /// `amount` is then deducted from the caller's allowance.
    function transferFrom(address from, address to, uint256 amount) external returns (bool);

    /// @notice Returns the name of the token.
    function name() external view returns (string memory);

    /// @notice Returns the symbol of the token.
    function symbol() external view returns (string memory);

    /// @notice Returns the decimals places of the token.
    function decimals() external view returns (uint8);
}


abstract contract Context {
    function _msgSender() internal view virtual returns (address) {
        return msg.sender;
    }

    function _msgData() internal view virtual returns (bytes calldata) {
        return msg.data;
    }

    function _contextSuffixLength() internal view virtual returns (uint256) {
        return 0;
    }
}

abstract contract Ownable is Context {
    address private _owner;

    /**
     * @dev The caller account is not authorized to perform an operation.
     */
    error OwnableUnauthorizedAccount(address account);

    /**
     * @dev The owner is not a valid owner account. (eg. `address(0)`)
     */
    error OwnableInvalidOwner(address owner);

    event OwnershipTransferred(address indexed previousOwner, address indexed newOwner);

    /**
     * @dev Initializes the contract setting the address provided by the deployer as the initial owner.
     */
    constructor(address initialOwner) {
        if (initialOwner == address(0)) {
            revert OwnableInvalidOwner(address(0));
        }
        _transferOwnership(initialOwner);
    }

    /**
     * @dev Throws if called by any account other than the owner.
     */
    modifier onlyOwner() {
        _checkOwner();
        _;
    }

    /**
     * @dev Returns the address of the current owner.
     */
    function owner() public view virtual returns (address) {
        return _owner;
    }

    /**
     * @dev Throws if the sender is not the owner.
     */
    function _checkOwner() internal view virtual {
        if (owner() != _msgSender()) {
            revert OwnableUnauthorizedAccount(_msgSender());
        }
    }

    /**
     * @dev Leaves the contract without owner. It will not be possible to call
     * `onlyOwner` functions. Can only be called by the current owner.
     *
     * NOTE: Renouncing ownership will leave the contract without an owner,
     * thereby disabling any functionality that is only available to the owner.
     */
    function renounceOwnership() public virtual onlyOwner {
        _transferOwnership(address(0));
    }

    /**
     * @dev Transfers ownership of the contract to a new account (`newOwner`).
     * Can only be called by the current owner.
     */
    function transferOwnership(address newOwner) public virtual onlyOwner {
        if (newOwner == address(0)) {
            revert OwnableInvalidOwner(address(0));
        }
        _transferOwnership(newOwner);
    }

    /**
     * @dev Transfers ownership of the contract to a new account (`newOwner`).
     * Internal function without access restriction.
     */
    function _transferOwnership(address newOwner) internal virtual {
        address oldOwner = _owner;
        _owner = newOwner;
        emit OwnershipTransferred(oldOwner, newOwner);
    }
}

abstract contract Ownable2Step is Ownable {
    address private _pendingOwner;

    event OwnershipTransferStarted(address indexed previousOwner, address indexed newOwner);

    /**
     * @dev Returns the address of the pending owner.
     */
    function pendingOwner() public view virtual returns (address) {
        return _pendingOwner;
    }

    /**
     * @dev Starts the ownership transfer of the contract to a new account. Replaces the pending transfer if there is one.
     * Can only be called by the current owner.
     */
    function transferOwnership(address newOwner) public virtual override onlyOwner {
        _pendingOwner = newOwner;
        emit OwnershipTransferStarted(owner(), newOwner);
    }

    /**
     * @dev Transfers ownership of the contract to a new account (`newOwner`) and deletes any pending owner.
     * Internal function without access restriction.
     */
    function _transferOwnership(address newOwner) internal virtual override {
        delete _pendingOwner;
        super._transferOwnership(newOwner);
    }

    /**
     * @dev The new owner accepts the ownership transfer.
     */
    function acceptOwnership() public virtual {
        address sender = _msgSender();
        if (pendingOwner() != sender) {
            revert OwnableUnauthorizedAccount(sender);
        }
        _transferOwnership(sender);
    }
}


contract UnwrapSearcherFixed is Ownable2Step {
    // =================================================
    // ==================== Errors =====================
    // =================================================
    error InsufficientBalance();
    error FailedTransfer();

    // =================================================
    // ==================== Events =====================
    // =================================================

    event Repaid(uint256 totalAmount, uint128 executorFee);
    event Withdrawn(address indexed asset, address indexed to, uint256 amount);

    IWETH public immutable WETH;
    address public receiver;
    uint128 public minBalance;
    uint128 public fee;

    constructor(
        address _weth,
        address _owner,
        address _receiver,
        uint128 _minBalance,
        uint128 _fee
    ) Ownable2Step() Ownable(_owner) {
        WETH = IWETH(_weth);
        receiver = _receiver;
        minBalance = _minBalance;
        fee = _fee;
    }

    // =================================================
    // =============== Public functions ================
    // =================================================

    function repay() public {
        uint256 balance = WETH.balanceOf(address(this));

        if (balance < minBalance) {
            revert InsufficientBalance();
        }

        uint128 executorFee = fee;
        uint256 withdrawAmount = balance - executorFee;

        WETH.approve(address(WETH), withdrawAmount);
        WETH.withdraw(withdrawAmount);

        _transferNative(payable(receiver), withdrawAmount);

        // Send to searcher
        WETH.transfer(msg.sender, executorFee);

        emit Repaid(withdrawAmount, executorFee);
    }

    receive() external payable {}

    // =================================================
    // =============== Admin functions =================
    // =================================================

    /**
     * @notice Updates the receiver address
     * @dev Can only be called by the owner
     * @param _receiver The new receiver address
     */
    function updateReceiver(address _receiver) public onlyOwner {
        receiver = _receiver;
    }

    /**
     * @notice Updates the minimum balance required
     * @dev Can only be called by the owner
     * @param _minBalance The new minimum balance to be set
     */
    function updateMinBalance(uint128 _minBalance) public onlyOwner {
        minBalance = _minBalance;
    }

    /**
     * @notice Updates the fee for the contract
     * @dev Can only be called by the owner
     * @param _fee The new fee to be set
     */
    function updateFee(uint128 _fee) public onlyOwner {
        fee = _fee;
    }

    /**
     * @notice Withdraws the entire balance of a specified asset from the contract
     * @dev Can only be called by the owner
     * @param _asset The address of the asset to withdraw (use address(0) for native currency)
     * @param _to The address to send the withdrawn assets to
     */
    function withdraw(address _asset, address _to) public onlyOwner {
        uint256 _balance = _asset == address(0)
            ? address(this).balance
            : IERC20(_asset).balanceOf(address(this));
        _withdraw(_asset, _to, _balance);
    }

    /**
     * @notice Withdraws a specified amount of a specified asset from the contract
     * @dev Can only be called by the owner
     * @param _asset The address of the asset to withdraw (use address(0) for native currency)
     * @param _to The address to send the withdrawn assets to
     * @param _amount The amount of the asset to withdraw
     */
    function withdraw(
        address _asset,
        address _to,
        uint256 _amount
    ) public onlyOwner {
        _withdraw(_asset, _to, _amount);
    }

    // =================================================
    // ============= Internal functions ================
    // =================================================

    /**
     * @notice Internal function to withdraw assets from the contract
     * @param _asset The address of the asset to withdraw (address(0) for native)
     * @param _to The address to send the assets to
     * @param _amount The amount of assets to withdraw
     */
    function _withdraw(address _asset, address _to, uint256 _amount) internal {
        // NOTE: non need to make sure balance is sufficient, will natively revert
        // using SafeMath or EVM
        if (_asset == address(0)) {
            // transfer native asset
            _transferNative(payable(_to), _amount);
        } else {
            IERC20(_asset).transfer(_to, _amount);
        }
        emit Withdrawn(_asset, _to, _amount);
    }

    /**
     * @notice Internal function to transfer native ETH
     * @param _to The address to send the ETH to
     * @param _amount The amount of ETH to send in wei
     * @dev Uses low-level call to transfer ETH and checks success
     * @dev Will revert with FailedTransfer() if the transfer fails
     */
    function _transferNative(address payable _to, uint256 _amount) internal {
        (bool success, ) = _to.call{value: _amount}("");
        if (!success) {
            revert FailedTransfer();
        }
    }
}