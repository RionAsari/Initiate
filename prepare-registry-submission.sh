#!/bin/bash

set -e

echo "=========================================="
echo "Insightly Rollup - Initia Registry Submission Prep"
echo "=========================================="
echo ""

CHAIN_ID="insightly-1"
PROJECT_ROOT=$(pwd)
REGISTRY_PREP_DIR="$PROJECT_ROOT/.registry-prep"

# Step 1: Create preparation directory
echo "[1/5] Creating submission package..."
mkdir -p "$REGISTRY_PREP_DIR/rollups/$CHAIN_ID"
echo "✓ Directory created: $REGISTRY_PREP_DIR/rollups/$CHAIN_ID"

# Step 2: Copy/Create chain configuration
echo ""
echo "[2/5] Preparing chain configuration..."

# Chain metadata
cat > "$REGISTRY_PREP_DIR/rollups/$CHAIN_ID/chain.json" << 'EOF'
{
  "chain_id": "insightly-1",
  "chain_name": "Insightly",
  "pretty_name": "Insightly - Social Prediction Markets",
  "status": "testnet",
  "network_type": "testnet",
  "bech32_prefix": "init",
  "slip44": 4,
  "chain_type": "rollup",
  "description": "Insightly is a social-first prediction market platform built on Initia that enables friend groups and communities to create and participate in real-world prediction markets together with flexible risk levels.",
  "website": "https://insightly.social",
  "github_repository": "https://github.com/YOUR_ORG/insightly-app",
  "fees": {
    "fee_tokens": [
      {
        "denom": "stake",
        "fixed_min_gas_price": 0.1,
        "low_gas_price": 0.1,
        "avg_gas_price": 0.1,
        "high_gas_price": 0.1
      }
    ]
  },
  "key_images": [
    {
      "image_sync": {
        "chain_name": "initia",
        "base_denom": "init"
      }
    }
  ]
}
EOF
echo "✓ chain.json created"

# RPC and REST endpoints
cat > "$REGISTRY_PREP_DIR/rollups/$CHAIN_ID/assetlist.json" << 'EOF'
{
  "chain_id": "insightly-1",
  "assets": [
    {
      "description": "Staking coin for Insightly rollup",
      "denom_units": [
        {
          "denom": "stake",
          "exponent": 0
        }
      ],
      "base": "stake",
      "name": "Stake",
      "display": "stake",
      "symbol": "STAKE"
    }
  ]
}
EOF
echo "✓ assetlist.json created"

# Endpoints configuration
cat > "$REGISTRY_PREP_DIR/rollups/$CHAIN_ID/endpoints.json" << 'EOF'
{
  "rpc": [
    {
      "address": "http://localhost:26657",
      "provider": "local"
    }
  ],
  "rest": [
    {
      "address": "http://localhost:1317",
      "provider": "local"
    }
  ],
  "grpc": [
    {
      "address": "localhost:9090",
      "provider": "local"
    }
  ]
}
EOF
echo "✓ endpoints.json created"

# README for the rollup
cat > "$REGISTRY_PREP_DIR/rollups/$CHAIN_ID/README.md" << 'EOF'
# Insightly Rollup

## Overview
Insightly is a social-first prediction market platform built on Initia that enables friend groups and communities to create and participate in real-world prediction markets together with flexible risk levels.

## Chain Information
- **Chain ID**: insightly-1
- **Status**: Testnet
- **Type**: Rollup
- **Base Denom**: stake

## Features
- 🤝 Social Groups: Create private prediction markets for your friend groups
- 🎯 Flexible Risk: Choose between High Risk or DeFi Yield Only
- ⚡ Gasless Voting: Seamless YES/NO predictions
- 👤 Human Identity: Initia Usernames (.init)
- 📊 Real-time Yield: Live yield counter
- 🏆 Transparent Rewards: Automatic reward distribution

## Resources
- Website: https://insightly.social
- GitHub: https://github.com/YOUR_ORG/insightly-app
- Documentation: See project README

## Validator
- Moniker: insightly-validator-1
- Address: init1kesar5jdad44z4scn84lepvwscmmq6hchwla06

## Endpoints
- RPC: http://localhost:26657
- REST: http://localhost:1317
- gRPC: localhost:9090
EOF
echo "✓ README.md created"

# Copy submission.json
if [ -f ".initia/submission.json" ]; then
    cp .initia/submission.json "$REGISTRY_PREP_DIR/rollups/$CHAIN_ID/submission.json"
    echo "✓ submission.json copied"
