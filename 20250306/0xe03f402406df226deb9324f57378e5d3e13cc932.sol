// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract MyToken {
    // 토큰의 이름과 심볼, 총 공급량을 저장하는 변수
    string public name = "Verb";
    string public symbol = "Verb";
    uint256 public totalSupply = 10000000000;

    // 각 주소별 잔고를 저장하는 매핑
    mapping(address => uint256) public balanceOf;

    // 계약 생성 시 총 공급량을 계약 소유자에게 할당
    constructor() {
        balanceOf[msg.sender] = totalSupply;
    }
    
    // 다른 주소로 토큰을 전송하는 함수
    function transfer(address to, uint256 amount) external {
        // 보내는 주소의 잔고가 전송하려는 양보다 큰지 확인
        require(balanceOf[msg.sender] >= amount, "Insufficient balance");
        
        // 전송
        balanceOf[msg.sender] -= amount;
        balanceOf[to] += amount;
    }
}