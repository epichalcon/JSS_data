// SPDX-License-Identifier: MIT
// OpenZeppelin Contracts (last updated v5.0.0) (token/ERC20/ERC20.sol)

/*



██████╗ ██████╗ ██╗███╗   ███╗███████╗
██╔══██╗██╔══██╗██║████╗ ████║██╔════╝
██████╔╝██████╔╝██║██╔████╔██║█████╗  
██╔═══╝ ██╔══██╗██║██║╚██╔╝██║██╔══╝  
██║     ██║  ██║██║██║ ╚═╝ ██║███████╗
╚═╝     ╚═╝  ╚═╝╚═╝╚═╝     ╚═╝╚══════╝

$PRIME
                                      
            

                                                    
 ______ _______ _  _  _ _______ ______  _______ ______     ______  _     _    _______ _______ _______ _______ _______ _______ _     _ 
(_____ (_______|_)(_)(_|_______|_____ \(_______|______)   (____  \| |   | |  (_______|_______|_______|_______|_______|_______|_)   (_)
 _____) )     _ _  _  _ _____   _____) )_____   _     _    ____)  ) |___| |     __    _____   _____   _     _ _____      _    _______ 
|  ____/ |   | | || || |  ___) |  __  /|  ___) | |   | |  |  __  (|_____  |    / /   |  ___) |  ___) | |   | |  ___)    | |  |  ___  |
| |    | |___| | || || | |_____| |  \ \| |_____| |__/ /   | |__)  )_____| |   / /____| |_____| |_____| |   | | |_____   | |  | |   | |
|_|     \_____/ \_____/|_______)_|   |_|_______)_____/    |______/(_______|  (_______)_______)_______)_|   |_|_______)  |_|  |_|   |_|
                                                                                                                                      

                                                    
AUTO LIQUIDITY GENERATOR with 5% Referral Reward

website:  https://zeeneth.org
launcher: https://zeeneth.org/launchpad.html
twitter:  https://twitter.com/zeeneth_liquid
telegram: https://t.me/zeeneth_liquidity

PRIME is the first token launched through the ZEENETH platform.

ZEENETH provides a launchpad for tokens which allows an Initial Funding Period
where PRIME tokens can be purchased directly at a fixed price..   

During the Initial Funding Period the token buyers are automatically invested in 
a Uniswap V2 Pool.   90% of user's intial PRIME tokens are invested in the V2 Pool.  The user 
receives the PRIME/ETH LP token generated in the initial buy.  10% of the PRIME tokens are transferred to the buyer.

During the 7 day Initial Funding Period all are transfers are locked.   After the Initial Funding
Period expires all transfers including buying, selling, and Pool LP burns are allowed.

REFFERAL PROGRAM:   During the Initial Funding Period any user that holds at least 100 Tokens
can use their referral link to receive 5% of the buyers investment when the buyer uses their 
referral link.   The 5% referral is transferred immediately to the refferer's ETH account.

STAKING:  Holders of the PRIME LP tokens will be able to stake them for bonus ZNTH tokens.   

PRIME includes a 5% one time admin fee and 5% referral fee.

*/

pragma solidity ^0.8.19;

abstract contract ReentrancyGuard {
    // Booleans are more expensive than uint256 or any type that takes up a full
    // word because each write operation emits an extra SLOAD to first read the
    // slots contents, replace the bits taken up by the boolean, and then write
    // back. This is the compilers defense against contract upgrades and
    // pointer aliasing, and it cannot be disabled.

    // The values being non-zero value makes deployment a bit more expensive,
    // but in exchange the refund on every call to nonReentrant will be lower in
    // amount. Since refunds are capped to a percentage of the total
    // transactions gas, it is best to keep them low in cases like this one, to
    // increase the likelihood of the full refund coming into effect.
    uint256 private constant _NOT_ENTERED = 1;
    uint256 private constant _ENTERED = 2;

    uint256 private _status;

    constructor () internal {
        _status = _NOT_ENTERED;
    }

    /**
     * @dev Prevents a contract from calling itself, directly or indirectly.
     * Calling a `nonReentrant` function from another `nonReentrant`
     * function is not supported. It is possible to prevent this from happening
     * by making the `nonReentrant` function external, and make it call a
     * `private` function that does the actual work.
     */
    modifier nonReentrant() {
        // On the first call to nonReentrant, _notEntered will be true
        require(_status != _ENTERED, 'REENTRANT');

        // Any calls to nonReentrant after this point will fail
        _status = _ENTERED;

        _;

        // By storing the original value once again, a refund is triggered (see
        // https://eips.ethereum.org/EIPS/eip-2200)
        _status = _NOT_ENTERED;
    }
}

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

interface IERC20Errors {
    
