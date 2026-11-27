// File: @openzeppelin/contracts/security/ReentrancyGuard.sol


// OpenZeppelin Contracts (last updated v4.9.0) (security/ReentrancyGuard.sol)

pragma solidity ^0.8.0;

/**
 * @dev Contract module that helps prevent reentrant calls to a function.
 *
 * Inheriting from `ReentrancyGuard` will make the {nonReentrant} modifier
 * available, which can be applied to functions to make sure there are no nested
 * (reentrant) calls to them.
 *
 * Note that because there is a single `nonReentrant` guard, functions marked as
 * `nonReentrant` may not call one another. This can be worked around by making
 * those functions `private`, and then adding `external` `nonReentrant` entry
 * points to them.
 *
 * TIP: If you would like to learn more about reentrancy and alternative ways
 * to protect against it, check out our blog post
 * https://blog.openzeppelin.com/reentrancy-after-istanbul/[Reentrancy After Istanbul].
 */
abstract contract ReentrancyGuard {
    // Booleans are more expensive than uint256 or any type that takes up a full
    // word because each write operation emits an extra SLOAD to first read the
    // slot's contents, replace the bits taken up by the boolean, and then write
    // back. This is the compiler's defense against contract upgrades and
    // pointer aliasing, and it cannot be disabled.

    // The values being non-zero value makes deployment a bit more expensive,
    // but in exchange the refund on every call to nonReentrant will be lower in
    // amount. Since refunds are capped to a percentage of the total
    // transaction's gas, it is best to keep them low in cases like this one, to
    // increase the likelihood of the full refund coming into effect.
    uint256 private constant _NOT_ENTERED = 1;
    uint256 private constant _ENTERED = 2;

    uint256 private _status;

    constructor() {
        _status = _NOT_ENTERED;
    }

    /**
     * @dev Prevents a contract from calling itself, directly or indirectly.
     * Calling a `nonReentrant` function from another `nonReentrant`
     * function is not supported. It is possible to prevent this from happening
     * by making the `nonReentrant` function external, and making it call a
     * `private` function that does the actual work.
     */
    modifier nonReentrant() {
        _nonReentrantBefore();
        _;
        _nonReentrantAfter();
    }

    function _nonReentrantBefore() private {
        // On the first call to nonReentrant, _status will be _NOT_ENTERED
        require(_status != _ENTERED, "ReentrancyGuard: reentrant call");

        // Any calls to nonReentrant after this point will fail
        _status = _ENTERED;
    }

    function _nonReentrantAfter() private {
        // By storing the original value once again, a refund is triggered (see
        // https://eips.ethereum.org/EIPS/eip-2200)
        _status = _NOT_ENTERED;
    }

    /**
     * @dev Returns true if the reentrancy guard is currently set to "entered", which indicates there is a
     * `nonReentrant` function in the call stack.
     */
    function _reentrancyGuardEntered() internal view returns (bool) {
        return _status == _ENTERED;
    }
}

// File: @openzeppelin/contracts/utils/Context.sol



pragma solidity ^0.8.0;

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

// File: @openzeppelin/contracts/access/Ownable.sol



pragma solidity ^0.8.0;


/**
 * @dev Contract module which provides a basic access control mechanism, where
 * there is an account (an owner) that can be granted exclusive access to
 * specific functions.
 *
 * By default, the owner account will be the one that deploys the contract. This
 * can later be changed with {transferOwnership}.
 *
 * This module is used through inheritance. It will make available the modifier
 * `onlyOwner`, which can be applied to your functions to restrict their use to
 * the owner.
 */
abstract contract Ownable is Context {
    address private _owner;

    event OwnershipTransferred(address indexed previousOwner, address indexed newOwner);

    /**
     * @dev Initializes the contract setting the deployer as the initial owner.
     */
    constructor() {
        _setOwner(_msgSender());
    }

    /**
     * @dev Returns the address of the current owner.
     */
    function owner() public view virtual returns (address) {
        return _owner;
    }

    /**
     * @dev Throws if called by any account other than the owner.
     */
    modifier onlyOwner() {
        require(owner() == _msgSender(), "Ownable: caller is not the owner");
        _;
    }

    /**
     * @dev Leaves the contract without owner. It will not be possible to call
     * `onlyOwner` functions anymore. Can only be called by the current owner.
     *
     * NOTE: Renouncing ownership will leave the contract without an owner,
     * thereby removing any functionality that is only available to the owner.
     */
    function renounceOwnership() public virtual onlyOwner {
        _setOwner(address(0));
    }

    /**
     * @dev Transfers ownership of the contract to a new account (`newOwner`).
     * Can only be called by the current owner.
     */
    function transferOwnership(address newOwner) public virtual onlyOwner {
        require(newOwner != address(0), "Ownable: new owner is the zero address");
        _setOwner(newOwner);
    }

    function _setOwner(address newOwner) private {
        address oldOwner = _owner;
        _owner = newOwner;
        emit OwnershipTransferred(oldOwner, newOwner);
    }
}

