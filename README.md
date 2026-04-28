# TipsChain Ecosystem

Production-ready Web3 ecosystem for TipsChain blockchain including TipsWallet and TipsDEX.

## Architecture

```
tipschain-ecosystem/
├── apps/
│   ├── tipswallet/          # TipsWallet - User wallet interface
│   └── tipsdex/             # TipsDEX - Decentralized exchange
├── packages/
│   ├── tipschain-config/    # Shared chain configuration
│   ├── dex-core/            # DEX configuration & utilities
│   ├── ai-bridge-client/    # TipsChain-AI bridge intelligence
│   ├── wallet-core/         # Wallet core logic
│   ├── bridge-core/         # Bridge core logic
│   └── ui/                  # Shared UI components
├── temp_dex/                # Solidity contracts (DEX factory, router, pairs)
└── contracts/               # Legacy contracts (USDT migration)
```

## Tech Stack

- **Frontend**: React 18, TypeScript, Vite, Tailwind CSS
- **Web3**: viem, wagmi
- **Package Manager**: pnpm with workspaces
- **Build Tool**: Turborepo
- **Styling**: Tailwind CSS with custom glass morphism design

## Development

### Prerequisites

- Node.js >= 18.0.0
- pnpm >= 8.0.0

### Installation

```bash
pnpm install
```

### Development

```bash
# Start TipsWallet
pnpm dev:wallet

# Start TipsDEX
pnpm dev:dex
```

### Build

```bash
# Build all packages and apps
pnpm build

# Type check
pnpm typecheck

# Lint
pnpm lint
```

## Deployment

### Manual Deployment

```bash
# Linux/Mac
./deploy.sh

# Windows/PowerShell
./deploy.ps1
```

### Deployment Script Features

- Creates timestamped backups before deployment
- Deploys to `/var/www/wallet` and `/var/www/dex`
- Copies runtime-config.js for both apps
- Sets proper permissions (www-data:www-data)
- Tests and reloads Nginx
- Verifies deployment with health checks

## Configuration

### Environment Variables

Create `.env` files in `apps/tipswallet/` and `apps/tipsdex/`:

```bash
# TipsChain Network
VITE_TIPSCHAIN_CHAIN_ID=19251925
VITE_TIPSCHAIN_RPC_URL=https://rpc.tipschain.org
VITE_TIPSCHAIN_RPC_URL_FALLBACK=https://rpc2.tipschain.org
VITE_TIPSCHAIN_EXPLORER_URL=https://scan.tipschain.online

# Tokens
VITE_WTPC_ADDRESS=0xd2E9DFeB41428f0F6f719A74551AE20A431FA365
VITE_OFFICIAL_USCT_ADDRESS=
VITE_OFFICIAL_USDT_ADDRESS=

# DEX Contracts
VITE_TIPSDEX_FACTORY_ADDRESS=
VITE_TIPSDEX_ROUTER_ADDRESS=

# AI Bridge
VITE_TIPSCHAIN_AI_URL=
VITE_TIPSCHAIN_AI_ENABLED=false
VITE_TIPSCHAIN_AI_BRIDGE_MODE=advisory
```

### Runtime Configuration

Each app loads `runtime-config.js` before the main bundle for production configuration.

## Chain Information

- **Chain Name**: TipsChain
- **Chain ID**: 19251925 (0x125c2d5)
- **Native Coin**: Tips Coin (TPC)
- **RPC Primary**: https://rpc.tipschain.org
- **RPC Backup**: https://rpc2.tipschain.org
- **Explorer**: https://scan.tipschain.online
- **Wallet**: https://wallet.tipspay.org
- **DEX**: https://dex.tipspay.org

## Token Naming

**IMPORTANT**: Use `USCT` as the token symbol, NOT `USDTC`.

- Correct: USD Tips (USCT)
- Deprecated: USDTC (do not use in UI)

## Safe Disabled Mode

When official DEX contracts or token addresses are not configured:

- **Swap**: Disabled with clear message
- **Pools**: Shows "Official TipsDEX contracts not configured yet"
- **Tokens**: Shows "Official token migration pending"
- **Bridge**: Shows "TipsChain-AI bridge intelligence not configured"

This prevents fake liquidity, fake routes, and unsafe transactions.

## Security Features

- Advisory-only AI bridge (never signs transactions)
- Wallet confirmation required for all actions
- Explorer links for transaction verification
- No private key storage
- Proper chain ID validation
- RPC health monitoring with fallback

## Acceptance Tests

Run these after deployment:

```bash
# 1. Install dependencies
pnpm install

# 2. Type check
pnpm typecheck

# 3. Build
pnpm build

# 4. Lint
pnpm lint

# 5. Check RPC
curl -X POST https://rpc.tipschain.org \
  -H "Content-Type: application/json" \
  -d '{"jsonrpc":"2.0","method":"eth_chainId","params":[],"id":1}'

# 6. Check sites
curl -I https://wallet.tipspay.org
curl -I https://dex.tipspay.org
```

## License

Proprietary - TipsChain Ecosystem
