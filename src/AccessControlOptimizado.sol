// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract AccessControlVulnerable {
    address public owner;
    uint private secretNumber;

    constructor() {
        owner = msg.sender;
    }

    modifier onlyOwner() {
        require(msg.sender == owner, "No eres el owner");
        _;
    }

    function setSecretNumber(uint _secretNumber) public onlyOwner {
        secretNumber = _secretNumber;
    }

    function getSecretNumber() public view returns (uint) {
        return secretNumber;
    }
}