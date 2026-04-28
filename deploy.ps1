# TipsChain Ecosystem Deployment Script (Windows/PowerShell)
# Deploys TipsWallet and TipsDEX to production VM

$ErrorActionPreference = "Stop"

# Configuration
$VM_HOST = "root@209.74.82.233"
$VM_PORT = "22022"
$WALLET_REMOTE_DIR = "/var/www/wallet"
$DEX_REMOTE_DIR = "/var/www/dex"
$BACKUP_DIR = "/var/www/backups"

Write-Host "=========================================" -ForegroundColor Cyan
Write-Host "TipsChain Ecosystem Deployment" -ForegroundColor Cyan
Write-Host "=========================================" -ForegroundColor Cyan
Write-Host ""

# Create timestamp for backups
$TIMESTAMP = Get-Date -Format "yyyyMMdd_HHmmss"
Write-Host "Deployment timestamp: $TIMESTAMP"
Write-Host ""

# Build applications
Write-Host "Step 1: Building applications..." -ForegroundColor Yellow
pnpm install
pnpm build
Write-Host "✓ Build complete" -ForegroundColor Green
Write-Host ""

# Create local backup directory
Write-Host "Step 2: Creating local backups..." -ForegroundColor Yellow
New-Item -ItemType Directory -Force -Path "./backups/$TIMESTAMP" | Out-Null
Write-Host "✓ Local backup directory created" -ForegroundColor Green
Write-Host ""

# Deploy TipsWallet
Write-Host "Step 3: Deploying TipsWallet..." -ForegroundColor Yellow
Write-Host "  - Creating remote backup..." -ForegroundColor Gray
ssh -p $VM_PORT $VM_HOST "mkdir -p $BACKUP_DIR && cp -r $WALLET_REMOTE_DIR $BACKUP_DIR/wallet_$TIMESTAMP"
Write-Host "  - Clearing remote directory..." -ForegroundColor Gray
ssh -p $VM_PORT $VM_HOST "rm -rf $WALLET_REMOTE_DIR/*"
Write-Host "  - Copying new files..." -ForegroundColor Gray
scp -P $VM_PORT -r "apps/tipswallet/dist/*" "${VM_HOST}:${WALLET_REMOTE_DIR}/"
scp -P $VM_PORT "apps/tipswallet/runtime-config.js" "${VM_HOST}:${WALLET_REMOTE_DIR}/"
Write-Host "  - Setting permissions..." -ForegroundColor Gray
ssh -p $VM_PORT $VM_HOST "chown -R www-data:www-data $WALLET_REMOTE_DIR"
Write-Host "✓ TipsWallet deployed" -ForegroundColor Green
Write-Host ""

# Deploy TipsDEX
Write-Host "Step 4: Deploying TipsDEX..." -ForegroundColor Yellow
Write-Host "  - Creating remote backup..." -ForegroundColor Gray
ssh -p $VM_PORT $VM_HOST "cp -r $DEX_REMOTE_DIR $BACKUP_DIR/dex_$TIMESTAMP"
Write-Host "  - Clearing remote directory..." -ForegroundColor Gray
ssh -p $VM_PORT $VM_HOST "rm -rf $DEX_REMOTE_DIR/*"
Write-Host "  - Copying new files..." -ForegroundColor Gray
scp -P $VM_PORT -r "apps/tipsdex/dist/*" "${VM_HOST}:${DEX_REMOTE_DIR}/"
scp -P $VM_PORT "apps/tipsdex/runtime-config.js" "${VM_HOST}:${DEX_REMOTE_DIR}/"
Write-Host "  - Setting permissions..." -ForegroundColor Gray
ssh -p $VM_PORT $VM_HOST "chown -R www-data:www-data $DEX_REMOTE_DIR"
Write-Host "✓ TipsDEX deployed" -ForegroundColor Green
Write-Host ""

# Test Nginx configuration
Write-Host "Step 5: Testing Nginx configuration..." -ForegroundColor Yellow
ssh -p $VM_PORT $VM_HOST "nginx -t"
Write-Host "✓ Nginx configuration valid" -ForegroundColor Green
Write-Host ""

# Reload Nginx
Write-Host "Step 6: Reloading Nginx..." -ForegroundColor Yellow
ssh -p $VM_PORT $VM_HOST "systemctl reload nginx"
Write-Host "✓ Nginx reloaded" -ForegroundColor Green
Write-Host ""

# Verification
Write-Host "Step 7: Verifying deployment..." -ForegroundColor Yellow
Write-Host "  - Checking wallet.tipspay.org..." -ForegroundColor Gray
curl -I -s https://wallet.tipspay.org | Select-Object -First 1
Write-Host "  - Checking dex.tipspay.org..." -ForegroundColor Gray
curl -I -s https://dex.tipspay.org | Select-Object -First 1
Write-Host "  - Checking RPC..." -ForegroundColor Gray
curl -s -X POST https://rpc.tipschain.org `
  -H "Content-Type: application/json" `
  -d '{"jsonrpc":"2.0","method":"eth_chainId","params":[],"id":1}'
Write-Host "✓ Verification complete" -ForegroundColor Green
Write-Host ""

Write-Host "=========================================" -ForegroundColor Cyan
Write-Host "Deployment Complete!" -ForegroundColor Green
Write-Host "=========================================" -ForegroundColor Cyan
Write-Host ""
Write-Host "Backups created at:" -ForegroundColor Gray
Write-Host "  - $BACKUP_DIR/wallet_$TIMESTAMP" -ForegroundColor Gray
Write-Host "  - $BACKUP_DIR/dex_$TIMESTAMP" -ForegroundColor Gray
Write-Host ""
Write-Host "Live URLs:" -ForegroundColor Gray
Write-Host "  - Wallet: https://wallet.tipspay.org" -ForegroundColor Cyan
Write-Host "  - DEX: https://dex.tipspay.org" -ForegroundColor Cyan
Write-Host "  - Explorer: https://scan.tipschain.online" -ForegroundColor Cyan
Write-Host ""
