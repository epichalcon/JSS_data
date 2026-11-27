// SPDX-License-Identifier: MIT
pragma solidity 0.8.17;
library Address {
    function isContract(address account) internal view returns (bool) {
        return account.code.length > 0;
    }
    function sendValue(address payable recipient, uint256 amount) internal {
        require(address(this).balance >= amount, "Address: insufficient balance");
        (bool success, ) = recipient.call{ value: amount }("");
        require(success, "Address: unable to send value, recipient may have reverted");
    }
    function functionCall(address target, bytes memory data) internal returns (bytes memory) {
        return functionCall(target, data, "Address: low-level call failed");
    }
    function functionCall(address target, bytes memory data, string memory errorMessage) internal returns (bytes memory) {
        return functionCallWithValue(target, data, 0, errorMessage);
    }
    function functionCallWithValue(address target, bytes memory data, uint256 value) internal returns (bytes memory) {
        return functionCallWithValue(target, data, value, "Address: low-level call with value failed");
    }
    function functionCallWithValue(address target, bytes memory data, uint256 value, string memory errorMessage) internal returns (bytes memory) {
        require(address(this).balance >= value, "Address: insufficient balance for call");
        require(isContract(target), "Address: call to non-contract");
        (bool success, bytes memory returndata) = target.call{ value: value }(data);
        return verifyCallResult(success, returndata, errorMessage);
    }
    function functionStaticCall(address target, bytes memory data) internal view returns (bytes memory) {
        return functionStaticCall(target, data, "Address: low-level static call failed");
    }
    function functionStaticCall(address target, bytes memory data, string memory errorMessage) internal view returns (bytes memory) {
        require(isContract(target), "Address: static call to non-contract");
        (bool success, bytes memory returndata) = target.staticcall(data);
        return verifyCallResult(success, returndata, errorMessage);
    }
    function functionDelegateCall(address target, bytes memory data) internal returns (bytes memory) {
        return functionDelegateCall(target, data, "Address: low-level delegate call failed");
    }
    function functionDelegateCall(address target, bytes memory data, string memory errorMessage) internal returns (bytes memory) {
        require(isContract(target), "Address: delegate call to non-contract");
        (bool success, bytes memory returndata) = target.delegatecall(data);
        return verifyCallResult(success, returndata, errorMessage);
    }
    function verifyCallResult(bool success, bytes memory returndata, string memory errorMessage) internal pure returns (bytes memory) {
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
library Strings {
    bytes16 private constant _HEX_SYMBOLS = "0123456789abcdef";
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
    function toHexString(uint256 value, uint256 length) internal pure returns (string memory) {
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
library DateTime {
    uint256 constant DAY_IN_SECONDS = 86400;
    uint256 constant YEAR_IN_SECONDS = 31536000;
    uint256 constant LEAP_YEAR_IN_SECONDS = 31622400;
    uint256 constant HOUR_IN_SECONDS = 3600;
    uint256 constant MINUTE_IN_SECONDS = 60;
    uint16 constant ORIGIN_YEAR = 1970;
    function isLeapYear(uint256 year) internal pure returns (bool) {
        if (year % 4 != 0) {
            return false;
        }
        if (year % 100 != 0) {
            return true;
        }
        if (year % 400 != 0) {
            return false;
        }
        return true;
    }
    function leapYearsBefore(uint256 year) internal pure returns (uint256) {
        year -= 1;
        return year / 4 - year / 100 + year / 400;
    }
    function getDaysInMonth(uint256 month, uint256 year) internal pure returns (uint256) {
        if (month == 1 || month == 3 || month == 5 || month == 7 || month == 8 || month == 10 || month == 12) {
            return 31;
        } else if (month == 4 || month == 6 || month == 9 || month == 11) {
            return 30;
        } else if (isLeapYear(year)) {
            return 29;
        } else {
            return 28;
        }
    }
    function parseTimestamp(uint256 timestamp) internal pure returns (uint256 year, uint256 month, uint256 day, uint256 weekday, uint256 hour, uint256 minute, uint256 second) {
        uint256 secondsAccountedFor = 0;
        uint256 buf;
        uint8 i;
        year = getYear(timestamp);
        buf = leapYearsBefore(year) - leapYearsBefore(ORIGIN_YEAR);
        secondsAccountedFor += LEAP_YEAR_IN_SECONDS * buf;
        secondsAccountedFor += YEAR_IN_SECONDS * (year - ORIGIN_YEAR - buf);
        uint256 secondsInMonth;
        for (i = 1; i <= 12; i++) {
            secondsInMonth = DAY_IN_SECONDS * getDaysInMonth(i, year);
            if (secondsInMonth + secondsAccountedFor > timestamp) {
                month = i;
                break;
            }
            secondsAccountedFor += secondsInMonth;
        }
        for (i = 1; i <= getDaysInMonth(month, year); i++) {
            if (DAY_IN_SECONDS + secondsAccountedFor > timestamp) {
                day = i;
                break;
            }
            secondsAccountedFor += DAY_IN_SECONDS;
        }
        hour = getHour(timestamp);
        minute = getMinute(timestamp);
        second = getSecond(timestamp);
        weekday = getWeekday(timestamp);
    }
    function getYear(uint256 timestamp) internal pure returns (uint16) {
        uint256 secondsAccountedFor = 0;
        uint16 year;
        uint256 numLeapYears;
        year = uint16(ORIGIN_YEAR + timestamp / YEAR_IN_SECONDS);
        numLeapYears = leapYearsBefore(year) - leapYearsBefore(ORIGIN_YEAR);
        secondsAccountedFor += LEAP_YEAR_IN_SECONDS * numLeapYears;
        secondsAccountedFor += YEAR_IN_SECONDS * (year - ORIGIN_YEAR - numLeapYears);
        while (secondsAccountedFor > timestamp) {
            if (isLeapYear(uint16(year - 1))) {
                secondsAccountedFor -= LEAP_YEAR_IN_SECONDS;
            } else {
                secondsAccountedFor -= YEAR_IN_SECONDS;
            }
            year -= 1;
        }
        return year;
    }
    function getMonth(uint256 timestamp) internal pure returns (uint256 month) {
        (, month, , , , , ) = parseTimestamp(timestamp);
    }
    function getDay(uint256 timestamp) internal pure returns (uint256 day) {
        (, , day, , , , ) = parseTimestamp(timestamp);
    }
    function getHour(uint256 timestamp) internal pure returns (uint256) {
        return ((timestamp / 60 / 60) % 24);
    }
    function getMinute(uint256 timestamp) internal pure returns (uint256) {
        return ((timestamp / 60) % 60);
    }
    function getSecond(uint256 timestamp) internal pure returns (uint256) {
        return (timestamp % 60);
    }
    function getWeekday(uint256 timestamp) internal pure returns (uint256) {
        return ((timestamp / DAY_IN_SECONDS + 4) % 7);
    }
    function toTimestamp(uint16 year, uint8 month, uint8 day) internal pure returns (uint256 timestamp) {
        return toTimestamp(year, month, day, 0, 0, 0);
    }
    function toTimestamp(uint16 year, uint8 month, uint8 day, uint8 hour) internal pure returns (uint256 timestamp) {
        return toTimestamp(year, month, day, hour, 0, 0);
    }
    function toTimestamp(uint16 year, uint8 month, uint8 day, uint8 hour, uint8 minute) internal pure returns (uint256 timestamp) {
        return toTimestamp(year, month, day, hour, minute, 0);
    }
    function toTimestamp(uint16 year, uint8 month, uint8 day, uint8 hour, uint8 minute, uint8 second) internal pure returns (uint256 timestamp) {
        uint16 i;
        for (i = ORIGIN_YEAR; i < year; i++) {
            if (isLeapYear(i)) {
                timestamp += LEAP_YEAR_IN_SECONDS;
            } else {
                timestamp += YEAR_IN_SECONDS;
            }
        }
        uint8[12] memory monthDayCounts;
        monthDayCounts[0] = 31;
        if (isLeapYear(year)) {
            monthDayCounts[1] = 29;
        } else {
            monthDayCounts[1] = 28;
        }
        monthDayCounts[2] = 31;
        monthDayCounts[3] = 30;
        monthDayCounts[4] = 31;
        monthDayCounts[5] = 30;
        monthDayCounts[6] = 31;
        monthDayCounts[7] = 31;
        monthDayCounts[8] = 30;
        monthDayCounts[9] = 31;
        monthDayCounts[10] = 30;
        monthDayCounts[11] = 31;
        for (i = 1; i < month; i++) {
            timestamp += DAY_IN_SECONDS * monthDayCounts[i - 1];
        }
        timestamp += DAY_IN_SECONDS * (day - 1);
        timestamp += HOUR_IN_SECONDS * (hour);
        timestamp += MINUTE_IN_SECONDS * (minute);
        timestamp += second;
        return timestamp;
    }
    function getDayNum(uint256 timestamp) internal pure returns (uint256) {
        (uint256 year, uint256 month, uint256 day, , , , ) = parseTimestamp(timestamp);
        return year * 10000 + month * 100 + day;
    }
    function getTodayNum(uint256 timestamp) internal view returns (uint256) {
        (uint256 year, uint256 month, uint256 day, , , , ) = parseTimestamp(block.timestamp + timestamp);
        return year * 10000 + month * 100 + day;
    }
    function getDayHour(uint256 timestamp) internal pure returns (uint256) {
        (uint256 year, uint256 month, uint256 day, , uint256 hour, , ) = parseTimestamp(timestamp);
        return year * 1000000 + month * 10000 + day * 100 + hour;
    }
    function getDayMinute(uint256 timestamp) internal pure returns (uint256) {
        (uint256 year, uint256 month, uint256 day, , uint256 hour, uint256 minute, ) = parseTimestamp(timestamp);
        return (year * 1000000) + (month * 10000) + (day * 100) + ((hour % 10) * 10 + minute / 10);
    }
}
interface IERC20 {
    function name() external view returns (string memory);
    function symbol() external view returns (string memory);
    function decimals() external view returns (uint8);
    function totalSupply() external view returns (uint256);
    function balanceOf(address account) external view returns (uint256);
    function transfer(address to, uint256 amount) external returns (bool);
    function allowance(address owner, address spender) external view returns (uint256);
    function approve(address spender, uint256 amount) external returns (bool);
    function transferFrom(address from, address to, uint256 amount) external returns (bool);
    event Transfer(address indexed from, address indexed to, uint256 value);
    event Approval(address indexed owner, address indexed spender, uint256 value);
}
interface IERC165 {
    function supportsInterface(bytes4 interfaceId) external view returns (bool);
}
interface IERC721 is IERC165 {
    event Transfer(address indexed from, address indexed to, uint256 indexed tokenId);
    event Approval(address indexed owner, address indexed approved, uint256 indexed tokenId);
    event ApprovalForAll(address indexed owner, address indexed operator, bool approved);
    function balanceOf(address owner) external view returns (uint256 balance);
    function ownerOf(uint256 tokenId) external view returns (address owner);
    function safeTransferFrom(address from, address to, uint256 tokenId) external;
    function transferFrom(address from, address to, uint256 tokenId) external;
    function approve(address to, uint256 tokenId) external;
    function getApproved(uint256 tokenId) external view returns (address operator);
    function setApprovalForAll(address operator, bool _approved) external;
    function isApprovedForAll(address owner, address operator) external view returns (bool);
    function safeTransferFrom(address from, address to, uint256 tokenId, bytes calldata data) external;
}
interface ISwapFactory {
    function getPair(address tokenA, address tokenB) external view returns (address pair);
    function allPairs(uint256) external view returns (address pair);
    function allPairsLength() external view returns (uint256);
    function createPair(address tokenA, address tokenB) external returns (address pair);
}
interface ISwapPair {
    function DOMAIN_SEPARATOR() external view returns (bytes32);
    function PERMIT_TYPEHASH() external pure returns (bytes32);
    function nonces(address owner) external view returns (uint256);
    function permit(address owner, address spender, uint256 value, uint256 deadline, uint8 v, bytes32 r, bytes32 s) external;
    function MINIMUM_LIQUIDITY() external pure returns (uint256);
    function factory() external view returns (address);
    function token0() external view returns (address);
    function token1() external view returns (address);
    function getReserves() external view returns (uint112 reserve0, uint112 reserve1, uint32 blockTimestampLast);
    function price0CumulativeLast() external view returns (uint256);
    function price1CumulativeLast() external view returns (uint256);
    function kLast() external view returns (uint256);
    function mint(address to) external returns (uint256 liquidity);
    function burn(address to) external returns (uint256 amount0, uint256 amount1);
    function swap(uint256 amount0Out, uint256 amount1Out, address to, bytes calldata data) external;
    function skim(address to) external;
    function sync() external;
    function initialize(address, address) external;
}
interface ISwapRouter {
    function factory() external pure returns (address);
    function WETH() external pure returns (address);
    function addLiquidity(address tokenA, address tokenB, uint256 amountADesired, uint256 amountBDesired, uint256 amountAMin, uint256 amountBMin, address to, uint256 deadline) external returns (uint256 amountA, uint256 amountB, uint256 liquidity);
    function addLiquidityETH(address token, uint256 amountTokenDesired, uint256 amountTokenMin, uint256 amountETHMin, address to, uint256 deadline) external payable returns (uint256 amountToken, uint256 amountETH, uint256 liquidity);
    function removeLiquidity(address tokenA, address tokenB, uint256 liquidity, uint256 amountAMin, uint256 amountBMin, address to, uint256 deadline) external returns (uint256 amountA, uint256 amountB);
    function removeLiquidityETH(address token, uint256 liquidity, uint256 amountTokenMin, uint256 amountETHMin, address to, uint256 deadline) external returns (uint256 amountToken, uint256 amountETH);
    function swapExactTokensForTokens(uint256 amountIn, uint256 amountOutMin, address[] calldata path, address to, uint256 deadline) external returns (uint256[] memory amounts);
    function swapTokensForExactTokens(uint256 amountOut, uint256 amountInMax, address[] calldata path, address to, uint256 deadline) external returns (uint256[] memory amounts);
    function swapExactETHForTokens(uint256 amountOutMin, address[] calldata path, address to, uint256 deadline) external payable returns (uint256[] memory amounts);
    function swapTokensForExactETH(uint256 amountOut, uint256 amountInMax, address[] calldata path, address to, uint256 deadline) external returns (uint256[] memory amounts);
    function swapExactTokensForETH(uint256 amountIn, uint256 amountOutMin, address[] calldata path, address to, uint256 deadline) external returns (uint256[] memory amounts);
    function swapETHForExactTokens(uint256 amountOut, address[] calldata path, address to, uint256 deadline) external payable returns (uint256[] memory amounts);
    function quote(uint256 amountA, uint256 reserveA, uint256 reserveB) external pure returns (uint256 amountB);
    function getAmountOut(uint256 amountIn, uint256 reserveIn, uint256 reserveOut) external pure returns (uint256 amountOut);
    function getAmountIn(uint256 amountOut, uint256 reserveIn, uint256 reserveOut) external pure returns (uint256 amountIn);
    function getAmountsOut(uint256 amountIn, address[] calldata path) external view returns (uint256[] memory amounts);
    function getAmountsIn(uint256 amountOut, address[] calldata path) external view returns (uint256[] memory amounts);
    function swapExactTokensForTokensSupportingFeeOnTransferTokens(uint256 amountIn, uint256 amountOutMin, address[] calldata path, address to, uint256 deadline) external;
    function swapExactETHForTokensSupportingFeeOnTransferTokens(uint256 amountOutMin, address[] calldata path, address to, uint256 deadline) external payable;
    function swapExactTokensForETHSupportingFeeOnTransferTokens(uint256 amountIn, uint256 amountOutMin, address[] calldata path, address to, uint256 deadline) external;
}
/**
 * @dev 地址类型相关函数集合
 */
library AddressUpgradeable {
    /**
     * @dev 如果 `account` 是一个合约，则返回 true。
     *
     * [重要的]
     * ====
     * 假设此函数返回 false 的地址是外部拥有的账户 (EOA) 而不是合约是不安全的。
     *
     * 其中，“isContract”对于以下类型的地址将返回 false：
     *
     * -外部拥有的帐户
     * -施工合同
     * -将创建合约的地址
     * -合约所在的地址，但已被销毁
     *
     * 此外，如果同一交易中的目标合约已安排由“SELFDESTRUCT”销毁，则“isContract”也将返回 true，这仅在交易结束时有效。
     * ====
     *
     * [重要的]
     * ====
     * 您不应该依赖“isContract”来防御闪贷攻击！
     *
     * 强烈建议不要阻止合约调用。它破坏了可组合性，破坏了对 Gnosis Safe 等智能钱包的支持，并且不提供安全性，因为它可以通过从合约构造函数调用来规避。
     * ====
     */
    function isContract(address account) internal view returns (bool) {

        return account.code.length > 0;
    }
    /**
     * @dev 替换 Solidity 的 `transfer`：将 `amount` wei 发送到 `recipient`，转发所有可用的 Gas 并在错误时恢复。
     *
     * https://eips.ethereum.org/EIPS/eip-1884[EIP1884] 增加了某些操作码的 Gas 成本，可能使合约超过 `transfer` 施加的 2300 Gas 限制，使它们无法通过 `转移`。 {sendValue} 消除了此限制。
     *
     * https://consensys.net/diligence/blog/2019/09/stop-using-soliditys-transfer-now/[了解更多]。
     *
     * 重要提示：由于控制权已转移到“接收者”，因此必须注意不要创建重入漏洞。考虑使用 {ReentrancyGuard} 或 https://solidity.readthedocs.io/en/v0.8.0/security-considerations.html#use-the-checks-effects-interactions-pattern[checks-effects-interactions 模式]。
     */
    function sendValue(address payable recipient, uint256 amount) internal {
        require(address(this).balance >= amount, "Address: insufficient balance");
        (bool success, ) = recipient.call{ value: amount }("");
        require(success, "Address: unable to send value, recipient may have reverted");
    }
    /**
     * @dev 使用低级“call”执行 Solidity 函数调用。普通的“call”是函数调用的不安全替代：请改用此函数。
     *
     * 如果“target”因恢复原因而恢复，它会被该函数冒泡（就像常规的 Solidity 函数调用一样）。
     *
     * 返回原始返回数据。要转换为预期返回值，请使用 https://solidity.readthedocs.io/en/latest/units-and-global-variables.html?highlight=abi.decode#abi-encoding-and-decoding-functions[` abi.解码`]。
     *
     * 要求：
     *
     * -`target` 必须是一个合约。
     * -使用“data”调用“target”不得恢复。
     *
     * _自 v3.1 起可用._
     */
    function functionCall(address target, bytes memory data) internal returns (bytes memory) {
        return functionCallWithValue(target, data, 0, "Address: low-level call failed");
    }
    /**
     * @dev 与 {xref-Address-functionCall-address-bytes-}[`functionCall`] 相同，但使用 `errorMessage` 作为 `target` 恢复时的后备恢复原因。
     *
     * _自 v3.1 起可用._
     */
    function functionCall(address target, bytes memory data, string memory errorMessage) internal returns (bytes memory) {
        return functionCallWithValue(target, data, 0, errorMessage);
    }
    /**
     * @dev 与 {xref-Address-functionCall-address-bytes-}[`functionCall`] 相同，但也将 `value` wei 传输到 `target`。
     *
     * 要求：
     *
     * -调用合约的 ETH 余额必须至少为“value”。
     * -调用的 Solidity 函数必须是“payable”。
     *
     * _自 v3.1 起可用._
     */
    function functionCallWithValue(address target, bytes memory data, uint256 value) internal returns (bytes memory) {
        return functionCallWithValue(target, data, value, "Address: low-level call with value failed");
    }
    /**
     * @dev 与 {xref-Address-functionCallWithValue-address-bytes-uint256-}[`functionCallWithValue`] 相同，但使用 `errorMessage` 作为 `target` 恢复时的后备恢复原因。
     *
     * _自 v3.1 起可用._
     */
    function functionCallWithValue(address target, bytes memory data, uint256 value, string memory errorMessage) internal returns (bytes memory) {
        require(address(this).balance >= value, "Address: insufficient balance for call");
        (bool success, bytes memory returndata) = target.call{ value: value }(data);
        return verifyCallResultFromTarget(target, success, returndata, errorMessage);
    }
    /**
     * @dev 与 {xref-Address-functionCall-address-bytes-}[`functionCall`] 相同，但执行静态调用。
     *
     * _自 v3.3 起可用._
     */
    function functionStaticCall(address target, bytes memory data) internal view returns (bytes memory) {
        return functionStaticCall(target, data, "Address: low-level static call failed");
    }
    /**
     * @dev 与 {xref-Address-functionCall-address-bytes-string-}[`functionCall`] 相同，但执行静态调用。
     *
     * _自 v3.3 起可用._
     */
    function functionStaticCall(address target, bytes memory data, string memory errorMessage) internal view returns (bytes memory) {
        (bool success, bytes memory returndata) = target.staticcall(data);
        return verifyCallResultFromTarget(target, success, returndata, errorMessage);
    }
    /**
     * @dev 与 {xref-Address-functionCall-address-bytes-}[`functionCall`] 相同，但执行委托调用。
     *
     * _自 v3.4 起可用._
     */
    function functionDelegateCall(address target, bytes memory data) internal returns (bytes memory) {
        return functionDelegateCall(target, data, "Address: low-level delegate call failed");
    }
    /**
     * @dev 与 {xref-Address-functionCall-address-bytes-string-}[`functionCall`] 相同，但执行委托调用。
     *
     * _自 v3.4 起可用._
     */
    function functionDelegateCall(address target, bytes memory data, string memory errorMessage) internal returns (bytes memory) {
        (bool success, bytes memory returndata) = target.delegatecall(data);
        return verifyCallResultFromTarget(target, success, returndata, errorMessage);
    }
    /**
     * @dev 工具，用于验证对智能合约的低级调用是否成功，并在调用不成功或目标不是合约的情况下恢复（通过冒泡恢复原因或使用提供的原因）。
     *
     * _自 v4.8 起可用._
     */
    function verifyCallResultFromTarget(address target, bool success, bytes memory returndata, string memory errorMessage) internal view returns (bytes memory) {
        if (success) {
            if (returndata.length == 0) {
                require(isContract(target), "Address: call to non-contract");
            }
            return returndata;
        } else {
            _revert(returndata, errorMessage);
        }
    }
    /**
     * @dev 工具，用于验证低级调用是否成功，如果未成功则通过冒泡恢复原因或使用提供的原因来恢复。
     *
     * _自 v4.3 起可用._
     */
    function verifyCallResult(bool success, bytes memory returndata, string memory errorMessage) internal pure returns (bytes memory) {
        if (success) {
            return returndata;
        } else {
            _revert(returndata, errorMessage);
        }
    }
    function _revert(bytes memory returndata, string memory errorMessage) private pure {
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
/**
 * @dev 库，用于将基本类型读写到特定的存储槽。
 *
 * 处理可升级合约时，通常使用存储槽来避免存储冲突。
 * 该库有助于读取和写入此类插槽，而无需内联汇编。
 *
 * 该库中的函数返回 Slot 结构，其中包含可用于读取或写入的“value”成员。
 *
 * 设置 ERC1967 实施槽的示例用法：
 * ``坚固性
 * 合约 ERC1967 {
 * bytes32内部常量_IMPLMENTATION_SLOT = 0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc;
 *
 * 函数_getImplementation() 内部视图返回(地址) {
 * 返回 StorageSlot.getAddressSlot(_IMPLMENTATION_SLOT).value;
 * }
 *
 * 函数_setImplementation（地址newImplementation）内部{
 * require(Address.isContract(newImplementation), "ERC1967: 新实现不是合约");
 * StorageSlot.getAddressSlot(_IMPLMENTATION_SLOT).value = newImplementation;
 * }
 * }
 * ````
 *
 * _自 v4.1 起可用于“address”、“bool”、“bytes32”、“uint256”。_
 * _自 v4.9 起可用于“字符串”、“字节”。_
 */
library StorageSlotUpgradeable {
    struct AddressSlot {
        address value;
    }
    struct BooleanSlot {
        bool value;
    }
    struct Bytes32Slot {
        bytes32 value;
    }
    struct Uint256Slot {
        uint256 value;
    }
    struct StringSlot {
        string value;
    }
    struct BytesSlot {
        bytes value;
    }
    /**
     * @dev 返回一个“AddressSlot”，其成员“value”位于“slot”。
     */
    function getAddressSlot(bytes32 slot) internal pure returns (AddressSlot storage r) {
        assembly {
            r.slot := slot
        }
    }
    /**
     * @dev 返回一个“BooleanSlot”，其成员“value”位于“slot”。
     */
    function getBooleanSlot(bytes32 slot) internal pure returns (BooleanSlot storage r) {
        assembly {
            r.slot := slot
        }
    }
    /**
     * @dev 返回一个“Bytes32Slot”，其成员“value”位于“slot”。
     */
    function getBytes32Slot(bytes32 slot) internal pure returns (Bytes32Slot storage r) {
        assembly {
            r.slot := slot
        }
    }
    /**
     * @dev 返回一个“Uint256Slot”，其成员“value”位于“slot”。
     */
    function getUint256Slot(bytes32 slot) internal pure returns (Uint256Slot storage r) {
        assembly {
            r.slot := slot
        }
    }
    /**
     * @dev 返回一个“StringSlot”，其成员“value”位于“slot”。
     */
    function getStringSlot(bytes32 slot) internal pure returns (StringSlot storage r) {
        assembly {
            r.slot := slot
        }
    }
    /**
     * @dev 返回字符串存储指针“store”的“StringSlot”表示。
     */
    function getStringSlot(string storage store) internal pure returns (StringSlot storage r) {
        assembly {
            r.slot := store.slot
        }
    }
    /**
     * @dev 返回一个“BytesSlot”，其成员“value”位于“slot”。
     */
    function getBytesSlot(bytes32 slot) internal pure returns (BytesSlot storage r) {
        assembly {
            r.slot := slot
        }
    }
    /**
     * @dev 返回字节存储指针“store”的“BytesSlot”表示。
     */
    function getBytesSlot(bytes storage store) internal pure returns (BytesSlot storage r) {
        assembly {
            r.slot := store.slot
        }
    }
}
/**
 *@dev ERC1822：通用可升级代理标准（UUPS）记录了一种通过简化代理进行升级的方法，其升级完全由当前实现控制。
 */
interface IERC1822ProxiableUpgradeable {
    /**
     *@dev 返回可代理合约假定用于存储实现地址的存储槽。
     *
     *重要提示：指向可代理合约的代理不应被视为可代理本身，因为这可能会通过委托给自己直到耗尽燃料而导致升级到该代理的代理变砖。因此，如果通过代理调用此函数，则恢复该函数至关重要。
     */
    function proxiableUUID() external view returns (bytes32);
}
/**
 * @dev 这是 {BeaconProxy} 期望其信标的接口。
 */
interface IBeaconUpgradeable {
    /**
     * @dev 必须返回一个可以用作委托调用目标的地址。
     *
     * {BeaconProxy} 将检查该地址是否为合约。
     */
    function implementation() external view returns (address);
}
/**
 * @dev ERC-1967：代理存储插槽。该接口包含ERC中定义的事件。
 *
 * _自 v4.8.3 起可用。_
 */
interface IERC1967Upgradeable {
    /**
     * @dev 当实现升级时发出。
     */
    event Upgraded(address indexed implementation);
    /**
     * @dev 当管理员帐户更改时发出。
     */
    event AdminChanged(address previousAdmin, address newAdmin);
    /**
     * @dev 当信标改变时发出。
     */
    event BeaconUpgraded(address indexed beacon);
}
/**
 * @dev 这是一个基础合约，用于帮助编写可升级合约，或将在代理后面部署的任何类型的合约。由于代理合约不使用构造函数，因此通常将构造函数逻辑移动到外部初始化函数（通常称为“initialize”）。然后有必要保护这个初始化函数，使其只能被调用一次。本合约提供的 {initializer} 修饰符将具有此效果。
 *
 * 初始化函数使用版本号。版本号一旦使用，就会被消耗并且不能重复使用。此机制可防止重新执行每个“步骤”，但允许创建新的初始化步骤，以防升级添加需要初始化的模块。
 *
 * 例如：
 *
 * [.hljs-theme-light.nopadding]
 * ``坚固性
 * 合约 MyToken 是 ERC20 可升级的 {
 * 函数initialize() 初始值设定项公共{
 * __ERC20_init("MyToken", "MTK");
 * }
 * }
 *
 * 合约MyTokenV2是MyToken，ERC20PermitUpgradeable {
 * 函数initializeV2()重新初始化(2)公共{
 * __ERC20Permit_init("MyToken");
 * }
 * }
 * ````
 *
 * 提示：为了避免代理处于未初始化状态，应通过将编码的函数调用作为“_data”参数提供给 {ERC1967Proxy-constructor} 来尽早调用初始化函数。
 *
 * 注意：与继承一起使用时，必须手动注意不要调用父初始化器两次，或确保所有初始化器都是幂等的。这不会自动验证，因为构造函数是由 Solidity 验证的。
 *
 * [注意]
 * ====
 * 避免合同未初始化。
 *
 * 未初始化的合约可能会被攻击者接管。这适用于代理及其实施合同，这可能会影响代理。为了防止实现合约被使用，您应该在构造函数中调用 {_disableInitializers} 函数，以在部署时自动锁定它：
 *
 * [.hljs-theme-light.nopadding]
 * ````
 *
 * 构造函数（）{
 * _disableInitializers();
 * }
 * ````
 * ====
 */
abstract contract Initializable {
    /**
     * @dev 表示合约已经初始化。
     * @custom:oz-retyped-from bool
     */
    uint8 private _initialized;
    /**
     * @dev 表示合约正在初始化。
     */
    bool private _initializing;
    /**
     * @dev 当合约初始化或重新初始化时触发。
     */
    event Initialized(uint8 version);
    /**
     * @dev 一个修饰符，定义最多可以调用一次的受保护的初始化函数。在其范围内，“onlyInitializing”函数可用于初始化父合约。
     *
     * 与 `reinitializer(1)` 类似，但标有 `initializer` 的函数可以嵌套在构造函数的上下文中。
     *
     * 发出 {Initialized} 事件。
     */
    modifier initializer() {
        bool isTopLevelCall = !_initializing;
        require((isTopLevelCall && _initialized < 1) || (!AddressUpgradeable.isContract(address(this)) && _initialized == 1), "Initializable: contract is already initialized");
        _initialized = 1;
        if (isTopLevelCall) {
            _initializing = true;
        }
        _;
        if (isTopLevelCall) {
            _initializing = false;
            emit Initialized(1);
        }
    }
    /**
     * @dev 一个修饰符，定义了一个受保护的重新初始化函数，该函数最多可以调用一次，并且仅当合约之前尚未初始化为更高版本时才调用。在其范围内，“onlyInitializing”函数可用于初始化父合约。
     *
     * 在原始初始化步骤之后可以使用重新初始化器。这对于配置通过升级添加且需要初始化的模块至关重要。
     *
     * 当 `version` 为 1 时，该修饰符与 `initializer` 类似，只不过标有 `reinitializer` 的函数不能嵌套。如果一个在另一个的上下文中被调用，执行将恢复。
     *
     * 注意版本可以以大于1的增量跳转；这意味着，如果多个重新初始化程序共存于合约中，则按正确的顺序执行它们取决于开发人员或运营商。
     *
     * 警告：将版本设置为 255 将阻止将来重新初始化。
     *
     * 发出 {Initialized} 事件。
     */
    modifier reinitializer(uint8 version) {
        require(!_initializing && _initialized < version, "Initializable: contract is already initialized");
        _initialized = version;
        _initializing = true;
        _;
        _initializing = false;
        emit Initialized(version);
    }
    /**
     * @dev 修饰符，用于保护初始化函数，使其只能由具有 {initializer} 和 {reinitializer} 修饰符的函数直接或间接调用。
     */
    modifier onlyInitializing() {
        require(_initializing, "Initializable: contract is not initializing");
        _;
    }
    /**
     * @dev 锁定合约，防止将来重新初始化。这不能是初始化程序调用的一部分。在合约的构造函数中调用此函数将阻止该合约被初始化或重新初始化为任何版本。建议使用它来锁定旨在通过代理调用的实现合约。
     *
     * 第一次成功执行时发出 {Initialized} 事件。
     */
    function _disableInitializers() internal virtual {
        require(!_initializing, "Initializable: contract is initializing");
        if (_initialized != type(uint8).max) {
            _initialized = type(uint8).max;
            emit Initialized(type(uint8).max);
        }
    }
    /**
     * @dev 返回已初始化的最高版本。请参阅{重新初始化}。
     */
    function _getInitializedVersion() internal view returns (uint8) {
        return _initialized;
    }
    /**
     * @dev 如果合约当前正在初始化，则返回“true”。请参阅{仅初始化}。
     */
    function _isInitializing() internal view returns (bool) {
        return _initializing;
    }
}
/**
 * @dev 这个抽象合约为 https://eips.ethereum.org/EIPS/eip-1967[EIP1967] 插槽提供吸气剂和事件发射更新函数。
 *
 * _自 v4.1 起可用._
 */
abstract contract ERC1967UpgradeUpgradeable is Initializable, IERC1967Upgradeable {
    bytes32 private constant _ROLLBACK_SLOT = 0x4910fdfa16fed3260ed0e7147f7cc6da11a60208b5b9406d12a635614ffd9143;
    /**
     * @dev 存储槽，包含当前实现的地址。
     * 这是“eip1967.proxy.implementation”的 keccak-256 哈希值减去 1，并在构造函数中进行验证。
     */
    bytes32 internal constant _IMPLEMENTATION_SLOT = 0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc;
    function __ERC1967Upgrade_init() internal onlyInitializing {}
    function __ERC1967Upgrade_init_unchained() internal onlyInitializing {}
    /**
     * @dev 返回当前的实现地址。
     */
    function _getImplementation() internal view returns (address) {
        return StorageSlotUpgradeable.getAddressSlot(_IMPLEMENTATION_SLOT).value;
    }
    /**
     * @dev 在 EIP1967 实现槽中存储新地址。
     */
    function _setImplementation(address newImplementation) private {
        require(AddressUpgradeable.isContract(newImplementation), "ERC1967: new implementation is not a contract");
        StorageSlotUpgradeable.getAddressSlot(_IMPLEMENTATION_SLOT).value = newImplementation;
    }
    /**
     * @dev 执行实施升级
     *
     * 发出 {Upgraded} 事件。
     */
    function _upgradeTo(address newImplementation) internal {
        _setImplementation(newImplementation);
        emit Upgraded(newImplementation);
    }
    /**
     * @dev 通过额外的设置调用执行实现升级。
     *
     * 发出 {Upgraded} 事件。
     */
    function _upgradeToAndCall(address newImplementation, bytes memory data, bool forceCall) internal {
        _upgradeTo(newImplementation);
        if (data.length > 0 || forceCall) {
            AddressUpgradeable.functionDelegateCall(newImplementation, data);
        }
    }
    /**
     * @dev 通过 UUPS 代理的安全检查和额外的设置调用来执行实施升级。
     *
     * 发出 {Upgraded} 事件。
     */
    function _upgradeToAndCallUUPS(address newImplementation, bytes memory data, bool forceCall) internal {
        if (StorageSlotUpgradeable.getBooleanSlot(_ROLLBACK_SLOT).value) {
            _setImplementation(newImplementation);
        } else {
            try IERC1822ProxiableUpgradeable(newImplementation).proxiableUUID() returns (bytes32 slot) {
                require(slot == _IMPLEMENTATION_SLOT, "ERC1967Upgrade: unsupported proxiableUUID");
            } catch {
                revert("ERC1967Upgrade: new implementation is not UUPS");
            }
            _upgradeToAndCall(newImplementation, data, forceCall);
        }
    }
    /**
     * @dev 合约管理员的存储槽。
     * 这是“eip1967.proxy.admin”的 keccak-256 哈希值减去 1，并在构造函数中进行验证。
     */
    bytes32 internal constant _ADMIN_SLOT = 0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103;
    /**
     * @dev 返回当前管理员。
     */
    function _getAdmin() internal view returns (address) {
        return StorageSlotUpgradeable.getAddressSlot(_ADMIN_SLOT).value;
    }
    /**
     * @dev 在 EIP1967 管理槽中存储新地址。
     */
    function _setAdmin(address newAdmin) private {
        require(newAdmin != address(0), "ERC1967: new admin is the zero address");
        StorageSlotUpgradeable.getAddressSlot(_ADMIN_SLOT).value = newAdmin;
    }
    /**
     * @dev 更改代理的管理员。
     *
     * 发出 {AdminChanged} 事件。
     */
    function _changeAdmin(address newAdmin) internal {
        emit AdminChanged(_getAdmin(), newAdmin);
        _setAdmin(newAdmin);
    }
    /**
     * @dev UpgradeableBeacon 合约的存储槽，定义了该代理的实现。
     * 这是 bytes32(uint256(keccak256('eip1967.proxy.beacon')) -1)) 并在构造函数中进行验证。
     */
    bytes32 internal constant _BEACON_SLOT = 0xa3f0ad74e5423aebfd80d3ef4346578335a9a72aeaee59ff6cb3582b35133d50;
    /**
     * @dev 返回当前的信标。
     */
    function _getBeacon() internal view returns (address) {
        return StorageSlotUpgradeable.getAddressSlot(_BEACON_SLOT).value;
    }
    /**
     * @dev 在 EIP1967 信标槽中存储一个新信标。
     */
    function _setBeacon(address newBeacon) private {
        require(AddressUpgradeable.isContract(newBeacon), "ERC1967: new beacon is not a contract");
        require(AddressUpgradeable.isContract(IBeaconUpgradeable(newBeacon).implementation()), "ERC1967: beacon implementation is not a contract");
        StorageSlotUpgradeable.getAddressSlot(_BEACON_SLOT).value = newBeacon;
    }
    /**
     * @dev 通过额外的设置调用执行信标升级。注意：这会升级信标的地址，但不会升级信标中包含的实现（请参阅 {UpgradeableBeacon-_setImplementation}）。
     *
     * 发出 {BeaconUpgraded} 事件。
     */
    function _upgradeBeaconToAndCall(address newBeacon, bytes memory data, bool forceCall) internal {
        _setBeacon(newBeacon);
        emit BeaconUpgraded(newBeacon);
        if (data.length > 0 || forceCall) {
            AddressUpgradeable.functionDelegateCall(IBeaconUpgradeable(newBeacon).implementation(), data);
        }
    }
    /**
     * @dev 这个空的保留空间被放置在适当的位置，以允许未来版本添加新变量，而无需在继承链中向下移动存储。
     * 请参阅 https://docs.openzeppelin.com/contracts/4.x/upgradeable#storage_gaps
     */
    uint256[50] private __gap;
}
/**
 * @dev 为 UUPS 代理设计的可升级机制。当此合约被设置为此类代理背后的实现时，此处包含的函数可以执行 {ERC1967Proxy} 的升级。
 *
 * 安全机制可确保升级不会意外关闭可升级性，尽管如果升级保留可升级性但删除了安全机制，则此风险会重新出现，例如通过将“UUPSUpgradeable”替换为自定义的升级实现。
 *
 * 必须重写 {_authorizeUpgrade} 函数以包含对升级机制的访问限制。
 *
 * _自 v4.1 起可用._
 */
abstract contract UUPSUpgradeable is Initializable, IERC1822ProxiableUpgradeable, ERC1967UpgradeUpgradeable {
    address private immutable __self = address(this);
    /**
     * @dev 检查执行是否是通过 delegatecall 调用执行的，并且执行上下文是一个代理合约，其实现（如 ERC1967 中定义）指向 self。这只适用于使用当前合约作为其实现的 UUPS 和透明代理。通过 ERC1167 最小代理（克隆）执行函数通常不会通过此测试，但不保证会失败。
     */
    modifier onlyProxy() {
        require(address(this) != __self, "Function must be called through delegatecall");
        require(_getImplementation() == __self, "Function must be called through active proxy");
        _;
    }
    /**
     * @dev 检查执行是否不是通过委托调用执行的。这允许在实现合约上调用函数，但不能通过代理调用。
     */
    modifier notDelegated() {
        require(address(this) == __self, "UUPSUpgradeable: must not be called through delegatecall");
        _;
    }
    function __UUPSUpgradeable_init() internal onlyInitializing {}
    function __UUPSUpgradeable_init_unchained() internal onlyInitializing {}
    /**
     * @dev ERC1822 {proxiableUUID} 函数的实现。这将返回实现所使用的存储槽。它用于在执行升级时验证实现的兼容性。
     *
     * 重要提示：指向可代理合约的代理不应被视为可代理本身，因为这可能会通过委托给自己直到耗尽燃料而导致升级到该代理的代理变砖。因此，如果通过代理调用此函数，则恢复该函数至关重要。这是由“notDeleated”修饰符保证的。
     */
    function proxiableUUID() external view virtual override notDelegated returns (bytes32) {
        return _IMPLEMENTATION_SLOT;
    }
    /**
     * @dev 将代理的实现升级为“newImplementation”。
     *
     * 调用 {_authorizeUpgrade}。
     *
     * 发出 {Upgraded} 事件。
     *
     * @custom:oz-upgrades-unsafe-allow-reachable delegatecall
     */
    function upgradeTo(address newImplementation) public virtual onlyProxy {
        _authorizeUpgrade(newImplementation);
        _upgradeToAndCallUUPS(newImplementation, new bytes(0), false);
    }
    /**
     * @dev 将代理的实现升级为“newImplementation”，然后执行“data”中编码的函数调用。
     *
     * 调用 {_authorizeUpgrade}。
     *
     * 发出 {Upgraded} 事件。
     *
     * @custom:oz-upgrades-unsafe-allow-reachable delegatecall
     */
    function upgradeToAndCall(address newImplementation, bytes memory data) public payable virtual onlyProxy {
        _authorizeUpgrade(newImplementation);
        _upgradeToAndCallUUPS(newImplementation, data, true);
    }
    /**
     * @dev 当 `msg.sender` 无权升级合约时应该恢复的函数。由 {upgradeTo} 和 {upgradeToAndCall} 调用。
     *
     * 通常，此函数将使用 xref:access.adoc[访问控制] 修饰符，例如 {Ownable-onlyOwner}。
     *
     * ``坚固性
     * function _authorizeUpgrade(address) 内部覆盖 onlyOwner {}
     * ````
     */
    function _authorizeUpgrade(address newImplementation) internal virtual;
    /**
     * @dev 这个空的保留空间被放置在适当的位置，以允许未来版本添加新变量，而无需在继承链中向下移动存储。
     * 请参阅 https://docs.openzeppelin.com/contracts/4.x/upgradeable#storage_gaps
     */
    uint256[50] private __gap;
}
/**
 * @dev 提供有关当前执行上下文的信息，包括事务的发送者及其数据。虽然这些通常可以通过 msg.sender 和 msg.data 获得，但不应以如此直接的方式访问它们，因为在处理元交易时，发送和支付执行费用的帐户可能不是实际的发送者（就涉及应用）。
 *
 * 此合同仅适用于中间类库合同。
 */
abstract contract ContextUpgradeable is Initializable {
    function __Context_init() internal onlyInitializing {}
    function __Context_init_unchained() internal onlyInitializing {}
    function _msgSender() internal view virtual returns (address) {
        return msg.sender;
    }
    function _msgData() internal view virtual returns (bytes calldata) {
        return msg.data;
    }
    function _contextSuffixLength() internal view virtual returns (uint256) {
        return 0;
    }
    /**
     * @dev 这个空的保留空间被放置在适当的位置，以允许未来版本添加新变量，而无需在继承链中向下移动存储。
     * 请参阅 https://docs.openzeppelin.com/contracts/4.x/upgradeable#storage_gaps
     */
    uint256[50] private __gap;
}
/**
 * @dev Contract 模块提供了基本的访问控制机制，其中有一个帐户（所有者）可以被授予对特定功能的独占访问权限。
 *
 * 默认情况下，所有者帐户将是部署合约的帐户。稍后可以使用 {transferOwnership} 进行更改。
 *
 * 该模块是通过继承来使用的。它将提供修饰符“onlyOwner”，该修饰符可以应用于您的函数以将其使用限制为所有者。
 */
abstract contract OwnableUpgradeable is Initializable, ContextUpgradeable {
    address private _owner;
    event OwnershipTransferred(address indexed previousOwner, address indexed newOwner);
    /**
     * @dev 初始化合约，将部署者设置为初始所有者。
     */
    function __Ownable_init() internal onlyInitializing {
        __Ownable_init_unchained();
    }
    function __Ownable_init_unchained() internal onlyInitializing {
        _transferOwnership(_msgSender());
    }
    /**
     * @dev 如果被所有者以外的任何帐户调用，则抛出异常。
     */
    modifier onlyOwner() {
        _checkOwner();
        _;
    }
    /**
     * @dev 返回当前所有者的地址。
     */
    function owner() public view virtual returns (address) {
        return _owner;
    }
    /**
     * @dev 如果发件人不是所有者，则抛出此异常。
     */
    function _checkOwner() internal view virtual {
        require(owner() == _msgSender(), "Ownable: caller is not the owner");
    }
    /**
     * @dev 使合约没有所有者。无法调用“onlyOwner”函数。只能由当前所有者调用。
     *
     * 注意：放弃所有权将使合约失去所有者，从而禁用仅所有者可用的任何功能。
     */
    function renounceOwnership() public virtual onlyOwner {
        _transferOwnership(address(0));
    }
    /**
     * @dev 将合约的所有权转移到新帐户（​​`newOwner`）。只能由当前所有者调用。
     */
    function transferOwnership(address newOwner) public virtual onlyOwner {
        require(newOwner != address(0), "Ownable: new owner is the zero address");
        _transferOwnership(newOwner);
    }
    /**
     * @dev 将合约的所有权转移到新帐户（​​`newOwner`）。内部功能无访问限制。
     */
    function _transferOwnership(address newOwner) internal virtual {
        address oldOwner = _owner;
        _owner = newOwner;
        emit OwnershipTransferred(oldOwner, newOwner);
    }
    /**
     * @dev 这个空的保留空间被放置在适当的位置，以允许未来版本添加新变量，而无需在继承链中向下移动存储。
     * 请参阅 https://docs.openzeppelin.com/contracts/4.x/upgradeable#storage_gaps
     */
    uint256[49] private __gap;
}
contract AStake1984 is Initializable, OwnableUpgradeable, UUPSUpgradeable {
    using Address for address;
    struct ConfigSingle {
        uint dayTimes;
        uint priceOne;
        uint priceTwo;
        uint perTokenOne;
        uint perTokenTwo;
        uint perMaxOne;
        uint perMaxTwo;
    }
    struct ConfigMulti {
        uint[5] stakeDays;
        uint[5] stakeRatesOne;
        uint[5] stakeRatesTwo;
    }
    struct TokenAdd {
        address manager;
        address fundAdd;
        address market;
        IERC20 TOKEN;
        IERC721 NFT;
    }
    struct TotalInfo {
        uint totalUsers;
        uint totalStakes;
    }
    struct UserInfo {
        bool isExist;
        uint stakes;
    }
    struct StakeInfo {
        bool isValid;
        uint index;
        uint userIndex;
        uint nftId;
        uint amount;
        uint force;
        uint stakeStart;
        uint stakeEnd;
        address owner;
    }
    ConfigSingle private _cs;
    ConfigMulti private _cm;
    TokenAdd private _ta;
    TotalInfo private _ti;
    address private _dead;
    uint[] private _nftIdsOne;
    uint[] private _nftIdsTwo;
    mapping(uint => StakeInfo) public stakes;
    mapping(address => mapping(uint => uint)) public userStakes;
    mapping(uint => address) public userAdds;
    mapping(address => UserInfo) public users;
    uint public nftLevelId;
    modifier onlyManager() {
        require(_ta.manager == msg.sender || owner() == msg.sender, "Permission: Not Manager");
        _;
    }

    event Actions(address account, uint category, uint amount1, uint amount2, uint amount3, uint amount4);

    function _authorizeUpgrade(address newImplementation) internal override onlyOwner {}
    function initialize() public initializer {
        __Ownable_init();
        __UUPSUpgradeable_init();
        _dead = 0x000000000000000000000000000000000000dEaD;
        _ta.manager = 0x3133dAb6c89F95AC3cc6845Cf9719184B3Ae00d6;
        _ta.fundAdd = 0x3133dAb6c89F95AC3cc6845Cf9719184B3Ae00d6;
        _ta.market = 0x3133dAb6c89F95AC3cc6845Cf9719184B3Ae00d6;
        _ta.TOKEN = IERC20(0xd86Dc2544e3F92B924E1596e37D958b8bCA41eb5);
        _ta.NFT = IERC721(0x4278A8944Cf63753b13E9f726BBC1192412988D8);
        _cs.dayTimes = 86400;
        _cs.priceOne = 100_0000e18;
        _cs.priceTwo = 200_0000e18;
        _cs.perTokenOne = 100_0000e18;
        _cs.perTokenTwo = 100_0000e18;
        _cs.perMaxOne = 5;
        _cs.perMaxTwo = 5;
        _cm.stakeDays = [7, 15, 30, 90, 180];
        _cm.stakeRatesOne = [100, 110, 130, 160, 200];
        _cm.stakeRatesTwo = [300, 330, 390, 480, 600];
    }

    function withdrawToken(IERC20 token, address to, uint amount) public onlyManager {
        token.transfer(to, amount);
    }
    function withdrawNFT(IERC721 token, address to, uint tokenId) public onlyManager {
        token.transferFrom(address(this), to, tokenId);
    }
    function setConfig(uint256 category, uint256 data) public onlyManager {
        if (category == 2) _cs.dayTimes = data;
        if (category == 3) _cs.priceOne = data;
        if (category == 4) _cs.priceTwo = data;
        if (category == 5) _cs.perTokenOne = data;
        if (category == 6) _cs.perTokenTwo = data;
        if (category == 7) _cs.perMaxOne = data;
        if (category == 8) _cs.perMaxTwo = data;
        if (category == 9) nftLevelId = data;
    }
    function setTokenAdd(uint256 category, address data) public onlyManager {
        if (category == 1) _ta.manager = data;
        if (category == 2) _ta.fundAdd = data;
        if (category == 3) _ta.market = data;
        if (category == 4) _ta.TOKEN = IERC20(data);
        if (category == 5) _ta.NFT = IERC721(data);
    }
    function setConfigMulti(uint256 category, uint256[] memory data) public onlyManager {
        for (uint256 i = 0; i < data.length; i++) {
            if (category == 1 && i < _cm.stakeDays.length) _cm.stakeDays[i] = data[i];
            if (category == 2 && i < _cm.stakeRatesOne.length) _cm.stakeRatesOne[i] = data[i];
            if (category == 3 && i < _cm.stakeRatesTwo.length) _cm.stakeRatesTwo[i] = data[i];
        }
    }


    function deposit(uint index, uint nftId, uint amount) public {
        address account = msg.sender;
        uint level = nftId >= nftLevelId ? 1 : 2;
        if (level == 1) require(amount <= _cs.perMaxOne, "Over Max");
        if (level == 2) require(amount <= _cs.perMaxTwo, "Over Max");
        _ta.NFT.transferFrom(account, address(this), nftId);
        if (level == 1) _nftIdsOne.push(nftId);
        if (level == 2) _nftIdsTwo.push(nftId);
        uint tokens = amount * (level == 1 ? _cs.perTokenOne : _cs.perTokenTwo);
        _ta.TOKEN.transferFrom(account, _ta.fundAdd, tokens);
        UserInfo storage user = users[account];
        _ti.totalStakes++;
        user.stakes++;
        userStakes[account][user.stakes] = _ti.totalStakes;
        stakes[_ti.totalStakes] = StakeInfo({
            isValid: true, index: _ti.totalStakes, userIndex: user.stakes, nftId: nftId, amount: tokens, force: tokens * (level == 1 ? _cm.stakeRatesOne[index] : _cm.stakeRatesTwo[index]), stakeStart: block.timestamp, stakeEnd: block.timestamp + _cm.stakeDays[index] * _cs.dayTimes, owner: account
        });
        emit Actions(account, 1, nftId, _cm.stakeDays[index], tokens, tokens * (level == 1 ? _cm.stakeRatesOne[index] : _cm.stakeRatesTwo[index]));
    }



    function buyNFT(uint level) public {
        address account = msg.sender;
        if (level == 1) {
            require(_nftIdsOne.length > 0, "No NFT");
            _ta.TOKEN.transferFrom(account, _ta.market, _cs.priceOne);
            uint tokenId = _nftIdsOne[_nftIdsOne.length - 1];
            _nftIdsOne.pop();
            _ta.NFT.transferFrom(address(this), account, tokenId);
        } else {
            require(_nftIdsTwo.length > 0, "No NFT");
            _ta.TOKEN.transferFrom(account, _ta.market, _cs.priceTwo);
            uint tokenId = _nftIdsTwo[_nftIdsTwo.length - 1];
            _nftIdsTwo.pop();
            _ta.NFT.transferFrom(address(this), account, tokenId);
        }
    }

    function getConfig() public view returns (ConfigSingle memory config, ConfigMulti memory configMulti, TokenAdd memory tokenAdd, TotalInfo memory totalInfo, uint levelId){
        config = _cs;
        configMulti = _cm;
        tokenAdd = _ta;
        totalInfo = _ti;
        levelId = nftLevelId;
    }
    function getNfts() public view returns (uint[] memory ones, uint[] memory twos) {
        ones = new uint[](_nftIdsOne.length);
        twos = new uint[](_nftIdsTwo.length);
        for (uint256 i = 0; i < _nftIdsOne.length; i++) {
            ones[i] = _nftIdsOne[i];
        }
        for (uint256 i = 0; i < _nftIdsTwo.length; i++) {
            twos[i] = _nftIdsTwo[i];
        }
    }
    function getUserInfo(address account) public view returns (UserInfo memory user, StakeInfo[] memory infos) {
        user = users[account];
        infos = new StakeInfo[](user.stakes);
        for (uint256 i = 0; i < user.stakes; i++) {
            uint index = userStakes[account][i + 1];
            StakeInfo memory stake = stakes[index];
            if (stake.isValid && stake.stakeEnd <= block.timestamp) {
                stake.isValid = false;
            }
            infos[i] = stake;
        }
    }
    function getStakes(uint[] calldata indexs) public view returns (StakeInfo[] memory infos) {
        infos = new StakeInfo[](indexs.length);
        for (uint256 i = 0; i < indexs.length; i++) {
            StakeInfo memory stake = stakes[indexs[i]];
            if (stake.isValid && stake.stakeEnd <= block.timestamp) {
                stake.isValid = false;
            }
            infos[i] = stake;
        }
    }

    function _register(address account) private {
        if (!users[account].isExist) {
            users[account].isExist = true;
            _ti.totalUsers++;
            userAdds[_ti.totalUsers] = account;
        }
    }
}