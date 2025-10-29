// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.8.13;

import {Test, console} from "forge-std/Test.sol";
import {HelloWorld} from "../src/HelloWorld.sol";

contract HelloWorldTest is Test {
    HelloWorld public helloWorld;

    function setUp() public {
        helloWorld = new HelloWorld();
    }

    function test_GetMessage() public view {
        assertEq(helloWorld.getMessage(), "Hello World!");
    }

    function test_SetMessage() public {
        helloWorld.setMessage("Hello Solidity!");
        assertEq(helloWorld.getMessage(), "Hello Solidity!");
    }
}
