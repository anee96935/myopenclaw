@echo off
echo Starting Auto-Workflow Monitor in background...
start /min powershell.exe -NoProfile -ExecutionPolicy Bypass -File "C:\Users\ANIL\.openclaw\workspace\shared\auto-workflow-monitor.ps1"
echo.
echo Auto-Workflow Monitor is now running in the background!
echo.
echo It will:
echo   - Monitor Telegram messages to Coordinator
echo   - Auto-process through all agents
echo   - Send completion notifications back to Telegram
echo.
echo To stop it, close the minimized PowerShell window
pause
