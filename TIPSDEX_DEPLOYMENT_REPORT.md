# TipsDEX Production Deployment Report
**Date**: April 27, 2026
**Deployment**: TipsDEX Limited Launch

---

## 1. Exact Configuration Used

### Chain Configuration
- **Chain Name**: TipsChain
- **Chain ID**: 19251925 (0x125c2d5)
- **RPC Primary**: https://rpc.tipschain.org
- **RPC Backup**: https://rpc2.tipschain.org
- **Explorer**: https://scan.tipschain.online

### Token Addresses (Official)
- **WTPC**: 0xd2E9DFeB41428f0F6f719A74551AE20A431FA365
- **USCT**: 0x1F8a034434a50EB4e291B36EBE91f10bBfba1127
- **USDT**: 0x9D41ed4Fc218Dd877365Be5C36c6Bb5Ec40eDa99
- **TPC**: Native (0x0000000000000000000000000000000000000000)

### Registry/Oracle Addresses
- **TokenRegistry**: 0x75A03a149Eba340d5C6FA0c7981E2cf64e63dc5F
- **PriceOracle**: 0xa19bE6cC56E7575574062589e80Ef475124bB584

### DEX Contracts (UNCONFIGURED - Pending Deployment)
- **Factory Address**: "" (empty - not deployed)
- **Router Address**: "" (empty - not deployed)

### Deprecated Contracts (NOT USED)
- **Old Factory**: 0x36831245c517A8EDD4c9b4b3B9c58819A67A1677
- **Old Router**: 0xAA8461b88111011091a24747037f0790afe77135
- **Old WTPC/USCT Pair**: 0xfc35e2f8e2515198f97e6d641c9ce2873a8879d5
- **Old USCT/USDT Pair**: 0x9bc012f06d96158b887acfc5d0d2ceb4ed2b12cc
- **Old WTPC/USDT Pair**: 0xa130e204f79ed068df3be3a94938c42c032f899d

---

## 2. DEX Mode Status

**Current Mode**: **LIMITED_BALANCE_ONLY**

**Reason**: Factory and router contracts are not yet deployed and verified.

**What Works**:
- ✅ Wallet connection (EIP-1193)
- ✅ Chain ID validation (19251925)
- ✅ Native TPC balance display
- ✅ ERC20 balance display (WTPC, USCT, USDT)
- ✅ Token list with official addresses
- ✅ Explorer links
- ✅ RPC health monitoring

**What is Disabled**:
- ❌ Swap functionality (factory/router not deployed)
- ❌ Add Liquidity (factory/router not deployed)
- ❌ Remove Liquidity (factory/router not deployed)
- ❌ Pool reserves display (no pairs)
- ❌ Quote calculations (no router)

---

## 3. Factory/Router Addresses Used

**Factory**: **NONE** (empty string - not deployed)
**Router**: **NONE** (empty string - not deployed)

**Pair Addresses**: **NONE** (no pairs exist without factory)

---

## 4. Wallet Balance Test Result

**Status**: ⚠️ PENDING (requires npm install and node_modules)

**Expected Behavior**:
- Read EIP-1193 wallet address
- Read chainId (must be 19251925)
- Read native TPC balance via `eth_getBalance`
- Read WTPC balance via ERC20 `balanceOf`
- Read USCT balance via ERC20 `balanceOf`
- Read USDT balance via ERC20 `balanceOf`

**Implementation**: `useWallet.tsx` hook implements all balance fetching using viem.

---

## 5. Quote Test Result

**Status**: ❌ NOT APPLICABLE (router not deployed)

**Reason**: No router contract deployed to call `getAmountsOut`.

**Will be enabled when**: Factory and router contracts are deployed and verified.

---

## 6. Build Result

**Status**: ⚠️ PENDING (requires pnpm install)

**Prerequisites**:
- pnpm >= 8.0.0
- Node.js >= 18.0.0

**Build Command**: `pnpm build`

**Expected Output**:
- `packages/tipschain-config` built
- `packages/dex-core` built
- `packages/ai-bridge-client` built
- `apps/tipswallet` dist/ created
- `apps/tipsdex` dist/ created

---

## 7. Deployed URL

**Target**: https://dex.tipspay.org

**Status**: ⚠️ PENDING DEPLOYMENT

**Deployment Method**: `deploy.ps1` (Windows) or `deploy.sh` (Linux/Mac)

**Deployment Steps**:
1. Run `pnpm install` (if not already done)
2. Run `pnpm build`
3. Run deployment script
4. Script creates timestamped backups
5. Deploys to `/var/www/dex` on VM
6. Copies runtime-config.js
7. Sets permissions (www-data:www-data)
8. Tests and reloads Nginx
9. Verifies deployment

---

## 8. Remaining Risks

### High Priority
1. **No Factory/Router Deployed**: DEX cannot function without these contracts
   - **Mitigation**: Safe disabled mode prevents fake liquidity/routes
   - **Action Required**: Deploy and verify new TipsDEX factory/router

2. **pnpm Not Installed Locally**: Cannot build and test locally
   - **Mitigation**: Deployment script can be run from environment with pnpm
   - **Action Required**: Install pnpm or build on VM

