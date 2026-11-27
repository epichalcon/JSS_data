// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract SubscriptionManager {
    struct Subscriber {
        uint256 weight;
        uint256 expiry;
    }

    mapping(address => Subscriber) public subscribers;
    mapping(address => bool) public activeSubscribers;
    uint256 public activeSubscriberCount; // Track count separately
    uint256 public constant MAX_SUBSCRIBERS = 60; // Set as a constant to save gas
    address public owner;

    event Subscribed(address indexed user, uint256 weight, uint256 expiry);
    event SubscriptionCancelled(address indexed user);

    modifier onlyOwner() {
        require(msg.sender == owner, "Not authorized");
        _;
    }

    constructor() {
        owner = msg.sender;
    }

    function subscribe(address user, uint256 weight, uint256 duration) external onlyOwner {
        require(weight > 0, "Invalid weight");
        require(activeSubscriberCount < MAX_SUBSCRIBERS, "Max subscribers reached");

        // Add to subscribers and mark as active
        subscribers[user] = Subscriber(weight, block.timestamp + duration);
        if (!activeSubscribers[user]) {
            activeSubscribers[user] = true;
            activeSubscriberCount++;
        }

        emit Subscribed(user, weight, subscribers[user].expiry);
    }

    function cancelSubscription(address user) external onlyOwner {
        require(activeSubscribers[user], "Subscriber not active");

        // Remove from active subscribers
        activeSubscribers[user] = false;
        activeSubscriberCount--;
        delete subscribers[user];

        emit SubscriptionCancelled(user);
    }

    function getSubscriber(address user) external view returns (uint256 weight, uint256 expiry, bool isActive) {
        Subscriber storage subscriber = subscribers[user];
        return (subscriber.weight, subscriber.expiry, activeSubscribers[user]);
    }

    function updateOwner(address newOwner) external onlyOwner {
        require(newOwner != address(0), "Invalid owner address");
        owner = newOwner;
    }
}