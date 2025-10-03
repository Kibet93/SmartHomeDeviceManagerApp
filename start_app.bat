@echo off
REM Smart Home Device Manager - Quick Start Script

echo.
echo ============================================================
echo   Smart Home Device Manager - Starting...
echo ============================================================
echo.

echo [1/2] Starting Backend API Server...
echo   API: http://localhost:8000
echo   Docs: http://localhost:8000/docs
echo.

cd /d "d:\MYSYSTEMS\OUKProject\SmartHomeDeviceManagerApp\backend"
start "Smart Home Backend" cmd /k "C:\python310\python.exe api.py"

timeout /t 3 /nobreak >nul

echo [2/2] Starting Frontend React App...
echo   Frontend: http://localhost:3000
echo.

cd /d "d:\MYSYSTEMS\OUKProject\SmartHomeDeviceManagerApp\frontend"
start "Smart Home Frontend" cmd /k "npm run dev"

timeout /t 5 /nobreak >nul

echo.
echo ============================================================
echo   Smart Home Device Manager is Running!
echo ============================================================
echo.
echo Open your browser and go to: http://localhost:3000
echo.
echo Press any key to exit (servers will keep running)...
pause >nul