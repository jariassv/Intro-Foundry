// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import "./Interfaces/IERC721.sol";
import "./IERC165.sol";
import "./Interfaces/IERC721Receiver.sol";


contract TokenERC721 is IERC721, ERC165 {
    mapping(uint256 => address) private _owners;
    mapping(address => uint256) private _balances;
    mapping(uint256 => address) private _tokenApprovals;
    mapping(address => mapping(address => bool)) private _operatorApprovals;


    // Devuelve cuántos tokens NFT posee una dirección específica
    function balanceOf(address owner) public view override returns (uint256) {
        require(owner != address(0), "ERC721: Error: Address is zero");
        return _balances[owner];
    }

    // Encuentra quién es el dueño actual de un token específico
    function ownerOf(uint256 tokenId) public view override returns (address) {
        address owner = _owners[tokenId];
        require(owner != address(0), "ERC721: Error: Token does not exist");
        return owner;
    }

    // Permite al dueño de un token autorizar a otra persona para que pueda transferir ese token específico
    function approve(address to, uint256 tokenId) public virtual override {
        address owner = ownerOf(tokenId);
        require(to != owner, "ERC721: Error: The destination address must be different");
        require(msg.sender == owner || isApprovedForAll(owner, msg.sender), 
                "ERC721: Error: You are not the owner or approved for all"
          );

        _approve(to, tokenId);
    
    }   

    // Función interna que registra la aprobación y emite el evento correspondiente
    function _approve(address to, uint256 tokenId) internal virtual {
        _tokenApprovals[tokenId] = to;
        emit Approval(ownerOf(tokenId), to, tokenId);
    }   

    // Verifica si un operador tiene permiso para manejar todos los tokens de un dueño
    function isApprovedForAll(address owner, address operator) public view virtual override returns (bool) {
        return _operatorApprovals[owner][operator];
    }

    // Consulta quién tiene permiso para transferir un token específico
    function getApproved(uint256 tokenId) public view virtual override returns (address) {
        require(_exists(tokenId), "ERC721: Error: Token does not exist");
        return _tokenApprovals[tokenId];
    }

    // Otorga o revoca permisos a un operador para manejar todos los tokens del remitente
    function setApprovalForAll(address operator, bool approved) public virtual override {
        require(operator != msg.sender, "ERC721: Error: Operator must be different from the sender");
         _operatorApprovals[msg.sender][operator] = approved;
        emit ApprovalForAll(msg.sender, operator, approved);
    }


    // Transfiere un token de manera segura
    function safeTransferFrom(address from, address to, uint256 tokenId) public virtual override {
        safeTransferFrom(from, to, tokenId, "");
    }

    // Transfiere un token de manera segura con datos adicionales
    function safeTransferFrom(address from, address to, uint256 tokenId, bytes memory data) public virtual override {
      
        require(_isApprovedOrOwner(msg.sender, tokenId), "ERC721: Error: Your are not the owner or you dont have permission");
        _safeTransfer(from, to, tokenId, data);
    }


    // Transfiere un token de manera segura
    function _safeTransfer(address _from, address _to, uint256 _tokenId, bytes memory _data) internal virtual {
        _transfer(_from, _to, _tokenId);
        require(_checkOnERC721Received(_from, _to, _tokenId, _data), "ERC721: Error: transfer to non ERC721Receiver implementer");
    }


    // Transfiere un token de manera segura
    function transferFrom(address from, address to, uint256 tokenId) public virtual override {
        require(_isApprovedOrOwner(msg.sender, tokenId), "ERC721: Error: Your are not the owner or you dont have permission");
        _transfer(from, to, tokenId);
    }

    // Verifica si el spender es el dueño del token o tiene permiso para transferirlo
    function _isApprovedOrOwner(address _spender, uint256 _tokenId) internal view virtual returns (bool) {
        require(_exists(_tokenId), "ERC721: Error: Token does not exist");
        address owner = ownerOf(_tokenId);
        return _spender == owner || getApproved(_tokenId) == _spender || isApprovedForAll(owner, _spender);
    }

    // Transfiere un token de manera segura
    function _transfer(address _from, address _to, uint256 _tokenId) internal virtual {
        require(ownerOf(_tokenId) == _from, "ERC721: Error: Tocken ID does not exist");
        require(_to != address(0), "ERC721: Error: The destination address must be different from the zero address");
        _beforeTokenTransfer(_from, _to, _tokenId);
        _approve(address(0), _tokenId);
        _balances[_from] -= 1;
        _balances[_to] += 1;
        _owners[_tokenId] = _to;
        emit Transfer(_from, _to, _tokenId);
    }


    // Crea un nuevo token
     function _safeMint(address to, uint256 tokenId) public {
        _mint(to, tokenId);
        require(_checkOnERC721Received(address(0), to, tokenId, ""), "ERC721: Error: transfer to non ERC721Receiver implementer");
     }


    // Crea un nuevo token con datos adicionales
     function _safeMint(address to, uint256 tokenId, bytes memory data) public {
        _mint(to, tokenId);
        require(_checkOnERC721Received(address(0), to, tokenId, data), "ERC721: Error: transfer to non ERC721Receiver implementer");
     }


     // Crea un nuevo token internamente
     // Se encarga de registrar el nuevo token en el mapping de owners y balances
     // y emitir el evento de transferencia
     function _mint(address to, uint256 tokenId) internal virtual {
        require(to != address(0), "ERC721: Error: Mint to the zero address");
        require(!_exists(tokenId), "ERC721: Error: Token already exists");
        _beforeTokenTransfer(address(0), to, tokenId);
        _balances[to] += 1;
        _owners[tokenId] = to;
        emit Transfer(address(0), to, tokenId);
     }


     // Verifica si el receptor es un contrato y si es así, llama a la función onERC721Received del receptor
     // Si el receptor no es un contrato, devuelve true
     function _checkOnERC721Received(address from, address to, uint256 tokenId, bytes memory data)  private returns (bool) {
        if (isContract(to)) {
            try IERC721Receiver(to).onERC721Received(msg.sender, from, tokenId, data) returns (bytes4 response) {
                return response == IERC721Receiver.onERC721Received.selector;
            } catch(bytes memory reason) {
                if (reason.length == 0) {
                    revert("ERC721: Error: transfer to non ERC721Receiver implementer");
                } else {
                    assembly {
                        revert(add(32, reason), mload(reason))
                    }
                }
            }
        } else {
            return true;
        }
    }


    // Verifica si la cuenta es un contrato
    function isContract(address _account) private view returns (bool) {
        uint256 size;
        assembly {
            size := extcodesize(_account)
        }
        return (size > 0);
    }


    // Verifica si el token existe
    // Se encarga de verificar si el token existe en el mapping de owners
    function _exists(uint256 _tokenId) internal view  virtual returns (bool) { 
        return _owners[_tokenId] != address(0);
    }


    // Se ejecuta antes de transferir un token
    // Se encarga de ejecutar las funciones necesarias antes de transferir un token
    function _beforeTokenTransfer(address _from, address _to, uint256 _tokenId) internal virtual {
        // No se hace nada en esta implementación
    }
}