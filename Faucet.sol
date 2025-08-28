// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

/// @title Faucet
/// @notice Generated minimal contract with 6 owner-only setter functions to change parameters after deploy.

contract Faucet {
    address public owner;
    uint public dripAmount;
    uint public cooldown;
    mapping(address=>uint) public lastClaim;
    uint public maxDrips;
    bool public enabled;

    modifier onlyOwner() { require(msg.sender==owner); _; }

    constructor(uint _drip, uint _cooldown, uint _maxDrips, bool _enabled) {
        owner = msg.sender; dripAmount = _drip; cooldown = _cooldown; maxDrips = _maxDrips; enabled = _enabled;
    }

    function setDripAmount(uint _d) external onlyOwner { dripAmount = _d; }
    function setCooldown(uint _c) external onlyOwner { cooldown = _c; }
    function setMaxDrips(uint _m) external onlyOwner { maxDrips = _m; }
    function setEnabled(bool _e) external onlyOwner { enabled = _e; }
    function fund() external payable {}
    function claim() external {
        require(enabled, "disabled");
        require(block.timestamp - lastClaim[msg.sender] >= cooldown, "cooldown");
        lastClaim[msg.sender] = block.timestamp;
        payable(msg.sender).transfer(dripAmount);
    }
}
