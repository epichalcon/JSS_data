// Sources flattened with hardhat v2.22.17 https://hardhat.org

// SPDX-License-Identifier: MIT

// File @ensdomains/ens-contracts/contracts/resolvers/profiles/IABIResolver.sol@v1.2.2

// Original license: SPDX_License_Identifier: MIT
pragma solidity >=0.8.4;

interface IABIResolver {
    event ABIChanged(bytes32 indexed node, uint256 indexed contentType);

    /**
     * Returns the ABI associated with an ENS node.
     * Defined in EIP205.
     * @param node The ENS node to query
     * @param contentTypes A bitwise OR of the ABI formats accepted by the caller.
     * @return contentType The content type of the return value
     * @return data The ABI data
     */
    function ABI(
        bytes32 node,
        uint256 contentTypes
    ) external view returns (uint256, bytes memory);
}


// File @ensdomains/ens-contracts/contracts/resolvers/profiles/IAddressResolver.sol@v1.2.2

// Original license: SPDX_License_Identifier: MIT
pragma solidity >=0.8.4;

/**
 * Interface for the new (multicoin) addr function.
 */
interface IAddressResolver {
    event AddressChanged(
        bytes32 indexed node,
        uint256 coinType,
        bytes newAddress
    );

    function addr(
        bytes32 node,
        uint256 coinType
    ) external view returns (bytes memory);
}


// File @ensdomains/ens-contracts/contracts/resolvers/profiles/IAddrResolver.sol@v1.2.2

// Original license: SPDX_License_Identifier: MIT
pragma solidity >=0.8.4;

/**
 * Interface for the legacy (ETH-only) addr function.
 */
interface IAddrResolver {
    event AddrChanged(bytes32 indexed node, address a);

    /**
     * Returns the address associated with an ENS node.
     * @param node The ENS node to query.
     * @return The associated address.
     */
    function addr(bytes32 node) external view returns (address payable);
}


// File @ensdomains/ens-contracts/contracts/resolvers/profiles/IContentHashResolver.sol@v1.2.2

// Original license: SPDX_License_Identifier: MIT
pragma solidity >=0.8.4;

interface IContentHashResolver {
    event ContenthashChanged(bytes32 indexed node, bytes hash);

    /**
     * Returns the contenthash associated with an ENS node.
     * @param node The ENS node to query.
     * @return The associated contenthash.
     */
    function contenthash(bytes32 node) external view returns (bytes memory);
}


// File @ensdomains/ens-contracts/contracts/resolvers/profiles/IDNSRecordResolver.sol@v1.2.2

// Original license: SPDX_License_Identifier: MIT
pragma solidity >=0.8.4;

interface IDNSRecordResolver {
    // DNSRecordChanged is emitted whenever a given node/name/resource's RRSET is updated.
    event DNSRecordChanged(
        bytes32 indexed node,
        bytes name,
        uint16 resource,
        bytes record
    );
    // DNSRecordDeleted is emitted whenever a given node/name/resource's RRSET is deleted.
    event DNSRecordDeleted(bytes32 indexed node, bytes name, uint16 resource);

    /**
     * Obtain a DNS record.
     * @param node the namehash of the node for which to fetch the record
     * @param name the keccak-256 hash of the fully-qualified name for which to fetch the record
     * @param resource the ID of the resource as per https://en.wikipedia.org/wiki/List_of_DNS_record_types
     * @return the DNS record in wire format if present, otherwise empty
     */
    function dnsRecord(
        bytes32 node,
        bytes32 name,
        uint16 resource
    ) external view returns (bytes memory);
}


// File @ensdomains/ens-contracts/contracts/resolvers/profiles/IDNSZoneResolver.sol@v1.2.2

// Original license: SPDX_License_Identifier: MIT
pragma solidity >=0.8.4;

interface IDNSZoneResolver {
    // DNSZonehashChanged is emitted whenever a given node's zone hash is updated.
    event DNSZonehashChanged(
        bytes32 indexed node,
        bytes lastzonehash,
        bytes zonehash
    );

    /**
     * zonehash obtains the hash for the zone.
     * @param node The ENS node to query.
     * @return The associated contenthash.
     */
    function zonehash(bytes32 node) external view returns (bytes memory);
}


// File @ensdomains/ens-contracts/contracts/resolvers/profiles/IExtendedResolver.sol@v1.2.2

// Original license: SPDX_License_Identifier: MIT
pragma solidity ^0.8.4;

interface IExtendedResolver {
    function resolve(
        bytes memory name,
        bytes memory data
    ) external view returns (bytes memory);
}


// File @ensdomains/ens-contracts/contracts/resolvers/profiles/IInterfaceResolver.sol@v1.2.2

