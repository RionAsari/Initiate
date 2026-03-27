# 📚 Insightly Documentation Index

Your complete setup documentation is organized and ready to use!

---

## 🎯 Start Here

### 1. **README_SETUP.md** ⭐ 
**What**: Quick overview of everything
**When**: First time understanding what's been done
**Read Time**: 5 minutes
**Contains**: Setup completion status, quick commands, next steps

### 2. **START_NODE.md** ⭐ 
**What**: How to run your node
**When**: Ready to start the node
**Read Time**: 3 minutes
**Contains**: One-command startup, verification, quick tips

---

## 📋 Detailed Guides

### 3. **NODE_CONFIGURATION.md**
**What**: Detailed node setup and configuration  
**When**: Need step-by-step instructions
**Read Time**: 15 minutes
**Contains**: 
- Node startup procedure
- Endpoint verification
- Block production monitoring
- Troubleshooting guide
- Common commands

### 4. **NODE_SETUP_COMPLETE.md**
**What**: Complete technical reference
**When**: Need comprehensive information
**Read Time**: 20 minutes
**Contains**:
- Full configuration summary
- All important files reference
- Performance notes
- Security considerations
- Complete workflow

### 5. **CHAIN_REGISTRATION.md**
**What**: How to register with Initia testnet
**When**: After local node is working
**Read Time**: 10 minutes
**Contains**:
- Registration process steps
- GitHub PR submission
- Explorer verification
- Troubleshooting registration

---

## 🔧 Setup Guides

### 6. **WINDOWS_SETUP.md**
**What**: Complete Windows + WSL2 installation
**When**: If you need to reinstall WSL2
**Read Time**: 20 minutes
**Contains**:
- WSL2 installation steps
- Go installation
- Initia CLI setup
- Isolated setup script

### 7. **QUICK_REFERENCE.md**
**What**: Commands cheat sheet
**When**: Looking for specific commands
**Read Time**: On-demand lookup
**Contains**:
- Common commands
- Troubleshooting solutions
- Configuration details
- Quick fixes

---

## 🧪 Automation Scripts

Located in `.initia/` directory:

### `.initia/run-node.sh`
**Purpose**: One-command node startup
**Usage**: `bash .initia/run-node.sh`
**Does**:
- Validates genesis
- Starts node
- Waits for response
- Shows status
- Provides verification commands

### `.initia/start-and-verify.sh`
**Purpose**: Comprehensive startup and verification
**Usage**: `bash .initia/start-and-verify.sh`
**Does**:
- Validates genesis
- Starts node
- Tests endpoints
- Verifies block production

### `.initia/configure-node.sh`
**Purpose**: Update node configuration
**Usage**: `bash .initia/configure-node.sh`
**Does**:
- Fixes node settings
- Configures RPC/API/gRPC
- Verifies configuration

### `.initia/setup-initia-rollup.sh`
**Purpose**: Complete chain initialization (already ran)
**Usage**: `bash .initia/setup-initia-rollup.sh`
**Does**:
- Installs dependencies
- Sets up Go
- Initializes chain
- Creates validator keys
- Configures genesis

---

## 📁 Configuration Files

### Root Directory
```
insightly-app/
├── .env                        Environment variables
├── README_SETUP.md            ← Setup overview
├── START_NODE.md              ← Quick start
├── NODE_CONFIGURATION.md      ← Detailed setup
├── NODE_SETUP_COMPLETE.md     ← Full reference
├── CHAIN_REGISTRATION.md      ← Initia registration
├── WINDOWS_SETUP.md           ← WSL2 guide
├── QUICK_REFERENCE.md         ← Cheat sheet
└── [documentation files above]
```

### .initia/ Directory  
```
.initia/
├── run-node.sh                Quick node startup
├── start-and-verify.sh        Full verification
├── configure-node.sh          Configuration utility
├── setup-initia-rollup.sh     Chain initialization
├── config.toml                Node configuration
├── app.toml                   App settings
├── init.sh                    Setup variables
└── submission.json            Initia submission data
```

### ~/.insightly/ (in WSL2)
```
.insightly/
├── config/
│   ├── config.toml            CometBFT configuration
│   ├── app.toml               Cosmos app configuration
│   ├── genesis.json           Genesis block config
│   ├── priv_validator_key.json Validator signing key
│   └── node_key.json          Node identifying key
├── data/                       Block data (persists)
├── keyring-test/              Test keys storage
└── logs/                       Node logs
```

---

## 🗺️ Quick Navigation

### I want to...

**Start my node**
→ Read: `START_NODE.md`
→ Run: `bash .initia/run-node.sh`

**Understand what was done**
→ Read: `README_SETUP.md`

**Get detailed setup instructions**
→ Read: `NODE_CONFIGURATION.md`

**Troubleshoot an issue**
→ Read: `NODE_CONFIGURATION.md` (Troubleshooting section)
→ Or: `QUICK_REFERENCE.md`

**Register with Initia**
→ Read: `CHAIN_REGISTRATION.md`

**Look up a command**
→ Read: `QUICK_REFERENCE.md`

**Reinstall WSL2**
→ Read: `WINDOWS_SETUP.md`

**Understand complete architecture**
→ Read: `NODE_SETUP_COMPLETE.md`

---

## 📊 Documentation by Use Case

### First-Time Setup
1. README_SETUP.md (overview)
2. START_NODE.md (quick start)
3. NODE_CONFIGURATION.md (if issues)

### Experienced User
1. START_NODE.md (or run run-node.sh directly)
2. Monitor with curl commands
3. Refer to QUICK_REFERENCE.md as needed

