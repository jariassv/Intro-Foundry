// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;
import "./src/SafeMath.sol";

contract OverUnderFlow {

    function overFlow(uint8 a) pure public returns (uint8) {
        uint8 maxValue = 255;
        maxValue = uint8(maxValue.add(a));
        return maxValue;
    }

    function underFlow(uint8 a) pure public returns (uint8) {
        minValue = 0;
        minValue = uint8(minValue.sub(a));
        return minValue;
    }
    
    
}