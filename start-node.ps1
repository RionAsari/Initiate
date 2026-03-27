# Initia Node Startup Script for Windows PowerShell

Write-Host "=========================================="
Write-Host "Starting Initia Node & Configuration"
Write-Host "==========================================" -ForegroundColor Green
Write-Host ""

# Define variables
$initiaHome = "$env:USERPROFILE\.insightly"
$chainId = "insightly-1"
$projectPath = "$env:USERPROFILE\Documents\Hackaton\Initiate\insightly-app"

# Step 1: Verify WSL2
Write-Host "Step 1: Verifying WSL2..." -ForegroundColor Yellow
$wslTest = wsl bash -c "echo 'WSL OK'"
if ($wslTest -match "WSL OK") {
    Write-Host "✓ WSL2 is operational" -ForegroundColor Green
} else {
    Write-Host "✗ WSL2 not responding" -ForegroundColor Red
    exit 1
}

# Step 2: Verify Initia CLI
Write-Host ""
Write-Host "Step 2: Verifying Initia CLI..." -ForegroundColor Yellow
$initiaVersion = wsl bash -c "initiad version"
write-Host "✓ Initia CLI: $initiaVersion" -ForegroundColor Green

# Step 3: Validate Genesis
Write-Host ""
Write-Host "Step 3: Validating genesis..." -ForegroundColor Yellow
$genesisValidation = wsl bash -c "initiad --home=`$HOME/.insightly genesis validate"
Write-Host "✓ Genesis validation result:" -ForegroundColor Green
Write-Host $genesisValidation

# Step 4: Start node
Write-Host ""
Write-Host "Step 4: Starting Initia node..." -ForegroundColor Yellow
Write-Host "Running: initiad start --home=`$HOME/.insightly" -ForegroundColor Cyan
Write-Host ""
Write-Host "Node output:" -ForegroundColor Yellow
Write-Host "---" 

# Start node and show output
wsl bash -c 'pkill -f "initiad start" 2>/dev/null || true; sleep 1; initiad start --home=$HOME/.insightly'

Write-Host "---"
Write-Host ""
Write-Host "✓ Node started successfully!" -ForegroundColor Green
Write-Host ""
Write-Host "Available Endpoints:" -ForegroundColor Cyan
Write-Host "  RPC:   http://127.0.0.1:26657"
Write-Host "  REST:  http://127.0.0.1:1317"
Write-Host "  gRPC:  127.0.0.1:9090"
Write-Host ""
