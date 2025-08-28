// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

/// @title Savings
/// @notice Generated minimal contract with 6 owner-only setter functions to change parameters after deploy.

contract Savings {
    address public owner;
    uint public interestRateBps;
    uint public minDeposit;
    mapping(address=>uint) public balance;
    bool public withdrawalsAllowed;
    uint public penaltyBps;

    modifier onlyOwner() { require(msg.sender==owner); _; }

    constructor(uint _rate, uint _min, uint _penalty) {
        owner = msg.sender; interestRateBps = _rate; minDeposit = _min; withdrawalsAllowed = true; penaltyBps = _penalty;
    }

    function setInterestRate(uint _r) external onlyOwner { interestRateBps = _r; }
    function setMinDeposit(uint _m) external onlyOwner { minDeposit = _m; }
    function setWithdrawalsAllowed(bool _v) external onlyOwner { withdrawalsAllowed = _v; }
    function setPenaltyBps(uint _p) external onlyOwner { penaltyBps = _p; }
    function deposit() external payable { require(msg.value>=minDeposit); balance[msg.sender]+=msg.value; }
    function withdraw(uint _amt) external { require(withdrawalsAllowed && balance[msg.sender]>=_amt); balance[msg.sender]-=_amt; payable(msg.sender).transfer(_amt); }
}
