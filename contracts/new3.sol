// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract OnlyOwner {

    address public owner;
    uint public data;

    constructor() {
        owner = msg.sender;
    }

    function setData(uint _data) public {
        require(msg.sender == owner, "Not owner");
        data = _data;
    }
}