// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

/// @title Whitelist
/// @notice Generated minimal contract with 6 owner-only setter functions to change parameters after deploy.

contract Whitelist {
    address public owner;
    mapping(address=>bool) public whitelisted;
    uint public cap;
    string public meta;
    bool public open;
    address public operator;

    modifier onlyOwner() { require(msg.sender==owner); _; }

    constructor(uint _cap, string memory _meta, bool _open) {
        owner = msg.sender; cap = _cap; meta = _meta; open = _open; operator = msg.sender;
    }

    function add(address _a) external onlyOwner { whitelisted[_a] = true; }
    function remove(address _a) external onlyOwner { whitelisted[_a] = false; }
    function setCap(uint _c) external onlyOwner { cap = _c; }
    function setMeta(string calldata _m) external onlyOwner { meta = _m; }
    function setOpen(bool _o) external onlyOwner { open = _o; }
    function setOperator(address _o) external onlyOwner { operator = _o; }
}
