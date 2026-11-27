// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

interface IERC20 {
    function transferFrom(address sender, address recipient, uint256 amount) external returns (bool);
    function transfer(address recipient, uint256 amount) external returns (bool);
    function balanceOf(address account) external view returns (uint256);
}

contract Bonding404 {
    address public admin;
    IERC20 public ohmToken;
    IERC20 public paymentToken;
    uint256 public bondPrice;
    uint256 public bondDuration;
    mapping(address => uint256) public bondInfo;

    event BondCreated(address indexed user, uint256 amount, uint256 price, uint256 duration);
    event BondRedeemed(address indexed user, uint256 amount);

    modifier onlyAdmin() {
        require(msg.sender == admin, "Bonding: Caller is not the admin");
        _;
    }

    constructor(address _ohmToken, address _paymentToken, uint256 _bondPrice, uint256 _bondDuration) {
        admin = msg.sender;
        ohmToken = IERC20(_ohmToken);
        paymentToken = IERC20(_paymentToken);
        bondPrice = _bondPrice;
        bondDuration = _bondDuration;
    }

    function setBondParameters(uint256 _newPrice, uint256 _newDuration) external onlyAdmin {
        bondPrice = _newPrice;
        bondDuration = _newDuration;
    }

    function createBond(uint256 _paymentAmount) external {
        require(_paymentAmount >= bondPrice, "Bonding: Payment amount is less than bond price");
        require(paymentToken.transferFrom(msg.sender, address(this), _paymentAmount), "Bonding: Transfer failed");
        uint256 bondAmount = _paymentAmount / bondPrice;
        bondInfo[msg.sender] = bondAmount;
        emit BondCreated(msg.sender, bondAmount, bondPrice, bondDuration);
    }

    function redeemBond() external {
        uint256 bondAmount = bondInfo[msg.sender];
        require(bondAmount > 0, "Bonding: No bond to redeem");
        require(ohmToken.transfer(msg.sender, bondAmount), "Bonding: Transfer failed");
        bondInfo[msg.sender] = 0;
        emit BondRedeemed(msg.sender, bondAmount);
    }

    function changeAdmin(address _newAdmin) external onlyAdmin {
        admin = _newAdmin;
    }
}