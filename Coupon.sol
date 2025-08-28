// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

/// @title Coupon
/// @notice Generated minimal contract with 6 owner-only setter functions to change parameters after deploy.

contract Coupon {
    address public owner;
    mapping(bytes32=>bool) public used;
    uint public discountBps;
    uint public expiry;
    string public campaign;
    address public issuer;

    modifier onlyOwner() { require(msg.sender==owner); _; }
    modifier onlyIssuer() { require(msg.sender==issuer); _; }

    constructor(uint _discountBps, uint _expiry, string memory _campaign) {
        owner = msg.sender; discountBps = _discountBps; expiry = _expiry; campaign = _campaign; issuer = msg.sender;
    }

    function setDiscountBps(uint _d) external onlyOwner { discountBps = _d; }
    function setExpiry(uint _e) external onlyOwner { expiry = _e; }
    function setCampaign(string calldata _c) external onlyOwner { campaign = _c; }
    function setIssuer(address _i) external onlyOwner { issuer = _i; }
    function markUsed(bytes32 code) external onlyIssuer { require(block.timestamp <= expiry); used[code]=true; }
    function isUsed(bytes32 code) external view returns(bool) { return used[code]; }
}
