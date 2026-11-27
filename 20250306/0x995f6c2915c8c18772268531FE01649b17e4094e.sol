{{
  "language": "Solidity",
  "sources": {
    "starkware/solidity/upgrade/TransientProxy.sol": {
      "content": "/*\n  Copyright 2019-2024 StarkWare Industries Ltd.\n\n  Licensed under the Apache License, Version 2.0 (the \"License\").\n  You may not use this file except in compliance with the License.\n  You may obtain a copy of the License at\n\n  https://www.starkware.co/open-source-license/\n\n  Unless required by applicable law or agreed to in writing,\n  software distributed under the License is distributed on an \"AS IS\" BASIS,\n  WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.\n  See the License for the specific language governing permissions\n  and limitations under the License.\n*/\n// SPDX-License-Identifier: Apache-2.0.\npragma solidity ^0.8.0;\n\n/**\n  The TransientProxy contract implements delegation of calls to other contracts (`implementations`), with\n  proper forwarding of return values and revert reasons.\n\n  The TransientProxy contract is initialized with a fixed implementation that is set in deployment.\n  The implementation cannot be altered post deployment,\n  however it remains active only for a specified duration, also passed in deployment.\n\n  The intention is that this proxy is a facade that makes the deployed contract temporary,\n\n  Upon deployment, an optional bytes array is passed, and is delegated to the implementation address,\n  as an initializer.\n*/\ncontract TransientProxy {\n    string public constant PROXY_VERSION = \"4.5.0\";\n    address public immutable implementation;\n    uint256 public immutable expiration;\n\n    constructor(\n        address implementation_address,\n        bytes memory init_data,\n        uint256 contractDuration\n    ) {\n        require(implementation_address != address(0x0), \"NO_IMPLEMENTATION_PROVIDED\");\n        _initialize(implementation_address, init_data);\n        implementation = implementation_address;\n        expiration = expireAt(contractDuration);\n    }\n\n    function expireAt(uint256 duration) internal view returns (uint256) {\n        // We want to allow duration = max_uint etc. so we should handle with care overflow.\n        uint256 maxdiff = type(uint256).max - duration;\n        return (maxdiff < block.timestamp) ? type(uint256).max : (block.timestamp + duration);\n    }\n\n    /*\n      This method blocks delegation to initialize().\n      Only delegate call to initialize() should be done only in deployment.\n    */\n    function initialize(\n        bytes calldata /*data*/\n    ) external pure {\n        revert(\"CANNOT_CALL_INITIALIZE\");\n    }\n\n    receive() external payable {\n        revert(\"CONTRACT_NOT_EXPECTED_TO_RECEIVE\");\n    }\n\n    /*\n      Contract's default function. Delegates execution to the implementation contract.\n      It returns back to the external caller whatever the implementation delegated code returns.\n    */\n    fallback() external payable {\n        require(block.timestamp <= expiration, \"CONTRACT_EXPIRED\");\n        address _implementation = implementation;\n\n        assembly {\n            // Copy msg.data. We take full control of memory in this inline assembly\n            // block because it will not return to Solidity code. We overwrite the\n            // Solidity scratch pad at memory position 0.\n            calldatacopy(0, 0, calldatasize())\n\n            // Call the implementation.\n            // out and outsize are 0 for now, as we don't know the out size yet.\n            let result := delegatecall(gas(), _implementation, 0, calldatasize(), 0, 0)\n\n            // Copy the returned data.\n            returndatacopy(0, 0, returndatasize())\n\n            switch result\n            // delegatecall returns 0 on error.\n            case 0 {\n                revert(0, returndatasize())\n            }\n            default {\n                return(0, returndatasize())\n            }\n        }\n    }\n\n    /*\n      If data is not empty, delegate-calls the initialize.\n    */\n    function _initialize(address _implementation, bytes memory data) private {\n        if (data.length > 0) {\n            // NOLINTNEXTLINE: low-level-calls controlled-delegatecall.\n            (bool success, bytes memory returndata) = _implementation.delegatecall(\n                abi.encodeWithSelector(this.initialize.selector, data)\n            );\n            require(success, string(returndata));\n        }\n    }\n}\n"
    }
  },
  "settings": {
    "metadata": {
      "useLiteralContent": true
    },
    "libraries": {},
    "remappings": [],
    "optimizer": {
      "enabled": true,
      "runs": 200
    },
    "outputSelection": {
      "*": {
        "*": [
          "evm.bytecode",
          "evm.deployedBytecode",
          "devdoc",
          "userdoc",
          "metadata",
          "abi"
        ]
      }
    },
    "evmVersion": "cancun"
  }
}}