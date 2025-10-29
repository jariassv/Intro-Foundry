// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract SendEther {
    address payable public owner;
    event Deposit(address indexed account, uint256 amount);

    constructor() {
        owner = payable(msg.sender);
    }

    receive() external payable {
        emit Deposit(msg.sender, msg.value);
    }

    function withdraw(uint256 _amount) external {
        require(msg.sender == owner, "Only owner can withdraw");
        payable(msg.sender).transfer(_amount);
    }

    function setOwner(address _owner) external {
        require(msg.sender == owner, "Only owner can set owner");
        owner = payable(_owner);
    }
}