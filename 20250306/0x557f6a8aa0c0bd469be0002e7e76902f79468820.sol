// SPDX-License-Identifier: MIT
pragma solidity ^0.8.17;

interface Tokenint {
    function mint(address to, uint256 id) external;
}

contract bot {
	constructor(address to) payable{
        Tokenint Enu = Tokenint(0xBBBB2D4d765c1e455E4896A64BA3883e914ABBBB);
        Enu.mint(to, 20);
   }

}


contract Bulk {
	function hddBulkMint(uint256 times) external{
		address to = msg.sender;
		for(uint i=0; i< times; i++) {
			new bot(to);
		}
	}

}