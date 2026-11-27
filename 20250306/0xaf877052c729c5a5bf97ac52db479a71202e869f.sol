/**
 *Submitted for verification at Etherscan.io on 2023-10-07
 */

//SPDX-License-Identifier: MIT Licensed
pragma solidity ^0.8.10;

interface IERC20 {
    function name() external view returns (string memory);

    function symbol() external view returns (string memory);

    function decimals() external view returns (uint8);

    function totalSupply() external view returns (uint256);

    function balanceOf(address owner) external view returns (uint256);

    function allowance(address owner, address spender)
        external
        view
        returns (uint256);

    function approve(address spender, uint256 value) external;

    function transfer(address to, uint256 value) external;

    function transferFrom(
        address from,
        address to,
        uint256 value
    ) external;

    event Approval(
        address indexed owner,
        address indexed spender,
        uint256 value
    );
    event Transfer(address indexed from, address indexed to, uint256 value);
}

interface AggregatorV3Interface {
    function decimals() external view returns (uint8);

    function description() external view returns (string memory);

    function version() external view returns (uint256);

    function getRoundData(uint80 _roundId)
        external
        view
        returns (
            uint80 roundId,
            int256 answer,
            uint256 startedAt,
            uint256 updatedAt,
            uint80 answeredInRound
        );

    function latestRoundData()
        external
        view
        returns (
            uint80 roundId,
            int256 answer,
            uint256 startedAt,
            uint256 updatedAt,
            uint80 answeredInRound
        );
}

