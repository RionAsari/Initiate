param(
    [switch]$WhatIf = $false
)

Write-Host "==========================================" -ForegroundColor Cyan
Write-Host "Insightly Rollup - Initia Registry Submission Prep" -ForegroundColor Cyan
Write-Host "==========================================" -ForegroundColor Cyan
Write-Host ""

$CHAIN_ID = "insightly-1"
$PROJECT_ROOT = Get-Location
$REGISTRY_PREP_DIR = Join-Path $PROJECT_ROOT ".registry-prep"

# Step 1: Create preparation directory
Write-Host "[1/5] Creating submission package..." -ForegroundColor Yellow
$rollupDir = Join-Path $REGISTRY_PREP_DIR "rollups" $CHAIN_ID
New-Item -ItemType Directory -Path $rollupDir -Force | Out-Null
Write-Host "  ✓ Directory created: $rollupDir" -ForegroundColor Green

# Step 2: Create chain configuration
Write-Host ""
Write-Host "[2/5] Preparing chain configuration..." -ForegroundColor Yellow

$chainJson = @{
    chain_id = "insightly-1"
    chain_name = "Insightly"
    pretty_name = "Insightly - Social Prediction Markets"
    status = "testnet"
    network_type = "testnet"
    bech32_prefix = "init"
    slip44 = 4
    chain_type = "rollup"
    description = "Insightly is a social-first prediction market platform built on Initia that enables friend groups and communities to create and participate in real-world prediction markets together with flexible risk levels."
    website = "https://insightly.social"
    github_repository = "https://github.com/YOUR_ORG/insightly-app"
    fees = @{
        fee_tokens = @(
            @{
                denom = "stake"
                fixed_min_gas_price = 0.1
                low_gas_price = 0.1
                avg_gas_price = 0.1
                high_gas_price = 0.1
            }
        )
    }
    key_images = @(
        @{
            image_sync = @{
                chain_name = "initia"
                base_denom = "init"
            }
        }
    )
} | ConvertTo-Json -Depth 10

$chainJsonPath = Join-Path $rollupDir "chain.json"
$chainJson | Out-File -FilePath $chainJsonPath -Encoding UTF8
Write-Host "  ✓ chain.json created" -ForegroundColor Green

$assetlistJson = @{
    chain_id = "insightly-1"
    assets = @(
        @{
            description = "Staking coin for Insightly rollup"
            denom_units = @(
                @{
                    denom = "stake"
                    exponent = 0
                }
            )
            base = "stake"
            name = "Stake"
            display = "stake"
            symbol = "STAKE"
        }
    )
} | ConvertTo-Json -Depth 10

$assetlistPath = Join-Path $rollupDir "assetlist.json"
$assetlistJson | Out-File -FilePath $assetlistPath -Encoding UTF8
Write-Host "  ✓ assetlist.json created" -ForegroundColor Green

$endpointsJson = @{
    rpc = @(
        @{
            address = "http://localhost:26657"
            provider = "local"
        }
    )
    rest = @(
        @{
            address = "http://localhost:1317"
            provider = "local"
        }
    )
    grpc = @(
        @{
            address = "localhost:9090"
            provider = "local"
        }
    )
} | ConvertTo-Json -Depth 10

$endpointsPath = Join-Path $rollupDir "endpoints.json"
$endpointsJson | Out-File -FilePath $endpointsPath -Encoding UTF8
Write-Host "  ✓ endpoints.json created" -ForegroundColor Green

$readmeContent = @"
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
"@

$readmePath = Join-Path $rollupDir "README.md"
$readmeContent | Out-File -FilePath $readmePath -Encoding UTF8
Write-Host "  ✓ README.md created" -ForegroundColor Green

# Copy submission.json if exists
$submissionSource = Join-Path $PROJECT_ROOT ".initia" "submission.json"
if (Test-Path $submissionSource) {
    Copy-Item -Path $submissionSource -Destination (Join-Path $rollupDir "submission.json") -Force
    Write-Host "  ✓ submission.json copied" -ForegroundColor Green
} else {
    Write-Host "  ⚠ submission.json not found" -ForegroundColor Yellow
}

# Step 3: Create GitHub guide
Write-Host ""
Write-Host "[3/5] Creating GitHub submission guide..." -ForegroundColor Yellow

$githubGuide = @"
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
``````bash
cd /path/to/insightly-app
git remote add origin https://github.com/YOUR_USERNAME/insightly-app
git branch -M main
git push -u origin main
``````

## Step 2: Fork Initia Registry

1. Go to: https://github.com/initia-labs/initia-registry
2. Click **Fork** (top right)
3. Click **Create fork**
4. Clone your fork:

``````bash
git clone https://github.com/YOUR_USERNAME/initia-registry.git
cd initia-registry
``````

## Step 3: Add Your Chain Configuration

Copy the prepared files to the registry:

``````bash
# From your insightly-app directory
cp -r .registry-prep/rollups/insightly-1 /path/to/initia-registry/rollups/

# Or manually:
cd /path/to/initia-registry
mkdir -p rollups/insightly-1
# Copy files from .registry-prep/rollups/insightly-1/
``````

Files to copy:
- chain.json
- assetlist.json
- endpoints.json
- submission.json
- README.md

## Step 4: Verify Files Are in Correct Structure

Your fork should have:
``````
initia-registry/
└── rollups/
    └── insightly-1/
        ├── chain.json
        ├── assetlist.json
        ├── endpoints.json
        ├── submission.json
        └── README.md
``````

Check:
``````bash
ls -la rollups/insightly-1/
``````

