// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

/// @title TimeLock
/// @notice Generated minimal contract with 6 owner-only setter functions to change parameters after deploy.

contract TimeLock {
    address public owner;
    uint public delay;
    address public guardian;
    bool public paused;
    uint public minDelay;
    uint public maxDelay;

    modifier onlyOwner() { require(msg.sender==owner); _; }

    constructor(uint _delay, address _guardian, uint _min, uint _max) {
        owner = msg.sender;
        delay = _delay; guardian = _guardian; paused = false; minDelay = _min; maxDelay = _max;
    }

    function setDelay(uint _d) external onlyOwner { require(_d>=minDelay && _d<=maxDelay); delay = _d; }
    function setGuardian(address _g) external onlyOwner { guardian = _g; }
    function setPaused(bool _p) external onlyOwner { paused = _p; }
    function setMinDelay(uint _m) external onlyOwner { minDelay = _m; }
    function setMaxDelay(uint _m) external onlyOwner { maxDelay = _m; }
    function transferOwnership(address _n) external onlyOwner { owner = _n; }
}
