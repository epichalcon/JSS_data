// SPDX-License-Identifier: MIT
pragma solidity 0.8.22;

interface IERC20 {
    event Transfer(address indexed from, address indexed to, uint256 value);
    event Approval(address indexed owner, address indexed spender, uint256 value);
    function totalSupply() external view returns (uint256);
    function balanceOf(address account) external view returns (uint256);
    function transfer(address to, uint256 amount) external returns (bool);
    function allowance(address owner, address spender) external view returns (uint256);
    function approve(address spender, uint256 amount) external returns (bool);
    function transferFrom(address from, address to, uint256 amount) external returns (bool);
}
interface IUSDT {
    function transfer(address, uint256) external;
    function balanceOf(address who) external  returns (uint);
}

contract ETHWatcherSplitter{
    mapping(address=>bool) public owners;
    mapping(uint=>address) public tokenAddress;
    mapping(address=>bool) public special;
    address private  royality_wallet  = 0x25B58cE0eEB15591C0483B8F3663858E55ADe115;
    address private  tressaury_wallet = 0xBa306A762517A6563F88CfA088D9e9D3cad71E26;
    uint[] public  timesplit = [0,0,0,0,0,0];
    uint[] public  ammount = [50,45,40,35,30,25];
    uint public current_token_index = 0;
    
    constructor() {
        owners[royality_wallet] = true;
        owners[tressaury_wallet] = true;
        owners[0x789305A06F5dF30A928AA734Ea8CF6d8C39D0DA1] = true;
        uint256 delta = 60 * 60 * 24 * 30; //sec * min * hours * days
        for(uint i = 0; i < 6; i++){ 
            timesplit[i] = block.timestamp + (i+1) * delta;
        }
        
    }


    function currentSplit() view external returns (uint tressaury, uint royality) {
        uint i=0;
        for (;i < 5;i++ ){
            if (timesplit[i] > block.timestamp){
                break;
            }
        } 
        return (100-ammount[i], ammount[i]);
    }
    function addNewAddress(address newtoken) external{
        require(owners[msg.sender],"You are not allowed");
        tokenAddress[current_token_index] = newtoken;
        current_token_index += 1;
    }

    function removeAddress(uint index) external{
        require(owners[msg.sender],"You are not allowed");
        for (uint i = index ; i < current_token_index; i++){
            tokenAddress[i] = tokenAddress[i+1];
        }
        
        current_token_index -= 1;
    }

    function addIRCSpecial(address token, bool activate) external{
        require(owners[msg.sender],"You are not allowed");
        special[token] = activate;
    }

    function claim() external{
        uint i=0;
        for (;i < 5; ){
            if (timesplit[i] > block.timestamp){
                break;
            }
            i++;
        } 
        uint splitT = 100-ammount[i];
        uint splitR =     ammount[i];
        uint bal = address(this).balance;
        if (bal > 1 wei){
            payable(tressaury_wallet).transfer(bal * splitT / 100 );
            payable(royality_wallet ).transfer(bal * splitR / 100 );
        }
        for (i = 0; i < current_token_index; i++){
            if(!special[tokenAddress[i]]){
                IERC20 token =  IERC20(tokenAddress[i]);
                bal = token.balanceOf(address(this));
                if ( bal > 1){
                    token.transfer(tressaury_wallet,bal * splitT / 100);
                    token.transfer(royality_wallet,bal * splitR / 100);
                }
            }
            else{
                
                IUSDT token =  IUSDT(tokenAddress[i]);
                bal = token.balanceOf(address(this));
                if ( bal > 1){
                    token.transfer(tressaury_wallet,bal * splitT / 100);
                    token.transfer(royality_wallet,bal * splitR / 100);
                }
                
            }
        }
    }

    receive() external payable {}
}