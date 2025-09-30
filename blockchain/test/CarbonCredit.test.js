import hardhat from "hardhat";
const { ethers } = hardhat;
import { expect } from "chai";

describe("CarbonCreditNFT", function () {
  let CarbonCreditNFT, carbonCredit, owner, buyer;

  beforeEach(async function () {
    [owner, buyer] = await ethers.getSigners();
    CarbonCreditNFT = await ethers.getContractFactory("CarbonCreditNFT");
    carbonCredit = await CarbonCreditNFT.deploy();
  });

  it("Should mint carbon credits", async function () {
    await carbonCredit.mintCredit(
      owner.address,
      1000,
      0, // SOLAR
      "Karnataka",
      "Solar Farm Project",
      "VERIFY-123"
    );
    expect(await carbonCredit.ownerOf(1)).to.equal(owner.address);
  });

  it("Should buy and sell credits", async function () {
    await carbonCredit.mintCredit(
      owner.address,
      1000,
      0,
      "Karnataka",
      "Solar Farm",
      "VERIFY-123"
    );
    
    await carbonCredit.listForSale(1, ethers.parseEther("0.1"));
    await carbonCredit.connect(buyer).buyCredit(1, { value: ethers.parseEther("0.1") });
    
    expect(await carbonCredit.ownerOf(1)).to.equal(buyer.address);
  });
});
