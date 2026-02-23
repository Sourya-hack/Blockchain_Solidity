// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract UnitConstantsSum {
    uint constant UNIT_A = 10;
    uint constant UNIT_B = 20;

    function getSum() public pure returns (uint) {
        return UNIT_A + UNIT_B;
    }
}