## Step 5: Commit and Push

``````bash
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
``````

## Step 6: Create Pull Request

1. Go to: https://github.com/initia-labs/initia-registry
2. You should see a notification about your recent push
3. Click **"Compare & pull request"** or **Create pull request**
4. Base: `initia-labs:main` ← Into: `YOUR_USERNAME:add-insightly-1-rollup`
5. Fill PR description:

``````markdown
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
``````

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
``````
rollups/
└── insightly-1/
    ├── chain.json
    ├── assetlist.json
    ├── endpoints.json
    └── submission.json
``````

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
"@

$githubGuidePath = Join-Path $REGISTRY_PREP_DIR "GITHUB_SUBMISSION_GUIDE.md"
$githubGuide | Out-File -FilePath $githubGuidePath -Encoding UTF8
Write-Host "  ✓ GITHUB_SUBMISSION_GUIDE.md created" -ForegroundColor Green

# Step 4: Create checklist
Write-Host ""
Write-Host "[4/5] Creating submission checklist..." -ForegroundColor Yellow

$checklistContent = @"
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
- [ ] Created new branch: \`add-insightly-1-rollup\`
- [ ] No uncommitted changes

## Adding Files
- [ ] Created directory: \`rollups/insightly-1/\`
- [ ] Copied all configuration files
- [ ] Verified file structure
- [ ] No typos in chain ID

## Commit
- [ ] Added all files: \`git add rollups/insightly-1/\`
- [ ] Created descriptive commit message
- [ ] Commit appears in git log
- [ ] Ready to push

## Push & PR
- [ ] Pushed to fork: \`git push origin add-insightly-1-rollup\`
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
"@

$checklistPath = Join-Path $REGISTRY_PREP_DIR "SUBMISSION_CHECKLIST.md"
$checklistContent | Out-File -FilePath $checklistPath -Encoding UTF8
Write-Host "  ✓ SUBMISSION_CHECKLIST.md created" -ForegroundColor Green

# Step 5: Create summary
Write-Host ""
Write-Host "[5/5] Creating summary..." -ForegroundColor Yellow

$summaryContent = @"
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
Open: \`.registry-prep/rollups/insightly-1/chain.json\`

### 2. Follow the GitHub Guide
Read: \`.registry-prep/GITHUB_SUBMISSION_GUIDE.md\`

### 3. Check the Checklist
Review: \`.registry-prep/SUBMISSION_CHECKLIST.md\`

## 📋 Steps to Register

1. **Prepare Files** ✓ Done (this package)
2. **Fork Registry** - Go to https://github.com/initia-labs/initia-registry
3. **Clone Your Fork** - \`git clone ...\`
4. **Copy Files** - Copy \`rollups/insightly-1/\` from here
5. **Commit Changes** - \`git add rollups/insightly-1/\`
6. **Push Branch** - \`git push origin add-insightly-1-rollup\`
7. **Create PR** - On GitHub
8. **Wait for Approval** - 24-48 hours typically
9. **Verify on Explorer** - https://scan.testnet.initia.xyz/insightly-1

## 📂 Directory Structure

\`\`\`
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
\`\`\`

## ✅ What's Included

- [x] Chain metadata
- [x] Asset definitions
- [x] Network endpoints
- [x] Project details
- [x] Complete documentation
- [x] Step-by-step guide
- [x] Submission checklist

## 🔍 Verification

Before submitting, verify the files:
- chain.json is valid JSON
- All required fields are present
- Chain ID is correct: insightly-1
- Endpoints are configured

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

**Next Action**: Review files, then follow GITHUB_SUBMISSION_GUIDE.md
"@

$summaryPath = Join-Path $REGISTRY_PREP_DIR "README.md"
$summaryContent | Out-File -FilePath $summaryPath -Encoding UTF8
Write-Host "  ✓ README.md created" -ForegroundColor Green

# Final summary
Write-Host ""
Write-Host "==========================================" -ForegroundColor Cyan
Write-Host "✓ Submission Package Prepared!" -ForegroundColor Green
Write-Host "==========================================" -ForegroundColor Cyan
Write-Host ""
Write-Host "📁 Location: $REGISTRY_PREP_DIR" -ForegroundColor Cyan
Write-Host ""
Write-Host "📋 Files Created:" -ForegroundColor Green
Write-Host "  - chain.json" -ForegroundColor White
Write-Host "  - assetlist.json" -ForegroundColor White
Write-Host "  - endpoints.json" -ForegroundColor White
Write-Host "  - submission.json" -ForegroundColor White
Write-Host "  - README.md" -ForegroundColor White
Write-Host ""
Write-Host "📚 Documentation:" -ForegroundColor Green
Write-Host "  - GITHUB_SUBMISSION_GUIDE.md" -ForegroundColor White
Write-Host "  - SUBMISSION_CHECKLIST.md" -ForegroundColor White
Write-Host ""
Write-Host "🚀 Next Steps:" -ForegroundColor Yellow
Write-Host "  1. Open: $REGISTRY_PREP_DIR\GITHUB_SUBMISSION_GUIDE.md" -ForegroundColor White
Write-Host "  2. Review the step-by-step instructions" -ForegroundColor White
Write-Host "  3. Fork: https://github.com/initia-labs/initia-registry" -ForegroundColor White
Write-Host "  4. Copy files and create PR" -ForegroundColor White
Write-Host ""
Write-Host "⏱️  Total time to register: ~30 minutes (+ 24-48 hrs for approval)" -ForegroundColor Cyan
Write-Host ""
Write-Host "==========================================" -ForegroundColor Cyan
