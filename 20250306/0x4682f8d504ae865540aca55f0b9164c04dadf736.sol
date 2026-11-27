// SPDX-License-Identifier: MPL-2.0
pragma solidity ^0.8.20;

// lib/CMTAT/contracts/interfaces/draft-IERC1404/draft-IERC1404.sol

/*
* @dev Contrary to the ERC-1404, this interface does not inherit from the ERC20 interface
*/
interface IERC1404 {
    /**
     * @dev See ERC-1404
     *
     */
    function detectTransferRestriction(
        address _from,
        address _to,
        uint256 _amount
    ) external view returns (uint8);

    /**
     * @dev See ERC-1404
     *
     */
    function messageForTransferRestriction(
        uint8 _restrictionCode
    ) external view returns (string memory);
}

// lib/CMTAT/contracts/interfaces/draft-IERC1404/draft-IERC1404EnumCode.sol

interface IERC1404EnumCode {
    /* 
    * @dev leave the code 4-9 free/unused for further additions in your ruleEngine implementation
    */
    enum REJECTED_CODE_BASE {
        TRANSFER_OK,
        TRANSFER_REJECTED_PAUSED,
        TRANSFER_REJECTED_FROM_FROZEN,
        TRANSFER_REJECTED_TO_FROZEN
    }
}

// lib/openzeppelin-contracts/contracts/access/IAccessControl.sol

// OpenZeppelin Contracts (last updated v5.0.0) (access/IAccessControl.sol)

/**
 * @dev External interface of AccessControl declared to support ERC165 detection.
 */
interface IAccessControl {
    /**
     * @dev The `account` is missing a role.
     */
    error AccessControlUnauthorizedAccount(address account, bytes32 neededRole);

    /**
     * @dev The caller of a function is not the expected one.
     *
     * NOTE: Don't confuse with {AccessControlUnauthorizedAccount}.
     */
    error AccessControlBadConfirmation();

    /**
     * @dev Emitted when `newAdminRole` is set as ``role``'s admin role, replacing `previousAdminRole`
     *
     * `DEFAULT_ADMIN_ROLE` is the starting admin for all roles, despite
     * {RoleAdminChanged} not being emitted signaling this.
     */
    event RoleAdminChanged(bytes32 indexed role, bytes32 indexed previousAdminRole, bytes32 indexed newAdminRole);

    /**
     * @dev Emitted when `account` is granted `role`.
     *
     * `sender` is the account that originated the contract call, an admin role
     * bearer except when using {AccessControl-_setupRole}.
     */
    event RoleGranted(bytes32 indexed role, address indexed account, address indexed sender);

    /**
     * @dev Emitted when `account` is revoked `role`.
     *
     * `sender` is the account that originated the contract call:
     *   - if using `revokeRole`, it is the admin role bearer
     *   - if using `renounceRole`, it is the role bearer (i.e. `account`)
     */
    event RoleRevoked(bytes32 indexed role, address indexed account, address indexed sender);

    /**
     * @dev Returns `true` if `account` has been granted `role`.
     */
    function hasRole(bytes32 role, address account) external view returns (bool);

    /**
     * @dev Returns the admin role that controls `role`. See {grantRole} and
     * {revokeRole}.
     *
     * To change a role's admin, use {AccessControl-_setRoleAdmin}.
     */
    function getRoleAdmin(bytes32 role) external view returns (bytes32);

    /**
     * @dev Grants `role` to `account`.
     *
     * If `account` had not been already granted `role`, emits a {RoleGranted}
     * event.
     *
     * Requirements:
     *
     * - the caller must have ``role``'s admin role.
     */
    function grantRole(bytes32 role, address account) external;

    /**
     * @dev Revokes `role` from `account`.
     *
     * If `account` had been granted `role`, emits a {RoleRevoked} event.
     *
     * Requirements:
     *
     * - the caller must have ``role``'s admin role.
     */
    function revokeRole(bytes32 role, address account) external;

    /**
     * @dev Revokes `role` from the calling account.
     *
     * Roles are often managed via {grantRole} and {revokeRole}: this function's
     * purpose is to provide a mechanism for accounts to lose their privileges
     * if they are compromised (such as when a trusted device is misplaced).
     *
     * If the calling account had been granted `role`, emits a {RoleRevoked}
     * event.
     *
     * Requirements:
     *
     * - the caller must be `callerConfirmation`.
     */
    function renounceRole(bytes32 role, address callerConfirmation) external;
}

// lib/openzeppelin-contracts/contracts/token/ERC20/IERC20.sol

// OpenZeppelin Contracts (last updated v5.0.0) (token/ERC20/IERC20.sol)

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

// lib/openzeppelin-contracts/contracts/token/ERC20/extensions/IERC20Permit.sol

// OpenZeppelin Contracts (last updated v5.0.0) (token/ERC20/extensions/IERC20Permit.sol)

/**
 * @dev Interface of the ERC20 Permit extension allowing approvals to be made via signatures, as defined in
 * https://eips.ethereum.org/EIPS/eip-2612[EIP-2612].
 *
 * Adds the {permit} method, which can be used to change an account's ERC20 allowance (see {IERC20-allowance}) by
 * presenting a message signed by the account. By not relying on {IERC20-approve}, the token holder account doesn't
 * need to send a transaction, and thus is not required to hold Ether at all.
 *
 * ==== Security Considerations
 *
 * There are two important considerations concerning the use of `permit`. The first is that a valid permit signature
 * expresses an allowance, and it should not be assumed to convey additional meaning. In particular, it should not be
 * considered as an intention to spend the allowance in any specific way. The second is that because permits have
 * built-in replay protection and can be submitted by anyone, they can be frontrun. A protocol that uses permits should
 * take this into consideration and allow a `permit` call to fail. Combining these two aspects, a pattern that may be
 * generally recommended is:
 *
 * ```solidity
 * function doThingWithPermit(..., uint256 value, uint256 deadline, uint8 v, bytes32 r, bytes32 s) public {
 *     try token.permit(msg.sender, address(this), value, deadline, v, r, s) {} catch {}
 *     doThing(..., value);
 * }
 *
 * function doThing(..., uint256 value) public {
 *     token.safeTransferFrom(msg.sender, address(this), value);
 *     ...
 * }
 * ```
 *
 * Observe that: 1) `msg.sender` is used as the owner, leaving no ambiguity as to the signer intent, and 2) the use of
 * `try/catch` allows the permit to fail and makes the code tolerant to frontrunning. (See also
 * {SafeERC20-safeTransferFrom}).
 *
 * Additionally, note that smart contract wallets (such as Argent or Safe) are not able to produce permit signatures, so
 * contracts should have entry points that don't rely on permit.
 */
interface IERC20Permit {
    /**
     * @dev Sets `value` as the allowance of `spender` over ``owner``'s tokens,
     * given ``owner``'s signed approval.
     *
     * IMPORTANT: The same issues {IERC20-approve} has related to transaction
     * ordering also apply here.
     *
     * Emits an {Approval} event.
     *
     * Requirements:
     *
     * - `spender` cannot be the zero address.
     * - `deadline` must be a timestamp in the future.
     * - `v`, `r` and `s` must be a valid `secp256k1` signature from `owner`
     * over the EIP712-formatted function arguments.
     * - the signature must use ``owner``'s current nonce (see {nonces}).
     *
     * For more information on the signature format, see the
     * https://eips.ethereum.org/EIPS/eip-2612#specification[relevant EIP
     * section].
     *
     * CAUTION: See Security Considerations above.
     */
    function permit(
        address owner,
        address spender,
        uint256 value,
        uint256 deadline,
        uint8 v,
        bytes32 r,
        bytes32 s
    ) external;

    /**
     * @dev Returns the current nonce for `owner`. This value must be
     * included whenever a signature is generated for {permit}.
     *
     * Every successful call to {permit} increases ``owner``'s nonce by one. This
     * prevents a signature from being used multiple times.
     */
    function nonces(address owner) external view returns (uint256);

    /**
     * @dev Returns the domain separator used in the encoding of the signature for {permit}, as defined by {EIP712}.
     */
    // solhint-disable-next-line func-name-mixedcase
    function DOMAIN_SEPARATOR() external view returns (bytes32);
}

// lib/openzeppelin-contracts/contracts/utils/Address.sol

// OpenZeppelin Contracts (last updated v5.0.0) (utils/Address.sol)

/**
 * @dev Collection of functions related to the address type
 */
