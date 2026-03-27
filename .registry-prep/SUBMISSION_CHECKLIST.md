# Insightly-1 Registry Submission Checklist

Use this checklist to track your progress through the registration process.

---

## ✅ Phase 1: Pre-Submission Setup

- [ ] GitHub account created and verified
- [ ] Email address confirmed on GitHub
- [ ] insightly-app project pushed to GitHub (PUBLIC repository)
- [ ] Repository URL: https://github.com/YOUR_USERNAME/insightly-app
- [ ] Can access your GitHub repository
- [ ] Have git installed and configured locally
- [ ] Know your GitHub username

---

## ✅ Phase 2: Files Preparation

- [ ] `.registry-prep` directory created
- [ ] `.registry-prep/rollups/insightly-1/` directory exists
- [ ] `chain.json` file created and valid (JSON format)
- [ ] `assetlist.json` file created and valid
- [ ] `endpoints.json` file created and valid
- [ ] `README.md` file created
- [ ] `submission.json` file exists or copied
- [ ] All JSON files have correct syntax (no trailing commas)
- [ ] Chain ID in all files is exactly: "insightly-1"
- [ ] All URLs use correct format (http/https)

**Verification Command:**
```bash
jq . .registry-prep/rollups/insightly-1/chain.json > /dev/null && echo "✓ chain.json valid"
jq . .registry-prep/rollups/insightly-1/assetlist.json > /dev/null && echo "✓ assetlist.json valid"
jq . .registry-prep/rollups/insightly-1/endpoints.json > /dev/null && echo "✓ endpoints.json valid"
```

---

## ✅ Phase 3: GitHub Registry Fork

- [ ] Browsed to https://github.com/initia-labs/initia-registry
- [ ] Clicked **Fork** button
- [ ] Fork created successfully at: https://github.com/YOUR_USERNAME/initia-registry
- [ ] Verified fork is under your account
- [ ] Can see all files in your fork

---

## ✅ Phase 4: Clone Fork Locally

- [ ] Executed: `git clone https://github.com/YOUR_USERNAME/initia-registry.git`
- [ ] Directory created: `initia-registry`
- [ ] Successfully navigated to: `cd initia-registry`
- [ ] Verified `.git` folder exists
- [ ] Can see `rollups/` directory

---

## ✅ Phase 5: Copy Files to Fork

- [ ] Copied `insightly-1` directory to `rollups/` subdirectory
- [ ] File structure verified: `rollups/insightly-1/`
- [ ] All files present in new location:
  - [ ] chain.json
  - [ ] assetlist.json
  - [ ] endpoints.json
  - [ ] README.md
  - [ ] submission.json (if applicable)
- [ ] No typos in directory names
- [ ] All files are in correct directory

**Verification Command:**
```bash
ls -la rollups/insightly-1/
# Should show all 5 files
```

---

## ✅ Phase 6: Git Branch Setup

- [ ] Executed: `git checkout -b add-insightly-1-rollup`
- [ ] New branch created successfully
- [ ] Currently on branch: `add-insightly-1-rollup` (verify with: `git branch`)
- [ ] No uncommitted changes from other work
- [ ] Only insightly-1 files are new/modified

---

## ✅ Phase 7: Staging Files

- [ ] Executed: `git add rollups/insightly-1/`
- [ ] All files staged successfully
- [ ] Verified with: `git status` (should show 5 new files under "Changes to be committed")
- [ ] No unexpected files included
- [ ] Ready to commit

---

## ✅ Phase 8: Creating Commit

- [ ] Created descriptive commit message
- [ ] Message includes:
  - [ ] "chore: Add insightly-1 rollup chain to registry"
  - [ ] Chain ID mentioned
  - [ ] Project type mentioned
  - [ ] Repository link included
  - [ ] Status mentioned
- [ ] Executed commit successfully
- [ ] Verified commit in log: `git log --oneline` (should show your commit)

---

## ✅ Phase 9: Pushing to Fork

- [ ] Verified upstream is correct: `git remote -v` (shows YOUR_USERNAME fork)
- [ ] Executed: `git push origin add-insightly-1-rollup`
- [ ] Push completed successfully
- [ ] No authentication errors
- [ ] Branch appears on GitHub fork

**Verification**:
- Visit: https://github.com/YOUR_USERNAME/initia-registry/branches
- Should see: `add-insightly-1-rollup` branch listed

---

## ✅ Phase 10: Creating Pull Request

- [ ] Visited: https://github.com/initia-labs/initia-registry
- [ ] Saw notification about recent push
- [ ] Clicked **"Compare & pull request"** button
- [ ] Verified base is: `initia-labs/initia-registry:main`
- [ ] Verified compare is: `YOUR_USERNAME/initia-registry:add-insightly-1-rollup`
- [ ] Title set to: "chore: Add insightly-1 rollup chain to registry"
- [ ] Description includes:
  - [ ] Overview of project
  - [ ] Chain ID: insightly-1
  - [ ] Project type
  - [ ] Status: Testnet
  - [ ] Repository link
  - [ ] Configuration status checklist
  - [ ] Features list
