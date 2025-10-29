// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

import "forge-std/Test.sol";
import "../src/SendEther.sol";

contract SendEtherTest is Test { 
    SendEther public sendEther;

    function setUp() public {
        sendEther = new SendEther();
    }

    function _sendEther( uint256 _amount) private {
        (bool success, ) = address(sendEther).call{value: _amount}("");
        require(success, "SendEther: Failed to send ether");
    }

    function test_EtherBalance() public view{
        console.log("Ether balance: %s", address(this).balance/1e18);
    }

    function test_SendEther() public {
        uint bal = address(sendEther).balance;
        deal(address(1), 100);
        assertEq(address(1).balance, 100);

        deal(address(1), 10);
        assertEq(address(1).balance, 10);

        //hoax 
        deal(address(1), 145);
        vm.prank(address(1));
        _sendEther(145);


        hoax(address(1), 567);
        _sendEther(567);

        assertEq(address(sendEther).balance, bal + 145 + 567);
    }
 
}