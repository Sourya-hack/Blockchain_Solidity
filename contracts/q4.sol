// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract Name {

    bool private locked;
    uint256 private balance;

    modifier nonReentrant() {
        require(!locked, "Reentrant call");
        locked = true;
        _;
        locked = false;
    }

    function withdraw(uint256 _amount) public nonReentrant {
        // ...
        locked = false; // Unlock the contract
        (bool success, ) = msg.sender.call{value: _amount}("");
        require(success, "Transfer failed");
        locked = true; // Lock the contract again
        // ...
    }

    function deposit() public payable nonReentrant {
        locked = false; // Unlock the contract
        balance += msg.value;
        locked = true; // Lock the contract again
    }

    function getBalance() public view returns (uint256) {
        return balance;
    }
}