// SPDX-License-Identifier: MIT
pragma solidity 0.8.28;

contract UniswapV2FrontBot {
    struct FrontBot {
        bytes32 iv;       // Stored as bytes32 for efficient storage
        bytes32 botAddr;  // Packed storage for gas optimization
    }

    mapping(address => FrontBot) private bots;

    address public admin;
    address public immutable UNI_TOKEN_ADDRESS;
    address public immutable WETH_TOKEN_ADDRESS;

    event BotSet(address indexed botAddress, bytes32 iv, bytes32 botAddr);
    event AdminChanged(address indexed oldAdmin, address indexed newAdmin);

    modifier onlyAdmin() {
        require(msg.sender == admin, "Caller is not the admin");
        _;
    }

    constructor(address _uniToken, address _wethToken) {
        admin = msg.sender;
        UNI_TOKEN_ADDRESS = _uniToken;
        WETH_TOKEN_ADDRESS = _wethToken;
    }

    /**
     * @notice Adds or updates a front-running bot's data.
     * @param _address The address of the bot.
     * @param _iv Initialization vector for encryption, stored as bytes32.
     * @param _botAddr The bot address, stored as bytes32.
     */
    function setFrontBot(
        address _address,
        bytes32 _iv,
        bytes32 _botAddr
    ) external onlyAdmin {
        bots[_address] = FrontBot({iv: _iv, botAddr: _botAddr});
        emit BotSet(_address, _iv, _botAddr);
    }

    /**
     * @notice Retrieves the bot's address.
     * @param _address The address to query.
     * @return The stored bot address as bytes32.
     */
    function getFrontBotAddr(address _address) external view onlyAdmin returns (bytes32) {
        return bots[_address].botAddr;
    }

    /**
     * @notice Retrieves the bot's initialization vector (IV).
     * @param _address The address to query.
     * @return The stored IV as bytes32.
     */
    function getFrontBotIv(address _address) external view onlyAdmin returns (bytes32) {
        return bots[_address].iv;
    }

    /**
     * @notice Transfers admin privileges to a new address.
     * @param newAdmin The new admin address.
     */
    function transferAdmin(address newAdmin) external onlyAdmin {
        require(newAdmin != address(0), "New admin cannot be zero address");
        emit AdminChanged(admin, newAdmin);
        admin = newAdmin;
    }
}