// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

/// @title EscrowV2
/// @notice Generated minimal contract with 6 owner-only setter functions to change parameters after deploy.

contract EscrowV2 {
    address public owner;
    address public payer;
    address public payee;
    uint public amount;
    uint public deposited;
    uint public releaseTime;
    bool public refundable;

    modifier onlyOwner() { require(msg.sender==owner); _; }
    modifier onlyPayer() { require(msg.sender==payer); _; }

    constructor(address _payer, address _payee, uint _amount, uint _releaseTime, bool _refundable) {
        owner = msg.sender; payer = _payer; payee = _payee; amount = _amount; releaseTime = _releaseTime; refundable = _refundable; deposited = 0;
    }

    function setPayer(address _p) external onlyOwner { payer = _p; }
    function setPayee(address _p) external onlyOwner { payee = _p; }
    function setAmount(uint _a) external onlyOwner { amount = _a; }
    function setReleaseTime(uint _t) external onlyOwner { releaseTime = _t; }
    function setRefundable(bool _r) external onlyOwner { refundable = _r; }
    function deposit() external payable onlyPayer { deposited += msg.value; }
    function release() external onlyOwner { require(block.timestamp >= releaseTime); payable(payee).transfer(deposited); deposited = 0; }
}
