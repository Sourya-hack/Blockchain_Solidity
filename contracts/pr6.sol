// SPDX-License-Identifier: MIT
pragma solidity >=0.7.0 <0.9.0;
contract ReverseArray {

    uint[] public numbers;

    function addNumber(uint _num) public {
        numbers.push(_num);
    }
    
    function reverseArray() public {
	    //reverse the elements of array numbers in-place
    }
}   