library Address {
    /**
     * @dev The ETH balance of the account is not enough to perform the operation.
     */
    error AddressInsufficientBalance(address account);

    /**
     * @dev There's no code at `target` (it is not a contract).
     */
    error AddressEmptyCode(address target);

    /**
     * @dev A call to an address target failed. The target may have reverted.
     */
    error FailedInnerCall();

    /**
     * @dev Replacement for Solidity's `transfer`: sends `amount` wei to
     * `recipient`, forwarding all available gas and reverting on errors.
     *
     * https://eips.ethereum.org/EIPS/eip-1884[EIP1884] increases the gas cost
     * of certain opcodes, possibly making contracts go over the 2300 gas limit
     * imposed by `transfer`, making them unable to receive funds via
     * `transfer`. {sendValue} removes this limitation.
     *
     * https://consensys.net/diligence/blog/2019/09/stop-using-soliditys-transfer-now/[Learn more].
     *
     * IMPORTANT: because control is transferred to `recipient`, care must be
     * taken to not create reentrancy vulnerabilities. Consider using
     * {ReentrancyGuard} or the
     * https://solidity.readthedocs.io/en/v0.8.20/security-considerations.html#use-the-checks-effects-interactions-pattern[checks-effects-interactions pattern].
     */
    function sendValue(address payable recipient, uint256 amount) internal {
        if (address(this).balance < amount) {
            revert AddressInsufficientBalance(address(this));
        }

        (bool success, ) = recipient.call{value: amount}("");
        if (!success) {
            revert FailedInnerCall();
        }
    }

    /**
     * @dev Performs a Solidity function call using a low level `call`. A
     * plain `call` is an unsafe replacement for a function call: use this
     * function instead.
     *
     * If `target` reverts with a revert reason or custom error, it is bubbled
     * up by this function (like regular Solidity function calls). However, if
     * the call reverted with no returned reason, this function reverts with a
     * {FailedInnerCall} error.
     *
     * Returns the raw returned data. To convert to the expected return value,
     * use https://solidity.readthedocs.io/en/latest/units-and-global-variables.html?highlight=abi.decode#abi-encoding-and-decoding-functions[`abi.decode`].
     *
     * Requirements:
     *
     * - `target` must be a contract.
     * - calling `target` with `data` must not revert.
     */
    function functionCall(address target, bytes memory data) internal returns (bytes memory) {
        return functionCallWithValue(target, data, 0);
    }

    /**
     * @dev Same as {xref-Address-functionCall-address-bytes-}[`functionCall`],
     * but also transferring `value` wei to `target`.
     *
     * Requirements:
     *
     * - the calling contract must have an ETH balance of at least `value`.
     * - the called Solidity function must be `payable`.
     */
    function functionCallWithValue(address target, bytes memory data, uint256 value) internal returns (bytes memory) {
        if (address(this).balance < value) {
            revert AddressInsufficientBalance(address(this));
        }
        (bool success, bytes memory returndata) = target.call{value: value}(data);
        return verifyCallResultFromTarget(target, success, returndata);
    }

    /**
     * @dev Same as {xref-Address-functionCall-address-bytes-}[`functionCall`],
     * but performing a static call.
     */
    function functionStaticCall(address target, bytes memory data) internal view returns (bytes memory) {
        (bool success, bytes memory returndata) = target.staticcall(data);
        return verifyCallResultFromTarget(target, success, returndata);
    }

    /**
     * @dev Same as {xref-Address-functionCall-address-bytes-}[`functionCall`],
     * but performing a delegate call.
     */
    function functionDelegateCall(address target, bytes memory data) internal returns (bytes memory) {
        (bool success, bytes memory returndata) = target.delegatecall(data);
        return verifyCallResultFromTarget(target, success, returndata);
    }

    /**
     * @dev Tool to verify that a low level call to smart-contract was successful, and reverts if the target
     * was not a contract or bubbling up the revert reason (falling back to {FailedInnerCall}) in case of an
     * unsuccessful call.
     */
    function verifyCallResultFromTarget(
        address target,
        bool success,
        bytes memory returndata
    ) internal view returns (bytes memory) {
        if (!success) {
            _revert(returndata);
        } else {
            // only check if target is a contract if the call was successful and the return data is empty
            // otherwise we already know that it was a contract
            if (returndata.length == 0 && target.code.length == 0) {
                revert AddressEmptyCode(target);
            }
            return returndata;
        }
    }

    /**
     * @dev Tool to verify that a low level call was successful, and reverts if it wasn't, either by bubbling the
     * revert reason or with a default {FailedInnerCall} error.
     */
    function verifyCallResult(bool success, bytes memory returndata) internal pure returns (bytes memory) {
        if (!success) {
            _revert(returndata);
        } else {
            return returndata;
        }
    }

    /**
     * @dev Reverts with returndata if present. Otherwise reverts with {FailedInnerCall}.
     */
    function _revert(bytes memory returndata) private pure {
        // Look for revert reason and bubble it up if present
        if (returndata.length > 0) {
            // The easiest way to bubble the revert reason is using memory via assembly
            /// @solidity memory-safe-assembly
            assembly {
                let returndata_size := mload(returndata)
                revert(add(32, returndata), returndata_size)
            }
        } else {
            revert FailedInnerCall();
        }
    }
}

// lib/openzeppelin-contracts/contracts/utils/Context.sol

// OpenZeppelin Contracts (last updated v5.0.1) (utils/Context.sol)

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

// lib/openzeppelin-contracts/contracts/utils/introspection/IERC165.sol

// OpenZeppelin Contracts (last updated v5.0.0) (utils/introspection/IERC165.sol)

/**
 * @dev Interface of the ERC165 standard, as defined in the
 * https://eips.ethereum.org/EIPS/eip-165[EIP].
 *
 * Implementers can declare support of contract interfaces, which can then be
 * queried by others ({ERC165Checker}).
 *
 * For an implementation, see {ERC165}.
 */
interface IERC165 {
    /**
     * @dev Returns true if this contract implements the interface defined by
     * `interfaceId`. See the corresponding
     * https://eips.ethereum.org/EIPS/eip-165#how-interfaces-are-identified[EIP section]
     * to learn more about how these ids are created.
     *
     * This function call must use less than 30 000 gas.
     */
    function supportsInterface(bytes4 interfaceId) external view returns (bool);
}

// src/interfaces/IRuleOperation.sol

interface IRuleOperation {
    /**
     * @dev Returns true if the transfer is valid, and false otherwise.
     */
    function operateOnTransfer(
        address _from,
        address _to,
        uint256 _amount
    ) external returns (bool isValid);
}

// src/rules/validation/abstract/RuleAddressList/RuleAddressListInternal.sol

/**
 * @title a list manager
 */

abstract contract RuleAddressListInternal {
    error Rulelist_AddressAlreadylisted();
    error Rulelist_AddressNotPresent();

    mapping(address => bool) private list;
    // Number of addresses in the list at the moment
    uint256 private numAddressesList;

    /**
     * @notice Add addresses to the list
     * If one of addresses already exist, there is no change for this address. The transaction remains valid (no revert).
     * @param listTargetAddresses an array with the addresses to list
     */
    function _addAddressesToThelist(
        address[] calldata listTargetAddresses
    ) internal {
        uint256 numAddressesListLocal = numAddressesList;
        for (uint256 i = 0; i < listTargetAddresses.length; ++i) {
            if (!list[listTargetAddresses[i]]) {
                list[listTargetAddresses[i]] = true;
                ++numAddressesListLocal;
            }
        }
        numAddressesList = numAddressesListLocal;
    }

    /**
     * @notice Remove addresses from the list
     * If the address does not exist in the list, there is no change for this address.
     * The transaction remains valid (no revert).
     * @param listTargetAddresses an array with the addresses to remove
     */
    function _removeAddressesFromThelist(
        address[] calldata listTargetAddresses
    ) internal {
        uint256 numAddressesListLocal = numAddressesList;
        for (uint256 i = 0; i < listTargetAddresses.length; ++i) {
            if (list[listTargetAddresses[i]]) {
                list[listTargetAddresses[i]] = false;
                --numAddressesListLocal;
            }
        }
        numAddressesList = numAddressesListLocal;
    }

    /**
     * @notice Add one address to the list
     * If the address already exists, the transaction is reverted to save gas.
     * @param targetAddress The address to list
     */
    function _addAddressToThelist(address targetAddress) internal {
        if (list[targetAddress]) {
            revert Rulelist_AddressAlreadylisted();
        }
        list[targetAddress] = true;
        ++numAddressesList;
    }

    /**
     * @notice Remove one address from the list
     * If the address does not exist in the list, the transaction is reverted to save gas.
     * @param targetAddress The address to remove
     *
     */
    function _removeAddressFromThelist(address targetAddress) internal {
        if (!list[targetAddress]) {
            revert Rulelist_AddressNotPresent();
        }
        list[targetAddress] = false;
        --numAddressesList;
    }

    /**
     * @notice Get the number of listed addresses
     * @return Number of listed addresses
     *
     */
    function _numberListedAddress() internal view returns (uint256) {
        return numAddressesList;
    }

    /**
     * @notice Know if an address is listed or not
     * @param _targetAddress The concerned address
     * @return True if the address is listed, false otherwise
     *
     */
    function _addressIsListed(
        address _targetAddress
    ) internal view returns (bool) {
        return list[_targetAddress];
    }
}

// src/rules/validation/abstract/RuleAddressList/invariantStorage/RuleAddressListInvariantStorage.sol

abstract contract RuleAddressListInvariantStorage {
    /* ============ Events ============ */
    event AddAddressesToTheList(address[] listTargetAddresses);
    event RemoveAddressesFromTheList(address[] listTargetAddresses);
    event AddAddressToTheList(address targetAddress);
    event RemoveAddressFromTheList(address targetAddress);

    /* ============ Custom errors ============ */
    error RuleAddressList_AdminWithAddressZeroNotAllowed();

    /* ============ Role ============ */
    bytes32 public constant ADDRESS_LIST_REMOVE_ROLE =
        keccak256("ADDRESS_LIST_REMOVE_ROLE");
    bytes32 public constant ADDRESS_LIST_ADD_ROLE =
        keccak256("ADDRESS_LIST_ADD_ROLE");
}

// src/rules/validation/abstract/RuleCommonInvariantStorage.sol

abstract contract RuleCommonInvariantStorage {
    // Text
    string constant TEXT_CODE_NOT_FOUND = "Unknown restriction code";
}

