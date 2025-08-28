// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

/// @title MultiSigSimple
/// @notice Generated minimal contract with 6 owner-only setter functions to change parameters after deploy.

contract MultiSigSimple {
    address public owner;
    address[] public signers;
    uint public required;
    bool public enabled;
    uint public nonce;
    string public label;

    modifier onlyOwner() { require(msg.sender==owner); _; }

    constructor(address[] memory _signers, uint _required, string memory _label) {
        owner = msg.sender; signers = _signers; required = _required; enabled = true; label = _label; nonce=0;
    }

    function setSigners(address[] calldata _s) external onlyOwner { signers = _s; }
    function setRequired(uint _r) external onlyOwner { required = _r; }
    function setEnabled(bool _e) external onlyOwner { enabled = _e; }
    function setLabel(string calldata _l) external onlyOwner { label = _l; }
    function incrementNonce() external onlyOwner { nonce++; }
    function execute(address payable _to, uint _amount) external onlyOwner { _to.transfer(_amount); }

    receive() external payable {}
}
