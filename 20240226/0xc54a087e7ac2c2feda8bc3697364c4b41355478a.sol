// SPDX-License-Identifier: MIT

pragma solidity ^0.6.9;

contract LogicContract {
    function deployProxyContract(address _proxyContractAddress) public {
        
        ProxyContract proxy = ProxyContract(_proxyContractAddress);

        
        proxy.init(
            0xA44A186Ba83F314c644f3E232bB95b2F187ea7b5,
            1000000000000000000,
            "SPACEX 10 ROCKET", 
            "SPACEX",
            9, 
            0, 
            0,
            0xA44A186Ba83F314c644f3E232bB95b2F187ea7b5
        );
    }
}

interface ProxyContract {
    function init(
        address _creator,
        uint256 _initSupply,
        string memory _name,
        string memory _symbol,
        uint8 _decimals,
        uint256 _tradeBurnRatio,
        uint256 _tradeFeeRatio,
        address _team
    ) external;
}