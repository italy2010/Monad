// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

/// @title Charity
/// @notice Generated minimal contract with 6 owner-only setter functions to change parameters after deploy.

contract Charity {
    address public owner;
    address public beneficiary;
    uint public goal;
    uint public raised;
    bool public accepting;
    uint public minDonation;

    modifier onlyOwner() { require(msg.sender==owner); _; }

    constructor(address _beneficiary, uint _goal, uint _minDonation) {
        owner = msg.sender; beneficiary = _beneficiary; goal = _goal; raised = 0; accepting = true; minDonation = _minDonation;
    }

    function setBeneficiary(address _b) external onlyOwner { beneficiary = _b; }
    function setGoal(uint _g) external onlyOwner { goal = _g; }
    function setAccepting(bool _a) external onlyOwner { accepting = _a; }
    function setMinDonation(uint _m) external onlyOwner { minDonation = _m; }
    function donate() external payable { require(accepting && msg.value >= minDonation); raised += msg.value; }
    function withdraw(uint _amt) external onlyOwner { require(_amt <= address(this).balance); payable(beneficiary).transfer(_amt); }
}
