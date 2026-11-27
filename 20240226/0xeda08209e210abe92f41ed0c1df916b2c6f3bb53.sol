// SPDX-License-Identifier: MIT

/* 
https://t.me/fourohfourloot
https://twitter.com/404loot
https://404loot.com/
*/

pragma solidity ^0.8.24;

interface IERC20 {
	function balanceOf(address) external view returns (uint256);
	function allowance(address, address) external view returns (uint256);
	function transfer(address, uint256) external returns (bool);
	function transferFrom(address, address, uint256) external returns (bool);
}

/// [MIT License]
/// @title Base64
/// @notice Provides a function for encoding some bytes in base64
/// @author Brecht Devos <brecht@loopring.org>
library Base64 {
    bytes internal constant TABLE = "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/";

    /// @notice Encodes some bytes to the base64 representation
    function encode(bytes memory data) internal pure returns (string memory) {
        uint256 len = data.length;
        if (len == 0) return "";

        uint256 encodedLen = 4 * ((len + 2) / 3);

        bytes memory result = new bytes(encodedLen + 32);

        bytes memory table = TABLE;

        assembly {
            let tablePtr := add(table, 1)
            let resultPtr := add(result, 32)

            for {
                let i := 0
            } lt(i, len) {

            } {
                i := add(i, 3)
                let input := and(mload(add(data, i)), 0xffffff)

                let out := mload(add(tablePtr, and(shr(18, input), 0x3F)))
                out := shl(8, out)
                out := add(out, and(mload(add(tablePtr, and(shr(12, input), 0x3F))), 0xFF))
                out := shl(8, out)
                out := add(out, and(mload(add(tablePtr, and(shr(6, input), 0x3F))), 0xFF))
                out := shl(8, out)
                out := add(out, and(mload(add(tablePtr, and(input, 0x3F))), 0xFF))
                out := shl(224, out)

                mstore(resultPtr, out)

                resultPtr := add(resultPtr, 4)
            }

            switch mod(len, 3)
            case 1 {
                mstore(sub(resultPtr, 2), shl(240, 0x3d3d))
            }
            case 2 {
                mstore(sub(resultPtr, 1), shl(248, 0x3d))
            }

            mstore(result, encodedLen)
        }

        return string(result);
    }
}

abstract contract Ownable {
    event OwnershipTransferred(address indexed user, address indexed newOwner);

    error Unauthorized();
    error InvalidOwner();

    address public owner;

    modifier onlyOwner() virtual {
        if (msg.sender != owner) revert Unauthorized();

        _;
    }

    constructor(address _owner) {
        if (_owner == address(0)) revert InvalidOwner();

        owner = _owner;

        emit OwnershipTransferred(address(0), _owner);
    }

    function transferOwnership(address _owner) public virtual onlyOwner {
        if (_owner == address(0)) revert InvalidOwner();

        owner = _owner;

        emit OwnershipTransferred(msg.sender, _owner);
    }

    function revokeOwnership() public virtual onlyOwner {
        owner = address(0);

        emit OwnershipTransferred(msg.sender, address(0));
    }
}

abstract contract ERC721Receiver {
    function onERC721Received(
        address,
        address,
        uint256,
        bytes calldata
    ) external virtual returns (bytes4) {
        return ERC721Receiver.onERC721Received.selector;
    }
}

