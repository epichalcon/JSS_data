// SPDX-License-Identifier: MIT
pragma solidity 0.8.23;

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
}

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
abstract contract Ownable2Step is Ownable {
    address private _pendingOwner;

    event OwnershipTransferStarted(
        address indexed previousOwner,
        address indexed newOwner
    );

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
    function transferOwnership(address newOwner)
        public
        virtual
        override
        onlyOwner
    {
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

/**
 * @dev These functions deal with verification of Merkle Tree proofs.
 *
 * The tree and the proofs can be generated using our
 * https://github.com/OpenZeppelin/merkle-tree[JavaScript library].
 * You will find a quickstart guide in the readme.
 *
 * WARNING: You should avoid using leaf values that are 64 bytes long prior to
 * hashing, or use a hash function other than keccak256 for hashing leaves.
 * This is because the concatenation of a sorted pair of internal nodes in
 * the Merkle tree could be reinterpreted as a leaf value.
 * OpenZeppelin's JavaScript library generates Merkle trees that are safe
 * against this attack out of the box.
 */
library MerkleProof {
    /**
     *@dev The multiproof provided is not valid.
     */
    error MerkleProofInvalidMultiproof();

    /**
     * @dev Returns true if a `leaf` can be proved to be a part of a Merkle tree
     * defined by `root`. For this, a `proof` must be provided, containing
     * sibling hashes on the branch from the leaf to the root of the tree. Each
     * pair of leaves and each pair of pre-images are assumed to be sorted.
     */
    function verify(
        bytes32[] memory proof,
        bytes32 root,
        bytes32 leaf
    ) internal pure returns (bool) {
        return processProof(proof, leaf) == root;
    }

    /**
     * @dev Calldata version of {verify}
     */
    function verifyCalldata(
        bytes32[] calldata proof,
        bytes32 root,
        bytes32 leaf
    ) internal pure returns (bool) {
        return processProofCalldata(proof, leaf) == root;
    }

    /**
     * @dev Returns the rebuilt hash obtained by traversing a Merkle tree up
     * from `leaf` using `proof`. A `proof` is valid if and only if the rebuilt
     * hash matches the root of the tree. When processing the proof, the pairs
     * of leafs & pre-images are assumed to be sorted.
     */
    function processProof(bytes32[] memory proof, bytes32 leaf)
        internal
        pure
        returns (bytes32)
    {
        bytes32 computedHash = leaf;
        for (uint256 i = 0; i < proof.length; i++) {
            computedHash = _hashPair(computedHash, proof[i]);
        }
        return computedHash;
    }

    /**
     * @dev Calldata version of {processProof}
     */
    function processProofCalldata(bytes32[] calldata proof, bytes32 leaf)
        internal
        pure
        returns (bytes32)
    {
        bytes32 computedHash = leaf;
        for (uint256 i = 0; i < proof.length; i++) {
            computedHash = _hashPair(computedHash, proof[i]);
        }
        return computedHash;
    }

    /**
     * @dev Returns true if the `leaves` can be simultaneously proven to be a part of a Merkle tree defined by
     * `root`, according to `proof` and `proofFlags` as described in {processMultiProof}.
     *
     * CAUTION: Not all Merkle trees admit multiproofs. See {processMultiProof} for details.
     */
    function multiProofVerify(
        bytes32[] memory proof,
        bool[] memory proofFlags,
        bytes32 root,
        bytes32[] memory leaves
    ) internal pure returns (bool) {
        return processMultiProof(proof, proofFlags, leaves) == root;
    }

    /**
     * @dev Calldata version of {multiProofVerify}
     *
     * CAUTION: Not all Merkle trees admit multiproofs. See {processMultiProof} for details.
     */
    function multiProofVerifyCalldata(
        bytes32[] calldata proof,
        bool[] calldata proofFlags,
        bytes32 root,
        bytes32[] memory leaves
    ) internal pure returns (bool) {
        return processMultiProofCalldata(proof, proofFlags, leaves) == root;
    }

    /**
     * @dev Returns the root of a tree reconstructed from `leaves` and sibling nodes in `proof`. The reconstruction
     * proceeds by incrementally reconstructing all inner nodes by combining a leaf/inner node with either another
     * leaf/inner node or a proof sibling node, depending on whether each `proofFlags` item is true or false
     * respectively.
     *
     * CAUTION: Not all Merkle trees admit multiproofs. To use multiproofs, it is sufficient to ensure that: 1) the tree
     * is complete (but not necessarily perfect), 2) the leaves to be proven are in the opposite order they are in the
     * tree (i.e., as seen from right to left starting at the deepest layer and continuing at the next layer).
     */
    function processMultiProof(
        bytes32[] memory proof,
        bool[] memory proofFlags,
        bytes32[] memory leaves
    ) internal pure returns (bytes32 merkleRoot) {
        // This function rebuilds the root hash by traversing the tree up from the leaves. The root is rebuilt by
        // consuming and producing values on a queue. The queue starts with the `leaves` array, then goes onto the
        // `hashes` array. At the end of the process, the last hash in the `hashes` array should contain the root of
        // the Merkle tree.
        uint256 leavesLen = leaves.length;
        uint256 proofLen = proof.length;
        uint256 totalHashes = proofFlags.length;

        // Check proof validity.
        if (leavesLen + proofLen != totalHashes + 1) {
            revert MerkleProofInvalidMultiproof();
        }

        // The xxxPos values are "pointers" to the next value to consume in each array. All accesses are done using
        // `xxx[xxxPos++]`, which return the current value and increment the pointer, thus mimicking a queue's "pop".
        bytes32[] memory hashes = new bytes32[](totalHashes);
        uint256 leafPos = 0;
        uint256 hashPos = 0;
        uint256 proofPos = 0;
        // At each step, we compute the next hash using two values:
        // - a value from the "main queue". If not all leaves have been consumed, we get the next leaf, otherwise we
        //   get the next hash.
        // - depending on the flag, either another value from the "main queue" (merging branches) or an element from the
        //   `proof` array.
        for (uint256 i = 0; i < totalHashes; i++) {
            bytes32 a = leafPos < leavesLen
                ? leaves[leafPos++]
                : hashes[hashPos++];
            bytes32 b = proofFlags[i]
                ? (leafPos < leavesLen ? leaves[leafPos++] : hashes[hashPos++])
                : proof[proofPos++];
            hashes[i] = _hashPair(a, b);
        }

        if (totalHashes > 0) {
            if (proofPos != proofLen) {
                revert MerkleProofInvalidMultiproof();
            }
            unchecked {
                return hashes[totalHashes - 1];
            }
        } else if (leavesLen > 0) {
            return leaves[0];
        } else {
            return proof[0];
        }
    }

    /**
     * @dev Calldata version of {processMultiProof}.
     *
     * CAUTION: Not all Merkle trees admit multiproofs. See {processMultiProof} for details.
     */
    function processMultiProofCalldata(
        bytes32[] calldata proof,
        bool[] calldata proofFlags,
        bytes32[] memory leaves
    ) internal pure returns (bytes32 merkleRoot) {
        // This function rebuilds the root hash by traversing the tree up from the leaves. The root is rebuilt by
        // consuming and producing values on a queue. The queue starts with the `leaves` array, then goes onto the
        // `hashes` array. At the end of the process, the last hash in the `hashes` array should contain the root of
        // the Merkle tree.
        uint256 leavesLen = leaves.length;
        uint256 proofLen = proof.length;
        uint256 totalHashes = proofFlags.length;

        // Check proof validity.
        if (leavesLen + proofLen != totalHashes + 1) {
            revert MerkleProofInvalidMultiproof();
        }

        // The xxxPos values are "pointers" to the next value to consume in each array. All accesses are done using
        // `xxx[xxxPos++]`, which return the current value and increment the pointer, thus mimicking a queue's "pop".
        bytes32[] memory hashes = new bytes32[](totalHashes);
        uint256 leafPos = 0;
        uint256 hashPos = 0;
        uint256 proofPos = 0;
        // At each step, we compute the next hash using two values:
        // - a value from the "main queue". If not all leaves have been consumed, we get the next leaf, otherwise we
        //   get the next hash.
        // - depending on the flag, either another value from the "main queue" (merging branches) or an element from the
        //   `proof` array.
        for (uint256 i = 0; i < totalHashes; i++) {
            bytes32 a = leafPos < leavesLen
                ? leaves[leafPos++]
                : hashes[hashPos++];
            bytes32 b = proofFlags[i]
                ? (leafPos < leavesLen ? leaves[leafPos++] : hashes[hashPos++])
                : proof[proofPos++];
            hashes[i] = _hashPair(a, b);
        }

        if (totalHashes > 0) {
            if (proofPos != proofLen) {
                revert MerkleProofInvalidMultiproof();
            }
            unchecked {
                return hashes[totalHashes - 1];
            }
        } else if (leavesLen > 0) {
            return leaves[0];
        } else {
            return proof[0];
        }
    }

    /**
     * @dev Sorts the pair (a, b) and hashes the result.
     */
    function _hashPair(bytes32 a, bytes32 b) private pure returns (bytes32) {
        return a < b ? _efficientHash(a, b) : _efficientHash(b, a);
    }

    /**
     * @dev Implementation of keccak256(abi.encode(a, b)) that doesn't allocate or expand memory.
     */
    function _efficientHash(bytes32 a, bytes32 b)
        private
        pure
        returns (bytes32 value)
    {
        /// @solidity memory-safe-assembly
        assembly {
            mstore(0x00, a)
            mstore(0x20, b)
            value := keccak256(0x00, 0x40)
        }
    }
}
/// token interface
interface IToken {
    function balanceOf(address user) external view returns (uint256);
}

/// router interface
interface ISwapRouter02 {
    struct ExactInputSingleParams {
        address tokenIn;
        address tokenOut;
        uint24 fee;
        address recipient;
        uint256 deadline;
        uint256 amountIn;
        uint256 amountOutMinimum;
        uint160 sqrtPriceLimitX96;
    }

    struct ExactOutputSingleParams {
        address tokenIn;
        address tokenOut;
        uint24 fee;
        address recipient;
        uint256 deadline;
        uint256 amountOut;
        uint256 amountInMaximum;
        uint160 sqrtPriceLimitX96;
    }

    function exactInputSingle(ExactInputSingleParams calldata params)
        external
        payable
        returns (uint256 amountOut);

    struct ExactInputParams {
        bytes path;
        address recipient;
        uint256 deadline;
        uint256 amountIn;
        uint256 amountOutMinimum;
    }

    function exactInput(ExactInputParams calldata params)
        external
        payable
        returns (uint256 amountOut);

    function exactOutputSingle(ExactOutputSingleParams calldata params)
        external
        payable
        returns (uint256 amountIn);
}

interface ISwapRouter {
    function swapExactETHForTokens(
        uint256 amountOutMin,
        address[] calldata path,
        address to,
        uint256 deadline
    ) external payable;

    function getAmountsOut(uint256 amountIn, address[] calldata path)
        external
        view
        returns (uint256[] memory amounts);
}

contract FrogTrinity is Ownable2Step {
    /// @dev PEPE Address
    address public immutable PEPE;
    ///@dev PNDC address
    address public immutable PNDC;
    /// @dev public weth
    address public immutable WETH;

    /// pepe airdrop merkeleroot
    bytes32 public pepeMerkleRoot;
    /// pndc airdrop merkleroot
    bytes32 public pndcMerkleRoot;
    /// reward season
    uint256 public currentSeason;
    /// check if user has claimed pepe for particular season
    mapping(address => mapping(uint256 => bool)) hasClaimedPepe;
    /// check if user has claimed pndc for particular season
    mapping(address => mapping(uint256 => bool)) hasClaimedPndc;
    /// uniswap v2 router
    ISwapRouter public router;
    /// uniswap v3 router
    ISwapRouter02 public router02;
    /// Total pepe allocated / distributed so far
    uint256 public totalPepeAllocatedSoFar;
    /// total Pndc allocated / distributed so far
    uint256 public totalPndcAllocatedSoFar;
    /// total pepe burned till date
    uint256 public totalPepeBurnedSoFar;
    /// total pndc burned till date
    uint256 public totalPndcBurnedSoFar;

    error AlreadyClaimed(uint256 season);
    error NotInMerkle();
    error ParamsNotInRange();
    error ETHClaimFailed();

    constructor() Ownable(msg.sender) {
        PEPE = 0x6982508145454Ce325dDbE47a25d4ec3d2311933; // PEPE

        PNDC = 0x423f4e6138E475D85CF7Ea071AC92097Ed631eea; // PNDC

        router = ISwapRouter(0x7a250d5630B4cF539739dF2C5dAcb4c659F2488D); // uniswap v2 router
        router02 = ISwapRouter02(0xE592427A0AEce92De3Edee1F18E0157C05861564); // uniswap v3 router
        WETH = 0xC02aaA39b223FE8D0A0e5C4F27eAD9083C756Cc2; // mainnet weth
    }

    /// @dev claim pepe airdrop amount alloted to user
    /// @param to: user address
    /// @param amount: amount alloted to user
    /// @param merkleProof: proof of merkle
    function claimPepeReward(
        address to,
        uint256 amount,
        bytes32[] calldata merkleProof
    ) external {
        if (hasClaimedPepe[to][currentSeason]) {
            revert AlreadyClaimed(currentSeason);
        }
        bytes32 leaf = keccak256(abi.encodePacked(to, amount));
        bool isValidLeaf = MerkleProof.verify(
            merkleProof,
            pepeMerkleRoot,
            leaf
        );
        if (!isValidLeaf) revert NotInMerkle();
        hasClaimedPepe[to][currentSeason] = true;
        (bool success, bytes memory data) = PEPE.call(
            abi.encodeWithSelector(0xa9059cbb, to, amount)
        );
        require(
            success && (data.length == 0 || abi.decode(data, (bool))),
            "TransferHelper: TRANSFER_FAILED"
        );
    }

    /// @dev claim pndc airdrop amount alloted to user
    /// @param to: user address
    /// @param amount: amount alloted to user
    /// @param merkleProof: proof of merkle
    function claimPndcReward(
        address to,
        uint256 amount,
        bytes32[] calldata merkleProof
    ) external {
        if (hasClaimedPndc[to][currentSeason]) {
            revert AlreadyClaimed(currentSeason);
        }
        bytes32 leaf = keccak256(abi.encodePacked(to, amount));
        bool isValidLeaf = MerkleProof.verify(
            merkleProof,
            pndcMerkleRoot,
            leaf
        );
        if (!isValidLeaf) revert NotInMerkle();
        hasClaimedPndc[to][currentSeason] = true;
        (bool success, bytes memory data) = PNDC.call(
            abi.encodeWithSelector(0xa9059cbb, to, amount)
        );
        require(
            success && (data.length == 0 || abi.decode(data, (bool))),
            "TransferHelper: TRANSFER_FAILED"
        );
    }

    /// @dev claim any stucked erc20 from the contract
    /// @param token: token to rescue
    /// @param amount: amount to rescue
    function claimStuckedERC20(address token, uint256 amount)
        external
        onlyOwner
    {
        (bool success, bytes memory data) = token.call(
            abi.encodeWithSelector(0xa9059cbb, owner(), amount)
        );
        require(
            success && (data.length == 0 || abi.decode(data, (bool))),
            "TransferHelper: TRANSFER_FAILED"
        );
        if (token == PEPE && totalPepeAllocatedSoFar >= amount) {
            totalPepeAllocatedSoFar -= amount;
        }
        if (token == PNDC && totalPndcAllocatedSoFar >= amount) {
            totalPndcAllocatedSoFar -= amount;
        }
    }

    /// @dev claim stucked eth
    /// @param amount: amount to claim
    /// @param wallet: wallet to which eth will be resuced
    function claimStuckedETH(address wallet, uint256 amount)
        external
        onlyOwner
    {
        (bool sent, ) = wallet.call{value: amount}("");
        if (!sent) {
            revert ETHClaimFailed();
        }
    }

    /// @dev update the pepe merkleroot
    /// @param _merkle: new merkleroot for pepe airdrop
    function updatePepeMerkleroot(bytes32 _merkle) external onlyOwner {
        pepeMerkleRoot = _merkle;
    }

    /// @dev update the pndc merkleroot
    /// @param _merkle: new merkleroot for pndc airdrop
    function updatePndcMerkleroot(bytes32 _merkle) external onlyOwner {
        pndcMerkleRoot = _merkle;
    }

    /// @dev switch to next round globally
    function switchToNextSeason() external onlyOwner {
        currentSeason = currentSeason + 1;
    }

    /// @dev swap the input eth as 50/50 for pepe and pndc
    ///       burn the 20% of tokens bought and keep the
    ///       80% for users claims.
    /// @param percent: percent of eth owner want to be used in
    ///                 swapping the pepe and pndc
    ///        if contract has 2 eth and owner input 50, then
    ///        1 eth (50% of 2 eth) will be used for buying pepe and pndc
    ///        0.5 spent for each.
    ///Requirements - percent must be b/w 10 to 100.

    function swapForAirdropAndBurn(uint256 percent) external onlyOwner {
        if (percent > 100 || percent < 10) {
            revert ParamsNotInRange();
        }
        uint256 ethAmount = ((address(this).balance) * percent) / 100;
        swapForPepe(ethAmount / 2);
        swapETHForPNDC(ethAmount / 2);
    }

    receive() external payable {}

    //// handle swap and burn for pepe
    function swapForPepe(uint256 amountIn) internal returns (bool success1) {
        address[] memory path = new address[](2);
        path[0] = WETH;
        path[1] = PEPE;
        uint256 out = router.getAmountsOut(amountIn, path)[1];
        uint256 pepeOldBalance = IToken(PEPE).balanceOf(address(this));
        router.swapExactETHForTokens{value: amountIn}(
            (out * 80) / 100,
            path,
            address(this),
            block.timestamp + 360
        );
        uint256 pepeNewBalance = IToken(PEPE).balanceOf(address(this)) -
            pepeOldBalance;
        uint256 amountToBurn = (pepeNewBalance * 20) / 100;
        totalPepeAllocatedSoFar += (pepeNewBalance - amountToBurn);
        (bool success, bytes memory data) = PEPE.call(
            abi.encodeWithSelector(0xa9059cbb, address(0xdead), amountToBurn)
        );
        require(
            success && (data.length == 0 || abi.decode(data, (bool))),
            "TransferHelper: TRANSFER_FAILED"
        );
        totalPepeBurnedSoFar += amountToBurn;
        return success;
    }

    /// hanlde swap and burn for pndc
    function swapETHForPNDC(uint256 amountIn) internal {
        uint256 pndcBalanceBeforeSwap = IToken(PNDC).balanceOf(address(this));
        router02.exactInputSingle{value: amountIn}(
            ISwapRouter02.ExactInputSingleParams({
                tokenIn: WETH,
                tokenOut: PNDC,
                fee: 10000,
                recipient: address(this),
                deadline: block.timestamp + 300,
                amountIn: amountIn,
                amountOutMinimum: 0,
                sqrtPriceLimitX96: 0
            })
        );
        uint256 pndcBalanceAfterSwap = IToken(PNDC).balanceOf(address(this)) -
            pndcBalanceBeforeSwap;
        uint256 amountToBurn = (pndcBalanceAfterSwap * 20) / 100;
        totalPndcAllocatedSoFar += (pndcBalanceAfterSwap - amountToBurn);
        (bool success, bytes memory data) = PNDC.call(
            abi.encodeWithSelector(0xa9059cbb, address(0xdead), amountToBurn)
        );
        require(
            success && (data.length == 0 || abi.decode(data, (bool))),
            "TransferHelper: TRANSFER_FAILED"
        );
        totalPndcBurnedSoFar += amountToBurn;
    }
}