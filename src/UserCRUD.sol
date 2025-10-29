// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract UserCRUD {

    struct User {
        uint256 id;
        string name;
        uint256 age;
        bool isActive;
    }

    mapping(uint256 => User) public users;
    uint256 private nextId;

    event UserCreated(uint256 id, string name, uint256 age);
    event UserUpdated(uint256 id, string name, uint256 age);
    event UserDeleted(uint256 id);

    modifier onlyActiveUser(uint256 _id) {
        require(_id < nextId, "User not found");
        require(users[_id].isActive, "User not active");
        _;
    }
   // create user
   function createUser(string memory _name, uint256 _age) public {
    nextId++;
    users[nextId] = User(nextId, _name, _age, true);
    emit UserCreated(nextId, _name, _age);
   }
   
   // read user
   function readUser(uint256 _id) public view onlyActiveUser(_id) returns (User memory) {
    return users[_id];
   }
   
   // update user
   function updateUser(uint256 _id, string memory _name, uint256 _age) public onlyActiveUser(_id) {
        User storage user = users[_id];
        user.name = _name;
        user.age = _age;
        emit UserUpdated(_id, _name, _age);
   }
   
   // delete user
   function deleteUser(uint256 _id) public onlyActiveUser(_id) {
        users[_id].isActive = false;
        emit UserDeleted(_id);
   }

   // get all users
   /**
    * @dev Devuelve todos los usuarios activos.
    * Optimizado para: 
    *  - Empezar desde 1 y <= nextId para incluir el último usuario creado.
    *  - Evitar posibles problemas cuando nextId no corresponde a usuarios existentes.
    *  - Minimizar riesgos de acceso fuera de límites y mantener coherencia.
    */
   function getAllActiveUsers() public view returns (User[] memory) {
        uint256 totalUsers = nextId;
        uint256 count = 0;
        // Primera pasada: contar los usuarios activos
        for (uint256 i = 1; i <= totalUsers; i++) {
            if (users[i].isActive) {
                unchecked { count++; }
            }
        }
        // Si no hay usuarios activos retornamos un array vacío
        if (count == 0) {
            return new User[](0);
        }
        User[] memory activeUsers = new User[](count);
        uint256 index = 0;
        // Segunda pasada: llenar el array
        for (uint256 i = 1; i <= totalUsers; i++) {
            if (users[i].isActive) {
                activeUsers[index] = users[i];
                unchecked { index++; }
            }
        }
        return activeUsers;
   }
}   