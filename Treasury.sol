// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

/// @title Treasury
/// @notice Generated minimal contract with 6 owner-only setter functions to change parameters after deploy.

contract Treasury {
    address public owner;
    address public manager;
    uint public minReserve;
    address public feeRecipient;
    bool public live;
    uint public withdrawLimit;

    modifier onlyOwner() { require(msg.sender==owner); _; }
    modifier onlyManager() { require(msg.sender==manager); _; }

    constructor(address _manager, uint _reserve, address _feeRecipient, uint _limit) {
        owner = msg.sender; manager = _manager; minReserve = _reserve; feeRecipient = _feeRecipient; live = true; withdrawLimit = _limit;
    }

    function setManager(address _m) external onlyOwner { manager = _m; }
    function setMinReserve(uint _r) external onlyOwner { minReserve = _r; }
    function setFeeRecipient(address _f) external onlyOwner { feeRecipient = _f; }
    function setLive(bool _l) external onlyOwner { live = _l; }
    function setWithdrawLimit(uint _w) external onlyOwner { withdrawLimit = _w; }
    function withdraw(uint _amount, address payable _to) external onlyManager { require(_amount <= withdrawLimit); _to.transfer(_amount); }
    receive() external payable {}
}
