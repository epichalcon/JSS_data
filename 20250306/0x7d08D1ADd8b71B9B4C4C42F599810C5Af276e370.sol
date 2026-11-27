{{
  "language": "Solidity",
  "sources": {
    "contracts/OnchainImg.sol": {
      "content": "// SPDX-License-Identifier: MIT\n/*\n  OnChainImages v1\n  -----------------\n  Onchain image storage for NFTs. Multichain support and batteries included. \n  Get started and visit the github for source and NFT example. \n  Github:    https://github.com/BasedMoneyCollective/onchainJpgs\n\n  Brought to you by:\n  Based Money Collective\n  basedmoneycollective.com\n\n  Built for Monerochan \n  Website:   https://monerochan.biz\n  Telegram:  https://t.me/monerochanToken\n  Twitter:   https://x.com/MonerochanToken\n\n\n\n*/\npragma solidity ^0.8.0;\n\ncontract OnchainImg {\n    struct Image {\n        string mimeType; // e.g., \"image/png\" or \"image/jpeg\"\n        string base64Data; // Base64-encoded image data\n    }\n\n    // The event for new images being added. \n    event NewImageAdded(uint256 indexed imageId, string mimeType);\n\n    mapping(uint256 => Image) private images;\n    uint256 public imageCount;\n\n    //the mappings for supported mime types. More gas efficient this way. \n    mapping(bytes32 => bool) private supportedMimeTypes;\n\n     constructor() {\n        initializeSupportedMimeTypes();\n    }\n    \n    // will only run in the construction. Precomputes it for cheaper gas later. \n    function initializeSupportedMimeTypes() internal {\n        supportedMimeTypes[keccak256(abi.encodePacked(\"image/png\"))] = true;\n        supportedMimeTypes[keccak256(abi.encodePacked(\"image/jpeg\"))] = true;\n        supportedMimeTypes[keccak256(abi.encodePacked(\"image/jpg\"))] = true;\n        supportedMimeTypes[keccak256(abi.encodePacked(\"image/gif\"))] = true;\n        supportedMimeTypes[keccak256(abi.encodePacked(\"image/svg+xml\"))] = true;\n        supportedMimeTypes[keccak256(abi.encodePacked(\"image/webp\"))] = true;\n        supportedMimeTypes[keccak256(abi.encodePacked(\"image/tiff\"))] = true;\n        supportedMimeTypes[keccak256(abi.encodePacked(\"image/heif\"))] = true;\n        supportedMimeTypes[keccak256(abi.encodePacked(\"image/heic\"))] = true;\n        supportedMimeTypes[keccak256(abi.encodePacked(\"image/avif\"))] = true;\n        supportedMimeTypes[keccak256(abi.encodePacked(\"image/bmp\"))] = true;\n    }\n    \n    // the mime type lookup. table lookup vs on the fly computation is cheaper \n     function isSupportedMimeType(string memory mimeType) public view returns (bool) {\n        return supportedMimeTypes[keccak256(abi.encodePacked(mimeType))];\n    }\n\n\n    // Add an image (supports both PNG and JPEG)\n    function addImage(string memory mimeType, string memory base64Data) external returns (uint256) {\n        // require(\n        //     keccak256(abi.encodePacked(mimeType)) == keccak256(abi.encodePacked(\"image/png\")) ||\n        //     keccak256(abi.encodePacked(mimeType)) == keccak256(abi.encodePacked(\"image/jpeg\")),\n        //     \"Unsupported image type\"\n        // );\n        // gas savings this way \n        require(isSupportedMimeType(mimeType), \"Unsupported image type\");\n        images[imageCount] = Image(mimeType, base64Data);\n        // Emit the event\n        emit NewImageAdded(imageCount, mimeType);\n        imageCount++;\n        return imageCount - 1; // Return the ID of the stored image\n    }\n\n    // Retrieve an image by its ID\n    function getImage(uint256 imageId) external view returns (string memory mimeType, string memory base64Data) {\n        require(imageId < imageCount, \"Image does not exist\");\n        Image storage img = images[imageId];\n        return (img.mimeType, img.base64Data);\n    }\n}\n"
    }
  },
  "settings": {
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
    }
  }
}}