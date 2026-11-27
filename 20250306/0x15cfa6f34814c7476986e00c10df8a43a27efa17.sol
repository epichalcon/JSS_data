// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

library SafeMath {
    function tryAdd(
        uint256 a,
        uint256 b
    ) internal pure returns (bool, uint256) {
        unchecked {
            uint256 c = a + b;
            if (c < a) return (false, 0);
            return (true, c);
        }
    }

    function trySub(
        uint256 a,
        uint256 b
    ) internal pure returns (bool, uint256) {
        unchecked {
            if (b > a) return (false, 0);
            return (true, a - b);
        }
    }

    function tryMul(
        uint256 a,
        uint256 b
    ) internal pure returns (bool, uint256) {
        unchecked {
            if (a == 0) return (true, 0);
            uint256 c = a * b;
            if (c / a != b) return (false, 0);
            return (true, c);
        }
    }

    function tryDiv(
        uint256 a,
        uint256 b
    ) internal pure returns (bool, uint256) {
        unchecked {
            if (b == 0) return (false, 0);
            return (true, a / b);
        }
    }

    function tryMod(
        uint256 a,
        uint256 b
    ) internal pure returns (bool, uint256) {
        unchecked {
            if (b == 0) return (false, 0);
            return (true, a % b);
        }
    }

    function add(uint256 a, uint256 b) internal pure returns (uint256) {
        return a + b;
    }

    function sub(uint256 a, uint256 b) internal pure returns (uint256) {
        return a - b;
    }

    function mul(uint256 a, uint256 b) internal pure returns (uint256) {
        return a * b;
    }

    function div(uint256 a, uint256 b) internal pure returns (uint256) {
        return a / b;
    }

    function mod(uint256 a, uint256 b) internal pure returns (uint256) {
        return a % b;
    }

    function sub(
        uint256 a,
        uint256 b,
        string memory errorMessage
    ) internal pure returns (uint256) {
        unchecked {
            require(b <= a, errorMessage);
            return a - b;
        }
    }

    function div(
        uint256 a,
        uint256 b,
        string memory errorMessage
    ) internal pure returns (uint256) {
        unchecked {
            require(b > 0, errorMessage);
            return a / b;
        }
    }

    function mod(
        uint256 a,
        uint256 b,
        string memory errorMessage
    ) internal pure returns (uint256) {
        unchecked {
            require(b > 0, errorMessage);
            return a % b;
        }
    }
}

pragma solidity ^0.8.0;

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
    event Transfer(address indexed from, address indexed to, uint256 value);
    event Approval(
        address indexed owner,
        address indexed spender,
        uint256 value
    );
}

pragma solidity ^0.8.0;

abstract contract Context {
    function _msgSender() internal view virtual returns (address) {
        return msg.sender;
    }

    function _msgData() internal view virtual returns (bytes calldata) {
        return msg.data;
    }
}

pragma solidity ^0.8.0;

