// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

/// @title FeeManager
/// @notice Generated minimal contract with 6 owner-only setter functions to change parameters after deploy.

contract FeeManager {
    address public owner;
    uint public feeBasisPoints; // fee in bps
    address public feeRecipient;
    bool public enabled;
    uint public maxFee;
    string public description;

    modifier onlyOwner() { require(msg.sender == owner, "only owner"); _; }

    constructor(uint _feeBps, address _feeRecipient, bool _enabled, uint _maxFee, string memory _desc, address _owner) {
        owner = _owner == address(0) ? msg.sender : _owner;
        feeBasisPoints = _feeBps;
        feeRecipient = _feeRecipient;
        enabled = _enabled;
        maxFee = _maxFee;
        description = _desc;
    }

    function setFeeBps(uint _b) external onlyOwner { feeBasisPoints = _b; }
    function setFeeRecipient(address _r) external onlyOwner { feeRecipient = _r; }
    function setEnabled(bool _e) external onlyOwner { enabled = _e; }
    function setMaxFee(uint _m) external onlyOwner { maxFee = _m; }
    function setDescription(string calldata _d) external onlyOwner { description = _d; }
    function transferOwnership(address _newOwner) external onlyOwner { owner = _newOwner; }
}
