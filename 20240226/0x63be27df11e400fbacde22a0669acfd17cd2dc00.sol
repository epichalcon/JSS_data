// SPDX-License-Identifier: MIT

pragma solidity ^0.8.20;


abstract contract Initializable {
    /**
     * @dev Storage of the initializable contract.
     *
     * It's implemented on a custom ERC-7201 namespace to reduce the risk of storage collisions
     * when using with upgradeable contracts.
     *
     * @custom:storage-location erc7201:openzeppelin.storage.Initializable
     */
    struct InitializableStorage {
        /**
         * @dev Indicates that the contract has been initialized.
         */
        uint64 _initialized;
        /**
         * @dev Indicates that the contract is in the process of being initialized.
         */
        bool _initializing;
    }

    // keccak256(abi.encode(uint256(keccak256("openzeppelin.storage.Initializable")) - 1)) & ~bytes32(uint256(0xff))
    bytes32 private constant INITIALIZABLE_STORAGE = 0xf0c57e16840df040f15088dc2f81fe391c3923bec73e23a9662efc9c229c6a00;

    /**
     * @dev The contract is already initialized.
     */
    error InvalidInitialization();

    /**
     * @dev The contract is not initializing.
     */
    error NotInitializing();

    /**
     * @dev Triggered when the contract has been initialized or reinitialized.
     */
    event Initialized(uint64 version);

    /**
     * @dev A modifier that defines a protected initializer function that can be invoked at most once. In its scope,
     * `onlyInitializing` functions can be used to initialize parent contracts.
     *
     * Similar to `reinitializer(1)`, except that in the context of a constructor an `initializer` may be invoked any
     * number of times. This behavior in the constructor can be useful during testing and is not expected to be used in
     * production.
     *
     * Emits an {Initialized} event.
     */
    modifier initializer() {
        // solhint-disable-next-line var-name-mixedcase
        InitializableStorage storage $ = _getInitializableStorage();

        // Cache values to avoid duplicated sloads
        bool isTopLevelCall = !$._initializing;
        uint64 initialized = $._initialized;

        // Allowed calls:
        // - initialSetup: the contract is not in the initializing state and no previous version was
        //                 initialized
        // - construction: the contract is initialized at version 1 (no reininitialization) and the
        //                 current contract is just being deployed
        bool initialSetup = initialized == 0 && isTopLevelCall;
        bool construction = initialized == 1 && address(this).code.length == 0;

        if (!initialSetup && !construction) {
            revert InvalidInitialization();
        }
        $._initialized = 1;
        if (isTopLevelCall) {
            $._initializing = true;
        }
        _;
        if (isTopLevelCall) {
            $._initializing = false;
            emit Initialized(1);
        }
    }

    /**
     * @dev A modifier that defines a protected reinitializer function that can be invoked at most once, and only if the
     * contract hasn't been initialized to a greater version before. In its scope, `onlyInitializing` functions can be
     * used to initialize parent contracts.
     *
     * A reinitializer may be used after the original initialization step. This is essential to configure modules that
     * are added through upgrades and that require initialization.
     *
     * When `version` is 1, this modifier is similar to `initializer`, except that functions marked with `reinitializer`
     * cannot be nested. If one is invoked in the context of another, execution will revert.
     *
     * Note that versions can jump in increments greater than 1; this implies that if multiple reinitializers coexist in
     * a contract, executing them in the right order is up to the developer or operator.
     *
     * WARNING: Setting the version to 2**64 - 1 will prevent any future reinitialization.
     *
     * Emits an {Initialized} event.
     */
    modifier reinitializer(uint64 version) {
        // solhint-disable-next-line var-name-mixedcase
        InitializableStorage storage $ = _getInitializableStorage();

        if ($._initializing || $._initialized >= version) {
            revert InvalidInitialization();
        }
        $._initialized = version;
        $._initializing = true;
        _;
        $._initializing = false;
        emit Initialized(version);
    }

    /**
     * @dev Modifier to protect an initialization function so that it can only be invoked by functions with the
     * {initializer} and {reinitializer} modifiers, directly or indirectly.
     */
    modifier onlyInitializing() {
        _checkInitializing();
        _;
    }

    /**
     * @dev Reverts if the contract is not in an initializing state. See {onlyInitializing}.
     */
    function _checkInitializing() internal view virtual {
        if (!_isInitializing()) {
            revert NotInitializing();
        }
    }

    /**
     * @dev Locks the contract, preventing any future reinitialization. This cannot be part of an initializer call.
     * Calling this in the constructor of a contract will prevent that contract from being initialized or reinitialized
     * to any version. It is recommended to use this to lock implementation contracts that are designed to be called
     * through proxies.
     *
     * Emits an {Initialized} event the first time it is successfully executed.
     */
    function _disableInitializers() internal virtual {
        // solhint-disable-next-line var-name-mixedcase
        InitializableStorage storage $ = _getInitializableStorage();

        if ($._initializing) {
            revert InvalidInitialization();
        }
        if ($._initialized != type(uint64).max) {
            $._initialized = type(uint64).max;
            emit Initialized(type(uint64).max);
        }
    }

    /**
     * @dev Returns the highest version that has been initialized. See {reinitializer}.
     */
    function _getInitializedVersion() internal view returns (uint64) {
        return _getInitializableStorage()._initialized;
    }

    /**
     * @dev Returns `true` if the contract is currently initializing. See {onlyInitializing}.
     */
    function _isInitializing() internal view returns (bool) {
        return _getInitializableStorage()._initializing;
    }

    /**
     * @dev Returns a pointer to the storage namespace.
     */
    // solhint-disable-next-line var-name-mixedcase
    function _getInitializableStorage() private pure returns (InitializableStorage storage $) {
        assembly {
            $.slot := INITIALIZABLE_STORAGE
        }
    }
}


