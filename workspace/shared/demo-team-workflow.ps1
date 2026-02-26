# Quick Demo - Automated Team Workflow

Write-Host "`n========================================" -ForegroundColor Cyan
Write-Host " TEAM WORKFLOW DEMO" -ForegroundColor Cyan
Write-Host "========================================`n" -ForegroundColor Cyan

Write-Host "This will demonstrate the full workflow:" -ForegroundColor White
Write-Host "  Coordinator → Planner → Coder → Analyst → Reviewer`n" -ForegroundColor Gray

$taskDescription = "Create a simple calculator web app with basic operations: add, subtract, multiply, divide. Include a clean UI with buttons and display."

Write-Host "Running workflow with task:" -ForegroundColor Yellow
Write-Host "  '$taskDescription'`n" -ForegroundColor White

Write-Host "Press Enter to start the workflow..." -ForegroundColor Green
Read-Host

# Run the automated workflow
& "C:\Users\ANIL\.openclaw\workspace\shared\auto-team-workflow.ps1" -TaskDescription $taskDescription

Write-Host "`n========================================" -ForegroundColor Cyan
Write-Host " DEMO COMPLETE!" -ForegroundColor Cyan
Write-Host "========================================`n" -ForegroundColor Cyan

Write-Host "To run your own workflow:" -ForegroundColor Yellow
Write-Host '  .\workspace\shared\auto-team-workflow.ps1 -TaskDescription "Your task here"' -ForegroundColor Gray
Write-Host ""
