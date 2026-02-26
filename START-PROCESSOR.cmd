@echo off
echo.
echo ========================================
echo  WORKFLOW PROCESSOR - Auto Chain
echo ========================================
echo.
echo  Coordinator - Planner - Coder - Analyst - Reviewer - User
echo  Processor owns the chain - no agent dependency
echo.
echo Starting processor...
echo.
cd C:\Users\ANIL\.openclaw
start /min powershell.exe -NoProfile -ExecutionPolicy Bypass -File ".\workspace\shared\workflow-processor.ps1"
echo.
echo [OK] Processor started in background!
echo.
echo Send via Telegram: coordinator: create a red button
echo.
timeout /t 3 >nul