- [ ] Description is clear and professional
- [ ] Clicked **"Create pull request"**
- [ ] PR created successfully
- [ ] Can view PR at: https://github.com/initia-labs/initia-registry/pulls

---

## ✅ Phase 11: PR Review Waiting Period

- [ ] PR submitted successfully
- [ ] Can navigate to PR page
- [ ] Monitoring for comments from Initia team
- [ ] Waiting for review (24-48 hours typical)
- [ ] Email notifications enabled for PR updates

**What to watch for**:
- [ ] Initia team comments/feedback
- [ ] Requests for changes
- [ ] CI/CD checks (if any)
- [ ] Approval status

---

## ✅ Phase 12: Handling Review Feedback

If changes requested:

- [ ] Read all comments carefully
- [ ] Identified what needs to be changed
- [ ] Made necessary edits to files locally
- [ ] Tested JSON files again (valid syntax)
- [ ] Executed: `git add rollups/insightly-1/`
- [ ] Created new commit: `git commit -m "fix: Address review comments - [describe changes]"`
- [ ] Pushed updated commit: `git push origin add-insightly-1-rollup`
- [ ] PR automatically updated with new commit
- [ ] Replied to comments acknowledging changes
- [ ] Awaiting second review

---

## ✅ Phase 13: PR Merge

- [ ] PR approved by Initia team
- [ ] All review comments resolved
- [ ] PR shows "Approved" status
- [ ] Clicked **"Merge pull request"** (if you have permission)
  - OR - Initia team merged automatically
- [ ] Merge confirmed
- [ ] PR shows "Merged" status
- [ ] Branch shows as merged
- [ ] Changes appear in main branch

**Verification**:
```bash
# In your local repo
git fetch upstream
git log --oneline | head -5
# Your commit should appear in history
```

---

## ✅ Phase 14: Explorer Indexing

After merge, wait for indexing:

- [ ] Waited 5-10 minutes after merge
- [ ] Refreshed browser cache (Ctrl+Shift+Delete)
- [ ] Cleared cookies for explorer site
- [ ] Visited: https://scan.testnet.initia.xyz/insightly-1

---

## ✅ Phase 15: Final Verification on Explorer

- [ ] Chain page loaded successfully
- [ ] No "404 Not Found" error
- [ ] Chain displays:
  - [ ] Name: "Insightly - Social Prediction Markets"
  - [ ] Chain ID: insightly-1
  - [ ] Status: Testnet
  - [ ] Network overview
  - [ ] Validators section showing insightly-validator-1
  - [ ] Block information
- [ ] All links on chain page work
- [ ] Chain description displays correctly
- [ ] Website link works
- [ ] Endpoints are listed
- [ ] Can view chain statistics

---

## 🎉 Phase 16: Success & Next Steps

**Registration Complete!**

- [ ] Chain is visible on testnet explorer
- [ ] PR is merged
- [ ] Configuration is live
- [ ] Can now proceed to:
  - [ ] Deploy smart contracts movefiles
  - [ ] Connect frontend to chain endpoints
  - [ ] Test end-to-end workflows
  - [ ] Prepare for mainnet (if applicable)

---

## 📋 Quick Status Check

**Overall Progress**: ___ out of 90+ checkboxes completed

**Current Phase**: 
- [ ] Phase 1: Setup (Pre-Submission)
- [ ] Phase 2: Files
- [ ] Phase 3: Fork
- [ ] Phase 4: Clone
- [ ] Phase 5: Copy
- [ ] Phase 6: Branch
- [ ] Phase 7: Staging
- [ ] Phase 8: Commit
- [ ] Phase 9: Push
- [ ] Phase 10: PR
- [ ] Phase 11: Waiting
- [ ] Phase 12: Feedback (if needed)
- [ ] Phase 13: Merge
- [ ] Phase 14: Indexing
- [ ] Phase 15: Verification
- [ ] Phase 16: Success ✅

---

## 📞 Support

- **Stuck?** Re-read [GITHUB_SUBMISSION_GUIDE.md](GITHUB_SUBMISSION_GUIDE.md)
- **Error?** Check Troubleshooting section in guide
- **Questions?** Contact Initia Discord: https://discord.gg/initia

---

## ⏱️ Time Estimates

- Phase 1-10 (Submission): ~30 minutes
- Phase 11 (Review): 24-48 hours
- Phase 12 (If feedback): +1-4 hours
- Phase 13-15 (Merge & Verify): ~15 minutes
- **Total: 1-2 days**

---

**Last Updated**: March 27, 2026
**Status**: Ready for submission ✓
**Next Action**: Start with Phase 1 checklist below
