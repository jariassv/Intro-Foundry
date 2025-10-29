// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

import "forge-std/Test.sol";
import "forge-std/console2.sol";

interface IWETH {
    function balanceOf(address) external view returns (uint256);
    function deposit() external payable;
}

contract ForkTest is Test {
    IWETH public weth;

    function setUp() public {
        weth = IWETH(0xC02aaA39b223FE8D0A0e5C4F27eAD9083C756Cc2);
    }

    function test_Deposit() public {
        uint InitialBalance = weth.balanceOf(address(this));
        console2.log("Initial WETH balance: %s", InitialBalance);
        weth.deposit{value: 500}();

        uint NewBalance = weth.balanceOf(address(this));
        console2.log("New WETH balance: %s", NewBalance);

    }

   
}

// url alchemy: https://eth-mainnet.g.alchemy.com/v2/BFcDK4qtuuuWm9JZR7EaC  