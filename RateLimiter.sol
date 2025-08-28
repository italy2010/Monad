// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

/// @title RateLimiter
/// @notice Generated minimal contract with 6 owner-only setter functions to change parameters after deploy.

contract RateLimiter {
    address public owner;
    uint public windowSeconds;
    uint public maxCallsPerWindow;
    mapping(address=>uint) public calls;
    mapping(address=>uint) public windowStart;
    bool public active;
    address public operator;

    modifier onlyOwner() { require(msg.sender==owner); _; }

    constructor(uint _window, uint _maxCalls) {
        owner = msg.sender; windowSeconds = _window; maxCallsPerWindow = _maxCalls; active = true; operator = msg.sender;
    }

    function setWindow(uint _w) external onlyOwner { windowSeconds = _w; }
    function setMaxCalls(uint _m) external onlyOwner { maxCallsPerWindow = _m; }
    function setActive(bool _a) external onlyOwner { active = _a; }
    function setOperator(address _o) external onlyOwner { operator = _o; }
    function reset(address _addr) external onlyOwner { calls[_addr]=0; windowStart[_addr]=block.timestamp; }
    function hit() external {
        require(active);
        if(block.timestamp > windowStart[msg.sender] + windowSeconds) { windowStart[msg.sender] = block.timestamp; calls[msg.sender]=0; }
        calls[msg.sender] += 1;
        require(calls[msg.sender] <= maxCallsPerWindow, "rate limit");
    }
}
