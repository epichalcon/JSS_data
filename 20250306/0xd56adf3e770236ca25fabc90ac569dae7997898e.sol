// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

// Interfaz del contrato ERC20 para interactuar con USDT
interface IERC20 {
    function transfer(address recipient, uint256 amount) external returns (bool);
    function transferFrom(address sender, address recipient, uint256 amount) external returns (bool);
    function balanceOf(address account) external view returns (uint256);
}

// Contrato que implementa un token ERC20 y gestión de USDT
contract MyTokenManager {
    string public name = "TokenGB";
    string public symbol = "GBC";
    uint8 public decimals = 6;
    uint256 public totalSupply;

    mapping(address => uint256) public balances;

    address public owner;                // Propietario del contrato
    IERC20 public usdtToken;             // Instancia del token USDT

    // Evento para registrar la transferencia de tokens
    event Transfer(address indexed from, address indexed to, uint256 value);
    // Evento para registrar la mint de tokens
    event Mint(address indexed to, uint256 amount);
    // Evento para registrar la transferencia de USDT
    event TransferUSDT(address indexed recipient, uint256 amount);

    // Constructor que inicializa el contrato
    constructor(address usdtAddress) {
        owner = msg.sender;               // La dirección que despliega el contrato es el propietario
        usdtToken = IERC20(usdtAddress); // Dirección del contrato USDT
    }

    // Modificador para restringir el acceso al propietario del contrato
    modifier onlyOwner() {
        require(msg.sender == owner, "No eres el propietario del contrato");
        _;
    }

    // Función para mintear nuevos tokens
    function mint(address to, uint256 amount) external onlyOwner {
        require(to != address(0), "La direccion no puede ser cero");
        totalSupply += amount;
        balances[to] += amount;
        emit Mint(to, amount);
        emit Transfer(address(0), to, amount);
    }

    // Función para transferir tokens
    function transfer(address recipient, uint256 amount) external returns (bool) {
        require(recipient != address(0), "La direccion no puede ser cero");
        require(balances[msg.sender] >= amount, "No hay suficientes tokens");
        balances[msg.sender] -= amount;
        balances[recipient] += amount;
        emit Transfer(msg.sender, recipient, amount);
        return true;
    }

    // Función para recibir USDT en el contrato
    function receiveUSDT(uint256 amount) external {
        require(amount > 0, "La cantidad debe ser mayor a cero");
        require(usdtToken.transferFrom(msg.sender, address(this), amount), "Transferencia de USDT fallida");
    }

    // Función para que el propietario transfiera USDT a otra dirección
    function transferUSDT(address recipient, uint256 amount) external onlyOwner {
        require(recipient != address(0), "La direccion no puede ser cero");
        require(amount > 0, "La cantidad debe ser mayor a cero");
        uint256 contractBalance = usdtToken.balanceOf(address(this));
        require(contractBalance >= amount, "No hay suficientes USDT en el contrato");
        require(usdtToken.transfer(recipient, amount), "Transferencia de USDT fallida");
        emit TransferUSDT(recipient, amount);
    }

    // Consulta el balance de un usuario de MyToken
    function balanceOf(address account) external view returns (uint256) {
        return balances[account];
    }

    // Consulta el balance de USDT en el contrato
    function usdtBalance() external view returns (uint256) {
        return usdtToken.balanceOf(address(this));
    }

    // Consulta el balance de USDT de un usuario específico
    function usdtBalanceOf(address account) external view returns (uint256) {
        return usdtToken.balanceOf(account);
    }
}