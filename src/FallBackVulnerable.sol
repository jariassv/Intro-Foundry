// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract FallBackVulnerable {

    mapping(address => uint256) public balances;
    fallback() external payable {
        balances[msg.sender] += msg.value;
        (bool success, ) = msg.sender.call{value: msg.value}("");
        require(success, "Transfer failed");
    }
    function withdraw() public {
        uint amount = balances[msg.sender];
        require(amount > 0, "No balance");
        balances[msg.sender] = 0;
        (bool success, ) = msg.sender.call{value: amount}("");
        require(success, "Transfer failed");
    }

    receive() external payable {}

}