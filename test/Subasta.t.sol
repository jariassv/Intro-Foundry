// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

import {Test} from "forge-std/Test.sol";
import {Subasta} from "../src/Subasta.sol";

contract SubastaTest is Test {
    Subasta public subasta;

    uint256 private startTime;

    function setUp() public {
        subasta = new Subasta();
        startTime = block.timestamp;
    }

    function test_OfertBeforeStartTime() public {
        vm.expectRevert("Subasta no activa");
        subasta.ofert();
    }
    
    function test_Oferta() public {
        vm.warp(startTime + 1 days); // Con warp simulamos que han pasado 2 dias
        subasta.ofert(); 
    }
    function test_OfertaAfterEndTime() public {
        vm.expectRevert("Subasta no activa");
        vm.warp(startTime + 3 days); // Con warp simulamos que han pasado 2 dias
        subasta.ofert();
    }

    function test_Timestamp() public {
        uint t = block.timestamp;
        skip(100);
        assertEq(block.timestamp, t + 100);

        // rewind
        rewind(10);
        assertEq(block.timestamp, t + 100 - 10);
    }

    function test_BlockNumber() public {
        uint b = block.number;
        vm.roll(555);
        assertEq(block.number, 555);
    }

  /*  function test_OfertAfterEndTime() public {
        vm.warp(subasta.endTime());
        vm.expectRevert("Subasta no finalizada");
        subasta.ofert();
    }*/
}