// SPDX-License-Identifier: MIT 
pragma solidity ^0.8.13;
import {IERC165} from "./IERC165.sol";

interface IERC721 is IERC165 {
    //eventos
    event Transfer(address indexed from, address indexed to, uint256 indexed tokenId);
    event Approval(address indexed owner, address indexed approved, uint256 indexed tokenId);
    event ApprovalForAll(address indexed owner, address indexed operator, bool approved);
   
    //funciones obligatorias
    /**
     * @dev Devuelve el balance de un address
     * @param owner La dirección del propietario cuyo balance se consulta.
     * @return uint256 El balance del propietario.
     */
    function balanceOf(address owner) external view returns (uint256);
    
    
    
    
    /**
     * @dev Devuelve el owner de un tokenId
     * @param tokenId El identificador del token.
     * @return address El owner del token.
     */
    function ownerOf(uint256 tokenId) external view returns (address);
   
   
    /**
     * @dev Transfiere un token de un address a otro de forma segura
     * @param from La dirección del propietario del token.
     * @param to La dirección del nuevo propietario.
     * @param tokenId El identificador del token.
     */
    function safeTransferFrom(address from, address to, uint256 tokenId) external;
   

    /**
     * @dev Transfiere un token de un address a otro
     * @param from La dirección del propietario del token.
     * @param to La dirección del nuevo propietario.
     * @param tokenId El identificador del token.
     * @param data Los datos adicionales.
     */
    function safeTransferFrom(address from, address to, uint256 tokenId, bytes calldata data) external;
    
   
    /**
     * @dev Transfiere un token de un address a otro
     * @param from La dirección del propietario del token.
     * @param to La dirección del nuevo propietario.
     * @param tokenId El identificador del token.
     */
    function transferFrom(address from, address to, uint256 tokenId) external;
    
    
    
    /**
     * @dev Autoriza a un tercero para transferir un token
     * @param to La dirección del tercero que autoriza el transferencia.
     * @param tokenId El identificador del token.
     */
    function approve(address to, uint256 tokenId) external;
    

    /**
     * @dev Devuelve el operador autorizado para transferir un token
     * @param tokenId El identificador del token.
     * @return address El operador autorizado.
     */
    function getApproved(uint256 tokenId) external view returns (address);
    

    /**
     * @dev Autoriza a un tercero para transferir todos los tokens de un owner
     * @param operator La dirección del tercero que autoriza el transferencia.
     * @param approved True si el tercero está autorizado, false en caso contrario.
     */
    function setApprovalForAll(address operator, bool approved) external;

    /**
     * @dev Devuelve si un tercero está autorizado para transferir todos los tokens de un owner
     * @param owner La dirección del propietario del token.
     * @param operator La dirección del tercero que se consulta.
     * @return bool True si el tercero está autorizado, false en caso contrario.
     */
    function isApprovedForAll(address owner, address operator) external view returns (bool);
}