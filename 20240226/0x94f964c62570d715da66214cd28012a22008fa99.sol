{
  "language": "Solidity",
  "sources": {
    "genai.sol": {
      "content": "// SPDX-License-Identifier: MIT\r\npragma solidity ^0.8.0;\r\n\r\nimport \"./IBandOracle.sol\";\r\n\r\ncontract GenAIOracleRequest {\r\n    IBandOracle oracle;\r\n    address public owner;\r\n\r\n    event GenAIRequested(uint256 requestId, string model, string prompt, bytes params);\r\n\r\n    event GenAIResponseReceived(uint256 requestId, bytes result);\r\n\r\n    constructor(address oracleAddress) {\r\n        oracle = IBandOracle(oracleAddress);\r\n        owner = msg.sender;\r\n    }\r\n\r\n\r\n    function requestAIGeneration(string memory model, string memory prompt, bytes memory params) public {\r\n        require(msg.sender == owner, \"Only the contract owner can make requests\");\r\n\r\n        bytes memory dataPayload = abi.encode(model, prompt, params);\r\n\r\n        uint256 requestId = oracle.requestData(\"GenAI\", dataPayload);\r\n\r\n        emit GenAIRequested(requestId, model, prompt, params);\r\n    }\r\n\r\n    function receiveAIResponse(uint256 requestId, bytes memory result) public {\r\n\r\n        require(msg.sender == address(oracle), \"Caller is not the oracle\");\r\n\r\n        emit GenAIResponseReceived(requestId, result);\r\n\r\n\r\n    }\r\n}\r\n"
    },
    "IBandOracle.sol": {
      "content": "// SPDX-License-Identifier: MIT\r\npragma solidity ^0.8.0;\r\n\r\ninterface IBandOracle {\r\n    /**\r\n     * Requests data from the oracle based on the specified parameters.\r\n     *\r\n     * @param dataSource The identifier of the data source, e.g., an AI model name.\r\n     * @param data The encoded parameters for the data request, such as model settings or prompts.\r\n     * @return requestId A unique identifier for the request, used for tracking and retrieval.\r\n     */\r\n    function requestData(string calldata dataSource, bytes calldata data) external returns (uint256 requestId);\r\n}\r\n"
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
          "abi"
        ]
      }
    },
    "remappings": []
  }
}