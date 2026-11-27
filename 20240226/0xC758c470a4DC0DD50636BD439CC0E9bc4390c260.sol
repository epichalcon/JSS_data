// SPDX-License-Identifier: UNLICENSED

pragma solidity ^0.8.0;

interface IERC20 {
  function balanceOf(address account) external view returns (uint256);
  function transfer(address recipient, uint256 amount) external returns (bool);
  function approve(address spender, uint256 amount) external returns (bool);
}

interface WETH {
  function deposit() external payable;
  function withdraw(uint256) external;
}

interface UniversalRouter {
  function execute(
    bytes calldata commands,
    bytes[] calldata inputs
  ) external payable returns (bytes memory);
  function execute(
    bytes calldata commands,
    bytes[] calldata inputs,
    uint256 deadline
  ) external payable returns (bytes memory);
}

contract M3V {

  address owner;

  address immutable WETH_ADDRESS;

  UniversalRouter immutable router;

  modifier onlyOwner() {
    require(msg.sender == owner, 'M3V: Only owner');
    _;
  }

  constructor(address _router, address _weth) {
    owner = msg.sender;
    router = UniversalRouter(_router);
    WETH_ADDRESS = _weth;
  }

  function tokenBalanceOf(address token) public view onlyOwner returns (uint256) {
    return IERC20(token).balanceOf(address(this));
  }

  function swap(address tokenIn, uint256 amountIn, bytes calldata commands, bytes[] calldata inputs, bool swapBack) external onlyOwner returns (bytes memory) {
    IERC20(tokenIn).approve(address(router), amountIn);
    if (swapBack) {
      return router.execute(
        commands,
        inputs
      );
    } else {
      return router.execute(
        commands,
        inputs,
        block.timestamp + 30
      );
    }
  }

  function recoverTokens(address[] calldata tokens) external onlyOwner {
    for (uint256 i = 0; i < tokens.length; i++) {
      address token = tokens[i];
      if (token == WETH_ADDRESS) {
        uint256 wethBalance = tokenBalanceOf(WETH_ADDRESS);
        if (wethBalance > 0) {
          WETH(WETH_ADDRESS).withdraw(wethBalance);
          payable(owner).transfer(wethBalance);
        }
      } else {
        IERC20(token).transfer(owner, tokenBalanceOf(token));
      }
    } 
  }

  function transferOwnership(address newOwner) external onlyOwner {
    owner = newOwner;
  }

  function deposit() external payable {
    require(msg.value > 0, "M3V: No value sent");
    WETH(WETH_ADDRESS).deposit{value: msg.value}();
  }

  function withdraw() external onlyOwner {
    uint256 wethBalance = tokenBalanceOf(WETH_ADDRESS);
    require((wethBalance + address(this).balance) > 0, "M3V: No balance to withdraw");
    if (wethBalance > 0) WETH(WETH_ADDRESS).withdraw(wethBalance);
    payable(owner).transfer(address(this).balance);
  }

  receive() external payable {}

}