#  Blockchain Voting System  
A Simple Decentralized Voting Application Using Ethereum Smart Contracts

---

##  Project Overview  
This project implements a **secure and transparent voting system** using **Ethereum blockchain**.  
The system ensures that:

- Each voter can register only once.  
- Each voter can vote only once.  
- All votes are stored on the blockchain and cannot be modified.  
- Anyone can view the candidates and the final results.  

The frontend is intentionally kept **simple** to focus on the blockchain functionality.

---

##  Smart Contract Features

### ✔ Add Candidates  
Only the **contract owner** can add candidates.

### ✔ Register Voters  
Only the **owner** can register allowed voters.

### ✔ Voting  
Registered voters can vote **once** only.

### ✔ Get Results  
Anyone can view:
- All candidates  
- Vote count  
- The winner(s)

---

##  Technologies Used

| Layer | Technology |
|-------|------------|
| Smart Contracts | Solidity (v0.8.19) |
| Development Framework | Truffle |
| Local Blockchain | Ganache |
| Frontend | HTML + JavaScript + Web3.js |
| Testing | Mocha / Chai (Truffle Test) |
| Package Manager | Node.js (npm) |

---

##  Project Structure

voting-system/

├─ contracts/

│  └─ Voting.sol

├─ migrations/

│  └─ 1_deploy_voting.js

├─ test/

│  └─ voting.test.js

├─ client/ (optional simple UI)

│  └─ index.html

│  └─ app.js

├─ truffle-config.js

├─ package.json

