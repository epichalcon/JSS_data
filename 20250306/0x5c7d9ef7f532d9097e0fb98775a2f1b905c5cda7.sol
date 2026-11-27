// SPDX-License-Identifier: MIT
pragma solidity 0.8.20;

// lib/openzeppelin-contracts/contracts/interfaces/draft-IERC6093.sol

// OpenZeppelin Contracts (last updated v5.0.0) (interfaces/draft-IERC6093.sol)

/**
 * @dev Standard ERC20 Errors
 * Interface of the https://eips.ethereum.org/EIPS/eip-6093[ERC-6093] custom errors for ERC20 tokens.
 */
interface IERC20Errors {
    /**
     * @dev Indicates an error related to the current `balance` of a `sender`. Used in transfers.
     * @param sender Address whose tokens are being transferred.
     * @param balance Current balance for the interacting account.
     * @param needed Minimum amount required to perform a transfer.
     */
    error ERC20InsufficientBalance(
        address sender,
        uint256 balance,
        uint256 needed
    );

    /**
     * @dev Indicates a failure with the token `sender`. Used in transfers.
     * @param sender Address whose tokens are being transferred.
     */
    error ERC20InvalidSender(address sender);

    /**
     * @dev Indicates a failure with the token `receiver`. Used in transfers.
     * @param receiver Address to which tokens are being transferred.
     */
    error ERC20InvalidReceiver(address receiver);

    /**
     * @dev Indicates a failure with the `spender`’s `allowance`. Used in transfers.
     * @param spender Address that may be allowed to operate on tokens without being their owner.
     * @param allowance Amount of tokens a `spender` is allowed to operate with.
     * @param needed Minimum amount required to perform a transfer.
     */
    error ERC20InsufficientAllowance(
        address spender,
        uint256 allowance,
        uint256 needed
    );

    /**
     * @dev Indicates a failure with the `approver` of a token to be approved. Used in approvals.
     * @param approver Address initiating an approval operation.
     */
    error ERC20InvalidApprover(address approver);

    /**
     * @dev Indicates a failure with the `spender` to be approved. Used in approvals.
     * @param spender Address that may be allowed to operate on tokens without being their owner.
     */
    error ERC20InvalidSpender(address spender);
}

/**
 * @dev Standard ERC721 Errors
 * Interface of the https://eips.ethereum.org/EIPS/eip-6093[ERC-6093] custom errors for ERC721 tokens.
 */
interface IERC721Errors {
    /**
     * @dev Indicates that an address can't be an owner. For example, `address(0)` is a forbidden owner in EIP-20.
     * Used in balance queries.
     * @param owner Address of the current owner of a token.
     */
    error ERC721InvalidOwner(address owner);

    /**
     * @dev Indicates a `tokenId` whose `owner` is the zero address.
     * @param tokenId Identifier number of a token.
     */
    error ERC721NonexistentToken(uint256 tokenId);

    /**
     * @dev Indicates an error related to the ownership over a particular token. Used in transfers.
     * @param sender Address whose tokens are being transferred.
     * @param tokenId Identifier number of a token.
     * @param owner Address of the current owner of a token.
     */
    error ERC721IncorrectOwner(address sender, uint256 tokenId, address owner);

    /**
     * @dev Indicates a failure with the token `sender`. Used in transfers.
     * @param sender Address whose tokens are being transferred.
     */
    error ERC721InvalidSender(address sender);

    /**
     * @dev Indicates a failure with the token `receiver`. Used in transfers.
     * @param receiver Address to which tokens are being transferred.
     */
    error ERC721InvalidReceiver(address receiver);

    /**
     * @dev Indicates a failure with the `operator`’s approval. Used in transfers.
     * @param operator Address that may be allowed to operate on tokens without being their owner.
     * @param tokenId Identifier number of a token.
     */
    error ERC721InsufficientApproval(address operator, uint256 tokenId);

    /**
     * @dev Indicates a failure with the `approver` of a token to be approved. Used in approvals.
     * @param approver Address initiating an approval operation.
     */
    error ERC721InvalidApprover(address approver);

    /**
     * @dev Indicates a failure with the `operator` to be approved. Used in approvals.
     * @param operator Address that may be allowed to operate on tokens without being their owner.
     */
    error ERC721InvalidOperator(address operator);
}

/**
 * @dev Standard ERC1155 Errors
 * Interface of the https://eips.ethereum.org/EIPS/eip-6093[ERC-6093] custom errors for ERC1155 tokens.
 */
interface IERC1155Errors {
    /**
     * @dev Indicates an error related to the current `balance` of a `sender`. Used in transfers.
     * @param sender Address whose tokens are being transferred.
     * @param balance Current balance for the interacting account.
     * @param needed Minimum amount required to perform a transfer.
     * @param tokenId Identifier number of a token.
     */
    error ERC1155InsufficientBalance(
        address sender,
        uint256 balance,
        uint256 needed,
        uint256 tokenId
    );

    /**
     * @dev Indicates a failure with the token `sender`. Used in transfers.
     * @param sender Address whose tokens are being transferred.
     */
    error ERC1155InvalidSender(address sender);

    /**
     * @dev Indicates a failure with the token `receiver`. Used in transfers.
     * @param receiver Address to which tokens are being transferred.
     */
    error ERC1155InvalidReceiver(address receiver);

    /**
     * @dev Indicates a failure with the `operator`’s approval. Used in transfers.
     * @param operator Address that may be allowed to operate on tokens without being their owner.
     * @param owner Address of the current owner of a token.
     */
    error ERC1155MissingApprovalForAll(address operator, address owner);

    /**
     * @dev Indicates a failure with the `approver` of a token to be approved. Used in approvals.
     * @param approver Address initiating an approval operation.
     */
    error ERC1155InvalidApprover(address approver);

    /**
     * @dev Indicates a failure with the `operator` to be approved. Used in approvals.
     * @param operator Address that may be allowed to operate on tokens without being their owner.
     */
    error ERC1155InvalidOperator(address operator);

    /**
     * @dev Indicates an array length mismatch between ids and values in a safeBatchTransferFrom operation.
     * Used in batch transfers.
     * @param idsLength Length of the array of token identifiers
     * @param valuesLength Length of the array of token amounts
     */
    error ERC1155InvalidArrayLength(uint256 idsLength, uint256 valuesLength);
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
    event Approval(
        address indexed owner,
        address indexed spender,
        uint256 value
    );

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
    function allowance(
        address owner,
        address spender
    ) external view returns (uint256);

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
    function transferFrom(
        address from,
        address to,
        uint256 value
    ) external returns (bool);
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

// lib/v2-core/contracts/interfaces/IUniswapV2Factory.sol

interface IUniswapV2Factory {
    event PairCreated(
        address indexed token0,
        address indexed token1,
        address pair,
        uint
    );

    function feeTo() external view returns (address);
    function feeToSetter() external view returns (address);

    function getPair(
        address tokenA,
        address tokenB
    ) external view returns (address pair);
    function allPairs(uint) external view returns (address pair);
    function allPairsLength() external view returns (uint);

