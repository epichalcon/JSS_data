{{
  "language": "Solidity",
  "sources": {
    "TeamVault.sol": {
      "content": "// SPDX-License-Identifier: MIT\npragma solidity 0.8.24;\n\nimport \"./utils/Context.sol\";\nimport \"./interfaces/IERC20.sol\";\n\ncontract TeamVault is Context {\n\tuint private _lockedUntil;\n\tuint constant private timeunit = 1 days;\n\taddress private _owner;\n\tIERC20 public immutable tokenContract;\n\tuint256 public immutable slice;\n\n\tevent TeamVaultWithdraw(address indexed to, uint256 indexed slice);\n\n\tmodifier onlyOwner() {\n\t\trequire(_owner == _msgSender(), \"TeamVault: caller is not the owner\");\n\t\t_;\n\t}\n\n\tconstructor() {\n\t\t_owner = _msgSender();\n\t\ttokenContract = IERC20(0xf9902EdfCa4F49DcaEBC335C73aEbD82C79C2886);\n\t\t_lockedUntil = block.timestamp + (365 * timeunit);\n\t\tslice = 20000000 * 10 ** 18;\n\t}\n\n\tfunction owner() external view returns (address) {\n\t\treturn _owner;\n\t}\n\n\tfunction lockedUntil() external view returns (uint) {\n\t\treturn _lockedUntil;\n\t}\n\n\tfunction tokenBalance() external view returns (uint256) {\n\t\treturn tokenContract.balanceOf(address(this));\n\t}\n\n\tfunction unlockTokens(address to) external onlyOwner returns (uint) {\n\t\trequire(to != address(0), \"TeamVault: transfer to the zero address\");\n\t\trequire(block.timestamp > _lockedUntil, \"TeamVault: Tokens cannot be withdrawn\");\n\t\trequire(tokenContract.balanceOf(address(this)) > 0, \"TeamVault: The Vault is empty\");\n\t\tif (tokenContract.balanceOf(address(this)) >= slice) {\n\t\t\temit TeamVaultWithdraw(to, slice);\n\t\t\ttokenContract.transfer(to, slice);\n\t\t} else {\n\t\t\tuint256 amount = tokenContract.balanceOf(address(this));\n\t\t\temit TeamVaultWithdraw(to, amount);\n\t\t\ttokenContract.transfer(to, amount);\n\t\t}\n\t\t_lockedUntil = block.timestamp + (365 * timeunit);\n\t\treturn _lockedUntil;\n\t}\n}"
    },
    "interfaces/IERC20.sol": {
      "content": "// SPDX-License-Identifier: MIT\npragma solidity 0.8.24;\n\ninterface IERC20 {\n    event Transfer(address indexed from, address indexed to, uint256 value);\n    event Approval(\n        address indexed owner,\n        address indexed spender,\n        uint256 value\n    );\n\n    function totalSupply() external view returns (uint256);\n    function balanceOf(address account) external view returns (uint256);\n    function transfer(address to, uint256 value) external returns (bool);\n    function allowance(\n        address owner,\n        address spender\n    ) external view returns (uint256);\n    function approve(address spender, uint256 value) external returns (bool);\n    function transferFrom(\n        address from,\n        address to,\n        uint256 value\n    ) external returns (bool);\n}\n"
    },
    "utils/Context.sol": {
      "content": "// SPDX-License-Identifier: MIT\n// OpenZeppelin Contracts (last updated v5.0.1) (utils/Context.sol)\npragma solidity 0.8.24;\n\nabstract contract Context {\n    function _msgSender() internal view virtual returns (address) {\n        return msg.sender;\n    }\n\n    function _msgData() internal view virtual returns (bytes calldata) {\n        return msg.data;\n    }\n\n    function _contextSuffixLength() internal view virtual returns (uint256) {\n        return 0;\n    }\n}"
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
    }
  }
}}