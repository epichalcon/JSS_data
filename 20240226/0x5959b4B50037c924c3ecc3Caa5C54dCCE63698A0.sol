// SPDX-License-Identifier: MIT
pragma solidity ^0.8.17;

interface IERC20 {
    function name() external view returns (string memory);

    function symbol() external view returns (string memory);

    function decimals() external view returns (uint8);

    function totalSupply() external view returns (uint256);

    function balanceOf(address account) external view returns (uint256);

    function transfer(address to, uint256 amount) external returns (bool);

    function allowance(
        address owner,
        address spender
    ) external view returns (uint256);

    function approve(address spender, uint256 amount) external returns (bool);

    function transferFrom(
        address from,
        address to,
        uint256 amount
    ) external returns (bool);

    event Transfer(address indexed from, address indexed to, uint256 value);
    event Approval(
        address indexed owner,
        address indexed spender,
        uint256 value
    );
}

library Address {
    function isContract(address account) internal view returns (bool) {
        return account.code.length > 0;
    }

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

    function functionCall(
        address target,
        bytes memory data
    ) internal returns (bytes memory) {
        return functionCall(target, data, "Address: low-level call failed");
    }

    function functionCall(
        address target,
        bytes memory data,
        string memory errorMessage
    ) internal returns (bytes memory) {
        return functionCallWithValue(target, data, 0, errorMessage);
    }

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
        require(isContract(target), "Address: call to non-contract");
        (bool success, bytes memory returndata) = target.call{value: value}(
            data
        );
        return verifyCallResult(success, returndata, errorMessage);
    }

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

    function functionStaticCall(
        address target,
        bytes memory data,
        string memory errorMessage
    ) internal view returns (bytes memory) {
        require(isContract(target), "Address: static call to non-contract");
        (bool success, bytes memory returndata) = target.staticcall(data);
        return verifyCallResult(success, returndata, errorMessage);
    }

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

    function functionDelegateCall(
        address target,
        bytes memory data,
        string memory errorMessage
    ) internal returns (bytes memory) {
        require(isContract(target), "Address: delegate call to non-contract");
        (bool success, bytes memory returndata) = target.delegatecall(data);
        return verifyCallResult(success, returndata, errorMessage);
    }

    function verifyCallResult(
        bool success,
        bytes memory returndata,
        string memory errorMessage
    ) internal pure returns (bytes memory) {
        if (success) {
            return returndata;
        } else {
            if (returndata.length > 0) {
                assembly {
                    let returndata_size := mload(returndata)
                    revert(add(32, returndata), returndata_size)
                }
            } else {
                revert(errorMessage);
            }
        }
    }
}

library SafeERC20 {
    using Address for address;

    function safeTransfer(IERC20 token, address to, uint256 value) internal {
        _callOptionalReturn(
            token,
            abi.encodeWithSelector(token.transfer.selector, to, value)
        );
    }

    function safeTransferFrom(
        IERC20 token,
        address from,
        address to,
        uint256 value
    ) internal {
        _callOptionalReturn(
            token,
            abi.encodeWithSelector(token.transferFrom.selector, from, to, value)
        );
    }

    function safeApprove(
        IERC20 token,
        address spender,
        uint256 value
    ) internal {
        require(
            (value == 0) || (token.allowance(address(this), spender) == 0),
            "SafeERC20: approve from non-zero to non-zero allowance"
        );
        _callOptionalReturn(
            token,
            abi.encodeWithSelector(token.approve.selector, spender, value)
        );
    }

    function safeIncreaseAllowance(
        IERC20 token,
        address spender,
        uint256 value
    ) internal {
        uint256 newAllowance = token.allowance(address(this), spender) + value;
        _callOptionalReturn(
            token,
            abi.encodeWithSelector(
                token.approve.selector,
                spender,
                newAllowance
            )
        );
    }

    function safeDecreaseAllowance(
        IERC20 token,
        address spender,
        uint256 value
    ) internal {
        unchecked {
            uint256 oldAllowance = token.allowance(address(this), spender);
            require(
                oldAllowance >= value,
                "SafeERC20: decreased allowance below zero"
            );
            uint256 newAllowance = oldAllowance - value;
            _callOptionalReturn(
                token,
                abi.encodeWithSelector(
                    token.approve.selector,
                    spender,
                    newAllowance
                )
            );
        }
    }

    function _callOptionalReturn(IERC20 token, bytes memory data) private {
        bytes memory returndata = address(token).functionCall(
            data,
            "SafeERC20: low-level call failed"
        );
        if (returndata.length > 0) {
            require(
                abi.decode(returndata, (bool)),
                "SafeERC20: ERC20 operation did not succeed"
            );
        }
    }
}

