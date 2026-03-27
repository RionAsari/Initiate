# INSIGHTLY CHAIN REGISTRATION - COMPLETE GUIDE

**Everything you need to register insightly-1 on Initia testnet**

---

## 📁 Files in This Package

### Quick References (Start Here!)
- **QUICKSTART.md** ← 1-minute overview
- **README.md** ← 5-minute orientation  
- **GITHUB_SUBMISSION_GUIDE.md** ← Complete instructions

### Progress Tracking
- **SUBMISSION_CHECKLIST.md** ← Check off each step

### Configuration Files (Ready to Submit)
```
rollups/insightly-1/
├── chain.json
├── assetlist.json
├── endpoints.json
├── submission.json
└── README.md
```

---

## 🎯 Three Ways to Get Started

### Option 1: I Have 1 Minute
→ Read: `QUICKSTART.md`

### Option 2: I Have 5 Minutes  
→ Read: `README.md`

### Option 3: I Have 30 Minutes (Do the Registration!)
→ Follow: `GITHUB_SUBMISSION_GUIDE.md`

---

## 📋 Registration Workflow

```
You (30 min)          Initia Team (24-48 hrs)    Explorer (Auto)
├─ Fork registry      ├─ Review files            ├─ Index chain
├─ Copy files         ├─ Validate config        ├─ Update explorer
├─ Create PR          └─ Approve & merge        └─ Done ✅
└─ Submit             
```

---

## ✅ Pre-Registration Checklist

- [ ] GitHub account created
- [ ] GitHub email verified
- [ ] insightly-app repository public
- [ ] Git installed locally
- [ ] Have 30 minutes available

---

## 🚀 The Fast Track (Steps 1-10)

**What you need to do:**

1. **Verify your GitHub repo** (5 min)
   - Make sure insightly-app is on GitHub and public
   - Command: `git remote -v` (should show GitHub URL)

2. **Fork Initia registry** (2 min)
   - Go to: https://github.com/initia-labs/initia-registry
   - Click Fork button

3. **Clone your fork** (2 min)
   - Command: `git clone https://github.com/YOUR_USERNAME/initia-registry.git`

4. **Copy your chain files** (2 min)
   - Copy `.registry-prep/rollups/insightly-1/` 
   - Paste into `initia-registry/rollups/`

5. **Create git branch** (1 min)
   - Command: `git checkout -b add-insightly-1-rollup`

6. **Stage files** (1 min)
   - Command: `git add rollups/insightly-1/`

7. **Commit changes** (2 min)
   - Command: `git commit -m "chore: Add insightly-1 rollup chain to registry"`

8. **Push to fork** (1 min)
   - Command: `git push origin add-insightly-1-rollup`

9. **Create PR** (5 min)
   - Go to: https://github.com/initia-labs/initia-registry
   - Click: "Create pull request"
   - Fill in description

10. **Submit!** (1 min)
    - Click: "Create pull request" button
    - Done! ✅

**Total: ~30 minutes**

---

## 📞 Need Detailed Instructions?

**Full guide with copy-paste commands:**  
→ Open: `GITHUB_SUBMISSION_GUIDE.md`

**Track your progress:**  
→ Use: `SUBMISSION_CHECKLIST.md`

---

## 🎉 After You Submit

1. **Wait 24-48 hours** for Initia team review
2. **Check PR comments** - they may ask for changes
3. **Respond quickly** if they request anything
4. **PR gets merged** - your chain is approved!
5. **5-10 minutes later** - chain appears on explorer
6. **Visit**: https://scan.testnet.initia.xyz/insightly-1

---

## 🔗 Important Links

- **Fork here**: https://github.com/initia-labs/initia-registry
- **Your PR will appear here**: https://github.com/initia-labs/initia-registry/pulls
- **Explorer (after merge)**: https://scan.testnet.initia.xyz/insightly-1
- **Initia Discord**: https://discord.gg/initia
- **GitHub Help**: https://docs.github.com

