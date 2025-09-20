# Private Ethereum Blockchain (Learning Project)

![Geth Version](https://img.shields.io/badge/Geth-1.13.15-blue)
![Consensus](https://img.shields.io/badge/Consensus-Clique%20PoA-green)
![Status](https://img.shields.io/badge/Status-Learning%20Project-yellow)


1. Quick Start

Requirements

Go-Ethereum (geth) v1.13.x

Linux / macOS environment (tested on Ubuntu)

Git for version control


Project Structure

ethereum-private/
├── README.md
├── genesis.json
├── .gitignore
├── scripts/
│   ├── create-account.sh
│   ├── start-node.sh
│   └── init-blockchain.sh
├── docs/                # Optional: kept for extra notes
│   ├── troubleshooting-log.md
│   └── technical-decisions.md
└── data/                # Ignored by Git
    ├── geth/
    └── keystore/

Initialize Blockchain

cd ~/ethereum-private
./scripts/init-blockchain.sh
./scripts/create-account.sh
./scripts/start-node.sh



2. Scripts Included

scripts/init-blockchain.sh

#!/bin/bash
# Initialize blockchain from genesis.json

if [ -d "data" ]; then
    echo "Removing old blockchain data..."
    rm -rf data/
fi

mkdir -p data

echo "Initializing blockchain..."
~/go-ethereum/build/bin/geth --datadir ./data init genesis.json

echo "Blockchain initialized. Next step: ./scripts/create-account.sh"

scripts/create-account.sh

#!/bin/bash
# Create new accounts for the private blockchain

echo "Creating new account..."
~/go-ethereum/build/bin/geth --datadir ./data account new

echo "Available accounts:"
~/go-ethereum/build/bin/geth --datadir ./data account list

scripts/start-node.sh

#!/bin/bash
# Start private blockchain node

echo "Starting private blockchain node..."
~/go-ethereum/build/bin/geth \
  --datadir ./data \
  --networkid 12345 \
  --http \
  --http.api "eth,net,web3,admin" \
  --allow-insecure-unlock \
  console

Warning:  --allow-insecure-unlock is a security risk in untrusted or public environments. 



3. Troubleshooting (Common Issues)

Problem: flag provided but not defined: -miner.threads
Solution: Geth v1.13+ deprecated this flag. Removed from scripts.

Problem: personal namespace not recognized in console
Solution: As of v1.13+, personal is deprecated. Use geth account new instead of personal.newAccount.

Problem: Geth only supports PoS networks. Please transition legacy networks using Geth v1.13.x
Solution: Clique PoA still works, but genesis must be properly configured. For long-term use, migrate to PoS.

Problem: Authorized signer not mining despite eth.mining == true
Solution: Check with clique.getSigners() that the signer account matches the extraData in genesis.json. Ensure account is unlocked.

Problem: rawdb.freezerTableMeta error when restarting node
Solution: Usually caused by corrupted or outdated data. Delete data/ and re-run init-blockchain.sh.




4. Technical Decisions

Initial Choice: Clique PoA

Simple setup for testing.

Allows control over authorized signers.

Easy to verify consensus mechanics.


Migration Consideration: Proof of Stake

Geth v1.13+ fully transitioned to PoS.

PoA (Clique) still works for learning, but is legacy.

Long-term goal: migrate this repository to a PoS test network.


Lessons Learned

Deprecations matter: Some namespaces (like personal) and flags (miner.threads) were removed.

Version lock: It’s crucial to document which Geth version the blockchain was tested on.

Backup strategy: Keeping a snapshot of genesis.json and scripts is more valuable than storing raw data/.




5. Project Notes

Development Time: ~3 days of setup and debugging.

Main Challenges:

Understanding deprecations in Geth v1.13+.

Fixing account creation without personal.

Getting mining to work properly in PoA.


Next Steps:

Migrate this repo to PoS with correct terminalTotalDifficulty configuration.

Automate local multi-node setup with Docker.

Explore integration with smart contracts.




6. Git Workflow

# Initialize repo
git init

# Stage essential files
git add README.md genesis.json .gitignore scripts/

# Commit
git commit -m "feat: complete private blockchain infrastructure

- Clique PoA blockchain setup
- Custom genesis configuration
- Account management scripts
- Troubleshooting documentation
- Version-locked notes"

# Tag
git tag v1.0.0-clique-poa

# Prepare remote
git branch -M main
git remote add origin https://github.com/your-username/ethereum-private-blockchain
git push -u origin main
git push --tags



7. Checklist Before Push

[x] .gitignore excludes data/

[x] Scripts marked executable (chmod +x scripts/*.sh)

[x] README includes troubleshooting + decisions

[x] genesis.json contains no secrets

[x] Tested on Geth v1.13.15


✦ This repository started with Clique PoA for learning purposes.
Future versions will feature a fully functional Proof of Stake setup. 