// lib/openzeppelin-contracts/contracts/metatx/ERC2771Context.sol

// OpenZeppelin Contracts (last updated v5.0.1) (metatx/ERC2771Context.sol)

/**
 * @dev Context variant with ERC2771 support.
 *
 * WARNING: Avoid using this pattern in contracts that rely in a specific calldata length as they'll
 * be affected by any forwarder whose `msg.data` is suffixed with the `from` address according to the ERC2771
 * specification adding the address size in bytes (20) to the calldata size. An example of an unexpected
 * behavior could be an unintended fallback (or another function) invocation while trying to invoke the `receive`
 * function only accessible if `msg.data.length == 0`.
 *
 * WARNING: The usage of `delegatecall` in this contract is dangerous and may result in context corruption.
 * Any forwarded request to this contract triggering a `delegatecall` to itself will result in an invalid {_msgSender}
 * recovery.
 */
abstract contract ERC2771Context is Context {
    /// @custom:oz-upgrades-unsafe-allow state-variable-immutable
    address private immutable _trustedForwarder;

    /**
     * @dev Initializes the contract with a trusted forwarder, which will be able to
     * invoke functions on this contract on behalf of other accounts.
     *
     * NOTE: The trusted forwarder can be replaced by overriding {trustedForwarder}.
     */
    /// @custom:oz-upgrades-unsafe-allow constructor
    constructor(address trustedForwarder_) {
        _trustedForwarder = trustedForwarder_;
    }

    /**
     * @dev Returns the address of the trusted forwarder.
     */
    function trustedForwarder() public view virtual returns (address) {
        return _trustedForwarder;
    }

    /**
     * @dev Indicates whether any particular address is the trusted forwarder.
     */
    function isTrustedForwarder(address forwarder) public view virtual returns (bool) {
        return forwarder == trustedForwarder();
    }

    /**
     * @dev Override for `msg.sender`. Defaults to the original `msg.sender` whenever
     * a call is not performed by the trusted forwarder or the calldata length is less than
     * 20 bytes (an address length).
     */
    function _msgSender() internal view virtual override returns (address) {
        uint256 calldataLength = msg.data.length;
        uint256 contextSuffixLength = _contextSuffixLength();
        if (isTrustedForwarder(msg.sender) && calldataLength >= contextSuffixLength) {
            return address(bytes20(msg.data[calldataLength - contextSuffixLength:]));
        } else {
            return super._msgSender();
        }
    }

    /**
     * @dev Override for `msg.data`. Defaults to the original `msg.data` whenever
     * a call is not performed by the trusted forwarder or the calldata length is less than
     * 20 bytes (an address length).
     */
    function _msgData() internal view virtual override returns (bytes calldata) {
        uint256 calldataLength = msg.data.length;
        uint256 contextSuffixLength = _contextSuffixLength();
        if (isTrustedForwarder(msg.sender) && calldataLength >= contextSuffixLength) {
            return msg.data[:calldataLength - contextSuffixLength];
        } else {
            return super._msgData();
        }
    }

    /**
     * @dev ERC-2771 specifies the context as being a single address (20 bytes).
     */
    function _contextSuffixLength() internal view virtual override returns (uint256) {
        return 20;
    }
}

// lib/openzeppelin-contracts/contracts/utils/introspection/ERC165.sol

// OpenZeppelin Contracts (last updated v5.0.0) (utils/introspection/ERC165.sol)

/**
 * @dev Implementation of the {IERC165} interface.
 *
 * Contracts that want to implement ERC165 should inherit from this contract and override {supportsInterface} to check
 * for the additional interface id that will be supported. For example:
 *
 * ```solidity
 * function supportsInterface(bytes4 interfaceId) public view virtual override returns (bool) {
 *     return interfaceId == type(MyInterface).interfaceId || super.supportsInterface(interfaceId);
 * }
 * ```
 */
abstract contract ERC165 is IERC165 {
    /**
     * @dev See {IERC165-supportsInterface}.
     */
    function supportsInterface(bytes4 interfaceId) public view virtual returns (bool) {
        return interfaceId == type(IERC165).interfaceId;
    }
}

// src/rules/validation/abstract/RuleAddressList/invariantStorage/RuleWhitelistInvariantStorage.sol

abstract contract RuleWhitelistInvariantStorage is RuleCommonInvariantStorage {
    /* ============ String message ============ */
    string constant TEXT_ADDRESS_FROM_NOT_WHITELISTED =
        "The sender is not in the whitelist";
    string constant TEXT_ADDRESS_TO_NOT_WHITELISTED =
        "The recipient is not in the whitelist";

    /* ============ Code ============ */
    // It is very important that each rule uses an unique code
    uint8 public constant CODE_ADDRESS_FROM_NOT_WHITELISTED = 21;
    uint8 public constant CODE_ADDRESS_TO_NOT_WHITELISTED = 22;
}

// lib/CMTAT/contracts/interfaces/draft-IERC1404/draft-IERC1404Wrapper.sol

interface IERC1404Wrapper is IERC1404, IERC1404EnumCode  {

    /**
     * @dev Returns true if the transfer is valid, and false otherwise.
     */
    function validateTransfer(
        address _from,
        address _to,
        uint256 _amount
    ) external view returns (bool isValid);
}

// src/modules/MetaTxModuleStandalone.sol

/**
 * @dev Meta transaction (gasless) module.
 */
abstract contract MetaTxModuleStandalone is ERC2771Context {
    constructor(address trustedForwarder) ERC2771Context(trustedForwarder) {
        // Nothing to do
    }
}

// lib/CMTAT/contracts/interfaces/engine/IRuleEngine.sol

/*
* @dev minimum interface to define a RuleEngine
*/
interface IRuleEngine is IERC1404Wrapper {
    /**
     * @dev Returns true if the operation is a success, and false otherwise.
     */
    function operateOnTransfer(
        address _from,
        address _to,
        uint256 _amount
    ) external returns (bool isValid);
   
}

// lib/openzeppelin-contracts/contracts/token/ERC20/utils/SafeERC20.sol

// OpenZeppelin Contracts (last updated v5.0.0) (token/ERC20/utils/SafeERC20.sol)

/**
 * @title SafeERC20
 * @dev Wrappers around ERC20 operations that throw on failure (when the token
 * contract returns false). Tokens that return no value (and instead revert or
 * throw on failure) are also supported, non-reverting calls are assumed to be
 * successful.
 * To use this library you can add a `using SafeERC20 for IERC20;` statement to your contract,
 * which allows you to call the safe operations as `token.safeTransfer(...)`, etc.
 */
library SafeERC20 {
    using Address for address;

    /**
     * @dev An operation with an ERC20 token failed.
     */
    error SafeERC20FailedOperation(address token);

    /**
     * @dev Indicates a failed `decreaseAllowance` request.
     */
    error SafeERC20FailedDecreaseAllowance(address spender, uint256 currentAllowance, uint256 requestedDecrease);

    /**
     * @dev Transfer `value` amount of `token` from the calling contract to `to`. If `token` returns no value,
     * non-reverting calls are assumed to be successful.
     */
    function safeTransfer(IERC20 token, address to, uint256 value) internal {
        _callOptionalReturn(token, abi.encodeCall(token.transfer, (to, value)));
    }

    /**
     * @dev Transfer `value` amount of `token` from `from` to `to`, spending the approval given by `from` to the
     * calling contract. If `token` returns no value, non-reverting calls are assumed to be successful.
     */
    function safeTransferFrom(IERC20 token, address from, address to, uint256 value) internal {
        _callOptionalReturn(token, abi.encodeCall(token.transferFrom, (from, to, value)));
    }

    /**
     * @dev Increase the calling contract's allowance toward `spender` by `value`. If `token` returns no value,
     * non-reverting calls are assumed to be successful.
     */
    function safeIncreaseAllowance(IERC20 token, address spender, uint256 value) internal {
        uint256 oldAllowance = token.allowance(address(this), spender);
        forceApprove(token, spender, oldAllowance + value);
    }

    /**
     * @dev Decrease the calling contract's allowance toward `spender` by `requestedDecrease`. If `token` returns no
     * value, non-reverting calls are assumed to be successful.
     */
    function safeDecreaseAllowance(IERC20 token, address spender, uint256 requestedDecrease) internal {
        unchecked {
            uint256 currentAllowance = token.allowance(address(this), spender);
            if (currentAllowance < requestedDecrease) {
                revert SafeERC20FailedDecreaseAllowance(spender, currentAllowance, requestedDecrease);
            }
            forceApprove(token, spender, currentAllowance - requestedDecrease);
        }
    }

    /**
     * @dev Set the calling contract's allowance toward `spender` to `value`. If `token` returns no value,
     * non-reverting calls are assumed to be successful. Meant to be used with tokens that require the approval
     * to be set to zero before setting it to a non-zero value, such as USDT.
     */
    function forceApprove(IERC20 token, address spender, uint256 value) internal {
        bytes memory approvalCall = abi.encodeCall(token.approve, (spender, value));

        if (!_callOptionalReturnBool(token, approvalCall)) {
            _callOptionalReturn(token, abi.encodeCall(token.approve, (spender, 0)));
            _callOptionalReturn(token, approvalCall);
        }
    }

    /**
     * @dev Imitates a Solidity high-level call (i.e. a regular function call to a contract), relaxing the requirement
     * on the return value: the return value is optional (but if data is returned, it must not be false).
     * @param token The token targeted by the call.
     * @param data The call data (encoded using abi.encode or one of its variants).
     */
    function _callOptionalReturn(IERC20 token, bytes memory data) private {
        // We need to perform a low level call here, to bypass Solidity's return data size checking mechanism, since
        // we're implementing it ourselves. We use {Address-functionCall} to perform this call, which verifies that
        // the target address contains contract code and also asserts for success in the low-level call.

        bytes memory returndata = address(token).functionCall(data);
        if (returndata.length != 0 && !abi.decode(returndata, (bool))) {
            revert SafeERC20FailedOperation(address(token));
        }
    }

    /**
     * @dev Imitates a Solidity high-level call (i.e. a regular function call to a contract), relaxing the requirement
     * on the return value: the return value is optional (but if data is returned, it must not be false).
     * @param token The token targeted by the call.
     * @param data The call data (encoded using abi.encode or one of its variants).
     *
     * This is a variant of {_callOptionalReturn} that silents catches all reverts and returns a bool instead.
     */
    function _callOptionalReturnBool(IERC20 token, bytes memory data) private returns (bool) {
        // We need to perform a low level call here, to bypass Solidity's return data size checking mechanism, since
        // we're implementing it ourselves. We cannot use {Address-functionCall} here since this should return false
        // and not revert is the subcall reverts.

        (bool success, bytes memory returndata) = address(token).call(data);
        return success && (returndata.length == 0 || abi.decode(returndata, (bool))) && address(token).code.length > 0;
    }
}

