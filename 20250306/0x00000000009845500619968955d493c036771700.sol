// SPDX-License-Identifier: AGPL-3.0-only
pragma solidity 0.8.28;

/// @notice Lists tokens
/// @author nani.eth DAO
contract TokenList {
    event TokenListed(IERC20 indexed newToken);
    event TokenDelisted(IERC20 indexed token);
    event OwnershipTransferred(address indexed oldOwner, address indexed newOwner);

    error Unauthorized();

    address public owner;

    modifier onlyOwner {
        require(msg.sender == owner, Unauthorized());
        _;
    }

    mapping(IERC20 token => Token) public tokens;
    mapping(string name => IERC20 token) public nameToToken;
    mapping(string symbol => IERC20 token) public symbolToToken;

    struct Token {
        string name;
        string symbol;
        uint8 decimals;
        string metadata;
    }

    constructor() payable {
        owner = tx.origin;
    }

    function listToken(IERC20 newToken, string calldata metadata) public onlyOwner {
        (string memory name, string memory symbol) = (newToken.name(), newToken.symbol());
        uint8 decimals; try newToken.decimals() returns (uint8 dec) { decimals = dec; } catch {}
        tokens[newToken] = Token(name, symbol, decimals, metadata);
        (nameToToken[name], symbolToToken[symbol]) = (newToken, newToken);
        emit TokenListed(newToken);
    }

    function delistToken(IERC20 token) public onlyOwner {
        delete nameToToken[tokens[token].name];
        delete symbolToToken[tokens[token].symbol];
        delete tokens[token];
        emit TokenDelisted(token);
    }

    function batchListTokens(IERC20[] calldata newTokens, string[] calldata metadata) public {
        for (uint256 i; i != newTokens.length; ++i) listToken(newTokens[i], metadata[i]);
    }

    function batchFetchTokens(IERC20[] calldata _tokens) public view returns (Token[] memory details) {
        details = new Token[](_tokens.length);
        for (uint256 i; i != _tokens.length; ++i) details[i] = tokens[_tokens[i]];
    }

    function transferOwnership(address newOwner) public onlyOwner {
        emit OwnershipTransferred(msg.sender, owner = newOwner);
    }
}

/// @dev Simple ERC20 token metadata interface.
interface IERC20 {
    function name() external view returns (string memory);
    function symbol() external view returns (string memory);
    function decimals() external view returns (uint8);
}