// Original license: SPDX_License_Identifier: MIT
pragma solidity >=0.8.4;

interface IInterfaceResolver {
    event InterfaceChanged(
        bytes32 indexed node,
        bytes4 indexed interfaceID,
        address implementer
    );

    /**
     * Returns the address of a contract that implements the specified interface for this name.
     * If an implementer has not been set for this interfaceID and name, the resolver will query
     * the contract at `addr()`. If `addr()` is set, a contract exists at that address, and that
     * contract implements EIP165 and returns `true` for the specified interfaceID, its address
     * will be returned.
     * @param node The ENS node to query.
     * @param interfaceID The EIP 165 interface ID to check for.
     * @return The address that implements this interface, or 0 if the interface is unsupported.
     */
    function interfaceImplementer(
        bytes32 node,
        bytes4 interfaceID
    ) external view returns (address);
}


// File @ensdomains/ens-contracts/contracts/resolvers/profiles/INameResolver.sol@v1.2.2

// Original license: SPDX_License_Identifier: MIT
pragma solidity >=0.8.4;

interface INameResolver {
    event NameChanged(bytes32 indexed node, string name);

    /**
     * Returns the name associated with an ENS node, for reverse records.
     * Defined in EIP181.
     * @param node The ENS node to query.
     * @return The associated name.
     */
    function name(bytes32 node) external view returns (string memory);
}


// File @ensdomains/ens-contracts/contracts/resolvers/profiles/IPubkeyResolver.sol@v1.2.2

// Original license: SPDX_License_Identifier: MIT
pragma solidity >=0.8.4;

interface IPubkeyResolver {
    event PubkeyChanged(bytes32 indexed node, bytes32 x, bytes32 y);

    /**
     * Returns the SECP256k1 public key associated with an ENS node.
     * Defined in EIP 619.
     * @param node The ENS node to query
     * @return x The X coordinate of the curve point for the public key.
     * @return y The Y coordinate of the curve point for the public key.
     */
    function pubkey(bytes32 node) external view returns (bytes32 x, bytes32 y);
}


// File @ensdomains/ens-contracts/contracts/resolvers/profiles/ITextResolver.sol@v1.2.2

// Original license: SPDX_License_Identifier: MIT
pragma solidity >=0.8.4;

interface ITextResolver {
    event TextChanged(
        bytes32 indexed node,
        string indexed indexedKey,
        string key,
        string value
    );

    /**
     * Returns the text data associated with an ENS node and key.
     * @param node The ENS node to query.
     * @param key The text data key to query.
     * @return The associated text data.
     */
    function text(
        bytes32 node,
        string calldata key
    ) external view returns (string memory);
}


// File @openzeppelin/contracts/utils/introspection/IERC165.sol@v5.1.0

// Original license: SPDX_License_Identifier: MIT
// OpenZeppelin Contracts (last updated v5.1.0) (utils/introspection/IERC165.sol)

pragma solidity ^0.8.20;

/**
 * @dev Interface of the ERC-165 standard, as defined in the
 * https://eips.ethereum.org/EIPS/eip-165[ERC].
 *
 * Implementers can declare support of contract interfaces, which can then be
 * queried by others ({ERC165Checker}).
 *
 * For an implementation, see {ERC165}.
 */
interface IERC165 {
    /**
     * @dev Returns true if this contract implements the interface defined by
     * `interfaceId`. See the corresponding
     * https://eips.ethereum.org/EIPS/eip-165#how-interfaces-are-identified[ERC section]
     * to learn more about how these ids are created.
     *
     * This function call must use less than 30 000 gas.
     */
    function supportsInterface(bytes4 interfaceId) external view returns (bool);
}


// File @ensdomains/ens-contracts/contracts/resolvers/Resolver.sol@v1.2.2

// Original license: SPDX_License_Identifier: MIT
pragma solidity >=0.8.4;












/**
 * A generic resolver interface which includes all the functions including the ones deprecated
 */