// src/interfaces/IRuleValidation.sol

interface IRuleValidation is IERC1404Wrapper {
    /**
     * @dev Returns true if the restriction code exists, and false otherwise.
     */
    function canReturnTransferRestrictionCode(
        uint8 _restrictionCode
    ) external view returns (bool);
}

// lib/openzeppelin-contracts/contracts/access/AccessControl.sol

// OpenZeppelin Contracts (last updated v5.0.0) (access/AccessControl.sol)

/**
 * @dev Contract module that allows children to implement role-based access
 * control mechanisms. This is a lightweight version that doesn't allow enumerating role
 * members except through off-chain means by accessing the contract event logs. Some
 * applications may benefit from on-chain enumerability, for those cases see
 * {AccessControlEnumerable}.
 *
 * Roles are referred to by their `bytes32` identifier. These should be exposed
 * in the external API and be unique. The best way to achieve this is by
 * using `public constant` hash digests:
 *
 * ```solidity
 * bytes32 public constant MY_ROLE = keccak256("MY_ROLE");
 * ```
 *
 * Roles can be used to represent a set of permissions. To restrict access to a
 * function call, use {hasRole}:
 *
 * ```solidity
 * function foo() public {
 *     require(hasRole(MY_ROLE, msg.sender));
 *     ...
 * }
 * ```
 *
 * Roles can be granted and revoked dynamically via the {grantRole} and
 * {revokeRole} functions. Each role has an associated admin role, and only
 * accounts that have a role's admin role can call {grantRole} and {revokeRole}.
 *
 * By default, the admin role for all roles is `DEFAULT_ADMIN_ROLE`, which means
 * that only accounts with this role will be able to grant or revoke other
 * roles. More complex role relationships can be created by using
 * {_setRoleAdmin}.
 *
 * WARNING: The `DEFAULT_ADMIN_ROLE` is also its own admin: it has permission to
 * grant and revoke this role. Extra precautions should be taken to secure
 * accounts that have been granted it. We recommend using {AccessControlDefaultAdminRules}
 * to enforce additional security measures for this role.
 */
abstract contract AccessControl is Context, IAccessControl, ERC165 {
    struct RoleData {
        mapping(address account => bool) hasRole;
        bytes32 adminRole;
    }

    mapping(bytes32 role => RoleData) private _roles;

    bytes32 public constant DEFAULT_ADMIN_ROLE = 0x00;

    /**
     * @dev Modifier that checks that an account has a specific role. Reverts
     * with an {AccessControlUnauthorizedAccount} error including the required role.
     */
    modifier onlyRole(bytes32 role) {
        _checkRole(role);
        _;
    }

    /**
     * @dev See {IERC165-supportsInterface}.
     */
    function supportsInterface(bytes4 interfaceId) public view virtual override returns (bool) {
        return interfaceId == type(IAccessControl).interfaceId || super.supportsInterface(interfaceId);
    }

    /**
     * @dev Returns `true` if `account` has been granted `role`.
     */
    function hasRole(bytes32 role, address account) public view virtual returns (bool) {
        return _roles[role].hasRole[account];
    }

    /**
     * @dev Reverts with an {AccessControlUnauthorizedAccount} error if `_msgSender()`
     * is missing `role`. Overriding this function changes the behavior of the {onlyRole} modifier.
     */
    function _checkRole(bytes32 role) internal view virtual {
        _checkRole(role, _msgSender());
    }

    /**
     * @dev Reverts with an {AccessControlUnauthorizedAccount} error if `account`
     * is missing `role`.
     */
    function _checkRole(bytes32 role, address account) internal view virtual {
        if (!hasRole(role, account)) {
            revert AccessControlUnauthorizedAccount(account, role);
        }
    }

    /**
     * @dev Returns the admin role that controls `role`. See {grantRole} and
     * {revokeRole}.
     *
     * To change a role's admin, use {_setRoleAdmin}.
     */
    function getRoleAdmin(bytes32 role) public view virtual returns (bytes32) {
        return _roles[role].adminRole;
    }

    /**
     * @dev Grants `role` to `account`.
     *
     * If `account` had not been already granted `role`, emits a {RoleGranted}
     * event.
     *
     * Requirements:
     *
     * - the caller must have ``role``'s admin role.
     *
     * May emit a {RoleGranted} event.
     */
    function grantRole(bytes32 role, address account) public virtual onlyRole(getRoleAdmin(role)) {
        _grantRole(role, account);
    }

    /**
     * @dev Revokes `role` from `account`.
     *
     * If `account` had been granted `role`, emits a {RoleRevoked} event.
     *
     * Requirements:
     *
     * - the caller must have ``role``'s admin role.
     *
     * May emit a {RoleRevoked} event.
     */
    function revokeRole(bytes32 role, address account) public virtual onlyRole(getRoleAdmin(role)) {
        _revokeRole(role, account);
    }

    /**
     * @dev Revokes `role` from the calling account.
     *
     * Roles are often managed via {grantRole} and {revokeRole}: this function's
     * purpose is to provide a mechanism for accounts to lose their privileges
     * if they are compromised (such as when a trusted device is misplaced).
     *
     * If the calling account had been revoked `role`, emits a {RoleRevoked}
     * event.
     *
     * Requirements:
     *
     * - the caller must be `callerConfirmation`.
     *
     * May emit a {RoleRevoked} event.
     */
    function renounceRole(bytes32 role, address callerConfirmation) public virtual {
        if (callerConfirmation != _msgSender()) {
            revert AccessControlBadConfirmation();
        }

        _revokeRole(role, callerConfirmation);
    }

    /**
     * @dev Sets `adminRole` as ``role``'s admin role.
     *
     * Emits a {RoleAdminChanged} event.
     */
    function _setRoleAdmin(bytes32 role, bytes32 adminRole) internal virtual {
        bytes32 previousAdminRole = getRoleAdmin(role);
        _roles[role].adminRole = adminRole;
        emit RoleAdminChanged(role, previousAdminRole, adminRole);
    }

    /**
     * @dev Attempts to grant `role` to `account` and returns a boolean indicating if `role` was granted.
     *
     * Internal function without access restriction.
     *
     * May emit a {RoleGranted} event.
     */
    function _grantRole(bytes32 role, address account) internal virtual returns (bool) {
        if (!hasRole(role, account)) {
            _roles[role].hasRole[account] = true;
            emit RoleGranted(role, account, _msgSender());
            return true;
        } else {
            return false;
        }
    }

    /**
     * @dev Attempts to revoke `role` to `account` and returns a boolean indicating if `role` was revoked.
     *
     * Internal function without access restriction.
     *
     * May emit a {RoleRevoked} event.
     */
    function _revokeRole(bytes32 role, address account) internal virtual returns (bool) {
        if (hasRole(role, account)) {
            _roles[role].hasRole[account] = false;
            emit RoleRevoked(role, account, _msgSender());
            return true;
        } else {
            return false;
        }
    }
}

// src/rules/validation/abstract/RuleValidateTransfer.sol

abstract contract RuleValidateTransfer is IRuleValidation {
    /**
     * @notice Validate a transfer
     * @param _from the origin address
     * @param _to the destination address
     * @param _amount to transfer
     * @return isValid => true if the transfer is valid, false otherwise
     **/
    function validateTransfer(
        address _from,
        address _to,
        uint256 _amount
    ) public view override returns (bool isValid) {
        // does not work without this keyword "Undeclared identifier"
        return
            this.detectTransferRestriction(_from, _to, _amount) ==
            uint8(REJECTED_CODE_BASE.TRANSFER_OK);
    }
}

// src/rules/validation/abstract/RuleWhitelistCommon.sol

