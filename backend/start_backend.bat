@echo off
echo Starting Smart Home Backend Server...
cd /d "%~dp0"
C:\python310\python.exe api.py
pause