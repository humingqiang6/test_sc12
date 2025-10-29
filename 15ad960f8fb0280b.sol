// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract PayableContract {
    address payable public owner;
    
    constructor() {
        owner = payable(msg.sender);
    }
    
    function withdraw() public {
        require(msg.sender == owner, "Only owner can withdraw");
        owner.transfer(address(this).balance);
    }
    
    // Payable function that accepts Ether
    function deposit() public payable {
        // This function can receive Ether
        // The amount sent is available in msg.value
    }
    
    // Function to check contract balance
    function getBalance() public view returns (uint256) {
        return address(this).balance;
    }
}