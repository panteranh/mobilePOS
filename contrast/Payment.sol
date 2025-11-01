// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract Payment {
    address public owner;

    event PaymentReceived(address from, uint amount, string message);

    constructor() {
        owner = msg.sender;
    }

    function pay(string memory message) external payable {
        require(msg.value > 0, "Must send some CELO");
        emit PaymentReceived(msg.sender, msg.value, message);
    }

    function withdraw() external {
        require(msg.sender == owner, "Only owner can withdraw");
        payable(owner).transfer(address(this).balance);
    }
}
