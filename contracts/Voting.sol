// SPDX-License-Identifier: MIT
pragma solidity ^0.8.19;

contract Voting {
    address public owner;
    uint public candidatesCount;
    uint public votersCount;

    struct Candidate {
        uint id;
        string name;
        uint voteCount;
    }

    struct Voter {
        bool registered;
        bool voted;
        uint votedCandidateId;
    }

    mapping(uint => Candidate) public candidates;
    mapping(address => Voter) public voters;

    event CandidateAdded(uint indexed id, string name);
    event VoterRegistered(address indexed voter);
    event Voted(address indexed voter, uint indexed candidateId);

    modifier onlyOwner() {
        require(msg.sender == owner, "Only owner");
        _;
    }

    constructor() {
        owner = msg.sender;
        candidatesCount = 0;
        votersCount = 0;
    }

    function addCandidate(string calldata _name) external onlyOwner {
        candidatesCount++;
        candidates[candidatesCount] = Candidate(candidatesCount, _name, 0);
        emit CandidateAdded(candidatesCount, _name);
    }

    function registerVoter(address _voter) external onlyOwner {
        require(!voters[_voter].registered, "Already registered");
        voters[_voter] = Voter(true, false, 0);
        votersCount++;
        emit VoterRegistered(_voter);
    }

    function vote(uint _candidateId) external {
        Voter storage sender = voters[msg.sender];
        require(sender.registered, "Not registered to vote");
        require(!sender.voted, "Already voted");
        require(_candidateId > 0 && _candidateId <= candidatesCount, "Invalid candidate");
        
        sender.voted = true;
        sender.votedCandidateId = _candidateId;
        candidates[_candidateId].voteCount++;
        
        emit Voted(msg.sender, _candidateId);
    }

    function getCandidate(uint _id) external view returns (uint id, string memory name, uint voteCount) {
        require(_id > 0 && _id <= candidatesCount, "Invalid id");
        Candidate storage c = candidates[_id];
        return (c.id, c.name, c.voteCount);
    }

    function getWinners() external view returns (uint[] memory) {
        uint highest = 0;
        for (uint i = 1; i <= candidatesCount; i++) {
            if (candidates[i].voteCount > highest) {
                highest = candidates[i].voteCount;
            }
        }

        uint winnersCount = 0;
        for (uint i = 1; i <= candidatesCount; i++) {
            if (candidates[i].voteCount == highest) {
                winnersCount++;
            }
        }

        uint[] memory winners = new uint[](winnersCount);
        uint idx = 0;
        for (uint i = 1; i <= candidatesCount; i++) {
            if (candidates[i].voteCount == highest) {
                winners[idx] = candidates[i].id;
                idx++;
            }
        }
        return winners;
    }

    function isRegistered(address _addr) external view returns (bool) {
        return voters[_addr].registered;
    }
}
