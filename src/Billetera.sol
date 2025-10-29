// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.8.13;

contract Billetera {

    address payable public owner;

    constructor() {
        owner = payable(msg.sender);
    }

    receive() external payable {}

    function retirar(uint _amount) external {
        require(msg.sender == owner, "No eres el duenio");
       payable(msg.sender).transfer(_amount);
    }

   function setOwner(address _owner) external {
        require(msg.sender == owner, "No eres el duenio");
        owner = payable(_owner);
    }

    
}