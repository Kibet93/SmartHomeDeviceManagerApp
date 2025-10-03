# Start Backend Server Only
Write-Host "Starting Smart Home Backend Server..." -ForegroundColor Cyan

$backendPath = "d:\MYSYSTEMS\OUKProject\SmartHomeDeviceManagerApp\backend"
Set-Location $backendPath

Write-Host "Backend directory: $backendPath" -ForegroundColor Gray
Write-Host "Starting server on http://localhost:8000" -ForegroundColor Yellow
Write-Host ""

# Start the backend server
C:\python310\python.exe api.py