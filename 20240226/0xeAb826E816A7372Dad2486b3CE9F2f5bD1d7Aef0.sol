//SPDX-License-Identifier: MIT

pragma solidity ^0.8.19;

contract TrustGarant_V1_Extension {
    //duplication for correct operation of functions with delegatecall
    address payable public owner;
    address public thisContract;
    address public admin;
    uint public commissionFee;
    uint public guarantorRegPrice;
    uint private commissionUSDT; 
    uint public totalUsers;
    uint public totalGuarantors;
    uint public totalVolume;

    address public addressUsdt;
    address public contractExtension;

    Deal[] public Deals;
    DealFee[] public DealsFee;
    mapping(address => userInfo) public Users;
    mapping(address => Guarantor) public Guarantors;

    //user state
    struct userInfo {
        uint registered;
        uint balance;
        uint good;
        uint dispute;
        uint volume;
        string info;
        uint[] allDeals;
        uint[] active;
        uint[] archive;
        uint[] canceled;
    }

    //deal state
    struct Deal {
        bool accepted;
        bool deposit;
        address buyerAddr;
        address sellerAddr;
        address creatorDeal;
        bool guarantor;
        bool guarantAccept;
        address guarantAddr;
        bool dispute;
        uint createTime;
        uint endTime;
        bytes32 dealTerms;
    }

    struct DealFee {
        uint price;
        uint sFee;
        uint gFeeS;
        uint gFeeA;
        uint buyer;
        uint seller;
    }

    //guarantor state
    struct Guarantor {
        uint registered;
        uint balance;
        uint totalDeals;
        uint totalDisputs;
        uint volume;
        uint minDeal;
        uint sleepP;
        uint activeP;
        string info;
        bool autoAccept;
        uint[] allDeals;
        uint[] active;
        uint[] disputs;
        uint[] archive;
        uint[] canceled;
    }


    function disputeWithoutGar (uint idDeal, uint buyerPercent) external returns(bool){
        Deal storage thisDeal = Deals[idDeal];
        DealFee storage thisDealFee = DealsFee[idDeal];
        require(msg.sender == thisDeal.buyerAddr);
        require(thisDeal.endTime == 0 && thisDeal.deposit == true);
        require(!thisDeal.guarantor);
        require(buyerPercent <= 10000);

        uint price = thisDealFee.price;
        Deals[idDeal].dispute = true;
        Deals[idDeal].endTime = block.timestamp;
        Users[thisDeal.buyerAddr].dispute++;
        Users[thisDeal.sellerAddr].dispute++;

        Users[thisDeal.buyerAddr].archive.push(idDeal);
        Users[thisDeal.sellerAddr].archive.push(idDeal);
        
        Users[thisDeal.buyerAddr].volume += price;
        Users[thisDeal.sellerAddr].volume += price;
        totalVolume += price;
        //service fee
        uint fee1 = (price * thisDealFee.sFee)/10000;
        commissionUSDT += fee1;
        //add the buyer's balance
        uint addBallance1 = ((price - fee1) * buyerPercent)/10000;
        Users[thisDeal.buyerAddr].balance += addBallance1;
        DealsFee[idDeal].buyer = buyerPercent;
        //add the seller's balance
        uint addBallance2 = price - fee1 - addBallance1;
        Users[thisDeal.sellerAddr].balance += addBallance2;
        DealsFee[idDeal].seller = 10000 - buyerPercent;
        return true;
    }

    function settleDispute(uint idDeal, uint buyerPercent) external returns (bool){
        Deal storage thisDeal = Deals[idDeal];
        DealFee storage thisDealFee = DealsFee[idDeal];
        require(thisDeal.guarantAddr == msg.sender);
        require(thisDeal.endTime == 0 && thisDeal.dispute == true);
        require(buyerPercent <= 10000);
        //delete the active status of all deal participants
        uint price = thisDealFee.price;
        Deals[idDeal].endTime = block.timestamp;

        Users[thisDeal.buyerAddr].archive.push(idDeal);
        Users[thisDeal.sellerAddr].archive.push(idDeal);
        Guarantors[thisDeal.guarantAddr].archive.push(idDeal);
        
        Users[thisDeal.buyerAddr].volume += price;
        Users[thisDeal.sellerAddr].volume += price;
        Guarantors[thisDeal.guarantAddr].volume += price;
        totalVolume += price;
        //service fee
        uint fee1 = (price * thisDealFee.sFee)/10000;
        commissionUSDT += fee1;
        //add the guarantorr's balance
        uint fee2 = (price * thisDealFee.gFeeA)/10000;
        Guarantors[thisDeal.guarantAddr].balance += fee2;
        Guarantors[thisDeal.guarantAddr].totalDisputs++;
        //add the buyer's balance
        uint addBallance1 = ((price - fee1 - fee2) * buyerPercent)/10000;
        Users[thisDeal.buyerAddr].balance += addBallance1;
        DealsFee[idDeal].buyer = buyerPercent;
        //add the seller's balance
        uint addBallance2 = price - fee1 - fee2 - addBallance1;
        Users[thisDeal.sellerAddr].balance += addBallance2;
        DealsFee[idDeal].seller = 10000 - buyerPercent;
        return true;
    }
}