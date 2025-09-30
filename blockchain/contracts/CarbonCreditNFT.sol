// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import "@openzeppelin/contracts/token/ERC721/ERC721.sol";
import "@openzeppelin/contracts/access/Ownable.sol";

contract CarbonCreditNFT is ERC721, Ownable {
    enum ProjectType { SOLAR, WIND, AFFORESTATION, HYDRO, BIOMASS }
    
    struct CarbonCredit {
        uint256 kgCO2;
        ProjectType projectType;
        string location;
        string projectName;
        uint256 dateIssued;
        string verificationId;
        bool forSale;
        uint256 price;
    }
    
    mapping(uint256 => CarbonCredit) public creditDetails;
    uint256 private _tokenIdCounter;
    uint256 public constant ROYALTY_PERCENT = 200; // 2%
    
    event CreditMinted(uint256 tokenId, address to, uint256 kgCO2, ProjectType projectType);
    event CreditSold(uint256 tokenId, address from, address to, uint256 price);
    
    constructor() ERC721("CarbonCredit", "CCO2") Ownable(msg.sender) {}
    
    function mintCredit(
        address to,
        uint256 kgCO2,
        ProjectType projectType,
        string memory location,
        string memory projectName,
        string memory verificationId
    ) public onlyOwner {
        _tokenIdCounter++;
        _mint(to, _tokenIdCounter);
        
        creditDetails[_tokenIdCounter] = CarbonCredit(
            kgCO2,
            projectType,
            location,
            projectName,
            block.timestamp,
            verificationId,
            false,
            0
        );
        
        emit CreditMinted(_tokenIdCounter, to, kgCO2, projectType);
    }
    
    function listForSale(uint256 tokenId, uint256 price) public {
        require(ownerOf(tokenId) == msg.sender, "Not owner");
        creditDetails[tokenId].forSale = true;
        creditDetails[tokenId].price = price;
    }
    
    function buyCredit(uint256 tokenId) public payable {
        require(creditDetails[tokenId].forSale, "Not for sale");
        require(msg.value >= creditDetails[tokenId].price, "Insufficient payment");
        
        address seller = ownerOf(tokenId);
        uint256 royalty = (msg.value * ROYALTY_PERCENT) / 10000;
        uint256 sellerAmount = msg.value - royalty;
        
        _transfer(seller, msg.sender, tokenId);
        payable(seller).transfer(sellerAmount);
        payable(owner()).transfer(royalty);
        
        creditDetails[tokenId].forSale = false;
        emit CreditSold(tokenId, seller, msg.sender, msg.value);
    }
    
    function getCreditsByOwner(address owner) public view returns (uint256[] memory) {
        uint256 balance = balanceOf(owner);
        uint256[] memory tokens = new uint256[](balance);
        uint256 counter = 0;
        
        for (uint256 i = 1; i <= _tokenIdCounter; i++) {
            if (_ownerOf(i) == owner) {
                tokens[counter] = i;
                counter++;
            }
        }
        return tokens;
    }
}