interface Resolver is
    IERC165,
    IABIResolver,
    IAddressResolver,
    IAddrResolver,
    IContentHashResolver,
    IDNSRecordResolver,
    IDNSZoneResolver,
    IInterfaceResolver,
    INameResolver,
    IPubkeyResolver,
    ITextResolver,
    IExtendedResolver
{
    /* Deprecated events */
    event ContentChanged(bytes32 indexed node, bytes32 hash);

    function setApprovalForAll(address, bool) external;

    function approve(bytes32 node, address delegate, bool approved) external;

    function isApprovedForAll(address account, address operator) external;

    function isApprovedFor(
        address owner,
        bytes32 node,
        address delegate
    ) external;

    function setABI(
        bytes32 node,
        uint256 contentType,
        bytes calldata data
    ) external;

    function setAddr(bytes32 node, address addr) external;

    function setAddr(bytes32 node, uint256 coinType, bytes calldata a) external;

    function setContenthash(bytes32 node, bytes calldata hash) external;

    function setDnsrr(bytes32 node, bytes calldata data) external;

    function setName(bytes32 node, string calldata _name) external;

    function setPubkey(bytes32 node, bytes32 x, bytes32 y) external;

    function setText(
        bytes32 node,
        string calldata key,
        string calldata value
    ) external;

    function setInterface(
        bytes32 node,
        bytes4 interfaceID,
        address implementer
    ) external;

    function multicall(
        bytes[] calldata data
    ) external returns (bytes[] memory results);

    function multicallWithNodeCheck(
        bytes32 nodehash,
        bytes[] calldata data
    ) external returns (bytes[] memory results);

    /* Deprecated functions */
    function content(bytes32 node) external view returns (bytes32);

    function multihash(bytes32 node) external view returns (bytes memory);

    function setContent(bytes32 node, bytes32 hash) external;

    function setMultihash(bytes32 node, bytes calldata hash) external;
}


// File contracts/Governance/libraries/SafeResolver.sol

// Original license: SPDX_License_Identifier: MIT
pragma solidity ^0.8.20;

/**
 * @dev Goal is to not revert on custom ENS resolvers
 */
library SafeResolver {
    function safeaddr(IAddressResolver resolver, bytes32 node, uint256 coinType) internal view returns (address) {
        (bool success, bytes memory data) = address(resolver).staticcall(abi.encodeWithSelector(resolver.addr.selector, node, coinType));
        if (!success || data.length == 0) {
            return address(0);
        }
        return abi.decode(data, (address));
    }

    function safeaddr(IAddrResolver resolver, bytes32 node) internal view returns (address) {
        (bool success, bytes memory data) = address(resolver).staticcall(abi.encodeWithSelector(resolver.addr.selector, node));
        if (!success || data.length == 0) {
            return address(0);
        }
        return abi.decode(data, (address));
    }

    function safecontenthash(IContentHashResolver resolver, bytes32 node) internal view returns (bytes memory) {
        (bool success, bytes memory data) = address(resolver).staticcall(abi.encodeWithSelector(resolver.contenthash.selector, node));
        if (!success || data.length == 0) {
            return new bytes(0);
        }
        return abi.decode(data, (bytes));
    }

    function safename(INameResolver resolver, bytes32 node) internal view returns (string memory) {
        (bool success, bytes memory data) = address(resolver).staticcall(abi.encodeWithSelector(resolver.name.selector, node));
        if (!success || data.length == 0) {
            return '';
        }
        return abi.decode(data, (string));
    }

    function safetext(ITextResolver resolver, bytes32 node, string memory key) internal view returns (string memory) {
        (bool success, bytes memory data) = address(resolver).staticcall(abi.encodeWithSelector(resolver.text.selector, node, key));
        if (!success || data.length == 0) {
            return '';
        }
        return abi.decode(data, (string));
    }   
}


// File @ensdomains/ens-contracts/contracts/registry/ENS.sol@v1.2.2

// Original license: SPDX_License_Identifier: MIT
pragma solidity >=0.8.4;

interface ENS {
    // Logged when the owner of a node assigns a new owner to a subnode.
    event NewOwner(bytes32 indexed node, bytes32 indexed label, address owner);

    // Logged when the owner of a node transfers ownership to a new account.
    event Transfer(bytes32 indexed node, address owner);

    // Logged when the resolver for a node changes.
    event NewResolver(bytes32 indexed node, address resolver);

    // Logged when the TTL of a node changes
    event NewTTL(bytes32 indexed node, uint64 ttl);

    // Logged when an operator is added or removed.
    event ApprovalForAll(
        address indexed owner,
        address indexed operator,
        bool approved
    );

    function setRecord(
        bytes32 node,
        address owner,
        address resolver,
        uint64 ttl
    ) external;

    function setSubnodeRecord(
        bytes32 node,
        bytes32 label,
        address owner,
        address resolver,
        uint64 ttl
    ) external;

    function setSubnodeOwner(
        bytes32 node,
        bytes32 label,
        address owner
    ) external returns (bytes32);

    function setResolver(bytes32 node, address resolver) external;

    function setOwner(bytes32 node, address owner) external;

    function setTTL(bytes32 node, uint64 ttl) external;

    function setApprovalForAll(address operator, bool approved) external;

    function owner(bytes32 node) external view returns (address);

    function resolver(bytes32 node) external view returns (address);

    function ttl(bytes32 node) external view returns (uint64);

    function recordExists(bytes32 node) external view returns (bool);

