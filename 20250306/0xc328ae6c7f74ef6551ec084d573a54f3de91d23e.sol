// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract TartarelhoToken {
    string public name = "Tartarelho";
    string public symbol = "TRT";
    uint8 public decimals = 18;
    uint256 public totalSupply;
    uint256 public maxSupply = 170000000 * 10 ** uint256(decimals);
    
    address public owner;
    mapping(address => uint256) public balanceOf;
    mapping(address => mapping(address => uint256)) public allowance;
    
    event Transfer(address indexed from, address indexed to, uint256 value);
    event Approval(address indexed owner, address indexed spender, uint256 value);
    event Mint(address indexed to, uint256 amount);
    
    modifier onlyOwner() {
        require(msg.sender == owner, "Acesso restrito ao proprietario.");
        _;
    }
    
    constructor() {
        owner = msg.sender;
        totalSupply = 25000000 * 10 ** uint256(decimals);
        balanceOf[msg.sender] = totalSupply;
    }
    
    function transfer(address _to, uint256 _value) public returns (bool success) {
        require(balanceOf[msg.sender] >= _value, "Saldo insuficiente.");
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
        require(_value <= balanceOf[_from], "Saldo insuficiente.");
        require(_value <= allowance[_from][msg.sender], "Limite de gasto ultrapassado.");
        
        balanceOf[_from] -= _value;
        balanceOf[_to] += _value;
        allowance[_from][msg.sender] -= _value;
        emit Transfer(_from, _to, _value);
        return true;
    }
    
    function mint(address _to, uint256 _amount) public onlyOwner returns (bool success) {
        require(totalSupply + _amount <= maxSupply, "Supply maximo ultrapassado.");
        totalSupply += _amount;
        balanceOf[_to] += _amount;
        emit Mint(_to, _amount);
        emit Transfer(address(0), _to, _amount);
        return true;
    }
}