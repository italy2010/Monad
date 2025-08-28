// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

/// @title VotingConfig
/// @notice Generated minimal contract with 6 owner-only setter functions to change parameters after deploy.

contract VotingConfig {
    address public owner;
    uint public votingPeriod; // seconds
    uint public quorum;
    string public proposalPrefix;
    bool public openForAll;
    uint public maxProposals;

    modifier onlyOwner() { require(msg.sender==owner); _; }

    constructor(uint _votingPeriod, uint _quorum, string memory _prefix, bool _open, uint _max) {
        owner = msg.sender;
        votingPeriod = _votingPeriod; quorum = _quorum; proposalPrefix = _prefix; openForAll = _open; maxProposals = _max;
    }

    function setVotingPeriod(uint _p) external onlyOwner { votingPeriod = _p; }
    function setQuorum(uint _q) external onlyOwner { quorum = _q; }
    function setProposalPrefix(string calldata _s) external onlyOwner { proposalPrefix = _s; }
    function setOpenForAll(bool _b) external onlyOwner { openForAll = _b; }
    function setMaxProposals(uint _m) external onlyOwner { maxProposals = _m; }
    function renounceOwner() external onlyOwner { owner = address(0); }
}