    function isApprovedForAll(
        address owner,
        address operator
    ) external view returns (bool);
}


// File @openzeppelin/contracts/utils/structs/EnumerableSet.sol@v5.1.0

// Original license: SPDX_License_Identifier: MIT
// OpenZeppelin Contracts (last updated v5.1.0) (utils/structs/EnumerableSet.sol)
// This file was procedurally generated from scripts/generate/templates/EnumerableSet.js.

pragma solidity ^0.8.20;

/**
 * @dev Library for managing
 * https://en.wikipedia.org/wiki/Set_(abstract_data_type)[sets] of primitive
 * types.
 *
 * Sets have the following properties:
 *
 * - Elements are added, removed, and checked for existence in constant time
 * (O(1)).
 * - Elements are enumerated in O(n). No guarantees are made on the ordering.
 *
 * ```solidity
 * contract Example {
 *     // Add the library methods
 *     using EnumerableSet for EnumerableSet.AddressSet;
 *
 *     // Declare a set state variable
 *     EnumerableSet.AddressSet private mySet;
 * }
 * ```
 *
 * As of v3.3.0, sets of type `bytes32` (`Bytes32Set`), `address` (`AddressSet`)
 * and `uint256` (`UintSet`) are supported.
 *
 * [WARNING]
 * ====
 * Trying to delete such a structure from storage will likely result in data corruption, rendering the structure
 * unusable.
 * See https://github.com/ethereum/solidity/pull/11843[ethereum/solidity#11843] for more info.
 *
 * In order to clean an EnumerableSet, you can either remove all elements one by one or create a fresh instance using an
 * array of EnumerableSet.
 * ====
 */
