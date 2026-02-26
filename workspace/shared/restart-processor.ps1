# Kill old processors and start new hub-and-spoke processor
Write-Host "Stopping old processors..." -ForegroundColor Yellow
Get-Process powershell | Where-Object {
    $_.CommandLine -like "*auto-workflow-monitor*" -or 
    $_.CommandLine -like "*universal-agent-processor*" -or
    $_.CommandLine -like "*simple-auto-processor*" -or
    $_.CommandLine -like "*hub-and-spoke-processor*"
} | Stop-Process -Force -ErrorAction SilentlyContinue

Write-Host "[OK] Old processors stopped" -ForegroundColor Green
Write-Host ""

Write-Host "Starting Hub-and-Spoke Processor..." -ForegroundColor Cyan
Start-Process powershell -ArgumentList "-NoProfile -ExecutionPolicy Bypass -Command `"cd C:\Users\ANIL\.openclaw; .\workspace\shared\hub-and-spoke-processor.ps1`"" -WindowStyle Minimized

Write-Host "[OK] Hub-and-Spoke Processor started!" -ForegroundColor Green
Write-Host ""
Write-Host "======================================" -ForegroundColor Cyan
Write-Host " HUB-AND-SPOKE WORKFLOW ACTIVE" -ForegroundColor Cyan
Write-Host "======================================" -ForegroundColor Cyan
Write-Host ""
Write-Host "Workflow Pattern:" -ForegroundColor Yellow
Write-Host "  Coordinator ↔ Planner" -ForegroundColor White
Write-Host "  Coordinator ↔ Coder" -ForegroundColor White
Write-Host "  Coordinator ↔ Analyst" -ForegroundColor White
Write-Host "  Coordinator ↔ Reviewer" -ForegroundColor White
Write-Host ""
Write-Host "Send messages to Telegram:" -ForegroundColor Yellow
Write-Host "  coordinator: create a red square" -ForegroundColor White
Write-Host ""
Write-Host "Coordinator orchestrates everything!" -ForegroundColor Green
Write-Host ""