### Troubleshooting
1. NODE_CONFIGURATION.md (Troubleshooting section)
2. QUICK_REFERENCE.md (Common solutions)
3. Check node logs in terminal

### Production Preparation
1. NODE_SETUP_COMPLETE.md (security notes)
2. CHAIN_REGISTRATION.md (Initia registration)
3. QUICK_REFERENCE.md (commands reference)

### Learning Initia
1. WINDOWS_SETUP.md (environment)
2. NODE_CONFIGURATION.md (concepts)
3. NODE_SETUP_COMPLETE.md (architecture)

---

## 🔍 Files by Topic

### Installation & Setup
- WINDOWS_SETUP.md
- setup-initia-rollup.sh
- configure-node.sh

### Running Node
- START_NODE.md
- NODE_CONFIGURATION.md
- run-node.sh
- start-and-verify.sh

### Configuration Reference
- NODE_SETUP_COMPLETE.md
- config.toml
- app.toml
- genesis.json

### Commands & Troubleshooting
- NODE_CONFIGURATION.md
- QUICK_REFERENCE.md
- Various bash scripts

### Registration & Deployment
- CHAIN_REGISTRATION.md
- submission.json

---

## ⏱️ Reading Time Summary

| Document | Time | Priority |
|----------|------|----------|
| README_SETUP.md | 5 min | ⭐⭐⭐ |
| START_NODE.md | 3 min | ⭐⭐⭐ |
| NODE_CONFIGURATION.md | 15 min | ⭐⭐⭐ |
| NODE_SETUP_COMPLETE.md | 20 min | ⭐⭐ |
| QUICK_REFERENCE.md | Lookup | ⭐⭐ |
| CHAIN_REGISTRATION.md | 10 min | ⭐⭐ |
| WINDOWS_SETUP.md | 20 min | ⭐ |

**Total Minimum**: 8 minutes (README + START)
**Total Basic**: 23 minutes (Add NODE_CONFIGURATION)
**Total Comprehensive**: 68 minutes (Read everything)

---

## 🎯 Recommended Reading Order

### For Quick Start (Immediate)
```
1. README_SETUP.md        (What's been done)
2. START_NODE.md          (How to run it)
3. Run: bash .initia/run-node.sh
```

### For Complete Understanding (Today)
```
1. README_SETUP.md
2. START_NODE.md
3. NODE_CONFIGURATION.md
4. QUICK_REFERENCE.md
```

### For Deep Knowledge (This Week)
```
1. All of the above
2. NODE_SETUP_COMPLETE.md
3. CHAIN_REGISTRATION.md
4. Explore config files
```

### For Production (Before Mainnet)
```
1. NODE_SETUP_COMPLETE.md (Security section)
2. CHAIN_REGISTRATION.md
3. Research Cosmos validator best practices
4. Stress test your setup
```

---

## 💡 Usage Tips

### Tip 1: Keep Tabs Open
Have these bookmarked:
- START_NODE.md (startup)
- QUICK_REFERENCE.md (commands)
- NODE_CONFIGURATION.md (troubleshooting)

### Tip 2: Search Docs
```bash
# Search all docs for a keyword
grep -r "keyword" *.md
```

### Tip 3: Extract Commands
```bash
# Get all bash commands from docs
grep '^ *\`\`\`bash' *.md
```

### Tip 4: Use Ctrl+F
Most Markdown viewers support search (Ctrl+F to find text)

---

## 🚀 One-Liner Quickstart

```bash
wsl.exe bash -c 'cd /mnt/c/Users/Riun/Documents/Hackaton/Initiate/insightly-app && bash .initia/run-node.sh'
```

---

## ✅ What's Documented

- ✅ Installation process
- ✅ Configuration steps
- ✅ Node startup
- ✅ Endpoint verification
- ✅ Block production
- ✅ Common tasks
- ✅ Troubleshooting
- ✅ Registration process
- ✅ All commands needed
- ✅ Best practices
- ✅ Security notes
- ✅ File references

---

## 📞 If You Get Stuck

1. Check relevant doc above
2. Search for keyword: Ctrl+F
3. See troubleshooting sections
4. Check QUICK_REFERENCE.md
5. Review node logs
6. Ask on Initia Discord

---

## 🎓 Learning Resources

**In This Project**:
- Study the scripts: `.initia/*.sh`
- Review configs: `.initia/config.toml`
- Check genesis: `~/.insightly/config/genesis.json`

**External**:
- Initia Docs: https://docs.initia.xyz/
- Initia Discord: https://discord.gg/initia
- Cosmos Docs: https://docs.cosmos.network/

---

## 📝 Summary

This documentation package includes:
- **8 Markdown guides** (README, setup, config, reference)
- **4 Shell scripts** (automation for setup and startup)
- **3 Configuration files** (node, app, submission)
- **100+ commands** (documented and ready to use)
- **Troubleshooting** (common issues and solutions)
- **Links** (to external resources)

**Total Documentation**: ~15,000 words
**Total Scripts**: ~500 lines of code
**Time to Setup**: < 2 hours
**Time to Start Node**: < 5 minutes

---

## 🎉 Final Notes

Everything you need is in place. The documentation is comprehensive but starts simple.

**Start with**: `START_NODE.md` → `bash .initia/run-node.sh`

**Then explore**: Other docs as needed

**Questions?**: Check QUICK_REFERENCE.md first

---

**Created**: March 27, 2026
**Status**: Complete ✓
**Ready to Use**: Yes! ✅
