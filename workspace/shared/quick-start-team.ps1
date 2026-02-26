# Quick Start - Automated Team Workflow System

Write-Host "`n╔════════════════════════════════════════════════════════════╗" -ForegroundColor Cyan
Write-Host "║     AUTOMATED AGENT TEAM - QUICK START GUIDE              ║" -ForegroundColor Cyan
Write-Host "╚════════════════════════════════════════════════════════════╝`n" -ForegroundColor Cyan

Write-Host "Your agent team is ready:" -ForegroundColor Green
Write-Host "  🎯 Coordinator - Assigns tasks" -ForegroundColor White
Write-Host "  ☀️  Planner    - Creates plans" -ForegroundColor White
Write-Host "  🎨 Coder      - Writes code" -ForegroundColor White
Write-Host "  📊 Analyst    - Analyzes work" -ForegroundColor White
Write-Host "  🔍 Reviewer   - Final review`n" -ForegroundColor White

Write-Host "════════════════════════════════════════════════════════════" -ForegroundColor Cyan
Write-Host " OPTION 1: Test With Demo Task" -ForegroundColor Yellow
Write-Host "════════════════════════════════════════════════════════════`n" -ForegroundColor Cyan

Write-Host "This will create a test task and watch it flow through all agents:" -ForegroundColor White
Write-Host '  .\workspace\shared\auto-team-workflow.ps1 -TaskDescription "Create a todo list app"' -ForegroundColor Gray

Write-Host "`n════════════════════════════════════════════════════════════" -ForegroundColor Cyan
Write-Host " OPTION 2: Start Automatic Router (Background Mode)" -ForegroundColor Yellow
Write-Host "════════════════════════════════════════════════════════════`n" -ForegroundColor Cyan

Write-Host "This monitors the queue and automatically processes tasks:" -ForegroundColor White
Write-Host "  .\workspace\shared\auto-router.ps1" -ForegroundColor Gray
Write-Host "`nThen from Gateway or Telegram, send tasks to 'main' agent." -ForegroundColor DarkGray
Write-Host "The router will automatically process them through the team!`n" -ForegroundColor DarkGray

Write-Host "════════════════════════════════════════════════════════════" -ForegroundColor Cyan
Write-Host " OPTION 3: Manual Task Creation" -ForegroundColor Yellow
Write-Host "════════════════════════════════════════════════════════════`n" -ForegroundColor Cyan

Write-Host "Add a task to queue and process it:" -ForegroundColor White

$addTaskCode = @'
# Add your task
$queuePath = "C:\Users\ANIL\.openclaw\workspace\shared\queue.json"
$queue = if (Test-Path $queuePath) { Get-Content $queuePath -Raw | ConvertFrom-Json } else { @() }

$task = @{
    id = "msg-user-main-" + (Get-Date -Format "yyyyMMddHHmmss")
    project_id = "project-" + (Get-Date -Format "yyyyMMddHHmmss")
    timestamp = (Get-Date -Format "o")
    from = "user"
    to = "coordinator"
    status = "pending"
    content = "YOUR TASK DESCRIPTION HERE"
}

$queue += $task
$queue | ConvertTo-Json -Depth 10 | Set-Content $queuePath

Write-Host "✓ Task added to queue!" -ForegroundColor Green

# Then run the router to process it
.\workspace\shared\auto-router.ps1 -Once
'@

Write-Host $addTaskCode -ForegroundColor Gray

Write-Host "`n════════════════════════════════════════════════════════════" -ForegroundColor Cyan
Write-Host " FILES CREATED" -ForegroundColor Yellow
Write-Host "════════════════════════════════════════════════════════════`n" -ForegroundColor Cyan

Write-Host "  📄 auto-team-workflow.ps1  - Main workflow engine" -ForegroundColor White
Write-Host "  📄 auto-router.ps1         - Background task monitor" -ForegroundColor White
Write-Host "  📄 demo-team-workflow.ps1  - Quick demo" -ForegroundColor White
Write-Host "  📄 quick-start-team.ps1    - This guide`n" -ForegroundColor White

Write-Host "════════════════════════════════════════════════════════════" -ForegroundColor Cyan
Write-Host " WHAT HAPPENS IN THE WORKFLOW?" -ForegroundColor Yellow
Write-Host "════════════════════════════════════════════════════════════`n" -ForegroundColor Cyan

Write-Host "1️⃣  Coordinator receives task and acknowledges" -ForegroundColor White
Write-Host "    → Forwards to Planner`n" -ForegroundColor DarkGray

Write-Host "2️⃣  Planner creates detailed plan" -ForegroundColor White
Write-Host "    → Saves plan.md" -ForegroundColor DarkGray
Write-Host "    → Forwards to Coder`n" -ForegroundColor DarkGray

Write-Host "3️⃣  Coder implements the solution" -ForegroundColor White
Write-Host "    → Saves implementation.md" -ForegroundColor DarkGray
Write-Host "    → Forwards to Analyst`n" -ForegroundColor DarkGray

Write-Host "4️⃣  Analyst analyzes code quality" -ForegroundColor White
Write-Host "    → Saves analysis.md" -ForegroundColor DarkGray
Write-Host "    → Forwards to Reviewer`n" -ForegroundColor DarkGray

Write-Host "5️⃣  Reviewer provides final review" -ForegroundColor White
Write-Host "    → Saves review.md" -ForegroundColor DarkGray
Write-Host "    → Task complete!`n" -ForegroundColor DarkGray

Write-Host "All files saved in: workspace\shared\projects\<project-id>\`n" -ForegroundColor Cyan

Write-Host "════════════════════════════════════════════════════════════" -ForegroundColor Cyan
Write-Host " READY TO START?" -ForegroundColor Yellow
Write-Host "════════════════════════════════════════════════════════════`n" -ForegroundColor Cyan

Write-Host "Run the demo now? (Y/N): " -NoNewline -ForegroundColor Green
$response = Read-Host

if ($response -eq "Y" -or $response -eq "y") {
    Write-Host "`nStarting demo...`n" -ForegroundColor Yellow
    & "C:\Users\ANIL\.openclaw\workspace\shared\demo-team-workflow.ps1"
} else {
    Write-Host "`nNo problem! Run any of the scripts above when ready.`n" -ForegroundColor White
}
