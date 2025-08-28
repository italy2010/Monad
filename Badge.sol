// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

/// @title Badge
/// @notice Generated minimal contract with 6 owner-only setter functions to change parameters after deploy.

contract Badge {
    address public owner;
    string public title;
    mapping(address=>bool) public hasBadge;
    uint public maxSupply;
    uint public minted;
    bool public transferable;

    modifier onlyOwner() { require(msg.sender==owner); _; }

    constructor(string memory _title, uint _maxSupply, bool _transferable) {
        owner = msg.sender; title = _title; maxSupply = _maxSupply; minted = 0; transferable = _transferable;
    }

    function setTitle(string calldata _t) external onlyOwner { title = _t; }
    function setMaxSupply(uint _m) external onlyOwner { maxSupply = _m; }
    function setTransferable(bool _t) external onlyOwner { transferable = _t; }
    function grant(address _to) external onlyOwner { require(minted < maxSupply); hasBadge[_to]=true; minted++; }
    function revoke(address _who) external onlyOwner { hasBadge[_who]=false; }
    function setOwner(address _o) external onlyOwner { owner = _o; }
}
