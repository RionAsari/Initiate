#!/bin/bash

# Insightly Rollup - Quick Start Node Script
# Run this in WSL2 to start your node and verify it's working

set -e

echo "=========================================="
echo "   Insightly Rollup - Node Quick Start"
echo "=========================================="
echo ""

INITIA_HOME=$HOME/.insightly
RPC_CHECK_URL="http://127.0.0.1:26657/status"

# Kill any existing node
echo "[1/4] Cleaning up existing processes..."
pkill -f "initiad start" 2>/dev/null || true
sleep 1
echo "✓ Ready to start fresh"

# Verify genesis
echo ""
echo "[2/4] Validating genesis configuration..."
if initiad genesis validate --home=$INITIA_HOME > /dev/null 2>&1; then
    echo "✓ Genesis is valid"
else
    echo "✗ Genesis validation failed"
    echo "Run: initiad genesis validate --home=$INITIA_HOME"
    exit 1
fi

# Start node
echo ""
echo "[3/4] Starting Initia node..."
echo "Chain ID: insightly-1"
echo "Home: $INITIA_HOME"
echo ""
echo "Starting... (this may take a moment)"
echo ""

# Start in background and capture PID
initiad start --home=$INITIA_HOME &
NODE_PID=$!
echo "✓ Node process started (PID: $NODE_PID)"

# Wait for node to be ready
echo ""
echo "[4/4] Waiting for node to respond..."
TIMEOUT=30
ELAPSED=0
while [ $ELAPSED -lt $TIMEOUT ]; do
    if curl -s $RPC_CHECK_URL > /dev/null 2>&1; then
        echo "✓ Node is responding!"
        break
    fi
    echo -n "."
    sleep 1
    ELAPSED=$((ELAPSED + 1))
done

if [ $ELAPSED -ge $TIMEOUT ]; then
    echo ""
    echo "⚠ Node did not respond after $TIMEOUT seconds"
    echo "Check node output above for errors"
    exit 1
fi

echo ""
echo "==========================================" 
echo "   ✓ Node is Running!"
echo "=========================================="
echo ""

# Show node info
echo "Node Information:"
STATUS=$(curl -s $RPC_CHECK_URL | jq '.result' 2>/dev/null)
echo "  Moniker: $(echo $STATUS | jq -r '.node_info.moniker // "N/A"')"
echo "  Node ID: $(echo $STATUS | jq -r '.node_info.id // "N/A"' | cut -c1-20)..."
echo "  Block Height: $(echo $STATUS | jq -r '.sync_info.latest_block_height // "N/A"')"
echo "  Catching Up: $(echo $STATUS | jq -r '.sync_info.catching_up // "N/A"')"
echo ""

echo "Available Endpoints:"
echo "  RPC:   http://127.0.0.1:26657        (Tendermint RPC)"
echo "  REST:  http://127.0.0.1:1317         (Cosmos REST API)"
echo "  gRPC:  127.0.0.1:9090               (gRPC service)"
echo ""

echo "Test Commands (in another WSL2 terminal):"
echo "  # Check status"
echo "  curl http://127.0.0.1:26657/status"
echo ""
echo "  # Monitor blocks"
echo "  watch -n 1 'curl -s http://127.0.0.1:26657/status | jq \".result.sync_info.latest_block_height\"'"
echo ""
echo "  # Query validator"
echo "  initiad query staking validators --node=http://127.0.0.1:26657"
echo ""
echo "  # Query your account"
echo "  initiad query bank balances init1kesar5jdad44z4scn84lepvwscmmq6hchwla06 --node=http://127.0.0.1:26657"
echo ""

echo "Node is running in foreground. Press Ctrl+C to stop."
echo ""
echo "For more information, see:"
echo "  - NODE_CONFIGURATION.md"
echo "  - NODE_SETUP_COMPLETE.md"  
echo "========================================"
echo ""

# Keep the script running with the node
wait
