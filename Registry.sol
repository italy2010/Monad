// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

/// @title Registry
/// @notice Generated minimal contract with 6 owner-only setter functions to change parameters after deploy.

contract Registry {
    address public owner;
    mapping(address=>bool) public allowed;
    uint public cap;
    string public info;
    address public admin;
    bool public locked;

    modifier onlyOwner() { require(msg.sender==owner); _; }

    constructor(uint _cap, string memory _info, address _admin) {
        owner = msg.sender; cap = _cap; info = _info; admin = _admin; locked = false;
    }

    function setCap(uint _c) external onlyOwner { cap = _c; }
    function setInfo(string calldata _i) external onlyOwner { info = _i; }
    function setAdmin(address _a) external onlyOwner { admin = _a; }
    function setLocked(bool _l) external onlyOwner { locked = _l; }
    function allow(address _addr) external onlyOwner { allowed[_addr]=true; }
    function disallow(address _addr) external onlyOwner { allowed[_addr]=false; }
}
