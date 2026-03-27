# Insightly Technical Setup Guide

## Infrastructure Setup (S1-01 to S1-04)

This document outlines the complete infrastructure setup required for the Insightly MVP.

### S1-01: Initia Appchain/Rollup Setup

#### Objectives
- Set up Initia appchain development environment using Initia CLI
- Register rollup Chain ID
- Verify Chain ID visibility on Initia testnet explorer

#### Steps

1. **Install Initia CLI**
   ```bash
   # Download and install Initia binary
   curl -sSL https://github.com/initia-labs/initia/releases/download/v0.1.0/initia_linux_amd64 -o initiad
   chmod +x initiad
   sudo mv initiad /usr/local/bin/
   
   # Verify installation
   initiad version
   ```

2. **Initialize Rollup**
   ```bash
   # Set environment
   export CHAIN_ID=insightly-1
   export NODE_MONIKER=insightly-validator-1
   
   # Initialize chain
   initiad init $NODE_MONIKER --chain-id=$CHAIN_ID --home=~/.insightly
   ```

3. **Generate Validator Key**
   ```bash
   initiad keys add validator --home=~/.insightly --keyring-backend test
   ```

4. **Update Genesis**
   ```bash
   # Add validator to genesis
   initiad add-genesis-account $(initiad keys show validator -a --home=~/.insightly --keyring-backend test) 1000000stake \
     --home=~/.insightly
   
   initiad gentx validator 100000stake --chain-id=$CHAIN_ID \
     --home=~/.insightly --keyring-backend test
   
   initiad collect-gentxs --home=~/.insightly
   ```

5. **Register Chain ID**
   - Submit Chain ID to Initia testnet registry
   - Reference: `.initia/submission.json` contains Chain ID configuration

6. **Verify**
   ```bash
   # Check testnet explorer
   # https://testnet.explorer.initia.xyz/
   # Verify Chain ID appears: insightly-1
   ```

### S1-02: Local Initia Node & Testnet RPC Configuration

#### Objectives
- Configure local Initia node
- Set up testnet RPC endpoints
- Verify active block production

#### Steps

1. **Start Local Node**
   ```bash
   initiad start --home=~/.insightly
   ```

2. **Configure RPC Endpoints**
   
   Edit `.initia/config.toml`:
   ```toml
   [rpc]
   laddr = "tcp://127.0.0.1:26657"
   
   [api]
   enable = true
   address = "tcp://127.0.0.1:1317"
   
   [grpc]
   enable = true
   address = "0.0.0.0:9090"
   ```

3. **Connect to Testnet**
   ```bash
   # Update .env with testnet RPC
   VITE_TESTNET_RPC=https://rpc.testnet.initia.xyz:443
   VITE_TESTNET_REST=https://rest.testnet.initia.xyz:443
   VITE_TESTNET_GRPC=grpc.testnet.initia.xyz:9090
   ```

4. **Verify Block Production**
   ```bash
   # Check node status
   curl http://localhost:26657/status
   
   # Expected output includes:
   # "latest_block_height": "XXXXX" (increasing)
   # "latest_block_time": "2026-XX-XXT"
   ```

5. **Query Testnet Data**
   ```bash
   # Query testnet RPC
   initiad query bank total --node=https://rpc.testnet.initia.xyz:443
   ```

### S1-03: GitHub Repository Initialization

#### Objectives
- Initialize GitHub repository structure
- Set up folder hierarchy (/contracts, /frontend, /docs)
- Create and commit submission.json scaffold

#### Steps

1. **Create GitHub Repository**
   ```bash
   # Through GitHub UI or:
   gh repo create insightly-app --public --source=.
   ```

2. **Initialize Local Git**
   ```bash
   git init
   git add .
   git commit -m "Initial commit: Infrastructure setup S1-01 to S1-04"
   git branch -M main
   git remote add origin https://github.com/YOUR_ORG/insightly-app.git
   git push -u origin main
   ```

3. **Folder Structure** (already created)
   ```
   ├── .github/workflows/
   ├── .initia/
   │   └── submission.json
   ├── contracts/
   │   ├── sources/
   │   ├── Move.toml
   │   └── tests/
   ├── frontend/
   │   ├── src/
   │   └── package.json
   └── docs/
   ```

4. **Commit submission.json**
   ```bash
   git add .initia/submission.json
   git commit -m "Add hackathon submission metadata [S1-03]"
   git push
   ```

### S1-04: CI/CD Pipeline Configuration

#### Objectives
- Configure Move contract build pipeline
- Set up Playwright E2E tests
- Ensure CI passes on blank repo

#### Workflows Configured

1. **move-build.yml** - Smart Contract Pipeline
   - Triggers: Push to `main/develop`, PR on `main/develop`
   - Steps:
     - Install Move CLI
     - Build contracts
     - Run Move tests
     - Check formatting
   - Artifacts: Compiled Move build output

2. **frontend-test.yml** - Frontend Pipeline
   - Triggers: Same as above
   - Steps:
     - Install Node 18
     - npm install
     - Type check
     - Lint
     - Build
     - E2E tests
   - Artifacts: Test results

3. **playwright-test.yml** - E2E Test Pipeline
   - Standalone Playwright execution
   - Chrome, Firefox, Safari browsers
   - HTML report generation

#### Verification

```bash
# Trigger a workflow
git add .github/workflows/
git commit -m "Add CI/CD workflows [S1-04]"
git push

# Monitor: GitHub Actions tab -> View workflow runs
# Expected: All checks pass ✓
```

#### Local CI Validation

```bash
# Test Move build locally
cd contracts
move build

# Test frontend build locally
cd ../frontend
npm install
npm run build
npm run test
```

## Deployment Checklist

- [ ] S1-01: Chain ID `insightly-1` registered and visible on testnet explorer
- [ ] S1-02: Local node running, block height increasing, testnet RPC accessible
- [ ] S1-03: GitHub repo public, submission.json committed, all folders present
- [ ] S1-04: All CI/CD workflows passing, test artifacts generated

## Troubleshooting

### Node Connection Issues
```bash
# Verify node is running
curl http://localhost:26657/status

# Check firewall
sudo ufw allow 26657
```

### Move CLI Not Found
```bash
# Add to PATH
export PATH=$PATH:$HOME/.move/bin
```

### Workflow Failures
- Check GitHub Actions logs
- Run locally first: `move build`, `npm run test`
- Verify file paths in workflow YAML

## Next Steps

After completing S1-01 to S1-04:
1. **Phase 2**: Deploy smart contract modules
2. **Phase 3**: Frontend UI development
3. **Phase 4**: Integration testing and demo preparation

---
See [README.md](../README.md) for full project overview.
