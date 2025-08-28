// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

/// @title EscrowSimple
/// @notice Generated minimal contract with 6 owner-only setter functions to change parameters after deploy.

contract EscrowSimple {
    address public owner;
    address public payer;
    address public payee;
    uint public amount;
    bool public funded;
    uint public releaseTime;

    modifier onlyOwner() { require(msg.sender==owner); _; }
    modifier onlyPayer() { require(msg.sender==payer); _; }

    constructor(address _payer, address _payee, uint _amount, uint _releaseTime) {
        owner = msg.sender;
        payer = _payer; payee = _payee; amount = _amount; funded = false; releaseTime=_releaseTime;
    }

    function setPayer(address _p) external onlyOwner { payer = _p; }
    function setPayee(address _p) external onlyOwner { payee = _p; }
    function setAmount(uint _a) external onlyOwner { amount = _a; }
    function setReleaseTime(uint _t) external onlyOwner { releaseTime = _t; }
    function fund() external payable onlyPayer { require(msg.value==amount); funded = true; }
    function release() external onlyOwner { require(funded && block.timestamp>=releaseTime); payable(payee).transfer(amount); funded = false; }
}
