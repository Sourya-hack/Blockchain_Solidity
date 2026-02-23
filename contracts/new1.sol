// SPDX-License-Identifier: MIT
pragma solidity ^0.8.12;

contract StringConcatExample {
    function concatenateStrings(string memory s1, string memory s2) public pure returns (string memory) {
        // Concatenates two strings
        return string.concat(s1, s2);
    }

    function concatenateMultiple() public pure returns (string memory) {
        // Concatenates multiple strings and literals
        return string.concat("Hello", " ", "World", "!");
    }
}
