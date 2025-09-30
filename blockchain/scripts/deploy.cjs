const hre = require("hardhat");

async function main() {
  console.log("Deploying CarbonCreditNFT...");
  
  const CarbonCreditNFT = await hre.ethers.getContractFactory("CarbonCreditNFT");
  const carbonCredit = await CarbonCreditNFT.deploy();

  await carbonCredit.waitForDeployment();
  const address = await carbonCredit.getAddress();

  console.log("✅ CarbonCreditNFT deployed to:", address);
  
  const deployer = await hre.ethers.provider.getSigner();
  console.log("📝 Deployed by:", await deployer.getAddress());
}

main().catch((error) => {
  console.error("❌ Deployment failed:", error);
  process.exitCode = 1;
});
