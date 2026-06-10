// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract Tontine {

    address public owner;
    uint256 public contributionAmount;
    uint256 public currentRound;

    address[] public members;

    mapping(uint256 => mapping(address => bool)) public paid;

    constructor(uint256 _contributionAmount) {
        owner = msg.sender;
        contributionAmount = _contributionAmount;
        currentRound = 0;
    }

    function joinTontine() external {
        for(uint i = 0; i < members.length; i++) {
            require(members[i] != msg.sender, "Already member");
        }

        members.push(msg.sender);
    }

    function payContribution() external payable {

        require(msg.value == contributionAmount,
            "Incorrect contribution amount");

        require(!paid[currentRound][msg.sender],
            "Already paid");

        paid[currentRound][msg.sender] = true;
    }

    function distributeFunds() external {

        require(members.length > 0,
            "No members");

        address beneficiary =
            members[currentRound % members.length];

        payable(beneficiary)
            .transfer(address(this).balance);

        currentRound++;
    }

    function getMembers()
        external
        view
        returns(address[] memory)
    {
        return members;
    }

    function contractBalance()
        external
        view
        returns(uint256)
    {
        return address(this).balance;
    }
}