// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract AccessControlVulnerable {
    address public owner;
    uint private secretNumber;

    constructor() {
        owner = msg.sender;
    }


    function setSecretNumber(uint _secretNumber) public {
        secretNumber = _secretNumber;
    }

    function getSecretNumber() public view returns (uint) {
        return secretNumber;
    }
}