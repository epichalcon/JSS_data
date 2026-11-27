{
  "language": "Solidity",
  "sources": {
    "SonataBotDeposits.sol": {
      "content": "// SPDX-License-Identifier: UNLICENSED\npragma solidity ^0.8.13;\n\ninterface IERC20 {\n  function transferFrom(address from, address to, uint256 amount) external;\n  function transfer(address to, uint256 amount) external;\n  function balanceOf(address user) external view returns (uint256);\n}\n\ncontract SonataBotDeposits {\n  address public owner;\n\n  event Deposit(uint256 user, uint256 amount);\n  event Withdraw(uint256 user, address receiver, uint256 amount);\n  event WithdrawFeees(address receiver, uint256 amount);\n  event FeeChanged(uint256 feeOnDeposit, uint256 feeOnWithdraw);\n\n  IERC20 public immutable SONATA;\n  uint256 public constant feeBase = 10000;\n  uint256 public feeOnDeposit = 100;\n  uint256 public feeOnWithdraw = 100;\n  uint256 public userBalances = 0;\n\n  constructor(address sonata, address newOwner){\n    SONATA = IERC20(sonata);\n    owner = newOwner;\n    emit FeeChanged(feeOnDeposit, feeOnWithdraw);\n  }\n\n  modifier onlyOwner(){\n    require(msg.sender == owner);\n    _;\n  }\n\n  function transferOwnership(address _new) external onlyOwner {\n    owner = _new;\n  }\n\n  function deposit(uint256 user, uint256 amount) external {\n    uint256 balanceBefore = SONATA.balanceOf(address(this));\n    SONATA.transferFrom(msg.sender, address(this), amount);\n    // check actual deposit, which can vary from amount due to fee on transfer\n    uint256 deposited = SONATA.balanceOf(address(this)) - balanceBefore;\n\n    // deduct fees, amount added to user balance is received sonata minus fees\n    if (feeOnDeposit > 0) {\n      uint256 fee = deposited * feeOnDeposit / feeBase;\n      deposited = deposited - fee;\n    }\n\n    userBalances += deposited;\n\n    emit Deposit(user, deposited);\n  }\n\n  function withdraw(uint256 user, address receiver, uint256 amount) external onlyOwner {\n    // deduct fees, amount to withdraw from user balance is amount minus fees. Received amount will depend on transfer tax.\n    uint256 withdrawAmount = amount;\n    if (feeOnWithdraw > 0) {\n      uint256 fee = amount * feeOnWithdraw / feeBase;\n      withdrawAmount = withdrawAmount - fee;\n    }\n\n    SONATA.transfer(receiver, withdrawAmount);\n\n    userBalances -= withdrawAmount;\n\n    emit Withdraw(user, receiver, amount);\n  }\n\n  function recover(address token, address to, uint256 amount) external onlyOwner {\n    IERC20(token).transfer(to, amount);\n  }\n\n  function changeFees(uint256 _feeOnDeposit, uint256 _feeOnWithdraw) external onlyOwner {\n    feeOnDeposit = _feeOnDeposit;\n    feeOnWithdraw = _feeOnWithdraw;\n    emit FeeChanged(_feeOnDeposit, _feeOnWithdraw);\n  }\n\n  function withdrawFeeAndReflection(address receiver) external onlyOwner {\n    uint256 feesAndReflection = SONATA.balanceOf(address(this)) - userBalances;\n    SONATA.transfer(receiver, feesAndReflection);\n    emit WithdrawFeees(receiver, feesAndReflection);\n  }\n}"
    }
  },
  "settings": {
    "evmVersion": "istanbul",
    "optimizer": {
      "enabled": true,
      "runs": 200
    },
    "libraries": {
      "SonataBotDeposits.sol": {}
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
}