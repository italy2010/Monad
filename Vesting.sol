// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

/// @title Vesting
/// @notice Generated minimal contract with 6 owner-only setter functions to change parameters after deploy.

contract Vesting {
    address public owner;
    address public beneficiary;
    uint public start;
    uint public duration;
    uint public cliff;
    uint public totalAmount;
    uint public released;

    modifier onlyOwner() { require(msg.sender==owner); _; }

    constructor(address _beneficiary, uint _start, uint _duration, uint _cliff, uint _totalAmount) {
        owner = msg.sender; beneficiary = _beneficiary; start = _start; duration = _duration; cliff = _cliff; totalAmount = _totalAmount; released=0;
    }

    function setBeneficiary(address _b) external onlyOwner { beneficiary = _b; }
    function setStart(uint _s) external onlyOwner { start = _s; }
    function setDuration(uint _d) external onlyOwner { duration = _d; }
    function setCliff(uint _c) external onlyOwner { cliff = _c; }
    function setTotalAmount(uint _t) external onlyOwner { totalAmount = _t; }
    function release() external {
        require(block.timestamp >= start + cliff);
        uint vested = totalAmount * (block.timestamp - start) / duration;
        if(vested > totalAmount) vested = totalAmount;
        uint payableAmt = vested - released;
        if(payableAmt>0) { released += payableAmt; payable(beneficiary).transfer(payableAmt); }
    }

    receive() external payable {}
}
