require("@nomiclabs/hardhat-ethers");
require("dotenv").config();

/** @type import('hardhat/config').HardhatUserConfig */
module.exports = {
  solidity: {
    version: "0.8.20",
    settings: {
      optimizer: {
        enabled: true,
        runs: 200
      }
    }
  },
  paths: {
    sources: "./contracts",
    tests: "./test",
    cache: "./cache",
    artifacts: "./artifacts"
  },
  networks: {
    tipschain: {
      url: "https://rpc.tipschain.org",
      chainId: 19251925,
      accounts: process.env.TIPSCHAIN_PRIVATE_KEY ? [process.env.TIPSCHAIN_PRIVATE_KEY] : [],
      gasPrice: 20000000000 // 20 gwei
    }
  },
  etherscan: {
    apiKey: {
      tipschain: process.env.TIPSCHAIN_API_KEY || ""
    },
    customChains: [
      {
        network: "tipschain",
        chainId: 19251925,
        urls: {
          apiURL: "https://api.tipschain.org/api",
          browserURL: "https://explorer.tipschain.org"
        }
      }
    ]
  }
};
