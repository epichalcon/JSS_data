// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

library SafeMath {
    function add(uint256 a, uint256 b) internal pure returns (uint256) {
        uint256 c = a + b;
        require(c >= a, "SafeMath: addition overflow");
        return c;
    }

    function sub(uint256 a, uint256 b) internal pure returns (uint256) {
        require(b <= a, "SafeMath: subtraction underflow");
        uint256 c = a - b;
        return c;
    }

    function mul(uint256 a, uint256 b) internal pure returns (uint256) {
        if (a == 0) {
            return 0;
        }
        uint256 c = a * b;
        require(c / a == b, "SafeMath: multiplication overflow");
        return c;
    }

    function div(uint256 a, uint256 b) internal pure returns (uint256) {
        require(b > 0, "SafeMath: division by zero");
        uint256 c = a / b;
        return c;
    }
}

contract DexFlow {
    using SafeMath for uint;

    string public constant name = "DexFlow";
    string public constant symbol = "DexF";
    uint8 public constant decimals = 18;
    uint public totalSupply = 1_000_000_000e18; // 1 billion DexFlow
    address public feeRecipient = 0x478E140eFbd1cC43bE7e8c0F4B23ef2220665163; // Fee recipient address
    uint public constant buySellTaxPercentage = 5; // 5% tax for buy and sell transactions

    mapping(address => uint) balances;
    mapping(address => mapping(address => uint)) allowances;

    event Transfer(address indexed from, address indexed to, uint256 value);
    event Approval(address indexed owner, address indexed spender, uint256 value);

    constructor() {
        balances[msg.sender] = totalSupply;
        emit Transfer(address(0), msg.sender, totalSupply);
    }

    function balanceOf(address account) external view returns (uint) {
        return balances[account];
    }

    function transfer(address dst, uint rawAmount) external returns (bool) {
        uint256 amount = rawAmount;
        uint buySellTax = 0;

        if (getPrice() < 0.000044 ether) {
            uint256 buyLimit = getCirculatingSupply().mul(3).div(1000); // 0.30% of circulating supply
            uint256 sellLimit = getCirculatingSupply().mul(15).div(10000); // 0.15% of circulating supply
            require(amount <= (msg.sender != feeRecipient ? sellLimit : buyLimit), "Transfer exceeds the limit");
        }

        if (msg.sender != feeRecipient && dst != feeRecipient) {
            buySellTax = amount.mul(buySellTaxPercentage).div(100);
        }

        uint256 amountAfterTax = amount.sub(buySellTax);

        _transferTokens(msg.sender, dst, amountAfterTax);
        if (buySellTax > 0) {
            _transferTokens(msg.sender, feeRecipient, buySellTax);
        }

        return true;
    }

    function transferFrom(address src, address dst, uint rawAmount) external returns (bool) {
        uint256 amount = rawAmount;
        require(allowances[src][msg.sender] >= amount, "DexFlow::transferFrom: transfer amount exceeds allowance");

        uint buySellTax = 0;

        if (getPrice() < 0.000044 ether) {
            uint256 buyLimit = getCirculatingSupply().mul(3).div(1000); // 0.30% of circulating supply
            uint256 sellLimit = getCirculatingSupply().mul(15).div(10000); // 0.15% of circulating supply
            require(amount <= (src != feeRecipient ? sellLimit : buyLimit), "TransferFrom exceeds the limit");
        }

        if (src != feeRecipient && dst != feeRecipient) {
            buySellTax = amount.mul(buySellTaxPercentage).div(100);
        }

        uint256 amountAfterTax = amount.sub(buySellTax);

        allowances[src][msg.sender] = allowances[src][msg.sender].sub(amount);
        _transferTokens(src, dst, amountAfterTax);
        if (buySellTax > 0) {
            _transferTokens(src, feeRecipient, buySellTax);
        }

        return true;
    }

    function approve(address spender, uint rawAmount) external returns (bool) {
        allowances[msg.sender][spender] = rawAmount;
        emit Approval(msg.sender, spender, rawAmount);
        return true;
    }

    function allowance(address owner, address spender) external view returns (uint) {
        return allowances[owner][spender];
    }

    function getPrice() public pure returns (uint) {
        // Placeholder for actual price fetching logic
        return 0; // This should be replaced with actual logic to fetch the price
    }

    function getCirculatingSupply() public view returns (uint) {
        // Placeholder for actual circulating supply calculation
        return totalSupply; // This should be replaced with actual logic to calculate circulating supply
    }

    function _transferTokens(address src, address dst, uint256 amount) internal {
        require(src != address(0), "DexFlow::_transferTokens: transfer from the zero address");
        require(dst != address(0), "DexFlow::_transferTokens: transfer to the zero address");

        balances[src] = balances[src].sub(amount);
        balances[dst] = balances[dst].add(amount);
        emit Transfer(src, dst, amount);
    }
}