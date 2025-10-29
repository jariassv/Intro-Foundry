// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.8.13;

import {Test} from "forge-std/Test.sol";
import {Billetera} from "../src/Billetera.sol";

contract BilleteraTest is Test {
    Billetera public billetera;

    function setUp() public {
        billetera = new Billetera();
    }

    function test_SetOwner() public {
        billetera.setOwner(address(0xBEEF));
        assertEq(billetera.owner(), address(0xBEEF));
    }
    
    function test_FailNotOwner() public {
        vm.prank(address(1));
        billetera.setOwner(address(1));
    }

    function test_FailSetOwner() public {
        billetera.setOwner(address(1));
        vm.prank(address(1));
        billetera.setOwner(address(1));
    }

}