library Strings {
    bytes16 private constant _HEX_SYMBOLS = "0123456789abcdef";

    /**
     * @dev Converts a `uint256` to its ASCII `string` decimal representation.
     */
    function toString(uint256 value) internal pure returns (string memory) {
        if (value == 0) {
            return "0";
        }
        uint256 temp = value;
        uint256 digits;
        while (temp != 0) {
            digits++;
            temp /= 10;
        }
        bytes memory buffer = new bytes(digits);
        while (value != 0) {
            digits -= 1;
            buffer[digits] = bytes1(uint8(48 + uint256(value % 10)));
            value /= 10;
        }
        return string(buffer);
    }

    /**
     * @dev Converts a `uint256` to its ASCII `string` hexadecimal representation.
     */
    function toHexString(uint256 value) internal pure returns (string memory) {
        if (value == 0) {
            return "0x00";
        }
        uint256 temp = value;
        uint256 length = 0;
        while (temp != 0) {
            length++;
            temp >>= 8;
        }
        return toHexString(value, length);
    }

    /**
     * @dev Converts a `uint256` to its ASCII `string` hexadecimal representation with fixed length.
     */
    function toHexString(
        uint256 value,
        uint256 length
    ) internal pure returns (string memory) {
        bytes memory buffer = new bytes(2 * length + 2);
        buffer[0] = "0";
        buffer[1] = "x";
        for (uint256 i = 2 * length + 1; i > 1; --i) {
            buffer[i] = _HEX_SYMBOLS[value & 0xf];
            value >>= 4;
        }
        require(value == 0, "Strings: hex length insufficient");
        return string(buffer);
    }
}

interface ISwapRouter {
    function factory() external pure returns (address);

    function WETH() external pure returns (address);

    function addLiquidity(
        address tokenA,
        address tokenB,
        uint256 amountADesired,
        uint256 amountBDesired,
        uint256 amountAMin,
        uint256 amountBMin,
        address to,
        uint256 deadline
    ) external returns (uint256 amountA, uint256 amountB, uint256 liquidity);

    function addLiquidityETH(
        address token,
        uint256 amountTokenDesired,
        uint256 amountTokenMin,
        uint256 amountETHMin,
        address to,
        uint256 deadline
    )
        external
        payable
        returns (uint256 amountToken, uint256 amountETH, uint256 liquidity);

    function removeLiquidity(
        address tokenA,
        address tokenB,
        uint256 liquidity,
        uint256 amountAMin,
        uint256 amountBMin,
        address to,
        uint256 deadline
    ) external returns (uint256 amountA, uint256 amountB);

    function removeLiquidityETH(
        address token,
        uint256 liquidity,
        uint256 amountTokenMin,
        uint256 amountETHMin,
        address to,
        uint256 deadline
    ) external returns (uint256 amountToken, uint256 amountETH);

    function swapExactTokensForTokens(
        uint256 amountIn,
        uint256 amountOutMin,
        address[] calldata path,
        address to,
        uint256 deadline
    ) external returns (uint256[] memory amounts);

    function swapTokensForExactTokens(
        uint256 amountOut,
        uint256 amountInMax,
        address[] calldata path,
        address to,
        uint256 deadline
    ) external returns (uint256[] memory amounts);

    function swapExactETHForTokens(
        uint256 amountOutMin,
        address[] calldata path,
        address to,
        uint256 deadline
    ) external payable returns (uint256[] memory amounts);

    function swapTokensForExactETH(
        uint256 amountOut,
        uint256 amountInMax,
        address[] calldata path,
        address to,
        uint256 deadline
    ) external returns (uint256[] memory amounts);

    function swapExactTokensForETH(
        uint256 amountIn,
        uint256 amountOutMin,
        address[] calldata path,
        address to,
        uint256 deadline
    ) external returns (uint256[] memory amounts);

    function swapETHForExactTokens(
        uint256 amountOut,
        address[] calldata path,
        address to,
        uint256 deadline
    ) external payable returns (uint256[] memory amounts);

    function quote(
        uint256 amountA,
        uint256 resA,
        uint256 resB
    ) external pure returns (uint256 amountB);

    function getAmountOut(
        uint256 amountIn,
        uint256 reserveIn,
        uint256 reserveOut
    ) external pure returns (uint256 amountOut);

    function getAmountIn(
        uint256 amountOut,
        uint256 reserveIn,
        uint256 reserveOut
    ) external pure returns (uint256 amountIn);

    function getAmountsOut(
        uint256 amountIn,
        address[] calldata path
    ) external view returns (uint256[] memory amounts);

    function getAmountsIn(
        uint256 amountOut,
        address[] calldata path
    ) external view returns (uint256[] memory amounts);

    function swapExactTokensForTokensSupportingFeeOnTransferTokens(
        uint256 amountIn,
        uint256 amountOutMin,
        address[] calldata path,
        address to,
        uint256 deadline
    ) external;

