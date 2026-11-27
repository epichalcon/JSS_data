// Sources flattened with hardhat v2.22.17 https://hardhat.org

// SPDX-License-Identifier: MIT

// File @unruggable/gateways/contracts/GatewayRequest.sol@v0.1.5

// Original license: SPDX_License_Identifier: MIT
pragma solidity ^0.8.0;

struct GatewayRequest {
    bytes ops;
}

library EvalFlag {
    uint8 constant STOP_ON_SUCCESS = 1 << 0;
    uint8 constant STOP_ON_FAILURE = 1 << 1;
    uint8 constant ACQUIRE_STATE = 1 << 2;
    uint8 constant KEEP_ARGS = 1 << 3;
}

library GatewayOP {
    uint8 constant PUSH_0 = 0;
    uint8 constant PUSH_1 = 1;
    uint8 constant PUSH_2 = 2;
    uint8 constant PUSH_3 = 3;
    uint8 constant PUSH_4 = 4;
    uint8 constant PUSH_5 = 5;
    uint8 constant PUSH_6 = 6;
    uint8 constant PUSH_7 = 7;
    uint8 constant PUSH_8 = 8;
    uint8 constant PUSH_9 = 9;
    uint8 constant PUSH_10 = 10;
    uint8 constant PUSH_11 = 11;
    uint8 constant PUSH_12 = 12;
    uint8 constant PUSH_13 = 13;
    uint8 constant PUSH_14 = 14;
    uint8 constant PUSH_15 = 15;
    uint8 constant PUSH_16 = 16;
    uint8 constant PUSH_17 = 17;
    uint8 constant PUSH_18 = 18;
    uint8 constant PUSH_19 = 19;
    uint8 constant PUSH_20 = 20;
    uint8 constant PUSH_21 = 21;
    uint8 constant PUSH_22 = 22;
    uint8 constant PUSH_23 = 23;
    uint8 constant PUSH_24 = 24;
    uint8 constant PUSH_25 = 25;
    uint8 constant PUSH_26 = 26;
    uint8 constant PUSH_27 = 27;
    uint8 constant PUSH_28 = 28;
    uint8 constant PUSH_29 = 29;
    uint8 constant PUSH_30 = 30;
    uint8 constant PUSH_31 = 31;
    uint8 constant PUSH_32 = 32;

    uint8 constant GET_SLOT = 33;
    uint8 constant GET_TARGET = 34;
    uint8 constant STACK_SIZE = 35;
	uint8 constant IS_CONTRACT = 36;

    uint8 constant PUSH_BYTES = 40;
    uint8 constant PUSH_STACK = 41;
    uint8 constant PUSH_OUTPUT = 42;

    uint8 constant SET_TARGET = 50;
    uint8 constant SET_OUTPUT = 51;
    uint8 constant EVAL_LOOP = 52;
    uint8 constant EVAL = 53;
    uint8 constant ASSERT = 54;

    uint8 constant READ_SLOT = 60;
    uint8 constant READ_BYTES = 61;
    uint8 constant READ_ARRAY = 62;
    uint8 constant READ_HASHED_BYTES = 63;
    uint8 constant READ_SLOTS = 64;

    uint8 constant SET_SLOT = 70;
    uint8 constant ADD_SLOT = 71;
    uint8 constant FOLLOW = 72;

    uint8 constant DUP = 80;
    uint8 constant POP = 81;
    uint8 constant SWAP = 82;

    uint8 constant KECCAK = 90;
    uint8 constant CONCAT = 91;
    uint8 constant SLICE = 92;
    uint8 constant LENGTH = 93;

    uint8 constant PLUS = 100;
    uint8 constant TIMES = 101;
    uint8 constant DIVIDE = 102;
    uint8 constant MOD = 103;
	uint8 constant POW = 104;

    uint8 constant AND = 110;
    uint8 constant OR = 111;
    uint8 constant XOR = 112;
    uint8 constant SHIFT_LEFT = 113;
    uint8 constant SHIFT_RIGHT = 114;
    uint8 constant NOT = 115;

    uint8 constant IS_ZERO = 120;
    uint8 constant EQ = 121;
    uint8 constant LT = 122;
    uint8 constant GT = 123;

    uint8 constant DEBUG = 255;
}


// File @unruggable/gateways/contracts/GatewayFetcher.sol@v0.1.5

// Original license: SPDX_License_Identifier: MIT
pragma solidity ^0.8.0;

