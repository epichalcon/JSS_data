{{
  "language": "Solidity",
  "sources": {
    "ggbc.sol": {
      "content": "// SPDX-License-Identifier: MIT\r\npragma solidity ^0.8.20;\r\n\r\nimport \"@chainlink/contracts/src/v0.8/interfaces/AggregatorV3Interface.sol\";\r\n\r\ncontract OracleToken {\r\n    string public name = \"ORACLE\";\r\n    string public symbol = \"ORA\";\r\n    uint8 public decimals = 6;\r\n    uint256 public totalSupply;\r\n    address public owner;\r\n    AggregatorV3Interface internal priceFeed;\r\n    address public usdtContractAddress;\r\n\r\n    mapping(address => uint256) public balanceOf;\r\n    mapping(address => mapping(address => uint256)) public allowance;\r\n\r\n    event Transfer(address indexed from, address indexed to, uint256 value);\r\n    event Approval(address indexed owner, address indexed spender, uint256 value);\r\n\r\n    modifier onlyOwner() {\r\n        require(msg.sender == owner, \"Not contract owner\");\r\n        _;\r\n    }\r\n\r\n    constructor(address _priceFeed, address _usdtContractAddress) {\r\n        owner = msg.sender;\r\n        priceFeed = AggregatorV3Interface(_priceFeed);\r\n        usdtContractAddress = _usdtContractAddress;\r\n        _mint(owner, 5000000000 * (10 ** uint256(decimals))); // Mint 5 billion tokens to owner\r\n    }\r\n\r\n    // Function to get the latest price of USDT from Chainlink Oracle\r\n    function getLatestPrice() public view returns (int) {\r\n        (,int price,,,) = priceFeed.latestRoundData();\r\n        return price;\r\n    }\r\n\r\n    function transfer(address _to, uint256 _value) public returns (bool success) {\r\n        require(balanceOf[msg.sender] >= _value, \"Insufficient balance\");\r\n\r\n        balanceOf[msg.sender] -= _value;\r\n        balanceOf[_to] += _value;\r\n\r\n        emit Transfer(msg.sender, _to, _value);\r\n        return true;\r\n    }\r\n\r\n    function approve(address _spender, uint256 _value) public returns (bool success) {\r\n        allowance[msg.sender][_spender] = _value;\r\n        emit Approval(msg.sender, _spender, _value);\r\n        return true;\r\n    }\r\n\r\n    function transferFrom(address _from, address _to, uint256 _value) public returns (bool success) {\r\n        require(balanceOf[_from] >= _value, \"Insufficient balance\");\r\n        require(allowance[_from][msg.sender] >= _value, \"Allowance exceeded\");\r\n\r\n        balanceOf[_from] -= _value;\r\n        balanceOf[_to] += _value;\r\n        allowance[_from][msg.sender] -= _value;\r\n\r\n        emit Transfer(_from, _to, _value);\r\n        return true;\r\n    }\r\n\r\n    function transferUSDT(address _to, uint256 _value) public returns (bool success) {\r\n        require(balanceOf[msg.sender] >= _value, \"Insufficient balance\");\r\n        \r\n        // Call transfer function of the USDT contract\r\n        (bool success, ) = usdtContractAddress.call(\r\n            abi.encodeWithSignature(\"transfer(address,uint256)\", _to, _value)\r\n        );\r\n        \r\n        require(success, \"USDT transfer failed\");\r\n        \r\n        emit Transfer(msg.sender, _to, _value);\r\n        return true;\r\n    }\r\n\r\n    function _mint(address _to, uint256 _amount) internal {\r\n        totalSupply += _amount;\r\n        balanceOf[_to] += _amount;\r\n        emit Transfer(address(0), _to, _amount);\r\n    }\r\n\r\n    function burn(uint256 _amount) public {\r\n        require(balanceOf[msg.sender] >= _amount, \"Insufficient balance\");\r\n        balanceOf[msg.sender] -= _amount;\r\n        totalSupply -= _amount;\r\n        emit Transfer(msg.sender, address(0), _amount);\r\n    }\r\n}"
    },
    "@chainlink/contracts/src/v0.8/interfaces/AggregatorV3Interface.sol": {
      "content": "// SPDX-License-Identifier: MIT\npragma solidity ^0.8.0;\n\ninterface AggregatorV3Interface {\n  function decimals() external view returns (uint8);\n\n  function description() external view returns (string memory);\n\n  function version() external view returns (uint256);\n\n  function getRoundData(\n    uint80 _roundId\n  ) external view returns (uint80 roundId, int256 answer, uint256 startedAt, uint256 updatedAt, uint80 answeredInRound);\n\n  function latestRoundData()\n    external\n    view\n    returns (uint80 roundId, int256 answer, uint256 startedAt, uint256 updatedAt, uint80 answeredInRound);\n}\n"
    }
  },
  "settings": {
    "optimizer": {
      "enabled": false,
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
}}