# pragma version 0.4.0

"""
@title MorphoSelfLiquidation
@author pastelfork
@license MIT
@notice Contract that enables self-liquidation of Morpho positions through flash loans
"""

from ethereum.ercs import IERC20

struct Position:
    supplyShares: uint256
    borrowShares: uint128
    collateral: uint128

struct MarketParams:
    loanToken: address 
    collateralToken: address 
    oracle: address 
    irm: address 
    lltv: uint256

struct Market:
    totalSupplyAssets: uint128
    totalSupplyShares: uint128
    totalBorrowAssets: uint128
    totalBorrowShares: uint128
    lastUpdate: uint128
    fee: uint128

struct ExecutionParams:
    market_params: MarketParams
    position: Position
    onBehalf: address
    route_data: Bytes[4096]

interface Morpho:
    def flashLoan(token: address, assets: uint256, data: Bytes[5120]): nonpayable
    def repay(marketParams: MarketParams, assets: uint256, shares: uint256, onBehalf: address, data: Bytes[1]) -> (uint256, uint256): nonpayable
    def withdrawCollateral(marketParams: MarketParams, assets: uint256, onBehalf: address, receiver: address): nonpayable
    def isAuthorized(authorizer: address, authorized: address) -> bool: view
    def nonce(authorizer: address) -> uint256: view
    def idToMarketParams(id: bytes32) -> MarketParams: view
    def position(id: bytes32, user: address) -> Position: view
    def market(id: bytes32) -> Market: view

morpho_contract: public(immutable(Morpho))
router: public(immutable(address))

_morpho_approvals: HashMap[address, bool]
_router_approvals: HashMap[address, bool]

@deploy
def __init__(_morpho_contract: address, _router: address):
    """
    @notice Initializes the contract with Morpho and Odos router addresses
    @param _morpho_contract Address of the Morpho contract
    @param _router Address of the Odos router contract for token swaps
    """
    morpho_contract = Morpho(_morpho_contract)
    router = _router

@internal
def _approve_max(token: address, spender: address):
    """
    @notice Approves maximum amount of tokens to a spender
    @param token Address of the token to approve
    @param spender Address to approve spending for
    """
    assert extcall IERC20(token).approve(spender, max_value(uint256), default_return_value=True)

@internal
def _approve_to_morpho(token: address):
    """
    @notice Approves Morpho contract to spend tokens if not already approved
    @param token Address of the token to approve
    """
    is_approved: bool = self._morpho_approvals[token]
    if not is_approved:
        self._approve_max(token, morpho_contract.address)
        self._morpho_approvals[token] = True

@internal
def _approve_to_router(token: address):
    """
    @notice Approves router contract to spend tokens if not already approved
    @param token Address of the token to approve
    """
    is_approved: bool = self._router_approvals[token]
    if not is_approved:
        self._approve_max(token, router)
        self._router_approvals[token] = True

@external
def onMorphoFlashLoan(assets: uint256, data: Bytes[5120]):
    """
    @notice Callback function called by Morpho after flash loan is provided
    @param assets Amount of loan token flash loaned
    @param data Encoded ExecutionParams containing market params, position details and swap route
    """
    # Only callable by Morpho contract
    assert msg.sender == morpho_contract.address, "Only callable by Morpho contract"
    execution_params: ExecutionParams = empty(ExecutionParams)
    execution_params = abi_decode(data, (ExecutionParams))
    market_params: MarketParams = execution_params.market_params
    position: Position = execution_params.position
    # Approve loan token to Morpho contract
    self._approve_to_morpho(market_params.loanToken)
    borrowShares: uint256 = convert(position.borrowShares, uint256)
    # Repay loan token
    assetsRepaid: uint256 = 0
    sharesRepaid: uint256 = 0
    (assetsRepaid, sharesRepaid) = extcall morpho_contract.repay(
        market_params,
        0,
        borrowShares,
        execution_params.onBehalf,
        b""
    )
    collateral_amount: uint256 = convert(position.collateral, uint256)
    # Withdraw collateral
    extcall morpho_contract.withdrawCollateral(
        market_params,
        collateral_amount,
        execution_params.onBehalf,
        self
    )
    # Approve collateral token to router
    self._approve_to_router(market_params.collateralToken)
    # Call swap router, swap collateral for loan token up to repaid amount
    raw_call(router, execution_params.route_data)

    # Get collateral token balance
    collateral_token_balance: uint256 = staticcall IERC20(market_params.collateralToken).balanceOf(self)
    if collateral_token_balance > 0:
        extcall IERC20(market_params.collateralToken).transfer(execution_params.onBehalf, collateral_token_balance)
    # Get loan token balance
    loan_token_balance: uint256 = staticcall IERC20(market_params.loanToken).balanceOf(self)
    if loan_token_balance > assets:
        extcall IERC20(market_params.loanToken).transfer(execution_params.onBehalf, loan_token_balance - assets)

    # Flashloan token has been approved prior to loan repayment

@external
def self_liquidate(id: bytes32, route_data: Bytes[4096]):
    """
    @notice Allows users to self-liquidate their Morpho position by repaying debt with flash loan and swapping collateral to cover debt
    @param id Morpho marketId
    @param route_data Odos swap route data for swapping collateral to loan token
    @dev Requires prior authorization to be granted to this contract by the user
    """
    # Only msg.sender can call this function with prior authorization granted to this contract
    assert staticcall morpho_contract.isAuthorized(msg.sender, self), "Unauthorized by msg.sender"
    # Check if user has valid position in market
    position: Position = staticcall morpho_contract.position(id, msg.sender)
    assert position.borrowShares > 0, "borrowShares not > 0"
    # Get the market state
    market: Market = staticcall morpho_contract.market(id)
    assert market.totalBorrowShares >= position.borrowShares, "totalBorrowShares < position.borrowShares"
    # Get market params
    market_params: MarketParams = staticcall morpho_contract.idToMarketParams(id)
    # Get loan_token balance in market
    loan_token_balance: uint256 = staticcall IERC20(market_params.loanToken).balanceOf(morpho_contract.address)
    execution_params: ExecutionParams = ExecutionParams(
        market_params=market_params,
        position=position,
        onBehalf=msg.sender,
        route_data=route_data
    )
    execution_data: Bytes[5120] = abi_encode(execution_params)
    extcall morpho_contract.flashLoan(market_params.loanToken, loan_token_balance, execution_data)