// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

/// @title Referral
/// @notice Generated minimal contract with 6 owner-only setter functions to change parameters after deploy.

contract Referral {
    address public owner;
    uint public reward;
    uint public referredCount;
    mapping(address=>address) public referrerOf;
    mapping(address=>uint) public rewards;
    bool public active;

    modifier onlyOwner() { require(msg.sender==owner); _; }

    constructor(uint _reward) {
        owner = msg.sender; reward = _reward; referredCount = 0; active = true;
    }

    function setReward(uint _r) external onlyOwner { reward = _r; }
    function setActive(bool _a) external onlyOwner { active = _a; }
    function registerReferral(address _user, address _referrer) external onlyOwner {
        if(referrerOf[_user] == address(0)) { referrerOf[_user] = _referrer; referredCount++; rewards[_referrer]+=reward; }
    }
    function claim(address payable _to) external {
        uint r = rewards[msg.sender]; require(r>0); rewards[msg.sender]=0; _to.transfer(r);
    }
    function setOwner(address _o) external onlyOwner { owner = _o; }
    function fund() external payable {}
}