else
    echo "⚠ submission.json not found, skipping"
fi

# Step 3: Create GitHub submission guide
echo ""
echo "[3/5] Creating GitHub submission guide..."

cat > "$REGISTRY_PREP_DIR/GITHUB_SUBMISSION_GUIDE.md" << 'EOF'
# GitHub Submission Guide for Insightly-1 Rollup

## Prerequisites
- GitHub account (if not already have one)
- Project pushed to GitHub

## Step 1: Verify Your GitHub Repository

Make sure your project is on GitHub and contains:
- ✅ `.initia/submission.json`
- ✅ All configuration files
- ✅ Complete documentation

If not yet pushed:
```bash
cd /path/to/insightly-app
git remote add origin https://github.com/YOUR_USERNAME/insightly-app
git branch -M main
git push -u origin main
```

## Step 2: Fork Initia Registry

1. Go to: https://github.com/initia-labs/initia-registry
2. Click **Fork** (top right)
3. Click **Create fork**
4. Clone your fork:

```bash
git clone https://github.com/YOUR_USERNAME/initia-registry.git
cd initia-registry
```

## Step 3: Add Your Chain Configuration

Copy the prepared files to the registry:

```bash
# From your insightly-app directory
cp -r .registry-prep/rollups/insightly-1 /path/to/initia-registry/rollups/

# Or manually:
cd /path/to/initia-registry
mkdir -p rollups/insightly-1
# Copy files from .registry-prep/rollups/insightly-1/
```

Files to copy:
- chain.json
- assetlist.json
- endpoints.json
- submission.json
- README.md

## Step 4: Verify Files Are in Correct Structure

Your fork should have:
```
initia-registry/
└── rollups/
    └── insightly-1/
        ├── chain.json
        ├── assetlist.json
        ├── endpoints.json
        ├── submission.json
        └── README.md
```

Check:
```bash
ls -la rollups/insightly-1/
```

## Step 5: Commit and Push

```bash
cd /path/to/initia-registry

git checkout -b add-insightly-1-rollup

git add rollups/insightly-1/

git commit -m "chore: Add insightly-1 rollup chain to registry

- Chain ID: insightly-1
- Type: Social Prediction Markets (DeFi)
- Status: Testnet
- Repository: https://github.com/YOUR_USERNAME/insightly-app
- Configuration: Chain metadata, endpoints, and assets included"

git push origin add-insightly-1-rollup
```

## Step 6: Create Pull Request

1. Go to: https://github.com/initia-labs/initia-registry
2. You should see a notification about your recent push
3. Click **"Compare & pull request"** or **Create pull request**
4. Base: `initia-labs:main` ← Into: `YOUR_USERNAME:add-insightly-1-rollup`
5. Fill PR description:

```markdown
## Rollup Registration: Insightly-1

### Overview
Insightly is a social-first prediction market platform built on Initia.

### Chain Details
- **Chain ID**: insightly-1
- **Project**: Insightly
- **Type**: Social Prediction Markets (DeFi)
- **Status**: Testnet
- **Repository**: https://github.com/YOUR_USERNAME/insightly-app

### Configuration Status
- [x] Genesis validated
- [x] Validator configured
- [x] RPC/REST/gRPC endpoints ready
- [x] Smart contracts prepared (Move)
- [x] Frontend ready for connection

### Features
- Social group prediction markets
- Flexible risk levels (High Risk / DeFi Yield Only)
- Gasless voting with InterwovenKit
- Initia username integration
- Automatic reward distribution

### Verification
- Testnet Status: Available
- Documentation: Complete
- Ready for integration
```

6. Click **Create pull request**

## Step 7: Wait for Review and Merge

- Initia validators will review your PR
- Expected timeline: 24-48 hours
- They may ask for changes or clarifications
- Once approved and merged, your chain will appear on the explorer in ~5-10 minutes

## Step 8: Verify on Explorer

After merge, check:
- https://scan.testnet.initia.xyz/insightly-1
- Your chain should be listed and indexed

## Troubleshooting

### PR Rejected - Configuration Issues
**Fix**: Review validation errors and update files according to feedback

### PR Marked as "Changes Requested"
**Fix**: Address comments and push updated commits

### Chain Not Appearing After Merge
**Fix**: Wait 5-10 minutes for explorer indexing, then refresh

