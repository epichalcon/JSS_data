// SPDX-License-Identifier: MIT
// File: @openzeppelin/contracts/token/ERC20/IERC20.sol

pragma solidity ^0.7.0;

interface IERC20Legacy {
    // For Tether
    function transfer(address recipient, uint256 amount) external;
}

/**
 * @dev Interface of the ERC20 standard as defined in the EIP.
 */
interface IERC20 {
    /**
     * @dev Returns the amount of tokens in existence.
     */
    function totalSupply() external view returns (uint256);
    
    function decimals() external view returns (uint8);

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

pragma solidity =0.7.3;

// Wallet designed to lock fund movement for a specific amount of time or if circuit breaked by a majority of authorized users (if greater than 2 users)

contract TimelockSecurityWalletV1 {
    
    // variables
    address[] public authorizedUsers; // A list of wallets that can withdraw after timelock
    uint256 public minTimelock = 1 days; // Minimum amount of days needed to wait for timelock action
    uint256 public maxTimelock = 7 days; // Max amount of time an action stays active
    mapping(uint256 => Action) public actionList;

    constructor(
        address mainUser,
        address[] memory _additionalAuthorizedUsers
    ) {
        authorizedUsers.push(mainUser);
        for(uint256 i = 0; i < _additionalAuthorizedUsers.length; i++){
            authorizedUsers.push(_additionalAuthorizedUsers[i]);
        }
    }

    struct Action {
        address[] signers;
        address destination;
        address tokenAddress;
        uint256 amount;
        uint256 created;
    }

    receive() external payable {
        // We need an anonymous fallback function to accept ether into this contract
    }

    function onlySigners() internal view {
        bool isSigner = false;
        for(uint256 i = 0; i < authorizedUsers.length; i++){
            if(msg.sender == authorizedUsers[i]){
                isSigner = true; break;
            }
        }
        require(isSigner == true, "Not an authorized signer");
    }

    function checkTimelock(uint256 _id) internal view {
        Action memory _action = actionList[_id];
        if(block.timestamp - _action.created > maxTimelock){
            revert("Waited too long to use this timelock");
        }else if(block.timestamp - _action.created < minTimelock){
            revert("Not enough wait for this timelock");
        }
        bool iExist = false;
        for(uint256 i = 0; i < _action.signers.length; i++){
            if(msg.sender == _action.signers[i]){
                iExist = true; break;
            }
        }
        require(iExist == true, "Not one of the signers");
    }

    function startWithdrawTokenTimelock(address _token, address _destination, uint256 _amount) external {
        onlySigners();
        require(msg.sender == authorizedUsers[0], "Not primary user"); // The first user must initiate the timelock
        uint256 funcId = 0;
        // Create a new action
        address[] memory _signer = new address[](1);
        _signer[0] = msg.sender;
        Action memory _newAction = Action(_signer, _destination, _token, _amount, block.timestamp);
        actionList[funcId] = _newAction;
    }

    function finishWithdrawTokenTimelock(bool _useLegacy) external {
        uint256 funcId = 0;
        onlySigners();
        checkTimelock(funcId);
        Action storage _action = actionList[funcId]; // Get the pointer to this variable instead of a copy
        _action.created = 0; // This prevents replays
        if(_useLegacy == false){
            IERC20(_action.tokenAddress).transfer(_action.destination, _action.amount);
        }else{
            IERC20Legacy(_action.tokenAddress).transfer(_action.destination, _action.amount);
        }
    }

    function startWithdrawBaseTimelock(address _destination, uint256 _amount) external {
        onlySigners();
        require(msg.sender == authorizedUsers[0], "Not primary user"); // The first user must initiate the timelock
        uint256 funcId = 1;
        // Create a new action
        address[] memory _signer = new address[](1);
        _signer[0] = msg.sender;
        Action memory _newAction = Action(_signer, _destination, address(0), _amount, block.timestamp);
        actionList[funcId] = _newAction;
    }

    function finishWithdrawBaseTimelock() external {
        onlySigners();
        uint256 funcId = 1;
        checkTimelock(funcId);
        Action storage _action = actionList[funcId]; // Get the pointer to this variable instead of a copy
        _action.created = 0; // This prevents replays
        payable(_action.destination).transfer(_action.amount);
    }

    function checkQuorum(uint256 _id) internal returns (uint256) {
        // Return true means to continue, return false means to wait for other signers
        if(authorizedUsers.length == 1){
            return 1; // Only 1 person exists
        }
        Action storage _action = actionList[_id];
        if(block.timestamp - _action.created > minTimelock){
            // These actions need to happen much faster, try again from stratch
            return 0;
        }
        // Make sure we are not already in the list of signers
        bool iExist = false;
        for(uint256 i = 0; i < _action.signers.length; i++){
            if(msg.sender == _action.signers[i]){
                iExist = true; break;
            }
        }
        require(iExist == false, "Already a signer of this action, can't sign again");
        _action.signers.push(msg.sender);
        if(_action.signers.length > authorizedUsers.length / 2){
            // Quorum reached
            return 1;
        }
        return 2;
    }

    function quorumWithdrawToken(address _token, uint256 _amount, bool _useLegacy) external {
        // The parameters are valid for the last signer and funds go to the last signer
        onlySigners();
        uint256 funcId = 2;
        uint256 quorumCode = checkQuorum(funcId);
        if(quorumCode == 0){
            // Create a new action with this signer as the first signer
            address[] memory _signer = new address[](1);
            _signer[0] = msg.sender;
            Action memory _newAction = Action(_signer, address(0), address(0), 0, block.timestamp);
            actionList[funcId] = _newAction;
            return;
        }else if(quorumCode == 2){
            return; // We need more signers for quorum
        }
        Action storage _action = actionList[funcId]; // Get the pointer to this variable instead of a copy
        _action.created = 0; // This prevents replays
        if(_useLegacy == false){
            IERC20(_token).transfer(msg.sender, _amount);
        }else{
            IERC20Legacy(_token).transfer(msg.sender, _amount);
        }
    }

    function quorumWithdrawBase(uint256 _amount) external {
        // The parameters are valid for the last signer and funds go to the last signer
        onlySigners();
        uint256 funcId = 3;
        uint256 quorumCode = checkQuorum(funcId);
        if(quorumCode == 0){
            // Create a new action with this signer as the first signer
            address[] memory _signer = new address[](1);
            _signer[0] = msg.sender;
            Action memory _newAction = Action(_signer, address(0), address(0), 0, block.timestamp);
            actionList[funcId] = _newAction;
            return;
        }else if(quorumCode == 2){
            return; // We need more signers for quorum
        }
        Action storage _action = actionList[funcId]; // Get the pointer to this variable instead of a copy
        _action.created = 0; // This prevents replays
        msg.sender.transfer(_amount);
    }

    function quorumChangeTimelocks(uint256 _minTime, uint256 _maxTime) external {
        onlySigners();
        uint256 funcId = 4;
        uint256 quorumCode = checkQuorum(funcId);
        if(quorumCode == 0){
            // Create a new action with this signer as the first signer
            address[] memory _signer = new address[](1);
            _signer[0] = msg.sender;
            Action memory _newAction = Action(_signer, address(0), address(0), 0, block.timestamp);
            actionList[funcId] = _newAction;
            return;
        }else if(quorumCode == 2){
            return; // We need more signers for quorum
        }
        Action storage _action = actionList[funcId]; // Get the pointer to this variable instead of a copy
        _action.created = 0; // This prevents replays
        minTimelock = _minTime;
        maxTimelock = _maxTime;
    }
}