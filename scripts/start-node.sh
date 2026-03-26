#!/bin/bash 
# Initialize the node 
# still exist?
echo "Initializing node blockchain"
~/go-ethereum/build/bin/geth \
  --datadir ./data \
  --networkid 12345 \
  --http \
  --http.api "eth,net,web3,admin" \
  --allow-insecure-unlock \
  console