contract TRD_Presale {
    IERC20 public Token;
    IERC20 public USDT = IERC20(0xdAC17F958D2ee523a2206206994597C13D831ec7);

    AggregatorV3Interface public priceFeeD;

    struct Phase {
        uint256 tokensToSell;
        uint256 totalSoldTokens;
        uint256 tokenPerUsdPrice;
    }
    mapping(uint256 => Phase) public phases;

    // Stats
    uint256 public totalStages;
    uint256 public currentStage;
    address payable public owner;
    uint256 public totalUsers;
    uint256 public soldToken;
    uint256 public totalSupply = 18_000_000_000 ether;
    uint256 public amountRaised;
    uint256 public amountRaisedOverall;
    uint256 public amountRaisedUSDT;
    address payable public fundReceiver;
    uint256 public presalePhase;
    uint256 public vestingStartTime;
    bool public isVestingStarted;

    uint256 public refPercent = 50;

    bool public isPresaleEnded;
    bool public presaleStatus;
    bool public enableClaim;

    uint256 public vestingPercentage = 10e10;
    uint256 public totalClaimCycles = 10;
    uint256 public percentDivider = 100e10;
    uint256 public vestingTime = 15 days;
    uint256[] public tokenPerUsdPrice = [
        500000000000000000000,
        333333333333333333333,
        250000000000000000000,
        166666666666666666666,
        125000000000000000000,
        100000000000000000000,
        83333333333333333333,
        71428571428571428571,
        58823529411764705882,
        50000000000000000000,
        40000000000000000000
    ];
    uint256[] public tokensToSell = [
        1_000_000_000 * 10**18,
        1_500_000_000 * 10**18,
        2_000_000_000 * 10**18,
        2_500_000_000 * 10**18,
        2_500_000_000 * 10**18,
        2_000_000_000 * 10**18,
        1_500_000_000 * 10**18,
        1_250_000_000 * 10**18,
        1_000_000_000 * 10**18,
        750_000_000 * 10**18,
        500_000_000 * 10**18
    ];

    struct user {
        uint256 native_balance;
        uint256 eth_usdt_balance;
        uint256 usdt_balance;
        uint256 ref_reward;
        uint256 token_bonus;
        uint256 claimedAmount;
        uint256 claimCount;
        uint256 activePercentAmount;
        uint256 claimAbleAmount;
        uint256 claimedVestingAmount;
        uint256 lastClaimTime;
    }
    struct bonus {
        uint256 token_bonus;
        uint256 claimed_bonus;
        uint256 level;
    }
    mapping(address => uint256) public referralCount;
    mapping(address => bonus) public Bonus;
    mapping(address => user) public users;
    mapping(address => uint256) public wallets;

    modifier onlyOwner() {
        require(msg.sender == owner, "PRESALE: Not an owner");
        _;
    }

    event BuyToken(address indexed _user, uint256 indexed _amount);
    event ClaimToken(address indexed _user, uint256 indexed _amount);
    event ClaimBonus(address indexed _user, uint256 indexed _amount);
    event UpdatePrice(uint256 _oldPrice, uint256 _newPrice);
    event UpdateBonusValue(uint256 _oldValue, uint256 _newValue);
    event UpdateRefPercent(uint256 _oldPercent, uint256 _newPercent);

    event OwnershipTransferred(
        address indexed previousOwner,
        address indexed newOwner
    );

    constructor(address _feeReceiver) {
        fundReceiver = payable(_feeReceiver);
        Token = IERC20(0xfD9DEE445030Af02669365b39Acb2136abF29B56);
        owner = payable(msg.sender);
        priceFeeD = AggregatorV3Interface(
            0x5f4eC3Df9cbd43714FE2740f5E3616155c5b8419
        );
        for (uint256 i = 0; i < tokensToSell.length; i++) {
            phases[i].tokensToSell = tokensToSell[i];
            phases[i].tokenPerUsdPrice = tokenPerUsdPrice[i];
        }
        totalStages = tokensToSell.length;
    }

    receive() external payable {}

    // update a presale
    function updatePresale(
        uint256 _phaseId,
        uint256 _tokensToSell,
        uint256 _tokenPerUsdPrice
    ) public onlyOwner {
        require(phases[_phaseId].tokensToSell > 0, "presale don't exist");
        phases[_phaseId].tokensToSell = _tokensToSell;
        phases[_phaseId].tokenPerUsdPrice = _tokenPerUsdPrice;
    }

    // to get real time price of Eth
    function getLatestPrice() public view returns (uint256) {
        (, int256 price, , , ) = priceFeeD.latestRoundData();
        return uint256(price);
    }

    // to buy token during preSale time with Eth => for web3 use

    function buyToken(address _refAddress) public payable {
        require(_refAddress != msg.sender, "You can't ref yourself");
        require(!isPresaleEnded, "Presale ended!");
        require(presaleStatus, " Presale is Paused, check back later");

        uint256 numberOfTokens;
        uint256 equivalentUSDT;
        numberOfTokens = nativeToToken(msg.value, currentStage);
        require(
            phases[currentStage].totalSoldTokens + numberOfTokens <=
                phases[currentStage].tokensToSell,
            "Phase Sold Out!"
        );
        if (_refAddress != address(0)) {
            referralCount[_refAddress] += 1;
            users[_refAddress].ref_reward +=
                (numberOfTokens * refPercent) /
                1000;
        }
        soldToken = soldToken + (numberOfTokens);
        phases[currentStage].totalSoldTokens += numberOfTokens;
        amountRaised = amountRaised + (msg.value);
        equivalentUSDT = nativeToUsd(msg.value);
        amountRaisedOverall = amountRaisedOverall + equivalentUSDT;

        users[msg.sender].eth_usdt_balance += equivalentUSDT;
        users[msg.sender].native_balance += msg.value;
        users[msg.sender].claimAbleAmount += numberOfTokens;
        addUserBonus(users[msg.sender].claimAbleAmount, msg.sender);
    }

    // to buy token during preSale time with USDT => for web3 use
    function buyTokenUSDT(uint256 amount, address _refAddress) public {
        require(_refAddress != msg.sender, "You can't ref yourself");
        require(!isPresaleEnded, "Presale ended!");
        require(presaleStatus, " Presale is Paused, check back later");

        USDT.transferFrom(msg.sender, fundReceiver, amount);

        uint256 numberOfTokens;
        numberOfTokens = usdtToToken(amount, currentStage);
        require(
            phases[currentStage].totalSoldTokens + numberOfTokens <=
                phases[currentStage].tokensToSell,
            "Phase Sold Out!"
        );
        if (_refAddress != address(0)) {
            referralCount[_refAddress] += 1;
            users[_refAddress].ref_reward +=
                (numberOfTokens * refPercent) /
                1000;
            users[_refAddress].claimAbleAmount +=
                (numberOfTokens * refPercent) /
                1000;
        }
        soldToken = soldToken + (numberOfTokens);
        phases[currentStage].totalSoldTokens += numberOfTokens;
        amountRaisedUSDT = amountRaisedUSDT + (amount);
        amountRaisedOverall = amountRaisedOverall + (amount);
        users[msg.sender].usdt_balance += amount;
        users[msg.sender].claimAbleAmount += numberOfTokens;
        addUserBonus(users[msg.sender].claimAbleAmount, msg.sender);
    }

    function addUserBonus(uint256 currentUsrTokens, address _user) internal {
        if (
            currentUsrTokens >= 50_000 ether &&
            currentUsrTokens <= 100_000 ether
        ) {
            Bonus[_user].token_bonus = (currentUsrTokens * 10) / 100;
            Bonus[_user].level = 1;
            users[_user].claimAbleAmount += Bonus[_user].token_bonus;
        } else if (
            currentUsrTokens > 100_000 ether &&
            currentUsrTokens <= 200_000 ether
        ) {
            users[_user].claimAbleAmount -= Bonus[_user].token_bonus;
            Bonus[_user].token_bonus = (currentUsrTokens * 15) / 100;
            Bonus[_user].level = 2;
            users[_user].claimAbleAmount += Bonus[_user].token_bonus;
        } else if (
            currentUsrTokens > 200_000 ether &&
            currentUsrTokens <= 500_000 ether
        ) {
            users[_user].claimAbleAmount -= Bonus[_user].token_bonus;
            Bonus[_user].token_bonus = (currentUsrTokens * 20) / 100;
            Bonus[_user].level = 3;
            users[_user].claimAbleAmount += Bonus[_user].token_bonus;
        } else if (
            currentUsrTokens > 500_000 ether &&
            currentUsrTokens <= 750_000 ether
        ) {
            users[_user].claimAbleAmount -= Bonus[_user].token_bonus;
            Bonus[_user].token_bonus = (currentUsrTokens * 30) / 100;
            Bonus[_user].level = 4;
            users[_user].claimAbleAmount += Bonus[_user].token_bonus;
        } else if (
            currentUsrTokens > 750_000 ether &&
            currentUsrTokens <= 1_000_000 ether
        ) {
            users[_user].claimAbleAmount -= Bonus[_user].token_bonus;
            Bonus[_user].token_bonus = (currentUsrTokens * 40) / 100;
            Bonus[_user].level = 5;
            users[_user].claimAbleAmount += Bonus[_user].token_bonus;
        } else if (
            currentUsrTokens > 1_000_000 ether &&
            currentUsrTokens <= 2_500_000 ether
        ) {
            users[_user].claimAbleAmount -= Bonus[_user].token_bonus;
            Bonus[_user].token_bonus = (currentUsrTokens * 50) / 100;
            Bonus[_user].level = 6;
            users[_user].claimAbleAmount += Bonus[_user].token_bonus;
        } else if (currentUsrTokens > 5_000_000 ether) {
            users[_user].claimAbleAmount -= Bonus[_user].token_bonus;
            Bonus[_user].token_bonus = (currentUsrTokens * 100) / 100;
            Bonus[_user].level = 7;
            users[_user].claimAbleAmount += Bonus[_user].token_bonus;
        }
    }

    function claimVesting() public returns (bool) {
        uint256 amount = users[msg.sender].claimAbleAmount;
        require(amount > 0, "No claimable amount");
        require(enableClaim == true, "Presale : Claim not active yet");
        require(address(Token) != address(0), "Presale token address not set");
        require(
            amount <= Token.balanceOf(address(this)),
            "Not enough tokens in the contract"
        );
        require(isVestingStarted, "Claim is not enable");
        uint256 transferAmount;
        if (users[msg.sender].claimCount == 0) {
            users[msg.sender].activePercentAmount =
                (amount * vestingPercentage) /
                percentDivider;
        }
        if (
            users[msg.sender].claimAbleAmount >=
            users[msg.sender].activePercentAmount
        ) {
            uint256 duration = block.timestamp - vestingStartTime;
            uint256 multiplier = duration / vestingTime;
            if (multiplier > totalClaimCycles) {
                multiplier = totalClaimCycles;
            }
            uint256 _amount = multiplier *
                users[msg.sender].activePercentAmount;
            transferAmount = _amount - users[msg.sender].claimedVestingAmount;
            require(transferAmount > 0, "Please wait till next claim");
            IERC20(Token).transfer(msg.sender, transferAmount);
            users[msg.sender].claimAbleAmount -= transferAmount;
            users[msg.sender].claimedVestingAmount += transferAmount;
            users[msg.sender].claimedAmount += transferAmount;
            users[msg.sender].claimCount++;
        } else {
            uint256 duration = block.timestamp - vestingStartTime;
            uint256 multiplier = duration / vestingTime;
            if (multiplier > totalClaimCycles + 1) {
                transferAmount = users[msg.sender].claimAbleAmount;
                require(transferAmount > 0, "Please wait till next claim");
                IERC20(Token).transfer(msg.sender, transferAmount);
                users[msg.sender].claimAbleAmount -= transferAmount;
                users[msg.sender].claimedAmount += transferAmount;
                users[msg.sender].claimedVestingAmount += transferAmount;
                users[msg.sender].claimCount++;
            } else {
                revert("Wait for next claiim");
            }
        }
        users[msg.sender].lastClaimTime = block.timestamp;
        return true;
    }

    function endPresale() external onlyOwner {
        isPresaleEnded = true;
    }

    function EnableClaim(bool _state) external onlyOwner {
        enableClaim = _state;
        vestingStartTime = block.timestamp;
        isVestingStarted = true;
    }

    function setPresaleStatus(bool _status) external onlyOwner {
        presaleStatus = _status;
    }

    // Eth to USD
    function nativeToUsd(uint256 _amount) public view returns (uint256) {
        uint256 nativeTousd = (_amount * (getLatestPrice())) / (1e20);
        return nativeTousd;
    }

    // to check number of token for given Eth
    function nativeToToken(uint256 _amount, uint256 phaseId)
        public
        view
        returns (uint256)
    {
        uint256 ethToUsd = (_amount * (getLatestPrice())) / (1 ether);
        uint256 numberOfTokens = (ethToUsd * phases[phaseId].tokenPerUsdPrice) /
            (1e8);
        return numberOfTokens;
    }

    // to check number of token for given usdt
    function usdtToToken(uint256 _amount, uint256 phaseId)
        public
        view
        returns (uint256)
    {
        uint256 numberOfTokens = (_amount * phases[phaseId].tokenPerUsdPrice) /
            (1e6);
        return numberOfTokens;
    }

    // transfer ownership
    function changeOwner(address payable _newOwner) external onlyOwner {
        require(
            _newOwner != address(0),
            "Ownable: new owner is the zero address"
        );
        address _oldOwner = owner;
        owner = _newOwner;

        emit OwnershipTransferred(_oldOwner, _newOwner);
    }

    // funtion is used to change the stage of presale
    function setCurrentStage(uint256 _stageNum) public onlyOwner {
        currentStage = _stageNum;
    }

    // change tokens
    function changeToken(address _token) external onlyOwner {
        Token = IERC20(_token);
    }

    //change USDT
    function changeUSDT(address _USDT) external onlyOwner {
        USDT = IERC20(_USDT);
    }

    // to draw funds for liquidity
    function transferFunds(uint256 _value) external onlyOwner {
        fundReceiver.transfer(_value);
    }

    // to draw out tokens
    function transferTokens(IERC20 token, uint256 _value) external onlyOwner {
        token.transfer(msg.sender, _value);
    }
}