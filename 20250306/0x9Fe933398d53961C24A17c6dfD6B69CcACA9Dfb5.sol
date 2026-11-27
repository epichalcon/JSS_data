// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

interface IERC20 {
    function transfer(address recipient, uint256 amount) external returns (bool);
    function balanceOf(address account) external view returns (uint256);
    function approve(address spender, uint256 amount) external returns (bool);
    function transferFrom(
        address sender,
        address recipient,
        uint256 amount
    ) external returns (bool);
}

interface IUniswapV2Router {
    function getAmountsOut(uint256 amountIn, address[] calldata path) external view returns (uint256[] memory amounts);
    function swapExactETHForTokens(
        uint256 amountOutMin,
        address[] calldata path,
        address to,
        uint256 deadline
    ) external payable returns (uint256[] memory amounts);
    function swapExactTokensForETH(
        uint256 amountIn,
        uint256 amountOutMin,
        address[] calldata path,
        address to,
        uint256 deadline
    ) external returns (uint256[] memory amounts);
}

interface I1InchRouter {
    function swap(
        address tokenIn,
        address tokenOut,
        uint256 amountIn,
        uint256 amountOutMin,
        bytes calldata data
    ) external returns (uint256 amountOut);
}

contract TheTonCatV3 {
    address public owner;
    address public uniswapRouter;
    address public oneInchRouter;
    address public weth;
    address public uni;

    modifier onlyOwner() {
        require(msg.sender == owner, "Not the owner");
        _;
    }

constructor(address _uniswapRouter, address _oneInchRouter, address _weth, address _uni) {
    owner = msg.sender;
    uniswapRouter = _uniswapRouter;
    oneInchRouter = _oneInchRouter;
    weth = _weth;
    uni = _uni;
}


    function executeArbitrage(
        uint256 amountIn,
        uint256 oneInchPrice,
        bytes calldata oneInchDataBuy,
        bytes calldata oneInchDataSell
    ) external payable onlyOwner {
        require(msg.value == amountIn, "Incorrect ETH amount sent");

        uint256 uniswapPrice = getUniswapPrice(amountIn);

        if (uniswapPrice > oneInchPrice) {
            uint256 estimatedGasCost = tx.gasprice * 21000;
            if (uniswapPrice > oneInchPrice + estimatedGasCost) {
                uint256 uniBought = buyFrom1Inch(amountIn, oneInchDataBuy);
                sellOnUniswap(uniBought);
            }
        } else if (oneInchPrice > uniswapPrice) {
            uint256 estimatedGasCost = tx.gasprice * 21000;
            if (oneInchPrice > uniswapPrice + estimatedGasCost) {
                uint256 uniBought = buyFromUniswap(amountIn);
                sellOn1Inch(uniBought, oneInchDataSell);
            }
        }
    }

    function getUniswapPrice(uint256 amountIn) public view returns (uint256) {
        address[] memory path = new address[](2);
        path[0] = weth;
        path[1] = uni;

        uint256[] memory amounts = IUniswapV2Router(uniswapRouter).getAmountsOut(amountIn, path);
        return amounts[1];
    }

    function buyFromUniswap(uint256 amountIn) internal returns (uint256) {
       address[] memory path = new address[](2);
        path[0] = weth;
        path[1] = uni;

        uint256[] memory amounts = IUniswapV2Router(uniswapRouter).swapExactETHForTokens{value: amountIn}(
            1, // Min tokens received
            path,
            address(this),
            block.timestamp + 300
        );
        return amounts[1];
    }

    function sellOnUniswap(uint256 amountIn) internal {
        address[] memory path = new address[](2);
        path[0] = uni;
        path[1] = weth;

        IERC20(uni).approve(uniswapRouter, amountIn);
        IUniswapV2Router(uniswapRouter).swapExactTokensForETH(
            amountIn,
            1, // Min ETH received
            path,
            address(this),
            block.timestamp + 300
        );
    }

    function buyFrom1Inch(uint256 amountIn, bytes calldata data) internal returns (uint256) {
        IERC20(weth).approve(oneInchRouter, amountIn);
        uint256 amountOut = I1InchRouter(oneInchRouter).swap(
            weth,
            uni,
            amountIn,
            1, // Min tokens received
            data
        );
        return amountOut;
    }

    function sellOn1Inch(uint256 amountIn, bytes calldata data) internal {
        IERC20(uni).approve(oneInchRouter, amountIn);
        I1InchRouter(oneInchRouter).swap(
            uni,
            weth,
            amountIn,
            1, // Min ETH received
            data
        );
    }

    function withdrawTokens(address token) external onlyOwner {
        uint256 balance = IERC20(token).balanceOf(address(this));
        require(balance > 0, "No tokens to withdraw");
        IERC20(token).transfer(owner, balance);
    }

    function withdrawETH() external onlyOwner {
        payable(owner).transfer(address(this).balance);
    }

    receive() external payable {}
}