    function createPair(
        address tokenA,
        address tokenB
    ) external returns (address pair);

    function setFeeTo(address) external;
    function setFeeToSetter(address) external;
}

// lib/v2-periphery/contracts/interfaces/IUniswapV2Router01.sol

interface IUniswapV2Router01 {
    function factory() external pure returns (address);
    function WETH() external pure returns (address);

    function addLiquidity(
        address tokenA,
        address tokenB,
        uint amountADesired,
        uint amountBDesired,
        uint amountAMin,
        uint amountBMin,
        address to,
        uint deadline
    ) external returns (uint amountA, uint amountB, uint liquidity);
    function addLiquidityETH(
        address token,
        uint amountTokenDesired,
        uint amountTokenMin,
        uint amountETHMin,
        address to,
        uint deadline
    )
        external
        payable
        returns (uint amountToken, uint amountETH, uint liquidity);
    function removeLiquidity(
        address tokenA,
        address tokenB,
        uint liquidity,
        uint amountAMin,
        uint amountBMin,
        address to,
        uint deadline
    ) external returns (uint amountA, uint amountB);
    function removeLiquidityETH(
        address token,
        uint liquidity,
        uint amountTokenMin,
        uint amountETHMin,
        address to,
        uint deadline
    ) external returns (uint amountToken, uint amountETH);
    function removeLiquidityWithPermit(
        address tokenA,
        address tokenB,
        uint liquidity,
        uint amountAMin,
        uint amountBMin,
        address to,
        uint deadline,
        bool approveMax,
        uint8 v,
        bytes32 r,
        bytes32 s
    ) external returns (uint amountA, uint amountB);
    function removeLiquidityETHWithPermit(
        address token,
        uint liquidity,
        uint amountTokenMin,
        uint amountETHMin,
        address to,
        uint deadline,
        bool approveMax,
        uint8 v,
        bytes32 r,
        bytes32 s
    ) external returns (uint amountToken, uint amountETH);
    function swapExactTokensForTokens(
        uint amountIn,
        uint amountOutMin,
        address[] calldata path,
        address to,
        uint deadline
    ) external returns (uint[] memory amounts);
    function swapTokensForExactTokens(
        uint amountOut,
        uint amountInMax,
        address[] calldata path,
        address to,
        uint deadline
    ) external returns (uint[] memory amounts);
    function swapExactETHForTokens(
        uint amountOutMin,
        address[] calldata path,
        address to,
        uint deadline
    ) external payable returns (uint[] memory amounts);
    function swapTokensForExactETH(
        uint amountOut,
        uint amountInMax,
        address[] calldata path,
        address to,
        uint deadline
    ) external returns (uint[] memory amounts);
    function swapExactTokensForETH(
        uint amountIn,
        uint amountOutMin,
        address[] calldata path,
        address to,
        uint deadline
    ) external returns (uint[] memory amounts);
    function swapETHForExactTokens(
        uint amountOut,
        address[] calldata path,
        address to,
        uint deadline
    ) external payable returns (uint[] memory amounts);

    function quote(
        uint amountA,
        uint reserveA,
        uint reserveB
    ) external pure returns (uint amountB);
    function getAmountOut(
        uint amountIn,
        uint reserveIn,
        uint reserveOut
    ) external pure returns (uint amountOut);
    function getAmountIn(
        uint amountOut,
        uint reserveIn,
        uint reserveOut
    ) external pure returns (uint amountIn);
    function getAmountsOut(
        uint amountIn,
        address[] calldata path
    ) external view returns (uint[] memory amounts);
    function getAmountsIn(
        uint amountOut,
        address[] calldata path
    ) external view returns (uint[] memory amounts);
}

// src/interfaces/IErrors.sol

interface IErrors {
    /**
     * @dev Error thrown when the provided address is equal to the zero address.
     */
    error ZeroAddressNotAllowed();

    /**
     * @dev Error thrown when the provided fees exceed the maximum allowed value.
     */
    error MaxFeeExceeded(uint256 providedFee, uint256 maxFee);

    /**
     * @dev Error thrown when the value for a pair is already set to the desired value.
     */
    error PairValueAlreadySet(address pair);

    /**
     * @dev Error thrown when a transfer exceeds the predefined restrictions.
     */
    error TransferRestrictionsExceeded();

    /**
     * @dev Error thrown when a voter attempts to vote without having sufficient balance.
     */
    error InsufficientBalanceError();

    /**
     * @dev Error thrown when a contract attempts to vote.
     */
    error ContractNotAllowed();

    /**
     * @dev Error thrown when a voter tries to change his vote without having an active vote.
     */
    error NoActiveVote();

    /**
     * @dev Error thrown when a voter tries to vote on a democratic vote he has already voted.
     */
    error AlreadyVotedOnDemocraticVote(uint256 id);

    /**
     * @dev Error thrown when the id of a democratic vote is out of bounds.
     */
    error DemocraticVoteIdOutOfBounds(uint256 id, uint256 length);

    /**
     * @dev Error thrown when the democratic voting's period ended.
     */
    error DemocraticVotingPeriodEnded(uint256 id);

    /**
     * @dev Error thrown when trying to create a democratic voting while another is active.
     */
    error DemocraticVotingStillActive();

    /**
     * @dev Error thrown when the a holder tries to sell when HODL period is active.
     */
    error HODLIsActive();

    /**
     * @dev Error thrown when the a holder tries vote within the hodl cooldown period.
     */
    error VoteCooldownPeriod();
}

// src/interfaces/IEvents.sol

interface IEvents {
    /**
     * @dev Emits an event when the owner sets the team wallet address.
     */
    event TeamWalletSet(address indexed owner, address indexed newTeamWallet);

    /**
     * @dev Emits an event when the owner sets the fees.
     */
    event FeesUpdated(
        uint256 liquidityFee,
        uint256 buyTeamFee,
        uint256 sellTeamFee
    );

    /**
     * @dev Emits an event when an automated market maker pair is set or updated.
     */
    event SetAutomatedMarketMakerPair(address indexed pair, bool indexed value);

    /**
     * @dev Emits an event when liquidity is added to the pool.
     */
    event LiquidityAdded(uint256 ethReceived, uint256 tokensIntoLiqudity);

    /**
     * @dev Emits an event when an attempt to swap tokens for Ether fails.
     */
    event SwapTokensForEthFailed(uint256 amount);

    /**
     * @dev Emits an event when a user casts their vote.
     */
    event Voted(address indexed voter);

    /**
     * @dev Emits an event when a user changes his active vote.
     */
    event VoteChanged(address indexed voter);

    /**
     * @dev Emits an event when the voting concludes, to modify the sale restrictions.
     */
    event SaleRestrictedSet(bool indexed againstRestrictions);

    /**
     * @dev Emits an event when a new democratic voting has been created.
     */
    event DemocraticVoteCreated(uint256 indexed id, string title);