### Files Not in Correct Location
**Fix**: Ensure structure matches:
```
rollups/
└── insightly-1/
    ├── chain.json
    ├── assetlist.json
    ├── endpoints.json
    └── submission.json
```

## Support

- **Initia Discord**: https://discord.gg/initia
- **Initia Registry Issues**: https://github.com/initia-labs/initia-registry/issues
- **Initia Docs**: https://docs.initia.xyz/

## Next Steps After Registration

1. ✓ Chain registered with Initia
2. → Deploy Move smart contracts
3. → Connect frontend to endpoints
4. → Test end-to-end workflows
5. → Prepare for mainnet (if applicable)

---

**Need Help?**
- PR Template: Copy from `GITHUB_SUBMISSION_GUIDE.md`
- Configuration Files: In `.registry-prep/rollups/insightly-1/`
- Chain Configuration Reference: `chain.json`
EOF

echo "✓ GITHUB_SUBMISSION_GUIDE.md created"

# Step 4: Create checklist
echo ""
echo "[4/5] Creating submission checklist..."

cat > "$REGISTRY_PREP_DIR/SUBMISSION_CHECKLIST.md" << 'EOF'
# Insightly-1 Registry Submission Checklist

## Pre-Submission
- [ ] GitHub account created
- [ ] Project pushed to GitHub (public repo)
- [ ] Repo URL: https://github.com/YOUR_USERNAME/insightly-app
- [ ] All configuration files present in project
- [ ] Documentation updated
- [ ] Team agrees on submission

## Files Prepared
- [ ] chain.json configured correctly
- [ ] assetlist.json with proper assets
- [ ] endpoints.json with RPC/REST/gRPC
- [ ] submission.json included
- [ ] README.md created

## GitHub Setup
- [ ] GitHub account active
- [ ] Can create forks
- [ ] Can create pull requests
- [ ] Understand git workflow

## Fork & Branch
- [ ] Forked initia-registry
- [ ] Can clone fork locally
- [ ] Created new branch: `add-insightly-1-rollup`
- [ ] No uncommitted changes

## Adding Files
- [ ] Created directory: `rollups/insightly-1/`
- [ ] Copied all configuration files
- [ ] Verified file structure
- [ ] No typos in chain ID

## Commit
- [ ] Added all files: `git add rollups/insightly-1/`
- [ ] Created descriptive commit message
- [ ] Commit appears in git log
- [ ] Ready to push

## Push & PR
- [ ] Pushed to fork: `git push origin add-insightly-1-rollup`
- [ ] Branch appears on GitHub fork
- [ ] Created pull request to initia-labs/main
- [ ] PR description filled out completely
- [ ] PR visible at: https://github.com/initia-labs/initia-registry/pulls

## PR Review
- [ ] PR submitted successfully
- [ ] Can view PR on Initia registry
- [ ] Awaiting Initia team review
- [ ] Monitoring for comments/changes

## Post-Merge
- [ ] PR approved and merged
- [ ] Merge commit appears in main branch
- [ ] Configuration indexed by explorer (5-10 min wait)
- [ ] Chain visible on testnet explorer
- [ ] Chain URL works: https://scan.testnet.initia.xyz/insightly-1

## Final Verification
- [ ] Chain appears on explorer
- [ ] Chain info displays correctly
- [ ] Validators section shows insightly-validator-1
- [ ] Chain metadata loads properly
- [ ] Documentation links work

**Total Time Estimate**: 30 minutes to submit, 24-48 hours for approval

---

**Status**: Ready to submit ✓
**Next**: Follow GITHUB_SUBMISSION_GUIDE.md
EOF

echo "✓ SUBMISSION_CHECKLIST.md created"

# Step 5: Create summary
echo ""
echo "[5/5] Creating summary..."

cat > "$REGISTRY_PREP_DIR/README.md" << 'EOF'
# Insightly-1 Rollup - Registry Submission Package

This directory contains everything needed to register your rollup with the Initia testnet registry.

## 📦 Package Contents

### Configuration Files
- **chain.json** - Chain metadata and configuration
- **assetlist.json** - Asset definitions
- **endpoints.json** - RPC/REST/gRPC endpoints
- **submission.json** - Project submission details
- **README.md** - Chain description

### Documentation
- **GITHUB_SUBMISSION_GUIDE.md** - Step-by-step submission instructions
- **SUBMISSION_CHECKLIST.md** - Pre-submission verification checklist

