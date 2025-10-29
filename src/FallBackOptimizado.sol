// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract FallBackOptimizado {
    mapping(address => uint256) public balances;


    fallback() external payable {
        revert("Funcion Fallback no habilitada");
    }
    
    function deposit() public payable {
        balances[msg.sender] += msg.value;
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