// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

/// @title MarketplaceSimple
/// @notice Generated minimal contract with 6 owner-only setter functions to change parameters after deploy.

contract MarketplaceSimple {
    address public owner;
    uint public platformFeeBps;
    address public treasury;
    bool public listingsOpen;
    uint public minPrice;
    string public name;

    modifier onlyOwner() { require(msg.sender==owner); _; }

    constructor(uint _feeBps, address _treasury, bool _open, uint _minPrice, string memory _name) {
        owner = msg.sender; platformFeeBps = _feeBps; treasury = _treasury; listingsOpen = _open; minPrice = _minPrice; name = _name;
    }

    function setPlatformFeeBps(uint _f) external onlyOwner { platformFeeBps = _f; }
    function setTreasury(address _t) external onlyOwner { treasury = _t; }
    function setListingsOpen(bool _o) external onlyOwner { listingsOpen = _o; }
    function setMinPrice(uint _p) external onlyOwner { minPrice = _p; }
    function setName(string calldata _n) external onlyOwner { name = _n; }
    function transferOwnership(address _n) external onlyOwner { owner = _n; }
}
