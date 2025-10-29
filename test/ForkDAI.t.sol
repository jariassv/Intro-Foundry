// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

import {Test} from "forge-std/Test.sol";
import {IERC20} from "./interfaces/IERC20.sol";
import {console2} from "forge-std/console2.sol";

contract ForkDAI is Test {
    IERC20 public dai;

    function setUp() public {
        dai = IERC20(0x6B175474E89094C44Da98b954EedeAC495271d0F);
    }

    function test_Deposit() public {
        address andrea = address(123);
        uint256 balanceAndreaInicial = dai.balanceOf(andrea);
        console2.log("balanceAndreaInicial", balanceAndreaInicial/1e18);
        
        uint256 totalInicial = dai.totalSupply();
        console2.log("Total Inicial", totalInicial/1e18);

        deal(address(dai), andrea, 1e6 * 1e18,true);

        uint256 balanceAndreaFinal = dai.balanceOf(andrea);
        console2.log("balanceAndreaFinal", balanceAndreaFinal/1e18);

        uint256 totalFinal = dai.totalSupply();
        console2.log("Total Final", totalFinal/1e18);
        
        
    }

}