@echo off
REM Smart Home Device Manager - Quick Run Script
echo.
echo ============================================================
echo   Starting Smart Home Device Manager...
echo ============================================================
echo.

C:\python310\python.exe -c "from jaclang.cli.cli import run; run('d:\\MYSYSTEMS\\OUKProject\\SmartHomeDeviceManagerApp\\smart_home_working.jac')"

echo.
echo ============================================================
echo   Execution Complete
echo ============================================================
echo.
pause