// File @openzeppelin/contracts-upgradeable/utils/ContextUpgradeable.sol@v5.0.1

// Original license: SPDX_License_Identifier: MIT
// OpenZeppelin Contracts (last updated v5.0.1) (utils/Context.sol)

pragma solidity ^0.8.20;

/**
 * @dev Provides information about the current execution context, including the
 * sender of the transaction and its data. While these are generally available
 * via msg.sender and msg.data, they should not be accessed in such a direct
 * manner, since when dealing with meta-transactions the account sending and
 * paying for execution may not be the actual sender (as far as an application
 * is concerned).
 *
 * This contract is only required for intermediate, library-like contracts.
 */
abstract contract ContextUpgradeable is Initializable {
    function __Context_init() internal onlyInitializing {
    }

    function __Context_init_unchained() internal onlyInitializing {
    }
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


// File @openzeppelin/contracts-upgradeable/access/OwnableUpgradeable.sol@v5.0.1

// Original license: SPDX_License_Identifier: MIT
// OpenZeppelin Contracts (last updated v5.0.0) (access/Ownable.sol)

pragma solidity ^0.8.20;


/**
 * @dev Contract module which provides a basic access control mechanism, where
 * there is an account (an owner) that can be granted exclusive access to
 * specific functions.
 *
 * The initial owner is set to the address provided by the deployer. This can
 * later be changed with {transferOwnership}.
 *
 * This module is used through inheritance. It will make available the modifier
 * `onlyOwner`, which can be applied to your functions to restrict their use to
 * the owner.
 */
abstract contract OwnableUpgradeable is Initializable, ContextUpgradeable {
    /// @custom:storage-location erc7201:openzeppelin.storage.Ownable
    struct OwnableStorage {
        address _owner;
    }

    // keccak256(abi.encode(uint256(keccak256("openzeppelin.storage.Ownable")) - 1)) & ~bytes32(uint256(0xff))
    bytes32 private constant OwnableStorageLocation = 0x9016d09d72d40fdae2fd8ceac6b6234c7706214fd39c1cd1e609a0528c199300;

    function _getOwnableStorage() private pure returns (OwnableStorage storage $) {
        assembly {
            $.slot := OwnableStorageLocation
        }
    }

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
    function __Ownable_init(address initialOwner) internal onlyInitializing {
        __Ownable_init_unchained(initialOwner);
    }

    function __Ownable_init_unchained(address initialOwner) internal onlyInitializing {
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
        OwnableStorage storage $ = _getOwnableStorage();
        return $._owner;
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
        OwnableStorage storage $ = _getOwnableStorage();
        address oldOwner = $._owner;
        $._owner = newOwner;
        emit OwnershipTransferred(oldOwner, newOwner);
    }
}


// File @openzeppelin/contracts-upgradeable/access/Ownable2StepUpgradeable.sol@v5.0.1

// Original license: SPDX_License_Identifier: MIT
// OpenZeppelin Contracts (last updated v5.0.0) (access/Ownable2Step.sol)

pragma solidity ^0.8.20;


/**
 * @dev Contract module which provides access control mechanism, where
 * there is an account (an owner) that can be granted exclusive access to
 * specific functions.
 *
 * The initial owner is specified at deployment time in the constructor for `Ownable`. This
 * can later be changed with {transferOwnership} and {acceptOwnership}.
 *
 * This module is used through inheritance. It will make available all functions
 * from parent (Ownable).
 */
abstract contract Ownable2StepUpgradeable is Initializable, OwnableUpgradeable {
    /// @custom:storage-location erc7201:openzeppelin.storage.Ownable2Step
    struct Ownable2StepStorage {
        address _pendingOwner;
    }

    // keccak256(abi.encode(uint256(keccak256("openzeppelin.storage.Ownable2Step")) - 1)) & ~bytes32(uint256(0xff))
    bytes32 private constant Ownable2StepStorageLocation = 0x237e158222e3e6968b72b9db0d8043aacf074ad9f650f0d1606b4d82ee432c00;

    function _getOwnable2StepStorage() private pure returns (Ownable2StepStorage storage $) {
        assembly {
            $.slot := Ownable2StepStorageLocation
        }
    }

    event OwnershipTransferStarted(address indexed previousOwner, address indexed newOwner);

    function __Ownable2Step_init() internal onlyInitializing {
    }

    function __Ownable2Step_init_unchained() internal onlyInitializing {
    }
    /**
     * @dev Returns the address of the pending owner.
     */
    function pendingOwner() public view virtual returns (address) {
        Ownable2StepStorage storage $ = _getOwnable2StepStorage();
        return $._pendingOwner;
    }

    /**
     * @dev Starts the ownership transfer of the contract to a new account. Replaces the pending transfer if there is one.
     * Can only be called by the current owner.
     */
    function transferOwnership(address newOwner) public virtual override onlyOwner {
        Ownable2StepStorage storage $ = _getOwnable2StepStorage();
        $._pendingOwner = newOwner;
        emit OwnershipTransferStarted(owner(), newOwner);
    }

    /**
     * @dev Transfers ownership of the contract to a new account (`newOwner`) and deletes any pending owner.
     * Internal function without access restriction.
     */
    function _transferOwnership(address newOwner) internal virtual override {
        Ownable2StepStorage storage $ = _getOwnable2StepStorage();
        delete $._pendingOwner;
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


// File @openzeppelin/contracts-upgradeable/utils/PausableUpgradeable.sol@v5.0.1

// Original license: SPDX_License_Identifier: MIT
// OpenZeppelin Contracts (last updated v5.0.0) (utils/Pausable.sol)

pragma solidity ^0.8.20;


/**
 * @dev Contract module which allows children to implement an emergency stop
 * mechanism that can be triggered by an authorized account.
 *
 * This module is used through inheritance. It will make available the
 * modifiers `whenNotPaused` and `whenPaused`, which can be applied to
 * the functions of your contract. Note that they will not be pausable by
 * simply including this module, only once the modifiers are put in place.
 */
abstract contract PausableUpgradeable is Initializable, ContextUpgradeable {
    /// @custom:storage-location erc7201:openzeppelin.storage.Pausable
    struct PausableStorage {
        bool _paused;
    }

    // keccak256(abi.encode(uint256(keccak256("openzeppelin.storage.Pausable")) - 1)) & ~bytes32(uint256(0xff))
    bytes32 private constant PausableStorageLocation = 0xcd5ed15c6e187e77e9aee88184c21f4f2182ab5827cb3b7e07fbedcd63f03300;

    function _getPausableStorage() private pure returns (PausableStorage storage $) {
        assembly {
            $.slot := PausableStorageLocation
        }
    }

    /**
     * @dev Emitted when the pause is triggered by `account`.
     */
    event Paused(address account);

    /**
     * @dev Emitted when the pause is lifted by `account`.
     */
    event Unpaused(address account);

    /**
     * @dev The operation failed because the contract is paused.
     */
    error EnforcedPause();

    /**
     * @dev The operation failed because the contract is not paused.
     */
    error ExpectedPause();

    /**
     * @dev Initializes the contract in unpaused state.
     */
    function __Pausable_init() internal onlyInitializing {
        __Pausable_init_unchained();
    }

    function __Pausable_init_unchained() internal onlyInitializing {
        PausableStorage storage $ = _getPausableStorage();
        $._paused = false;
    }

    /**
     * @dev Modifier to make a function callable only when the contract is not paused.
     *
     * Requirements:
     *
     * - The contract must not be paused.
     */
    modifier whenNotPaused() {
        _requireNotPaused();
        _;
    }

    /**
     * @dev Modifier to make a function callable only when the contract is paused.
     *
     * Requirements:
     *
     * - The contract must be paused.
     */
    modifier whenPaused() {
        _requirePaused();
        _;
    }

    /**
     * @dev Returns true if the contract is paused, and false otherwise.
     */
    function paused() public view virtual returns (bool) {
        PausableStorage storage $ = _getPausableStorage();
        return $._paused;
    }

    /**
     * @dev Throws if the contract is paused.
     */
    function _requireNotPaused() internal view virtual {
        if (paused()) {
            revert EnforcedPause();
        }
    }

    /**
     * @dev Throws if the contract is not paused.
     */
    function _requirePaused() internal view virtual {
        if (!paused()) {
            revert ExpectedPause();
        }
    }

    /**
     * @dev Triggers stopped state.
     *
     * Requirements:
     *
     * - The contract must not be paused.
     */
    function _pause() internal virtual whenNotPaused {
        PausableStorage storage $ = _getPausableStorage();
        $._paused = true;
        emit Paused(_msgSender());
    }

    /**
     * @dev Returns to normal state.
     *
     * Requirements:
     *
     * - The contract must be paused.
     */
    function _unpause() internal virtual whenPaused {
        PausableStorage storage $ = _getPausableStorage();
        $._paused = false;
        emit Unpaused(_msgSender());
    }
}


// File @openzeppelin/contracts/token/ERC20/IERC20.sol@v5.0.1

// Original license: SPDX_License_Identifier: MIT
// OpenZeppelin Contracts (last updated v5.0.0) (token/ERC20/IERC20.sol)

pragma solidity ^0.8.20;

/**
 * @dev Interface of the ERC20 standard as defined in the EIP.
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


// File contracts/FluxUSDC.sol

// Original license: SPDX_License_Identifier: MIT
pragma solidity ^0.8.20;

interface FluxUSDC is IERC20 {
  // Ethereum mainnet address = 0x465a5a630482f3abD6d3b84B39B29b07214d19e5

  function mint(uint mintAmount) external returns (uint);

  function redeem(uint redeemTokens) external returns (uint);

  function redeemUnderlying(uint redeemAmount) external returns (uint);
}


// File contracts/IAllowlist.sol

// Original license: SPDX_License_Identifier: MIT
pragma solidity 0.8.24;

interface IAllowlist {
  function addTerm(string calldata term) external;

  function setCurrentTermIndex(uint256 _currentTermIndex) external;

  function setValidTermIndexes(uint256[] calldata indexes) external;

  function isAllowed(address account) external view returns (bool);

  function getCurrentTerm() external view returns (string memory);

  function getValidTermIndexes() external view returns (uint256[] memory);

  function addAccountToAllowlist(
    uint256 _currentTermIndex,
    address account,
    uint8 v,
    bytes32 r,
    bytes32 s
  ) external;

  function addSelfToAllowlist(uint256 termIndex) external;

  function setAccountStatus(
    address account,
    uint256 termIndex,
    bool status
  ) external;

  /// ERRORS ///
  error InvalidTermIndex();
  error InvalidVSignature();
  error AlreadyVerified();
  error InvalidSigner();
}


// File contracts/IBlocklist.sol

// Original license: SPDX_License_Identifier: MIT
pragma solidity ^0.8.20;

interface IBlocklist {
	function isBlocked(address account) external view returns (bool);
}


// File contracts/IPricer.sol

// Original license: SPDX_License_Identifier: MIT
pragma solidity ^0.8.20;

interface IPricer {
  /**
   * @notice Gets the latest price of the asset
   *
   * @return uint256 The latest price of the asset
   */
  function getLatestPrice() external view returns (uint256);

  /**
   * @notice Gets the price of the asset at a specific priceId
   *
   * @param priceId The priceId at which to get the price
   *
   * @return uint256 The price of the asset with the given priceId
   */
  function getPrice(uint256 priceId) external view returns (uint256);
}


// File contracts/ISanctionsList.sol

// Original license: SPDX_License_Identifier: MIT
pragma solidity ^0.8.20;

interface ISanctionsList {
	function isSanctioned(address addr) external view returns (bool);
}


// File contracts/IUSDO.sol

// Original license: SPDX_License_Identifier: MIT
pragma solidity ^0.8.20;

interface IUSDO is IERC20 {
	function mint(address to, uint256 amount) external returns (bool);

	function burnFrom(address from, uint256 amount) external;

}


// File contracts/IUSDYManager.sol

// Original license: SPDX_License_Identifier: MIT
pragma solidity >=0.8.0 <0.9.0;

interface IUSDYManager {
	function pricer() external view returns (address);

	function depositIdToDepositor(
		bytes32 subscriptionId
	) external view returns (address, uint256, uint256);

	function redemptionIdToRedeemer(
		bytes32 redemptionId
	) external view returns (address, uint256, uint256);

	/// @param depositId The deposit ID to query for the timestamp
	function depositIdToClaimableTimestamp(
		bytes32 depositId
	) external view returns (uint256);

	/// @notice Requests subscription to the fund with a specified amount of collateral
	function requestSubscription(uint256 amount) external;

	/// @notice Claims tokens corresponding to a deposit request
	function claimMint(bytes32[] calldata depositIds) external;

	/// @notice Requests a redemption from the fund with a specified amount of RWA tokens
	function requestRedemption(uint256 amount) external;

	/// @notice Claims collateral corresponding to a redemption request
	function claimRedemption(bytes32[] calldata redemptionIds) external;

	/// @notice Returns the minimum amount that must be deposited to mint the RWA token
	function minimumDepositAmount() external view returns (uint256);

	/// @notice Returns the minimum amount that must be redeemed for a withdraw request
	function minimumRedemptionAmount() external view returns (uint256);

	/// @notice Returns the minting fee specified in basis points
	function mintFee() external view returns (uint256);

	/// @notice Returns the redemption fee specified in basis points
	function redemptionFee() external view returns (uint256);

	/// @notice Returns the current subscription request counter
	function subscriptionRequestCounter() external view returns (uint256);

	/// @notice Returns the current redemption request counter
	function redemptionRequestCounter() external view returns (uint256);

	function decimalsMultiplier() external view returns (uint256);

	function BPS_DENOMINATOR() external pure returns (uint256);

	function setPriceIdForDeposits(
		bytes32[] calldata depositIds,
		uint256[] calldata priceIds
	) external;

	function setPriceIdForRedemptions(
		bytes32[] calldata redemptionIds,
		uint256[] calldata priceIds
	) external;

	function setClaimableTimestamp(
		uint256 claimTimestamp,
		bytes32[] calldata depositIds
	) external;

	function unpauseRedemption() external;

	function redemptionPaused() external view returns (bool);

	function assetSender() external view returns (address);

	function setAssetSender(address newAssetSender) external;

}


// File contracts/DAOFinanceHub.sol

// Original license: SPDX_License_Identifier: MIT
pragma solidity 0.8.24;











contract DAOFinanceHub is
	Initializable,
	Ownable2StepUpgradeable,
	PausableUpgradeable
{
	IERC20 public constant USDC =
		IERC20(0xA0b86991c6218b36c1d19D4a2e9Eb0cE3606eB48); // USDC is the stablecoin used to buy the collateral decimals = 6
	IERC20 public constant USDY =
		IERC20(0x96F6eF951840721AdBF46Ac996b59E0235CB985C); // USDY is the collateral decimals = 18
	IUSDO public USDO; // USDO is the stablecoin that is managed by the DAO decimals = 6
	IUSDYManager public constant USDYManager =
		IUSDYManager(0x25A103A1D6AeC5967c1A4fe2039cdc514886b97e);
	IBlocklist public constant blocklist =
		IBlocklist(0xd8c8174691d936E2C80114EC449037b13421B0a8);
	ISanctionsList public constant sanctionsList =
		ISanctionsList(0x40C57923924B5c5c5455c48D93317139ADDaC8fb);
	IPricer public constant pricer =
		IPricer(0x7fb0228c6338da4EC948Df7b6a8E22aD2Bb2bfB5);

	address public treasury; // Address of the DAO treasury

	uint256 public batch_size; // Number of deposits/redemptions to process in a single transaction
	address public defender; // Address of the defender contract

	// ONDO USDY
	bool public USDYEnabled; // true if ONDO USDY is enabled
	uint256 public depositIndex; // current ondo deposit index
	uint256 public latestPrceededDepositIndex; // latest processed deposit index

	bool public pendingDeposit; // true if there is a pending deposit to be processed
	bool public pendingRedemption; // true if there is a pending redemption to be processed

	bytes32 public pendingDepositId;
	bytes32 public pendingRedemptionId;

	uint256 public redemptionOndoIndex; // current ondo redemption index
	uint256 public latestPrceededRedemptionIndex; // latest processed redemption index

	struct DaoDeposit {
		uint256 amountDepositedMinusFees;
		uint256 timestamp;
		bool claimed;
	}

	struct UserOndoDeposit {
		address depositor;
		uint256 amount;
	}

	struct UserOndoRedemptionRequest {
		address requester;
		uint256 amount;
	}

	struct DAORedemptionRequested {
		bytes32 id;
		uint256 requestedDate;
		uint256 requestedAmount;
		bool executed; // Whether the redemption request has been executed by the DAO
	}

	modifier isUSDYEnabled() {
		require(USDYEnabled, "USDY is not enabled");
		_;
	}

	uint256 public minDepositLimit; // Minimum amount of USDC or USDO that can be deposited

	// All user deposits are aggregated into a single deposit from the DAO's perspective
	mapping(bytes32 => DaoDeposit) public daoDeposits; // Mapping of DAO deposits
	mapping(uint256 => UserOndoDeposit) public usersOndoDeposits; // Mapping of user deposits
	mapping(bytes32 => UserOndoDeposit[]) public batchDeposits; // Batch deposits are used to group multiple deposits into a single transaction
	mapping(uint256 => UserOndoRedemptionRequest)
		public usersOndoRedemptionRequests;
	mapping(bytes32 => DAORedemptionRequested) public daoRedemptionRequests;
	mapping(bytes32 => UserOndoRedemptionRequest[]) public batchRedemptions; // Batch redemptions are used to group multiple redemptions into a single transaction

	// Flux Protocol
	FluxUSDC public constant fluxUSDC =
		FluxUSDC(0x465a5a630482f3abD6d3b84B39B29b07214d19e5);

	struct FluxDeposit {
		address depositor;
		uint256 amount;
	}

	struct FluxRedemption {
		address redeemer;
		uint256 amount;
	}

	uint256 public depositIndexFlux;
	uint256 public latestPrceededDepositIndexFlux; // latest processed deposit index

	uint256 public redemptionIndexFlux; // current flux redemption index
	uint256 public latestPrceededRedemptionIndexFlux; // latest processed redemption index

	mapping(uint => FluxDeposit) public fluxDeposits;
	mapping(uint => FluxRedemption) public fluxRedemptions;

	// Events
	event DepositedOndo(
		uint256 depositId,
		address indexed user,
		uint256 amount,
		uint256 timestamp
	);
	event RedemptionRequestedOndo(uint256 redemptionId, address indexed user, uint256 amount);
	event DAORedemptionRequest(bytes32 redemptionId, uint256 amount);
	event DAORedemptionProcessed(bytes32 redemptionId);
	event DAOSubscriptionRequested(
		bytes32 id,
		uint256 amount,
		uint256 requestedDate
	);
	event DAOClaimedSubscription(bytes32 id);

	event DepositedFlux(
		uint256 depositId,
		address indexed user,
		uint256 amount,
		uint256 timestamp
	);
	event RedemptionRequestedFlux(uint256 redemptionId, address indexed user, uint256 amount);
	event FluxDAOMint(uint256 amount, uint256 timestamp);
	event FluxDAOBurn(uint256 amount, uint256 timestamp);

	/// @custom:oz-upgrades-unsafe-allow constructor
	constructor() {
		_disableInitializers();
	}

	function initialize(address _treasury) external initializer {
		require(_treasury != address(0), "Invalid treasury address");
		treasury = _treasury;

		batch_size = 100;

		// min 1000 USDC
		minDepositLimit = 1000 * 1e6; // 1000 USDC

		// ONDO
		depositIndex = 1;
		redemptionOndoIndex = 1;

		latestPrceededDepositIndex = 1;
		latestPrceededRedemptionIndex = 1;

		pendingDeposit = false;
		pendingRedemption = false;

		// Flux Protocol
		depositIndexFlux = 1;
		redemptionIndexFlux = 1;

		latestPrceededDepositIndexFlux = 1;
		latestPrceededRedemptionIndexFlux = 1;

		__Ownable_init(_treasury);
		__Pausable_init();
	}

	// USDY Subscription Section

	// Deposit USDC and register deposit request
	function depositUSDCOndo(uint256 amount) external whenNotPaused isUSDYEnabled {
		require(amount >= minDepositLimit, "Amount must be greater than min deposit limit");
		require(
			USDC.allowance(msg.sender, address(this)) >= amount,
			"Insufficient USDC allowance"
		);
		require(
			!sanctionsList.isSanctioned(msg.sender),
			"Sender is sanctioned"
		);
		require(!blocklist.isBlocked(msg.sender), "Sender is blocked");
		USDC.transferFrom(msg.sender, address(this), amount);

		emit DepositedOndo(depositIndex, msg.sender, amount, block.timestamp);

		usersOndoDeposits[depositIndex++] = UserOndoDeposit(msg.sender, amount);
	}

	// aggregate deposits into a single deposit from the DAO's perspective allows users to safe on fees
	// dont allow to process deposits if there is a pending deposit
	function requestSubscriptionDAO() external whenNotPaused isUSDYEnabled {
		require(
			depositIndex > latestPrceededDepositIndex,
			"No deposits to subscribe"
		);
		require(!pendingDeposit, "Pending deposit already exists");
		uint256 depositAmount = 0;
		bytes32 depositId = bytes32(USDYManager.subscriptionRequestCounter());
		require(batchDeposits[depositId].length == 0, "Batch already exists");

		uint256 i;
		for (
			i = latestPrceededDepositIndex;
			i < depositIndex && i < latestPrceededDepositIndex + batch_size;
			i++
		) {
			depositAmount += usersOndoDeposits[i].amount;
			batchDeposits[depositId].push(usersOndoDeposits[i]);
		}

		latestPrceededDepositIndex = i;

		require(
			USDYManager.minimumDepositAmount() <= depositAmount,
			"Amount to mint is less than minimum deposit amount"
		);

		USDC.approve(address(USDYManager), depositAmount);

		USDYManager.requestSubscription(depositAmount); // Initiates the subscription request to ONDO

		daoDeposits[depositId] = DaoDeposit(
			depositAmount,
			block.timestamp,
			false
		);

		pendingDeposit = true;
		pendingDepositId = depositId;
		emit DAOSubscriptionRequested(
			depositId,
			depositAmount,
			block.timestamp
		);
	}

	// claim USDY to DAO and distribute USDO to users
	function claimUSDYMintUSDO(bytes32 depositId) external whenNotPaused isUSDYEnabled {
		require(!daoDeposits[depositId].claimed, "Deposit already claimed");
		require(daoDeposits[depositId].timestamp > 0, "Deposit not found");
		// check if timestamp gt 0 and is gt current timestamp
		uint256 claimableTimestamp = USDYManager.depositIdToClaimableTimestamp(
			depositId
		);

		require(claimableTimestamp != 0, "Invalid deposit timestamp");
		require(
			claimableTimestamp <= block.timestamp,
			"Deposit not yet eligible"
		);

		(, , uint256 priceId) = USDYManager.depositIdToDepositor(depositId);

		// create array of depositIds
		bytes32[] memory depositIds = new bytes32[](1);
		depositIds[0] = depositId;

		if (priceId > 0) {
			USDYManager.claimMint(depositIds); // Finalizes the subscription request to ONDO
			processClaims(depositId);
		} else {
			// check USDY balance of the contract
			uint256 usdyBalance = USDY.balanceOf(address(this));

			if (usdyBalance > 0) {
				// distribute USDO to users
				processClaims(depositId);
			}
		}
	}

	// USDY Redemption Section

	// Burn USDO and register redemption request
	function requestRedemptionUser(uint256 amount) external whenNotPaused isUSDYEnabled {
		require(amount >= minDepositLimit, "Amount must be greater than min deposit limit");
		require(
			USDO.allowance(msg.sender, address(this)) >= amount,
			"Insufficient USDO allowance"
		);
		require(
			!sanctionsList.isSanctioned(msg.sender),
			"Sender is sanctioned"
		);
		require(!blocklist.isBlocked(msg.sender), "Sender is blocked");

		USDO.burnFrom(msg.sender, amount);

		emit RedemptionRequestedOndo(redemptionOndoIndex, msg.sender, amount);

		// add to pending redemptions
		usersOndoRedemptionRequests[
			redemptionOndoIndex++
		] = UserOndoRedemptionRequest(msg.sender, amount);

	}

	// aggregate redemptions into a single redemption from the DAO's perspective allows users to safe on fees
	function requestRedemptionDAO() external whenNotPaused isUSDYEnabled {
		require(
			redemptionOndoIndex > latestPrceededRedemptionIndex,
			"No redemptions to process"
		);
		require(!pendingRedemption, "Pending redemption already exists");
		uint256 totalRedemptionAmount = 0;
		bytes32 redemptionId = bytes32(USDYManager.redemptionRequestCounter());

		uint256 i;
		for (
			i = latestPrceededRedemptionIndex;
			i < redemptionOndoIndex && i < latestPrceededRedemptionIndex + batch_size;
			i++
		) {
			totalRedemptionAmount += usersOndoRedemptionRequests[i].amount;
			batchRedemptions[redemptionId].push(usersOndoRedemptionRequests[i]);
		}

		latestPrceededRedemptionIndex = i;

		// calculate amount of rwa for burning and fees, etc
		uint256 amountRwaTokenToBurn = 0;
		// get price from pricer
		uint256 price = pricer.getLatestPrice();

		// RWA is USDY on our balance, we need to calculate amount of USDY to burn based on price and amount of USDO requested for redemption
		amountRwaTokenToBurn = _getMintAmountForRwa(
			totalRedemptionAmount,
			price
		);

		require(
			USDYManager.minimumRedemptionAmount() <= amountRwaTokenToBurn,
			"Amount to redeem is less than minimum redemption amount"
		);

		USDY.approve(address(USDYManager), amountRwaTokenToBurn);

		USDYManager.requestRedemption(amountRwaTokenToBurn); // Initiates the redemption request to ONDO

		daoRedemptionRequests[redemptionId] = DAORedemptionRequested(
			redemptionId,
			amountRwaTokenToBurn,
			block.timestamp,
			false
		);

		pendingRedemption = true;
		pendingRedemptionId = redemptionId;

		emit DAORedemptionRequest(redemptionId, totalRedemptionAmount);
	}

	// claim USDC from ONDO and distribute to users
	function distributeUSDC(bytes32 redemptionId) external whenNotPaused isUSDYEnabled {
		require(
			!daoRedemptionRequests[redemptionId].executed,
			"Redemption already executed"
		);

		// claim collateral from ONDO
		bytes32[] memory redemptionIds = new bytes32[](1);
		redemptionIds[0] = redemptionId;

		// get pricer priceId
		(, uint256 amountRwaTokenBurned, uint256 priceId) = USDYManager
			.redemptionIdToRedeemer(redemptionId);

		// the price is setteld in USDY, we need to convert it to USDC
		if (priceId > 0) {
			// get pricer price
			uint256 price = pricer.getPrice(priceId);

			uint256 collateralDue = _getRedemptionAmountForRwa(
				amountRwaTokenBurned,
				price
			);
			uint256 fee = _getRedemptionFees(collateralDue);
			uint256 usdcRedemptionAmount = collateralDue - fee;

			USDYManager.claimRedemption(redemptionIds); // Finalizes the redemption request to ONDO

			uint256 distributedAmount = 0;

			// distribute USDC to users
			for (
				uint256 i = 0;
				i < batchRedemptions[redemptionId].length;
				i++
			) {
				USDC.transfer(
					batchRedemptions[redemptionId][i].requester,
					batchRedemptions[redemptionId][i].amount
				);
				distributedAmount += batchRedemptions[redemptionId][i].amount;
			}
			daoRedemptionRequests[redemptionId].executed = true;
			require(
				distributedAmount <= usdcRedemptionAmount,
				"Insufficient USDC"
			);

			USDC.transfer(treasury, distributedAmount - usdcRedemptionAmount);

			delete batchRedemptions[redemptionId];
			pendingRedemption = false;
			emit DAORedemptionProcessed(redemptionId);
		} else {
			// check USDC balance of the contract
			uint256 usdcBalance = USDC.balanceOf(address(this));
			uint256 distributedAmount = 0;
			if (usdcBalance > 0) {
				// distribute USDC to users
				for (
					uint256 i = 0;
					i < batchRedemptions[redemptionId].length;
					i++
				) {
					USDC.transfer(
						batchRedemptions[redemptionId][i].requester,
						batchRedemptions[redemptionId][i].amount
					);
					distributedAmount += batchRedemptions[redemptionId][i]
						.amount;
				}
				daoRedemptionRequests[redemptionId].executed = true;
				require(distributedAmount <= usdcBalance, "Insufficient USDC");

				// transfer accomulated interest rate to treasury
				USDC.transfer(treasury, usdcBalance - distributedAmount);

				delete batchRedemptions[redemptionId];
				pendingRedemption = false;
				emit DAORedemptionProcessed(redemptionId);
			}
		}
	}

	// Flux Protocol Section

	// Deposit USDC and register deposit request
	function depositUSDCFlux(uint256 amount) external whenNotPaused {
		require(
			amount >= minDepositLimit,
			"Amount must be greater than min deposit limit"
		);
		require(
			USDC.allowance(msg.sender, address(this)) >= amount,
			"Insufficient USDC allowance"
		);
		require(
			!sanctionsList.isSanctioned(msg.sender),
			"Sender is sanctioned"
		);
		require(!blocklist.isBlocked(msg.sender), "Sender is blocked");
		USDC.transferFrom(msg.sender, address(this), amount);

		emit DepositedFlux(depositIndexFlux, msg.sender, amount, block.timestamp);
		fluxDeposits[depositIndexFlux++] = FluxDeposit(msg.sender, amount);
	}

	// aggregate deposits into a single deposit from the DAO's perspective allows users to safe on fees
	function requestMintFluxDAO() external whenNotPaused {
		require(
			depositIndexFlux > latestPrceededDepositIndexFlux,
			"No deposits to mint"
		);
		uint256 depositAmount = 0;

		uint256 i;
		for (
			i = latestPrceededDepositIndexFlux;
			i < depositIndexFlux && i < latestPrceededDepositIndexFlux + batch_size;
			i++
		) {
			depositAmount += fluxDeposits[i].amount;
			USDO.mint(fluxDeposits[i].depositor, fluxDeposits[i].amount);
		}
		
		latestPrceededDepositIndexFlux = i;

		USDC.approve(address(fluxUSDC), depositAmount);

		uint success = fluxUSDC.mint(depositAmount);
		require(success == 0, "Flux mint failed");

		emit FluxDAOMint(depositAmount, block.timestamp);
	}

	// Burn USDO and register redemption request
	function redeemUSDCFlux(uint256 amount) external whenNotPaused {
		require(amount >= minDepositLimit, "Amount must be greater than min deposit limit");
		require(
			USDO.allowance(msg.sender, address(this)) >= amount,
			"Insufficient USDO allowance"
		);
		require(
			!sanctionsList.isSanctioned(msg.sender),
			"Sender is sanctioned"
		);
		require(!blocklist.isBlocked(msg.sender), "Sender is blocked");

		USDO.burnFrom(msg.sender, amount);

		emit RedemptionRequestedFlux(redemptionIndexFlux, msg.sender, amount);

		// add to pending redemptions
		fluxRedemptions[redemptionIndexFlux++] = FluxRedemption(
			msg.sender,
			amount
		);

	}

	// aggregate redemptions into a single redemption from the DAO's perspective allows users to safe on fees
	function requestRedemptionFluxDAO() external whenNotPaused {
		require(
			redemptionIndexFlux > latestPrceededRedemptionIndexFlux,
			"No redemptions to process"
		);
		uint256 totalRedemptionAmount = 0;
		// process redemptions up to batch size
		for (
			uint256 i = latestPrceededRedemptionIndexFlux;
			i < redemptionIndexFlux && i < batch_size;
			i++
		) {
			totalRedemptionAmount += fluxRedemptions[i].amount;
		}

		uint success = fluxUSDC.redeemUnderlying(totalRedemptionAmount);
		require(success == 0, "Flux redeem failed");

		// distribute USDC to users
		for (
			uint256 i = latestPrceededRedemptionIndexFlux;
			i < redemptionIndexFlux && i < batch_size;
			i++
		) {
			USDC.transfer(
				fluxRedemptions[i].redeemer,
				fluxRedemptions[i].amount
			);
		}

		latestPrceededRedemptionIndexFlux = redemptionIndexFlux;

		// transfer accomulated interest rate to treasury
		fluxUSDC.transfer(treasury, fluxUSDC.balanceOf(address(this)));

		emit FluxDAOBurn(totalRedemptionAmount, block.timestamp);
	}

	// Utils
	function processClaims(bytes32 depositId) internal {
		require(batchDeposits[depositId].length > 0, "No deposits to claim");
		for (uint256 i = 0; i < batchDeposits[depositId].length; i++) {
			require(
				USDO.mint(
					batchDeposits[depositId][i].depositor,
					batchDeposits[depositId][i].amount
				),
				"Minting failed"
			);
		}
		pendingDeposit = false;
		delete batchDeposits[depositId];
		daoDeposits[depositId].claimed = true;
		emit DAOClaimedSubscription(depositId);
	}

	// USDY to USDC
	function _getRedemptionAmountForRwa(
		uint256 rwaTokenAmountBurned,
		uint256 price
	) internal view returns (uint256 collateralOwed) {
		uint256 amountE36 = rwaTokenAmountBurned * price;
		collateralOwed = _scaleDown(amountE36 / 1e18);
	}

	// USDC to USDY
	function _getMintAmountForRwa(
		uint256 collateralAmount,
		uint256 price
	) internal view returns (uint256 rwaTokenAmount) {
		uint256 amountE36 = _scaleUp(collateralAmount) * 1e18;
		rwaTokenAmount = amountE36 / price;
	}

	function _scaleUp(uint256 amount) internal view returns (uint256) {
		return amount * USDYManager.decimalsMultiplier();
	}

	function _scaleDown(uint256 amount) internal view returns (uint256) {
		return amount / USDYManager.decimalsMultiplier();
	}

	function _getRedemptionFees(
		uint256 collateralAmount
	) internal view returns (uint256) {
		return
			(collateralAmount * USDYManager.redemptionFee()) /
			USDYManager.BPS_DENOMINATOR();
	}

	// Admin functions

	// set USDY ONDO status
	function setUSDYStatus(bool _setStatus) external onlyOwner {
		USDYEnabled = _setStatus;
	}

	// update USDO address
	function updateUSDO(address _usdo) external onlyOwner {
		require(_usdo != address(0), "Invalid USDO address");
		require(USDO == IUSDO(address(0)), "USDO already set");
		USDO = IUSDO(_usdo);
	}

	// update batch size
	function updateBatchSize(uint256 _batchSize) external onlyOwner {
		require(_batchSize > 0, "Invalid batch size");
		batch_size = _batchSize;
	}

	// update min deposit limit
	function updateMinDepositLimit(uint256 _minDepositLimit) external onlyOwner {
		require(_minDepositLimit > 0, "Invalid min deposit limit");
		minDepositLimit = _minDepositLimit;
	}

	function setDefender(address _defender) external onlyOwner {
		require(_defender != address(0), "Invalid defender address");
		defender = _defender;
	}

	// pause contract
	function pause() external {
		require(msg.sender == defender, "Not defender");
		_pause();
	}

	// unpause contract
	function unpause() external onlyOwner {
		_unpause();
	}
}