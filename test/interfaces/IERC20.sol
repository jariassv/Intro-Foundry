// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

interface IERC20 {
    //comenta cada funcion
    //totalSupply: devuelve el total de tokens en circulacion
    //balanceOf: devuelve el balance de un address
    //transfer: transfiere tokens de un address a otro
    //allowance: devuelve el allowance de un address para otro
    //approve: aprova una cantidad de tokens para un address
    //transferFrom: transfiere tokens de un address a otro usando el allowance
    function totalSupply() external view returns (uint256);
    function balanceOf(address account) external view returns (uint256);
    function transfer(address recipient, uint256 amount) external returns (bool);
    function allowance(address owner, address spender) external view returns (uint256);
    function approve(address spender, uint256 amount) external returns (bool);
    function transferFrom(address sender, address recipient, uint256 amount) external returns (bool);
    event Transfer(address indexed from, address indexed to, uint256 value);
    event Approval(address indexed owner, address indexed spender, uint256 value);
}