    /**
     * @dev Emits an event when a user casts their vote on a democratic vote.
     */
    event Voted(address indexed voter, uint256 indexed id, bool indexed yes);
}

// src/utils/Address.sol

// OpenZeppelin Contracts (last updated v4.9.0) (utils/Address.sol)

/**
 * @dev Collection of functions related to the address type
 */
library Address {
    /**
     * @dev Returns true if `account` is a contract.
     *
     * [IMPORTANT]
     * ====
     * It is unsafe to assume that an address for which this function returns
     * false is an externally-owned account (EOA) and not a contract.
     *
     * Among others, `isContract` will return false for the following
     * types of addresses:
     *
     *  - an externally-owned account
     *  - a contract in construction
     *  - an address where a contract will be created
     *  - an address where a contract lived, but was destroyed
     *
     * Furthermore, `isContract` will also return true if the target contract within
     * the same transaction is already scheduled for destruction by `SELFDESTRUCT`,
     * which only has an effect at the end of a transaction.
     * ====
     *
     * [IMPORTANT]
     * ====
     * You shouldn't rely on `isContract` to protect against flash loan attacks!
     *
     * Preventing calls from contracts is highly discouraged. It breaks composability, breaks support for smart wallets
     * like Gnosis Safe, and does not provide security since it can be circumvented by calling from a contract
     * constructor.
     * ====
     */
    function isContract(address account) internal view returns (bool) {
        // This method relies on extcodesize/address.code.length, which returns 0
        // for contracts in construction, since the code is only stored at the end
        // of the constructor execution.

        return account.code.length > 0;
    }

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
     * https://solidity.readthedocs.io/en/v0.8.0/security-considerations.html#use-the-checks-effects-interactions-pattern[checks-effects-interactions pattern].
     */
    function sendValue(address payable recipient, uint256 amount) internal {
        require(
            address(this).balance >= amount,
            "Address: insufficient balance"
        );

        (bool success, ) = recipient.call{value: amount}("");
        require(
            success,
            "Address: unable to send value, recipient may have reverted"
        );
    }

    /**
     * @dev Performs a Solidity function call using a low level `call`. A
     * plain `call` is an unsafe replacement for a function call: use this
     * function instead.
     *
     * If `target` reverts with a revert reason, it is bubbled up by this
     * function (like regular Solidity function calls).
     *
     * Returns the raw returned data. To convert to the expected return value,
     * use https://solidity.readthedocs.io/en/latest/units-and-global-variables.html?highlight=abi.decode#abi-encoding-and-decoding-functions[`abi.decode`].
     *
     * Requirements:
     *
     * - `target` must be a contract.
     * - calling `target` with `data` must not revert.
     *
     * _Available since v3.1._
     */
    function functionCall(
        address target,
        bytes memory data
    ) internal returns (bytes memory) {
        return
            functionCallWithValue(
                target,
                data,
                0,
                "Address: low-level call failed"
            );
    }

    /**
     * @dev Same as {xref-Address-functionCall-address-bytes-}[`functionCall`], but with
     * `errorMessage` as a fallback revert reason when `target` reverts.
     *
     * _Available since v3.1._
     */
    function functionCall(
        address target,
        bytes memory data,
        string memory errorMessage
    ) internal returns (bytes memory) {
        return functionCallWithValue(target, data, 0, errorMessage);
    }

    /**
     * @dev Same as {xref-Address-functionCall-address-bytes-}[`functionCall`],
     * but also transferring `value` wei to `target`.
     *
     * Requirements:
     *
     * - the calling contract must have an ETH balance of at least `value`.
     * - the called Solidity function must be `payable`.
     *
     * _Available since v3.1._
     */
    function functionCallWithValue(
        address target,
        bytes memory data,
        uint256 value
    ) internal returns (bytes memory) {
        return
            functionCallWithValue(
                target,
                data,
                value,
                "Address: low-level call with value failed"
            );
    }

    /**
     * @dev Same as {xref-Address-functionCallWithValue-address-bytes-uint256-}[`functionCallWithValue`], but
     * with `errorMessage` as a fallback revert reason when `target` reverts.
     *
     * _Available since v3.1._
     */
    function functionCallWithValue(
        address target,
        bytes memory data,
        uint256 value,
        string memory errorMessage
    ) internal returns (bytes memory) {
        require(
            address(this).balance >= value,
            "Address: insufficient balance for call"
        );
        (bool success, bytes memory returndata) = target.call{value: value}(
            data
        );
        return
            verifyCallResultFromTarget(
                target,
                success,
                returndata,
                errorMessage
            );
    }

    /**
     * @dev Same as {xref-Address-functionCall-address-bytes-}[`functionCall`],
     * but performing a static call.
     *
     * _Available since v3.3._
     */
    function functionStaticCall(
        address target,
        bytes memory data
    ) internal view returns (bytes memory) {
        return
            functionStaticCall(
                target,
                data,
                "Address: low-level static call failed"
            );
    }

    /**
     * @dev Same as {xref-Address-functionCall-address-bytes-string-}[`functionCall`],
     * but performing a static call.
     *
     * _Available since v3.3._
     */
    function functionStaticCall(
        address target,
        bytes memory data,
        string memory errorMessage
    ) internal view returns (bytes memory) {
        (bool success, bytes memory returndata) = target.staticcall(data);
        return
            verifyCallResultFromTarget(
                target,
                success,
                returndata,
                errorMessage
            );
    }

    /**
     * @dev Same as {xref-Address-functionCall-address-bytes-}[`functionCall`],
     * but performing a delegate call.
     *
     * _Available since v3.4._
     */
    function functionDelegateCall(
        address target,
        bytes memory data
    ) internal returns (bytes memory) {
        return
            functionDelegateCall(
                target,
                data,
                "Address: low-level delegate call failed"
            );
    }

    /**
     * @dev Same as {xref-Address-functionCall-address-bytes-string-}[`functionCall`],
     * but performing a delegate call.
     *
     * _Available since v3.4._
     */
    function functionDelegateCall(
        address target,
        bytes memory data,
        string memory errorMessage
    ) internal returns (bytes memory) {
        (bool success, bytes memory returndata) = target.delegatecall(data);
        return
            verifyCallResultFromTarget(
                target,
                success,
                returndata,
                errorMessage
            );
    }

    /**
     * @dev Tool to verify that a low level call to smart-contract was successful, and revert (either by bubbling
     * the revert reason or using the provided one) in case of unsuccessful call or if target was not a contract.
     *
     * _Available since v4.8._
     */
    function verifyCallResultFromTarget(
        address target,
        bool success,
        bytes memory returndata,
        string memory errorMessage
    ) internal view returns (bytes memory) {
        if (success) {
            if (returndata.length == 0) {
                // only check isContract if the call was successful and the return data is empty
                // otherwise we already know that it was a contract
                require(isContract(target), "Address: call to non-contract");
            }
            return returndata;
        } else {
            _revert(returndata, errorMessage);
        }
    }

    /**
     * @dev Tool to verify that a low level call was successful, and revert if it wasn't, either by bubbling the
     * revert reason or using the provided one.
     *
     * _Available since v4.3._
     */
    function verifyCallResult(
        bool success,
        bytes memory returndata,
        string memory errorMessage
    ) internal pure returns (bytes memory) {
        if (success) {
            return returndata;
        } else {
            _revert(returndata, errorMessage);
        }
    }

    function _revert(
        bytes memory returndata,
        string memory errorMessage
    ) private pure {
        // Look for revert reason and bubble it up if present
        if (returndata.length > 0) {
            // The easiest way to bubble the revert reason is using memory via assembly
            /// @solidity memory-safe-assembly
            assembly {
                let returndata_size := mload(returndata)
                revert(add(32, returndata), returndata_size)
            }
        } else {
            revert(errorMessage);
        }
    }
}

// src/utils/LinkedList.sol

library LinkedList {
    struct Node {
        address voter;
        uint256 next;
    }

    struct NodeList {
        mapping(uint256 => Node) nodes;
        uint256 head; // latest vote
        uint256 tail; // first vote to expire
        uint256 index;
    }

    /**
     * @dev Adds a new node to the head of the linked list.
     */
    function enqueue(NodeList storage nodeList, address newVoter) public {
        uint256 nextIndex = getNextIndex(nodeList);
        nodeList.nodes[nextIndex] = Node({voter: newVoter, next: 0});
        if (nodeList.head != 0) {
            nodeList.nodes[nodeList.head].next = nextIndex;
        } else {
            nodeList.tail = nextIndex;
        }
        nodeList.head = nextIndex;
    }

    /**
     * @dev Removes a node from the tail of the linked list.
     */
    function dequeue(NodeList storage nodeList, address newVoter) public {
        for (uint256 i = nodeList.tail; i < nodeList.head + 1; ) {
            if (nodeList.nodes[i].voter == newVoter) {
                if (i == nodeList.tail) {
                    moveTail(nodeList);
                } else {
                    nodeList.nodes[i - 1].next = i + 1;
                }
                return;
            }
            unchecked {
                ++i;
            }
        }
    }

    /**
     * @dev Moves a node to the head of the linked list.
     */
    function moveToHead(NodeList storage nodeList, address newVoter) public {
        enqueue(nodeList, newVoter);
        dequeue(nodeList, newVoter);
    }

    /**
     * @dev Moves the tail of the linked list to the next node.
     */
    function moveTail(NodeList storage nodeList) private {
        uint256 newTail = nodeList.nodes[nodeList.tail].next;
        if (newTail != 0) {
            nodeList.tail = newTail;
        } else {
            nodeList.head = 0;
        }
    }

    /**
     * @dev Retrieves the voter and next index of a node in the linked list.
     */
    function getNode(
        NodeList storage nodeList,
        uint256 nodeIndex
    ) public view returns (address, uint256) {
        Node memory node = nodeList.nodes[nodeIndex];
        return (node.voter, node.next);
    }

    /**
     * @dev Gets the next available index for a new node.
     */
    function getNextIndex(NodeList storage nodeList) private returns (uint256) {
        nodeList.index += 1;
        return nodeList.index;
    }
}

// lib/openzeppelin-contracts/contracts/access/Ownable.sol

// OpenZeppelin Contracts (last updated v5.0.0) (access/Ownable.sol)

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