// only happens during request construction
error RequestOverflow();

library GatewayFetcher {
    // verifier execution is only constrainted by stack and gas
    // max outputs = 255
    // NOTE: this is developer configurable
    uint256 constant MAX_OPS = 8192;

    using GatewayFetcher for GatewayRequest;

    function newRequest(
        uint8 outputs
    ) internal pure returns (GatewayRequest memory) {
        return newCommand().addByte(outputs);
    }

    function newCommand() internal pure returns (GatewayRequest memory) {
        bytes memory v = new bytes(MAX_OPS);
        assembly {
            mstore(v, 0) // length = 0
        }
        return GatewayRequest(v);
    }

    function encode(
        GatewayRequest memory r
    ) internal pure returns (bytes memory) {
        return abi.encodePacked(r.ops);
    }

    function addByte(
        GatewayRequest memory r,
        uint8 i
    ) internal pure returns (GatewayRequest memory) {
        bytes memory v = r.ops;
        uint256 n = v.length;
        if (n >= MAX_OPS) revert RequestOverflow();
        assembly {
            mstore(v, add(n, 1)) // length += 1
            mstore8(add(add(v, 32), n), i) // append(i)
        }
        return r;
    }
    function addBytes(
        GatewayRequest memory r,
        bytes memory v
    ) internal pure returns (GatewayRequest memory) {
        bytes memory buf = r.ops;
        if (r.ops.length + v.length >= MAX_OPS) revert RequestOverflow();
        assembly {
            let dst := add(add(buf, 32), mload(buf)) // ptr to write
            let src := add(v, 32) // ptr to start read
            for {
                let src_end := add(src, mload(v)) // ptr to stop read
            } lt(src, src_end) {
                src := add(src, 32)
                dst := add(dst, 32)
            } {
                mstore(dst, mload(src)) // copy word
            }
            mstore(buf, add(mload(buf), mload(v))) // length += v.length
        }
        return r;
    }

    function debug(
        GatewayRequest memory r,
        string memory label
    ) internal pure returns (GatewayRequest memory) {
        bytes memory v = bytes(label);
        if (v.length >= 256) revert RequestOverflow();
        return r.addByte(GatewayOP.DEBUG).addByte(uint8(v.length)).addBytes(v);
    }

    function push(
        GatewayRequest memory r,
        bool x
    ) internal pure returns (GatewayRequest memory) {
        return r.push(x ? 1 : 0);
    }
    function push(
        GatewayRequest memory r,
        bytes32 x
    ) internal pure returns (GatewayRequest memory) {
        return r.push(uint256(x));
    }
    function push(
        GatewayRequest memory r,
        address x
    ) internal pure returns (GatewayRequest memory) {
        return r.push(uint160(x));
    }
    function push(
        GatewayRequest memory r,
        uint256 x
    ) internal pure returns (GatewayRequest memory) {
        // NOTE: compact request building is not necessary
        // this could just be: return r.addByte(GatewayOP.PUSH_32).addBytes(abi.encode(x));
        if (x == 0) return r.addByte(GatewayOP.PUSH_0);
        uint8 n = clz(x); // number of leading zeros
        x <<= (n << 3); // right pad
        n = 32 - n; // width w/o pad
        r.addByte(GatewayOP.PUSH_0 + n);
        bytes memory v = r.ops;
        assembly {
            let len := mload(v)
            mstore(add(add(v, 32), len), x) // append(x)
            mstore(v, add(len, n)) // length += n
        }
        return r;
    }
    function clz(uint256 x) private pure returns (uint8 n) {
        if (x < (1 << 128)) {
            x <<= 128;
            n |= 16;
        }
        if (x < (1 << 192)) {
            x <<= 64;
            n |= 8;
        }
        if (x < (1 << 224)) {
            x <<= 32;
            n |= 4;
        }
        if (x < (1 << 240)) {
            x <<= 16;
            n |= 2;
        }
        if (x < (1 << 248)) {
            n |= 1;
        }
    }

    function push(
        GatewayRequest memory r,
        string memory s
    ) internal pure returns (GatewayRequest memory) {
        return r.push(bytes(s));
    }
    function push(
        GatewayRequest memory r,
        GatewayRequest memory p
    ) internal pure returns (GatewayRequest memory) {
        return r.push(p.encode());
    }
    function push(
        GatewayRequest memory r,
        bytes memory v
    ) internal pure returns (GatewayRequest memory) {
        return r.addByte(GatewayOP.PUSH_BYTES).push(v.length).addBytes(v);
    }

    function getSlot(
        GatewayRequest memory r
    ) internal pure returns (GatewayRequest memory) {
        return r.addByte(GatewayOP.GET_SLOT);
    }
    function getTarget(
        GatewayRequest memory r
    ) internal pure returns (GatewayRequest memory) {
        return r.addByte(GatewayOP.GET_TARGET);
    }
    function stackCount(
        GatewayRequest memory r
    ) internal pure returns (GatewayRequest memory) {
        return r.addByte(GatewayOP.STACK_SIZE);
    }
    function isContract(
        GatewayRequest memory r
    ) internal pure returns (GatewayRequest memory) {
        return r.addByte(GatewayOP.IS_CONTRACT);
    }

    function pushStack(
        GatewayRequest memory r,
        uint256 i
    ) internal pure returns (GatewayRequest memory) {
        return r.push(i).addByte(GatewayOP.PUSH_STACK);
        // r.stackCount().push(1).subtract().push(i).subtract().addByte(GatewayOP.DUP);
    }
    function pushOutput(
        GatewayRequest memory r,
        uint256 i
    ) internal pure returns (GatewayRequest memory) {
        return r.push(i).addByte(GatewayOP.PUSH_OUTPUT);
    }

    function target(
        GatewayRequest memory r
    ) internal pure returns (GatewayRequest memory) {
        return r.addByte(GatewayOP.SET_TARGET);
    }
    function setTarget(
        GatewayRequest memory r,
        address a
    ) internal pure returns (GatewayRequest memory) {
        return r.push(a).target();
    }

    function output(
        GatewayRequest memory r
    ) internal pure returns (GatewayRequest memory) {
        return r.addByte(GatewayOP.SET_OUTPUT);
    }
    function setOutput(
        GatewayRequest memory r,
        uint8 i
    ) internal pure returns (GatewayRequest memory) {
        return r.push(i).output();
    }
    function eval(
        GatewayRequest memory r
    ) internal pure returns (GatewayRequest memory) {
        return r.push(true).evalIf();
    }
    function evalIf(
        GatewayRequest memory r
    ) internal pure returns (GatewayRequest memory) {
        return r.addByte(GatewayOP.EVAL);
    }
    function evalLoop(
        GatewayRequest memory r,
        uint8 flags
    ) internal pure returns (GatewayRequest memory) {
        return r.evalLoop(flags, 255);
    }
    function evalLoop(
        GatewayRequest memory r,
        uint8 flags,
        uint256 count
    ) internal pure returns (GatewayRequest memory) {
        return r.push(count).addByte(GatewayOP.EVAL_LOOP).addByte(flags);
    }
    function exit(
        GatewayRequest memory r,
        uint8 exitCode
    ) internal pure returns (GatewayRequest memory) {
        return r.push(false).assertNonzero(exitCode);
    }
    function assertNonzero(
        GatewayRequest memory r,
        uint8 exitCode
    ) internal pure returns (GatewayRequest memory) {
        return r.addByte(GatewayOP.ASSERT).addByte(exitCode);
    }
    function requireContract(
        GatewayRequest memory r,
        uint8 exitCode
    ) internal pure returns (GatewayRequest memory) {
        return r.isContract().assertNonzero(exitCode);
    }
    function requireNonzero(
        GatewayRequest memory r,
        uint8 exitCode
    ) internal pure returns (GatewayRequest memory) {
        return r.dup().assertNonzero(exitCode);
    }

    function setSlot(
        GatewayRequest memory r,
        uint256 x
    ) internal pure returns (GatewayRequest memory) {
        return r.push(x).slot();
    }
    function offset(
        GatewayRequest memory r,
        uint256 dx
    ) internal pure returns (GatewayRequest memory) {
        return r.push(dx).addSlot();
    }
    function addSlot(
        GatewayRequest memory r
    ) internal pure returns (GatewayRequest memory) {
        return r.addByte(GatewayOP.ADD_SLOT);
        // return r.getSlot().add().slot();
    }
    function slot(
        GatewayRequest memory r
    ) internal pure returns (GatewayRequest memory) {
        return r.addByte(GatewayOP.SET_SLOT);
    }
    function follow(
        GatewayRequest memory r
    ) internal pure returns (GatewayRequest memory) {
        return r.addByte(GatewayOP.FOLLOW);
        // return r.getSlot().concat().keccak().slot();
    }
    function followIndex(
        GatewayRequest memory r
    ) internal pure returns (GatewayRequest memory) {
        return r.getSlot().keccak().slot().addSlot();
    }

    function read(
        GatewayRequest memory r
    ) internal pure returns (GatewayRequest memory) {
        return r.addByte(GatewayOP.READ_SLOT);
    }
    function read(
        GatewayRequest memory r,
        uint256 n
    ) internal pure returns (GatewayRequest memory) {
        return r.push(n).addByte(GatewayOP.READ_SLOTS);
    }
    function readBytes(
        GatewayRequest memory r
    ) internal pure returns (GatewayRequest memory) {
        return r.addByte(GatewayOP.READ_BYTES);
    }
    function readHashedBytes(
        GatewayRequest memory r
    ) internal pure returns (GatewayRequest memory) {
        return r.addByte(GatewayOP.READ_HASHED_BYTES);
    }
    function readArray(
        GatewayRequest memory r,
        uint256 step
    ) internal pure returns (GatewayRequest memory) {
        return r.push(step).addByte(GatewayOP.READ_ARRAY);
    }

    function pop(
        GatewayRequest memory r
    ) internal pure returns (GatewayRequest memory) {
        return r.addByte(GatewayOP.POP);
    }
    function dup(
        GatewayRequest memory r
    ) internal pure returns (GatewayRequest memory) {
        return r.dup(0);
    }
    function dup(
        GatewayRequest memory r,
        uint256 back
    ) internal pure returns (GatewayRequest memory) {
        return r.push(back).addByte(GatewayOP.DUP);
    }
    function swap(
        GatewayRequest memory r
    ) internal pure returns (GatewayRequest memory) {
        return r.swap(1);
    }
    function swap(
        GatewayRequest memory r,
        uint256 back
    ) internal pure returns (GatewayRequest memory) {
        return r.push(back).addByte(GatewayOP.SWAP);
    }

    function concat(
        GatewayRequest memory r
    ) internal pure returns (GatewayRequest memory) {
        return r.addByte(GatewayOP.CONCAT);
    }
    function keccak(
        GatewayRequest memory r
    ) internal pure returns (GatewayRequest memory) {
        return r.addByte(GatewayOP.KECCAK);
    }
    function slice(
        GatewayRequest memory r
    ) internal pure returns (GatewayRequest memory) {
        return r.addByte(GatewayOP.SLICE);
    }
    function slice(
        GatewayRequest memory r,
        uint256 pos,
        uint256 len
    ) internal pure returns (GatewayRequest memory) {
        return r.push(pos).push(len).slice();
    }
    function length(
        GatewayRequest memory r
    ) internal pure returns (GatewayRequest memory) {
        return r.addByte(GatewayOP.LENGTH);
    }

    function plus(
        GatewayRequest memory r
    ) internal pure returns (GatewayRequest memory) {
        return r.addByte(GatewayOP.PLUS);
    }
    function twosComplement(
        GatewayRequest memory r
    ) internal pure returns (GatewayRequest memory) {
        return r.not().push(1).plus();
    }
    function subtract(
        GatewayRequest memory r
    ) internal pure returns (GatewayRequest memory) {
        return r.twosComplement().plus();
    }
    function times(
        GatewayRequest memory r
    ) internal pure returns (GatewayRequest memory) {
        return r.addByte(GatewayOP.TIMES);
    }
    function divide(
        GatewayRequest memory r
    ) internal pure returns (GatewayRequest memory) {
        return r.addByte(GatewayOP.DIVIDE);
    }
    function mod(
        GatewayRequest memory r
    ) internal pure returns (GatewayRequest memory) {
        return r.addByte(GatewayOP.MOD);
    }
    function pow(
        GatewayRequest memory r
    ) internal pure returns (GatewayRequest memory) {
        return r.addByte(GatewayOP.POW);
    }
    function and(
        GatewayRequest memory r
    ) internal pure returns (GatewayRequest memory) {
        return r.addByte(GatewayOP.AND);
    }
    function or(
        GatewayRequest memory r
    ) internal pure returns (GatewayRequest memory) {
        return r.addByte(GatewayOP.OR);
    }
    function xor(
        GatewayRequest memory r
    ) internal pure returns (GatewayRequest memory) {
        return r.addByte(GatewayOP.XOR);
    }
    function isZero(
        GatewayRequest memory r
    ) internal pure returns (GatewayRequest memory) {
        return r.addByte(GatewayOP.IS_ZERO);
    }
    function not(
        GatewayRequest memory r
    ) internal pure returns (GatewayRequest memory) {
        return r.addByte(GatewayOP.NOT);
    }
    function shl(
        GatewayRequest memory r,
        uint8 shift
    ) internal pure returns (GatewayRequest memory) {
        return r.push(shift).addByte(GatewayOP.SHIFT_LEFT);
    }
    function shr(
        GatewayRequest memory r,
        uint8 shift
    ) internal pure returns (GatewayRequest memory) {
        return r.push(shift).addByte(GatewayOP.SHIFT_RIGHT);
    }
    function eq(
        GatewayRequest memory r
    ) internal pure returns (GatewayRequest memory) {
        return r.addByte(GatewayOP.EQ);
    }
    function lt(
        GatewayRequest memory r
    ) internal pure returns (GatewayRequest memory) {
        return r.addByte(GatewayOP.LT);
    }
    function gt(
        GatewayRequest memory r
    ) internal pure returns (GatewayRequest memory) {
        return r.addByte(GatewayOP.GT);
    }
    function neq(
        GatewayRequest memory r
    ) internal pure returns (GatewayRequest memory) {
        return r.eq().isZero();
    }
    function lte(
        GatewayRequest memory r
    ) internal pure returns (GatewayRequest memory) {
        return r.gt().isZero();
    }
    function gte(
        GatewayRequest memory r
    ) internal pure returns (GatewayRequest memory) {
        return r.lt().isZero();
    }
    function dup2(
        GatewayRequest memory r
    ) internal pure returns (GatewayRequest memory) {
        return r.dup(1).dup(1);
    }
    function min(
        GatewayRequest memory r
    ) internal pure returns (GatewayRequest memory) {
        return r.dup2().gt().addByte(GatewayOP.SWAP).pop();
    }
    function max(
        GatewayRequest memory r
    ) internal pure returns (GatewayRequest memory) {
        return r.dup2().lt().addByte(GatewayOP.SWAP).pop();
    }
}


