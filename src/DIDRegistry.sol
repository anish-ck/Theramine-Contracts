// SPDX-License-Identifier: MIT
pragma solidity ^0.8.19;

import "@openzeppelin/contracts/access/Ownable.sol";

contract DIDRegistry is Ownable {
    constructor() Ownable(msg.sender) {}
    event DIDCreated(address indexed user, string did);

    mapping(address => string) public dids;
    mapping(string => address) public didOwners;

    // Register DID for msg.sender (user self-registration)
    function registerDID(string calldata did) external {
        require(bytes(dids[msg.sender]).length == 0, "DID already registered");
        require(didOwners[did] == address(0), "DID string already in use");
        dids[msg.sender] = did;
        didOwners[did] = msg.sender;
        emit DIDCreated(msg.sender, did);
    }

    // Register DID for any user (admin/owner only)
    function registerDIDFor(address user, string calldata did) external onlyOwner {
        require(bytes(dids[user]).length == 0, "DID already registered for user");
        require(didOwners[did] == address(0), "DID string already in use");
        dids[user] = did;
        didOwners[did] = user;
        emit DIDCreated(user, did);
    }

    function getDID(address user) external view returns (string memory) {
        return dids[user];
    }
}