// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

/// @title Subscription
/// @notice Generated minimal contract with 6 owner-only setter functions to change parameters after deploy.

contract Subscription {
    address public owner;
    uint public pricePerPeriod;
    uint public periodSeconds;
    bool public active;
    address public beneficiary;
    uint public maxSubscribers;

    modifier onlyOwner() { require(msg.sender==owner); _; }

    constructor(uint _price, uint _period, bool _active, address _beneficiary, uint _max) {
        owner = msg.sender; pricePerPeriod = _price; periodSeconds = _period; active = _active; beneficiary = _beneficiary; maxSubscribers = _max;
    }

    function setPrice(uint _p) external onlyOwner { pricePerPeriod = _p; }
    function setPeriod(uint _s) external onlyOwner { periodSeconds = _s; }
    function setActive(bool _a) external onlyOwner { active = _a; }
    function setBeneficiary(address _b) external onlyOwner { beneficiary = _b; }
    function setMaxSubscribers(uint _m) external onlyOwner { maxSubscribers = _m; }
    function cancel() external onlyOwner { active = false; }
}
