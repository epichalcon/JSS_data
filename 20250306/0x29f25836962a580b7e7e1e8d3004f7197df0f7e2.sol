// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

/* -------------------------------------------------
   PART 1: Context.sol (OpenZeppelin v5.1.0)
   https://github.com/OpenZeppelin/openzeppelin-contracts/blob/v5.1.0/contracts/utils/Context.sol
   ------------------------------------------------- */
abstract contract Context {
    function _msgSender() internal view virtual returns (address) {
        return msg.sender;
    }

    function _msgData() internal view virtual returns (bytes calldata) {
        return msg.data;
    }
}

/* ----------------------------------------------------
   PART 2: IERC20.sol (OpenZeppelin v5.1.0)
   https://github.com/OpenZeppelin/openzeppelin-contracts/blob/v5.1.0/contracts/token/ERC20/IERC20.sol
   ---------------------------------------------------- */
interface IERC20 {
    function totalSupply() external view returns (uint256);

    function balanceOf(address account) external view returns (uint256);

    function transfer(address to, uint256 amount) external returns (bool);

    function allowance(address owner, address spender) external view returns (uint256);

    function approve(address spender, uint256 amount) external returns (bool);

    function transferFrom(address from, address to, uint256 amount) external returns (bool);

    event Transfer(address indexed from, address indexed to, uint256 value);
    event Approval(address indexed owner, address indexed spender, uint256 value);
}

/* ---------------------------------------------------------------
   PART 3: IERC20Errors (draft-IERC6093.sol) from OpenZeppelin v5.1.0
   https://github.com/OpenZeppelin/openzeppelin-contracts/blob/v5.1.0/contracts/interfaces/draft-IERC6093.sol
   --------------------------------------------------------------- */
interface IERC20Errors {
    error ERC20InvalidSender(address sender);
    error ERC20InvalidReceiver(address receiver);
    error ERC20InvalidOwner(address owner);
    error ERC20InsufficientBalance(address sender, uint256 balance, uint256 needed);
    error ERC20InsufficientAllowance(address spender, uint256 allowance, uint256 needed);
    error ERC20InvalidApprover(address approver);
    error ERC20InvalidSpender(address spender);
}

/* ------------------------------------------------------------------------
   PART 4: IERC20Metadata.sol (OpenZeppelin v5.1.0)
   https://github.com/OpenZeppelin/openzeppelin-contracts/blob/v5.1.0/contracts/token/ERC20/extensions/IERC20Metadata.sol
   ------------------------------------------------------------------------ */
interface IERC20Metadata is IERC20 {
    function name() external view returns (string memory);

    function symbol() external view returns (string memory);

    function decimals() external view returns (uint8);
}

/* -------------------------------------------------------------------------
   PART 5: ERC20.sol (OpenZeppelin v5.1.0)
   "last updated v5.1.0" snippet from your .deps folder
   ------------------------------------------------------------------------- */
abstract contract ERC20 is Context, IERC20, IERC20Metadata, IERC20Errors {
    mapping(address account => uint256) private _balances;
    mapping(address account => mapping(address spender => uint256)) private _allowances;

    uint256 private _totalSupply;

    string private _name;
    string private _symbol;

    constructor(string memory name_, string memory symbol_) {
        _name = name_;
        _symbol = symbol_;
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
     * @dev Transfers a `value` amount of tokens from `from` to `to`, or alternatively
     * mints (or burns) if `from` (or `to`) is the zero address. All customizations
     * to transfers, mints, and burns should be done by overriding this function.
     *
     * Emits a {Transfer} event.
     */
    function _update(address from, address to, uint256 value) internal virtual {
        if (from == address(0)) {
            // minted tokens
            _totalSupply += value;
        } else {
            uint256 fromBalance = _balances[from];
            if (fromBalance < value) {
                revert ERC20InsufficientBalance(from, fromBalance, value);
            }
            unchecked {
                _balances[from] = fromBalance - value;
            }
        }

        if (to == address(0)) {
            // burned tokens
            unchecked {
                _totalSupply -= value;
            }
        } else {
            unchecked {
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
        if (account == address(0)) {
            revert ERC20InvalidSender(address(0));
        }
        _update(account, address(0), value);
    }

    function _approve(address owner, address spender, uint256 value) internal {
        _approve(owner, spender, value, true);
    }

    /**
     * @dev Variant of {_approve} with an optional flag to enable or disable the {Approval} event.
     */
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

/* ---------------------------------------------
   PART 6: RatTaxiToken (Your Specific Contract)
   --------------------------------------------- */
contract RatTaxiToken is ERC20 {
    uint256 public constant TOTAL_SUPPLY = 7200000000 * (10 ** 18); // 7.2 billion RTI
    uint256 public constant ALLOCATED_SUPPLY = TOTAL_SUPPLY * 10 / 100; // 10% = 720,000,000 RTI
    uint256 public constant MINEABLE_SUPPLY = TOTAL_SUPPLY - ALLOCATED_SUPPLY; // 6,480,000,000 RTI

    uint256 public constant HOURLY_LIMIT = 82418 * (10 ** 18); // 82,418 RTI per hour
    uint256 public constant HOUR = 3600;             // 3600 seconds = 1 hour
    uint256 public constant COOLDOWN = 72 hours;     // 72-hour mining cooldown
    uint256 public constant REWARD_PER_CALL = 720 * (10 ** 18); // Fixed 720 RTI reward

    address public marketingAndOversightWallet;

    uint256 public minedSupply;
    uint256 public startTime;

    mapping(uint256 => uint256) public mintedThisHour;
    mapping(address => uint256) public lastMineTime;

    constructor(address _marketingAndOversightWallet) ERC20("RatTaxi", "RTI") {
        require(_marketingAndOversightWallet != address(0), "Invalid marketing/oversight wallet");
        marketingAndOversightWallet = _marketingAndOversightWallet;

        // Mint 10% of total supply to oversight wallet
        _mint(marketingAndOversightWallet, ALLOCATED_SUPPLY);

        // Record deployment time for hour-based calculations
        startTime = block.timestamp;
    }

    /**
     * @dev Mines a fixed 720 RTI each time, subject to:
     * - Hourly limit of 82,418 RTI
     * - 72-hour cooldown per wallet
     * - Total mineable supply limit
     *
     * @param to The address that will receive the 720 RTI reward.
     */
    function mineTokens(address to) external {
        require(to != address(0), "Cannot mine to zero address");

        // Check total mineable supply
        require(minedSupply + REWARD_PER_CALL <= MINEABLE_SUPPLY, "Exceeds total mineable supply");

        // Check the hourly limit
        uint256 currentHour = (block.timestamp - startTime) / HOUR;
        require(mintedThisHour[currentHour] + REWARD_PER_CALL <= HOURLY_LIMIT, "Exceeds hourly mining limit");

        // Enforce 72-hour cooldown
        require(block.timestamp - lastMineTime[msg.sender] >= COOLDOWN, "Must wait 72 hours before mining again");

        // Update states
        minedSupply += REWARD_PER_CALL;
        mintedThisHour[currentHour] += REWARD_PER_CALL;
        lastMineTime[msg.sender] = block.timestamp;

        // Mint the fixed reward
        _mint(to, REWARD_PER_CALL);
    }
}