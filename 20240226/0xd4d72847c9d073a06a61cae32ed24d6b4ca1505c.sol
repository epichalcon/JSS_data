// SPDX-License-Identifier: MIT

pragma solidity 0.8.17;

interface IERC20 {
    /**
     * @dev Returns the amount of tokens in existence.
     */
    function totalSupply() external view returns (uint256);

    /**
     * @dev Returns the amount of tokens owned by `account`.
     */
    function balanceOf(address account) external view returns (uint256);

    /**
     * @dev Moves `amount` tokens from the caller's account to `recipient`.
     *
     * Returns a boolean value indicating whether the operation succeeded.
     *
     * Emits a {Transfer} event.
     */
    function transfer(address recipient, uint256 amount) external returns (bool);

    /**
     * @dev Returns the remaining number of tokens that `spender` will be
     * allowed to spend on behalf of `owner` through {transferFrom}. This is
     * zero by default.
     *
     * This value changes when {approve} or {transferFrom} are called.
     */
    function allowance(address owner, address spender) external view returns (uint256);

    /**
     * @dev Sets `amount` as the allowance of `spender` over the caller's tokens.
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
    function approve(address spender, uint256 amount) external returns (bool);

    /**
     * @dev Moves `amount` tokens from `sender` to `recipient` using the
     * allowance mechanism. `amount` is then deducted from the caller's
     * allowance.
     *
     * Returns a boolean value indicating whether the operation succeeded.
     *
     * Emits a {Transfer} event.
     */
    function transferFrom(address sender, address recipient, uint256 amount) external returns (bool);

    /**
     * @dev Returns the decimals places of the token.
     */
    function decimals() external view returns (uint8);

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
}

contract VRVesting {

    uint[12] public lockedDateList = [
        1709366400, // UTC 2024-03-02 08:00:00 AM
        1712044800, // UTC 2024-04-02 08:00:00 AM
        1714636800, // UTC 2024-05-02 08:00:00 AM
        1717315200, // UTC 2024-06-02 08:00:00 AM
        1719907200, // UTC 2024-07-02 08:00:00 AM
        1722585600, // UTC 2024-08-02 08:00:00 AM
        1725264000, // UTC 2024-09-02 08:00:00 AM
        1727856000, // UTC 2024-10-02 08:00:00 AM
        1730534400, // UTC 2024-11-02 08:00:00 AM
        1733126400, // UTC 2024-12-02 08:00:00 AM
        1735804800, // UTC 2025-01-02 08:00:00 AM
        1738483200  // UTC 2025-02-02 08:00:00 AM
    ];

    address public tokenAddress = 0x7d5121505149065b562C789A0145eD750e6E8cdD;

    address public unlockAddress = 0xC4df3507B91dEbc8ab355825BB75528ee46880c2;

    uint256 public totalAmount;

    uint256 public unlockedAmount;

    uint256 public monthUnlockAmount;

    uint256 public lastUnlockTime;

    uint256 public maxUnlockTimes = 12;

    event MonthUnlock(address indexed mananger, uint256 day, uint256 amount);

    bool internal locked = false;

    modifier unlockCheck() {
        require(!locked);
        locked = true;
        if(unlockedAmount == 0) {
            require(
                balanceOf() >= totalAmount,
                "The project party is requested to transfer enough tokens to start the lock up contract"
            );
        }
        require(msg.sender == unlockAddress, "You do not have permission to unlock");
        _;
        locked = false;
    }

    constructor() {
        totalAmount = (10 ** IERC20(tokenAddress).decimals()) * 25_000_000;   // total 25 million
        monthUnlockAmount = totalAmount / 12;                                 // Unlock 12% every month
    }

    function blockTimestamp() public view returns(uint256) {
        return block.timestamp;
    }

    function getUnlockedTimes() public view returns(uint256) {
        uint256 t;
        for(uint i = 0; i < lockedDateList.length; i++) {
            if(blockTimestamp() >= lockedDateList[i]) {
                t++;
            }
        }
        return t;
    }

    function balanceOf() public view returns(uint256) {
        return IERC20(tokenAddress).balanceOf(address(this));
    }

    function _safeTransfer(uint256 unlockToken) private {
        require(balanceOf() >= unlockToken, "Insufficient available balance for transfer");
        IERC20(tokenAddress).transfer(unlockAddress, unlockToken);
    }

    function viewMonthUnlock() public view returns(uint) {
        uint256 unlockTime = getUnlockedTimes();
        uint256 unlockToken;
        if(unlockTime >= maxUnlockTimes) {
            unlockToken = balanceOf();
        } else {
            uint256 allowUnlockCount = unlockTime - lastUnlockTime;
            if(allowUnlockCount > 0) {
                unlockToken = monthUnlockAmount * allowUnlockCount;
            }
        }
        return unlockToken;
    }

    function monthUnlock() public unlockCheck {
        require(balanceOf() > 0, "There is no balance to unlock and withdraw");
        uint256 unlockTime = getUnlockedTimes();
        uint256 unlockToken;
        if(unlockTime >= maxUnlockTimes) {
            unlockToken = balanceOf();
            lastUnlockTime = maxUnlockTimes;
        } else {
            uint256 allowUnlockCount = unlockTime - lastUnlockTime;
            require(allowUnlockCount > 0, "No current extractable times");
            lastUnlockTime = unlockTime;
            unlockToken = monthUnlockAmount * allowUnlockCount;
        }
        unlockedAmount = unlockedAmount + unlockToken;
        _safeTransfer(unlockToken);
        emit MonthUnlock(unlockAddress, unlockTime, unlockToken);
    }
}