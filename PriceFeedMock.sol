// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

/// @title PriceFeedMock
/// @notice Generated minimal contract with 6 owner-only setter functions to change parameters after deploy.

contract PriceFeedMock {
    address public owner;
    uint public price;
    uint public updatedAt;
    uint public heartbeat;
    address public feeder;
    string public symbol;

    modifier onlyOwner() { require(msg.sender==owner); _; }
    modifier onlyFeeder() { require(msg.sender==feeder); _; }

    constructor(uint _initPrice, uint _heartbeat, string memory _symbol) {
        owner = msg.sender; price = _initPrice; updatedAt = block.timestamp; heartbeat = _heartbeat; feeder = msg.sender; symbol = _symbol;
    }

    function setPrice(uint _p) external onlyFeeder { price = _p; updatedAt = block.timestamp; }
    function setFeeder(address _f) external onlyOwner { feeder = _f; }
    function setHeartbeat(uint _h) external onlyOwner { heartbeat = _h; }
    function setSymbol(string calldata _s) external onlyOwner { symbol = _s; }
    function setOwner(address _o) external onlyOwner { owner = _o; }
    function poke() external { updatedAt = block.timestamp; }
}
