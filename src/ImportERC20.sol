// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.8.13;

//import {ERC20} from "solmate/tokens/ERC20.sol";
import "@openzeppelin/contracts/access/Ownable.sol";

//contract Token is ERC20("CoinTest", "CIT", 18) {}

contract TestOwnable is Ownable {

    constructor()  Ownable(msg.sender) {}
}