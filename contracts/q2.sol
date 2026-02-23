// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract DepositWithdrawal {
    address public owner;

    constructor() {
        owner = msg.sender;
    }

    receive() external payable {}

    function deposit() external payable {}

    function withdraw(uint _amount) external {
        require(msg.sender == owner, "Only owner can withdraw");
        (bool success, )=owner.call{value: _amount}("");
        require(success, "Withdrawal failed");
    }

    function getBalance() external view returns (uint) {
        return address(this).balance;
    }
}