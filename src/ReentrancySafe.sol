// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract ReentrancySafe {
    mapping(address => uint256) public balances;

    function deposit() external payable {
        balances[msg.sender] += msg.value;
    }


    // Esta función es mucho más segura porque utiliza el patrón Checks-Effects-Interactions.
    // Primero, verifica (checks) que el usuario tenga suficiente balance.
    // Luego realiza el efecto en el estado (effects) transfiriendo el ETH usando `.send()`, 
    // que solo permite 2300 gas y previene llamadas a funciones potentes en contratos externos.
    // Finalmente, solo ACTUALIZA el balance después del envío exitoso.
    // Así, si ocurre un ataque de reentrancia, el atacante no podrá retirar más de lo que tiene,
    // porque el balance ya habrá sido reducido y no puede volver a entrar antes de la actualización.

    function withdraw(uint256 amount) external {
        require(balances[msg.sender] >= amount, "Insufficient balance");
        require(payable(msg.sender).send(amount), "Transfer failed");
        balances[msg.sender] -= amount;
    }

}