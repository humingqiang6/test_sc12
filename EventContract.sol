// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract EventContract {
    // 定义事件
    event ValueChanged(address indexed author, uint oldValue, uint newValue);
    event Transfer(address indexed from, address indexed to, uint value);
    event LogMessage(string message, uint timestamp);
    
    uint public value;
    
    constructor() {
        value = 0;
    }
    
    // 函数用于修改值并触发事件
    function setValue(uint _newValue) public {
        uint oldValue = value;
        value = _newValue;
        
        // 触发ValueChanged事件
        emit ValueChanged(msg.sender, oldValue, _newValue);
    }
    
    // 转账函数并触发事件
    function transfer(address _to, uint _value) public {
        require(_to != address(0), "Invalid address");
        
        // 触发Transfer事件
        emit Transfer(msg.sender, _to, _value);
    }
    
    // 记录消息函数并触发事件
    function logMessage(string memory _message) public {
        // 触发LogMessage事件
        emit LogMessage(_message, block.timestamp);
    }
}