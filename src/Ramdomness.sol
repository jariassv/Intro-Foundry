// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract RamdomnessVulnerable {
    uint private seed;
    uint private randomNumber;

    constructor() {
        seed = block.timestamp;
    }

    function getRandomNumber() public {
        randomNumber = uint(keccak256(abi.encodePacked(block.difficulty, block.timestamp, seed)));
    }
}