{{
  "language": "Solidity",
  "sources": {
    "src/utils/CryptoPunkShadowAdapter.sol": {
      "content": "// SPDX-License-Identifier: MIT\n\npragma solidity 0.8.28;\n\ninterface IPunk {\n    function punkIndexToAddress(uint256 punkIndex) external view returns (address);\n}\n\ninterface IERC721 {\n    function ownerOf(uint256 tokenId) external view returns (address);\n    function transferFrom(address from, address to, uint256 tokenId) external;\n    function setApprovalForAll(address operator, bool approved) external;\n}\n\ninterface IPunks721 {\n    function migrateLegacyWrappedPunks(uint256[] calldata punkIndexes) external;\n}\n\ncontract CryptoPunkShadowAdapter {\n    error NotOwner();\n    error NotBeacon();\n    error MustBeWrapped();\n\n    address public immutable BEACON;\n    address public constant CRYPTOPUNKS = 0xb47e3cd837dDF8e4c57F05d70Ab865de6e193BBB;\n    address public constant PUNKS721 = 0x000000000000003607fce1aC9e043a86675C5C2F;\n    address public constant WRAPPED_PUNKS = 0xb7F7F6C52F2e2fdb1963Eab30438024864c313F6;\n\n    constructor(address _beacon) {\n        BEACON = _beacon;\n\n        // for converting legacy wrapped punks to 721\n        IERC721(WRAPPED_PUNKS).setApprovalForAll(PUNKS721, true);\n    }\n\n    function ownerOf(uint256 tokenId) public view returns (address) {\n        address owner = IPunk(CRYPTOPUNKS).punkIndexToAddress(tokenId);\n\n        if (owner == PUNKS721) {\n            return IERC721(PUNKS721).ownerOf(tokenId);\n        } else if (owner == WRAPPED_PUNKS) {\n            return IERC721(WRAPPED_PUNKS).ownerOf(tokenId);\n        } else {\n            return owner;\n        }\n    }\n\n    function transferFrom(address from, address to, uint256 tokenId) external {\n        if (msg.sender != BEACON) revert NotBeacon();\n\n        address owner = IPunk(CRYPTOPUNKS).punkIndexToAddress(tokenId);\n\n        if (owner == PUNKS721) {\n            IERC721(PUNKS721).transferFrom(from, to, tokenId);\n        } else if (owner == WRAPPED_PUNKS) {\n            IERC721(WRAPPED_PUNKS).transferFrom(from, address(this), tokenId);\n\n            uint256[] memory punkIndexes = new uint256[](1);\n            punkIndexes[0] = tokenId;\n            IPunks721(PUNKS721).migrateLegacyWrappedPunks(punkIndexes);\n\n            IERC721(PUNKS721).transferFrom(address(this), to, tokenId);\n        } else {\n            revert MustBeWrapped();\n        }\n    }\n}\n"
    }
  },
  "settings": {
    "remappings": [
      "solady/=lib/solady/src/",
      "@layerzerolabs/=node_modules/@layerzerolabs/",
      "@openzeppelin/=node_modules/@openzeppelin/",
      "solidity-bytes-utils/=node_modules/solidity-bytes-utils/",
      "forge-std/=lib/forge-std/src/"
    ],
    "optimizer": {
      "enabled": true,
      "runs": 200
    },
    "metadata": {
      "useLiteralContent": false,
      "bytecodeHash": "ipfs",
      "appendCBOR": true
    },
    "outputSelection": {
      "*": {
        "*": [
          "evm.bytecode",
          "evm.deployedBytecode",
          "abi"
        ]
      }
    },
    "evmVersion": "cancun",
    "viaIR": true,
    "libraries": {}
  }
}}