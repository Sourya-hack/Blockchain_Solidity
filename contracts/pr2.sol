// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract CountNumber {
    uint public count;

    

    function countCalls() public returns (uint) {
        count++;
        return count;
    }
}