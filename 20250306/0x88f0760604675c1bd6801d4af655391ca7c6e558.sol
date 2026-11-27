// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

/**
 * Example of a "6400 squares" contract, where:
 *  - A primary purchase of a square (id=1..6400) costs 0.0125 ETH if it is unowned.
 *  - Resale: the owner sets `forSale=true` and a price. Another user can buy it
 *    by sending ETH directly to the owner.
 *  - holderOfList/Count — lets you see which squares a specific address owns.
 */
contract SquaresMarket {
    uint256 public constant MAX_SQUARES = 6400;
    uint256 public constant PRIMARY_PRICE = 0.0125 ether;

    // Information about each square
    struct Square {
        address owner;      // the owner of the square
        bool forSale;       // is it listed for sale
        uint256 sellPrice;  // resale price
    }

    mapping(uint256 => Square) public squares;

    address public admin;

    // Events
    event BoughtPrimary(address indexed buyer, uint256 indexed squareId, uint256 price);
    event PutForSale(address indexed owner, uint256 indexed squareId, uint256 price);
    event CancelSale(address indexed owner, uint256 indexed squareId);
    event BoughtFromOwner(
        address indexed oldOwner,
        address indexed newOwner,
        uint256 indexed squareId,
        uint256 price
    );

    constructor() {
        admin = msg.sender;
    }

    /**
     * 1) Primary purchase (if owner == address(0))
     */
    function buySquares(uint256[] calldata squareIds) external payable {
        uint256 count = squareIds.length;
        require(count > 0, "No squares selected");
        // Price check:
        require(msg.value == count * PRIMARY_PRICE, "Wrong ETH amount");

        for (uint256 i = 0; i < count; i++) {
            uint256 id = squareIds[i];
            require(id >= 1 && id <= MAX_SQUARES, "Out of range");
            require(squares[id].owner == address(0), "Square already owned");

            squares[id].owner = msg.sender;
            squares[id].forSale = false;
            squares[id].sellPrice = 0;

            emit BoughtPrimary(msg.sender, id, PRIMARY_PRICE);
        }
    }

    /**
     * Function to pay for an additional change (e.g., 0.005 ETH).
     * Funds go to the contract balance.
     * They can later be withdrawn through withdraw() (admin only).
     */
    function payForChange() external payable {
        require(msg.value == 0.005 ether, "Need exactly 0.005 ETH for change");
        // Additional logic can be added here (if needed).
        // By default, the funds simply remain in the contract.
    }

    /**
     * 2) List a square for sale
     */
    function putForSale(uint256 squareId, uint256 price) external {
        require(squareId >= 1 && squareId <= MAX_SQUARES, "Out of range");
        Square storage sq = squares[squareId];
        require(sq.owner == msg.sender, "Not owner");
        require(price > 0, "Price must be > 0");

        sq.forSale = true;
        sq.sellPrice = price;

        emit PutForSale(msg.sender, squareId, price);
    }

    /**
     * 3) Cancel sale
     */
    function cancelSale(uint256 squareId) external {
        require(squareId >= 1 && squareId <= MAX_SQUARES, "Out of range");
        Square storage sq = squares[squareId];
        require(sq.owner == msg.sender, "Not owner");
        require(sq.forSale == true, "Not for sale");

        sq.forSale = false;
        sq.sellPrice = 0;

        emit CancelSale(msg.sender, squareId);
    }

    /**
     * 4) Buy from owner (if forSale == true)
     */
    function buyFromOwner(uint256 squareId) external payable {
        require(squareId >= 1 && squareId <= MAX_SQUARES, "Out of range");
        Square storage sq = squares[squareId];
        require(sq.owner != address(0), "Use buySquares for primary");
        require(sq.forSale == true, "Not for sale");

        // Suppose sq.sellPrice is the "final price" that the buyer sees.
        // We subtract a 0.001 ETH commission, which goes to the contract/administrator.
        // The seller receives (sellPrice - 0.001 ETH).

        uint256 commission = 0.001 ether;
        // Check if sellPrice >= commission to avoid negative amounts
        require(sq.sellPrice >= commission, "Sell price must be >= 0.001 ETH");

        // The buyer must send exactly sq.sellPrice (no extra commission on top).
        require(msg.value == sq.sellPrice, "Wrong ETH amount sent");

        address oldOwner = sq.owner;
        require(oldOwner != msg.sender, "Already yours");

        // Update ownership
        sq.owner = msg.sender;
        sq.forSale = false;
        sq.sellPrice = 0;

        // Calculate net amount for the seller:
        uint256 sellerAmount = sq.sellPrice - commission;

        // 1) Transfer (sellPrice - commission) to the seller
        (bool sentToOwner, ) = payable(oldOwner).call{value: sellerAmount}("");
        require(sentToOwner, "Payment to seller failed");

        // 2) The 0.001 ETH commission remains in the contract
        // or can be sent to the admin address if desired:
        // (bool success, ) = payable(admin).call{value: commission}("");
        // require(success, "Commission payment failed");

        emit BoughtFromOwner(oldOwner, msg.sender, squareId, sq.sellPrice);
    }

    /**
     * 5) Withdraw funds (admin only) — the balance accumulated from primary purchases
     */
    function withdraw() external {
        require(msg.sender == admin, "Not admin");
        (bool sent, ) = payable(admin).call{value: address(this).balance}("");
        require(sent, "Withdraw failed");
    }

    // Returns how many squares a user owns (basic approach)
    function holderOfCount(address user) public view returns (uint256 count) {
        for (uint256 id = 1; id <= MAX_SQUARES; id++) {
            if (squares[id].owner == user) {
                count++;
            }
        }
    }

    // Returns which squares a user owns
    function holderOfList(address user) public view returns (uint256[] memory) {
        uint256 count = holderOfCount(user);
        uint256[] memory result = new uint256[](count);
        uint256 index = 0;
        for (uint256 id = 1; id <= MAX_SQUARES; id++) {
            if (squares[id].owner == user) {
                result[index] = id;
                index++;
            }
        }
        return result;
    }

    // Convenience function to read data for a specific id
    function getSquareInfo(uint256 squareId)
        external
        view
        returns (address owner, bool forSale, uint256 sellPrice)
    {
        require(squareId >= 1 && squareId <= MAX_SQUARES, "Out of range");
        Square memory sq = squares[squareId];
        owner = sq.owner;
        forSale = sq.forSale;
        sellPrice = sq.sellPrice;
    }

    // Fallback
    receive() external payable {}
    fallback() external payable {}
}