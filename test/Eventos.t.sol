// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

import {Test} from "forge-std/Test.sol";
import {Events} from "../src/Events.sol";

contract EventosTest is Test {
    Events public events;

    event Transfer(address indexed from, address indexed to, uint256 value);

    function setUp() public {
        events = new Events();
    }

    function test_Transfer() public {
        vm.expectEmit(true, true, false, true);
        emit Transfer(address(this), address(123), 100);
        events.transfer(address(this), address(123), 100);

        //comprobar solo un indice
        vm.expectEmit(true, false, false, false);
        emit Transfer(address(this), address(123), 200);
        events.transfer(address(this), address(123), 200);
    }

    function test_TransferMany() public {
        address[] memory to = new address[](2);
        to[0] = address(10);
        to[1] = address(11);

        uint256[] memory amount = new uint256[](2);
        amount[0] = 100;
        amount[1] = 200;

        for (uint256 i = 0; i < to.length; i++) {
            // 1. Indica a Foundry que datos comprobar en el evento
            vm.expectEmit(true, true, false, true);
            // 2. Emite el evento esperado
            emit Transfer(address(this), to[i], amount[i]);
            // 3. Llama a la función que emite el evento
            events.transferMany(address(this), to, amount);
        }
       
    }

}