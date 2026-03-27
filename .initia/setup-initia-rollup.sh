#!/bin/bash

set -e

echo "========================================"
echo "Insightly Rollup Setup for WSL2"
echo "========================================"

# Variables
CHAIN_ID=insightly-1
NODE_MONIKER=insightly-validator-1
INITIA_HOME=~/.insightly
INITIA_VERSION=v1.4.0

# Step 1: Install dependencies
echo ""
echo "Step 1: Installing system dependencies..."
sudo apt update
sudo apt install -y curl wget git build-essential

# Step 2: Install Go
echo ""
echo "Step 2: Installing Go..."
cd ~
if [ ! -d "/usr/local/go" ]; then
  echo "Downloading Go..."
  wget -q https://go.dev/dl/go1.21.0.linux-amd64.tar.gz
  sudo rm -rf /usr/local/go
  sudo tar -C /usr/local -xzf go1.21.0.linux-amd64.tar.gz
  echo 'export PATH=$PATH:/usr/local/go/bin' >> ~/.bashrc
  source ~/.bashrc
  echo "Go installed successfully"
else
  echo "Go already installed"
fi
go version

# Step 3: Install Initia CLI
echo ""
echo "Step 3: Installing Initia CLI..."
mkdir -p ~/initia-download
cd ~/initia-download
echo "Downloading Initia CLI v${INITIA_VERSION}..."
wget -q https://github.com/initia-labs/initia/releases/download/$INITIA_VERSION/initia_${INITIA_VERSION}_Linux_x86_64.tar.gz
tar -xzf initia_${INITIA_VERSION}_Linux_x86_64.tar.gz
sudo mv initiad /usr/local/bin/
sudo chmod +x /usr/local/bin/initiad
echo "Initia CLI installed:"
initiad version

# Step 4: Initialize chain
echo ""
echo "Step 4: Initializing Initia chain: $CHAIN_ID..."
initiad init $NODE_MONIKER --chain-id=$CHAIN_ID --home=$INITIA_HOME --overwrite
echo "Chain initialized at: $INITIA_HOME"

# Step 5: Generate validator key
echo ""
echo "Step 5: Generating validator key..."
initiad keys add validator --home=$INITIA_HOME --keyring-backend test
VALIDATOR_ADDR=$(initiad keys show validator -a --home=$INITIA_HOME --keyring-backend test)
echo "✓ Validator key generated"
echo "Validator Address: $VALIDATOR_ADDR"

# Step 6: Update genesis
echo ""
echo "Step 6: Updating genesis configuration..."
initiad add-genesis-account $VALIDATOR_ADDR 1000000stake --home=$INITIA_HOME
echo "✓ Validator account added to genesis"

initiad gentx validator 100000stake \
  --chain-id=$CHAIN_ID \
  --home=$INITIA_HOME \
  --keyring-backend test
echo "✓ Genesis transaction created"

initiad collect-gentxs --home=$INITIA_HOME
echo "✓ Genesis transactions collected"

if initiad validate-genesis --home=$INITIA_HOME; then
  echo "✓ Genesis validation passed"
else
  echo "✗ Genesis validation failed!"
  exit 1
fi

# Step 7: Display configuration
echo ""
echo "========================================"
echo "✓ Setup Complete!"
echo "========================================"
echo ""
echo "Chain ID:          $CHAIN_ID"
echo "Node Moniker:      $NODE_MONIKER"
echo "Home Directory:    $INITIA_HOME"
echo "Validator Address: $VALIDATOR_ADDR"
echo ""
echo "Next steps:"
echo ""
echo "1. Start your node:"
echo "   initiad start --home=$INITIA_HOME"
echo ""
echo "2. In another WSL2 terminal, check node status:"
echo "   curl http://localhost:26657/status"
echo ""
echo "3. Query your node:"
echo "   initiad query block --height 1 --node=http://localhost:26657"
echo ""
echo "========================================"
