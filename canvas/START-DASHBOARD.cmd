@echo off
title OpenClaw Dashboard Server
echo.
echo  Starting OpenClaw Dashboard...
echo  URL: http://127.0.0.1:8080/dashboard
echo.

:: Kill any old instance on port 8080
for /f "tokens=5" %%a in ('netstat -ano ^| findstr ":8080 " 2^>nul') do (
    taskkill /PID %%a /F >nul 2>&1
)

:: Start the server
start "" /B "C:\Program Files\nodejs\node.exe" "%~dp0server.js"

:: Wait a moment then open browser
timeout /t 2 /nobreak >nul
start "" "http://127.0.0.1:8080/dashboard"

echo  Dashboard opened in browser.
echo  Close this window to STOP the server.
echo.
pause
