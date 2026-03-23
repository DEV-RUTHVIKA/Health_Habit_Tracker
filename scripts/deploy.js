const { ethers } = require("hardhat");

async function main() {
    const HabitTracker = await ethers.getContractFactory("HabitTracker");
    const habitTracker = await HabitTracker.deploy();

    // ✅ FIX for ethers v6
    await habitTracker.waitForDeployment();

    console.log("HabitTracker deployed to:", await habitTracker.getAddress());
}

main()
    .then(() => process.exit(0))
    .catch((error) => {
        console.error(error);
        process.exit(1);
    });