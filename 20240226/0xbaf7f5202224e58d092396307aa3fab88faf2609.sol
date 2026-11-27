// SPDX-License-Identifier: MIT
pragma solidity ^0.8.13;

library SafeMath {
    /**
     * @dev Returns the addition of two unsigned integers, with an overflow flag.
     *
     * _Available since v3.4._
     */
    function tryAdd(
        uint256 a,
        uint256 b
    ) internal pure returns (bool, uint256) {
        uint256 c = a + b;
        if (c < a) return (false, 0);
        return (true, c);
    }

    /**
     * @dev Returns the substraction of two unsigned integers, with an overflow flag.
     *
     * _Available since v3.4._
     */
    function trySub(
        uint256 a,
        uint256 b
    ) internal pure returns (bool, uint256) {
        if (b > a) return (false, 0);
        return (true, a - b);
    }

    /**
     * @dev Returns the multiplication of two unsigned integers, with an overflow flag.
     *
     * _Available since v3.4._
     */
    function tryMul(
        uint256 a,
        uint256 b
    ) internal pure returns (bool, uint256) {
        // Gas optimization: this is cheaper than requiring 'a' not being zero, but the
        // benefit is lost if 'b' is also tested.
        // See: https://github.com/OpenZeppelin/openzeppelin-contracts/pull/522
        if (a == 0) return (true, 0);
        uint256 c = a * b;
        if (c / a != b) return (false, 0);
        return (true, c);
    }

    /**
     * @dev Returns the division of two unsigned integers, with a division by zero flag.
     *
     * _Available since v3.4._
     */
    function tryDiv(
        uint256 a,
        uint256 b
    ) internal pure returns (bool, uint256) {
        if (b == 0) return (false, 0);
        return (true, a / b);
    }

    /**
     * @dev Returns the remainder of dividing two unsigned integers, with a division by zero flag.
     *
     * _Available since v3.4._
     */
    function tryMod(
        uint256 a,
        uint256 b
    ) internal pure returns (bool, uint256) {
        if (b == 0) return (false, 0);
        return (true, a % b);
    }

    /**
     * @dev Returns the addition of two unsigned integers, reverting on
     * overflow.
     *
     * Counterpart to Solidity's `+` operator.
     *
     * Requirements:
     *
     * - Addition cannot overflow.
     */
    function add(uint256 a, uint256 b) internal pure returns (uint256) {
        uint256 c = a + b;
        require(c >= a, "SafeMath: addition overflow");
        return c;
    }

    /**
     * @dev Returns the subtraction of two unsigned integers, reverting on
     * overflow (when the result is negative).
     *
     * Counterpart to Solidity's `-` operator.
     *
     * Requirements:
     *
     * - Subtraction cannot overflow.
     */
    function sub(uint256 a, uint256 b) internal pure returns (uint256) {
        require(b <= a, "SafeMath: subtraction overflow");
        return a - b;
    }

    /**
     * @dev Returns the multiplication of two unsigned integers, reverting on
     * overflow.
     *
     * Counterpart to Solidity's `*` operator.
     *
     * Requirements:
     *
     * - Multiplication cannot overflow.
     */
    function mul(uint256 a, uint256 b) internal pure returns (uint256) {
        if (a == 0) return 0;
        uint256 c = a * b;
        require(c / a == b, "SafeMath: multiplication overflow");
        return c;
    }

    /**
     * @dev Returns the integer division of two unsigned integers, reverting on
     * division by zero. The result is rounded towards zero.
     *
     * Counterpart to Solidity's `/` operator. Note: this function uses a
     * `revert` opcode (which leaves remaining gas untouched) while Solidity
     * uses an invalid opcode to revert (consuming all remaining gas).
     *
     * Requirements:
     *
     * - The divisor cannot be zero.
     */
    function div(uint256 a, uint256 b) internal pure returns (uint256) {
        require(b > 0, "SafeMath: division by zero");
        return a / b;
    }

    /**
     * @dev Returns the remainder of dividing two unsigned integers. (unsigned integer modulo),
     * reverting when dividing by zero.
     *
     * Counterpart to Solidity's `%` operator. This function uses a `revert`
     * opcode (which leaves remaining gas untouched) while Solidity uses an
     * invalid opcode to revert (consuming all remaining gas).
     *
     * Requirements:
     *
     * - The divisor cannot be zero.
     */
    function mod(uint256 a, uint256 b) internal pure returns (uint256) {
        require(b > 0, "SafeMath: modulo by zero");
        return a % b;
    }

    /**
     * @dev Returns the subtraction of two unsigned integers, reverting with custom message on
     * overflow (when the result is negative).
     *
     * CAUTION: This function is deprecated because it requires allocating memory for the error
     * message unnecessarily. For custom revert reasons use {trySub}.
     *
     * Counterpart to Solidity's `-` operator.
     *
     * Requirements:
     *
     * - Subtraction cannot overflow.
     */
    function sub(
        uint256 a,
        uint256 b,
        string memory errorMessage
    ) internal pure returns (uint256) {
        require(b <= a, errorMessage);
        return a - b;
    }

    /**
     * @dev Returns the integer division of two unsigned integers, reverting with custom message on
     * division by zero. The result is rounded towards zero.
     *
     * CAUTION: This function is deprecated because it requires allocating memory for the error
     * message unnecessarily. For custom revert reasons use {tryDiv}.
     *
     * Counterpart to Solidity's `/` operator. Note: this function uses a
     * `revert` opcode (which leaves remaining gas untouched) while Solidity
     * uses an invalid opcode to revert (consuming all remaining gas).
     *
     * Requirements:
     *
     * - The divisor cannot be zero.
     */
    function div(
        uint256 a,
        uint256 b,
        string memory errorMessage
    ) internal pure returns (uint256) {
        require(b > 0, errorMessage);
        return a / b;
    }

    /**
     * @dev Returns the remainder of dividing two unsigned integers. (unsigned integer modulo),
     * reverting with custom message when dividing by zero.
     *
     * CAUTION: This function is deprecated because it requires allocating memory for the error
     * message unnecessarily. For custom revert reasons use {tryMod}.
     *
     * Counterpart to Solidity's `%` operator. This function uses a `revert`
     * opcode (which leaves remaining gas untouched) while Solidity uses an
     * invalid opcode to revert (consuming all remaining gas).
     *
     * Requirements:
     *
     * - The divisor cannot be zero.
     */
    function mod(
        uint256 a,
        uint256 b,
        string memory errorMessage
    ) internal pure returns (uint256) {
        require(b > 0, errorMessage);
        return a % b;
    }
}

