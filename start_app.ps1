# Smart Home Device Manager - Quick Start Script
# This script starts both backend and frontend servers

Write-Host ""
Write-Host "============================================================" -ForegroundColor Cyan
Write-Host "  Smart Home Device Manager - Starting..." -ForegroundColor Cyan
Write-Host "============================================================" -ForegroundColor Cyan
Write-Host ""

# Check if backend dependencies are installed
Write-Host "[1/4] Checking backend dependencies..." -ForegroundColor Yellow
$backendPath = "d:\MYSYSTEMS\OUKProject\SmartHomeDeviceManagerApp\backend"

if (-not (Test-Path "$backendPath\requirements.txt")) {
    Write-Host "  ❌ Backend requirements.txt not found!" -ForegroundColor Red
    exit 1
}

# Check if frontend dependencies are installed
Write-Host "[2/4] Checking frontend dependencies..." -ForegroundColor Yellow
$frontendPath = "d:\MYSYSTEMS\OUKProject\SmartHomeDeviceManagerApp\frontend"

if (-not (Test-Path "$frontendPath\node_modules")) {
    Write-Host "  ⚠️  Frontend dependencies not installed. Installing now..." -ForegroundColor Yellow
    Set-Location $frontendPath
    npm install
    if ($LASTEXITCODE -ne 0) {
        Write-Host "  ❌ Failed to install frontend dependencies!" -ForegroundColor Red
        exit 1
    }
}

Write-Host "  ✅ Dependencies OK" -ForegroundColor Green
Write-Host ""

# Start Backend Server
Write-Host "[3/4] Starting Backend API Server..." -ForegroundColor Yellow
Write-Host "  📡 API: http://localhost:8000" -ForegroundColor Cyan
Write-Host "  📚 Docs: http://localhost:8000/docs" -ForegroundColor Cyan
Write-Host "  🔌 WebSocket: ws://localhost:8000/ws" -ForegroundColor Cyan
Write-Host ""

$backendJob = Start-Job -ScriptBlock {
    Set-Location "d:\MYSYSTEMS\OUKProject\SmartHomeDeviceManagerApp\backend"
    & C:\python310\python.exe api.py
}

# Wait a bit for backend to start
Start-Sleep -Seconds 3

# Start Frontend Server
Write-Host "[4/4] Starting Frontend React App..." -ForegroundColor Yellow
Write-Host "  🌐 Frontend: http://localhost:3000" -ForegroundColor Cyan
Write-Host ""

$frontendJob = Start-Job -ScriptBlock {
    Set-Location "d:\MYSYSTEMS\OUKProject\SmartHomeDeviceManagerApp\frontend"
    npm run dev
}

# Wait a bit for frontend to start
Start-Sleep -Seconds 5

Write-Host ""
Write-Host "============================================================" -ForegroundColor Green
Write-Host "  ✅ Smart Home Device Manager is Running!" -ForegroundColor Green
Write-Host "============================================================" -ForegroundColor Green
Write-Host ""
Write-Host "🌐 Open your browser and go to: http://localhost:3000" -ForegroundColor White -BackgroundColor Blue
Write-Host ""
Write-Host "Press Ctrl+C to stop all servers..." -ForegroundColor Yellow
Write-Host ""

# Keep script running and show logs
try {
    while ($true) {
        Start-Sleep -Seconds 1
    }
}
finally {
    Write-Host ""
    Write-Host "Stopping servers..." -ForegroundColor Yellow
    Stop-Job -Job $backendJob
    Stop-Job -Job $frontendJob
    Remove-Job -Job $backendJob
    Remove-Job -Job $frontendJob
    Write-Host "✅ Servers stopped" -ForegroundColor Green
}