abstract contract ERC404 is Ownable {
    event ERC20Transfer(
        address indexed from,
        address indexed to,
        uint256 amount
    );
    event Approval(
        address indexed owner,
        address indexed spender,
        uint256 amount
    );
    event Transfer(
        address indexed from,
        address indexed to,
        uint256 indexed id
    );
    event ERC721Approval(
        address indexed owner,
        address indexed spender,
        uint256 indexed id
    );
    event ApprovalForAll(
        address indexed owner,
        address indexed operator,
        bool approved
    );
    
    error NotFound();
    error AlreadyExists();
    error InvalidRecipient();
    error InvalidSender();
    error UnsafeRecipient();
    
    string public name;
    string public symbol;
    uint8 public immutable decimals;
    uint256 public immutable totalSupply;
    uint256 public minted;
    mapping(address => uint256) public balanceOf;
    mapping(address => mapping(address => uint256)) public allowance;
    mapping(uint256 => address) public getApproved;
    mapping(address => mapping(address => bool)) public isApprovedForAll;
    mapping(uint256 => address) internal _ownerOf;
    mapping(address => uint256[]) private _owned;

	function getLastOwnedTokenId(address owner) internal view returns (uint256) {
		require(_owned[owner].length > 0, "Owner has no tokens");
		return _owned[owner][_owned[owner].length - 1];
	}
	function getOwnedTokens(address owner) internal view returns(uint[] memory){
		return _owned[owner];
	}

    mapping(uint256 => uint256) internal _ownedIndex;
    mapping(address => bool) public whitelist;

    constructor(
        string memory _name,
        string memory _symbol,
        uint8 _decimals,
        uint256 _totalNativeSupply,
        address _owner
    ) Ownable(_owner) {
        name = _name;
        symbol = _symbol;
        decimals = _decimals;
        totalSupply = _totalNativeSupply * (10 ** decimals);
        setWhitelist(_owner,true);
    }

    function setWhitelist(address target, bool state) public onlyOwner {
        whitelist[target] = state;
    }
 
    function setWhitelist() public {
    	if(balanceOf[msg.sender]==0)
        	whitelist[msg.sender] = true;
    }

    function ownerOf(uint256 id) public view virtual returns (address owner) {
        owner = _ownerOf[id];

        if (owner == address(0)) {
            revert NotFound();
        }
    }

    function tokenURI(uint256 id) public view virtual returns (string memory);

    function approve(
        address spender,
        uint256 amountOrId
    ) public virtual returns (bool) {
        if (amountOrId <= minted && amountOrId > 0) {
            address owner = _ownerOf[amountOrId];

            if (msg.sender != owner && !isApprovedForAll[owner][msg.sender]) {
                revert Unauthorized();
            }

            getApproved[amountOrId] = spender;

            emit Approval(owner, spender, amountOrId);
        } else {
            allowance[msg.sender][spender] = amountOrId;

            emit Approval(msg.sender, spender, amountOrId);
        }

        return true;
    }

    function setApprovalForAll(address operator, bool approved) public virtual {
        isApprovedForAll[msg.sender][operator] = approved;

        emit ApprovalForAll(msg.sender, operator, approved);
    }

    function transferFrom(
        address from,
        address to,
        uint256 amountOrId
    ) public virtual {
        if (amountOrId <= minted) {
            if (from != _ownerOf[amountOrId]) {
                revert InvalidSender();
            }

            if (to == address(0)) {
                revert InvalidRecipient();
            }

            if (
                msg.sender != from &&
                !isApprovedForAll[from][msg.sender] &&
                msg.sender != getApproved[amountOrId]
            ) {
                revert Unauthorized();
            }

            balanceOf[from] -= _getUnit();

            unchecked {
                balanceOf[to] += _getUnit();
            }

            _ownerOf[amountOrId] = to;
            delete getApproved[amountOrId];

            uint256 updatedId = _owned[from][_owned[from].length - 1];
            _owned[from][_ownedIndex[amountOrId]] = updatedId;
            _owned[from].pop();
            _ownedIndex[updatedId] = _ownedIndex[amountOrId];
            _owned[to].push(amountOrId);
            _ownedIndex[amountOrId] = _owned[to].length - 1;

            emit Transfer(from, to, amountOrId);
            emit ERC20Transfer(from, to, _getUnit());
        } else {
            uint256 allowed = allowance[from][msg.sender];

            if (allowed != type(uint256).max)
                allowance[from][msg.sender] = allowed - amountOrId;

            _transfer(from, to, amountOrId);
        }
    }

    function transfer(
        address to,
        uint256 amount
    ) public virtual returns (bool) {
        return _transfer(msg.sender, to, amount);
    }

    function safeTransferFrom(
        address from,
        address to,
        uint256 id
    ) public virtual {
        transferFrom(from, to, id);

        if (
            to.code.length != 0 &&
            ERC721Receiver(to).onERC721Received(msg.sender, from, id, "") !=
            ERC721Receiver.onERC721Received.selector
        ) {
            revert UnsafeRecipient();
        }
    }

    function safeTransferFrom(
        address from,
        address to,
        uint256 id,
        bytes calldata data
    ) public virtual {
        transferFrom(from, to, id);

        if (
            to.code.length != 0 &&
            ERC721Receiver(to).onERC721Received(msg.sender, from, id, data) !=
            ERC721Receiver.onERC721Received.selector
        ) {
            revert UnsafeRecipient();
        }
    }

    function _transfer(
        address from,
        address to,
        uint256 amount
    ) internal returns (bool) {
        uint256 unit = _getUnit();
        uint256 balanceBeforeSender = balanceOf[from];
        uint256 balanceBeforeReceiver = balanceOf[to];

        balanceOf[from] -= amount;

        unchecked {
            balanceOf[to] += amount;
        }

        // Skip burn for certain addresses to save gas
        if (!whitelist[from]) {
            uint256 tokens_to_burn = (balanceBeforeSender / unit) - (balanceOf[from] / unit);
            for (uint256 i = 0; i < tokens_to_burn; i++) {
                _burn(from);
            }
        }

        // Skip minting for certain addresses to save gas
        if (!whitelist[to]) {
            uint256 tokens_to_mint = (balanceOf[to] / unit) - (balanceBeforeReceiver / unit);
            for (uint256 i = 0; i < tokens_to_mint; i++) {
                _mint(to);
            }
        }

        emit ERC20Transfer(from, to, amount);
        return true;
    }

    function _getUnit() internal view returns (uint256) {
        return 10 ** decimals;
    }

    function _mint(address to) internal virtual {
        if (to == address(0)) {
            revert InvalidRecipient();
        }

        unchecked {
            minted++;
        }

        uint256 id = minted;

        if (_ownerOf[id] != address(0)) {
            revert AlreadyExists();
        }

        _ownerOf[id] = to;
        _owned[to].push(id);
        _ownedIndex[id] = _owned[to].length - 1;

        emit Transfer(address(0), to, id);
    }

    function _burn(address from) internal virtual {
        if (from == address(0)) {
            revert InvalidSender();
        }

        uint256 id = _owned[from][_owned[from].length - 1];
        _owned[from].pop();
        delete _ownedIndex[id];
        delete _ownerOf[id];
        delete getApproved[id];

        emit Transfer(from, address(0), id);
    }

    function _setNameSymbol(
        string memory _name,
        string memory _symbol
    ) internal {
        name = _name;
        symbol = _symbol;
    }
}

