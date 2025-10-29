// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract Subasta {
    uint256 public startTime = block.timestamp + 1 days;
    uint256 public endTime = block.timestamp + 2 days;

    function ofert() external view {
        require(block.timestamp >= startTime && block.timestamp <= endTime, "Subasta no activa");

    }

    function close() external view {
        require(block.timestamp >= endTime, "Subasta no finalizada");
    }
      
}