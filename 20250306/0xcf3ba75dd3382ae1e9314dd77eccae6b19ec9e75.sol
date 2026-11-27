// SPDX-License-Identifier: MIT
pragma solidity ^0.8.28;

contract DirectAirCaptureCertificates {
    struct Certificate {
        address owner;
        bool isAvailableForSale;
        uint256 price; // Price in wei
    }

    uint256 public constant totalCertificates = 1000000;
    mapping(uint256 => Certificate) public certificates;
    address public owner;

    event CertificateTransferred(uint256 indexed id, address indexed from, address indexed to, uint256 price);

    modifier onlyOwner() {
        require(msg.sender == owner, "Only contract owner can perform this action");
        _;
    }

    constructor() {
        owner = msg.sender;
        // No certificate initialisation here; certificates will be created on demand.
    }

    function initialiseCertificates(uint256 startId, uint256 endId) external onlyOwner {
        require(endId <= totalCertificates, "End ID exceeds total certificates");
        require(startId > 0 && startId <= endId, "Invalid range");

        for (uint256 i = startId; i <= endId; ) {
            // Initialise certificates only if they have not been already created
            if (certificates[i].owner == address(0)) {
                certificates[i] = Certificate({
                    owner: owner,
                    isAvailableForSale: true,
                    price: 2500 * 10**18 // £2,500 in wei
                });
            }
            unchecked { i++; }
        }
    }

    function purchaseCertificate(uint256 certificateId) public payable {
        Certificate storage cert = certificates[certificateId];
        require(cert.owner != address(0), "Certificate not initialised");
        require(cert.isAvailableForSale, "Certificate is not available for sale");
        require(msg.value >= cert.price, "Insufficient payment");
        require(cert.owner != msg.sender, "You already own this certificate");

        address previousOwner = cert.owner;
        cert.owner = msg.sender;
        cert.isAvailableForSale = false;

        payable(previousOwner).transfer(msg.value);

        emit CertificateTransferred(certificateId, previousOwner, msg.sender, cert.price);
    }

    function setCertificateForSale(uint256 certificateId, bool isForSale) public {
        Certificate storage cert = certificates[certificateId];
        require(cert.owner == msg.sender, "You do not own this certificate");
        cert.isAvailableForSale = isForSale;
    }
}