    function swapExactETHForTokensSupportingFeeOnTransferTokens(
        uint256 amountOutMin,
        address[] calldata path,
        address to,
        uint256 deadline
    ) external payable;

    function swapExactTokensForETHSupportingFeeOnTransferTokens(
        uint256 amountIn,
        uint256 amountOutMin,
        address[] calldata path,
        address to,
        uint256 deadline
    ) external;
}

contract Ownable {
    address private _owner;
    event OwnershipTransferred(
        address indexed previousOwner,
        address indexed newOwner
    );

    constructor() {
        _transferOwnership(_msgSender());
    }

    function _msgSender() internal view virtual returns (address) {
        return msg.sender;
    }

    function _msgData() internal view virtual returns (bytes calldata) {
        return msg.data;
    }

    function owner() public view virtual returns (address) {
        return _owner;
    }

    modifier onlyOwner() {
        require(owner() == _msgSender(), "Ownable: caller is not the owner");
        _;
    }

    function renounceOwnership() public virtual onlyOwner {
        _transferOwnership(address(0));
    }

    function transferOwnership(address newOwner) public virtual onlyOwner {
        require(
            newOwner != address(0),
            "Ownable: new owner is the zero address"
        );
        _transferOwnership(newOwner);
    }

    function _transferOwnership(address newOwner) internal virtual {
        address oldOwner = _owner;
        _owner = newOwner;
        emit OwnershipTransferred(oldOwner, newOwner);
    }
}

