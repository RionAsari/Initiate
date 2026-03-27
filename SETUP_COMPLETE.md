🚀 Insightly-1 Rollup - Setup Complete ✓
Setup Summary (Completed March 27, 2026)

Your Insightly rollup chain is now successfully running and producing blocks.

⚙️ Configuration Details
Chain ID:              insightly-1
Node Moniker:          insightly-validator-1
Home Directory:        ~/.insightly
Validator Address:     init1dxr77dj37s9vy4g2h5kg9882kwxpa7qng5l7h0
Denom:                 uinit
Initial Stake:         500000000000 uinit
Genesis Balance:       1000000000000 uinit
🔑 Generated Keys
Key Name: validator
Address: init1dxr77dj37s9vy4g2h5kg9882kwxpa7qng5l7h0
Keyring Backend: test
Key Store Location: ~/.insightly/keyring-test/
🧬 Genesis Configuration (Fixed)
✅ Chain initialized
✅ Genesis account added with uinit (correct denom)
✅ Validator funded in genesis
✅ Genesis transaction (gentx) created
✅ Genesis transactions collected
✅ Chain successfully started
🚀 Current Status (IMPORTANT)

✅ Node running
✅ Producing blocks continuously
✅ Validator active
✅ No critical errors

Example log:

height=12
finalized block
committed state
▶️ Running Your Node
initiad start --home ~/.insightly
🔍 Verify Node is Running
# Node status
curl http://localhost:26657/status

# Latest block
curl http://localhost:26657/block

# Check balance
initiad query bank balances init1dxr77dj37s9vy4g2h5kg9882kwxpa7qng5l7h0

# Check validators
initiad query mstaking validators
🌐 Endpoints
Service	Endpoint	Port
RPC	http://127.0.0.1:26657
	26657
P2P	tcp://127.0.0.1:26656	26656
REST	http://127.0.0.1:1317
	1317
gRPC	0.0.0.0:9090	9090
💸 Transactions (UPDATED)

⚠️ IMPORTANT: gunakan uinit, bukan stake

initiad tx bank send validator init1TARGET_ADDRESS 1000uinit \
  --chain-id insightly-1 \
  --keyring-backend test \
  --home ~/.insightly \
  -y
🧠 Common Issues (Yang tadi kejadian)
❌ Wrong Denomination
invalid coin denomination: stake

✔ Fix: gunakan uinit

❌ Account Not in Genesis
account does not have a balance

✔ Fix:

initiad genesis add-genesis-account <address> 1000000000000uinit
❌ Wrong Home Directory
~/.initia vs ~/.insightly

✔ Fix: selalu pakai:

--home ~/.insightly
⚠️ Warning (Safe to Ignore)
oracle returned nil prices

👉 Artinya:

Oracle module aktif
Tidak ada price feed

✔ Aman untuk local/testnet

📂 Key Files
File	Location
Genesis	~/.insightly/config/genesis.json
Config	~/.insightly/config/config.toml
App Config	~/.insightly/config/app.toml
Validator Key	~/.insightly/config/priv_validator_key.json
Keyring	~/.insightly/keyring-test/
🛠️ Useful Commands
Query
initiad query bank balances <addr>
initiad query mstaking validators
Node
# Stop
pkill -f initiad

# Monitor block
watch -n 1 curl -s http://localhost:26657/status
🔥 What You Have Now

You successfully built:

✅ Custom Initia rollup chain
✅ Running validator
✅ Working local blockchain
✅ Ready RPC endpoint
✅ Ready for dApp integration
🚀 Next Steps (For Insightly Project)

Sekarang kamu bisa lanjut ke:

1. Connect Frontend
RPC: http://localhost:26657
Build UI (Flutter / React)
2. Build Prediction Logic
Market creation
Bet system
Settlement logic
3. Deploy Move Module (Advanced)
Custom logic on-chain
Escrow / prediction system
4. Register to Initia Testnet
Push repo
Submit ke registry
🧠 Final Insight

Masalah kamu tadi cuma 3 hal krusial:

Denom salah (stake ❌ → uinit ✅)
Genesis balance belum ada
Home directory beda

👉 Sekarang semuanya sudah 100% beres

📅 Metadata
Chain Initialized: March 27, 2026
Status: RUNNING ✅
Blocks: Producing
Validator: Active