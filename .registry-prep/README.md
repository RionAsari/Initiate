# Insightly-1 Rollup Chain - Registry Submission Package

**Status**: ✅ Ready for Submission  
**Created**: March 27, 2026  
**Chain ID**: insightly-1  
**Target**: Initia Testnet Explorer  

---

## 📦 What's in This Package?

This package contains everything you need to register your insightly-1 rollup chain with the Initia testnet registry. After successful registration, your chain will be visible on https://scan.testnet.initia.xyz/insightly-1

### Configuration Files (For Registry)
```
rollups/insightly-1/
├── chain.json         → Chain metadata & configuration
├── assetlist.json     → Asset definitions
├── endpoints.json     → RPC/REST/gRPC endpoints
├── submission.json    → Project details
└── README.md          → Chain description
```

### Documentation Files (Your Guides)
```
.registry-prep/
├── GITHUB_SUBMISSION_GUIDE.md    → Step-by-step instructions
├── SUBMISSION_CHECKLIST.md       → Track your progress
└── README.md                     → This file
```

---

## 🚀 Quick Start (5 Minutes)

### For the Impatient:

1. **Read the guide** (5 min):
   - Open: `.registry-prep/GITHUB_SUBMISSION_GUIDE.md`

2. **Follow the steps** (25 min):
   - Create GitHub fork
   - Copy files
   - Create PR

3. **Wait for approval** (24-48 hours):
   - Initia team reviews
   - Your chain gets registered

4. **Verify on explorer** (2 min):
   - Visit: https://scan.testnet.initia.xyz/insightly-1
   - See your chain live!

**Total time to submit: ~30 minutes**

---

## 📋 What's Ready

✅ **Configuration Files**
- Chain metadata (name, description, status)
- Asset definitions (STAKE token)
- Network endpoints (RPC, REST, gRPC)
- Project submission info

✅ **Documentation**
- Complete GitHub submission guide
- Detailed step-by-step instructions
- Submission progress checklist
- Troubleshooting guide

✅ **Chain Setup**
- Genesis validated
- Validator configured: insightly-validator-1
- Validator address: init1kesar5jdad44z4scn84lepvwscmmq6hchwla06
- All Move smart contracts prepared
- Frontend ready for connection

---

## 📂 File Structure

```
insightly-app/
└── .registry-prep/              ← YOU ARE HERE
    ├── rollups/
    │   └── insightly-1/         ← FILES TO SUBMIT
    │       ├── chain.json
    │       ├── assetlist.json
    │       ├── endpoints.json
    │       ├── submission.json
    │       └── README.md
    ├── GITHUB_SUBMISSION_GUIDE.md ← START HERE!
    ├── SUBMISSION_CHECKLIST.md
    └── README.md                 ← You're reading this
```

---

## 🎯 Your Next Steps

### **Step 1: Read the Guide**
```bash
# Open this file and follow all steps:
cat GITHUB_SUBMISSION_GUIDE.md

# Or in VS Code:
code GITHUB_SUBMISSION_GUIDE.md
```

### **Step 2: Follow Each Section**
The guide has 10 clear steps:
1. Verify your GitHub repository
2. Fork the Initia registry
3. Clone your fork
4. Copy chain files
5. Verify file structure
6. Commit changes
7. Push to fork
8. Create PR
9. Wait for review
10. Verify on explorer

### **Step 3: Use the Checklist**
- Track your progress with `SUBMISSION_CHECKLIST.md`
- Makes sure you don't miss anything
- Takes ~30 minutes to submit

### **Step 4: Monitor Your PR**
- Initia team will review: 24-48 hours
- They may ask for changes
- Once merged, your chain appears live!

---

## ✅ Pre-Submission Verification

Before submitting, verify everything is correct:

```bash
# Check chain.json
jq . rollups/insightly-1/chain.json
# Should show valid JSON with chain_id: "insightly-1"

# Check assetlist.json  
jq . rollups/insightly-1/assetlist.json
# Should show assets with base: "stake"

# Check endpoints.json
jq . rollups/insightly-1/endpoints.json
# Should show rpc, rest, grpc endpoints

# Verify all files exist
ls -la rollups/insightly-1/
# Should show 5 files
```

---

## 🔍 Important Details

### Chain Configuration
- **Chain ID**: insightly-1 (EXACT - case sensitive)
- **Network**: Testnet
- **Type**: Rollup
- **Status**: Ready for registration
- **Base Denom**: stake

### Validator Information
- **Moniker**: insightly-validator-1
- **Address**: init1kesar5jdad44z4scn84lepvwscmmq6hchwla06
- **Status**: Configured and ready

### Endpoints
- **Local RPC**: http://localhost:26657
- **Local REST**: http://localhost:1317
- **Local gRPC**: localhost:9090