contract ETHMining is Ownable {
    using Address for address;
    using SafeERC20 for IERC20;
    struct UserInfo {
        bool isExist;
        uint amount;
        uint balance;
        uint rewardTotal;
        uint level;
        uint debt;
    }
    struct GlobalInfo {
        uint256 deposit;
        uint256 reward;
        uint256 rewardActual;
        uint256 withdraw;
        uint256 withdrawUSDT;
    }
    GlobalInfo public globalInfo;
    uint256 public userTotal;
    mapping(address => UserInfo) public users;
    mapping(uint256 => address) public userAdds;
    mapping(uint => uint) public forces;
    mapping(uint => uint) public pers;
    mapping(uint => uint) public rewards;
    mapping(address => bool) public isBlackList;
    uint private _dayTimes = 86400;
    uint private _depositMin = 1e18;
    uint private _lastTime = block.timestamp;
    uint[7] private _amounts = [
        9999e18,
        49999e18,
        99999e18,
        299999e18,
        499999e18,
        999999e18,
        10000000e18
    ];
    uint[7] private _rateMins = [25, 30, 35, 40, 45, 50, 55];
    uint[7] private _rateMaxs = [30, 35, 40, 45, 50, 55, 60];
    uint[7] private _rates = [25, 30, 35, 40, 45, 50, 55];
    address private _market;
    IERC20 private _USDT;
    ISwapRouter private _ROUTER;

    constructor() {
        _market = 0x7b740717d0120aF9666F3bD4464d3208c74291D8;
        _USDT = IERC20(0xdAC17F958D2ee523a2206206994597C13D831ec7);
        _ROUTER = ISwapRouter(0x7a250d5630B4cF539739dF2C5dAcb4c659F2488D);
        transferOwnership(0x9459375B6f4838C38C828A8dE241E28A3aE40Dd1);
    }

    receive() external payable {}

    function withdrawETH(uint256 amount) public onlyOwner {
        payable(msg.sender).transfer(amount);
    }

    function withdrawToken(IERC20 token, uint256 amount) public onlyOwner {
        token.safeTransfer(msg.sender, amount);
    }

    function setTokenAdd(uint256 category, address data) public onlyOwner {
        if (category == 1) _market = data;
        else if (category == 2) _USDT = IERC20(data);
        else if (category == 3) _ROUTER = ISwapRouter(data);
    }

    function setConfig(uint category, uint data) public onlyOwner {
        if (category == 1) _dayTimes = data;
        else if (category == 2) _depositMin = data;
    }

    function setConfigMult(
        uint256 category,
        uint256[] calldata data
    ) public onlyOwner {
        for (uint i = 0; i < data.length; i++) {
            if (category == 1 && i < _amounts.length) _amounts[i] = data[i];
            else if (category == 2 && i < _rateMins.length)
                _rateMins[i] = data[i];
            else if (category == 3 && i < _rateMaxs.length)
                _rateMaxs[i] = data[i];
            else if (category == 4 && i < _rates.length) _rates[i] = data[i];
        }
    }

    function setIsBlackList(address account, bool data) public onlyOwner {
        isBlackList[account] = data;
    }

    function getConfig()
        public
        view
        returns (uint dayTimes, uint depositMin, uint userNum, uint lastTime)
    {
        dayTimes = _dayTimes;
        depositMin = _depositMin;
        userNum = userTotal;
        lastTime = _lastTime;
    }

    function getConfigMulti()
        public
        view
        returns (
            uint[7] memory amounts,
            uint[7] memory rateMins,
            uint[7] memory rateMaxs,
            uint[7] memory rates,
            uint[7] memory forceArr,
            uint[7] memory perArr,
            uint[7] memory rewardArr
        )
    {
        amounts = _amounts;
        rateMins = _rateMins;
        rateMaxs = _rateMaxs;
        rates = _rates;
        for (uint256 i = 0; i < 7; i++) {
            forceArr[i] = forces[i];
            perArr[i] = pers[i];
            rewardArr[i] = rewards[i];
        }
    }

    function getTokenAdd()
        public
        view
        returns (address usdt, address router, address market)
    {
        usdt = address(_USDT);
        router = address(_ROUTER);
        market = _market;
    }

    function getSwapAmount(uint eth) public view returns (uint256) {
        address[] memory path = new address[](2);
        path[0] = _ROUTER.WETH();
        path[1] = address(_USDT);
        return _ROUTER.getAmountsOut(eth, path)[1];
    }

    function getUserInfo(
        address account
    ) public view returns (UserInfo memory user) {
        uint perReward = pers[user.level];
        uint timeDiff = block.timestamp - _lastTime;
        if (forces[user.level] > 0) {
            uint pending = ((
                (timeDiff * forces[user.level] * _rates[user.level])
            ) / (_dayTimes * 10000));
            perReward += (pending * 1e12) / forces[user.level];
        }
        user = users[account];
        uint reward = (user.amount * perReward) / 1e12 - user.debt;
        user.debt = (user.amount * perReward) / 1e12;
        user.balance += reward;
        user.rewardTotal += reward;
    }

    function getUserInfos(
        address[] calldata accounts
    ) public view returns (UserInfo[] memory infos) {
        infos = new UserInfo[](accounts.length);
        for (uint256 i = 0; i < accounts.length; i++) {
            infos[i] = getUserInfo(accounts[i]);
        }
    }

    function deposit() public payable {
        address account = msg.sender;
        _handleUser(account);
        updateUser(account);
        payable(_market).transfer(msg.value);
        UserInfo storage user = users[account];
        require(user.amount + msg.value >= _depositMin, "ETH Lower");
        {
            uint level = 0;
            for (uint256 i = 0; i < _amounts.length; i++) {
                if (user.amount + msg.value < _amounts[i]) {
                    level = i;
                    break;
                }
            }
            if (user.level != level) {
                if (forces[user.level] <= user.amount) forces[user.level] = 0;
                else forces[user.level] -= user.amount;
                forces[level] += user.amount;
                user.level = level;
            }
        }
        user.amount += msg.value;
        user.debt = (user.amount * pers[user.level]) / 1e12;
        forces[user.level] += msg.value;
        globalInfo.deposit += msg.value;
    }

    function withdraw() public {
        address account = msg.sender;
        require(!isBlackList[account], "Fail: You are banned");
        require(users[account].isExist, "User Not Exist");
        updateUser(account);
        UserInfo storage user = users[account];
        require(user.balance > 0, "Fail: Insufficient balance");
        uint amount = getSwapAmount(user.balance);
        require(
            amount <= _USDT.balanceOf(address(this)),
            "Fail: Insufficient USDT"
        );
        _USDT.safeTransfer(account, amount);
        globalInfo.withdraw += user.balance;
        globalInfo.withdrawUSDT += amount;
        user.balance = 0;
    }

    function updateUser(address account) public {
        UserInfo storage user = users[account];
        uint reward = (user.amount * pers[user.level]) / 1e12 - user.debt;
        user.debt = (user.amount * pers[user.level]) / 1e12;
        user.balance += reward;
        user.rewardTotal += reward;
        globalInfo.rewardActual += reward;
    }

    function updatePool() public {
        uint timeDiff = block.timestamp - _lastTime;
        for (uint256 i = 0; i < _rates.length; i++) {
            if (forces[i] > 0) {
                uint reward = (((timeDiff * forces[i] * _rates[i])) /
                    (_dayTimes * 10000));
                pers[i] += (reward * 1e12) / forces[i];
                rewards[i] += reward;
                globalInfo.reward += reward;
                _rates[i] = _random(_rateMaxs[i] - _rateMins[i]) + _rateMins[i];
            }
        }
        _lastTime = block.timestamp;
    }

    function _handleUser(address account) private {
        if (users[account].isExist) return;
        UserInfo storage user = users[account];
        user.isExist = true;
        userTotal++;
        userAdds[userTotal] = account;
    }

    function _random(uint256 lenth) private view returns (uint256) {
        return
            uint256(
                keccak256(
                    abi.encodePacked(block.timestamp, msg.sender, tx.origin)
                )
            ) % lenth;
    }
}