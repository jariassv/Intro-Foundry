// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract DenialServiceOptimized {
    uint256 constant MAX_ITERATIONS = 100;

   

    function performDOS(uint256 _iterations) pure public {
        require(_iterations <= MAX_ITERATIONS, "exceeds max iterations");

        for (uint256 i = 0; i < _iterations; i++) {
            uint256[] memory data = new uint256[](_iterations);
            for (uint256 j = 0; j < _iterations; j++) {
                data[j] = j;
            }
        }
    }   
}