abstract contract RuleWhitelistCommon is
    RuleValidateTransfer,
    RuleWhitelistInvariantStorage
{
    /**
     * @notice To know if the restriction code is valid for this rule or not
     * @param _restrictionCode The target restriction code
     * @return true if the restriction code is known, false otherwise
     **/
    function canReturnTransferRestrictionCode(
        uint8 _restrictionCode
    ) external pure override returns (bool) {
        return
            _restrictionCode == CODE_ADDRESS_FROM_NOT_WHITELISTED ||
            _restrictionCode == CODE_ADDRESS_TO_NOT_WHITELISTED;
    }

    /**
     * @notice Return the corresponding message
     * @param _restrictionCode The target restriction code
     * @return true if the transfer is valid, false otherwise
     **/
    function messageForTransferRestriction(
        uint8 _restrictionCode
    ) external pure override returns (string memory) {
        if (_restrictionCode == CODE_ADDRESS_FROM_NOT_WHITELISTED) {
            return TEXT_ADDRESS_FROM_NOT_WHITELISTED;
        } else if (_restrictionCode == CODE_ADDRESS_TO_NOT_WHITELISTED) {
            return TEXT_ADDRESS_TO_NOT_WHITELISTED;
        } else {
            return TEXT_CODE_NOT_FOUND;
        }
    }
}

// src/rules/validation/abstract/RuleAddressList/RuleAddressList.sol

/**
@title an addresses list manager
*/

abstract contract RuleAddressList is
    AccessControl,
    MetaTxModuleStandalone,
    RuleAddressListInternal,
    RuleAddressListInvariantStorage
{
    // Number of addresses in the list at the moment
    uint256 private numAddressesWhitelisted;

    /**
     * @param admin Address of the contract (Access Control)
     * @param forwarderIrrevocable Address of the forwarder, required for the gasless support
     */
    constructor(
        address admin,
        address forwarderIrrevocable
    ) MetaTxModuleStandalone(forwarderIrrevocable) {
        if (admin == address(0)) {
            revert RuleAddressList_AdminWithAddressZeroNotAllowed();
        }
        _grantRole(DEFAULT_ADMIN_ROLE, admin);
    }

    /**
     * @notice Add addresses to the list
     * If one of addresses already exist, there is no change for this address. The transaction remains valid (no revert).
     * @param listTargetAddresses an array with the addresses to list
     */
    function addAddressesToTheList(
        address[] calldata listTargetAddresses
    ) public onlyRole(ADDRESS_LIST_ADD_ROLE) {
        _addAddressesToThelist(listTargetAddresses);
        emit AddAddressesToTheList(listTargetAddresses);
    }

    /**
     * @notice Remove addresses from the list
     * If the address does not exist in the list, there is no change for this address.
     * The transaction remains valid (no revert).
     * @param listTargetAddresses an array with the addresses to remove
     */
    function removeAddressesFromTheList(
        address[] calldata listTargetAddresses
    ) public onlyRole(ADDRESS_LIST_REMOVE_ROLE) {
        _removeAddressesFromThelist(listTargetAddresses);
        emit RemoveAddressesFromTheList(listTargetAddresses);
    }

    /**
     * @notice Add one address to the list
     * If the address already exists, the transaction is reverted to save gas.
     * @param targetAddress The address to list
     */
    function addAddressToTheList(
        address targetAddress
    ) public onlyRole(ADDRESS_LIST_ADD_ROLE) {
        _addAddressToThelist(targetAddress);
        emit AddAddressToTheList(targetAddress);
    }

    /**
     * @notice Remove one address from the list
     * If the address does not exist in the list, the transaction is reverted to save gas.
     * @param targetAddress The address to remove
     *
     */
    function removeAddressFromTheList(
        address targetAddress
    ) public onlyRole(ADDRESS_LIST_REMOVE_ROLE) {
        _removeAddressFromThelist(targetAddress);
        emit RemoveAddressFromTheList(targetAddress);
    }

    /**
     * @notice Get the number of listed addresses
     * @return Number of listed addresses
     *
     */
    function numberListedAddress() public view returns (uint256) {
        return _numberListedAddress();
    }

    /**
     * @notice Know if an address is listed or not
     * @param _targetAddress The concerned address
     * @return True if the address is listed, false otherwise
     *
     */
    function addressIsListed(
        address _targetAddress
    ) public view returns (bool) {
        return _addressIsListed(_targetAddress);
    }

    /**
     * @notice batch version of {addressIsListed}
     *
     */
    function addressIsListedBatch(
        address[] memory _targetAddresses
    ) public view returns (bool[] memory) {
        bool[] memory isListed = new bool[](_targetAddresses.length);
        for (uint256 i = 0; i < _targetAddresses.length; ++i) {
            isListed[i] = _addressIsListed(_targetAddresses[i]);
        }
        return isListed;
    }

    /* ============ ACCESS CONTROL ============ */
    /**
     * @dev Returns `true` if `account` has been granted `role`.
     */
    function hasRole(
        bytes32 role,
        address account
    ) public view virtual override(AccessControl) returns (bool) {
        // The Default Admin has all roles
        if (AccessControl.hasRole(DEFAULT_ADMIN_ROLE, account)) {
            return true;
        }
        return AccessControl.hasRole(role, account);
    }

    /*//////////////////////////////////////////////////////////////
                           ERC-2771
    //////////////////////////////////////////////////////////////*/

    /**
     * @dev This surcharge is not necessary if you do not use the MetaTxModule
     */
    function _msgSender()
        internal
        view
        override(ERC2771Context, Context)
        returns (address sender)
    {
        return ERC2771Context._msgSender();
    }

    /**
     * @dev This surcharge is not necessary if you do not use the MetaTxModule
     */
    function _msgData()
        internal
        view
        override(ERC2771Context, Context)
        returns (bytes calldata)
    {
        return ERC2771Context._msgData();
    }

    /**
     * @dev This surcharge is not necessary if you do not use the MetaTxModule
     */
    function _contextSuffixLength()
        internal
        view
        override(ERC2771Context, Context)
        returns (uint256)
    {
        return ERC2771Context._contextSuffixLength();
    }
}

// src/rules/validation/RuleWhitelist.sol

/**
 * @title a whitelist manager
 */
contract RuleWhitelist is RuleAddressList, RuleWhitelistCommon {
    /**
     * @param admin Address of the contract (Access Control)
     * @param forwarderIrrevocable Address of the forwarder, required for the gasless support
     */
    constructor(
        address admin,
        address forwarderIrrevocable
    ) RuleAddressList(admin, forwarderIrrevocable) {}

    /**
     * @notice Check if an addres is in the whitelist or not
     * @param _from the origin address
     * @param _to the destination address
     * @return The restricion code or REJECTED_CODE_BASE.TRANSFER_OK
     **/
    function detectTransferRestriction(
        address _from,
        address _to,
        uint256 /*_amount */
    ) public view override returns (uint8) {
        if (!addressIsListed(_from)) {
            return CODE_ADDRESS_FROM_NOT_WHITELISTED;
        } else if (!addressIsListed(_to)) {
            return CODE_ADDRESS_TO_NOT_WHITELISTED;
        } else {
            return uint8(REJECTED_CODE_BASE.TRANSFER_OK);
        }
    }
}

// src/rules/operation/abstract/RuleConditionalTransferInvariantStorage.sol

abstract contract RuleConditionalTransferInvariantStorage is
    RuleCommonInvariantStorage
{
    /* ============ Struct ============ */
    /**
     * perform automatically a transfer if the transfer request is approved.
     * To perform the transfer, the token holder has to approve the rule to spend tokens on his behalf (standard ERC-20 approval).
     * If the allowance is not sufficient, the request will be approved, but without performing the transfer.
     */
    struct AUTOMATIC_TRANSFER {
        bool isActivate;
        IERC20 cmtat;
    }

    struct ISSUANCE {
        // Authorize mint without the need of approval
        bool authorizedMintWithoutApproval;
        // Authorize burn without the need of approval
        bool authorizedBurnWithoutApproval;
    }

    struct TIME_LIMIT {
        // time limit for an operator to approve a request
        uint256 timeLimitToApprove;
        // once a request is approved, time limit for the token holder to perform the transfer
        uint256 timeLimitToTransfer;
    }

    struct AUTOMATIC_APPROVAL {
        bool isActivate;
        /**
         * If the transfer is not approved or denied within {timeLimitBeforeAutomaticApproval},
         * the request is considered as approved during a transfer.
         */
        uint256 timeLimitBeforeAutomaticApproval;
    }

    struct OPTION {
        ISSUANCE issuance;
        TIME_LIMIT timeLimit;
        AUTOMATIC_APPROVAL automaticApproval;
        AUTOMATIC_TRANSFER automaticTransfer;
    }

    struct TransferRequestKeyElement {
        address from;
        address to;
        uint256 value;
    }

    struct TransferRequest {
        bytes32 key;
        uint256 id;
        TransferRequestKeyElement keyElement;
        uint256 askTime;
        uint256 maxTime;
        STATUS status;
    }
    /* ============ Enum ============ */
    enum STATUS {
        NONE,
        WAIT,
        APPROVED,
        DENIED,
        EXECUTED
    }

    /* ============ Role ============ */
    bytes32 public constant RULE_ENGINE_CONTRACT_ROLE =
        keccak256("RULE_ENGINE_CONTRACT_ROLE");
    bytes32 public constant RULE_CONDITIONAL_TRANSFER_OPERATOR_ROLE =
        keccak256("RULE_CONDITIONAL_TRANSFER_OPERATOR_ROLE");

    /* ============ State variables ============ */
    string constant TEXT_TRANSFER_REQUEST_NOT_APPROVED =
        "The request is not approved";
    // Code
    // It is very important that each rule uses an unique code
    uint8 public constant CODE_TRANSFER_REQUEST_NOT_APPROVED = 51;

    /* ============ Custom error ============ */
    error RuleConditionalTransfer_AdminWithAddressZeroNotAllowed();
    error RuleConditionalTransfer_TransferAlreadyApproved();
    error RuleConditionalTransfer_Wrong_Status();
    error RuleConditionalTransfer_timeExceeded();
    error RuleConditionalTransfer_TransferDenied();
    error RuleConditionalTransfer_InvalidId();
    error RuleConditionalTransfer_InvalidSender();
    error RuleConditionalTransfer_InvalidValueApproved();
    error RuleConditionalTransfer_CannotDeniedPartially();
    error RuleConditionalTransfer_InvalidLengthArray();
    error RuleConditionalTransfer_EmptyArray();

    /* ============ Events ============ */
    event transferProcessed(
        bytes32 indexed key,
        address indexed from,
        address indexed to,
        uint256 value,
        uint256 id
    );
    event transferWaiting(
        bytes32 indexed key,
        address indexed from,
        address indexed to,
        uint256 value,
        uint256 id
    );
    event transferApproved(
        bytes32 indexed key,
        address indexed from,
        address indexed to,
        uint256 value,
        uint256 id
    );
    event transferDenied(
        bytes32 indexed key,
        address indexed from,
        address indexed to,
        uint256 value,
        uint256 id
    );
    event transferReset(
        bytes32 indexed key,
        address indexed from,
        address indexed to,
        uint256 value,
        uint256 id
    );

    event WhitelistConditionalTransfer(
        RuleWhitelist indexed whitelistConditionalTransfer
    );
}

