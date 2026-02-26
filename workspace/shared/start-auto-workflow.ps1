# Start Auto-Workflow Service
# This runs in the background and automatically processes all tasks from Telegram

Write-Host ""
Write-Host "============================================================" -ForegroundColor Cyan
Write-Host " STARTING AUTO-WORKFLOW SERVICE" -ForegroundColor Cyan
Write-Host "============================================================" -ForegroundColor Cyan
Write-Host ""
Write-Host "This service will:" -ForegroundColor Yellow
Write-Host "  1. Monitor Telegram messages to Coordinator" -ForegroundColor White
Write-Host "  2. Auto-process through all agents" -ForegroundColor White
Write-Host "     (Coordinator -> Planner -> Coder -> Analyst -> Reviewer)" -ForegroundColor White
Write-Host "  3. Send completion message back to Telegram" -ForegroundColor White
Write-Host ""
Write-Host "Starting monitoring..." -ForegroundColor Green
Write-Host ""

& "C:\Users\ANIL\.openclaw\workspace\shared\auto-workflow-monitor.ps1"
