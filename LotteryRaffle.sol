// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

/// @title LotteryRaffle
/// @notice Generated minimal contract with 6 owner-only setter functions to change parameters after deploy.

contract LotteryRaffle {
    address public owner;
    uint public ticketCost;
    uint public drawInterval;
    uint public lastDraw;
    address[] public entrants;
    address public manager;

    modifier onlyOwner() { require(msg.sender==owner); _; }

    constructor(uint _ticketCost, uint _drawInterval) {
        owner = msg.sender; ticketCost = _ticketCost; drawInterval = _drawInterval; lastDraw = block.timestamp; manager = msg.sender;
    }

    function setTicketCost(uint _c) external onlyOwner { ticketCost = _c; }
    function setDrawInterval(uint _i) external onlyOwner { drawInterval = _i; }
    function setManager(address _m) external onlyOwner { manager = _m; }
    function resetEntrants() external onlyOwner { delete entrants; }
    function enter() external payable { require(msg.value == ticketCost); entrants.push(msg.sender); }
    function draw() external onlyOwner {
        require(block.timestamp >= lastDraw + drawInterval);
        require(entrants.length>0);
        uint idx = uint(keccak256(abi.encodePacked(block.timestamp, entrants.length))) % entrants.length;
        payable(entrants[idx]).transfer(address(this).balance);
        lastDraw = block.timestamp;
        delete entrants;
    }

    receive() external payable {}
}
