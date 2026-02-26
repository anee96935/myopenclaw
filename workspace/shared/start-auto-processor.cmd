@echo off
echo.
echo ========================================
echo  AUTO-AGENT PROCESSOR
echo ========================================
echo.
echo Starting background processor (FULL CHAIN - all 5 agents)...
echo This will process ALL agent tasks automatically.
echo.
start "WORKFLOW-PROCESSOR" powershell.exe -NoProfile -ExecutionPolicy Bypass -Command "cd C:\Users\ANIL\.openclaw; .\workspace\shared\workflow-processor.ps1"
echo.
echo [OK] Processor started in background!
echo.
echo The processor will:
echo   - Monitor queue every 5 seconds
echo   - Process coordinator, planner, coder, analyst, reviewer tasks
echo   - Enable full Telegram workflow (reviewer sends Telegram notification)
echo.
echo To stop: Close the minimized PowerShell window
echo.
timeout /t 3 >nul
