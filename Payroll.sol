// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

/// @title Payroll
/// @notice Generated minimal contract with 6 owner-only setter functions to change parameters after deploy.

contract Payroll {
    address public owner;
    address public hr;
    uint public payInterval;
    mapping(address=>uint) public salary;
    mapping(address=>uint) public lastPaid;
    bool public active;
    uint public maxEmployees;

    modifier onlyOwner() { require(msg.sender==owner); _; }
    modifier onlyHR() { require(msg.sender==hr); _; }

    constructor(address _hr, uint _interval, uint _maxEmployees) {
        owner = msg.sender; hr = _hr; payInterval = _interval; active = true; maxEmployees = _maxEmployees;
    }

    function setHR(address _hr) external onlyOwner { hr = _hr; }
    function setPayInterval(uint _i) external onlyOwner { payInterval = _i; }
    function setActive(bool _a) external onlyOwner { active = _a; }
    function setSalary(address _e, uint _s) external onlyHR { salary[_e] = _s; }
    function setMaxEmployees(uint _m) external onlyOwner { maxEmployees = _m; }
    function pay(address payable _to) external onlyHR {
        require(active);
        uint s = salary[_to]; require(s>0);
        require(block.timestamp - lastPaid[_to] >= payInterval);
        lastPaid[_to] = block.timestamp;
        _to.transfer(s);
    }

    receive() external payable {}
}