// src/rules/operation/abstract/RuleConditionalTransferOperator.sol

/**
 * @title Restricted functions
 */
abstract contract RuleConditionalTransferOperator is
    AccessControl,
    RuleConditionalTransferInvariantStorage
{
    // Security
    using SafeERC20 for IERC20;
    /* ============ State Variables ============ */
    OPTION public options;
    uint256 public requestId;
    mapping(uint256 => bytes32) public IdToKey;
    mapping(bytes32 => TransferRequest) public transferRequests;
    RuleWhitelist public whitelistConditionalTransfer;

    /*//////////////////////////////////////////////////////////////
                            PUBLIC/EXTERNAL FUNCTIONS
    //////////////////////////////////////////////////////////////*/

    /**
     * @notice set a whitelist. A transfer does not need of an approved request if from and to are in the whitelist
     */
    function setConditionalWhitelist(
        RuleWhitelist newWhitelistConditionalTransfer
    ) public onlyRole(RULE_CONDITIONAL_TRANSFER_OPERATOR_ROLE) {
        whitelistConditionalTransfer = newWhitelistConditionalTransfer;
        emit WhitelistConditionalTransfer(newWhitelistConditionalTransfer);
    }

    /**
     * @notice set/unset the issuance options (mint & burn)
     */
    function setIssuanceOptions(
        ISSUANCE calldata issuance_
    ) public onlyRole(RULE_CONDITIONAL_TRANSFER_OPERATOR_ROLE) {
        if (
            options.issuance.authorizedMintWithoutApproval !=
            issuance_.authorizedMintWithoutApproval
        ) {
            options.issuance.authorizedMintWithoutApproval = issuance_
                .authorizedMintWithoutApproval;
        }
        if (
            options.issuance.authorizedBurnWithoutApproval !=
            issuance_.authorizedBurnWithoutApproval
        ) {
            options.issuance.authorizedBurnWithoutApproval = issuance_
                .authorizedBurnWithoutApproval;
        }
    }

    /**
     * @notice set/unset the option to perform the transfer if the request is approved by the rule operator.
     * To perform the transfer, the token holder has to approve the rule to spend tokens on his behalf (standard ERC-20 approval).
     * If the allowance is not sufficient, the request will be approved, but without performing the transfer.
     */
    function setAutomaticTransfer(
        AUTOMATIC_TRANSFER calldata automaticTransfer_
    ) public onlyRole(RULE_CONDITIONAL_TRANSFER_OPERATOR_ROLE) {
        if (
            automaticTransfer_.isActivate !=
            options.automaticTransfer.isActivate
        ) {
            options.automaticTransfer.isActivate = automaticTransfer_
                .isActivate;
        }
        // No need to put the cmtat to zero to deactivate automaticTransfer
        if (
            address(automaticTransfer_.cmtat) !=
            address(options.automaticTransfer.cmtat)
        ) {
            options.automaticTransfer.cmtat = automaticTransfer_.cmtat;
        }
    }

    /**
     * @notice set time limit for new requests (Approval and transfer)
     * timeLimitToApprove: time limit for an operator to approve a request
     * timeLimitToTransfer: once a request is approved, time limit for the token holder to perform the transfer
     */
    function setTimeLimit(
        TIME_LIMIT memory timeLimit_
    ) public onlyRole(RULE_CONDITIONAL_TRANSFER_OPERATOR_ROLE) {
        if (
            options.timeLimit.timeLimitToApprove !=
            timeLimit_.timeLimitToApprove
        ) {
            options.timeLimit.timeLimitToApprove = timeLimit_
                .timeLimitToApprove;
        }
        if (
            options.timeLimit.timeLimitToTransfer !=
            timeLimit_.timeLimitToTransfer
        ) {
            options.timeLimit.timeLimitToTransfer = timeLimit_
                .timeLimitToTransfer;
        }
    }

    /**
     * @notice  If the transfer is not approved or denied within {timeLimitBeforeAutomaticApproval},
     * the request is considered as approved during a transfer.
     *
     */
    function setAutomaticApproval(
        AUTOMATIC_APPROVAL memory automaticApproval_
    ) public onlyRole(RULE_CONDITIONAL_TRANSFER_OPERATOR_ROLE) {
        if (
            options.automaticApproval.isActivate !=
            automaticApproval_.isActivate
        ) {
            options.automaticApproval.isActivate = automaticApproval_
                .isActivate;
        }
        if (
            options.automaticApproval.timeLimitBeforeAutomaticApproval !=
            automaticApproval_.timeLimitBeforeAutomaticApproval
        ) {
            options
                .automaticApproval
                .timeLimitBeforeAutomaticApproval = automaticApproval_
                .timeLimitBeforeAutomaticApproval;
        }
    }

    /**
     * @notice create a transfer request directly approved
     */
    function createTransferRequestWithApproval(
        TransferRequestKeyElement calldata keyElement
    ) public onlyRole(RULE_CONDITIONAL_TRANSFER_OPERATOR_ROLE) {
        _createTransferRequestWithApproval(keyElement);
    }

    /**
     * @notice approve a transferRequest
     * @param keyElement contains from, to, value
     * @param partialValue amount approved. Put 0 if all the amount specified by value is approved.
     * @param isApproved approved (true) or refused (false). Put true if you use partialApproval
     */
    function approveTransferRequest(
        TransferRequestKeyElement calldata keyElement,
        uint256 partialValue,
        bool isApproved
    ) public onlyRole(RULE_CONDITIONAL_TRANSFER_OPERATOR_ROLE) {
        _approveTransferRequestKeyElement(keyElement, partialValue, isApproved);
    }

    /**
     * @notice approve a transferRequestby using its id
     */
    function approveTransferRequestWithId(
        uint256 requestId_,
        bool isApproved
    ) public onlyRole(RULE_CONDITIONAL_TRANSFER_OPERATOR_ROLE) {
        if (requestId_ + 1 > requestId) {
            revert RuleConditionalTransfer_InvalidId();
        }
        TransferRequest memory transferRequest = transferRequests[
            IdToKey[requestId_]
        ];
        _approveRequest(transferRequest, isApproved);
    }

    /**
     * @notice reset to None the status of a request
     */
    function resetRequestStatus(
        uint256 requestId_
    ) public onlyRole(RULE_CONDITIONAL_TRANSFER_OPERATOR_ROLE) {
        if (requestId_ + 1 > requestId) {
            revert RuleConditionalTransfer_InvalidId();
        }
        bytes32 key = IdToKey[requestId_];
        _resetRequestStatus(key);
    }

    /* ============ Batch function ============ */
    /**
     * @notice Batch version of {approveTransferRequestWithId}
     */
    function approveTransferRequestBatchWithId(
        uint256[] calldata requestId_,
        bool[] calldata isApproved
    ) public onlyRole(RULE_CONDITIONAL_TRANSFER_OPERATOR_ROLE) {
        if (requestId_.length == 0) {
            revert RuleConditionalTransfer_EmptyArray();
        }
        if (requestId_.length != isApproved.length) {
            revert RuleConditionalTransfer_InvalidLengthArray();
        }
        // Check id validity before performing actions
        for (uint256 i = 0; i < requestId_.length; ++i) {
            if (requestId_[i] + 1 > requestId) {
                revert RuleConditionalTransfer_InvalidId();
            }
        }
        for (uint256 i = 0; i < requestId_.length; ++i) {
            TransferRequest memory transferRequest = transferRequests[
                IdToKey[requestId_[i]]
            ];
            _approveRequest(transferRequest, isApproved[i]);
        }
    }

    /**
     * @notice Batch version of {approveTransferRequest}
     */
    function approveTransferRequestBatch(
        TransferRequestKeyElement[] calldata keyElements,
        uint256[] calldata partialValues,
        bool[] calldata isApproved
    ) public onlyRole(RULE_CONDITIONAL_TRANSFER_OPERATOR_ROLE) {
        if (keyElements.length == 0) {
            revert RuleConditionalTransfer_EmptyArray();
        }
        if (
            (keyElements.length != partialValues.length) ||
            (partialValues.length != isApproved.length)
        ) {
            revert RuleConditionalTransfer_InvalidLengthArray();
        }
        for (uint256 i = 0; i < keyElements.length; ++i) {
            _approveTransferRequestKeyElement(
                keyElements[i],
                partialValues[i],
                isApproved[i]
            );
        }
    }

    /**
     * @notice Batch version of {createTransferRequestWithApproval}
     */
    function createTransferRequestWithApprovalBatch(
        TransferRequestKeyElement[] calldata keyElements
    ) public onlyRole(RULE_CONDITIONAL_TRANSFER_OPERATOR_ROLE) {
        if (keyElements.length == 0) {
            revert RuleConditionalTransfer_EmptyArray();
        }
        for (uint256 i = 0; i < keyElements.length; ++i) {
            _createTransferRequestWithApproval(keyElements[i]);
        }
    }

    /**
     * @notice Batch version of {resetRequestStatus}
     */
    function resetRequestStatusBatch(
        uint256[] memory requestIds
    ) public onlyRole(RULE_CONDITIONAL_TRANSFER_OPERATOR_ROLE) {
        if (requestIds.length == 0) {
            revert RuleConditionalTransfer_EmptyArray();
        }
        // Check id validity before performing actions
        for (uint256 i = 0; i < requestIds.length; ++i) {
            if (requestIds[i] + 1 > requestId) {
                revert RuleConditionalTransfer_InvalidId();
            }
        }
        for (uint256 i = 0; i < requestIds.length; ++i) {
            bytes32 key = IdToKey[requestIds[i]];
            _resetRequestStatus(key);
        }
    }

    /* ============ ACCESS CONTROL ============ */
    /**
     * @dev Returns `true` if `account` has been granted `role`.
     */
    function hasRole(
        bytes32 role,
        address account
    ) public view virtual override(AccessControl) returns (bool) {
        // The Default Admin has all roles
        if (AccessControl.hasRole(DEFAULT_ADMIN_ROLE, account)) {
            return true;
        }
        return AccessControl.hasRole(role, account);
    }

    /*//////////////////////////////////////////////////////////////
                            INTERNAL FUNCTIONS
    //////////////////////////////////////////////////////////////*/
    function _approveTransferRequestKeyElement(
        TransferRequestKeyElement calldata keyElement,
        uint256 partialValue,
        bool isApproved
    ) internal {
        if (partialValue > keyElement.value) {
            revert RuleConditionalTransfer_InvalidValueApproved();
        }
        bytes32 key = keccak256(
            abi.encode(keyElement.from, keyElement.to, keyElement.value)
        );
        TransferRequest memory transferRequest = transferRequests[key];
        if (partialValue > 0) {
            if (!isApproved) {
                revert RuleConditionalTransfer_CannotDeniedPartially();
            }
            // Denied the first request
            _approveRequest(transferRequest, false);
            // Create new request
            _createTransferRequestWithApproval(
                TransferRequestKeyElement({
                    from: keyElement.from,
                    to: keyElement.to,
                    value: partialValue
                })
            );
        } else {
            _approveRequest(transferRequest, isApproved);
        }
    }

    function _createTransferRequestWithApproval(
        TransferRequestKeyElement memory keyElement_
    ) internal {
        // WAIT => Will overwrite
        // APPROVED => will overwrite previous status with a new delay
        // DENIED => will overwrite
        bytes32 key = keccak256(
            abi.encode(keyElement_.from, keyElement_.to, keyElement_.value)
        );
        if (_checkRequestStatus(key)) {
            // Only if it is a new request
            TransferRequest memory newTransferApproval = TransferRequest({
                key: key,
                id: requestId,
                keyElement: keyElement_,
                askTime: 0,
                // Warning: overflow possible if timeLimitToTransfer == max(uint256)
                maxTime: block.timestamp +
                    options.timeLimit.timeLimitToTransfer,
                status: STATUS.APPROVED
            });
            transferRequests[key] = newTransferApproval;
            IdToKey[requestId] = key;
            emit transferApproved(
                key,
                keyElement_.from,
                keyElement_.to,
                keyElement_.value,
                requestId
            );
            ++requestId;
        } else {
            // Overwrite previous approval
            // Warning: overflow possible if timeLimitToTransfer == max(uint256)
            transferRequests[key].maxTime =
                block.timestamp +
                options.timeLimit.timeLimitToTransfer;
            transferRequests[key].status = STATUS.APPROVED;
            emit transferApproved(
                key,
                keyElement_.from,
                keyElement_.to,
                keyElement_.value,
                transferRequests[key].id
            );
        }
    }

    function _resetRequestStatus(bytes32 key) internal {
        transferRequests[key].status = STATUS.NONE;
        emit transferReset(
            key,
            transferRequests[key].keyElement.from,
            transferRequests[key].keyElement.to,
            transferRequests[key].keyElement.value,
            transferRequests[key].id
        );
    }

    /**
    * @dev check if it is a new request or not
    */
    function _checkRequestStatus(bytes32 key) internal view returns (bool) {
        // Status NONE not enough because reset is possible
        return
            (transferRequests[key].status == STATUS.NONE) &&
            (transferRequests[key].key == 0x0);
    }

    function _approveRequest(
        TransferRequest memory transferRequest,
        bool isApproved
    ) internal {
        // status
        if (transferRequest.status != STATUS.WAIT) {
            revert RuleConditionalTransfer_Wrong_Status();
        }
        if (isApproved) {
            // Time
            if (
                block.timestamp >
                (transferRequest.askTime + options.timeLimit.timeLimitToApprove)
            ) {
                revert RuleConditionalTransfer_timeExceeded();
            }
            // Set status
            transferRequests[transferRequest.key].status = STATUS.APPROVED;
            // Set max time
            transferRequests[transferRequest.key].maxTime =
                block.timestamp +
                options.timeLimit.timeLimitToTransfer;
            emit transferApproved(
                transferRequest.key,
                transferRequest.keyElement.from,
                transferRequest.keyElement.to,
                transferRequest.keyElement.value,
                transferRequests[transferRequest.key].id
            );
            if (
                options.automaticTransfer.isActivate &&
                address(options.automaticTransfer.cmtat) != address(0)
            ) {
                // Transfer with approval
                // External call
                if (
                    options.automaticTransfer.cmtat.allowance(
                        transferRequest.keyElement.from,
                        address(this)
                    ) >= transferRequest.keyElement.value
                ) {
                    // Will call the ruleEngine and the rule again...
                    options.automaticTransfer.cmtat.safeTransferFrom(
                        transferRequest.keyElement.from,
                        transferRequest.keyElement.to,
                        transferRequest.keyElement.value
                    );
                }
            }
        } else {
            transferRequests[transferRequest.key].status = STATUS.DENIED;
            emit transferDenied(
                transferRequest.key,
                transferRequest.keyElement.from,
                transferRequest.keyElement.to,
                transferRequest.keyElement.value,
                transferRequests[transferRequest.key].id
            );
        }
    }

    /**
     * @notice update the request during a transfer
     */
    function _updateProcessedTransfer(bytes32 key) internal {
        // Reset to zero
        transferRequests[key].maxTime = 0;
        transferRequests[key].askTime = 0;
        // Change status
        transferRequests[key].status = STATUS.EXECUTED;
        // Emit event
        emit transferProcessed(
            key,
            transferRequests[key].keyElement.from,
            transferRequests[key].keyElement.to,
            transferRequests[key].keyElement.value,
            transferRequests[key].id
        );
    }
}