// File @unruggable/gateways/contracts/IGatewayProtocol.sol@v0.1.5

// Original license: SPDX_License_Identifier: MIT
pragma solidity ^0.8.0;

interface IGatewayProtocol {
    function proveRequest(
        bytes memory context,
        GatewayRequest memory req
    ) external pure returns (bytes memory);
}


// File @unruggable/gateways/contracts/IGatewayVerifier.sol@v0.1.5

// Original license: SPDX_License_Identifier: MIT
pragma solidity ^0.8.0;

error CommitTooOld(uint256 latest, uint256 got, uint256 window);
error CommitTooNew(uint256 latest, uint256 got);

interface IGatewayVerifier {
    function getLatestContext() external view returns (bytes memory);
    function gatewayURLs() external view returns (string[] memory);

    function getStorageValues(
        bytes memory context,
        GatewayRequest memory req,
        bytes memory proof
    ) external view returns (bytes[] memory values, uint8 exitCode);
}


// File @unruggable/gateways/contracts/GatewayFetchTarget.sol@v0.1.5

// Original license: SPDX_License_Identifier: MIT
pragma solidity ^0.8.0;



error OffchainLookup(
    address from,
    string[] urls,
    bytes request,
    bytes4 callback,
    bytes carry
);

abstract contract GatewayFetchTarget {
    struct Session {
        IGatewayVerifier verifier;
        bytes context;
        GatewayRequest req;
        bytes4 callback;
        bytes carry;
    }

    function fetch(
        IGatewayVerifier verifier,
        GatewayRequest memory req,
        bytes4 callback
    ) internal view {
        fetch(verifier, req, callback, '', new string[](0));
    }

    function fetch(
        IGatewayVerifier verifier,
        GatewayRequest memory req,
        bytes4 callback,
        bytes memory carry,
        string[] memory urls
    ) internal view {
        bytes memory context = verifier.getLatestContext();
        if (urls.length == 0) urls = verifier.gatewayURLs();
        revert OffchainLookup(
            address(this),
            urls,
            abi.encodeCall(IGatewayProtocol.proveRequest, (context, req)),
            this.fetchCallback.selector,
            abi.encode(Session(verifier, context, req, callback, carry))
        );
    }

    function fetchCallback(
        bytes calldata response,
        bytes calldata carry
    ) external view {
        Session memory ses = abi.decode(carry, (Session));
        (bytes[] memory values, uint8 exitCode) = ses.verifier.getStorageValues(
            ses.context,
            ses.req,
            response
        );
        (bool ok, bytes memory ret) = address(this).staticcall(
            abi.encodeWithSelector(ses.callback, values, exitCode, ses.carry)
        );
        if (ok) {
            assembly {
                return(add(ret, 32), mload(ret))
            }
        } else {
            assembly {
                revert(add(ret, 32), mload(ret))
            }
        }
    }
}


