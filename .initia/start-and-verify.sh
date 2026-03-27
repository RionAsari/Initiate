#!/bin/bash

set -e

echo "=========================================="
echo "Starting Initia Node & Verifying Setup"
echo "=========================================="

INITIA_HOME=$HOME/.insightly
CHAIN_ID=insightly-1
VALIDATOR_NAME=insightly-validator-1

# Step 1: Verify genesis
echo ""
echo "Step 1: Validating genesis..."
if initiad genesis validate --home=$INITIA_HOME; then
  echo "✓ Genesis is valid"
else
  echo "✗ Genesis validation failed"
  exit 1
fi

# Step 2: Start node in background
echo ""
echo "Step 2: Starting Initia node..."
echo "Home: $INITIA_HOME"
echo "Chain: $CHAIN_ID"
echo ""

# Clear old process if exists
pkill -f "initiad start" 2>/dev/null || true
sleep 1

# Start node
initiad start --home=$INITIA_HOME > /tmp/initiad.log 2>&1 &
NODE_PID=$!
echo "✓ Node started (PID: $NODE_PID)"
echo "Logs: /tmp/initiad.log"

# Step 3: Wait for node to start
echo ""
echo "Step 3: Waiting for node to start (up to 30 seconds)..."
for i in {1..30}; do
  if curl -s http://127.0.0.1:26657/status > /dev/null 2>&1; then
    echo "✓ Node is responding on RPC"
    break
  fi
  echo -n "."
  sleep 1
done

echo ""
echo ""

# Step 4: Check node status
echo "Step 4: Checking node status..."
echo ""

STATUS=$(curl -s http://127.0.0.1:26657/status | jq '.result' 2>/dev/null || echo "{}")

echo "Node Information:"
echo "  Moniker: $(echo $STATUS | jq -r '.node_info.moniker // "N/A"')"
echo "  Node ID: $(echo $STATUS | jq -r '.node_info.id // "N/A"')"
echo "  Latest Block Height: $(echo $STATUS | jq -r '.sync_info.latest_block_height // "N/A"')"
echo "  Latest Block Time: $(echo $STATUS | jq -r '.sync_info.latest_block_time // "N/A"')"
echo "  Catching Up: $(echo $STATUS | jq -r '.sync_info.catching_up // "N/A"')"

echo ""

# Step 5: Verify block production
echo "Step 5: Verifying block production..."
INITIAL_HEIGHT=$(echo $STATUS | jq -r '.sync_info.latest_block_height // 0')
echo "Initial block height: $INITIAL_HEIGHT"

sleep 5

STATUS2=$(curl -s http://127.0.0.1:26657/status | jq '.result')
FINAL_HEIGHT=$(echo $STATUS2 | jq -r '.sync_info.latest_block_height // 0')
echo "Final block height: $FINAL_HEIGHT"

if [ "$FINAL_HEIGHT" -gt "$INITIAL_HEIGHT" ]; then
  echo "✓ Block production verified! Blocks are being produced."
else
  echo "⚠ No new blocks yet. Wait a moment and check again."
fi

echo ""

# Step 6: Test endpoints
echo "Step 6: Testing endpoints..."
echo ""

echo "Testing RPC endpoint:"
if curl -s http://127.0.0.1:26657/health | jq . > /dev/null 2>&1; then
  echo "  ✓ RPC (http://127.0.0.1:26657) - Healthy"
else
  echo "  ✗ RPC unreachable"
fi

echo ""
echo "Testing REST API:"
if curl -s http://127.0.0.1:1317/cosmos/base/tendermint/v1beta1/node_info | jq . > /dev/null 2>&1; then
  echo "  ✓ REST API (http://127.0.0.1:1317) - Healthy"
else
  echo "  ✗ REST API unreachable"
fi

echo ""
echo "Testing gRPC:"
if timeout 2 nc -zv 127.0.0.1 9090 > /dev/null 2>&1; then
  echo "  ✓ gRPC (127.0.0.1:9090) - Listening"
else
  echo "  ✗ gRPC not responding"
fi

echo ""
echo "=========================================="
echo "✓ Node Configuration Complete!"
echo "=========================================="
echo ""
echo "Available Endpoints:"
echo "  RPC:   http://127.0.0.1:26657"
echo "  REST:  http://127.0.0.1:1317"  
echo "  gRPC:  127.0.0.1:9090"
echo ""
echo "Useful Commands:"
echo "  Check status: curl http://127.0.0.1:26657/status"
echo "  Check block:  curl http://127.0.0.1:26657/block"
echo "  Query chain:  initiad query staking validators --node=http://127.0.0.1:26657"
echo "  View logs:    tail -f /tmp/initiad.log"
echo "  Kill node:    pkill -f 'initiad start' or kill $NODE_PID"
echo ""
echo "Node is running in background (PID: $NODE_PID)"
echo "=========================================="
