// Sources flattened with hardhat v2.22.18 https://hardhat.org

// SPDX-License-Identifier: MIT

// File contracts/Governance/interfaces/IGovernance.sol

// Original license: SPDX_License_Identifier: MIT
pragma solidity ^0.8.20;

interface IGovernance {
    enum ProposalState {
        Pending,
        Active,
        Defeated,
        Timelocked,
        AwaitingExecution,
        Executed,
        Expired
    }

    struct Proposal {
        // Creator of the proposal
        address proposer;
        // target addresses for the call to be made
        address target;
        // The block at which voting begins
        uint256 startTime;
        // The block at which voting ends: votes must be cast prior to this block
        uint256 endTime;
        // Current number of votes in favor of this proposal
        uint256 forVotes;
        // Current number of votes in opposition to this proposal
        uint256 againstVotes;
        // Flag marking whether the proposal has been executed
        bool executed;
        // Flag marking whether the proposal voting time has been extended
        // Voting time can be extended once, if the proposal outcome has changed during CLOSING_PERIOD
        bool extended;
        // Receipts of ballots for the entire set of voters
        // mapping(address => Receipt) receipts;
    }

    /// @notice Ballot receipt record for a voter
    struct Receipt {
        // Whether or not a vote has been cast
        bool hasVoted;
        // Whether or not the voter supports the proposal
        bool support;
        // The number of votes the voter had, which were cast
        uint256 votes;
    }

    /// @dev Locked token balance for each account
    function lockedBalance(address) external view returns (uint256);

    /// @dev Delegatee records
    function delegatedTo(address) external view returns (address);

    /// @dev The official record of all proposals ever proposed
    function proposals(uint256) external view returns (Proposal memory);
    /// @dev proposal count
    function proposalCount() external view returns (uint256);
    /// @dev The latest proposal for each proposer
    function latestProposalIds(address) external view returns (uint256);
    /// @dev Timestamp when a user can withdraw tokens
    function canWithdrawAfter(address) external view returns (uint256);
    /// @dev TORN token
    function torn() external view returns (address);

    function state(uint256 proposalId) external view returns (ProposalState);
}


// File contracts/Governance/Aggregator/GovernanceAggregator.sol

// Original license: SPDX_License_Identifier: MIT
pragma solidity ^0.8.20;

contract GovernanceAggregator {
    struct ProposalWithState {
        address proposer;
        address target;
        uint256 startTime;
        uint256 endTime;
        uint256 forVotes;
        uint256 againstVotes;
        bool executed;
        bool extended;
        IGovernance.ProposalState state;
    }

    IGovernance public immutable governance;

    constructor(IGovernance _governance) {
        governance = _governance;
    }

    function getAllProposals() public view returns (ProposalWithState[] memory proposals) {
        proposals = new ProposalWithState[](governance.proposalCount());

        for (uint256 i = 0; i < proposals.length; i++) {
            IGovernance.Proposal memory proposal = governance.proposals(i + 1);

            proposals[i] = ProposalWithState({
                proposer: proposal.proposer,
                target: proposal.target,
                startTime: proposal.startTime,
                endTime: proposal.endTime,
                forVotes: proposal.forVotes,
                againstVotes: proposal.againstVotes,
                executed: proposal.executed,
                extended: proposal.extended,
                state: governance.state(i + 1)
            });
        }
    }

    function getGovernanceBalances(address[] calldata accs) public view returns (uint256[] memory amounts) {
        amounts = new uint256[](accs.length);
        for (uint256 i = 0; i < accs.length; i++) {
            amounts[i] = governance.lockedBalance(accs[i]);
        }
    }

    function getUserData(
        address account
    )
        public
        view
        returns (
            uint256 balance,
            uint256 latestProposalId,
            uint256 latestProposalIdState,
            uint256 timelock,
            address delegatee
        )
    {
        balance = governance.lockedBalance(account);
        latestProposalId = governance.latestProposalIds(account);
        if (latestProposalId != 0) {
            latestProposalIdState = uint256(governance.state(latestProposalId));
        }
        timelock = governance.canWithdrawAfter(account);
        delegatee = governance.delegatedTo(account);
    }
}


// File @openzeppelin/contracts/token/ERC20/IERC20.sol@v5.2.0

// Original license: SPDX_License_Identifier: MIT
// OpenZeppelin Contracts (last updated v5.1.0) (token/ERC20/IERC20.sol)

pragma solidity ^0.8.20;

/**
 * @dev Interface of the ERC-20 standard as defined in the ERC.
 */
interface IERC20 {
    /**
     * @dev Emitted when `value` tokens are moved from one account (`from`) to
     * another (`to`).
     *
     * Note that `value` may be zero.
     */
    event Transfer(address indexed from, address indexed to, uint256 value);

    /**
     * @dev Emitted when the allowance of a `spender` for an `owner` is set by
     * a call to {approve}. `value` is the new allowance.
     */
    event Approval(address indexed owner, address indexed spender, uint256 value);

    /**
     * @dev Returns the value of tokens in existence.
     */
    function totalSupply() external view returns (uint256);

