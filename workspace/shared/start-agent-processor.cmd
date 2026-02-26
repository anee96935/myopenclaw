@echo off
echo.
echo ============================================================
echo  STARTING UNIVERSAL AGENT PROCESSOR
echo ============================================================
echo.
echo This processor will automatically execute ALL agent tasks:
echo   - Coordinator tasks (from Telegram)
echo   - Planner tasks (from Coordinator)
echo   - Coder tasks (from Planner)
echo   - Analyst tasks (from Coder)
echo   - Reviewer tasks (from Analyst)
echo.
echo Starting in minimized window...
echo.
start /min powershell.exe -NoProfile -ExecutionPolicy Bypass -File "C:\Users\ANIL\.openclaw\workspace\shared\universal-agent-processor.ps1"
echo.
echo ✓ Universal Agent Processor is now running!
echo.
echo The processor monitors the queue and calls the appropriate
echo agent whenever a pending task is detected.
echo.
echo To stop it, close the minimized PowerShell window.
echo.
pause
