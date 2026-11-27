// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

interface IERC20 {
    function transfer(address recipient, uint256 amount) external returns (bool);
    function balanceOf(address account) external view returns (uint256);
}

contract PresaleContract {
    IERC20 public token;
    address public owner;

    uint256 public startTime = 1742688000; // Unix-Timestamp für 23.03.2025 00:00:00 UTC
    uint256 public phaseDuration = 7 days; // Dauer jeder Phase in Sekunden

    struct Phase {
        uint256 pricePerToken; // Preis in ETH (18 Dezimalstellen)
        uint256 tokensAvailable; // Verfügbare Tokens in dieser Phase
    }

    Phase[] public phases;

    uint8 public currentPhase = 0;

    mapping(address => uint256) public purchasedTokensPerWallet; // Anti-Whale-Limit
    uint256 public maxTokensPerWallet = 50000 * 10**18; // 50000 MJP mit 18 Dezimalstellen

    modifier onlyOwner() {
        require(msg.sender == owner, "Only the owner can perform this action");
        _;
    }

    event TokensPurchased(address indexed buyer, uint256 amount, uint256 cost);
    event PhaseAdvanced(uint8 newPhase);

    constructor() {
        token = IERC20(0x1d744E1592dc6B7687997927fBf232b7A312C94a); // Token-Contract-Adresse
        owner = 0xcBBa61fc873b14A64dFCe56c8dA85170c67FBf96;        // Token-Owner-Adresse

        // Initialisiere die Phasen
        phases.push(Phase(0.00008 ether, 4104000 * 10**18)); // Phase 1
        phases.push(Phase(0.00009 ether, 3078000 * 10**18)); // Phase 2
        phases.push(Phase(0.00010 ether, 2052000 * 10**18)); // Phase 3
        phases.push(Phase(0.00011 ether, 1026000 * 10**18)); // Phase 4
    }

    function buyTokens(uint256 amount) external payable {
        require(block.timestamp >= startTime, "Presale has not started yet");
        require(currentPhase < phases.length, "Presale has ended");
        require(block.timestamp < startTime + (currentPhase + 1) * phaseDuration, "Current phase has expired");
        require(purchasedTokensPerWallet[msg.sender] + amount <= maxTokensPerWallet, "Maximum purchase limit reached");

        Phase storage phase = phases[currentPhase];

        uint256 cost = (amount * phase.pricePerToken) / 10**18; // Berechne den Preis in ETH
        require(msg.value == cost, "Incorrect ETH amount sent");
        require(amount <= phase.tokensAvailable, "Not enough tokens available in this phase");

        phase.tokensAvailable -= amount;
        purchasedTokensPerWallet[msg.sender] += amount;

        // Token an den Käufer senden
        require(token.transfer(msg.sender, amount), "Token transfer failed");

        emit TokensPurchased(msg.sender, amount, cost);

        // Phase wechseln, wenn keine Tokens mehr verfügbar sind
        if (phase.tokensAvailable == 0 && currentPhase < phases.length - 1) {
            currentPhase++;
            emit PhaseAdvanced(currentPhase);
        }
    }

    function advancePhaseManually() external onlyOwner {
        require(currentPhase < phases.length - 1, "Last phase already reached");
        require(block.timestamp >= startTime + (currentPhase + 1) * phaseDuration, "Current phase is still running");

        // Verbleibende Tokens in die nächste Phase übertragen
        uint256 remainingTokens = phases[currentPhase].tokensAvailable;
        phases[currentPhase + 1].tokensAvailable += remainingTokens;

        currentPhase++;
        emit PhaseAdvanced(currentPhase);
    }

    function withdrawETH() external onlyOwner {
        payable(owner).transfer(address(this).balance);
    }

    function withdrawUnsoldTokens() external onlyOwner {
        require(currentPhase == phases.length - 1, "Presale is not finished yet");
        require(block.timestamp > startTime + phases.length * phaseDuration, "Presale is still active");

        uint256 remainingTokens = phases[currentPhase].tokensAvailable;
        require(token.transfer(owner, remainingTokens), "Token transfer failed");
    }

    function getCurrentPhase() external view returns (uint8, uint256, uint256) {
        if (currentPhase >= phases.length) {
            // Explizite Rückgabe von Typen: uint8, uint256, uint256
            return (uint8(phases.length), 0, 0);
        }
        Phase storage phase = phases[currentPhase];
        return (currentPhase, phase.pricePerToken, phase.tokensAvailable);
    }

    receive() external payable {
        revert("Please use the 'buyTokens' function to send ETH");
    }
}