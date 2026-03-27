# Insightly - Social Prediction Markets for Friend Groups

> Built on Initia for the INITIATE Hackathon 2026

## Overview

Insightly is a social-first prediction market platform designed for friend groups and communities. Built as a dedicated Initia appchain/rollup, Insightly enables users to create and participate in real-world prediction markets together with flexible risk levels.

### Key Features
- 🤝 **Social Groups**: Create private prediction markets for your friend groups
- 🎯 **Flexible Risk**: Choose between High Risk (full principal) or DeFi Yield Only (risk-free principal)
- ⚡ **Gasless Voting**: Seamless YES/NO predictions via InterwovenKit session UX
- 👤 **Human Identity**: Initia Usernames (.init) for readable participant names
- 📊 **Real-time Yield**: Live yield counter for DeFi Yield Only markets
- 🏆 **Transparent Rewards**: Automatic reward distribution via smart contracts

## Project Structure

```
insightly-app/
├── contracts/              # Move smart contracts
│   ├── sources/
│   │   ├── group_registry.move
│   │   ├── market_factory.move
│   │   ├── vault_manager.move
│   │   └── reward_distributor.move
│   └── Move.toml
├── frontend/               # React.js TypeScript frontend
│   ├── App.tsx
│   ├── package.json
│   └── playwright.config.ts
├── docs/                   # Documentation
├── .github/workflows/      # CI/CD pipelines
├── .initia/                # Initia node configuration
│   └── submission.json
└── .env.example            # Environment variables template
```

## Quick Start

### Prerequisites
- Node.js 18+
- Move CLI
- Initia CLI
- Git

### Installation

```bash
# Clone the repository
git clone https://github.com/YOUR_ORG/insightly-app.git
cd insightly-app

# Copy environment template
cp .env.example .env

# Install frontend dependencies
cd frontend
npm install

# Install Move CLI (if not already installed)
cd ../contracts
# Follow Initia docs: https://docs.initia.xyz/

# Return to root
cd ..
```

### Local Development

#### 1. Start Initia Local Node
```bash
# Initialize the chain (run once)
bash .initia/init.sh

# Start the node
initiad start
```

#### 2. Build Smart Contracts
```bash
cd contracts
move build
move test
cd ..
```

#### 3. Start Frontend
```bash
cd frontend
npm run dev
```

Visit `http://localhost:5173` in your browser.

## Smart Contracts

### Modules

- **GroupRegistry**: Manages group creation, membership, and resolver assignment
- **MarketFactory**: Creates and manages prediction markets
- **VaultManager**: Holds and manages staked tokens in escrow
- **RewardDistributor**: Calculates and distributes rewards to winners

### Deployment

```bash
cd contracts
move build
move publish --network testnet
```

## Frontend Architecture

Built with React 18, TypeScript, and Tailwind CSS:

- **Landing Page**: Public marketing entry point
- **Home Dashboard**: User's personal hub and activity feed
- **Markets Tab**: Browse and create prediction markets
- **Groups Tab**: Manage and join friend groups
- **Profile Tab**: View statistics and activity history

### Key Technologies
- `@initia/interwovenkit-react`: Wallet integration & sessions
- `zustand`: State management
- `tailwindcss`: Styling
- `vite`: Build tooling

## Testing

### Smart Contract Tests
```bash
cd contracts
move test
```

### Frontend E2E Tests
```bash
cd frontend
npm run test
npm run test:ui  # Interactive mode
```

### Manual Testing
```bash
# Lint
npm run lint

# Type check
npm run type-check

# Build
npm run build
```

## CI/CD Pipelines

GitHub Actions workflows configured for:

- **move-build.yml**: Smart contract compilation and testing on every push
- **frontend-test.yml**: Frontend build and E2E tests
- **playwright-test.yml**: Dedicated Playwright test suite

Workflows run on:
- `push` to `main` and `develop`
- Pull requests to `main` and `develop`

## Environment Configuration

Key environment variables in `.env`:

```env
VITE_INITIA_CHAIN_ID=insightly-1
VITE_INITIA_RPC_ENDPOINT=http://localhost:26657
VITE_TESTNET_RPC=https://rpc.testnet.initia.xyz:443
```

See `.env.example` for full configuration options.

## Initia Features Used

✅ **InterwovenKit Integration** - Wallet connection and gasless transaction sessions  
✅ **Initia Usernames (.init)** - Human-readable identity throughout the app  
✅ **Interwoven Bridge** - Planned for v2 multi-chain asset support  
✅ **Appchain/Rollup Deployment** - Custom Initia rollup with full UX control  

## Deployment

### Testnet Deployment

```bash
# Deploy smart contracts
cd contracts
move publish --network testnet --gas-budget 100000

# Deploy frontend
cd ../frontend
npm run build
# Deploy build/ directory to Vercel, IPFS, or your hosting provider
```

### Configuration
- **Testnet Chain ID**: `initia-1`
- **Testnet RPC**: `https://rpc.testnet.initia.xyz:443`
- **Explorer**: `https://testnet.explorer.initia.xyz/`

## Development Roadmap

### MVP (Hackathon - April 2026)
- ✅ Core prediction flow (create group → create market → vote → claim)
- ✅ Both risk modes (High Risk & DeFi Yield Only)
- ✅ Trusted resolver for market outcomes
- ✅ InterwovenKit integration
- ✅ Initia Usernames support

### v1.1 (Post-Hackathon)
- 🔄 Decentralized oracle integration
- 🔄 Yield protocol integration (real yield generation)
- 🔄 Public market discovery
- 🔄 Community leaderboards

### v2.0 (Future)
- 📋 DAO governance module
- 📋 NFT badges & achievements
- 📋 Subscription monetization
- 📋 Multi-language support

## Contributing

Contributions welcome! Please follow these guidelines:

1. Fork the repository
2. Create a feature branch (`git checkout -b feature/amazing-feature`)
3. Commit your changes (`git commit -m 'Add amazing feature'`)
4. Push to the branch (`git push origin feature/amazing-feature`)
5. Open a Pull Request

## Security

- All fund custody managed exclusively by Move smart contracts
- Principal isolation in DeFi Yield Only mode guarantees user safety
- Full audit planned before mainnet launch
- Resource-safety properties of Move language prevent reentrancy attacks

## Support

- 📚 **Documentation**: See `/docs` folder
- 💬 **Discord Community**: [Join our Discord](https://discord.gg/YOUR_INVITE)
- 🐛 **Bug Reports**: GitHub Issues
- 💡 **Feature Requests**: GitHub Discussions

## License

Apache 2.0 - See LICENSE file for details

## Hackathon Submission

**Submission Date**: April 15, 2026 (11:00 PM UTC)  
**Hackathon**: INITIATE by DoraHacks  
**Track**: DeFi  
**Platform**: Initia Network (Appchain/Rollup)  

### Required Deliverables
- ✅ Submission `.initia/submission.json`
- ✅ README.md (this file)
- ✅ Testnet deployment with registered Chain ID
- ✅ Demo video showcasing end-to-end user flow
- ✅ All source code on public GitHub

---

**Built with ❤️ for the INITIATE Hackathon 2026**