    event OwnershipTransferred(
        address indexed previousOwner,
        address indexed newOwner
    );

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

// lib/openzeppelin-contracts/contracts/token/ERC20/extensions/IERC20Metadata.sol

// OpenZeppelin Contracts (last updated v5.0.0) (token/ERC20/extensions/IERC20Metadata.sol)

/**
 * @dev Interface for the optional metadata functions from the ERC20 standard.
 */
interface IERC20Metadata is IERC20 {
    /**
     * @dev Returns the name of the token.
     */
    function name() external view returns (string memory);

    /**
     * @dev Returns the symbol of the token.
     */
    function symbol() external view returns (string memory);

    /**
     * @dev Returns the decimals places of the token.
     */
    function decimals() external view returns (uint8);
}

// lib/v2-periphery/contracts/interfaces/IUniswapV2Router02.sol

interface IUniswapV2Router02 is IUniswapV2Router01 {
    function removeLiquidityETHSupportingFeeOnTransferTokens(
        address token,
        uint liquidity,
        uint amountTokenMin,
        uint amountETHMin,
        address to,
        uint deadline
    ) external returns (uint amountETH);
    function removeLiquidityETHWithPermitSupportingFeeOnTransferTokens(
        address token,
        uint liquidity,
        uint amountTokenMin,
        uint amountETHMin,
        address to,
        uint deadline,
        bool approveMax,
        uint8 v,
        bytes32 r,
        bytes32 s
    ) external returns (uint amountETH);

