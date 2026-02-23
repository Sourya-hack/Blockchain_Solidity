// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract SimpleWallet {
    address payable public owner;

    constructor() {
        owner = payable(msg.sender); // Cast address to address payable
    }

    // Function to receive Ether
    function deposit() public payable {
        // Ether is automatically added to the contract balance
    }

    // Function to check balance
    function getBalance() public view returns (uint256) {
        return address(this).balance;
    }
   
}