    error ERC20InsufficientBalance(address sender, uint256 balance, uint256 needed);
    error ERC20InvalidSender(address sender);
    error ERC20InvalidReceiver(address receiver);
    error ERC20InsufficientAllowance(address spender, uint256 allowance, uint256 needed);
    error ERC20InvalidApprover(address approver);
    error ERC20InvalidSpender(address spender);
}

interface IERC20 {
    
    event Transfer(address indexed from, address indexed to, uint256 value);
    event Approval(address indexed owner, address indexed spender, uint256 value);

    function totalSupply() external view returns (uint256);
    function balanceOf(address account) external view returns (uint256);
    function transfer(address to, uint256 value) external returns (bool);
    function allowance(address owner, address spender) external view returns (uint256);
    function approve(address spender, uint256 value) external returns (bool);
    function transferFrom(address from, address to, uint256 value) external returns (bool);
}

interface IERC20Metadata is IERC20 {
   
    function name() external view returns (string memory);
    function symbol() external view returns (string memory);
    function decimals() external view returns (uint8);
}

interface IWETH9 {
    function name() external view returns (string memory);
    function symbol() external view returns (string memory);
    function decimals() external view returns (uint8);
    function balanceOf(address) external view returns (uint);
    function allowance(address, address) external view returns (uint);
    function deposit() external payable;
    function withdraw(uint wad) external;
    function totalSupply() external view returns (uint);
    function approve(address guy, uint wad) external returns (bool);
    function transfer(address dst, uint wad) external returns (bool);
    function transferFrom(address src, address dst, uint wad) external returns (bool);
}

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
    ) external payable returns (uint amountToken, uint amountETH, uint liquidity);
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
        bool approveMax, uint8 v, bytes32 r, bytes32 s
    ) external returns (uint amountA, uint amountB);
    function removeLiquidityETHWithPermit(
        address token,
        uint liquidity,
        uint amountTokenMin,
        uint amountETHMin,
        address to,
        uint deadline,
        bool approveMax, uint8 v, bytes32 r, bytes32 s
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
    function swapExactETHForTokens(uint amountOutMin, address[] calldata path, address to, uint deadline)
        external
        payable
        returns (uint[] memory amounts);
    function swapTokensForExactETH(uint amountOut, uint amountInMax, address[] calldata path, address to, uint deadline)
        external
        returns (uint[] memory amounts);
    function swapExactTokensForETH(uint amountIn, uint amountOutMin, address[] calldata path, address to, uint deadline)
        external
        returns (uint[] memory amounts);
    function swapETHForExactTokens(uint amountOut, address[] calldata path, address to, uint deadline)
        external
        payable
        returns (uint[] memory amounts);

    function quote(uint amountA, uint reserveA, uint reserveB) external pure returns (uint amountB);
    function getAmountOut(uint amountIn, uint reserveIn, uint reserveOut) external pure returns (uint amountOut);
    function getAmountIn(uint amountOut, uint reserveIn, uint reserveOut) external pure returns (uint amountIn);
    function getAmountsOut(uint amountIn, address[] calldata path) external view returns (uint[] memory amounts);
    function getAmountsIn(uint amountOut, address[] calldata path) external view returns (uint[] memory amounts);
}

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
        bool approveMax, uint8 v, bytes32 r, bytes32 s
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

interface IUniswapV2Factory {
    event PairCreated(address indexed token0, address indexed token1, address pair, uint);

    function feeTo() external view returns (address);
    function feeToSetter() external view returns (address);

    function getPair(address tokenA, address tokenB) external view returns (address pair);
    function allPairs(uint) external view returns (address pair);
    function allPairsLength() external view returns (uint);

    function createPair(address tokenA, address tokenB) external returns (address pair);

    function setFeeTo(address) external;
    function setFeeToSetter(address) external;
}

 

