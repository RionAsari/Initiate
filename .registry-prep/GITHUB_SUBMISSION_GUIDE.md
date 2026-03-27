# GitHub Submission Guide for Insightly-1 Rollup Registry

## 🎯 Goal
Register your insightly-1 rollup chain with the Initia testnet so it appears on the blockchain explorer at https://scan.testnet.initia.xyz/insightly-1

---

## 📋 Prerequisites

Before starting, make sure you have:
- ✅ GitHub account created at https://github.com (sign up if needed)
- ✅ Your insightly-app project already pushed to GitHub (public repo)
- ✅ Git installed on your computer
- ✅ All configuration files prepared (in `.registry-prep/` directory)

---

## 🚀 Step-by-Step Registration Process

### **STEP 1: Verify Your GitHub Repository**

Your project needs to be on GitHub:

**1a. Check if project is already on GitHub:**
```bash
git remote -v
# You should see output like:
# origin  https://github.com/YOUR_USERNAME/insightly-app (fetch)
# origin  https://github.com/YOUR_USERNAME/insightly-app (push)
```

**1b. If NOT on GitHub yet, push it:**
```bash
cd c:\Users\Riun\Documents\Hackaton\Initiate\insightly-app

# Initialize git (if not already done)
git init

# Add GitHub as remote (replace YOUR_USERNAME)
git remote add origin https://github.com/YOUR_USERNAME/insightly-app

# Create main branch
git branch -M main

# Stage all files
git add .

# Create initial commit
git commit -m "Initial commit: Insightly rollup chain"

# Push to GitHub
git push -u origin main
```

**What this does**: Uploads your entire project to GitHub so Initia can review it.

---

### **STEP 2: Fork the Initia Registry**

1. Open this URL in your browser:
   https://github.com/initia-labs/initia-registry

2. Click the **Fork** button (top-right corner)

3. Click **Create fork**

4. You now have your own copy of the registry at:
   `https://github.com/YOUR_USERNAME/initia-registry`

**What this does**: Creates your own copy of Initia's registry where you can add your chain.

---

### **STEP 3: Clone Your Fork to Your Computer**

```bash
# Clone your forked registry to your computer
git clone https://github.com/YOUR_USERNAME/initia-registry.git

# Move into the directory
cd initia-registry
```

**What this does**: Downloads your forked registry to your local machine so you can edit it.

---

### **STEP 4: Copy Your Chain Configuration Files**

Copy the prepared files from your insightly-app to the forked registry:

**Option A (Recommended - Using Command Line):**
```bash
# From the insightly-app directory
cp -r .registry-prep/rollups/insightly-1 /path/to/initia-registry/rollups/

# Verify it was copied
ls /path/to/initia-registry/rollups/insightly-1/
```

**Option B (Manual - Using File Explorer):**
1. Open File Explorer
2. Navigate to: `C:\Users\Riun\Documents\Hackaton\Initiate\insightly-app\.registry-prep\rollups\insightly-1\`
3. Copy this folder
4. Paste into: `initia-registry\rollups\`

**What this does**: Adds your chain configuration to the registry.

---

### **STEP 5: Verify the File Structure**

Make sure your files are in the correct location:

```bash
cd /path/to/initia-registry

# Check that the directory exists
ls rollups/insightly-1/

# You should see:
# - chain.json
# - assetlist.json
# - endpoints.json
# - README.md
# - submission.json (if it exists)
```

The structure should look like:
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

**What this does**: Ensures the Initia team can find your chain configuration.

---

### **STEP 6: Commit Your Changes**

```bash
cd /path/to/initia-registry

# Create a new branch for your changes
git checkout -b add-insightly-1-rollup

# Add all files in the insightly-1 directory
git add rollups/insightly-1/

# Create a commit with a descriptive message
git commit -m "chore: Add insightly-1 rollup chain to registry

- Chain ID: insightly-1
- Type: Social Prediction Markets (DeFi)
- Status: Testnet
- Repository: https://github.com/YOUR_USERNAME/insightly-app
- Configuration: Chain metadata, endpoints, and assets included"
```

**What this does**: Saves your changes to git with a clear description.

---

### **STEP 7: Push to Your Fork**

```bash
# Push your new branch to GitHub
git push origin add-insightly-1-rollup

# You should see output confirming the push was successful
```

**What this does**: Uploads your changes to your GitHub fork.

---

### **STEP 8: Create a Pull Request**

1. Go to: https://github.com/initia-labs/initia-registry

2. You should see a notification banner about your recent push with a **"Compare & pull request"** button
   - If not visible, click the **"Pull requests"** tab

3. Click **"New pull request"** or **"Compare & pull request"**

4. Make sure it shows:
   - **Base**: `initia-labs/initia-registry` (main branch)
   - **Compare**: `YOUR_USERNAME/initia-registry` (add-insightly-1-rollup branch)

5. Click **"Create pull request"**

6. Fill in the PR description:

```markdown
## Rollup Registration: Insightly-1

### Overview
Insightly is a social-first prediction market platform built on Initia that enables friend groups and communities to create and participate in real-world prediction markets.

### Chain Details
- **Chain ID**: insightly-1
- **Project Name**: Insightly
- **Type**: Social Prediction Markets (DeFi)
- **Status**: Testnet
- **Repository**: https://github.com/YOUR_USERNAME/insightly-app

### Configuration Included
- [x] Genesis validated
- [x] Validator configured (insightly-validator-1)
- [x] RPC/REST/gRPC endpoints ready
- [x] Move smart contracts prepared
- [x] Frontend ready for connection
- [x] All metadata configured

