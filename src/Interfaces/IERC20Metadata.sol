// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

interface IERC20Metadata {
   
    /**
     * @dev Devuelve el nombre del token.
     * 
     * Esta función es de solo lectura (view) y no modifica el estado del contrato.
     * Representa el nombre del token.
     * 
     * @return string memory El nombre del token.
     */
    function name() external view returns (string memory);
    
    /**
     * @dev Devuelve el símbolo del token.
     * 
     * Esta función es de solo lectura (view) y no modifica el estado del contrato.
     * Representa el símbolo del token.
     * 
     * @return string memory El símbolo del token.
     */
    function symbol() external view returns (string memory);
    
    /**
     * @dev Devuelve el número de decimales del token.
     * 
     * Esta función es de solo lectura (view) y no modifica el estado del contrato.
     * Representa el número de decimales del token.
     * 
     * @return uint8 El número de decimales del token.
     */
    function decimals() external view returns (uint8);
}