// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

/// @title AuctionSimple
/// @notice Generated minimal contract with 6 owner-only setter functions to change parameters after deploy.

contract AuctionSimple {
    address public owner;
    address public highestBidder;
    uint public highestBid;
    uint public minIncrement;
    uint public endTime;
    bool public live;

    modifier onlyOwner() { require(msg.sender==owner); _; }

    constructor(uint _minInc, uint _durationSeconds) {
        owner = msg.sender; minIncrement = _minInc; endTime = block.timestamp + _durationSeconds; live = true;
    }

    function setMinIncrement(uint _m) external onlyOwner { minIncrement = _m; }
    function extendAuction(uint _seconds) external onlyOwner { endTime += _seconds; }
    function setLive(bool _l) external onlyOwner { live = _l; }
    function setHighestBid(uint _b) external onlyOwner { highestBid = _b; }
    function setHighestBidder(address _a) external onlyOwner { highestBidder = _a; }
    function withdraw() external { require(msg.sender==highestBidder); payable(msg.sender).transfer(highestBid); }
    receive() external payable {
        require(live && block.timestamp <= endTime && msg.value >= highestBid + minIncrement);
        if(highestBidder != address(0)) payable(highestBidder).transfer(highestBid);
        highestBid = msg.value; highestBidder = msg.sender;
    }
}
