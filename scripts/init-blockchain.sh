#!/bin/bash
#Script to initialize the new blockchain network

if [ -d "data" ]; then
   echo "Cleaning up previous data"
   rm -rf data/
fi

echo "Creating data directory"
mkdir -p data

echo "Initializing blockchain with genesis.json"
~/go-ethereum/build/bin/geth --datadir ./data init gnesis.json

echo "Blockchain initialized". Create account with: ./scripts/create-account.sh"
