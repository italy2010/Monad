// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

/// @title SimpleBank
/// @notice Generated minimal contract with 6 owner-only setter functions to change parameters after deploy.

contract SimpleBank {
    address public owner;
    mapping(address=>uint) public balances;
    uint public feeBps;
    address public feeCollector;
    bool public depositsAllowed;
    uint public maxBalance;

    modifier onlyOwner() { require(msg.sender==owner); _; }

    constructor(uint _feeBps, address _collector, bool _depositsAllowed, uint _maxBalance) {
        owner = msg.sender; feeBps = _feeBps; feeCollector = _collector; depositsAllowed = _depositsAllowed; maxBalance = _maxBalance;
    }

    function setFeeBps(uint _f) external onlyOwner { feeBps = _f; }
    function setFeeCollector(address _c) external onlyOwner { feeCollector = _c; }
    function setDepositsAllowed(bool _d) external onlyOwner { depositsAllowed = _d; }
    function setMaxBalance(uint _m) external onlyOwner { maxBalance = _m; }
    function deposit() external payable { require(depositsAllowed); require(balances[msg.sender] + msg.value <= maxBalance); balances[msg.sender]+=msg.value; }
    function withdraw(uint _amt) external { require(balances[msg.sender] >= _amt); balances[msg.sender]-=_amt; payable(msg.sender).transfer(_amt); }
}
