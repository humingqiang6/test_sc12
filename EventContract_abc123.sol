// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract EventContract {
    // 定义事件
    event ValueChanged(address indexed author, uint oldValue, uint newValue);
    event Transfer(address indexed from, address indexed to, uint value);
    event LogMessage(string message);

    uint public value;

    constructor(uint initialValue) {
        value = initialValue;
        emit ValueChanged(msg.sender, 0, initialValue);
    }

    // 修改值的函数，会触发事件
    function setValue(uint newValue) public {
        uint oldValue = value;
        value = newValue;
        emit ValueChanged(msg.sender, oldValue, newValue);
    }

    // 转账函数，会触发Transfer事件
    function transfer(address to, uint amount) public {
        require(to != address(0), "Invalid address");
        emit Transfer(msg.sender, to, amount);
        emit LogMessage("Transfer completed successfully");
    }

    // 仅触发日志事件的函数
    function logSomething(string memory message) public {
        emit LogMessage(message);
    }
}