library EnumerableSet {
    // To implement this library for multiple types with as little code
    // repetition as possible, we write it in terms of a generic Set type with
    // bytes32 values.
    // The Set implementation uses private functions, and user-facing
    // implementations (such as AddressSet) are just wrappers around the
    // underlying Set.
    // This means that we can only create new EnumerableSets for types that fit
    // in bytes32.

    struct Set {
        // Storage of set values
        bytes32[] _values;
        // Position is the index of the value in the `values` array plus 1.
        // Position 0 is used to mean a value is not in the set.
        mapping(bytes32 value => uint256) _positions;
    }

    /**
     * @dev Add a value to a set. O(1).
     *
     * Returns true if the value was added to the set, that is if it was not
     * already present.
     */
    function _add(Set storage set, bytes32 value) private returns (bool) {
        if (!_contains(set, value)) {
            set._values.push(value);
            // The value is stored at length-1, but we add 1 to all indexes
            // and use 0 as a sentinel value
            set._positions[value] = set._values.length;
            return true;
        } else {
            return false;
        }
    }

    /**
     * @dev Removes a value from a set. O(1).
     *
     * Returns true if the value was removed from the set, that is if it was
     * present.
     */
    function _remove(Set storage set, bytes32 value) private returns (bool) {
        // We cache the value's position to prevent multiple reads from the same storage slot
        uint256 position = set._positions[value];

        if (position != 0) {
            // Equivalent to contains(set, value)
            // To delete an element from the _values array in O(1), we swap the element to delete with the last one in
            // the array, and then remove the last element (sometimes called as 'swap and pop').
            // This modifies the order of the array, as noted in {at}.

            uint256 valueIndex = position - 1;
            uint256 lastIndex = set._values.length - 1;

            if (valueIndex != lastIndex) {
                bytes32 lastValue = set._values[lastIndex];

                // Move the lastValue to the index where the value to delete is
                set._values[valueIndex] = lastValue;
                // Update the tracked position of the lastValue (that was just moved)
                set._positions[lastValue] = position;
            }

            // Delete the slot where the moved value was stored
            set._values.pop();

            // Delete the tracked position for the deleted slot
            delete set._positions[value];

            return true;
        } else {
            return false;
        }
    }

    /**
     * @dev Returns true if the value is in the set. O(1).
     */
    function _contains(Set storage set, bytes32 value) private view returns (bool) {
        return set._positions[value] != 0;
    }

    /**
     * @dev Returns the number of values on the set. O(1).
     */
    function _length(Set storage set) private view returns (uint256) {
        return set._values.length;
    }

    /**
     * @dev Returns the value stored at position `index` in the set. O(1).
     *
     * Note that there are no guarantees on the ordering of values inside the
     * array, and it may change when more values are added or removed.
     *
     * Requirements:
     *
     * - `index` must be strictly less than {length}.
     */
    function _at(Set storage set, uint256 index) private view returns (bytes32) {
        return set._values[index];
    }

    /**
     * @dev Return the entire set in an array
     *
     * WARNING: This operation will copy the entire storage to memory, which can be quite expensive. This is designed
     * to mostly be used by view accessors that are queried without any gas fees. Developers should keep in mind that
     * this function has an unbounded cost, and using it as part of a state-changing function may render the function
     * uncallable if the set grows to a point where copying to memory consumes too much gas to fit in a block.
     */
    function _values(Set storage set) private view returns (bytes32[] memory) {
        return set._values;
    }

    // Bytes32Set

    struct Bytes32Set {
        Set _inner;
    }

    /**
     * @dev Add a value to a set. O(1).
     *
     * Returns true if the value was added to the set, that is if it was not
     * already present.
     */
    function add(Bytes32Set storage set, bytes32 value) internal returns (bool) {
        return _add(set._inner, value);
    }

    /**
     * @dev Removes a value from a set. O(1).
     *
     * Returns true if the value was removed from the set, that is if it was
     * present.
     */
    function remove(Bytes32Set storage set, bytes32 value) internal returns (bool) {
        return _remove(set._inner, value);
    }

    /**
     * @dev Returns true if the value is in the set. O(1).
     */
    function contains(Bytes32Set storage set, bytes32 value) internal view returns (bool) {
        return _contains(set._inner, value);
    }

    /**
     * @dev Returns the number of values in the set. O(1).
     */
    function length(Bytes32Set storage set) internal view returns (uint256) {
        return _length(set._inner);
    }

    /**
     * @dev Returns the value stored at position `index` in the set. O(1).
     *
     * Note that there are no guarantees on the ordering of values inside the
     * array, and it may change when more values are added or removed.
     *
     * Requirements:
     *
     * - `index` must be strictly less than {length}.
     */
    function at(Bytes32Set storage set, uint256 index) internal view returns (bytes32) {
        return _at(set._inner, index);
    }

    /**
     * @dev Return the entire set in an array
     *
     * WARNING: This operation will copy the entire storage to memory, which can be quite expensive. This is designed
     * to mostly be used by view accessors that are queried without any gas fees. Developers should keep in mind that
     * this function has an unbounded cost, and using it as part of a state-changing function may render the function
     * uncallable if the set grows to a point where copying to memory consumes too much gas to fit in a block.
     */
    function values(Bytes32Set storage set) internal view returns (bytes32[] memory) {
        bytes32[] memory store = _values(set._inner);
        bytes32[] memory result;

        assembly ("memory-safe") {
            result := store
        }

        return result;
    }

    // AddressSet

    struct AddressSet {
        Set _inner;
    }

    /**
     * @dev Add a value to a set. O(1).
     *
     * Returns true if the value was added to the set, that is if it was not
     * already present.
     */
    function add(AddressSet storage set, address value) internal returns (bool) {
        return _add(set._inner, bytes32(uint256(uint160(value))));
    }

    /**
     * @dev Removes a value from a set. O(1).
     *
     * Returns true if the value was removed from the set, that is if it was
     * present.
     */
    function remove(AddressSet storage set, address value) internal returns (bool) {
        return _remove(set._inner, bytes32(uint256(uint160(value))));
    }

    /**
     * @dev Returns true if the value is in the set. O(1).
     */
    function contains(AddressSet storage set, address value) internal view returns (bool) {
        return _contains(set._inner, bytes32(uint256(uint160(value))));
    }

    /**
     * @dev Returns the number of values in the set. O(1).
     */
    function length(AddressSet storage set) internal view returns (uint256) {
        return _length(set._inner);
    }

    /**
     * @dev Returns the value stored at position `index` in the set. O(1).
     *
     * Note that there are no guarantees on the ordering of values inside the
     * array, and it may change when more values are added or removed.
     *
     * Requirements:
     *
     * - `index` must be strictly less than {length}.
     */
    function at(AddressSet storage set, uint256 index) internal view returns (address) {
        return address(uint160(uint256(_at(set._inner, index))));
    }

    /**
     * @dev Return the entire set in an array
     *
     * WARNING: This operation will copy the entire storage to memory, which can be quite expensive. This is designed
     * to mostly be used by view accessors that are queried without any gas fees. Developers should keep in mind that
     * this function has an unbounded cost, and using it as part of a state-changing function may render the function
     * uncallable if the set grows to a point where copying to memory consumes too much gas to fit in a block.
     */
    function values(AddressSet storage set) internal view returns (address[] memory) {
        bytes32[] memory store = _values(set._inner);
        address[] memory result;

        assembly ("memory-safe") {
            result := store
        }

        return result;
    }

    // UintSet

    struct UintSet {
        Set _inner;
    }

    /**
     * @dev Add a value to a set. O(1).
     *
     * Returns true if the value was added to the set, that is if it was not
     * already present.
     */
    function add(UintSet storage set, uint256 value) internal returns (bool) {
        return _add(set._inner, bytes32(value));
    }

    /**
     * @dev Removes a value from a set. O(1).
     *
     * Returns true if the value was removed from the set, that is if it was
     * present.
     */
    function remove(UintSet storage set, uint256 value) internal returns (bool) {
        return _remove(set._inner, bytes32(value));
    }

    /**
     * @dev Returns true if the value is in the set. O(1).
     */
    function contains(UintSet storage set, uint256 value) internal view returns (bool) {
        return _contains(set._inner, bytes32(value));
    }

    /**
     * @dev Returns the number of values in the set. O(1).
     */
    function length(UintSet storage set) internal view returns (uint256) {
        return _length(set._inner);
    }

    /**
     * @dev Returns the value stored at position `index` in the set. O(1).
     *
     * Note that there are no guarantees on the ordering of values inside the
     * array, and it may change when more values are added or removed.
     *
     * Requirements:
     *
     * - `index` must be strictly less than {length}.
     */
    function at(UintSet storage set, uint256 index) internal view returns (uint256) {
        return uint256(_at(set._inner, index));
    }

    /**
     * @dev Return the entire set in an array
     *
     * WARNING: This operation will copy the entire storage to memory, which can be quite expensive. This is designed
     * to mostly be used by view accessors that are queried without any gas fees. Developers should keep in mind that
     * this function has an unbounded cost, and using it as part of a state-changing function may render the function
     * uncallable if the set grows to a point where copying to memory consumes too much gas to fit in a block.
     */
    function values(UintSet storage set) internal view returns (uint256[] memory) {
        bytes32[] memory store = _values(set._inner);
        uint256[] memory result;

        assembly ("memory-safe") {
            result := store
        }

        return result;
    }
}


