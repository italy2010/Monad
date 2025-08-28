// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

/// @title SimpleToken
/// @notice Generated minimal contract with 6 owner-only setter functions to change parameters after deploy.

contract SimpleToken {
    address public owner;
    string public name;
    string public symbol;
    uint8 public decimals;
    uint public totalSupply;
    mapping(address=>uint) public balance;
    bool public mintingAllowed;

    modifier onlyOwner() { require(msg.sender == owner, "only owner"); _; }

    constructor(string memory _name, string memory _symbol, uint8 _decimals, uint _supply, bool _mintable) {
        owner = msg.sender;
        name = _name; symbol = _symbol; decimals = _decimals; totalSupply = _supply; mintingAllowed = _mintable;
        balance[msg.sender] = _supply;
    }

    function setName(string calldata _n) external onlyOwner { name = _n; }
    function setSymbol(string calldata _s) external onlyOwner { symbol = _s; }
    function setDecimals(uint8 _d) external onlyOwner { decimals = _d; }
    function setMintingAllowed(bool _m) external onlyOwner { mintingAllowed = _m; }
    function mint(address to, uint amt) external onlyOwner { require(mintingAllowed, "minting disabled"); totalSupply += amt; balance[to]+=amt; }
    function burn(address from, uint amt) external onlyOwner { require(balance[from]>=amt); balance[from]-=amt; totalSupply-=amt; }
}
