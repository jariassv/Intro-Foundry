// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;



interface IERC20 {


    event Transfer(address indexed from, address indexed to, uint256 amount);
    event Approval(address indexed owner, address indexed spender, uint256 amount);
    
    /**
     * @dev Devuelve la cantidad total de tokens que existen en circulación.
     * 
     * Esta función es de solo lectura (view) y no modifica el estado del contrato.
     * Representa el suministro total de tokens que han sido creados (minteados)
     * menos los tokens que han sido destruidos (quemados).
     * 
     * @return uint256 La cantidad total de tokens en circulación, expresada
     *                 en la unidad más pequeña del token (similar a wei para ETH)
     * 
     * Ejemplo: Si un token tiene 18 decimales y hay 1,000,000 tokens en circulación,
     *          esta función devolvería 1000000000000000000000000 (1M * 10^18)
     */
    function totalSupply() external view returns (uint256);



    /**
     * @dev Devuelve la cantidad de tokens que posee un determinado propietario.
     * 
     * Esta función es de solo lectura (view) y no modifica el estado del contrato.
     * Representa la cantidad de tokens que un propietario (address) tiene en su poder.
     * 
     * @param owner La dirección del propietario cuyo balance se consulta.
     * @return uint256 La cantidad de tokens que posee el propietario, expresada
     *                 en la unidad más pequeña del token (similar a wei para ETH)
     * 
     * Ejemplo: Si un token tiene 18 decimales y un propietario tiene 100 tokens,
     *          esta función devolvería 100000000000000000000 (100 * 10^18)
     */
    function balanceOf(address owner) external view returns (uint256);


    /**
     * @dev Transfiere una cantidad de tokens a una dirección específica.
     * 
     * Esta función permite transferir tokens de la cuenta del llamador (msg.sender)
     * a otra dirección (to). El valor transferido se deduce del balance del llamador.
     * 
     * @param to La dirección a la que se transferirán los tokens.
     * @param amount La cantidad de tokens a transferir, expresada en la unidad más pequeña del token (similar a wei para ETH)
     * @return bool True si la transferencia se realizó correctamente, false en caso contrario.
     * 
     * Ejemplo: Si un token tiene 18 decimales y el llamador tiene 100 tokens,
     *          esta función transferirá 100 tokens a la dirección to.
     *          El balance del llamador se reducirá en 100 tokens y el balance de la dirección to se incrementará en 100 tokens.
     *          La función devolverá true si la transferencia se realizó correctamente, false en caso contrario.
     */
    function transfer(address to, uint256 amount) external returns (bool);
   
 

    /**
     * @dev Transfiere una cantidad de tokens de una dirección específica a otra.
     * 
     * Esta función permite transferir tokens de una dirección (from) a otra (to),
     * usando la autorización del propietario (owner) de los tokens. El valor transferido
     * se deduce del balance del propietario y se verifica contra la allowance del propietario.
     * 
     * @param from La dirección del propietario que transfiere los tokens.
     * @param to La dirección a la que se transferirán los tokens.
     * @param amount La cantidad de tokens a transferir, expresada en la unidad más pequeña del token (similar a wei para ETH)
     * @return bool True si la transferencia se realizó correctamente, false en caso contrario.
     */
    function transferFrom(address from, address to, uint256 amount) external returns (bool);
   


    /**
     * @dev Autoriza a un tercero (spender) para gastar una cantidad de tokens del propietario (owner).
     * 
     * Esta función permite autorizar a un tercero (spender) para gastar una cantidad de tokens del propietario (owner).
     * La autorización se almacena en la variable allowance del propietario.
     * 
     * @param spender La dirección del tercero que autoriza el gasto.
     * @param amount La cantidad de tokens a autorizar, expresada en la unidad más pequeña del token (similar a wei para ETH)
     * @return bool True si la autorización se realizó correctamente, false en caso contrario.
     */
    function approve(address spender, uint256 amount) external returns (bool);
   



    /**
     * @dev Devuelve la cantidad de tokens que un tercero (spender) está autorizado a gastar del propietario (owner).
     * 
     * Esta función es de solo lectura (view) y no modifica el estado del contrato.
     * Representa la cantidad de tokens que un tercero (spender) está autorizado a gastar del propietario (owner).
     * 
     * @param owner La dirección del propietario cuya allowance se consulta.
     * @param spender La dirección del tercero cuya allowance se consulta.
     * @return uint256 La cantidad de tokens que el tercero está autorizado a gastar, expresada en la unidad más pequeña del token (similar a wei para ETH)
     * 
     * Ejemplo: Si un propietario ha autorizado a un tercero para gastar 100 tokens,
     *          esta función devolvería 100000000000000000000 (100 * 10^18)
     */
    function allowance(address owner, address spender) external view returns (uint256);
    
    
}