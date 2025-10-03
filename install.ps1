# Smart Home Device Manager - Installation Script

Write-Host ""
Write-Host "============================================================" -ForegroundColor Cyan
Write-Host "  Smart Home Device Manager - Installation" -ForegroundColor Cyan
Write-Host "============================================================" -ForegroundColor Cyan
Write-Host ""

$ErrorActionPreference = "Stop"

# Step 1: Install Backend Dependencies
Write-Host "[1/2] Installing Backend Dependencies..." -ForegroundColor Yellow
Write-Host "  Installing FastAPI, Uvicorn, and other Python packages..." -ForegroundColor Gray

try {
    Set-Location "d:\MYSYSTEMS\OUKProject\SmartHomeDeviceManagerApp\backend"
    & C:\python310\python.exe -m pip install -r requirements.txt --quiet
    Write-Host "  ✅ Backend dependencies installed successfully!" -ForegroundColor Green
} catch {
    Write-Host "  ❌ Failed to install backend dependencies!" -ForegroundColor Red
    Write-Host "  Error: $_" -ForegroundColor Red
    exit 1
}

Write-Host ""

# Step 2: Install Frontend Dependencies
Write-Host "[2/2] Installing Frontend Dependencies..." -ForegroundColor Yellow
Write-Host "  Installing React, Tailwind CSS, and other npm packages..." -ForegroundColor Gray
Write-Host "  This may take a few minutes..." -ForegroundColor Gray

try {
    Set-Location "d:\MYSYSTEMS\OUKProject\SmartHomeDeviceManagerApp\frontend"
    npm install
    if ($LASTEXITCODE -ne 0) {
        throw "npm install failed"
    }
    Write-Host "  ✅ Frontend dependencies installed successfully!" -ForegroundColor Green
} catch {
    Write-Host "  ❌ Failed to install frontend dependencies!" -ForegroundColor Red
    Write-Host "  Error: $_" -ForegroundColor Red
    exit 1
}

Write-Host ""
Write-Host "============================================================" -ForegroundColor Green
Write-Host "  ✅ Installation Complete!" -ForegroundColor Green
Write-Host "============================================================" -ForegroundColor Green
Write-Host ""
Write-Host "🎉 Your Smart Home Device Manager is ready to use!" -ForegroundColor White
Write-Host ""
Write-Host "To start the application, run:" -ForegroundColor Yellow
Write-Host "  .\start_app.ps1" -ForegroundColor Cyan
Write-Host ""
Write-Host "Or use the batch file:" -ForegroundColor Yellow
Write-Host "  start_app.bat" -ForegroundColor Cyan
Write-Host ""
Write-Host "Then open your browser to: http://localhost:3000" -ForegroundColor White -BackgroundColor Blue
Write-Host ""