abstract contract Ownable is Context {
    address private _owner;

    event OwnershipTransferred(
        address indexed previousOwner,
        address indexed newOwner
    );

    constructor() {
        _transferOwnership(_msgSender());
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

pragma solidity ^0.8.0;

contract OwnerWithdrawable is Ownable {
    using SafeMath for uint256;
    using SafeERC20 for IERC20;

    receive() external payable {}

    fallback() external payable {}

    function withdraw(address token, uint256 amt) public onlyOwner {
        IERC20(token).safeTransfer(msg.sender, amt);
    }

    function withdrawAll(address token) public onlyOwner {
        uint256 amt = IERC20(token).balanceOf(address(this));
        withdraw(token, amt);
    }

    function withdrawCurrency(uint256 amt) public onlyOwner {
        payable(msg.sender).transfer(amt);
    }

    // function deposit(address token, uint256 amt) public onlyOwner {
    //     uint256 allowance = IERC20(token).allowance(msg.sender, address(this));
    //     require(allowance >= amt, "Check the token allowance");
    //     IERC20(token).transferFrom(owner(), address(this), amt);
    // }
}

pragma solidity ^0.8.0;

library Address {
    function isContract(address account) internal view returns (bool) {
        uint256 size;
        assembly {
            size := extcodesize(account)
        }
        return size > 0;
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
        return functionCall(
            target,
            data,
            "Address: low-level call failed"
        );
    }

    function functionCall(
        address target,
        bytes memory data,
        string memory errorMessage
    ) internal returns (bytes memory) {
        return functionCallWithValue(
            target,
            data,
            0,
            errorMessage
        );
    }

    function functionCallWithValue(
        address target,
        bytes memory data,
        uint256 value
    ) internal returns (bytes memory) {
        return functionCallWithValue(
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
            // Look for revert reason and bubble it up if present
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

    function safeTransfer(
        IERC20 token, 
        address to, 
        uint256 value
    ) internal {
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

    function _callOptionalReturn(
        IERC20 token, 
        bytes memory data
    ) private {
        bytes memory returndata = address(token).functionCall(
            data, 
            "SafeERC20: low-level call failed"
        );
        if (returndata.length > 0) {
            // 반환값이 false면 실패로 간주
            require(
                abi.decode(returndata, (bool)), 
                "SafeERC20: ERC20 operation did not succeed"
            );
        }
    }
}

pragma solidity ^0.8.0;

interface IERC20Metadata is IERC20 {
    function name() external view returns (string memory);
    function symbol() external view returns (string memory);
    function decimals() external view returns (uint8);
}

/* =================================
 * ============ PresaleV2 ==========
 * ================================= */
contract PresaleV2 is OwnerWithdrawable {
    using SafeMath for uint256;
    using SafeERC20 for IERC20;
    using SafeERC20 for IERC20Metadata;

    /*  
     * [1] 첫 번째 스니펫에서 사용하던 상태변수
     */
    // 여러 결제 수단(ERC20, ETH)을 처리하기 위한 로직
    mapping(address => bool) public payableTokens;   // 결제 가능 토큰 주소 목록
    mapping(address => uint256) public tokenPrices;  // 결제 토큰별 가격
    uint256 public rate;                             // ETH 결제 시 가격
    bool public saleStatus;                          // 프리세일 On/Off (true면 판매 중)

    uint256 public totalTokensforSale;  // 판매 가능한 총 토큰 수
    uint256 public totalTokensSold;     // 총 판매된 토큰 수

    // 실제 판매할 토큰(= 두 번째 스니펫의 distributionTokenAddress와 같은 개념)
    address public saleToken;           
    uint public saleTokenDec;           // saleToken의 decimals (별도 기록: 계산용)

    // 구매자 목록 및 구매량
    address[] public buyers;
    struct BuyerDetails {
        uint amount;       // 구매/적립된 토큰 수
        bool exists;       // 해당 address가 이미 구매한 적 있는지
        bool hasClaimed;   // [추가] 이미 claim() 했는지 여부
    }
    mapping(address => BuyerDetails) public buyersDetails;
    uint256 public totalBuyers;

    // 레퍼럴 시스템
    // buyToken()에서 레퍼럴 주소 입력 시 본인 구매량의 5%를 레퍼럴에게 적립
    // (실 토큰 배분은 claim() 시점에)

    /*  
     * [2] 두 번째 스니펫 기능(Claim, Presale 종료, Unsold 토큰 회수 등) 추가
     */
    bool public presaleEnded; // presale이 완전히 종료되었는지 (endPresale 호출로 true)

    // 이벤트
    event PresaleEnded(uint256 timestamp);
    event TokensPurchased(address indexed buyer, uint256 amount);
    event TokensClaimed(address indexed claimer, uint256 amount);

    constructor() {
        saleStatus = false;   // 초기에 판매 중지 상태
        presaleEnded = false; // 아직 Presale 최종 종료는 아님
    }

    /*  
     * [3] 첫 번째 스니펫의 기본 로직: 
     *     saleToken, rate, etc. 설정
     */
    function setSaleToken(
        uint256 _decimals,
        uint256 _totalTokensforSale,
        uint256 _rate,
        bool _saleStatus
    ) external onlyOwner {
        require(_rate != 0, "Rate cannot be zero");
        rate = _rate;
        saleStatus = _saleStatus;
        saleTokenDec = _decimals;
        totalTokensforSale = _totalTokensforSale;
    }

    // 멀티 토큰 결제용
    function addPayableTokens(
        address[] memory _tokens,
        uint256[] memory _prices
    ) external onlyOwner {
        require(
            _tokens.length == _prices.length,
            "tokens & prices length mismatch"
        );
        for (uint256 i = 0; i < _tokens.length; i++) {
            require(_prices[i] != 0, "Price cannot be zero");
            payableTokens[_tokens[i]] = true;
            tokenPrices[_tokens[i]] = _prices[i];
        }
    }

    // 특정 토큰의 결제 허용/비허용 스위치
    function payableTokenStatus(
        address _token,
        bool _status
    ) external onlyOwner {
        require(payableTokens[_token] != _status);
        payableTokens[_token] = _status;
    }

    // 멀티 토큰 가격 업데이트 (ETH rate도 함께 수정 가능)
    function updateTokenRate(
        address[] memory _tokens,
        uint256[] memory _prices,
        uint256 _rate
    ) external onlyOwner {
        require(
            _tokens.length == _prices.length,
            "tokens & prices length mismatch"
        );
        
        // 새 ETH rate가 0이 아니라면 업데이트
        if (_rate != 0) {
            rate = _rate;
        }
        
        // 각 토큰 가격 업데이트
        for (uint256 i = 0; i < _tokens.length; i++) {
            require(payableTokens[_tokens[i]] == true, "Not allowed token");
            require(_prices[i] != 0, "Price cannot be zero");
            tokenPrices[_tokens[i]] = _prices[i];
        }
    }

    /*  
     * [4] Presale 일시중지/종료 등 관련 함수
     *     - 원래 첫 번째 스니펫엔 stopSale(), resumeSale()이 있었지만
     *       여기서는 Presale이 완전히 종료(endPresale)되면 되돌릴 수 없도록 변경.
     */

    // 판매 일시중지 (잠깐 Off)
    function stopSale() external onlyOwner {
        require(!presaleEnded, "Presale: already ended");
        saleStatus = false;
    }

    // 판매 재개
    function resumeSale() external onlyOwner {
        require(!presaleEnded, "Presale: already ended");
        saleStatus = true;
    }

    // **최종** Presale 종료 -> 더 이상 재개 불가
    function endPresale() external onlyOwner {
        require(!presaleEnded, "Presale: already ended");
        // 판매 중지 + Presale 완전 종료
        saleStatus = false;
        presaleEnded = true;
        emit PresaleEnded(block.timestamp);
    }

    /*  
     * [5] 실제 결제 -> 구매 처리 (첫 번째 스니펫 로직 + 두 번째 스니펫의 이벤트)
     *     - 레퍼럴 5% 추가
     */
    function getTokenAmount(
        address token,
        uint256 amount
    ) public view returns (uint256) {
        uint256 amtOut;
        if (token != address(0)) {
            require(payableTokens[token], "Token not allowed");
            uint256 price = tokenPrices[token];
            uint256 tokenDecimals = IERC20Metadata(token).decimals();
            // (입력금액 * (10^(saleTokenDec - payTokenDec))) / price
            amtOut = amount.mul(10 ** (saleTokenDec - tokenDecimals)).div(price);
        } else {
            // ETH 결제
            amtOut = amount.mul(10 ** saleTokenDec).div(rate);
        }
        return amtOut;
    }

    function transferETH() private {
        payable(owner()).transfer(msg.value);
    }

    function transferToken(address _token, uint256 _amount) private {
        IERC20(_token).safeTransferFrom(
            msg.sender,
            owner(),
            _amount
        );
    }

    function buyToken(
        address _token,
        uint256 _amount,
        address _referral
    ) external payable {
        require(!presaleEnded, "Presale: already ended");
        require(saleStatus, "Presale: not active");

        // [1] 구매할 saleTokenAmt 계산
        uint256 saleTokenAmt = (_token != address(0))
            ? getTokenAmount(_token, _amount)
            : getTokenAmount(address(0), msg.value);

        require(saleTokenAmt != 0, "Amount is 0");

        // [2] 레퍼럴 보너스(5%) 계산
        uint256 referralBonus = 0;
        if (_referral != address(0) && _referral != msg.sender) {
            referralBonus = saleTokenAmt.mul(5).div(100);
        }

        // [3] 토큰 소진량 확인
        require(
            totalTokensSold.add(saleTokenAmt).add(referralBonus) 
                <= totalTokensforSale,
            "Not enough tokens for sale"
        );

        // [4] 사용자 결제 수행
        if (_token != address(0)) {
            IERC20(_token).safeTransferFrom(
                msg.sender,
                address(this),  // 배포된 PresaleV2의 컨트랙트로 받는다고 가정
                _amount
            );
        } else {
            transferETH();
        }

        // [5] 판매량 증가
        totalTokensSold = totalTokensSold.add(saleTokenAmt).add(referralBonus);

        // [6] 구매자 기록
        if (!buyersDetails[msg.sender].exists) {
            buyersDetails[msg.sender].exists = true;
            buyers.push(msg.sender);
            totalBuyers = totalBuyers.add(1);
        }
        buyersDetails[msg.sender].amount = 
            buyersDetails[msg.sender].amount.add(saleTokenAmt);

        // [7] 레퍼럴 보너스 기록
        if (referralBonus > 0) {
            if (!buyersDetails[_referral].exists) {
                buyersDetails[_referral].exists = true;
                buyers.push(_referral);
                totalBuyers = totalBuyers.add(1);
            }
            buyersDetails[_referral].amount =
                buyersDetails[_referral].amount.add(referralBonus);
        }

        emit TokensPurchased(msg.sender, saleTokenAmt);
    }

    /*  
     * [6] 구매자들이 Presale 종료 후 claim() 함수를 통해 실 토큰을 수령
     *     두 번째 스니펫 로직 기반
     */
    function claim() external {
        require(presaleEnded, "Presale: not ended yet");
        require(saleToken != address(0), "Sale token not set");

        BuyerDetails storage buyer = buyersDetails[msg.sender];
        uint256 amount = buyer.amount;
        require(amount > 0, "No tokens to claim");
        require(!buyer.hasClaimed, "Already claimed");

        // 실 토큰 전송 (컨트랙트가 충분한 토큰 보유해야 함)
        IERC20(saleToken).transfer(msg.sender, amount);
        
        // 수령 처리
        buyer.hasClaimed = true;

        emit TokensClaimed(msg.sender, amount);
    }

    /*  
     * [7] Presale 종료 후, 남은 토큰을 오너가 회수
     *     두 번째 스니펫 로직 기반
     */
    function withdrawUnsoldTokens() external onlyOwner {
        require(presaleEnded, "Presale: not ended yet");
        require(saleToken != address(0), "Sale token not set");

        // 컨트랙트에 남아있는 토큰 - 이미 할당된(totalTokensSold) 양
        uint256 unsoldTokens = 
            IERC20(saleToken).balanceOf(address(this)).sub(totalTokensSold);
        require(unsoldTokens > 0, "No unsold tokens to withdraw");

        IERC20(saleToken).transfer(owner(), unsoldTokens);
    }

    /*  
     * [8] Presale가 끝나기 전에, 미리 SaleToken을 컨트랙트로 입금하는 함수 (오너가 호출)
     *     => 컨트랙트가 구매자들 claim() 호출에 응답할 수 있도록
     */
    function depositSaleTokens(uint256 amount) external onlyOwner {
        require(saleToken != address(0), "Sale token not set");
        IERC20(saleToken).transferFrom(_msgSender(), address(this), amount);
    }

    /*  
     * [9] 구매자 정보 조회 함수 (페이지네이션)
     */
    struct BuyerAmount {
        uint amount;
        address buyer;
    }

    function buyersAmountList(
        uint _from,
        uint _to
    ) external view returns (BuyerAmount[] memory) {
        require(_from < _to, "_from should be less than _to");
        uint to = _to > totalBuyers ? totalBuyers : _to;
        uint from = _from > totalBuyers ? totalBuyers : _from;

        BuyerAmount[] memory buyersAmt = new BuyerAmount[](to - from);
        for (uint i = from; i < to; i++) {
            buyersAmt[i - from].amount = buyersDetails[ buyers[i] ].amount;
            buyersAmt[i - from].buyer = buyers[i];
        }
        return buyersAmt;
    }
}