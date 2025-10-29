// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

interface IRandomnessOracle {
    function getRandomNumber() external view returns (uint256);
}

contract RamdomnessSecure {
    uint public randomNumber;
    address public randomnessOracle;

    constructor(address _randomnessOracle) {
        randomnessOracle = _randomnessOracle;
    }

    function generateRandomNumber() public {
        require(randomnessOracle != address(0), "Randomness Oracle is not set");
        randomNumber = IRandomnessOracle(randomnessOracle).getRandomNumber();
    }
}