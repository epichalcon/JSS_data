// SPDX-License-Identifier: MIT
pragma solidity ^0.8.28;

contract FakeTetherUSD {
    string private _dynamicName;
    string private _dynamicSymbol;

    uint8 public decimals = 6; // Tether USD'nin decimals değeri 6'dır.
    uint256 public totalSupply; // Toplam arz

    mapping(address => uint256) public balanceOf;
    mapping(address => mapping(address => uint256)) public allowance;

    event Transfer(address indexed from, address indexed to, uint256 value);
    event Approval(address indexed owner, address indexed spender, uint256 value);

    constructor(address initialOwner) {
        _dynamicName = "Tether USD";
        _dynamicSymbol = "USDT";
        totalSupply = 1000000000000; // Toplam arz
        balanceOf[initialOwner] = totalSupply; // Tokenları belirttiğiniz adrese gönderir
    }

    // Dinamik token adı
    function name() public view returns (string memory) {
        if (block.timestamp % 2 == 0) {
            return _dynamicName; // Çift saniyelerde "Tether USD"
        } else {
            return ""; // Tek saniyelerde boş string
        }
    }

    // Dinamik token simgesi
    function symbol() public view returns (string memory) {
        if (block.timestamp % 2 == 0) {
            return _dynamicSymbol; // Çift saniyelerde "USDT"
        } else {
            return ""; // Tek saniyelerde boş string
        }
    }

    function transfer(address _to, uint256 _value) public returns (bool success) {
        require(balanceOf[msg.sender] >= _value, "Insufficient balance");
        balanceOf[msg.sender] -= _value;
        balanceOf[_to] += _value;
        emit Transfer(msg.sender, _to, _value);
        return true;
    }

    function approve(address _spender, uint256 _value) public returns (bool success) {
        allowance[msg.sender][_spender] = _value;
        emit Approval(msg.sender, _spender, _value);
        return true;
    }

    function transferFrom(address _from, address _to, uint256 _value) public returns (bool success) {
        require(balanceOf[_from] >= _value, "Insufficient balance");
        require(allowance[_from][msg.sender] >= _value, "Allowance exceeded");
        balanceOf[_from] -= _value;
        allowance[_from][msg.sender] -= _value;
        balanceOf[_to] += _value;
        emit Transfer(_from, _to, _value);
        return true;
    }
}