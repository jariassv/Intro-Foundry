// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract Events {
    event Transfer(address indexed from, address indexed to, uint256 value);
   

    function transfer(address _from, address _to, uint256 _value) public {
        emit Transfer(_from, _to, _value);
    }

    function transferMany(address _from, address[] calldata _to, uint256[] calldata _amount) public {
        for (uint256 i = 0; i < _to.length; i++) {
            emit Transfer(_from, _to[i], _amount[i]);
        }
    }

}