// File contracts/BaseResolver.sol

// Original license: SPDX_License_Identifier: MIT
pragma solidity ^0.8.23;


interface IExtendedResolver {
    function resolve(
        bytes memory,
        bytes memory
    ) external view returns (bytes memory);
}

bytes4 constant SEL_addr60 = 0x3b3b57de; // addr(byte32)
bytes4 constant SEL_addr = 0xf1cb7e06; // addr(bytes32,uint256)
bytes4 constant SEL_text = 0x59d1d43c; // text(bytes32,string)
bytes4 constant SEL_contenthash = 0xbc1c58d1; // contenthash(bytes32)

uint256 constant SLOT_VERSIONS = 0;
uint256 constant SLOT_ADDR = 2;
uint256 constant SLOT_TEXT = 10;
uint256 constant SLOT_CONTENTHASH = 3;

// https://adraffy.github.io/keccak.js/test/demo.html#algo=namehash&s=base.eth&escape=1&encoding=utf8
bytes32 constant NODE_BASE_ETH = 0xff1e3c0eb00ec714e34b6114125fbde1dea2f24a72fbf672e7b7fd5690328e10;

contract BasenameResolver is GatewayFetchTarget, IExtendedResolver {
    using GatewayFetcher for GatewayRequest;

    IGatewayVerifier immutable _verifier;
    address immutable _target;

    constructor(IGatewayVerifier verifier, address target) {
        _verifier = verifier;
        _target = target;
    }

    function supportsInterface(bytes4 x) external pure returns (bool) {
        return x == type(IExtendedResolver).interfaceId;
    }

    function resolve(
        bytes calldata name,
        bytes calldata data
    ) external view returns (bytes memory) {
        bytes32 label = _leadingLabelhash(name);
        bytes32 node = keccak256(abi.encode(NODE_BASE_ETH, label));
        GatewayRequest memory req = GatewayFetcher.newRequest(1);
        req.setTarget(_target);
        req.push(node); // ==> node
        req.setSlot(SLOT_VERSIONS);
        req.pushStack(0);
        req.follow();
        req.read(); // ==> version
        if (bytes4(data) == SEL_addr60) {
            req.setSlot(SLOT_ADDR);
            req.pushStack(1).follow();
            req.pushStack(0).follow();
            req.push(60).follow();
            req.readBytes().setOutput(0);
        } else if (bytes4(data) == SEL_addr) {
            (, uint256 coinType) = abi.decode(data[4:], (bytes32, uint256));
            req.setSlot(SLOT_ADDR);
            req.pushStack(1).follow();
            req.pushStack(0).follow();
            req.push(coinType).follow();
            req.readBytes().setOutput(0);
        } else if (bytes4(data) == SEL_text) {
            (, string memory key) = abi.decode(data[4:], (bytes32, string));
            req.setSlot(SLOT_TEXT);
            req.pushStack(1).follow();
            req.pushStack(0).follow();
            req.push(key).follow();
            req.readBytes().setOutput(0);
        } else if (bytes4(data) == SEL_contenthash) {
            req.setSlot(SLOT_CONTENTHASH);
            req.pushStack(1).follow();
            req.pushStack(0).follow();
            req.readBytes().setOutput(0);
        } else {
            return new bytes(64);
        }
        fetch(
            _verifier,
            req,
            this.resolveCallback.selector,
            data,
            new string[](0)
        );
    }

    function resolveCallback(
        bytes[] memory values,
        uint8 /*exitCode*/,
        bytes memory data
    ) external pure returns (bytes memory) {
        bytes memory value = values[0];
        if (bytes4(data) == SEL_addr60) {
            return abi.encode(address(bytes20(value)));
        } else {
            return abi.encode(value);
        }
    }

    function _leadingLabelhash(
        bytes calldata name
    ) internal pure returns (bytes32) {
        uint256 n = uint8(name[0]);
        return keccak256(name[1:1 + n]);
    }
}