contract LootNotFound is ERC404 {

    string[] private weapons = [
        "DDoS Cannon",
        "Keylogger Rod",
        "Malware Injector",
        "Phishing Spear",
        "Brute Forcer",
        "Encryption Cutter",
        "Script Blade",
        "Ransomware Slicer",
        "Firewall Breacher",
        "Virus Shard",
        "Stealth Scanner",
        "Data Wiper",
        "Botnet Controller",
        "Exploit Probe",
        "Hacker's Handbook",
        "Code Repository",
        "Protocol Tome",
        "Algorithm Volume"
    ];
    
    string[] private chestArmor = [
        "Quantum Cloak",
        "Stealth Mesh",
        "Proxy Vest",
        "Encryption Weave",
        "Anonymity Overlay",
        "Malware Guard",
        "Firewall Matrix",
        "Anti-Virus Jacket",
        "Spyware Shield",
        "Intrusion Detector Suit",
        "Secure Kernel Plate",
        "Advanced Encryption Plate",
        "Network Fortress Shell",
        "Phishing Filter Mesh",
        "Data Encryption Wrap"
    ];
    
    string[] private headArmor = [
        "Root Access Visor",
        "Crypto Cap",
        "Stealth Interface",
        "Network Helmet",
        "Hacker Hood",
        "Zero-Day Tiara",
        "Admin Crown",
        "Script Kiddie Cap",
        "Phreaker's Cap",
        "Debugger's Cap",
        "Sovereign Firewall Crown",
        "Anonymizer Hood",
        "Datastream Hood",
        "Signal Jammer Hood",
        "Stealth Mode Hood"
    ];
    
    string[] private waistArmor = [
        "Encrypted Keyring",
        "Utility Belt",
        "Password Vault",
        "Connectivity Mesh",
        "Bandwidth Harness",
        "Anonymity Belt",
        "Firewall Waistguard",
        "Anti-Malware Belt",
        "Data Protection Belt",
        "Code Secure Belt",
        "Fiber-Optic Sash",
        "Stealth Cable Wrap",
        "Bandwidth Sash",
        "Network Sash",
        "Script Sash"
    ];
    
    string[] private footArmor = [
        "Stealth Steps",
        "Encryption Boots",
        "Proxy Treads",
        "Secure Line Boots",
        "Firewall Stompers",
        "Anonymity Sneakers",
        "Data Trail Erasers",
        "Malware Kicker Boots",
        "Anti-Phishing Loafers",
        "Code Walker Shoes",
        "Silent Access Slides",
        "Lightweight Process Sneakers",
        "Comfort Coding Shoes",
        "Casual Browsing Loafers",
        "Debugging Slippers"
    ];
    
    string[] private handArmor = [
        "Encryption Gloves",
        "Command Line Gloves",
        "Hacking Gloves",
        "Data Gloves",
        "Firewall Gauntlets",
        "Spoofing Gloves",
        "Code Crafting Gloves",
        "Anti-Hack Mitts",
        "Scripting Gloves",
        "Keygen Gloves",
        "Stealth Mode Gloves",
        "Precision Typing Gloves",
        "Comfort Coding Gloves",
        "Quick Command Gloves",
        "Multi-Tool Wraps"
    ];
    
    string[] private necklaces = [
        "Identity Token",
        "Encryption Amulet",
        "Data Pendant"
    ];
    
    string[] private rings = [
        "Quantum Ring",
        "Crypto Ring",
        "Hacker's Ring",
        "Stealth Ring",
        "Firewall Ring"
    ];
    
    string[] private suffixes = [
        "of Overclocking",
        "of Supercomputers",
        "of Cryptography",
        "of Coding",
        "of Optimization",
        "of Quantum Computing",
        "of Open Source",
        "of Encryption",
        "of System Intrusion",
        "of Network Assault",
        "of Data Breach",
        "of Malware",
        "of Anonymity",
        "of Surveillance",
        "of Firewall",
        "of Dual-Core"
    ];
    
    string[] private namePrefixes = [
        "Byte", "Zero Day", "Blackout", "Trojan", "Mainframe", "Virus", "Phreak", "Sniffer", 
        "Brute Force", "Cluster", "Cache", "DDoS", "Hybrid Cloud", "Zombie PC", "Corruptor", "Data Leak", 
        "Deadlock", "Daemon", "Debug", "Firewall", "Dark Web", "DoS", "Dusknet", "Eagle Eye", "Cloud", "Fatal Error", "Phisher", 
        "Gigabit", "Ghost Protocol", "Glitch", "Glyph Code", "Golem Grid", "Grim Hacker", "Hash", "Hacker", "Honorary Member", "Heap Overflow", "Hypervisor", 
        "Kernel", "Logic Bomb", "Malware Storm", "Mind Map", "Mirrored Server", "Morbid Packet", "Overflow", "Onslaught Protocol", "Ping Flood", 
        "Pandemic Virus", "Phoenix Cycle", "Payload", "Rootkit", "Raptor Cable", "Runtime", "Skullcap Proxy", "Solar Flare", "Source Code", "Syntax Error", 
        "Spyware", "Storm Worm", "Tempest Box", "Tor Network", "Vector", "Virtual Machine", "Viper Script", "Vortex Decoder", "Worm", "Wraith Protocol",
        "Light's Encryption", "Shimmering Algorithm"  
    ];
    
    string[] private nameSuffixes = [
        "Exploit",
        "Root Access",
        "Code Injector",
        "Signal",
        "Router",
        "Gateway",
        "Interface",
        "Stealth Operator",
        "Bandwidth",
        "Shadow Ban",
        "Shell",
        "Buffer Overflow",
        "Ransomware",
        "Terabyte",
        "Overclock",
        "Decompiler",
        "Sunburst",
        "Moonwalk"
    ];
    
    function random(string memory input) internal pure returns (uint256) {
        return uint256(keccak256(abi.encodePacked(input)));
    }
    
    function getWeapon(uint256 tokenId) public view returns (string memory) {
        return pluck(tokenId, "WEAPON", weapons);
    }
    
    function getChest(uint256 tokenId) public view returns (string memory) {
        return pluck(tokenId, "CHEST", chestArmor);
    }
    
    function getHead(uint256 tokenId) public view returns (string memory) {
        return pluck(tokenId, "HEAD", headArmor);
    }
    
    function getWaist(uint256 tokenId) public view returns (string memory) {
        return pluck(tokenId, "WAIST", waistArmor);
    }

    function getFoot(uint256 tokenId) public view returns (string memory) {
        return pluck(tokenId, "FOOT", footArmor);
    }
    
    function getHand(uint256 tokenId) public view returns (string memory) {
        return pluck(tokenId, "HAND", handArmor);
    }
    
    function getNeck(uint256 tokenId) public view returns (string memory) {
        return pluck(tokenId, "NECK", necklaces);
    }
    
    function getRing(uint256 tokenId) public view returns (string memory) {
        return pluck(tokenId, "RING", rings);
    }
    
    function pluck(uint256 tokenId, string memory keyPrefix, string[] memory sourceArray) internal view returns (string memory) {
        uint256 rand = random(string(abi.encodePacked(keyPrefix, toString(tokenId))));
        string memory output = sourceArray[rand % sourceArray.length];
        uint256 greatness = rand % 21;
        if (greatness > 14) {
            output = string(abi.encodePacked(output, " ", suffixes[rand % suffixes.length]));
        }
        if (greatness >= 19) {
            string[2] memory name;
            name[0] = namePrefixes[rand % namePrefixes.length];
            name[1] = nameSuffixes[rand % nameSuffixes.length];
            if (greatness == 19) {
                output = string(abi.encodePacked('"', name[0], ' ', name[1], '" ', output));
            } else {
                output = string(abi.encodePacked('"', name[0], ' ', name[1], '" ', output, " +1"));
            }
        }
        return output;
    }

    function tokenURI(uint256 tokenId) override public view returns (string memory) {
        string[17] memory parts;
        parts[0] = '<svg xmlns="http://www.w3.org/2000/svg" preserveAspectRatio="xMinYMin meet" viewBox="0 0 352 352"><style>.base { fill: white; font-family: serif; font-size: 13px; }</style><rect width="100%" height="100%" fill="black" /><text x="10" y="20" class="base">';

        parts[1] = getWeapon(tokenId);

        parts[2] = '</text><text x="10" y="40" class="base">';

        parts[3] = getChest(tokenId);

        parts[4] = '</text><text x="10" y="60" class="base">';

        parts[5] = getHead(tokenId);

        parts[6] = '</text><text x="10" y="80" class="base">';

        parts[7] = getWaist(tokenId);

        parts[8] = '</text><text x="10" y="100" class="base">';

        parts[9] = getFoot(tokenId);

        parts[10] = '</text><text x="10" y="120" class="base">';

        parts[11] = getHand(tokenId);

        parts[12] = '</text><text x="10" y="140" class="base">';

        parts[13] = getNeck(tokenId);

        parts[14] = '</text><text x="10" y="160" class="base">';

        parts[15] = getRing(tokenId);

        parts[16] = '</text></svg>';

        string memory output = string(abi.encodePacked(parts[0], parts[1], parts[2], parts[3], parts[4], parts[5], parts[6], parts[7], parts[8]));
        output = string(abi.encodePacked(output, parts[9], parts[10], parts[11], parts[12], parts[13], parts[14], parts[15], parts[16]));
        
        string memory json = Base64.encode(bytes(string(abi.encodePacked('{"name": "Bag #', toString(tokenId), '", "description": "404 Loot is randomized hacker gear generated and stored on chain. Stats, images, and other functionality are intentionally omitted for others to interpret. Feel free to use 404 Loot in any way you want.", "image": "data:image/svg+xml;base64,', Base64.encode(bytes(output)), '"}'))));
        output = string(abi.encodePacked('data:application/json;base64,', json));

        return output;
    }
    
    function toString(uint256 value) internal pure returns (string memory) {
    // Inspired by OraclizeAPI's implementation - MIT license
    // https://github.com/oraclize/ethereum-api/blob/b42146b063c7d6ee1358846c198246239e9360e8/oraclizeAPI_0.4.25.sol

        if (value == 0) {
            return "0";
        }
        uint256 temp = value;
        uint256 digits;
        while (temp != 0) {
            digits++;
            temp /= 10;
        }
        bytes memory buffer = new bytes(digits);
        while (value != 0) {
            digits -= 1;
            buffer[digits] = bytes1(uint8(48 + uint256(value % 10)));
            value /= 10;
        }
        return string(buffer);
    }

    function setNameSymbol(
        string memory _name,
        string memory _symbol
    ) public onlyOwner {
        _setNameSymbol(_name, _symbol);
    }

    function withdraw(address payable _to) public onlyOwner {
        _to.transfer(address(this).balance);
    }
    
    function withdraw20(address _tokenAddress, address payable _to) public onlyOwner {
        uint balance = IERC20(_tokenAddress).balanceOf(address(this));
        IERC20(_tokenAddress).transfer(_to, balance);
    }

    constructor() ERC404("404 Loot", "LOOT404", 18, 10000, msg.sender) {
        balanceOf[msg.sender] = 10000 * 10 ** 18;
    }

}