### Features
- 🤝 Social group prediction markets
- 🎯 Flexible risk levels (High Risk / DeFi Yield Only)
- ⚡ Gasless voting
- 👤 Initia username integration
- 📊 Real-time yield tracking
- 🏆 Automatic reward distribution

### Verification
- ✅ Testnet Status: Available and running
- ✅ Documentation: Complete
- ✅ Chain Configuration: Complete
- ✅ Ready for integration

### Additional Info
Contact: [Your contact information if needed]
```

7. Click **"Create pull request"**

**What this does**: Submits your chain for review by the Initia team.

---

### **STEP 9: Wait for Review and Merge**

The Initia team will:
- Review your configuration files
- Check that all required fields are present
- Validate the chain setup
- Approve or request changes

**Timeline**: Usually 24-48 hours

**Possible Outcomes**:
1. ✅ **Approved & Merged** → Your chain is registered! (Move to Step 10)
2. 🔄 **Changes Requested** → They'll comment on the PR with needed fixes
3. ❌ **Rejected** → Review the rejection reason and try again

**If changes are requested**:
```bash
# Make any needed changes to your files
# Then:
git add rollups/insightly-1/
git commit -m "fix: Address review comments"
git push origin add-insightly-1-rollup
# Your PR will automatically update
```

---

### **STEP 10: Verify on TestNet Explorer**

After your PR is merged:

1. Wait 5-10 minutes for the explorer to index your chain

2. Visit: https://scan.testnet.initia.xyz/insightly-1

3. You should see:
   - ✅ Chain name: "Insightly - Social Prediction Markets"
   - ✅ Chain ID: insightly-1
   - ✅ Status: Testnet
   - ✅ Validator information
   - ✅ Network stats

4. Confirm you can navigate the chain explorer

**Congratulations! 🎉 Your chain is now registered and visible on the testnet explorer!**

---

## ⚠️ Troubleshooting

### Problem: "PR rejected - configuration invalid"
**Solution**: 
- Check that all JSON files are valid (use https://jsonlint.com/)
- Verify chain_id matches exactly: "insightly-1"
- Ensure no typos in required fields

### Problem: "Fork not up to date"
**Solution**:
```bash
# Add upstream remote
git remote add upstream https://github.com/initia-labs/initia-registry.git

# Fetch latest changes
git fetch upstream

# Rebase your branch
git rebase upstream/main
```

### Problem: "Chain not appearing after merge"
**Solution**:
- Wait 10-15 minutes for explorer indexing
- Clear browser cache (Ctrl+Shift+Delete)
- Try different browser
- Check PR was actually merged

### Problem: "Git authentication fails"
**Solution**:
- Use personal access token instead of password
- Create token at: https://github.com/settings/tokens
- Use token when prompted for password

### Problem: "Files in wrong directory"
**Solution**:
```bash
# Check current structure
find . -name "chain.json"

# Should show: ./rollups/insightly-1/chain.json

# If wrong, move files:
mkdir -p rollups/insightly-1
mv your-files/* rollups/insightly-1/
```

---

## 📞 Support & Resources

**Need Help?**
- **Initia Discord**: https://discord.gg/initia
- **GitHub Issues**: https://github.com/initia-labs/initia-registry/issues
- **Initia Docs**: https://docs.initia.xyz/
- **GitHub Help**: https://docs.github.com/

**Useful Links**:
- Registry: https://github.com/initia-labs/initia-registry
- Testnet Explorer: https://scan.testnet.initia.xyz/
- Initia Docs: https://docs.initia.xyz/
- GitHub Getting Started: https://docs.github.com/en/get-started

---

## ✅ Submission Checklist

Before submitting PR:
- [ ] GitHub account has email verified
- [ ] Project repository is public
- [ ] All configuration files are valid JSON
- [ ] Chain ID is correct: "insightly-1"
- [ ] All required fields filled in chain.json
- [ ] Files are in correct directory: rollups/insightly-1/
- [ ] Commit message is descriptive
- [ ] PR description is complete
- [ ] No typos in chain name or ID

---

## 📊 Expected Timeline

| Step | Time | Status |
|------|------|--------|
| GitHub Setup | 5 min | ⏱️ Quick |
| Fork & Clone | 5 min | ⏱️ Quick |
| Copy Files | 2 min | ⏱️ Very Quick |
| Commit & Push | 5 min | ⏱️ Quick |
| Create PR | 10 min | ⏱️ Quick |
| **Subtotal** | **~30 min** | ✅ **Ready** |
| Initia Review | 24-48 hrs | ⏳ Waiting |
| Explorer Index | 5-10 min | ⏳ Waiting |
| **Total** | **~1-2 days** | 🎯 **Goal** |

---

## 🎉 What Happens Next

After successful registration:

1. ✅ Chain visible on testnet explorer
2. 🚀 You can deploy smart contracts
3. 🔗 Frontend can connect to your endpoints
4. 📊 Start testing production workflows
5. 🌐 Prepare for mainnet (if applicable)

---

## 📝 Notes

**Important**: 
- Chain ID must be **exactly** "insightly-1" (case-sensitive)
- All JSON files must be valid (no trailing commas)
- Repository must be public for Initia to review
- Give clear, descriptive commit/PR messages

**Optional but Recommended**:
- Add your team to GitHub organization
- Set up branch protection rules
- Create detailed README in main repo

---

*Ready to register? Start with Step 1 above!* 🚀
