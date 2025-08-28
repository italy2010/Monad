// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

/// @title NFTStub
/// @notice Generated minimal contract with 6 owner-only setter functions to change parameters after deploy.

contract NFTStub {
    address public owner;
    string public baseURI;
    uint public nextId;
    bool public mintable;
    uint public maxSupply;
    address public curator;

    modifier onlyOwner() { require(msg.sender==owner); _; }

    constructor(string memory _base, bool _mintable, uint _maxSupply) {
        owner = msg.sender; baseURI = _base; nextId = 1; mintable = _mintable; maxSupply = _maxSupply; curator = msg.sender;
    }

    function setBaseURI(string calldata _b) external onlyOwner { baseURI = _b; }
    function setMintable(bool _m) external onlyOwner { mintable = _m; }
    function setMaxSupply(uint _m) external onlyOwner { maxSupply = _m; }
    function setCurator(address _c) external onlyOwner { curator = _c; }
    function mintTo(address _to) external onlyOwner { require(mintable && nextId<=maxSupply); nextId+=1; }
    function burn(uint /*id*/) external onlyOwner { /* stub */ }
}
