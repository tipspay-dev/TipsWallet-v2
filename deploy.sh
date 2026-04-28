#!/bin/bash

# TipsChain Ecosystem Deployment Script
# Deploys TipsWallet and TipsDEX to production VM

set -e

# Configuration
VM_HOST="root@209.74.82.233"
WALLET_REMOTE_DIR="/var/www/wallet"
DEX_REMOTE_DIR="/var/www/dex"
BACKUP_DIR="/var/www/backups"

echo "========================================="
echo "TipsChain Ecosystem Deployment"
echo "========================================="
echo ""

# Create timestamp for backups
TIMESTAMP=$(date +%Y%m%d_%H%M%S)
echo "Deployment timestamp: $TIMESTAMP"
echo ""

# Build applications
echo "Step 1: Building applications..."
pnpm install
pnpm build
echo "✓ Build complete"
echo ""

# Create local backup directory
echo "Step 2: Creating local backups..."
mkdir -p ./backups/$TIMESTAMP
echo "✓ Local backup directory created"
echo ""

# Deploy TipsWallet
echo "Step 3: Deploying TipsWallet..."
echo "  - Creating remote backup..."
ssh $VM_HOST "mkdir -p $BACKUP_DIR && cp -r $WALLET_REMOTE_DIR $BACKUP_DIR/wallet_$TIMESTAMP"
echo "  - Clearing remote directory..."
ssh $VM_HOST "rm -rf $WALLET_REMOTE_DIR/*"
echo "  - Copying new files..."
scp -r apps/tipswallet/dist/* $VM_HOST:$WALLET_REMOTE_DIR/
echo "  - Copying runtime-config.js..."
scp apps/tipswallet/runtime-config.js $VM_HOST:$WALLET_REMOTE_DIR/
echo "  - Setting permissions..."
ssh $VM_HOST "chown -R www-data:www-data $WALLET_REMOTE_DIR"
echo "✓ TipsWallet deployed"
echo ""

# Deploy TipsDEX
echo "Step 4: Deploying TipsDEX..."
echo "  - Creating remote backup..."
ssh $VM_HOST "cp -r $DEX_REMOTE_DIR $BACKUP_DIR/dex_$TIMESTAMP"
echo "  - Clearing remote directory..."
ssh $VM_HOST "rm -rf $DEX_REMOTE_DIR/*"
echo "  - Copying new files..."
scp -r apps/tipsdex/dist/* $VM_HOST:$DEX_REMOTE_DIR/
echo "  - Copying runtime-config.js..."
scp apps/tipsdex/runtime-config.js $VM_HOST:$DEX_REMOTE_DIR/
echo "  - Setting permissions..."
ssh $VM_HOST "chown -R www-data:www-data $DEX_REMOTE_DIR"
echo "✓ TipsDEX deployed"
echo ""

# Test Nginx configuration
echo "Step 5: Testing Nginx configuration..."
ssh $VM_HOST "nginx -t"
echo "✓ Nginx configuration valid"
echo ""

# Reload Nginx
echo "Step 6: Reloading Nginx..."
ssh $VM_HOST "systemctl reload nginx"
echo "✓ Nginx reloaded"
echo ""

# Verification
echo "Step 7: Verifying deployment..."
echo "  - Checking wallet.tipspay.org..."
curl -I -s https://wallet.tipspay.org | head -n 1
echo "  - Checking dex.tipspay.org..."
curl -I -s https://dex.tipspay.org | head -n 1
echo "  - Checking RPC..."
curl -s -X POST https://rpc.tipschain.org \
  -H "Content-Type: application/json" \
  -d '{"jsonrpc":"2.0","method":"eth_chainId","params":[],"id":1}' | grep -o '"result":"[^"]*"' || echo "RPC check failed"
echo "✓ Verification complete"
echo ""

echo "========================================="
echo "Deployment Complete!"
echo "========================================="
echo ""
echo "Backups created at:"
echo "  - $BACKUP_DIR/wallet_$TIMESTAMP"
echo "  - $BACKUP_DIR/dex_$TIMESTAMP"
echo ""
echo "Live URLs:"
echo "  - Wallet: https://wallet.tipspay.org"
echo "  - DEX: https://dex.tipspay.org"
echo "  - Explorer: https://scan.tipschain.online"
echo ""