// src/rules/operation/RuleConditionalTransfer.sol

/**
 * @title RuleConditionalTransfer
 */

contract RuleConditionalTransfer is
    RuleValidateTransfer,
    IRuleOperation,
    RuleConditionalTransferOperator,
    MetaTxModuleStandalone
{
    /**
     * @param admin Address of the contract (Access Control)
     * @param forwarderIrrevocable Address of the forwarder, required for the gasless support
     */
    constructor(
        address admin,
        address forwarderIrrevocable,
        IRuleEngine ruleEngineContract,
        OPTION memory options_
    ) MetaTxModuleStandalone(forwarderIrrevocable) {
        if (admin == address(0)) {
            revert RuleConditionalTransfer_AdminWithAddressZeroNotAllowed();
        }
        _grantRole(DEFAULT_ADMIN_ROLE, admin);
        if (address(ruleEngineContract) != address(0x0)) {
            _grantRole(RULE_ENGINE_CONTRACT_ROLE, address(ruleEngineContract));
        }
        options = options_;
    }

    /*//////////////////////////////////////////////////////////////
                            PUBLIC/EXTERNAL FUNCTIONS
    //////////////////////////////////////////////////////////////*/
    /**
     * @notice function called by the RuleEngine
     * @dev Returns true if the transfer is valid, and false otherwise.
     * Add access control with the RuleEngine
     */
    function operateOnTransfer(
        address _from,
        address _to,
        uint256 _amount
    )
        public
        override
        onlyRole(RULE_ENGINE_CONTRACT_ROLE)
        returns (bool isValid)
    {
        if (_validateTransfer(_from, _to)) {
            return true;
        } else {
            bytes32 key = keccak256(abi.encode(_from, _to, _amount));
            if (_validateApproval(key)) {
                _updateProcessedTransfer(key);
                return true;
            } else {
                return false;
            }
        }
    }

    /**
     * @notice Create a request of transfer for yourselves
     * @param to recipient of tokens
     * @param value amount of tokens to transfer
     */
    function createTransferRequest(address to, uint256 value) public {
        // WAIT => Will set a new delay to approve
        // APPROVED => will overwrite previous status
        // DENIED => reject
        address from = _msgSender();
        bytes32 key = keccak256(abi.encode(from, to, value));
        if (transferRequests[key].status == STATUS.DENIED) {
            revert RuleConditionalTransfer_TransferDenied();
        }
        if (_checkRequestStatus(key)) {
            uint256 requestIdLocal = requestId;
            TransferRequest memory newTransferApproval = TransferRequest({
                key: key,
                id: requestIdLocal,
                keyElement: TransferRequestKeyElement({
                    from: from,
                    to: to,
                    value: value
                }),
                askTime: block.timestamp,
                maxTime: 0,
                status: STATUS.WAIT
            });
            transferRequests[key] = newTransferApproval;
            IdToKey[requestIdLocal] = key;
            emit transferWaiting(key, from, to, value, requestId);
            ++requestId;
        } else {
            // Overwrite previous approval
            transferRequests[key].askTime = block.timestamp;
            transferRequests[key].status = STATUS.WAIT;
            emit transferWaiting(
                key,
                from,
                to,
                value,
                transferRequests[key].id
            );
        }
    }

    /**
     * @notice Batch version of {createTransferRequest}
     */
    function createTransferRequestBatch(
        address[] memory tos,
        uint256[] memory values
    ) public {
        if (tos.length == 0) {
            revert RuleConditionalTransfer_EmptyArray();
        }
        if (tos.length != values.length) {
            revert RuleConditionalTransfer_InvalidLengthArray();
        }
        for (uint256 i = 0; i < tos.length; ++i) {
            createTransferRequest(tos[i], values[i]);
        }
    }

    /**
     * @notice allow a token holder to cancel/reset his own request
     */
    function cancelTransferRequest(uint256 requestId_) public {
        _cancelTransferRequest(requestId_);
    }

    /**
     * @notice allow a token holder to cancel/reset his own request
     */
    function cancelTransferRequestBatch(uint256[] memory requestIds) public {
        if (requestIds.length == 0) {
            revert RuleConditionalTransfer_EmptyArray();
        }
        // Check id validity before performing actions
        for (uint256 i = 0; i < requestIds.length; ++i) {
            if (requestIds[i] + 1 > requestId) {
                revert RuleConditionalTransfer_InvalidId();
            }
        }
        for (uint256 i = 0; i < requestIds.length; ++i) {
            _cancelTransferRequest(requestIds[i]);
        }
    }

    function getRequestTrade(
        address from,
        address to,
        uint256 value
    ) public view returns (TransferRequest memory) {
        bytes32 key = keccak256(abi.encode(from, to, value));
        return transferRequests[key];
    }

    /**
     * @notice get Trade by status
     * @param  _targetStatus The status of the transactions you want to retrieve
     * @return array with corresponding transactions
     */
    function getRequestByStatus(
        STATUS _targetStatus
    ) public view returns (TransferRequest[] memory) {
        uint totalRequestCount = requestId;
        uint requestCount = 0;
        uint currentIndex = 0;

        // We count the number of requests matching the criteria
        for (uint i = 0; i < totalRequestCount; ++i) {
            if (transferRequests[IdToKey[i]].status == _targetStatus) {
                requestCount += 1;
            }
        }

        // We reserve the memory to store the trade
        TransferRequest[] memory requests = new TransferRequest[](requestCount);

        // We create an array with the list of trade
        for (uint i = 0; i < totalRequestCount; ++i) {
            if (transferRequests[IdToKey[i]].status == _targetStatus) {
                //uint currentId = i + 1;
                TransferRequest memory currentRequest = transferRequests[
                    IdToKey[i]
                ];
                requests[currentIndex] = currentRequest;
                currentIndex += 1;
            }
        }
        return requests;
    }

    /**
     * @notice Check if the transfer is valid
     * @param _from the origin address
     * @param _to the destination address
     * @return The restricion code or REJECTED_CODE_BASE.TRANSFER_OK
     **/
    function detectTransferRestriction(
        address _from,
        address _to,
        uint256 _amount
    ) public view override returns (uint8) {
        // No need of approval if from and to are in the whitelist
        if (_validateTransfer(_from, _to)) {
            return uint8(REJECTED_CODE_BASE.TRANSFER_OK);
        }
        bytes32 key = keccak256(abi.encode(_from, _to, _amount));
        if (_validateApproval(key)) {
            return uint8(REJECTED_CODE_BASE.TRANSFER_OK);
        } else {
            return CODE_TRANSFER_REQUEST_NOT_APPROVED;
        }
    }

    /**
     * @notice To know if the restriction code is valid for this rule or not.
     * @param _restrictionCode The target restriction code
     * @return true if the restriction code is known, false otherwise
     **/
    function canReturnTransferRestrictionCode(
        uint8 _restrictionCode
    ) external pure override returns (bool) {
        return _restrictionCode == CODE_TRANSFER_REQUEST_NOT_APPROVED;
    }

    /**
     * @notice Return the corresponding message
     * @param _restrictionCode The target restriction code
     * @return true if the transfer is valid, false otherwise
     **/
    function messageForTransferRestriction(
        uint8 _restrictionCode
    ) external pure override returns (string memory) {
        if (_restrictionCode == CODE_TRANSFER_REQUEST_NOT_APPROVED) {
            return TEXT_TRANSFER_REQUEST_NOT_APPROVED;
        } else {
            return TEXT_CODE_NOT_FOUND;
        }
    }

    /*//////////////////////////////////////////////////////////////
                            INTERNAL FUNCTIONS
    //////////////////////////////////////////////////////////////*/
    function _validateTransfer(
        address _from,
        address _to
    ) internal view returns (bool) {
        // No need of approval if from and to are in the whitelist
        if (address(whitelistConditionalTransfer) != address(0)) {
            if (
                whitelistConditionalTransfer.addressIsListed(_from) &&
                whitelistConditionalTransfer.addressIsListed(_to)
            ) {
                return true;
            }
        }

        // Mint & Burn
        if (_validateBurnMint(_from, _to)) {
            return true;
        }
        return false;
    }

    function _cancelTransferRequest(uint256 requestId_) internal {
        if (requestId_ + 1 > requestId) {
            revert RuleConditionalTransfer_InvalidId();
        }
        bytes32 key = IdToKey[requestId_];
        // Check Sender
        if (transferRequests[key].keyElement.from != _msgSender()) {
            revert RuleConditionalTransfer_InvalidSender();
        }
        // Check status
        if (
            transferRequests[key].status != STATUS.WAIT &&
            transferRequests[key].status != STATUS.APPROVED
        ) {
            revert RuleConditionalTransfer_Wrong_Status();
        }
        _resetRequestStatus(key);
    }

    /**
     *
     * @dev
     * Test burn and mint condition
     * Returns true if the transfer is valid, and false otherwise.
     *
     */
    function _validateBurnMint(
        address _from,
        address _to
    ) internal view returns (bool isValid) {
        // Mint & Burn
        if (
            (_from == address(0) &&
                options.issuance.authorizedMintWithoutApproval) ||
            (_to == address(0) &&
                options.issuance.authorizedBurnWithoutApproval)
        ) {
            return true;
        }
        return false;
    }

    /**
     *
     * @dev
     * Test transfer approval condition
     * Returns true if the transfer is valid, and false otherwise.
     */
    function _validateApproval(
        bytes32 key
    ) internal view returns (bool isValid) {
        // If automatic approval is activate and time to approve the request has passed
        if(transferRequests[key].status == STATUS.NONE
        ||
        transferRequests[key].status == STATUS.DENIED
        || 
        transferRequests[key].status == STATUS.EXECUTED)
        {
            return false;
        }
        bool isTransferApproved;
        bool automaticApprovalCondition;
        if(transferRequests[key].status ==
            STATUS.APPROVED){
                 isTransferApproved = (transferRequests[key].maxTime >= block.timestamp);
        } else if(options
            .automaticApproval
            .isActivate){
        // Warning: overflow possible if timeLimitBeforeAutomaticApproval == max(uint256)
                 automaticApprovalCondition= block.timestamp >=
            (transferRequests[key].askTime +
                options.automaticApproval.timeLimitBeforeAutomaticApproval);
        }
        // If the transfer is approved and delay to perform the transfer is respected
        if (automaticApprovalCondition || isTransferApproved) {
            return true;
        } else {
            return false;
        }
    }

    /*//////////////////////////////////////////////////////////////
                           ERC-2771
    //////////////////////////////////////////////////////////////*/

    /**
     * @dev This surcharge is not necessary if you do not use the MetaTxModule
     */
    function _msgSender()
        internal
        view
        override(ERC2771Context, Context)
        returns (address sender)
    {
        return ERC2771Context._msgSender();
    }

    /**
     * @dev This surcharge is not necessary if you do not use the MetaTxModule
     */
    function _msgData()
        internal
        view
        override(ERC2771Context, Context)
        returns (bytes calldata)
    {
        return ERC2771Context._msgData();
    }

    /**
     * @dev This surcharge is not necessary if you do not use the MetaTxModule
     */
    function _contextSuffixLength()
        internal
        view
        override(ERC2771Context, Context)
        returns (uint256)
    {
        return ERC2771Context._contextSuffixLength();
    }
}