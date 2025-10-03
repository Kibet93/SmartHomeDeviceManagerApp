# Smart Home Device Manager - PowerShell Run Script

Write-Host ""
Write-Host "============================================================" -ForegroundColor Cyan
Write-Host "  Starting Smart Home Device Manager..." -ForegroundColor Cyan
Write-Host "============================================================" -ForegroundColor Cyan
Write-Host ""

& C:\python310\python.exe -c "from jaclang.cli.cli import run; run('d:\\MYSYSTEMS\\OUKProject\\SmartHomeDeviceManagerApp\\smart_home_working.jac')"

Write-Host ""
Write-Host "============================================================" -ForegroundColor Green
Write-Host "  Execution Complete" -ForegroundColor Green
Write-Host "============================================================" -ForegroundColor Green
Write-Host ""