// SPDX-License-Identifier: MIT
pragma solidity 0.8.24;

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

interface ITellorFlex {
    function depositStake(uint256 _amount) external;

    function requestStakingWithdraw(uint256 _amount) external;

    function submitValue(bytes32 _queryId, bytes calldata _value, uint256 _nonce, bytes calldata _queryData) external;

    function withdrawStake() external;
}

contract TellorManager {

    address public TELLOR_ADDRESS;
    address public TELLOR_FLEX_ADDRESS;
    address payable public owner;

    modifier onlyOwner() {
        require(msg.sender == owner, "This is not owner.");
        _;
    }

    constructor(address _tellor, address _tellorFlex) {
        require(_tellor != address(0), 'TellorMaster address can not be zero.');

        TELLOR_ADDRESS = _tellor;
        TELLOR_FLEX_ADDRESS = _tellorFlex;
        owner = payable(msg.sender);
    }

    function updateOwner(address _owner) external onlyOwner {
        owner = payable(_owner);
    }

    function approveTellor(uint256 _amount) external onlyOwner {
        IERC20(TELLOR_ADDRESS).approve(TELLOR_FLEX_ADDRESS, _amount);
    }

    function depositStake(uint256 _amount) external onlyOwner {
        ITellorFlex(TELLOR_FLEX_ADDRESS).depositStake(_amount);
    }

    function requestStakingWithdraw(uint256 _amount) external onlyOwner {
        ITellorFlex(TELLOR_FLEX_ADDRESS).requestStakingWithdraw(_amount);
    }

    function submitValue(bytes32 _queryId, bytes calldata _value, uint256 _nonce, bytes calldata _queryData) external onlyOwner {
        ITellorFlex(TELLOR_FLEX_ADDRESS).submitValue(_queryId, _value, _nonce, _queryData);
    }

    function withdrawStake() external onlyOwner {
        ITellorFlex(TELLOR_FLEX_ADDRESS).withdrawStake();
    }

    function withdraw(address _to, uint256 _amount) external onlyOwner {
        IERC20 tellor = IERC20(TELLOR_ADDRESS);
        tellor.transfer(_to, _amount);
    }

}