# 🚀 INSIGHTLY ROLLUP - REGISTRATION QUICK START

**Get your chain visible on Initia testnet explorer in ~30 minutes**

---

## 📍 YOU ARE HERE: Ready to Register

Your insightly-1 rollup chain is fully configured and ready to submit to the Initia registry.

**Goal**: Make your chain visible at → https://scan.testnet.initia.xyz/insightly-1

---

## ⚡ Ultra-Quick Overview (1 Minute)

1. **You have**: All configuration files ready in `.registry-prep/rollups/insightly-1/`
2. **You need to**: Fork GitHub registry and add your files
3. **Time needed**: ~30 minutes to submit (24-48 hours for approval)
4. **Result**: Chain appears on testnet explorer

---

## 📋 The 10-Step Process

```
┌─────────────────────────────────────────────────────────────┐
│                                                             │
│  1. Verify GitHub Repository is public                     │
│  2. Fork: https://github.com/initia-labs/initia-registry   │
│  3. Clone your fork to your computer                       │
│  4. Copy .registry-prep/rollups/insightly-1/ files         │
│  5. Verify file structure is correct                       │
│  6. Create git branch: add-insightly-1-rollup              │
│  7. Commit files: git add rollups/insightly-1/             │
│  8. Push to fork: git push origin add-insightly-1-rollup   │
│  9. Create Pull Request on GitHub                          │
│  10. Wait for Initia team approval (24-48 hours)           │
│                                                             │
│  ✅ DONE → Chain visible on explorer                       │
│                                                             │
└─────────────────────────────────────────────────────────────┘
```

---

## 📂 Your Files (Ready to Submit)

Location: `.registry-prep/rollups/insightly-1/`

```
✅ chain.json         - Chain metadata
✅ assetlist.json     - Token definitions  
✅ endpoints.json     - Network endpoints
✅ README.md          - Chain description
✅ submission.json    - Project info
```

All files are ready. Nothing to modify.

---

## 🎯 Start Here: 3 Documents to Guide You

### 1. **README.md** ← Start with overview
- What's in this package
- Quick start guide
- Resources and support

### 2. **GITHUB_SUBMISSION_GUIDE.md** ← Detailed instructions
- 10 step-by-step sections
- Copy-paste commands
- Screenshots descriptions
- Troubleshooting guide

### 3. **SUBMISSION_CHECKLIST.md** ← Track progress
- 90+ checkboxes for each step
- Mark items as you complete
- Verify nothing is missed

---

## 🔧 What You'll Do

### In Terminal (Git Commands):
```bash
# Step 1: Clone your fork
git clone https://github.com/YOUR_USERNAME/initia-registry.git
cd initia-registry

# Step 2: Create branch
git checkout -b add-insightly-1-rollup

# Step 3: Copy files (from insightly-app directory)
cp -r /path/to/.registry-prep/rollups/insightly-1 rollups/

# Step 4: Commit
git add rollups/insightly-1/
git commit -m "chore: Add insightly-1 rollup chain to registry

- Chain ID: insightly-1
- Type: Social Prediction Markets
- Status: Testnet
- Repository: https://github.com/YOUR_USERNAME/insightly-app"

# Step 5: Push
git push origin add-insightly-1-rollup
```

### In Browser (GitHub):
1. Go to: https://github.com/initia-labs/initia-registry
2. Click: **Compare & pull request**
3. Fill in PR description (template provided)
4. Click: **Create pull request**
5. Done! ✅ (Now wait for approval)

---

## ⏱️ Timeline

```
🟢 Submission:     30 minutes (YOU)
🟡 Review:         24-48 hours (Initia team)
🟢 Indexing:       5-10 minutes (Automatic)
🟢 Total:          ~1-2 days ✅
```

---

## 🎉 Success Looks Like This

After approval and merge:

```
✅ Visit: https://scan.testnet.initia.xyz/insightly-1
✅ See: Your chain name, ID, validator info
✅ Read: All your metadata displays
✅ Explore: Chain stats and blocks
```

---

## 📞 Help & Support

**Have a question?** → Read GITHUB_SUBMISSION_GUIDE.md  
**Getting lost?** → Use SUBMISSION_CHECKLIST.md  
**Still stuck?** → Contact: https://discord.gg/initia

---

## ✅ Final Pre-Check

Before you start:
- [ ] GitHub account active
- [ ] insightly-app is on GitHub (public)
- [ ] Git is installed locally
- [ ] You have 30 minutes available
- [ ] Stable internet connection

---

## 🚀 Ready? Let's Go!

**Next step:**
1. Open: `.registry-prep/GITHUB_SUBMISSION_GUIDE.md`
2. Start at: **STEP 1: Verify Your GitHub Repository**
3. Follow each section carefully
4. Use SUBMISSION_CHECKLIST.md to track

---

## 🎓 What You're Submitting

**Initia will receive:**
- ✅ Chain metadata (name, description, status)
- ✅ Network endpoints (RPC, REST, gRPC)
- ✅ Asset information (STAKE token)
- ✅ Validator details
- ✅ Project info

**Initia will NOT receive:**
- ❌ Your private keys
- ❌ Sensitive information
- ❌ Code (just configuration)

---

## 📊 What Happens After Submission

| Stage | Duration | Action | Result |
|-------|----------|--------|--------|
| Submit | 30 min | You create PR | PR visible |
| Review | 24-48 hrs | Initia validates | Approved ✓ |
| Merge | 1 min | Merged to main | Files live |
| Index | 5-10 min | Auto-indexed | Explorer updated |
| **Visible** | **~1-2 days** | **Chain live!** | **Success!** 🎉 |

---

## 💡 Pro Tips

1. **Save this folder**: You'll reference it during submission
2. **Use checklist**: Prevents mistakes
3. **Read errors carefully**: If PR rejected, error message helps
4. **Respond quickly**: Address feedback promptly
5. **Monitor PR**: Watch for Initia team comments

---

## 🔐 Security & Permissions

✅ **What you need**:
- GitHub account (free)
- Git installed (free)
- Public repository access
- 30 minutes of time

❌ **What you don't need**:
- Payment
- Special permissions
- Initia token
- Private keys

---

## 📝 Quick Glossary

- **Fork**: Your copy of the registry
- **Branch**: Isolated workspace for your changes
- **Commit**: Save changes with description
- **Push**: Upload to GitHub
- **PR (Pull Request)**: Ask to merge changes
- **Merge**: Add your changes to main

---

## 🌟 Chain Details (Reference)

Your chain when registered:
- **Name**: Insightly - Social Prediction Markets
- **Chain ID**: insightly-1
- **Status**: Testnet
- **Type**: Rollup
- **Validator**: insightly-validator-1
- **Address**: init1kesar5jdad44z4scn84lepvwscmmq6hchwla06

---

## 📬 After Successful Registration

What's next:
1. Deploy Move smart contracts
2. Connect frontend to endpoints
3. Run end-to-end tests
4. Plan for mainnet (optional)

---

**Latest Update**: March 27, 2026  
**Status**: ✅ Ready for Submission  
**Next**: Open GITHUB_SUBMISSION_GUIDE.md

---

## 🎯 Success Checklist

By the time you're done:
- [ ] PR submitted to Initia registry
- [ ] PR approved and merged
- [ ] Chain visible on explorer
- [ ] All configuration live
- [ ] Ready for next phase

---

**Questions?** Check these files in order:
1. GITHUB_SUBMISSION_GUIDE.md (step-by-step)
2. SUBMISSION_CHECKLIST.md (track progress)
3. README.md (detailed info)

**Ready to register your rollup chain?** 🚀  
**→ Start with GITHUB_SUBMISSION_GUIDE.md**
