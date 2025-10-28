// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract PayableContract {
    address payable public owner;
    uint256 public balance;

    // Constructor to set the owner
    constructor() {
        owner = payable(msg.sender);
    }

    // Payable function to receive Ether
    function deposit() public payable {
        require(msg.value > 0, "Amount must be greater than 0");
        balance += msg.value;
    }

    // Function to withdraw funds - only owner can call
    function withdraw() public {
        require(msg.sender == owner, "Only owner can withdraw");
        uint256 amount = balance;
        balance = 0;
        (bool success, ) = owner.call{value: amount}("");
        require(success, "Transfer failed");
    }

    // Function to get contract balance
    function getBalance() public view returns (uint256) {
        return address(this).balance;
    }

    // Fallback function to receive Ether
    fallback() external payable {
        balance += msg.value;
    }

    // Receive function to handle direct Ether transfers
    receive() external payable {
        balance += msg.value;
    }
}