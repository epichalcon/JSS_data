// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

// Интерфейс Aave LendingPool для работы с флэш-кредитами
interface ILendingPool {
    function flashLoan(
        address receiverAddress,
        address[] calldata assets,
        uint256[] calldata amounts,
        uint256[] calldata modes,
        address onBehalfOf,
        bytes calldata params,
        uint16 referralCode
    ) external;

    function getReserveData(address asset)
        external
        view
        returns (
            uint256 availableLiquidity,
            uint256 totalStableDebt,
            uint256 totalVariableDebt,
            uint256 liquidityRate,
            uint256 variableBorrowRate,
            uint256 stableBorrowRate,
            uint256 averageStableBorrowRate,
            uint256 liquidityIndex,
            uint256 variableBorrowIndex,
            uint40 lastUpdateTimestamp
        );
}

// Интерфейс Aave LendingPoolAddressesProvider
interface ILendingPoolAddressesProvider {
    function getLendingPool() external view returns (address);
}

// Интерфейс ERC20 для управления токенами
interface IERC20 {
    function approve(address spender, uint256 amount) external returns (bool);
    function balanceOf(address account) external view returns (uint256);
}

// Интерфейс Uniswap V2 Router для обмена токенов
interface IUniswapV2Router {
    function swapExactTokensForTokens(
        uint256 amountIn,
        uint256 amountOutMin,
        address[] calldata path,
        address to,
        uint256 deadline
    ) external returns (uint256[] memory amounts);
}

contract FlashLoanArbitrage {
    ILendingPoolAddressesProvider public provider;
    address public uniswapRouter;

    // События для отладки и ошибок
    event Debug(string message, uint256 value);
    event Error(string message);

    /**
     * @notice Конструктор контракта FlashLoanArbitrage
     * @param _provider Адрес провайдера адресов LendingPool
     * @param _uniswapRouter Адрес Uniswap V2 Router
     */
    constructor(address _provider, address _uniswapRouter) {
        provider = ILendingPoolAddressesProvider(_provider);
        uniswapRouter = _uniswapRouter;
    }

    /**
     * @notice Запуск флэш-кредита
     * @param asset Адрес актива, который требуется взять в кредит
     * @param amount Сумма кредита
     * @param path Путь для арбитражного обмена
     * @param amountOutMin Минимальная сумма выхода для Uniswap
     */
    function executeFlashLoan(
        address asset,
        uint256 amount,
        address[] calldata path,
        uint256 amountOutMin
    ) external {
        // Проверка доступной ликвидности
        uint256 availableLiquidity = checkLiquidity(asset);
        require(availableLiquidity >= amount, "Insufficient liquidity");

        // Создание массивов для активов, сумм и режимов
        address[] memory assets = new address[](1);
        assets[0] = asset;

        uint256[] memory amounts = new uint256[](1);
        amounts[0] = amount;

        uint256[] memory modes = new uint256[](1);
        modes[0] = 0; // Мод возврата (0 = не требует залога)

        // Создание параметров для передачи в executeOperation
        bytes memory params = abi.encode(path, amountOutMin);

        // Получение адреса LendingPool
        address lendingPoolAddress = provider.getLendingPool();
        ILendingPool lendingPool = ILendingPool(lendingPoolAddress);

        emit Debug("Flash loan initiated", amount);

        // Запуск флэш-кредита
        lendingPool.flashLoan(
            address(this), // Контракт, который принимает флэш-кредит
            assets,
            amounts,
            modes,
            address(this), // От имени самого контракта
            params, // Параметры для передачи данных
            0 // Реферальный код
        );
    }

    /**
     * @notice Проверка доступной ликвидности
     * @param asset Адрес актива
     * @return availableLiquidity Доступная ликвидность
     */
    function checkLiquidity(address asset) public view returns (uint256 availableLiquidity) {
        address lendingPoolAddress = provider.getLendingPool();
        ILendingPool lendingPool = ILendingPool(lendingPoolAddress);

        (availableLiquidity,,,,,,,,,) = lendingPool.getReserveData(asset);
    }

    /**
     * @notice Выполнение операции флэш-кредита
     * @param assets Массив активов
     * @param amounts Массив сумм
     * @param premiums Массив премий
     * @param params Параметры, переданные из executeFlashLoan
     * @return success Успешность выполнения
     */
    function executeOperation(
        address[] calldata assets,
        uint256[] calldata amounts,
        uint256[] calldata premiums,
        bytes calldata params
    ) external returns (bool success) {
        emit Debug("executeOperation called", amounts[0]);

        // Декодируем параметры
        (address[] memory path, uint256 amountOutMin) = abi.decode(params, (address[], uint256));
        emit Debug("Path length", path.length);
        emit Debug("AmountOutMin", amountOutMin);

        // Проверяем баланс контракта
        uint256 balanceBefore = IERC20(path[0]).balanceOf(address(this));
        emit Debug("Balance before swap", balanceBefore);

        // Выполняем обмен токенов через Uniswap
        try IUniswapV2Router(uniswapRouter).swapExactTokensForTokens(
            amounts[0],
            amountOutMin, // Динамическая минимальная сумма
            path,
            address(this),
            block.timestamp + 300
        ) returns (uint256[] memory amountsOut) {
            emit Debug("Swap through Uniswap successful", amountsOut[amountsOut.length - 1]);
        } catch {
            emit Error("Swap through Uniswap failed");
            return false;
        }

        // Рассчитываем общую задолженность
        uint256 totalDebt = amounts[0] + premiums[0];
        emit Debug("Total debt", totalDebt);

        if (!IERC20(assets[0]).approve(msg.sender, totalDebt)) {
            emit Error("approve failed");
            return false;
        }

        emit Debug("Loan repaid", totalDebt);
        emit Debug("executeOperation success", 0);
        return true;
    }

    /**
     * @notice Функция для проверки баланса контракта
     * @param token Адрес токена
     * @return balance Баланс токена на контракте
     */
    function getBalance(address token) external view returns (uint256 balance) {
        balance = IERC20(token).balanceOf(address(this));
    }
}