// File: contracts/chainpolitics_staking.sol


pragma solidity ^0.8.0;



interface IERC20 {
    function transfer(address recipient, uint256 amount) external returns (bool);
    function transferFrom(address sender, address recipient, uint256 amount) external returns (bool);
    function balanceOf(address account) external view returns (uint256);
}

contract VotingContract is Ownable, ReentrancyGuard {
    IERC20 public token;
    uint256[2] public sideTokenCount;
    uint256[2] public sideVoteCount;
    uint8 public winningSide = 0;
    uint256 public minVote = 0;
    bool public voteLocked = false;

    event UserVoted(address user, uint256 amount, uint8 side);
    event UserAddedMoreTokens(address user, uint256 amount);
    event UserWithdrew(address user, uint256 withdrawAmount, uint256 rewardAmount);

    struct Vote {
        uint256 amount;
        uint8 side;
        bool hasWithdrawn;
    }

    mapping(address => Vote) public votes;

    constructor() {
        
    }

    function setToken(address _token, uint256 _minVote) external onlyOwner {
        token = IERC20(_token);
        minVote = _minVote;
    }

    function setVotingLocked(bool _locked) external onlyOwner {
        voteLocked = _locked;
    }

    function vote(uint8 _side, uint256 _amount) external nonReentrant {
        require(!voteLocked, "Voting is locked");
        require(_side == 1 || _side == 2, "Invalid side");
        require(_amount > 0, "Amount must be greater than 0");
        require(_amount >= minVote, "Amount must be at least the minVote amount");
        require(token.transferFrom(msg.sender, address(this), _amount), "Transfer failed");

        Vote storage userVote = votes[msg.sender];
        require(userVote.side == 0 || userVote.side == _side, "Cannot change side");

        if(userVote.side > 0) {
            emit UserAddedMoreTokens(msg.sender, _amount);
        } else {
            sideVoteCount[_side - 1]++;
            emit UserVoted(msg.sender, _amount, _side);
        }
        
        userVote.amount += _amount;
        userVote.side = _side;
        sideTokenCount[_side - 1] += _amount;
    }

    function declareWinner(uint8 _winningSide) external onlyOwner {
        require(_winningSide == 1 || _winningSide == 2, "Invalid side");
        winningSide = _winningSide;
        voteLocked = true;
    }

    function getUserPrizePercentage(address _user) public view returns (uint256) {
        return (votes[_user].amount * 10000) / sideTokenCount[votes[_user].side - 1];
    }

    function calculateUserPrize(address _user) public view returns (uint256) {
        uint256 prizePercentage = getUserPrizePercentage(_user);
        uint256 totalPrize = address(this).balance;
        return (totalPrize * prizePercentage) / 10000;
    }

    function withdraw() external nonReentrant {
        require(winningSide != 0, "Winner not declared yet");
        Vote storage userVote = votes[msg.sender];
        require(userVote.amount > 0, "No tokens to withdraw");
        require(!userVote.hasWithdrawn, "Already withdrawn");

        uint256 prize = 0;
        if (userVote.side == winningSide) {
            prize = calculateUserPrize(msg.sender);
        }

        userVote.hasWithdrawn = true;
        require(token.transfer(msg.sender, userVote.amount), "Token transfer failed");
        if (prize > 0) {
            payable(msg.sender).transfer(prize);
        }
        userVote.amount = 0;

        emit UserWithdrew(msg.sender, userVote.amount, prize);
    }

    function rescueEther() external onlyOwner {
        uint256 ethBalance=address(this).balance;
        if(ethBalance>0){
            payable(owner()).transfer(ethBalance);
        }
    }

    function rescueTokens() external onlyOwner {
        uint256 tokenBalance = token.balanceOf(address(this));
        if (tokenBalance > 0) {
            require(token.transfer(owner(), tokenBalance), "Token transfer failed");
        }
    }

    // Fallback function to accept Ether deposits
    receive() external payable {}
}