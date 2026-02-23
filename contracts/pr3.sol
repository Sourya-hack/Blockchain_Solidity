// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract MaxNumber {

    function getMax(uint a, uint b) public pure returns (uint) {
        if (a > b) {
            return a;
        } else {
            return b;
        }
    }
}
