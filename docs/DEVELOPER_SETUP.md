# Insightly Developer Setup

## System Requirements

- **OS**: macOS, Linux, or Windows (WSL2)
- **Node.js**: 18.x or higher
- **Rust**: Latest stable (for Move CLI compilation)
- **Git**: Latest version
- **RAM**: 4GB minimum (8GB recommended)
- **Disk Space**: 5GB minimum

## Installation Guide

### 1. Clone Repository

```bash
git clone https://github.com/YOUR_ORG/insightly-app.git
cd insightly-app
```

### 2. Install Move CLI

```bash
# On Linux/macOS
curl -sSL https://raw.githubusercontent.com/move-language/move/main/install.sh | bash

# On Windows (WSL2)
# Follow the Linux installation

# Verify
move --version
```

### 3. Install Initia CLI

```bash
# Pre-built binary (recommended)
wget https://github.com/initia-labs/initia/releases/download/v0.1.0/initia_linux_amd64
chmod +x initia_linux_amd64
sudo mv initia_linux_amd64 /usr/local/bin/initiad

# Or build from source
git clone https://github.com/initia-labs/initia
cd initia
make install
```

### 4. Install Node Dependencies

```bash
# Frontend
cd frontend
npm install

# Return to root
cd ..
```

### 5. Environment Setup

```bash
# Copy environment template
cp .env.example .env

# Edit .env with your values
# See .env.example for all available options
```

## Development Workflow

### Start Development Environment

```bash
# Terminal 1: Start Initia node
bash .initia/init.sh
initiad start

# Terminal 2: Build and watch contracts
cd contracts
move build
# Or use your IDE's build watcher

# Terminal 3: Start frontend dev server
cd frontend
npm run dev
```

### Common Commands

```bash
# Smart Contracts
cd contracts
move build              # Compile contracts
move test              # Run tests
move fmt               # Format code
move fmt --check       # Check formatting
move test --verbose    # Detailed test output

# Frontend
cd frontend
npm run dev            # Start dev server at http://localhost:5173
npm run build          # Production build
npm run lint           # ESLint check
npm run type-check     # TypeScript type checking
npm run test           # Playwright E2E tests
npm run test:ui        # Interactive test UI
```

### Hot Reload

- **Frontend**: Automatic hot reload with Vite
- **Contract Tests**: Re-run with `move test` when files change

## Code Organization

### Smart Contracts (`/contracts/sources/`)

- `group_registry.move` - Group management
- `market_factory.move` - Market creation and lifecycle
- `vault_manager.move` - Token escrow and stake management
- `reward_distributor.move` - Reward calculation and distribution

### Frontend (`/frontend/src/`)

Structure follows React pattern:
```
src/
├── components/      # Reusable React components
├── pages/          # Full page components
├── hooks/          # Custom React hooks
├── store/          # Zustand state management
├── types/          # TypeScript type definitions
├── utils/          # Helper functions
├── App.tsx         # Root component
└── main.tsx        # Entry point
```

## Testing

### Smart Contract Unit Tests

```bash
cd contracts
move test

# Run specific test
move test module_name

# With verbose output
move test--verbose
```

### Frontend E2E Tests

```bash
cd frontend

# Run all tests
npm run test

# Run in browser
npm run test:ui

# Debug mode
npm run test:debug
```

### Manual Testing Checklist

- [ ] Can connect wallet via InterwovenKit
- [ ] Can create a group
- [ ] Can create a market
- [ ] Can vote YES/NO on a market
- [ ] Can resolve market (as resolver)
- [ ] Can claim rewards
- [ ] Profile shows correct statistics

## IDE Setup

### VSCode (Recommended)

Extensions:
- Move (move-language)
- Rust Analyzer
- ES7+ React/Redux/React-Native snippets
- Tailwind CSS IntelliSense
- TypeScript Vue Plugin

Settings (`settings.json`):
```json
{
  "editor.formatOnSave": true,
  "[move]": {
    "editor.formatOnSave": false
  },
  "typescript.tsdk": "frontend/node_modules/typescript/lib"
}
```

### IntelliJ IDEA

- Rust plugin
- TypeScript plugin
- Tailwind CSS plugin

## Git Workflow

```bash
# Create feature branch
git checkout -b feature/my-feature

# Make changes and commit
git add .
git commit -m "Add my feature"

# Push and open PR
git push origin feature/my-feature

# After PR approval and merge
git checkout main
git pull origin main
git branch -d feature/my-feature
```

## Debugging

### Contract Debugging

```bash
# Add verbose output to Move code
assert!(condition, 1: "Error message");

# Run with verbose output
move test --verbose
```

### Frontend Debugging

```bash
# In browser DevTools
console.log(...)        // Console logging
debugger;               // Set breakpoint

# With Playwright
npm run test:debug      # Step through tests
```

### Network Debugging

```bash
# Check node status
curl http://localhost:26657/status

# Query account
initiad query auth account YOUR_ADDRESS --node=http://localhost:26657

# Check transactions
initiad query tx TXHASH --node=http://localhost:26657
```

## Performance Tips

1. **Contract optimization**
   - Minimize state reads/writes
   - Use vector operations efficiently
   - Pre-compute when possible

2. **Frontend optimization**
   - Code splitting with React.lazy
   - Image optimization
   - Zustand selectors for state slicing

3. **Testing speed**
   - Use test:ui for development
   - Parallel test execution (enabled by default)
   - Playwright headed mode off for CI

## Troubleshooting

| Issue | Solution |
|-------|----------|
| `move: command not found` | Add to PATH: `export PATH=$PATH:$HOME/.move/bin` |
| `initiad: command not found` | Reinstall or check binary location |
| `npm install fails` | Clear cache: `npm cache clean --force && npm install` |
| `Port 26657 in use` | Kill process: `lsof -ti:26657 \| xargs kill -9` |
| `Wallet connection fails` | Clear browser storage, restart dev server |

## Additional Resources

- [Initia Documentation](https://docs.initia.xyz)
- [Move Language Book](https://move-language.github.io/move/)
- [React Documentation](https://react.dev)
- [Tailwind CSS Docs](https://tailwindcss.com/docs)
- [Playwright Docs](https://playwright.dev)

---

For additional questions, check our [GitHub Issues](https://github.com/YOUR_ORG/insightly-app/issues) or join our [Discord community](https://discord.gg/YOUR_INVITE).
