// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

/// @title OracleMock
/// @notice Generated minimal contract with 6 owner-only setter functions to change parameters after deploy.

contract OracleMock {
    address public owner;
    int public latestAnswer;
    uint public lastUpdated;
    string public description;
    uint public decimals;
    address public updater;

    modifier onlyOwner() { require(msg.sender==owner); _; }
    modifier onlyUpdater() { require(msg.sender==updater); _; }

    constructor(int _initial, uint _decimals, string memory _desc) {
        owner = msg.sender; latestAnswer = _initial; lastUpdated = block.timestamp; decimals = _decimals; description = _desc; updater = msg.sender;
    }

    function setLatestAnswer(int _a) external onlyUpdater { latestAnswer = _a; lastUpdated = block.timestamp; }
    function setUpdater(address _u) external onlyOwner { updater = _u; }
    function setDescription(string calldata _d) external onlyOwner { description = _d; }
    function setDecimals(uint _d) external onlyOwner { decimals = _d; }
    function setOwner(address _o) external onlyOwner { owner = _o; }
    function poke() external { lastUpdated = block.timestamp; }
}
