# 💰 FundMe — Decentralized Crowdfunding Smart Contract

<div align="center">

<img src="https://readme-typing-svg.herokuapp.com?font=Fira+Code&size=25&pause=1000&color=36BCF7&center=true&vCenter=true&width=600&lines=Decentralized+FundMe+Smart+Contract;Built+with+Solidity+%26+Foundry;Powered+by+Chainlink+Price+Feeds" alt="Animated typing banner" />

<br/>

![Solidity](https://img.shields.io/badge/Solidity-0.8.24-blue)
![Foundry](https://img.shields.io/badge/Framework-Foundry-orange)
![Chainlink](https://img.shields.io/badge/Oracle-Chainlink-375BD2)
![Network](https://img.shields.io/badge/Network-Anvil%20Local-purple)
![License](https://img.shields.io/badge/License-MIT-green)

</div>

## 📌 About The Project

FundMe is a decentralized crowdfunding smart contract built using **Solidity and Foundry**.

It allows users to send ETH to a smart contract while enforcing a minimum funding requirement of **$5 USD**. The contract uses **Chainlink Price Feeds** to convert ETH values into USD and verify whether a contribution meets the minimum requirement.

The contract also provides secure, owner-restricted withdrawals and supports multiple funding rounds.

## ⚙️ Technologies Used

| Technology | Purpose |
|---|---|
| Solidity | Smart contract programming language |
| Foundry | Development, compilation and testing framework |
| Forge | Build and test smart contracts |
| Anvil | Local Ethereum blockchain |
| Chainlink Price Feeds | ETH/USD price conversion |
| Chainlink AggregatorV3Interface | Reading oracle price data |
| forge-std | Foundry testing utilities |
| Git & GitHub | Version control and project hosting |

## ✨ Features

- **ETH Funding:** Users can send ETH to the contract.
- **Minimum USD Requirement:** Every contribution must meet the $5 USD minimum.
- **Chainlink Price Feeds:** Fetches the ETH/USD price to calculate contribution value.
- **Multiple Funders:** Supports contributions from multiple addresses.
- **Funding Records:** Tracks individual contributions by funding round.
- **Owner-Only Withdrawals:** Only the contract owner can withdraw collected ETH.
- **Funding Round Management:** Starts a new round after a successful withdrawal.
- **Stale Price Protection:** Rejects outdated oracle price data.
- **Input Validation:** Rejects zero-value and below-minimum contributions.

## 🔄 How The Smart Contract Works

1. The user calls `fund()` and sends ETH.
2. The contract retrieves the current ETH/USD price from Chainlink.
3. It calculates the USD value of the submitted ETH.
4. If the value is at least $5, the contribution is accepted.
5. The contract records the user's contribution in the current funding round.
6. The owner can call `withdraw()` to withdraw the collected ETH.
7. The contract advances to the next funding round and resets current-round funding records.

## 🧪 Testing

The project includes automated Foundry tests covering:

- Minimum funding requirement.
- Multiple funders.
- Rejection of below-minimum contributions.
- Chainlink price feed integration.
- Stale price rejection.
- Owner-only withdrawal.
- Successful owner withdrawal.
- New funding round after withdrawal.

**Test Results:** 8 tests passed, 0 failed.

## 📁 Project Structure

```text
Fund-Me/
├── .github/
│   └── workflows/
│       └── test.yml
├── lib/
│   ├── chainlink-brownie-contracts/
│   └── forge-std/
├── script/
│   └── FundMe.s.sol
├── src/
│   └── FundMe.sol
├── test/
│   └── FundMeTest.t.sol
├── .gitignore
├── foundry.toml
└── README.md
```

## 🚀 Getting Started

### 1. Clone the Repository

```bash
git clone https://github.com/SharjeelAhmed25/Fund-Me-Contract.git
cd Fund-Me-Contract
```

### 2. Build the Project

```bash
forge build
```

### 3. Run Tests

```bash
forge test -vv
```

### 4. Format Solidity Code

```bash
forge fmt
```

## 🔐 Security Considerations

- Funding is validated against the Chainlink ETH/USD price.
- Outdated oracle data is rejected.
- Withdrawal access is restricted to the owner.
- Failed ETH transfers are handled with a revert.
- This project is intended for learning and testing. It has not undergone an independent professional security audit.

## 🎯 Project Goal

The goal of this project is to understand practical smart contract development, decentralized funding, Chainlink oracle integration, Foundry testing, and secure ETH transaction handling.

## 👨‍💻 Author

**Sharjeel Ahmed**

- GitHub: [@SharjeelAhmed25](https://github.com/SharjeelAhmed25)

---

<div align="center">

**⭐ If you find this project useful, consider giving it a star!**

Made with ❤️ using Solidity and Foundry.

</div>