## 🚀 Quick Start

### 1. Review the Configuration
```bash
cat rollups/insightly-1/chain.json
```

### 2. Follow the GitHub Guide
```bash
cat GITHUB_SUBMISSION_GUIDE.md
```

### 3. Check the Checklist
```bash
cat SUBMISSION_CHECKLIST.md
```

## 📋 Steps to Register

1. **Prepare Files** ✓ Done (this package)
2. **Fork Registry** - Go to https://github.com/initia-labs/initia-registry
3. **Clone Your Fork** - `git clone ...`
4. **Copy Files** - Copy `rollups/insightly-1/` from here
5. **Commit Changes** - `git add rollups/insightly-1/`
6. **Push Branch** - `git push origin add-insightly-1-rollup`
7. **Create PR** - On GitHub
8. **Wait for Approval** - 24-48 hours typically
9. **Verify on Explorer** - https://scan.testnet.initia.xyz/insightly-1

## 📂 Directory Structure

```
.registry-prep/
├── rollups/
│   └── insightly-1/
│       ├── chain.json
│       ├── assetlist.json
│       ├── endpoints.json
│       ├── submission.json
│       └── README.md
├── GITHUB_SUBMISSION_GUIDE.md
├── SUBMISSION_CHECKLIST.md
└── README.md (this file)
```

## ✅ What's Included

- [x] Chain metadata
- [x] Asset definitions
- [x] Network endpoints
- [x] Project details
- [x] Complete documentation
- [x] Step-by-step guide
- [x] Submission checklist

## 🔍 Verification

Before submitting, verify:
```bash
# Check directory structure
ls -la rollups/insightly-1/

# Verify files exist
test -f rollups/insightly-1/chain.json && echo "✓ chain.json found"
test -f rollups/insightly-1/assetlist.json && echo "✓ assetlist.json found"
test -f rollups/insightly-1/endpoints.json && echo "✓ endpoints.json found"
test -f rollups/insightly-1/submission.json && echo "✓ submission.json found"

# Validate JSON
jq . rollups/insightly-1/chain.json > /dev/null && echo "✓ chain.json is valid"
```

## 📞 Support

- **Questions?** Check GITHUB_SUBMISSION_GUIDE.md
- **Stuck?** Review SUBMISSION_CHECKLIST.md
- **Issues?** Contact Initia on Discord: https://discord.gg/initia

## 🎯 Next Steps

1. Review all files in this package
2. Follow GITHUB_SUBMISSION_GUIDE.md
3. Submit PR to https://github.com/initia-labs/initia-registry
4. Wait for Initia team review and merge
5. Verify on testnet explorer

## ⏱️ Timeline

- **Preparation**: ~10 minutes (this package)
- **GitHub Setup**: ~5 minutes
- **Submission**: ~15 minutes
- **Review**: 24-48 hours
- **Indexing**: 5-10 minutes (after merge)
- **Total**: ~1-2 days

---

**Status**: Ready for submission ✓
**Created**: March 27, 2026
**Chain ID**: insightly-1
**Chain Status**: Testnet

**Next Action**: Run `bash prepare-registry-submission.sh` output, then follow GITHUB_SUBMISSION_GUIDE.md
EOF

echo "✓ README.md created"

# Final summary
echo ""
echo "=========================================="
echo "✓ Submission Package Prepared!"
echo "=========================================="
echo ""
echo "📁 Location: $REGISTRY_PREP_DIR"
echo ""
echo "📋 Files Created:"
echo "  - chain.json"
echo "  - assetlist.json"
echo "  - endpoints.json"
echo "  - submission.json"
echo "  - README.md"
echo ""
echo "📚 Documentation:"
echo "  - GITHUB_SUBMISSION_GUIDE.md"
echo "  - SUBMISSION_CHECKLIST.md"
echo ""
echo "🚀 Next Steps:"
echo "  1. Review: cat $REGISTRY_PREP_DIR/GITHUB_SUBMISSION_GUIDE.md"
echo "  2. Checklist: cat $REGISTRY_PREP_DIR/SUBMISSION_CHECKLIST.md"
echo "  3. Follow the GitHub submission guide"
echo "  4. Fork and submit PR to:"
echo "     https://github.com/initia-labs/initia-registry"
echo ""
echo "⏱️  Total time to register: ~30 minutes (+ 24-48 hrs for approval)"
echo ""
echo "=========================================="
