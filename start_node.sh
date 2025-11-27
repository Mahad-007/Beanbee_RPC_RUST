#!/bin/bash

# Set the profile to maxperf as that seems to be the intended build profile
profile="maxperf"

# Archive node (no pruning) with HTTP and WebSocket RPC enabled
./target/${profile}/reth-bsc node \
  --chain bsc \
  --datadir ./data_dir \
  --http \
  --http.addr 0.0.0.0 \
  --http.port 8545 \
  --http.api eth,net,web3,txpool,debug \
  --ws \
  --ws.addr 0.0.0.0 \
  --ws.port 8546 \
  --ws.api eth,net,web3,txpool