interface IERC20 {
    function totalSupply() external view returns (uint256);

    function balanceOf(address account) external view returns (uint256);

    function transfer(
        address recipient,
        uint256 amount
    ) external returns (bool);

    function allowance(
        address owner,
        address spender
    ) external view returns (uint256);

    function approve(address spender, uint256 amount) external returns (bool);

    function transferFrom(
        address sender,
        address recipient,
        uint256 amount
    ) external returns (bool);
}

interface IVaultInterface {
    function execute(
        address,
        bytes memory
    ) external payable returns (bytes memory);
}

interface ISparkPool {
    struct ReserveData {
        //stores the reserve configuration
        ReserveConfigurationMap configuration;
        //the liquidity index. Expressed in ray
        uint128 liquidityIndex;
        //the current supply rate. Expressed in ray
        uint128 currentLiquidityRate;
        //variable borrow index. Expressed in ray
        uint128 variableBorrowIndex;
        //the current variable borrow rate. Expressed in ray
        uint128 currentVariableBorrowRate;
        //the current stable borrow rate. Expressed in ray
        uint128 currentStableBorrowRate;
        //timestamp of last update
        uint40 lastUpdateTimestamp;
        //the id of the reserve. Represents the position in the list of the active reserves
        uint16 id;
        //aToken address
        address aTokenAddress;
        //stableDebtToken address
        address stableDebtTokenAddress;
        //variableDebtToken address
        address variableDebtTokenAddress;
        //address of the interest rate strategy
        address interestRateStrategyAddress;
        //the current treasury balance, scaled
        uint128 accruedToTreasury;
        //the outstanding unbacked aTokens minted through the bridging feature
        uint128 unbacked;
        //the outstanding debt borrowed against this asset in isolation mode
        uint128 isolationModeTotalDebt;
    }

    struct ReserveConfigurationMap {
        uint256 data;
    }

