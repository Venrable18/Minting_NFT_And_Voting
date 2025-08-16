// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.8.28;

import "../interface/IERC7432.sol";

import{DAONFT} from "./DAONFT.sol";


contract DAOcontract is IERC7432 {

error.Only_Admin_Can_Update();


  struct Proposal {
    string title;
    string description;
    uint256 numOfVote;
    uint256 startTime;
    uint deadLine;
    Status status;
  }

  //Enum for status Proposal
  enum {
    ACTIVE,
    EXPIRED,
    PASSED,
    REJECTED
  }


  Role[] roles;
  Proposal[] proposals;


  // Initialize a contract type variable
  DOANFT daoNFT;

  //Mapping to keep tract of who has voted
  mapping(address => mapping(uint256 => bool)) hasVoted;


  //mapping to keep tract of user role
  mapping(address => Role) userRole;

  //ID to tract NFT iDs
  uint256 private _nextTokenId;


  //Intializing contract on deployment

  constructor() {
      DAONFT _daonft = new DAONFT();
      daoNFT = _daonft;

      userRole[msg.sender] = Role(keccak256("ADMIN"), address(_daonft), _nextTokenId, msg.sender);
      daoNFT.safeMint(msg.sender, _nextTokenId);
      _nextTokenId;
  }


  // A function to update Proposal title and description
  function update_proposal(uint256 _index, string memory _title, string memory _description) external {
      if(userRole[msg.sender].roleId == keccak256("ADMIN")) revert Only_Admin_Can_Update();

     proposals[_index].title = _title;
     proposals[_index].description = _description;
      
  }


  //Get all Proposals
  function get_proposals() external view returns (proposal[] memory) { 
    return proposals
  }

  //Get a proposal 
  function get_proposal(uint256 _index) external view returns (proposal memory) {
    require(_index < proposals.length, "Index does not exist");
    return proposals[_index];
  }


  //Create a proposal;
  function create_proposal(string memory _title, string memory _description, uint _deadline) external {
    uint deadline_ = block.timestamp + (_deadline * 1);
    require(userRole[msg.sender].roleId == keccak256("ADMIN"), "Only Admin can create Proposals");
    Proposal memory proposal_ = Proposal(_title, _description, 0, block.timestamp, deadline_, Status.ACTIVE);
    proposals.push(proposal_);
  }

}
