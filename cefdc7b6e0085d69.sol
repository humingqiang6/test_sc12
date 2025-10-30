// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract BalanceMapping {
    // Mapping para almacenar el balance de cada dirección
    mapping(address => uint256) private balances;
    
    // Función para obtener el balance de una dirección
    function getBalance(address _user) public view returns (uint256) {
        return balances[_user];
    }
    
    // Función para establecer el balance de una dirección (solo para propósitos de ejemplo)
    function setBalance(address _user, uint256 _amount) public {
        balances[_user] = _amount;
    }
    
    // Función para incrementar el balance
    function addBalance(address _user, uint256 _amount) public {
        balances[_user] += _amount;
    }
    
    // Función para reducir el balance
    function subtractBalance(address _user, uint256 _amount) public {
        require(balances[_user] >= _amount, "Insufficient balance");
        balances[_user] -= _amount;
    }
}