    function getUserAccountData(
        address user
    )
        external
        view
        returns (
            uint256 totalCollateralBase,
            uint256 totalDebtBase,
            uint256 availableBorrowsBase,
            uint256 currentLiquidationThreshold,
            uint256 ltv,
            uint256 healthFactor
        );

    function getReserveData(
        address asset
    ) external view returns (ReserveData memory);
}


interface IsparkBoostStrategyInterface {
    function WETH() external view returns (address);

    function pool() external view returns (address);

    function flashHelper() external view returns (address);

    function getSupplyBalance(address supplyToken, address user) external view returns (uint256);

    function getPoolETHBalance() external view returns (uint256, uint256);

    function getSwapPoolETHBalance() external view returns (uint256, uint256);
}

interface IFlashHelper {
    function getLastTime(address vault) external view returns (uint256);
}

contract SparkBoostMonitor {
    using SafeMath for uint256;
    address public owner;
    address public WETH;
    address public sparkPool;
    address public sparkBoostStrategy;
    address public flashHelper;

    constructor(address _owner) {
        owner = _owner;
        sparkBoostStrategy = 0xE523E3b90b6A2a5Fd956e39A5A4Ba5e5B061A6A1; //0xE523E3b90b6A2a5Fd956e39A5A4Ba5e5B061A6A1
        sparkPool = IsparkBoostStrategyInterface(sparkBoostStrategy).pool(); //spark 0xC13e21B648A5Ee794902342038FF3aDAB66BE987#
        WETH = IsparkBoostStrategyInterface(sparkBoostStrategy).WETH();
        flashHelper = IsparkBoostStrategyInterface(sparkBoostStrategy).flashHelper();
        //swapPool: 0x88e6A0c2dDD26FEEb64F039a2c41296FcB3f5640
        //sparkETH: 0x59cD1C87501baa753d0B5B5Ab5D8416A45cD71DB
    }

    function setSparkBoostStrategy(
        address _sparkBoostStrategy
    ) external {
        require(
            msg.sender == owner,
            " only owner set spark boost Strategy"
        );
        sparkBoostStrategy = _sparkBoostStrategy;
    }

    function getHealthFactor(address _vault) public view returns (uint256) {
        (, , , , , uint256 hf) = ISparkPool(sparkPool).getUserAccountData(
            _vault
        );
        return hf;
    }


    function getPoolETHCash() public view returns (uint256) {
       (uint256 _bal,)  = IsparkBoostStrategyInterface(sparkBoostStrategy).getPoolETHBalance();
        return _bal;
    }

    function getSwapPoolETHCash() public  view returns (uint256) {
         (uint256 _bal,)  = IsparkBoostStrategyInterface(sparkBoostStrategy).getSwapPoolETHBalance();
        return _bal;

    }
    

    function getVaultAllowedEnterTime(
        address vault,
        uint256 interval
    ) public view returns (uint256) {
        uint256 lastestTime;
        uint256 enterTime;
        lastestTime = IFlashHelper(flashHelper).getLastTime(vault);
        enterTime = lastestTime + interval;
        return enterTime;
    }

    function isInteralAlloweDeleverage(
        address _vault,
        uint256 _interval
    ) public view returns (bool) {
        uint256 enterTime;
        enterTime = getVaultAllowedEnterTime(_vault, _interval);
        return block.timestamp >= enterTime;
    }

    function hasSparkETHStaked(address _vault) public view returns (bool) {
        uint256 _balance;
        _balance = IsparkBoostStrategyInterface(sparkBoostStrategy).getSupplyBalance(WETH, _vault);
        if (_balance > 0) {
            return true;
        }
        return false;
    }

    function isHealthFactorAllowedDeleverage(
        address _vault,
        uint256 _minDeleverageHealthFactor
    ) public view returns (bool) {
        uint256 _vault_hf;
        _vault_hf = getHealthFactor(_vault);
        if (_vault_hf <= _minDeleverageHealthFactor) {
            return true;
        }
        return false;
    }

    function isLowerExitHealthFactor(
        address _vault,
        uint256 _exitHealthFactor
    ) public view returns (bool) {
        uint256 _vault_hf;
        _vault_hf = getHealthFactor(_vault);
        if (_vault_hf <= _exitHealthFactor) {
            return true;
        }
        return false;
    }



    function isSwapPoolEthCashInsufficient(
        uint256 _exitPoolSwapEthCashTreshold   
    ) public view returns (bool) {
        uint256 _swapPoolEthCash;
        _swapPoolEthCash = getSwapPoolETHCash();
        if (_swapPoolEthCash <= _exitPoolSwapEthCashTreshold) {
            return true;
        }
        return false;
    }


    function isPoolEthCashInsufficient(
        uint256 _exitPoolEthCashThreshold   
    ) public view returns (bool) {
        uint256 _poolEthCash;
        _poolEthCash = getPoolETHCash();
        if (_poolEthCash <= _exitPoolEthCashThreshold) {
            return true;
        }
        return false;
    }



    function needDeleverage(
        address _vault,
        uint256 _minDeleverageHealthFactor,
        uint256 _interval
    ) public view returns (bool) {
        bool _hfAllowed;
        bool _intervalAllowed;
        _hfAllowed = isHealthFactorAllowedDeleverage(_vault, _minDeleverageHealthFactor);
        _intervalAllowed =isInteralAlloweDeleverage(_vault, _interval);

        if (_hfAllowed && _intervalAllowed) {
            return true;
        }
        return false;
    }



    function needExitBySwap(
        address _vault,
        uint256 _exitHealthFactor,
        uint256 _exitPoolEthCashThreshold,
        uint256 _exitPoolSwapEthCashTreshold
    ) public view returns (bool) {
        uint256 _vault_hf;
        uint256 _poolEthCash;
        uint256 _poolSwapEthCash;
        _vault_hf = getHealthFactor(_vault);
        _poolEthCash = getPoolETHCash();
        _poolSwapEthCash = getSwapPoolETHCash();
        if (isLowerExitHealthFactor(_vault, _exitHealthFactor)) {
            return true;
        }
        if (isPoolEthCashInsufficient(_exitPoolEthCashThreshold)) {
            return true;
        }
        if (isSwapPoolEthCashInsufficient(_exitPoolSwapEthCashTreshold)) {
            return true;
        }

        return false;
    }


    function encodeDeleverageInput(
        uint256 healthFactor
    ) internal pure returns (bytes memory encodedInput) {
        return abi.encodeWithSignature("deleverage(uint256)", healthFactor);
    }


    function encodeExitBySwapInput(
    ) internal pure returns (bytes memory encodedInput) {
        return abi.encodeWithSignature("exitBySwap()");
    }

    function executeExitBySwap(
        address _vault
    ) internal view returns (bool canExec, bytes memory execPayload) {
        bytes memory args = encodeExitBySwapInput();
        execPayload = abi.encodeWithSelector(
            IVaultInterface(_vault).execute.selector,
            sparkBoostStrategy,
            args
        );
        return (true, execPayload);
    }


    function executeDeleverage(
        address _vault,
        uint256 _rebalanceHealthFactor
    ) internal view returns (bool canExec, bytes memory execPayload) {
        bytes memory args = encodeDeleverageInput(_rebalanceHealthFactor);
        execPayload = abi.encodeWithSelector(
            IVaultInterface(_vault).execute.selector,
            sparkBoostStrategy,
            args
        );
        return (true, execPayload);
    }

    function checker(
        address _vault,
        uint256 _minDeleverageHealthFactorThreshold,
        uint256 _rebalanceHealthFactor,
        uint256 _exitHealthFactorThreshold,
        uint256 _exitPoolEthCashThreshold,
        uint256 _exitPoolSwapEthCashThreshold,
        uint256 _interval
    ) external view returns (bool canExec, bytes memory execPayload) {
        if (hasSparkETHStaked(_vault)) {
            if (needExitBySwap(
                _vault,
                _exitHealthFactorThreshold,
                _exitPoolEthCashThreshold,
                _exitPoolSwapEthCashThreshold
              )
            ) {
                return executeExitBySwap(_vault);
            }
            if (
                needDeleverage(
                    _vault,
                    _minDeleverageHealthFactorThreshold,
                    _interval
                )
            ) {
                return executeDeleverage(_vault, _rebalanceHealthFactor);
            }
        }
        return (false, bytes("monitor is ok"));
    }
}