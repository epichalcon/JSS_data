// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract SyriaCrypto {
    string public name = "SYRIA CRYPTO"; // اسم العملة
    string public symbol = "SYR"; // رمز العملة
    uint8 public decimals = 18; // عدد الأرقام العشرية
    uint256 private _totalSupply = 400_000_000 * (10 ** uint256(decimals)); // إجمالي العملات (مخفية)

    address public owner; // مالك العقد
    mapping(address => uint256) public balanceOf; // رصيد كل محفظة
    mapping(address => mapping(address => uint256)) public allowance; // المخصص للتحويلات
    
    event Transfer(address indexed from, address indexed to, uint256 value); // حدث التحويل
    event Approval(address indexed owner, address indexed spender, uint256 value); // حدث الموافقة

    constructor() {
        owner = msg.sender; // تعيين المالك عند إنشاء العقد
        balanceOf[owner] = _totalSupply; // جميع العملات للمالك
    }

    modifier onlyOwner() {
        require(msg.sender == owner, "Not the owner");
        _;
    }

    // دالة إرجاع إجمالي العملات (للاستخدام الداخلي فقط)
    function totalSupply() public view onlyOwner returns (uint256) {
        return _totalSupply;
    }

    // دالة التحويل
    function transfer(address to, uint256 value) public returns (bool) {
        require(balanceOf[msg.sender] >= value, "Insufficient balance");
        _transfer(msg.sender, to, value);
        return true;
    }

    // دالة السماح بمحفظة أخرى للتحكم بأرصدة
    function approve(address spender, uint256 value) public returns (bool) {
        allowance[msg.sender][spender] = value;
        emit Approval(msg.sender, spender, value);
        return true;
    }

    // دالة التحويل عبر السماح
    function transferFrom(address from, address to, uint256 value) public returns (bool) {
        require(balanceOf[from] >= value, "Insufficient balance");
        require(allowance[from][msg.sender] >= value, "Allowance exceeded");
        allowance[from][msg.sender] -= value;
        _transfer(from, to, value);
        return true;
    }

    // دالة حرق العملات
    function burn(uint256 value) public onlyOwner {
        require(balanceOf[msg.sender] >= value, "Insufficient balance to burn");
        _totalSupply -= value;
        balanceOf[msg.sender] -= value;
        emit Transfer(msg.sender, address(0), value);
    }

    // دالة سك العملات الجديدة
    function mint(uint256 value) public onlyOwner {
        _totalSupply += value;
        balanceOf[owner] += value;
        emit Transfer(address(0), owner, value);
    }

    // دالة تعديل المالك
    function transferOwnership(address newOwner) public onlyOwner {
        require(newOwner != address(0), "Invalid address");
        owner = newOwner;
    }

    // دالة التحويل الداخلي
    function _transfer(address from, address to, uint256 value) internal {
        require(to != address(0), "Invalid address");
        balanceOf[from] -= value;
        balanceOf[to] += value;
        emit Transfer(from, to, value);
    }
}