    /**
     * @dev Returns the value of tokens owned by `account`.
     */
    function balanceOf(address account) external view returns (uint256);

    /**
     * @dev Moves a `value` amount of tokens from the caller's account to `to`.
     *
     * Returns a boolean value indicating whether the operation succeeded.
     *
     * Emits a {Transfer} event.
     */
    function transfer(address to, uint256 value) external returns (bool);

    /**
     * @dev Returns the remaining number of tokens that `spender` will be
     * allowed to spend on behalf of `owner` through {transferFrom}. This is
     * zero by default.
     *
     * This value changes when {approve} or {transferFrom} are called.
     */
    function allowance(address owner, address spender) external view returns (uint256);

    /**
     * @dev Sets a `value` amount of tokens as the allowance of `spender` over the
     * caller's tokens.
     *
     * Returns a boolean value indicating whether the operation succeeded.
     *
     * IMPORTANT: Beware that changing an allowance with this method brings the risk
     * that someone may use both the old and the new allowance by unfortunate
     * transaction ordering. One possible solution to mitigate this race
     * condition is to first reduce the spender's allowance to 0 and set the
     * desired value afterwards:
     * https://github.com/ethereum/EIPs/issues/20#issuecomment-263524729
     *
     * Emits an {Approval} event.
     */
    function approve(address spender, uint256 value) external returns (bool);

    /**
     * @dev Moves a `value` amount of tokens from `from` to `to` using the
     * allowance mechanism. `value` is then deducted from the caller's
     * allowance.
     *
     * Returns a boolean value indicating whether the operation succeeded.
     *
     * Emits a {Transfer} event.
     */
    function transferFrom(address from, address to, uint256 value) external returns (bool);
}


// File contracts/Governance/interfaces/IRelayerRegistry.sol

// Original license: SPDX_License_Identifier: MIT
pragma solidity ^0.8.20;

interface IRelayerRegistry {
    function torn() external view returns (address);

    function governance() external view returns (address);

    function ens() external view returns (address);

    function getRelayerBalance(address relayer) external view returns (uint256);

    function getRelayerEnsHash(address relayer) external view returns (bytes32);

    function isRelayerRegistered(address relayer, address toResolve) external view returns (bool);
}


// File contracts/Unaudited/interfaces/ITovarishRegistry.sol

// Original license: SPDX_License_Identifier: MIT
pragma solidity ^0.8.20;

interface ITovarishRegistry {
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

    function lastUpdate() external view returns (uint256);

    function getChainIds() external view returns (uint64[] memory);

    function relayerRegistry() external view returns (address);

    function relayersData(string[] memory additionalRelayers) external view returns (Relayer[] memory);
}


// File contracts/Unaudited/TovarishAggregator.sol

// Original license: SPDX_License_Identifier: MIT
pragma solidity ^0.8.20;




contract TovarishAggregator is GovernanceAggregator {
    struct StakedBalance {
        uint256 tornBalance;
        uint256 lockedBalance;
        uint256 relayerBalance;
        uint256 balance;
        bool isContract;
    }

    IERC20 public immutable torn;
    IRelayerRegistry public immutable relayerRegistry;
    ITovarishRegistry public immutable tovarishRegistry;

    constructor(ITovarishRegistry _tovarishRegistry) GovernanceAggregator(IGovernance(address(0))) {
        tovarishRegistry = _tovarishRegistry;
        relayerRegistry = IRelayerRegistry(tovarishRegistry.relayerRegistry());
        torn = IERC20(relayerRegistry.torn());
        governance = IGovernance(relayerRegistry.governance());
    }

    function lastUpdate() external view returns (uint256) {
        return tovarishRegistry.lastUpdate();
    }

    function getChainIds() external view returns (uint64[] memory) {
        return tovarishRegistry.getChainIds();
    }

    function relayersData(
        string[] memory additionalRelayers
    ) external view returns (ITovarishRegistry.Relayer[] memory) {
        return tovarishRegistry.relayersData(additionalRelayers);
    }

    function getStakedBalances(address[] memory addresses) external view returns (StakedBalance[] memory) {
        StakedBalance[] memory stakedBalances = new StakedBalance[](addresses.length);

        for (uint i; i < addresses.length; ++i) {
            stakedBalances[i] = getStaked(addresses[i]);
        }

        return stakedBalances;
    }

    function getStaked(address _addr) public view returns (StakedBalance memory) {
        uint256 tornBalance = torn.balanceOf(_addr);
        uint256 lockedBalance = governance.lockedBalance(_addr);
        uint256 relayerBalance = relayerRegistry.getRelayerBalance(_addr);
        uint256 balance = tornBalance + lockedBalance + relayerBalance;

        return
            StakedBalance({
                tornBalance: tornBalance,
                lockedBalance: lockedBalance,
                relayerBalance: relayerBalance,
                balance: balance,
                isContract: isContract(_addr)
            });
    }

    function isContract(address _addr) public view returns (bool) {
        uint32 size;
        assembly {
            size := extcodesize(_addr)
        }
        return (size > 0);
    }
}