---

## ⚠️ Important Reminders

- ✅ Chain ID must be EXACTLY "insightly-1"
- ✅ ALL JSON files must be valid (use jq to check)
- ✅ Repository must be PUBLIC
- ✅ Be clear in PR description
- ✅ Monitor PR for feedback
- ✅ Respond to comments quickly

---

## 🆘 Troubleshooting

**Problem: "Can't clone fork"**
- Make sure you forked successfully
- Check GitHub profile for initia-registry fork

**Problem: "Files not copying"**
- Verify source path is correct
- Try copy-paste in file manager instead

**Problem: "Git push fails"**
- Verify internet connection
- Check GitHub credentials
- Try: `git push --set-upstream origin add-insightly-1-rollup`

**Problem: "PR template doesn't work"**
- Copy template text manually
- Just make sure it's clear and professional

**Problem: "Chain not on explorer after merge"**
- Wait 10-15 minutes
- Refresh browser cache (Ctrl+Shift+Delete)
- Try different browser

---

## 📊 Success Indicators

You'll know it worked when:

✅ PR appears on: https://github.com/initia-labs/initia-registry/pulls  
✅ Files show in PR: `rollups/insightly-1/` directory  
✅ PR gets approved (Initia validates)  
✅ PR gets merged  
✅ You can visit: https://scan.testnet.initia.xyz/insightly-1  
✅ Chain info displays on that page  

---

## 📝 What Gets Reviewed

Initia team checks:
- ✅ JSON is valid format
- ✅ Chain ID is correct
- ✅ All required fields present
- ✅ Endpoints are accessible
- ✅ Configuration is complete

They do NOT check:
- ❌ Your code
- ❌ Your contracts
- ❌ Your private keys
- ❌ Your business plan

---

## 🎓 Key Concepts

**Fork**: Your personal copy of the registry repository

**Branch**: Isolated workspace where you make changes

**Commit**: Save your changes with a description

**Push**: Upload your commits to GitHub

**PR (Pull Request)**: Request to add your changes to the main repository

**Merge**: Combining your changes into the main repository

---

## 📞 Who to Contact

**Need help?**
- Initia Discord: https://discord.gg/initia
- Initia Docs: https://docs.initia.xyz

**GitHub issues?**
- GitHub Support: https://github.com/support

---

## ✅ Final Checklist Before Starting

- [ ] GitHub account is ready
- [ ] insightly-app is on GitHub  
- [ ] insightly-app repository is PUBLIC
- [ ] Git is installed and working
- [ ] You have ~30 minutes
- [ ] You have stable internet
- [ ] You understand the 10 steps above
- [ ] You have GITHUB_SUBMISSION_GUIDE.md open

---

## 🚀 Ready?

**1. Read**: QUICKSTART.md (1 minute)
**2. Open**: GITHUB_SUBMISSION_GUIDE.md (now)
**3. Follow**: Each of the 10 steps carefully
**4. Track**: Use SUBMISSION_CHECKLIST.md
**5. Submit**: Create the PR
**6. Monitor**: Check for feedback
**7. Celebrate**: When chain is live! 🎉

---

## 📚 Document Quick Links

| Document | Time | Purpose |
|----------|------|---------|
| QUICKSTART.md | 1 min | Overview |
| README.md | 5 min | Orientation |
| GITHUB_SUBMISSION_GUIDE.md | 30 min | **DO THIS** |
| SUBMISSION_CHECKLIST.md | 30 min | Track progress |
| INDEX.md | 2 min | This file |

---

## 🎯 Next Action

**→ Open: GITHUB_SUBMISSION_GUIDE.md**

**→ Start at: STEP 1: Verify Your GitHub Repository**

**→ Follow: All 10 steps carefully**

---

*You have everything you need. Your chain is ready. Let's get it registered!* 🚀

---

**Questions?** Check the appropriate guide above.  
**Ready?** Start with GITHUB_SUBMISSION_GUIDE.md now!