    function swapExactTokensForTokensSupportingFeeOnTransferTokens(
        uint amountIn,
        uint amountOutMin,
        address[] calldata path,
        address to,
        uint deadline
    ) external;
    function swapExactETHForTokensSupportingFeeOnTransferTokens(
        uint amountOutMin,
        address[] calldata path,
        address to,
        uint deadline
    ) external payable;
    function swapExactTokensForETHSupportingFeeOnTransferTokens(
        uint amountIn,
        uint amountOutMin,
        address[] calldata path,
        address to,
        uint deadline
    ) external;
}

// lib/openzeppelin-contracts/contracts/token/ERC20/ERC20.sol

// OpenZeppelin Contracts (last updated v5.0.0) (token/ERC20/ERC20.sol)

/**
 * @dev Implementation of the {IERC20} interface.
 *
 * This implementation is agnostic to the way tokens are created. This means
 * that a supply mechanism has to be added in a derived contract using {_mint}.
 *
 * TIP: For a detailed writeup see our guide
 * https://forum.openzeppelin.com/t/how-to-implement-erc20-supply-mechanisms/226[How
 * to implement supply mechanisms].
 *
 * The default value of {decimals} is 18. To change this, you should override
 * this function so it returns a different value.
 *
 * We have followed general OpenZeppelin Contracts guidelines: functions revert
 * instead returning `false` on failure. This behavior is nonetheless
 * conventional and does not conflict with the expectations of ERC20
 * applications.
 *
 * Additionally, an {Approval} event is emitted on calls to {transferFrom}.
 * This allows applications to reconstruct the allowance for all accounts just
 * by listening to said events. Other implementations of the EIP may not emit
 * these events, as it isn't required by the specification.
 */
abstract contract ERC20 is Context, IERC20, IERC20Metadata, IERC20Errors {
    mapping(address account => uint256) private _balances;

    mapping(address account => mapping(address spender => uint256))
        private _allowances;

    uint256 private _totalSupply;

    string private _name;
    string private _symbol;

    /**
     * @dev Sets the values for {name} and {symbol}.
     *
     * All two of these values are immutable: they can only be set once during
     * construction.
     */
    constructor(string memory name_, string memory symbol_) {
        _name = name_;
        _symbol = symbol_;
    }

    /**
     * @dev Returns the name of the token.
     */
    function name() public view virtual returns (string memory) {
        return _name;
    }

    /**
     * @dev Returns the symbol of the token, usually a shorter version of the
     * name.
     */
    function symbol() public view virtual returns (string memory) {
        return _symbol;
    }

    /**
     * @dev Returns the number of decimals used to get its user representation.
     * For example, if `decimals` equals `2`, a balance of `505` tokens should
     * be displayed to a user as `5.05` (`505 / 10 ** 2`).
     *
     * Tokens usually opt for a value of 18, imitating the relationship between
     * Ether and Wei. This is the default value returned by this function, unless
     * it's overridden.
     *
     * NOTE: This information is only used for _display_ purposes: it in
     * no way affects any of the arithmetic of the contract, including
     * {IERC20-balanceOf} and {IERC20-transfer}.
     */
    function decimals() public view virtual returns (uint8) {
        return 18;
    }

    /**
     * @dev See {IERC20-totalSupply}.
     */
    function totalSupply() public view virtual returns (uint256) {
        return _totalSupply;
    }

    /**
     * @dev See {IERC20-balanceOf}.
     */
    function balanceOf(address account) public view virtual returns (uint256) {
        return _balances[account];
    }

    /**
     * @dev See {IERC20-transfer}.
     *
     * Requirements:
     *
     * - `to` cannot be the zero address.
     * - the caller must have a balance of at least `value`.
     */
    function transfer(address to, uint256 value) public virtual returns (bool) {
        address owner = _msgSender();
        _transfer(owner, to, value);
        return true;
    }

    /**
     * @dev See {IERC20-allowance}.
     */
    function allowance(
        address owner,
        address spender
    ) public view virtual returns (uint256) {
        return _allowances[owner][spender];
    }

    /**
     * @dev See {IERC20-approve}.
     *
     * NOTE: If `value` is the maximum `uint256`, the allowance is not updated on
     * `transferFrom`. This is semantically equivalent to an infinite approval.
     *
     * Requirements:
     *
     * - `spender` cannot be the zero address.
     */
    function approve(
        address spender,
        uint256 value
    ) public virtual returns (bool) {
        address owner = _msgSender();
        _approve(owner, spender, value);
        return true;
    }

    /**
     * @dev See {IERC20-transferFrom}.
     *
     * Emits an {Approval} event indicating the updated allowance. This is not
     * required by the EIP. See the note at the beginning of {ERC20}.
     *
     * NOTE: Does not update the allowance if the current allowance
     * is the maximum `uint256`.
     *
     * Requirements:
     *
     * - `from` and `to` cannot be the zero address.
     * - `from` must have a balance of at least `value`.
     * - the caller must have allowance for ``from``'s tokens of at least
     * `value`.
     */
    function transferFrom(
        address from,
        address to,
        uint256 value
    ) public virtual returns (bool) {
        address spender = _msgSender();
        _spendAllowance(from, spender, value);
        _transfer(from, to, value);
        return true;
    }

    /**
     * @dev Moves a `value` amount of tokens from `from` to `to`.
     *
     * This internal function is equivalent to {transfer}, and can be used to
     * e.g. implement automatic token fees, slashing mechanisms, etc.
     *
     * Emits a {Transfer} event.
     *
     * NOTE: This function is not virtual, {_update} should be overridden instead.
     */
    function _transfer(address from, address to, uint256 value) internal {
        if (from == address(0)) {
            revert ERC20InvalidSender(address(0));
        }
        if (to == address(0)) {
            revert ERC20InvalidReceiver(address(0));
        }
        _update(from, to, value);
    }

    /**
     * @dev Transfers a `value` amount of tokens from `from` to `to`, or alternatively mints (or burns) if `from`
     * (or `to`) is the zero address. All customizations to transfers, mints, and burns should be done by overriding
     * this function.
     *
     * Emits a {Transfer} event.
     */
    function _update(address from, address to, uint256 value) internal virtual {
        if (from == address(0)) {
            // Overflow check required: The rest of the code assumes that totalSupply never overflows
            _totalSupply += value;
        } else {
            uint256 fromBalance = _balances[from];
            if (fromBalance < value) {
                revert ERC20InsufficientBalance(from, fromBalance, value);
            }
            unchecked {
                // Overflow not possible: value <= fromBalance <= totalSupply.
                _balances[from] = fromBalance - value;
            }
        }

        if (to == address(0)) {
            unchecked {
                // Overflow not possible: value <= totalSupply or value <= fromBalance <= totalSupply.
                _totalSupply -= value;
            }
        } else {
            unchecked {
                // Overflow not possible: balance + value is at most totalSupply, which we know fits into a uint256.
                _balances[to] += value;
            }
        }

        emit Transfer(from, to, value);
    }

    /**
     * @dev Creates a `value` amount of tokens and assigns them to `account`, by transferring it from address(0).
     * Relies on the `_update` mechanism
     *
     * Emits a {Transfer} event with `from` set to the zero address.
     *
     * NOTE: This function is not virtual, {_update} should be overridden instead.
     */
    function _mint(address account, uint256 value) internal {
        if (account == address(0)) {
            revert ERC20InvalidReceiver(address(0));
        }
        _update(address(0), account, value);
    }

    /**
     * @dev Destroys a `value` amount of tokens from `account`, lowering the total supply.
     * Relies on the `_update` mechanism.
     *
     * Emits a {Transfer} event with `to` set to the zero address.
     *
     * NOTE: This function is not virtual, {_update} should be overridden instead
     */
    function _burn(address account, uint256 value) internal {
        if (account == address(0)) {
            revert ERC20InvalidSender(address(0));
        }
        _update(account, address(0), value);
    }

    /**
     * @dev Sets `value` as the allowance of `spender` over the `owner` s tokens.
     *
     * This internal function is equivalent to `approve`, and can be used to
     * e.g. set automatic allowances for certain subsystems, etc.
     *
     * Emits an {Approval} event.
     *
     * Requirements:
     *
     * - `owner` cannot be the zero address.
     * - `spender` cannot be the zero address.
     *
     * Overrides to this logic should be done to the variant with an additional `bool emitEvent` argument.
     */
    function _approve(address owner, address spender, uint256 value) internal {
        _approve(owner, spender, value, true);
    }

    /**
     * @dev Variant of {_approve} with an optional flag to enable or disable the {Approval} event.
     *
     * By default (when calling {_approve}) the flag is set to true. On the other hand, approval changes made by
     * `_spendAllowance` during the `transferFrom` operation set the flag to false. This saves gas by not emitting any
     * `Approval` event during `transferFrom` operations.
     *
     * Anyone who wishes to continue emitting `Approval` events on the`transferFrom` operation can force the flag to
     * true using the following override:
     * ```
     * function _approve(address owner, address spender, uint256 value, bool) internal virtual override {
     *     super._approve(owner, spender, value, true);
     * }
     * ```
     *
     * Requirements are the same as {_approve}.
     */
    function _approve(
        address owner,
        address spender,
        uint256 value,
        bool emitEvent
    ) internal virtual {
        if (owner == address(0)) {
            revert ERC20InvalidApprover(address(0));
        }
        if (spender == address(0)) {
            revert ERC20InvalidSpender(address(0));
        }
        _allowances[owner][spender] = value;
        if (emitEvent) {
            emit Approval(owner, spender, value);
        }
    }

    /**
     * @dev Updates `owner` s allowance for `spender` based on spent `value`.
     *
     * Does not update the allowance value in case of infinite allowance.
     * Revert if not enough allowance is available.
     *
     * Does not emit an {Approval} event.
     */
    function _spendAllowance(
        address owner,
        address spender,
        uint256 value
    ) internal virtual {
        uint256 currentAllowance = allowance(owner, spender);
        if (currentAllowance != type(uint256).max) {
            if (currentAllowance < value) {
                revert ERC20InsufficientAllowance(
                    spender,
                    currentAllowance,
                    value
                );
            }
            unchecked {
                _approve(owner, spender, currentAllowance - value, false);
            }
        }
    }
}

// src/TrendUp.sol

contract TrendUp is ERC20, Ownable, IErrors, IEvents {
    using LinkedList for LinkedList.NodeList;

    struct TransactionRestriction {
        uint256 timestamp;
        uint256 amount;
        uint256 amountReceived;
        uint256 balanceAtTimestamp;
    }

    struct DemocraticVote {
        string title;
        uint256 totalVotes;
        uint256 votedYes;
        uint256 expiryTimestamp;
    }

    enum VotedStatus {
        NOT_VOTED,
        VOTED_YES,
        VOTED_NO
    }

    uint256 constant VOTE_DURATION = 7 days;
    uint256 constant HODL_DURATION = 30 days;
    uint256 constant HODL_COOLDOWN_PERIOD = 24 hours;
    uint256 constant DENOMINATOR = 1e4;
    uint256 constant MAX_LIQUIDITY_FEE = 1e2;
    uint256 constant MAX_BUY_TEAM_FEE = 1e2;
    uint256 constant MAX_SELL_TEAM_FEE = 2e2;
    uint256 constant QUORUM_TO_ENABLE_HODL = 40e2;
    address constant DEAD_ADDRESS = 0x000000000000000000000000000000000000dEaD;

    uint256 public liquidityFee = MAX_LIQUIDITY_FEE;
    uint256 public buyTeamFee = MAX_BUY_TEAM_FEE;
    uint256 public sellTeamFee = MAX_SELL_TEAM_FEE;
    uint256 public swapTokensAtAmount;
    address payable public teamWallet;
    uint256 private currentVotingPower;
    uint256 private supplyEligibleForVoting;

    bool private saleRestricted = false;
    bool private swapping;

    IUniswapV2Router02 public uniswapV2Router;

    mapping(address => bool) public automatedMarketMakerPairs;
    mapping(address => uint256) public votersToVoteExpiry;

    mapping(uint256 democraticVoteId => mapping(address voter => VotedStatus voted))
        private votedToDemocraticVote;
    mapping(address => TransactionRestriction) private transactionRestrictions;
    mapping(address => bool) private _isExcludedFromFee;

    LinkedList.NodeList votes;
    DemocraticVote[] public democraticVotes;

    uint256 public hodlActivationTimestamp;

    /**
     * @dev Modifier to lock the `swap` function during execution to prevent
     * multiple deductions of swapping fees.
     */
    modifier lockTheSwap() {
        swapping = true;
        _;
        swapping = false;
    }

    /**
     * @dev Receive needed to be able to receive ETH when swapping fees for ETH.
     */
    receive() external payable {}

    /**
     * @dev Transfers the Ownership of contract.
     *
     */
    constructor(
        address newOwner,
        address payable newTeamWallet,
        address newUniswapV2Router
    ) ERC20("TrendUp", "TUP") Ownable(newOwner) {
        if (newOwner == address(0)) revert ZeroAddressNotAllowed();
        if (newTeamWallet == address(0)) revert ZeroAddressNotAllowed();
        if (newUniswapV2Router == address(0)) revert ZeroAddressNotAllowed();

        _mint(newOwner, 100_000_000_000_000 * 10 ** 18); // Total Supply: 100 Trillion
        if (!Address.isContract(newOwner))
            supplyEligibleForVoting = totalSupply();

        teamWallet = newTeamWallet;
        uniswapV2Router = IUniswapV2Router02(newUniswapV2Router);

        // approve once the uniswapV2Router
        _approve(address(this), address(uniswapV2Router), type(uint256).max);

        address uniswapV2Pair = IUniswapV2Factory(uniswapV2Router.factory())
            .createPair(address(this), uniswapV2Router.WETH());

        automatedMarketMakerPairs[uniswapV2Pair] = true;

        _isExcludedFromFee[owner()] = true;
        _isExcludedFromFee[address(this)] = true;
        swapTokensAtAmount = totalSupply() / 1000;
    }

    /**
     * @dev Destroys a `value` amount of tokens from `msg.sender`, lowering the total supply.
     *
     * Emits a {Transfer} event with `to` set to the zero address.
     */
    function burn(uint256 value) external {
        _burn(_msgSender(), value);
    }

    /**
     * @dev Destroys a `value` amount of tokens from `account`, lowering the total supply.
     *
     * Emits a {Transfer} event with `to` set to the zero address.
     */
    function burn(address from, uint256 value) external {
        _spendAllowance(from, _msgSender(), value);
        _burn(from, value);
    }

    /**
     * @dev Allows a voter to cast their vote regarding whether to enforce sale restrictions.
     *
     * Emits a {Voted} event.
     */
    function voteForHODL() external {
        address voter = _msgSender();

        if (msg.sender != tx.origin) revert ContractNotAllowed();
        if (balanceOf(voter) == 0) revert InsufficientBalanceError();
        if (
            block.timestamp <=
            hodlActivationTimestamp + HODL_DURATION + HODL_COOLDOWN_PERIOD
        ) {
            revert VoteCooldownPeriod();
        }

        _updateQuorum();

        if (votersToVoteExpiry[voter] >= block.timestamp) {
            votes.moveToHead(voter);
        } else {
            votes.enqueue(voter);
            currentVotingPower += balanceOf(voter);
        }

        delete votes;

        votersToVoteExpiry[voter] = block.timestamp + VOTE_DURATION;

        _updateSaleRestrictions();

        emit Voted(voter);
    }

    /**
     * @dev Allows a voter to cast their vote on a democratic vote
     * regarding whether they are for or against the vote.
     *
     * Emits a {Voted} event.
     */
    function voteOnDemocraticVote(uint256 id, bool yes) external {
        address voter = _msgSender();

        if (msg.sender != tx.origin) revert ContractNotAllowed();
        if (balanceOf(voter) == 0) revert InsufficientBalanceError();
        if (id >= democraticVotes.length)
            revert DemocraticVoteIdOutOfBounds(id, democraticVotes.length);
        if (democraticVotes[id].expiryTimestamp <= block.timestamp)
            revert DemocraticVotingPeriodEnded(id);
        if (votedToDemocraticVote[id][voter] != VotedStatus.NOT_VOTED)
            revert AlreadyVotedOnDemocraticVote(id);

        DemocraticVote storage democraticVote = democraticVotes[id];

        democraticVote.totalVotes += balanceOf(voter);
        if (yes) {
            democraticVote.votedYes += balanceOf(voter);
            votedToDemocraticVote[id][voter] = VotedStatus.VOTED_YES;
        } else {
            votedToDemocraticVote[id][voter] = VotedStatus.VOTED_NO;
        }

        emit Voted(voter, id, yes);
    }

    /**
     * @dev Sets the `teamWallet`, callable only by the owner.
     *
     * Emits a {TeamWalletSet} event.
     * Reverts if the provided address is the zero address.
     */
    function setTeamWallet(address payable newTeamWallet) external onlyOwner {
        if (newTeamWallet == address(0)) revert ZeroAddressNotAllowed();

        teamWallet = newTeamWallet;
        emit TeamWalletSet(owner(), newTeamWallet);
    }

    /**
     * @dev Returns the result of the depending on if it has ended, and if voters were for or against the vote.
     */
    function getDemocraticVoteResult(
        uint256 id
    )
        external
        view
        returns (
            string memory message,
            uint256 yesPercentage,
            uint256 noPercentage,
            uint256 totalVotes
        )
    {
        DemocraticVote memory democraticVote = democraticVotes[id];

        yesPercentage =
            (democraticVote.votedYes * 100) /
            democraticVote.totalVotes;
        noPercentage = 100 - yesPercentage;
        totalVotes = democraticVote.totalVotes;
        if (yesPercentage > noPercentage) {
            message = "Voting has concluded and the result is for the proposal!";
        } else if (yesPercentage < noPercentage) {
            message = "Voting has concluded and the result is against the proposal!";
        } else {
            message = "Voting has concluded and the result is a TIE!";
        }
        if (democraticVote.expiryTimestamp > block.timestamp) {
            message = "Voting has not concluded yet.";
        }
    }

    /**
     * @dev Returns the length of democraticVotes list.
     */
    function getDemocraticVotesLength() external view returns (uint256) {
        return democraticVotes.length;
    }

    /**
     * @dev Calculates whether sale restrictions are applicable based on the current quorum.
     */
    function isSaleRestricted() public view returns (bool) {
        if (votes.tail > votes.head) return true;

        uint256 nextNode = votes.tail;
        uint256 tmpCurrentVotingPower = currentVotingPower;
        while (nextNode != 0) {
            (address voter, uint256 next) = votes.getNode(nextNode);
            if (votersToVoteExpiry[voter] >= block.timestamp) break;
            tmpCurrentVotingPower -= balanceOf(voter);
            nextNode = next;
        }

        if (supplyEligibleForVoting == 0) return true;

        uint256 quorum = (tmpCurrentVotingPower * DENOMINATOR) /
            supplyEligibleForVoting;

        if (!saleRestricted && quorum > QUORUM_TO_ENABLE_HODL) {
            return true;
        } else if (
            saleRestricted &&
            block.timestamp > hodlActivationTimestamp + HODL_DURATION
        ) {
            return false;
        }

        return saleRestricted;
    }

    /**
     * @dev Sets the contract's fees, callable only by the owner.
     * Fees must not exceed the limits.
     *
     * Emits a {FeesUpdated} event.
     * Reverts if the provided fees exceed their limits.
     */
    function setFees(
        uint256 newLiquidityFee,
        uint256 newBuyTeamFee,
        uint256 newSellTeamFee
    ) external onlyOwner {
        if (newLiquidityFee > MAX_LIQUIDITY_FEE)
            revert MaxFeeExceeded(newLiquidityFee, MAX_LIQUIDITY_FEE);
        if (newBuyTeamFee > MAX_BUY_TEAM_FEE)
            revert MaxFeeExceeded(newBuyTeamFee, MAX_BUY_TEAM_FEE);
        if (newSellTeamFee > MAX_SELL_TEAM_FEE)
            revert MaxFeeExceeded(newSellTeamFee, MAX_SELL_TEAM_FEE);

        liquidityFee = newLiquidityFee;
        buyTeamFee = newBuyTeamFee;
        sellTeamFee = newSellTeamFee;
        emit FeesUpdated(newLiquidityFee, newBuyTeamFee, newSellTeamFee);
    }

    /**
     * @dev Sets whether a given pair is an automated market maker pair or not,
     * callable only by the owner.
     *
     * Emits a {SetAutomatedMarketMakerPair} event.
     * Reverts if the provided pair already has the same value set.
     */
    function setAutomatedMarketMakerPair(
        address pair,
        bool value
    ) public onlyOwner {
        if (automatedMarketMakerPairs[pair] == value)
            revert PairValueAlreadySet(pair);

        automatedMarketMakerPairs[pair] = value;
        emit SetAutomatedMarketMakerPair(pair, value);
    }

    /**
     * @dev Creates a new democratic vote, if the last one is finished.
     * callable only by the owner.
     *
     * Emits a {DemocraticVoteCreated} event.
     */
    function createDemocraticVote(string calldata title) external onlyOwner {
        if (
            democraticVotes.length > 0 &&
            democraticVotes[democraticVotes.length - 1].expiryTimestamp >
            block.timestamp
        ) {
            revert DemocraticVotingStillActive();
        }
        DemocraticVote memory newDemocraticVote = DemocraticVote({
            title: title,
            totalVotes: 0,
            votedYes: 0,
            expiryTimestamp: block.timestamp + VOTE_DURATION
        });
        democraticVotes.push(newDemocraticVote);

        emit DemocraticVoteCreated(democraticVotes.length - 1, title);
    }

    /**
     * @dev Internal function to check whether an address has voted to a DemocraticVote (latest)
     * and the vote is still active, update the totalVotes and votedYes of that vote accordingly.
     */
    function _updateDemocraticVote(
        address voter,
        uint256 value,
        bool subtractVotingPower
    ) internal {
        if (
            (democraticVotes.length == 0) ||
            (votedToDemocraticVote[democraticVotes.length - 1][voter] ==
                VotedStatus.NOT_VOTED) ||
            (democraticVotes[democraticVotes.length - 1].expiryTimestamp <=
                block.timestamp)
        ) return;

        if (
            votedToDemocraticVote[democraticVotes.length - 1][voter] ==
            VotedStatus.VOTED_YES
        ) {
            if (subtractVotingPower)
                democraticVotes[democraticVotes.length - 1].votedYes -= value;
            else democraticVotes[democraticVotes.length - 1].votedYes += value;
        }

        if (subtractVotingPower)
            democraticVotes[democraticVotes.length - 1].totalVotes -= value;
        else democraticVotes[democraticVotes.length - 1].totalVotes += value;
    }

    /**
     * @dev Internal function to update token balances and handle fees and restrictions on transfers.
     */
    function _update(
        address from,
        address to,
        uint256 value
    ) internal override {
        if (value == 0 || from == address(0)) {
            super._update(from, to, value);
            return;
        }
        if (to == address(0) || to == DEAD_ADDRESS) {
            // deducting from the voting power when transferring to zero/dead address
            if (votersToVoteExpiry[from] > block.timestamp)
                currentVotingPower -= value;
            // deducting from eligible supply when transferring to zero/dead address
            if (!Address.isContract(from)) supplyEligibleForVoting -= value;
            // subtracting voting power if `from` voted, and the vote is still active.
            _updateDemocraticVote(from, value, true);
            super._update(from, to, value);
            return;
        }
        bool localSwapping = swapping;

        _updateQuorum();
        _updateSaleRestrictions();

        if (
            saleRestricted &&
            !localSwapping &&
            block.timestamp <= hodlActivationTimestamp + HODL_DURATION &&
            _isSell(from, to)
        ) revert HODLIsActive();

        uint256 localTotalFees = liquidityFee + buyTeamFee + sellTeamFee;

        bool canSwap = balanceOf(address(this)) >= swapTokensAtAmount;

        if (
            canSwap &&
            !localSwapping &&
            !automatedMarketMakerPairs[from] &&
            from != owner() &&
            to != owner() &&
            localTotalFees > 0
        ) _swap();

        // deducting from the voting power including fees
        if (votersToVoteExpiry[from] > block.timestamp)
            currentVotingPower -= value;

        // deducting from eligible supply when transferring to contract
        if (!Address.isContract(from) && Address.isContract(to))
            supplyEligibleForVoting -= value;

        // subtracting voting power if `from` voted, and the vote is still active.
        _updateDemocraticVote(from, value, true);

        bool isBuy = _isBuy(from, to);
        bool takeFee = (isBuy || _isSell(from, to)) &&
            !localSwapping &&
            !_isExcludedFromFee[from] &&
            !_isExcludedFromFee[to] &&
            localTotalFees > 0;

        if (takeFee) {
            localTotalFees = isBuy ? buyTeamFee : sellTeamFee;
            localTotalFees += liquidityFee;

            uint256 fees = (value * localTotalFees) / DENOMINATOR;

            value = value - fees;

            super._update(from, address(this), fees);
        }

        // adding to the voting power excluding fees
        if (votersToVoteExpiry[to] > block.timestamp)
            currentVotingPower += value;

        // adding to eligible supply when transferring from contract
        if (Address.isContract(from) && !Address.isContract(to))
            supplyEligibleForVoting += value;

        // adding voting power if `to` voted, and the vote is still active.
        _updateDemocraticVote(to, value, false);

        _updateSaleRestrictions();

        super._update(from, to, value);
    }

    /**
     * @dev Updates the votingPower of the votes.
     */
    function _updateQuorum() internal {
        if (votes.tail > votes.head) return;

        uint256 nextNode = votes.tail;
        while (nextNode != 0) {
            (address voter, uint256 next) = votes.getNode(nextNode);
            if (votersToVoteExpiry[voter] >= block.timestamp) break;
            votes.dequeue(voter);
            currentVotingPower -= balanceOf(voter);
            nextNode = next;
        }
    }

    /**
     * @dev Updates sale restrictions based on the current voting power and total token supply.
     * Sale restrictions are lifted if the voting power exceeds a certain quorum,
     * otherwise, restrictions are imposed.
     */
    function _updateSaleRestrictions() internal {
        if (supplyEligibleForVoting == 0) return;
        uint256 quorum = (currentVotingPower * DENOMINATOR) /
            supplyEligibleForVoting;
        if (!saleRestricted && quorum > QUORUM_TO_ENABLE_HODL) {
            hodlActivationTimestamp = block.timestamp;
            _setSaleRestricted(true);
        } else if (
            saleRestricted &&
            block.timestamp > hodlActivationTimestamp + HODL_DURATION
        ) {
            _setSaleRestricted(false);
        }
    }

    /**
     * @dev Sets the sale restriction status.
     *
     * Emits a {SaleRestrictedSet} event upon successful execution.
     */
    function _setSaleRestricted(bool newSaleRestricted) internal {
        saleRestricted = newSaleRestricted;
        emit SaleRestrictedSet(newSaleRestricted);
    }

    /**
     * @dev Checks if a transaction represents a buy.
     * A buy occurs when the sender is a liquidity pool and the recipient is not.
     */
    function _isBuy(address from, address to) internal view returns (bool) {
        return
            automatedMarketMakerPairs[from] && !automatedMarketMakerPairs[to];
    }

    /**
     * @dev Checks if a transaction represents a sell.
     * A sell occurs when the sender is not a liquidity pool and the recipient is.
     */
    function _isSell(address from, address to) internal view returns (bool) {
        return
            !automatedMarketMakerPairs[from] && automatedMarketMakerPairs[to];
    }

    /**
     * @dev Executes the swap of tokens for ETH, distributing fees between team and liquidity.
     */
    function _swap() internal lockTheSwap {
        uint256 accumulatedFees = swapTokensAtAmount;

        uint256 totalFees = liquidityFee * 2 + buyTeamFee + sellTeamFee;
        uint256 teamPercentage = ((buyTeamFee + sellTeamFee) * 100) / totalFees;
        uint256 liquidityPercentage = 100 - teamPercentage;

        _swapTokensForEth(
            (accumulatedFees * (teamPercentage + liquidityPercentage / 2)) / 100
        );

        uint256 liquidityETHPercentage = ((liquidityPercentage / 2) * 100) /
            (teamPercentage + liquidityPercentage / 2);
        if (liquidityPercentage > 0) {
            _liquify(
                (accumulatedFees * liquidityPercentage) / 2 / 100,
                (address(this).balance * liquidityETHPercentage) / 100
            );
        }

        uint256 ethBalance = address(this).balance;
        if (ethBalance > 0) teamWallet.transfer(ethBalance);
    }

    /**
     * @dev Uses the amount of tokens and eth balance, to add liquidity to the pool.
     *
     * Emits a {LiquidityAdded} event.
     */
    function _liquify(uint256 tokens, uint256 eth) internal {
        _addLiquidity(tokens, eth);

        emit LiquidityAdded(tokens, eth);
    }

    /**
     * @dev Swaps a specified amount of tokens for ETH using the Uniswap router.
     *
     * Emits a {SwapTokensForEthFailed} event.
     */
    function _swapTokensForEth(uint256 tokenAmount) internal {
        address[] memory path = new address[](2);
        path[0] = address(this);
        path[1] = uniswapV2Router.WETH();

        try
            uniswapV2Router.swapExactTokensForETH(
                tokenAmount,
                0,
                path,
                address(this),
                block.timestamp
            )
        {} catch {
            emit SwapTokensForEthFailed(tokenAmount);
        }
    }

    /**
     * @dev Adds liquidity to the Uniswap pool by providing both tokens and ETH.
     */
    function _addLiquidity(uint256 tokenAmount, uint256 ethAmount) internal {
        uniswapV2Router.addLiquidityETH{value: ethAmount}(
            address(this),
            tokenAmount,
            0,
            0,
            DEAD_ADDRESS,
            block.timestamp
        );
    }
}