// File contracts/Governance/interfaces/IRelayerRegistry.sol

// Original license: SPDX_License_Identifier: MIT
pragma solidity ^0.8.20;

interface IRelayerRegistry {
    function getRelayerBalance(address relayer) external view returns (uint256);

    function getRelayerEnsHash(address relayer) external view returns (bytes32);
    
    function isRelayerRegistered(address relayer, address toResolve) external view returns (bool);
}


// File contracts/Governance/libraries/ENSNamehash.sol

// Original license: SPDX_License_Identifier: MIT
pragma solidity ^0.8.20;

/*
 * @dev Solidity implementation of the ENS namehash algorithm.
 *
 * Warning! Does not normalize or validate names before hashing.
 * Original version can be found here https://github.com/JonahGroendal/ens-namehash/
 */
library ENSNamehash {
    function namehash(bytes memory domain) internal pure returns (bytes32) {
        return namehash(domain, 0);
    }

    function namehash(bytes memory domain, uint256 i) internal pure returns (bytes32) {
        if (domain.length <= i) return 0x0000000000000000000000000000000000000000000000000000000000000000;

        uint256 len = labelLength(domain, i);

        return keccak256(abi.encodePacked(namehash(domain, i + len + 1), keccak(domain, i, len)));
    }

    function labelLength(bytes memory domain, uint256 i) private pure returns (uint256) {
        uint256 len;
        while (i + len != domain.length && domain[i + len] != 0x2e) {
            len++;
        }
        return len;
    }

    function keccak(bytes memory data, uint256 offset, uint256 len) private pure returns (bytes32 ret) {
        require(offset + len <= data.length);
        assembly {
            ret := keccak256(add(add(data, 32), offset), len)
        }
    }
}


// File contracts/Unaudited/TovarishRegistry.sol

// Original license: SPDX_License_Identifier: MIT
pragma solidity ^0.8.20;






interface INameWrapper {
    function ownerOf(uint256 id) external view returns (address);
}

/**
 * @dev An alternative, secondary tornado cash relayer registry
 */
