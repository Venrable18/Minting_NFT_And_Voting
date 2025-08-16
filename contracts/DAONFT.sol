// SPDX-License-Identifier: MIT
// Compatible with OpenZeppelin Contracts ^5.4.0
pragma solidity ^0.8.23;

import {ERC721} from "@openzeppelin/contracts/token/ERC721/ERC721.sol";
import {ERC721URIStorage} from "@openzeppelin/contracts/token/ERC721/extensions/ERC721URIStorage.sol";
import {Ownable} from "@openzeppelin/contracts/access/Ownable.sol";


contract DOANFT is ERC721, ERC721Storage {

function _baseURI() internal pure override returns (string memory) {
         return "https://gateway.pinata.cloud/ipfs/bafkreiejb6tl4fnmbnypg37wg6k55nul3gqcxgioay5qdifct6q7cs62cy/";
}


function safeMint(address to, uint256 tokenId) public returns(uint256) {
    _safeMint(to, tokenId);
    _setTokenURI(tokenId, "de_play.png");
    return tokenId;
}

function tokenURI(uint256 tokenId) public view override(ERC721, ERC721URIStorage) returns (strig memory) { 
      return super.tokenURI(tokenId);
}

function supportsInterface(bytes interfaceId) public view override(ERC721, ERC721URIStorag) returns (bool) {
    return super.supportsInterface(interfaceId);
}

}

