// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

/// @title Staking
/// @notice Generated minimal contract with 6 owner-only setter functions to change parameters after deploy.

contract Staking {
    address public owner;
    uint public rewardRateBps;
    uint public minStake;
    mapping(address=>uint) public staked;
    mapping(address=>uint) public rewardDue;
    bool public paused;
    uint public totalStaked;

    modifier onlyOwner() { require(msg.sender==owner); _; }

    constructor(uint _rate, uint _min) {
        owner = msg.sender; rewardRateBps = _rate; minStake = _min; paused = false;
    }

    function setRewardRate(uint _r) external onlyOwner { rewardRateBps = _r; }
    function setMinStake(uint _m) external onlyOwner { minStake = _m; }
    function setPaused(bool _p) external onlyOwner { paused = _p; }
    function stake() external payable { require(!paused && msg.value>=minStake); staked[msg.sender]+=msg.value; totalStaked+=msg.value; }
    function unstake(uint _amt) external { require(staked[msg.sender]>=_amt); staked[msg.sender]-=_amt; totalStaked-=_amt; payable(msg.sender).transfer(_amt); }
    function harvest() external { uint reward = (staked[msg.sender] * rewardRateBps) / 10000; rewardDue[msg.sender]+=reward; payable(msg.sender).transfer(reward); }
}
