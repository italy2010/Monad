// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

/// @title SimpleConfig
/// @notice Generated minimal contract with 6 owner-only setter functions to change parameters after deploy.

contract SimpleConfig {
    address public owner;
    uint public a;
    uint public b;
    string public message;
    bool public flag;
    address public beneficiary;
    uint public threshold;

    modifier onlyOwner() { require(msg.sender == owner, "only owner"); _; }

    constructor(uint _a, uint _b, string memory _message, bool _flag, address _beneficiary, uint _threshold) {
        owner = msg.sender;
        a = _a; b = _b; message = _message; flag = _flag; beneficiary = _beneficiary; threshold = _threshold;
    }

    function setA(uint _a) external onlyOwner { a = _a; }
    function setB(uint _b) external onlyOwner { b = _b; }
    function setMessage(string calldata _m) external onlyOwner { message = _m; }
    function setFlag(bool _f) external onlyOwner { flag = _f; }
    function setBeneficiary(address _baddr) external onlyOwner { beneficiary = _baddr; }
    function setThreshold(uint _t) external onlyOwner { threshold = _t; }
}
