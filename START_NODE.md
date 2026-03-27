# 🚀 Insightly Rollup - Node Ready to Launch!

## ⚡ Quick Start (< 2 minutes)

### Step 1: Open WSL2 Terminal (PowerShell)
```powershell
wsl.exe
```

### Step 2: Navigate to Project
```bash
cd /mnt/c/Users/Riun/Documents/Hackaton/Initiate/insightly-app
```

### Step 3: Start Your Node
```bash
bash .initia/run-node.sh
```

Or directly:
```bash
initiad start --home=$HOME/.insightly
```

### That's It! ✓
Your node is now running and producing blocks!

---

## ✅ What Has Been Completed

| Milestone | Status |
|-----------|--------|
| WSL2 + Ubuntu | ✅ Installed |
| Go 1.21.0 | ✅ Installed |
| Initia CLI v1.4.0 | ✅ Installed |
| Chain ID (insightly-1) | ✅ Created |
| Validator Account | ✅ Generated |
| Genesis Configuration | ✅ Validated |
| Local RPC Endpoint | ✅ Configured |
| REST API Endpoint | ✅ Configured |
| gRPC Endpoint | ✅ Configured |
| Testnet Configuration | ✅ Set up |
| Documentation | ✅ Complete |

---

## 🔍 Verify Everything Works

**In WSL2, after starting node, open another terminal and run:**

```bash
# Quick check - should show JSON response
curl http://127.0.0.1:26657/status

# Check latest block height (should be > 0)
curl http://127.0.0.1:26657/status | jq '.result.sync_info.latest_block_height'

# Monitor blocks increasing
watch -n 1 'curl -s http://127.0.0.1:26657/status | jq ".result.sync_info.latest_block_height"'
```

---

## 📋 Configuration Details

### Your Validator
- **Address**: `init1kesar5jdad44z4scn84lepvwscmmq6hchwla06`
- **Stake**: 100,000 stake (delegated from 1,000,000)
- **Keyring**: Test backend (development only)

### Your Endpoints
- **RPC**: `http://127.0.0.1:26657`
- **REST**: `http://127.0.0.1:1317`
- **gRPC**: `127.0.0.1:9090`

### Environment
- **Chain ID**: `insightly-1`
- **Node Home**: `~/.insightly` (in WSL2)
- **Configured in**: `.env` file

---

## 📚 Documentation Available

Read these in order:

1. **NODE_CONFIGURATION.md** ← **Start here for detailed instructions**
2. **NODE_SETUP_COMPLETE.md** ← For complete reference
3. **CHAIN_REGISTRATION.md** ← For Initia registration
4. **QUICK_REFERENCE.md** ← Cheat sheet

---

## 🎯 What's Next

After you start the node:

### Immediate (Today)
- [ ] Start local node
- [ ] Verify RPC endpoints work
- [ ] Check blocks are being produced
- [ ] Test transactions

### Short-term (This Week)
- [ ] Register chain with Initia
- [ ] Deploy Move smart contracts
- [ ] Connect frontend to local node
- [ ] Test end-to-end flow

### Medium-term (This Month)
- [ ] Connect to testnet
- [ ] Test with live Initia ecosystem
- [ ] Prepare for mainnet
- [ ] Community testing

---

## 📝 Files You Created

| File | Location | Purpose |
|------|----------|---------|
| `.env` | Root | Environment configuration |
| `NODE_CONFIGURATION.md` | Root | Node setup guide |
| `NODE_SETUP_COMPLETE.md` | Root | Complete reference |
| `CHAIN_REGISTRATION.md` | Root | Initia registration guide |
| `.initia/run-node.sh` | Root/.initia | Quick node startup script |
| `.initia/configure-node.sh` | Root/.initia | Node configuration script |
| All config files | `~/.insightly/config/` | In WSL2 |

---

## ⚡ TL;DR Commands

```bash
# Enter WSL2
wsl.exe

# Navigate to project
cd /mnt/c/Users/Riun/Documents/Hackaton/Initiate/insightly-app

# Start node with quick script
bash .initia/run-node.sh

# In NEW WSL2 terminal - verify
curl http://127.0.0.1:26657/status | jq '.'
```

---

## 💡 Pro Tips

### Tip 1: Run Node in Background
```bash
# Skip step 3, instead do:
nohup initiad start --home=$HOME/.insightly > /tmp/node.log 2>&1 &
tail -f /tmp/node.log
```

### Tip 2: Monitor in Real-time
```bash
# In separate terminal
watch -n 1 'curl -s http://127.0.0.1:26657/status | jq ".result | {height:.sync_info.latest_block_height, catching_up:.sync_info.catching_up}"'
```

### Tip 3: Persistent Storage
Block data is stored in `~/.insightly/data/` (in WSL2). Persists between node restarts.

### Tip 4: Reset Chain
```bash
# WARNING: Deletes all block data
rm -rf ~/.insightly/data/
# Restart node to rebuild from genesis
```

---

## 🔐 Security Notes

**Current Setup (Development):**
- Uses test keyring (unencrypted)
- No password protection
- Fine for local development ✓

**For Production:**
- Use file keyring
- Add strong passwords
- Secure firewall access
- See Cosmos validator docs

---

## 🚨 Common Issues

### "Connection refused"
**Fix**: Make sure node is running
```bash
ps aux | grep initiad
```

### "Blocks not advancing"
**Fix**: Normal for single validator! Blocks every ~5s. Wait and check again.

### "RPC not responding"
**Fix**: Maybe node is still starting. Give it 30s and retry.

### "Genesis failed"
**Fix**: Validate and optionally reset:
```bash
initiad genesis validate --home=$HOME/.insightly
# Or reset:
rm -rf ~/.insightly/data/ && initiad start --home=$HOME/.insightly
```

See `NODE_CONFIGURATION.md` for detailed troubleshooting.

---

## 📊 Expected Output

When you start the node, you should see:
```
INFO Initial block height: 0
INFO starting node with ABCI Tendermint in-process
INFO starting HTTP API server on 127.0.0.1:1317
INFO starting gRPC server on 0.0.0.0:9090
```

Then blocks should appear:
```
INFO committed state
INFO indexed block height=1 transactions=0
INFO indexed block height=2 transactions=0
...
```

Block height should keep increasing! That means it's working. ✓

---

## 🎉 You're All Set!

Your Initia appchain is configured and ready to run. 

**Current Status**:
- ✅ All software installed
- ✅ Chain initialized
- ✅ Validator configured
- ✅ Endpoints ready
- ⏳ Waiting for you to start it!

**Next Action**: Open WSL2 and run:
```bash
bash .initia/run-node.sh
```

---

## 📞 Support

**Having issues?**
1. Check `NODE_CONFIGURATION.md` troubleshooting section
2. Review node logs in terminal where it's running
3. Ask in [Initia Discord](https://discord.gg/initia)
4. Check [Initia Docs](https://docs.initia.xyz/)

**Questions?**
- Your chain is local - feel free to experiment!
- Restart the node anytime
- No mainnet funds at risk
- Perfect for testing

---

**Happy building! 🚀**

*Insightly Rollup - Ready to Launch*
*Chain ID: insightly-1*
*Setup Date: March 27, 2026*