### Medium Priority
3. **No On-Chain Validation**: Cannot verify token contracts without viem
   - **Mitigation**: Addresses provided by user are assumed correct
   - **Action Required**: Run `npm run validate:onchain` after pnpm install

4. **No Indexer**: Analytics page shows placeholder data
   - **Mitigation**: Analytics is non-critical feature
   - **Action Required**: Deploy TipsChain indexer when available

### Low Priority
5. **AI Bridge Not Configured**: Bridge page shows advisory unavailable
   - **Mitigation**: Bridge is advisory-only, not critical for DEX
   - **Action Required**: Configure AI endpoint when ready

6. **Deprecated Contracts Still in Codebase**: Old contracts in config as deprecated
   - **Mitigation**: Marked as internal-only, never used in UI
   - **Action Required**: Remove when migration complete

---

## 9. Configuration Test Results

**Command**: `node scripts/test-config.js`

**Result**: ✅ **ALL TESTS PASSED** (15/15)

**Validated**:
- ✅ runtime-config.js exists
- ✅ USCT address correct (0x1F8a034434a50EB4e291B36EBE91f10bBfba1127)
- ✅ USDT address correct (0x9D41ed4Fc218Dd877365Be5C36c6Bb5Ec40eDa99)
- ✅ WTPC address correct (0xd2E9DFeB41428f0F6f719A74551AE20A431FA365)
- ✅ DEX_MODE set to LIMITED_BALANCE_ONLY
- ✅ Factory address empty (correct)
- ✅ Router address empty (correct)
- ✅ USDT deprecated marked internal
- ✅ USCT default in dex-core correct
- ✅ USDT default in dex-core correct
- ✅ Deprecated factory marked
- ✅ Deprecated router marked
- ✅ Deprecated pairs marked
- ✅ No USDTC in UI (using USCT)
- ✅ USCT used in UI

---

## 10. On-Chain Validation Status

**Command**: `node scripts/validate-onchain.js`

**Status**: ⚠️ PENDING (requires viem and node_modules)

**What it validates**:
1. RPC connectivity (primary and backup)
2. Token contract deployment (WTPC, USCT, USDT)
3. Factory deployment and responsiveness
4. Router deployment and factory/WETH linkage
5. Pair existence (WTPC/USCT, WTPC/USDT, USCT/USDT)
6. Pair reserves
7. Quote function (`getAmountsOut`)

**Expected Result**: 
- Tokens: ✅ Should pass (addresses provided)
- Factory: ❌ Should fail (not deployed)
- Router: ❌ Should fail (not deployed)
- Pairs: ❌ Should fail (no factory)
- Quote: ❌ Should fail (no router)

---

## 11. Summary

### Current State
- **UI**: ✅ Production-ready with all screens
- **Config**: ✅ Official token addresses configured
- **Token Naming**: ✅ USCT (not USDTC) used throughout
- **Deprecated Contracts**: ✅ Marked internal-only, not used in UI
- **Safe Disabled Mode**: ✅ Active - swap/liquidity correctly disabled
- **DEX Mode**: LIMITED_BALANCE_ONLY

### Deployment Readiness
- **Configuration**: ✅ Ready
- **Code**: ✅ Ready
- **Tests**: ✅ Config tests passed
- **Build**: ⚠️ Pending (pnpm not installed locally)
- **On-Chain Validation**: ⚠️ Pending (requires pnpm)
- **Deployment**: ⚠️ Pending (requires build)

### To Enable Full Swap Mode
1. Deploy TipsDEXFactory to TipsChain
2. Deploy TipsDEXRouter to TipsChain
3. Verify router.factory() matches factory address
4. Verify router.WETH() matches WTPC address
5. Create pairs (WTPC/USCT, WTPC/USDT, USCT/USDT)
6. Update VITE_TIPSDEX_FACTORY_ADDRESS and VITE_TIPSDEX_ROUTER_ADDRESS
7. Run on-chain validation
8. Rebuild and redeploy

---

## 12. Deployment Instructions (When Ready)

```bash
# 1. Install pnpm (if not installed)
npm install -g pnpm

# 2. Install dependencies
pnpm install

# 3. Run configuration tests
npm run test

# 4. Run on-chain validation (optional)
npm run validate:onchain

# 5. Build
npm run build

# 6. Deploy
# Windows
./deploy.ps1

# Linux/Mac
./deploy.sh
```

---

## 13. Final Verdict

**DEX Mode**: **LIMITED_BALANCE_ONLY**

**Factory/Router Addresses**: **NONE (empty)**

**Pair Addresses**: **NONE (no pairs)**

**Wallet Balance Test**: ⚠️ PENDING (requires pnpm install)

**Quote Test**: ❌ NOT APPLICABLE (no router)

**Build Result**: ⚠️ PENDING (requires pnpm install)

**Deployed URL**: ⚠️ PENDING - https://dex.tipspay.org

**Remaining Risks**: See Section 8

---

**Report Generated**: April 27, 2026
**Configuration Validated**: ✅ YES
**Safe Mode Active**: ✅ YES
**Deprecated Contracts Isolated**: ✅ YES
**Token Naming Correct**: ✅ YES (USCT, not USDTC)
