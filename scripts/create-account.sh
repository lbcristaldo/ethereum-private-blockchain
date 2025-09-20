#!bin/bash

echo "New accounts"
~/go-ethereum/build/bin/geth --datadir ./data account new

echo "List accounts"
~/go-ethereum/build/bin/geth --datadir ./data account list