contract TovarishRegistry {
    using ENSNamehash for bytes;
    using SafeResolver for Resolver;
    using EnumerableSet for EnumerableSet.Bytes32Set;

    event PushedBytes(bytes32 indexed index, bytes toStore);
    event PushedChain(uint64 indexed chainId, string subdomain);
    event PushedRelayer(string ensName, bytes32 indexed ensHash, address indexed domainOwner, bool indexed alreadRegistered);
    event RemovedRelayer(string ensName, bytes32 indexed ensHash, address indexed domainOwner);
    event PrioritizedRelayer(string ensName, bytes32 indexed ensHash, bool isPrior);
    event UpdatedFee(uint256 newFee);
    event UpdatedOwner(address indexed newOwner);
    event Migrated(address indexed oldRegistry);

    bytes32 public constant tovarishSubname = keccak256(abi.encodePacked('tovarish-relayer'));

    ENS public immutable ensRegistry;
    INameWrapper public immutable nameWrapper;
    IRelayerRegistry public immutable relayerRegistry;

    address public owner;

    /**
     * Bytes storage
     */
    mapping(bytes32 => bytes) public bytesStore;

    /**
     * Chain Storage
     */

    // list of chainIds
    uint64[] public chainIds;

    mapping(uint64 => bool) public hasChainId;

    mapping(uint64 => string) public subdomains;

    /**
     * Relayer Storage
     */

    uint256 public registerFee;

    mapping(bytes32 => string) public hashToName;

    mapping(bytes32 => bool) public isPrior;

    EnumerableSet.Bytes32Set private namehashes;

    uint256 public lastUpdate;

    modifier onlyOwner() {
        require(msg.sender == owner, 'Not owner');
        _;
    }

    constructor(
        ENS _ensRegistry,
        INameWrapper _nameWrapper,
        IRelayerRegistry _relayerRegistry
    ) {
        ensRegistry = _ensRegistry;
        nameWrapper = _nameWrapper;
        relayerRegistry = _relayerRegistry;
        registerFee = 0.1 ether;
        owner = msg.sender;

        emit UpdatedFee(registerFee);
        emit UpdatedOwner(owner);
    }

    function storeBytes(bytes32 index, bytes memory toStore) external onlyOwner {
        bytesStore[index] = toStore;
        emit PushedBytes(index, toStore);
    }

    function addChain(uint64 chainId, string memory subdomain) public onlyOwner {
        if (!hasChainId[chainId]) {
            chainIds.push(chainId);
            hasChainId[chainId] = true;
        }

        subdomains[chainId] = subdomain;

        emit PushedChain(chainId, subdomain);
    }

    struct Chain {
        uint64 chainId;
        string subdomain;
    }

    function addChains(Chain[] memory chains) public {
        for (uint i; i < chains.length; ++i) {
            addChain(chains[i].chainId, chains[i].subdomain);
        }
    }

    /**
     * Push already registered relayer to this contract
     */
    function pushRelayer(string memory ensName) public {
        bytes32 ensHash = bytes(ensName).namehash();
        address domainOwner = getAddress(ensHash);
        bool isValidName = ensHash == relayerRegistry.getRelayerEnsHash(domainOwner);
        bool isRegistered = relayerRegistry.isRelayerRegistered(domainOwner, domainOwner);
        bool hasRelayer = namehashes.contains(ensHash);

        if (!hasRelayer && isValidName && isRegistered) {
            hashToName[ensHash] = ensName;
            namehashes.add(ensHash);

            lastUpdate = block.number;

            emit PushedRelayer(ensName, ensHash, domainOwner, true);
        }
    }

    function pushRelayers(string[] memory names) external {
        for (uint i; i < names.length; ++i) {
            pushRelayer(names[i]);
        }
    }

    function registerRelayer(string memory ensName) external payable {
        // Process fee
        {
            require(msg.sender == owner || msg.value == registerFee, 'Invalid fee');
            (bool success, ) = owner.call{ value: msg.value }('');
            require(success, 'Payment failed');
        }

        bytes32 ensHash = bytes(ensName).namehash();
        address domainOwner = getAddress(ensHash);
        require(domainOwner != address(0), 'Invalid name');

        hashToName[ensHash] = ensName;
        namehashes.add(ensHash);

        emit PushedRelayer(ensName, ensHash, domainOwner, false);
    }

    function removeRelayer(string memory ensName) external onlyOwner {
        bytes32 ensHash = bytes(ensName).namehash();
        require(namehashes.contains(ensHash), 'Invalid hash');

        address domainOwner = getAddress(ensHash);
        bool isValidName = ensHash == relayerRegistry.getRelayerEnsHash(domainOwner);
        bool isRegistered = relayerRegistry.isRelayerRegistered(domainOwner, domainOwner);

        require(!(isValidName && isRegistered), 'Registered relayer');

        namehashes.remove(ensHash);

        emit RemovedRelayer(ensName, ensHash, domainOwner);
    }

    function prioritizeRelayer(string memory ensName) external onlyOwner {
        bytes32 ensHash = bytes(ensName).namehash();
        require(namehashes.contains(ensHash), 'Invalid hash');

        bool _isPrior = isPrior[ensHash] ? false : true;

        isPrior[ensHash] = _isPrior;

        emit PrioritizedRelayer(ensName, ensHash, _isPrior);
    }

    function updateFee(uint256 fee) external onlyOwner {
        registerFee = fee;

        emit UpdatedFee(fee);
    }

    /**
     * Migration func in case contract should be replaced
     */
    function migrate(TovarishRegistry oldRegistry) external onlyOwner {
        require(namehashes.length() == 0, 'Can not migrate');

        string[] memory names = oldRegistry.getNames();
        bytes32[] memory hashes = oldRegistry.getNamehashes();

        for (uint i; i < names.length; ++i) {
            bytes32 ensHash = hashes[i];

            hashToName[ensHash] = names[i];
            namehashes.add(ensHash);
        }

        lastUpdate = block.number;

        emit Migrated(address(oldRegistry));
    }

    function updateOwner(address newOwner) external onlyOwner {
        owner = newOwner;

        emit UpdatedOwner(newOwner);
    }

    function getChainIds() external view returns (uint64[] memory) {
        uint64[] memory chains = new uint64[](chainIds.length);

        for (uint i; i < chainIds.length; ++i) {
            chains[i] = chainIds[i];
        }

        return chains;
    }

    function getChains() external view returns (Chain[] memory) {
        Chain[] memory chains = new Chain[](chainIds.length);

        for (uint i; i < chainIds.length; ++i) {
            uint64 chainId = chainIds[i];

            chains[i] = Chain({
                chainId: chainId,
                subdomain: subdomains[chainId]
            });
        }

        return chains;
    }

    struct Relayer {
        string ensName;
        address owner;
        uint256 balance;
        bool isRegistered;
        bool isPrior;
        string tovarishHost;
        string tovarishChains;
        string[] records;
    }

    function relayersData() public view returns (Relayer[] memory) {
        Relayer[] memory _relayers = new Relayer[](namehashes.length());

        for (uint i; i < _relayers.length; ++i) {
            bytes32 ensHash = namehashes.at(i);
            _relayers[i].ensName = hashToName[ensHash];

            {
                // key-value record of tovarish-relayer.yourname.eth (key: url)
                bytes32 tovarishHash = keccak256(abi.encodePacked(ensHash, tovarishSubname));
                Resolver resolver = Resolver(ensRegistry.resolver(tovarishHash));

                if (address(resolver) != address(0)) {
                    address tovarishAddr = getAddress(tovarishHash);
                    if (tovarishAddr != address(0)) {
                        _relayers[i].owner = tovarishAddr;
                    }
                    _relayers[i].tovarishHost = resolver.safetext(tovarishHash, 'url');
                    _relayers[i].tovarishChains = resolver.safetext(tovarishHash, 'chains');
                }
            }
            
            {
                if (_relayers[i].owner == address(0)) {
                    _relayers[i].owner = getAddress(ensHash);
                }
                _relayers[i].balance = relayerRegistry.getRelayerBalance(_relayers[i].owner);
                _relayers[i].isRegistered = relayerRegistry.isRelayerRegistered(_relayers[i].owner, _relayers[i].owner);
                _relayers[i].isPrior = isPrior[ensHash];
            }

            // lookup legacy relayer url from ens
            _relayers[i].records = new string[](chainIds.length);

            for (uint j; j < chainIds.length; ++j) {
                string memory subdomain = subdomains[chainIds[j]];
                bytes32 subdomainHash = keccak256(abi.encodePacked(ensHash, keccak256(abi.encodePacked(subdomain))));
                // Lookup ENS records (for relayer hosts per chain)
                Resolver resolver = Resolver(ensRegistry.resolver(subdomainHash));
                // Resolver should be zero when the ENS name doesn't exist
                if (address(resolver) != address(0)) {
                    _relayers[i].records[j] = resolver.safetext(subdomainHash, 'url');
                }
            }
        }

        return _relayers;
    }

    /**
     * Resolve address displayed on etherscan first
     * If record doesn't exist fallback to the owner of name
     */
    function getAddress(bytes32 node) public view returns (address) {
        Resolver resolver = Resolver(ensRegistry.resolver(node));

        if (address(resolver) == address(0)) {
            return address(0);
        }

        address resolvedAddr = resolver.safeaddr(node);

        if (resolvedAddr != address(0)) {
            return resolvedAddr;
        }

        return getNameOwner(node);
    }

    function getNameOwner(bytes32 node) public view returns (address) {
        address unwrappedOwner = ensRegistry.owner(node);

        if (unwrappedOwner == address(nameWrapper)) {
            return nameWrapper.ownerOf(uint256(node));
        }

        return unwrappedOwner;
    }

    function getNamehashes() external view returns (bytes32[] memory) {
        return namehashes.values();
    }

    /**
     * @dev Get all known ensNames recorded on this contract
     */
    function getNames() external view returns (string[] memory) {
        string[] memory _relayers = new string[](namehashes.length());

        for (uint i; i < _relayers.length; ++i) {
            _relayers[i] = hashToName[namehashes.at(i)];
        }

        return _relayers;
    }
}