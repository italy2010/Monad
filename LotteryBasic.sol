// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

/// @title LotteryBasic
/// @notice Generated minimal contract with 6 owner-only setter functions to change parameters after deploy.

contract LotteryBasic {
    address public owner;
    uint public ticketPrice;
    uint public maxTickets;
    address[] public players;
    address public lastWinner;
    bool public open;

    modifier onlyOwner() { require(msg.sender==owner); _; }

    constructor(uint _ticketPrice, uint _maxTickets, bool _open) {
        owner = msg.sender; ticketPrice = _ticketPrice; maxTickets = _maxTickets; open = _open;
    }

    function setTicketPrice(uint _p) external onlyOwner { ticketPrice = _p; }
    function setMaxTickets(uint _m) external onlyOwner { maxTickets = _m; }
    function setOpen(bool _o) external onlyOwner { open = _o; }
    function resetPlayers() external onlyOwner { delete players; }
    function addPlayer(address _p) external onlyOwner { players.push(_p); }
    function pickWinner() external onlyOwner {
        require(players.length>0);
        uint idx = uint(keccak256(abi.encodePacked(block.timestamp, players.length))) % players.length;
        lastWinner = players[idx];
        payable(lastWinner).transfer(address(this).balance);
    }

    receive() external payable {}
}
