# Multi-Agent Demo Script
# This demonstrates the 4 agents working together on the Calculator App

Write-Host "`n================================================================" -ForegroundColor Cyan
Write-Host "  Multi-Agent System Demo - Calculator App Project" -ForegroundColor Cyan
Write-Host "================================================================`n" -ForegroundColor Cyan

$sharedDir = "C:\Users\ANIL\.openclaw\workspace\shared"

Write-Host "This demo simulates what happens when agents collaborate." -ForegroundColor White
Write-Host "In production, each agent would read/write these files autonomously.`n" -ForegroundColor White

# Show current status
Write-Host "STEP 1: Current Project Status" -ForegroundColor Yellow
Write-Host "-----------------------------------------------------------" -ForegroundColor Gray

$pipeline = Get-Content "$sharedDir\pipeline.json" -Raw | ConvertFrom-Json
$task = $pipeline.tasks[0]

Write-Host "Project: $($task.title)" -ForegroundColor White
Write-Host "Status: $($task.status)" -ForegroundColor Cyan
Write-Host "Current Agent: $($task.current_agent)" -ForegroundColor Cyan

# Show queue
Write-Host "`nSTEP 2: Message Queue Status" -ForegroundColor Yellow
Write-Host "-----------------------------------------------------------" -ForegroundColor Gray

$queue = Get-Content "$sharedDir\queue.json" -Raw | ConvertFrom-Json
foreach ($msg in $queue | Where-Object { $_.status -eq "pending" }) {
    Write-Host "Message: From $($msg.from) -> To $($msg.to)" -ForegroundColor White
    Write-Host "Content: $($msg.content)" -ForegroundColor Gray
    Write-Host ""
}

# Instructions
Write-Host "STEP 3: How to Watch the Demo" -ForegroundColor Yellow
Write-Host "-----------------------------------------------------------" -ForegroundColor Gray
Write-Host ""
Write-Host "Option A - Watch Files Update (Real-time)" -ForegroundColor Cyan
Write-Host "  1. Open File Explorer:" -ForegroundColor White
Write-Host "     $sharedDir\projects\001-calculator-app" -ForegroundColor Gray
Write-Host "  2. Keep it visible while agents work" -ForegroundColor White
Write-Host "  3. Watch files appear: plan.md, code/, review.md, analysis.md" -ForegroundColor White
Write-Host ""

Write-Host "Option B - Use VS Code to Monitor" -ForegroundColor Cyan
Write-Host "  1. Open VS Code:" -ForegroundColor White
Write-Host "     code $sharedDir" -ForegroundColor Gray
Write-Host "  2. Watch the Explorer pane for file changes" -ForegroundColor White
Write-Host "  3. Open queue.json and pipeline.json to see updates" -ForegroundColor White
Write-Host ""

Write-Host "Option C - PowerShell Monitoring Script" -ForegroundColor Cyan
Write-Host "  Run this in a separate terminal:" -ForegroundColor White
Write-Host "     Watch-MultiAgentSystem.ps1" -ForegroundColor Gray
Write-Host "  (Creates live monitoring dashboard)" -ForegroundColor White
Write-Host ""

# Demo sequence
Write-Host "STEP 4: Run the Demo Sequence" -ForegroundColor Yellow
Write-Host "-----------------------------------------------------------" -ForegroundColor Gray
Write-Host ""

Write-Host "In Terminal 1 - Start Planner:" -ForegroundColor Cyan
Write-Host '  openclaw chat --agent planner' -ForegroundColor Gray
Write-Host '  Then type: "Check my assigned tasks and start planning the Calculator App"' -ForegroundColor Gray
Write-Host ""

Write-Host "Watch for:" -ForegroundColor White
Write-Host "  - Planner reads requirements.md" -ForegroundColor Gray
Write-Host "  - Planner creates plan.md with architecture" -ForegroundColor Gray
Write-Host "  - Planner updates pipeline.json (status: coding)" -ForegroundColor Gray
Write-Host "  - Planner posts message to queue for Coder" -ForegroundColor Gray
Write-Host ""

Write-Host "In Terminal 2 - Start Coder:" -ForegroundColor Cyan
Write-Host '  openclaw chat --agent coder' -ForegroundColor Gray
Write-Host '  Then type: "Check my assigned tasks and implement the code"' -ForegroundColor Gray
Write-Host ""

Write-Host "Watch for:" -ForegroundColor White
Write-Host "  - Coder reads plan.md" -ForegroundColor Gray
Write-Host "  - Coder creates files in code/ directory" -ForegroundColor Gray
Write-Host "  - Coder updates pipeline.json (status: review)" -ForegroundColor Gray
Write-Host "  - Coder posts message to queue for Reviewer" -ForegroundColor Gray
Write-Host ""

Write-Host "In Terminal 3 - Start Reviewer:" -ForegroundColor Cyan
Write-Host '  openclaw chat --agent reviewer' -ForegroundColor Gray
Write-Host '  Then type: "Check my assigned tasks and review the code"' -ForegroundColor Gray
Write-Host ""

Write-Host "Watch for:" -ForegroundColor White
Write-Host "  - Reviewer reads code files" -ForegroundColor Gray
Write-Host "  - Reviewer creates review.md with feedback" -ForegroundColor Gray
Write-Host "  - Reviewer either approves or requests changes" -ForegroundColor Gray
Write-Host "  - Reviewer updates pipeline.json" -ForegroundColor Gray
Write-Host ""

Write-Host "In Terminal 4 - Start Analyst:" -ForegroundColor Cyan
Write-Host '  openclaw chat --agent analyst' -ForegroundColor Gray
Write-Host '  Then type: "Check my assigned tasks and analyze the project"' -ForegroundColor Gray
Write-Host ""

Write-Host "Watch for:" -ForegroundColor White
Write-Host "  - Analyst reviews all artifacts" -ForegroundColor Gray
Write-Host "  - Analyst creates analysis.md with metrics" -ForegroundColor Gray
Write-Host "  - Analyst updates pipeline.json (status: complete)" -ForegroundColor Gray
Write-Host "  - Analyst announces completion to all agents" -ForegroundColor Gray
Write-Host ""

# Quick view files
Write-Host "STEP 5: Key Files to Monitor" -ForegroundColor Yellow
Write-Host "-----------------------------------------------------------" -ForegroundColor Gray
Write-Host ""
Write-Host "Communication:" -ForegroundColor Cyan
Write-Host "  queue.json     - Messages between agents" -ForegroundColor Gray
Write-Host "  pipeline.json  - Task workflow status" -ForegroundColor Gray
Write-Host "  board.json     - Kanban board view" -ForegroundColor Gray
Write-Host ""
Write-Host "Project Files (001-calculator-app/):" -ForegroundColor Cyan
Write-Host "  requirements.md - What to build (already created)" -ForegroundColor Gray
Write-Host "  plan.md        - Planner creates this" -ForegroundColor Gray
Write-Host "  code/          - Coder creates files here" -ForegroundColor Gray
Write-Host "  review.md      - Reviewer creates this" -ForegroundColor Gray
Write-Host "  analysis.md    - Analyst creates this" -ForegroundColor Gray
Write-Host "  discussion.md  - Q&A between agents" -ForegroundColor Gray
Write-Host ""

Write-Host "================================================================" -ForegroundColor Cyan
Write-Host "Ready to start! Open your terminals and begin the demo." -ForegroundColor Green
Write-Host "================================================================`n" -ForegroundColor Cyan
