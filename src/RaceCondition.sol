// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract RaceCondition {
    mapping(address => uint256) public balances;
    uint256 public balance;
    mapping(address => bool) public isTransferring;

    function deposit() external payable {
        balances[msg.sender] += msg.value;
        balance += msg.value;
    }


    // La función withdraw es segura frente a condiciones de carrera porque utiliza un "guard booleano"
    // con el mapping isTransferring. Este mapping verifica y bloquea que un mismo usuario no pueda ejecutar
    // múltiples veces la función de manera concurrente (por ejemplo, a través de llamadas reentrantes).
    // Antes de transferir los fondos, se establece isTransferring[msg.sender] = true, lo que impide
    // que el usuario vuelva a ingresar mientras su transferencia está en curso. Una vez completada
    // la transferencia y la lógica, se restablece isTransferring[msg.sender] = false.
    // De esta manera, se previenen condiciones de carrera que permitirían a un usuario retirar
    // más de su saldo si realizara múltiples llamadas simultáneas.

    function withdraw(uint256 _amount) external {
        require(balances[msg.sender] >= _amount, "Insufficient balance");
        require(!isTransferring[msg.sender], "Transerencia en proceso");
        isTransferring[msg.sender] = true;
        require(payable(msg.sender).send(_amount), "Transfer failed");
        balances[msg.sender] -= _amount;
        isTransferring[msg.sender] = false;
    }

}