// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract isCreator {
    address public owner;
    constructor() {
        owner = msg.sender;
    }
    function CheckCreator() public view returns (bool) {
        return msg.sender == owner;
    }
}