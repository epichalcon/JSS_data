// SPDX-License-Identifier: AGPL-3.0-only
pragma solidity ^0.8.19;

contract ArbTest {
    IArbInbox constant ARB_INBOX = IArbInbox(0x4Dbd4fc535Ac27206064B68FfCf827b0A60BAB3f);

    constructor() payable {}

    function bridgeName() public payable {
        ARB_INBOX.depositEth{value: msg.value}();
    }
}

interface IArbInbox {
    function depositEth() external payable returns (uint256);
}