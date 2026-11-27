{{
  "language": "Solidity",
  "sources": {
    "contracts/FundMe.sol": {
      "content": "// SPDX-License-Identifier: MIT\npragma solidity 0.8.26;\n// import \"hardhat/console.sol\";\nimport \"@chainlink/contracts/src/v0.8/shared/interfaces/AggregatorV3Interface.sol\";\n\n\ncontract FundMe {\n    address public owner;\n\n    mapping(string => address) internal conversionAddresses;\n    \n\n    constructor() {\n        owner = msg.sender;\n        mapConversionAddresses();\n    }\n\n    mapping(address => uint256) public addressToAmountFundedWei;\n\n    function mapConversionAddresses() internal {\n        // https://docs.chain.link/data-feeds/price-feeds/addresses/?network=ethereum\n        conversionAddresses[\"ETH/USD\"] = 0x694AA1769357215DE4FAC081bf1f309aDC325306;\n        conversionAddresses[\"BTC/USD\"] = 0x1b44F3514812d835EB1BDB0acB33d3fA3351Ee43;\n    }\n\n    function getConversionRate(string memory _conversionPair) public view returns(uint256) {\n        (,int256 answer,,,) = AggregatorV3Interface(conversionAddresses[_conversionPair]).latestRoundData();\n        return uint(answer);\n    }\n\n    function fund() public payable { \n        // uint256 minimumUSD = 10 * 10 ** 18;\n        // require(msg.value > minimumUSD);\n        addressToAmountFundedWei[msg.sender] += msg.value;\n    }\n\n    function withdraw(address _address) public {\n        require(msg.sender == owner, \"Only the contract owner can withdraw.\");\n        payable(_address).transfer(address(this).balance);\n    }\n\n    function getAddressAmountUsdCents(address _address) public view returns(uint256) { \n        // 18 for wei->eith, 6for USDe-8 -> cents, 18+6=24\n        return _address.balance * getConversionRate(\"ETH/USD\") / 10**24; \n    }\n}"
    },
    "contracts/.cache/chainlink/2.20.0/contracts/src/v0.8/shared/interfaces/AggregatorV3Interface.sol": {
      "content": "// SPDX-License-Identifier: MIT\npragma solidity ^0.8.0;\n\n// solhint-disable-next-line interface-starts-with-i\ninterface AggregatorV3Interface {\n  function decimals() external view returns (uint8);\n\n  function description() external view returns (string memory);\n\n  function version() external view returns (uint256);\n\n  function getRoundData(\n    uint80 _roundId\n  ) external view returns (uint80 roundId, int256 answer, uint256 startedAt, uint256 updatedAt, uint80 answeredInRound);\n\n  function latestRoundData()\n    external\n    view\n    returns (uint80 roundId, int256 answer, uint256 startedAt, uint256 updatedAt, uint80 answeredInRound);\n}\n"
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
    },
    "remappings": [
      "@chainlink=contracts/.cache/chainlink/2.20.0"
    ]
  }
}}