---

## 📞 Need Help?

**Getting Started?**
→ Read: `GITHUB_SUBMISSION_GUIDE.md`

**Tracking Progress?**
→ Use: `SUBMISSION_CHECKLIST.md`

**Having Issues?**
→ Check: Troubleshooting section in GITHUB_SUBMISSION_GUIDE.md

**Need Support?**
→ Contact: Initia Discord https://discord.gg/initia

---

## ⏱️ Timeline

| Task | Duration | Notes |
|------|----------|-------|
| Read guide | 5 min | Easy to understand |
| GitHub setup | 5 min | Fork & clone |
| Copy files | 2 min | Simple copy operation |
| Commit & push | 5 min | Using git commands |
| Create PR | 10 min | Fill out form on GitHub |
| **Submit Total** | **~30 min** | ✅ Ready |
| Initia review | 24-48 hrs | Just wait |
| Indexing | 5-10 min | Automatic after merge |
| **Full Total** | **~1-2 days** | 🎉 Complete |

---

## 🎉 After Successful Registration

Once your chain is registered and visible on the explorer:

1. ✅ Chain visible on: https://scan.testnet.initia.xyz/insightly-1
2. 🚀 Next: Deploy Move smart contracts
3. 🔗 Next: Connect frontend to chain
4. 📊 Next: Test end-to-end workflows
5. 🌐 Next: Prepare for mainnet (optional)

---

## 📊 What Gets Submitted

To the Initia Registry (GitHub):
- Chain metadata
- Asset information
- Network endpoints
- Project details

They review for:
- ✅ Valid JSON format
- ✅ Correct chain ID
- ✅ Proper configuration
- ✅ Working endpoints
- ✅ Complete information

---

## 🔐 Security Notes

- Your private keys are NOT submitted
- Only public information
- Configuration files only
- All data is open source

---

## 📝 Configuration Files Explained

### chain.json
Contains chain metadata:
```json
{
  "chain_id": "insightly-1",
  "chain_name": "Insightly",
  "pretty_name": "Insightly - Social Prediction Markets",
  "status": "testnet",
  ...
}
```

### assetlist.json
Defines tokens on your chain:
```json
{
  "chain_id": "insightly-1",
  "assets": [
    {
      "base": "stake",
      "symbol": "STAKE",
      ...
    }
  ]
}
```

### endpoints.json
Network connection points:
```json
{
  "rpc": [{...}],
  "rest": [{...}],
  "grpc": [{...}]
}
```

---

## ⚠️ Important Reminders

- ✅ Chain ID must be EXACTLY: "insightly-1"
- ✅ All JSON files must be valid
- ✅ Your repository must be PUBLIC
- ✅ Use descriptive commit messages
- ✅ Be clear in PR description
- ✅ Monitor your PR for feedback
- ✅ Respond quickly to review comments

---

## 🚦 Common Issues & Solutions

### Issue: "Files not found during review"
**Solution**: Make sure files are in `rollups/insightly-1/` directory

### Issue: "Invalid JSON"  
**Solution**: Use `jq` to validate: `jq . file.json`

### Issue: "Chain ID typo"
**Solution**: Verify exactly: "insightly-1"

### Issue: "PR takes too long"
**Solution**: Check if Initia team needs info - reply to comments

### Issue: "Chain not on explorer after merge"
**Solution**: Wait 10-15 minutes and refresh browser

---

## 📚 Useful Resources

- **Initia Docs**: https://docs.initia.xyz
- **GitHub Help**: https://docs.github.com
- **Initia Discord**: https://discord.gg/initia
- **Registry**: https://github.com/initia-labs/initia-registry
- **Testnet Explorer**: https://scan.testnet.initia.xyz

---

## 🎯 Success Criteria

You'll know registration is successful when:

✅ PR is merged in https://github.com/initia-labs/initia-registry  
✅ Chain appears at: https://scan.testnet.initia.xyz/insightly-1  
✅ Chain info displays on explorer  
✅ Validator (insightly-validator-1) is listed  
✅ All endpoints are reachable  

---

## 📞 Final Checklist Before You Start

- [ ] Have GitHub account ready
- [ ] insightly-app is pushed to GitHub
- [ ] Have git installed locally
- [ ] Have 30 minutes available
- [ ] Internet connection is stable
- [ ] Browser is up to date

---

**You're all set!** 🚀

Next step: **Read `GITHUB_SUBMISSION_GUIDE.md` and follow the steps.**

Good luck with your Insightly rollup chain registration!

---

*For detailed step-by-step instructions, see: GITHUB_SUBMISSION_GUIDE.md*  
*To track your progress, use: SUBMISSION_CHECKLIST.md*