contract ZEENETH_TOKEN is Context, IERC20, IERC20Errors, ReentrancyGuard {

    event Log(string message, uint val, uint decimals);
    event LogAddress(string message, address val);
    event LiquidityAdded(uint _id);

    address admin;
    mapping(address account => uint256) private _balances;
    mapping(address account => mapping(address spender => uint256)) private _allowances;
    mapping(address => uint) public referralAccount;
    uint public fundingExpiration;
    uint256 private _totalSupply;
    string private _name;
    string private _symbol;
    uint buyPrice = 50000;
    uint minBuyAmount = 1e16;
    uint public minReferral;
    IUniswapV2Factory _factory = IUniswapV2Factory(0x5C69bEe701ef814a2B6a3EDD4B1652CB9cc5aA6f);
    IUniswapV2Router02 _router = IUniswapV2Router02(0x7a250d5630B4cF539739dF2C5dAcb4c659F2488D);
    address WETH_ADDRESS;
    address public _poolAddress;

    constructor(string memory name_, string memory symbol_) {
        _name = name_;
        _symbol = symbol_;
        admin = msg.sender;
        
         if(getChainID() == 1){
            WETH_ADDRESS = 0xC02aaA39b223FE8D0A0e5C4F27eAD9083C756Cc2;
            fundingExpiration = block.timestamp + 7*86400;  // Initial Funding Ends in 7 Days
        }

        if(getChainID() == 5){
             WETH_ADDRESS = 0xB4FBF271143F4FBf7B91A5ded31805e42b2208d6; //GOERLI
             fundingExpiration = block.timestamp + 7200;  // TESTING
        }

        _poolAddress = _factory.createPair(address(this), WETH_ADDRESS);
        minReferral = 10;  //10 tokens need to be held by referrer in order to receive 5% refferral fee.
        

    }

    function getChainID() internal view returns (uint256) {
        uint256 id;
        assembly {
            id := chainid()
        }
        return id;
    }

    function getTimeRemaining() external view returns(uint) {
        //require(fundingExpiration > block.timestamp,'FUNDING PERIOD EXPIRED');
        if(fundingExpiration > block.timestamp){
            return (fundingExpiration - block.timestamp);
        } else {
            return(0);
        }
        
    }

    function getTime() external view returns(uint){
        return(block.timestamp);
    }

    function buyToken(address _referral) payable external nonReentrant returns(uint){
        require(block.timestamp < fundingExpiration, 'FUNDING PERIOD EXPIRED');
        require(msg.value >= minBuyAmount, 'Below the Minimum Buy Amount');
        uint _toAdminAmount = msg.value*5/100;
        uint _amount = (msg.value*90/100)*buyPrice;
        if(_referral != address(0) && _referral != msg.sender && IERC20(address(this)).balanceOf(_referral) >= minReferral){
            payable(_referral).transfer(msg.value*5/100);
        } else {
            _toAdminAmount += msg.value*5/100;
        }
        payable(admin).transfer(_toAdminAmount);

        _mint(address(this),_amount);
        _transfer(address(this),msg.sender,_amount*10/100);
   
        IERC20(address(this)).approve(address(_router), _amount*90/100);
    
        (uint _amount0, uint _amount1, uint _liquidity) = _router.addLiquidityETH{value: msg.value*90/100}(
            address(this),
            _amount*90/100,
            0,
            0,
            msg.sender,
            block.timestamp + 1
        );

        return(_liquidity);

    }

    function name() public view virtual returns (string memory) {
        return _name;
    }

    function symbol() public view virtual returns (string memory) {
        return _symbol;
    }

    function decimals() public view virtual returns (uint8) {
        return 18;
    }

    function totalSupply() public view virtual returns (uint256) {
        return _totalSupply;
    }

    function balanceOf(address account) public view virtual returns (uint256) {
        return _balances[account];
    }

    function transfer(address to, uint256 value) public virtual returns (bool) {
        address owner = _msgSender();
        _transfer(owner, to, value);
        return true;
    }

    function allowance(address owner, address spender) public view virtual returns (uint256) {
        return _allowances[owner][spender];
    }

    function approve(address spender, uint256 value) public virtual returns (bool) {
        address owner = _msgSender();
        _approve(owner, spender, value);
        return true;
    }

    function transferFrom(address from, address to, uint256 value) public virtual returns (bool) {
        address spender = _msgSender();
        _spendAllowance(from, spender, value);
        _transfer(from, to, value);
        return true;
    }

  
    function _transfer(address from, address to, uint256 value) internal {
        
        //  Only allow transfers and selling after the initial funding period os complete
        if((to == _poolAddress && from != address(_router) && from != address(this)) || from == _poolAddress){
            require(fundingExpiration < block.timestamp,'FUNDING PERIOD ONGOING[TRANSFER]');
        }


        if (from == address(0)) {
            revert ERC20InvalidSender(address(0));
        }
        if (to == address(0)) {
            revert ERC20InvalidReceiver(address(0));
        }
        _update(from, to, value);
    }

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

 
    function _mint(address account, uint256 value) internal {
        if (account == address(0)) {
            revert ERC20InvalidReceiver(address(0));
        }
        _update(address(0), account, value);
    }

 
    function _burn(address account, uint256 value) internal {
        require(fundingExpiration < block.timestamp,'FUNDING PERIOD ONGOING');
        if (account == address(0)) {
            revert ERC20InvalidSender(address(0));
        }
        _update(account, address(0), value);
    }


    function _approve(address owner, address spender, uint256 value) internal {
        _approve(owner, spender, value, true);
    }


    function _approve(address owner, address spender, uint256 value, bool emitEvent) internal virtual {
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

  
    function _spendAllowance(address owner, address spender, uint256 value) internal virtual {
        uint256 currentAllowance = allowance(owner, spender);
        if (currentAllowance != type(uint256).max) {
            if (currentAllowance < value) {
                revert ERC20InsufficientAllowance(spender, currentAllowance, value);
            }
            unchecked {
                _approve(owner, spender, currentAllowance - value, false);
            }
        }
    }
}