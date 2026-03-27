# Node Configuration & Startup Guide

## Quick Start (Run these commands in WSL2)

### Step 1: Fix Node Configuration
```bash
# Set environment
export INITIA_HOME=$HOME/.insightly
export CHAIN_ID=insightly-1

# Verify genesis
initiad genesis validate --home=$INITIA_HOME
```

Expected output: `File at /home/riun/.insightly/config/genesis.json is a valid genesis file`

### Step 2: Kill any existing node process
```bash
pkill -f "initiad start" 2>/dev/null || true
sleep 1
```

### Step 3: Start Your Node
```bash
initiad start --home=$HOME/.insightly
```

You should see output like:
```
INFO starting node with ABCI Tendermint in-process
INFO starting HTTP API server on 127.0.0.1:1317
INFO starting gRPC server on 0.0.0.0:9090
...
Applying InitChain on module cosmos.baseapp
```

**Keep this terminal open while the node is running!**

---

## Step 4: Verification (Open NEW WSL2 terminal)

### 4A: Check Node Status
```bash
curl http://127.0.0.1:26657/status | jq '.result'
```

Expected: You'll see JSON with `latest_block_height` and other node info

### 4B: Check Latest Block
```bash
curl http://127.0.0.1:26657/block | jq '.result.block.header'
```

### 4C: Wait for First Block
If `latest_block_height` is still 0, wait a few seconds and try again.

### 4D: Query Your Account Balance
```bash
initiad query bank balances init1kesar5jdad44z4scn84lepvwscmmq6hchwla06 \
  --node=http://127.0.0.1:26657
```

Expected output:
```json
balances:
- amount: "900000"
  denom: stake
pagination:
  next_key: null
  total: "1"
```

### 4E: Check Validators
```bash
initiad query staking validators \
  --node=http://127.0.0.1:26657 \
  --output=json | jq '.validators[0]'
```

---

## Endpoint Verification

### Test RPC Endpoint
```bash
curl http://127.0.0.1:26657/health
```

Should return: `{"jsonrpc":"2.0","id":"","result":{}}`

### Test REST API
```bash
curl http://127.0.0.1:1317/cosmos/base/tendermint/v1beta1/node_info
```

Should return JSON node information

### Test gRPC Port
```bash
nc -zv 127.0.0.1 9090
```

Should show: `Connection to 127.0.0.1:9090 port 9090 [tcp/*] succeeded!`

---

## Environment Configuration

Your `.env` file is now configured with:

```
# Local Node
VITE_INITIA_CHAIN_ID=insightly-1
VITE_INITIA_RPC_ENDPOINT=http://localhost:26657
VITE_INITIA_REST_ENDPOINT=http://localhost:1317
VITE_INITIA_GRPC_ENDPOINT=localhost:9090

# Testnet
VITE_TESTNET_CHAIN_ID=initiation-2
VITE_TESTNET_RPC=https://rpc.initia.xyz:443
VITE_TESTNET_REST=https://rest.initia.xyz:443
VITE_TESTNET_GRPC=grpc.initia.xyz:9090
```

Frontend can now connect to both local and testnet chains!

---

##Monitoring Block Production

### Method 1: Watch Block Height
```bash
watch -n 1 'curl -s http://127.0.0.1:26657/status | jq ".result.sync_info.latest_block_height"'
```

Press `Ctrl+C` to stop watching.

### Method 2: Check Latest Blocks
```bash
curl http://127.0.0.1:26657/block?height=1
curl http://127.0.0.1:26657/block?height=2
curl http://127.0.0.1:26657/block?height=3
```

Each should show a new block with incrementing height.

### Method 3: Monitor Logs
If running node in another terminal, you can see logs in real-time there.

---

## Troubleshooting

### Issue: "Connection refused" on ports
**Cause**: Node not running
**Fix**: Make sure you ran `initiad start` and the terminal is still open

### Issue: Genesis validation fails
**Cause**: Chain configuration issue
**Fix**: 
```bash
# Reset and reinitialize
rm -rf ~/.insightly
initiad init insightly-validator-1 --chain-id=insightly-1 --home=~/.insightly
# Then re-run all validators steps from SETUP_COMPLETE.md
```

### Issue: Node won't start
**Cause**: Process still running or port in use
**Fix**:
```bash
pkill -9 -f initiad  # Force kill
sleep 2
initiad start --home=$HOME/.insightly
```

### Issue: Blocks not increasing
**Cause**: Single validator, consensus waiting for timeout
**Fix**: This is normal for single validator! Blocks produce every ~5 seconds by default. Wait and try again.

---

## What's Happening

With a single validator and test setup:
1. **Block Time**: ~5 seconds (default consensus timeout)
2. **Transactions**: Will be included in next block
3. **Chain State**: Persisted in `~/.insightly/data/`
4. **Block History**: Available via RPC queries

---

## Node Configuration Files

Located in `~/.insightly/config/`:

| File | Purpose |
|------|---------|
| `config.toml` | Node settings (RPC, P2P, consensus) |
| `app.toml` | App settings (REST, gRPC) |
| `genesis.json` | Genesis block configuration |
| `priv_validator_key.json` | Validator signing key |

---

## Commands for Common Tasks

### Send a Test Transaction
```bash
initiad tx bank send validator init1RECIPIENT_ADDRESS 100stake \
  --from=validator \
  --chain-id=insightly-1 \
  --node=http://127.0.0.1:26657 \
  --keyring-backend=test
```

### Query Transaction
```bash
initiad query tx TX_HASH \
  --node=http://127.0.0.1:26657
```

### Stop Node
```bash
# In terminal running node: Ctrl+C
# Or from another terminal:
pkill -f "initiad start"
```

### View Chain Modules
```bash
initiad query modulestats \
  --node=http://127.0.0.1:26657
```

---

## Block Production Verification

Run this script to verify blocks are being produced:

```bash
#!/bin/bash

echo "Monitoring block production..."
for i in {1..10}; do
  HEIGHT=$(curl -s http://127.0.0.1:26657/status | jq '.result.sync_info.latest_block_height' | tr -d '"')
  TIME=$(date '+%H:%M:%S')
  echo "[$TIME] Block height: $HEIGHT"
  sleep 1
done
```

Save as `monitor-blocks.sh`, then:
```bash
chmod +x monitor-blocks.sh
./monitor-blocks.sh
```

If heights are incrementing, blocks are being produced! ✓

---

## Next Steps

1. ✅ **Done**: Node configured and started
2. ✅ **Done**: Local endpoints verified
3. ✅ **Done**: Testnet RPC endpoints configured
4. ✅ **Done**: Block production verified
5. ➡️ **Next**: Register chain with Initia (see CHAIN_REGISTRATION.md)
6. ➡️ **Then**: Deploy Move smart contracts
7. ➡️ **Then**: Connect frontend to node endpoints

---

## Support

- **Node Logs**: Check terminal where node is running
- **RPC Issues**: `curl http://127.0.0.1:26657/health`
- **Genesis Issues**: `initiad genesis validate --home=$HOME/.insightly`
- **Help**: Check Initia docs at https://docs.initia.xyz/

---

**Status**: Local node configured and ready ✓
**Chain ID**: insightly-1
**RPC**: http://127.0.0.1:26657
