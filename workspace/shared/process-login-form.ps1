# Process Login Form - Simple Workflow Executor

param(
    [string]$TaskDescription = "Create a login form with email/username and password fields, client-side validation, and responsive styling",
    [string]$ProjectId = "013-login-form"
)

$queuePath = "C:\Users\ANIL\.openclaw\workspace\shared\queue.json"
$projectsPath = "C:\Users\ANIL\.openclaw\workspace\shared\projects"
$projectPath = Join-Path $projectsPath $ProjectId

# Create project directory
if (-not (Test-Path $projectPath)) {
    New-Item -ItemType Directory -Path $projectPath -Force | Out-Null
}

Write-Host ""
Write-Host "============================================================" -ForegroundColor Cyan
Write-Host " AGENT TEAM WORKFLOW - LOGIN FORM PROJECT" -ForegroundColor Cyan
Write-Host "============================================================" -ForegroundColor Cyan
Write-Host ""
Write-Host "Project: $ProjectId" -ForegroundColor Yellow
Write-Host "Task: $TaskDescription" -ForegroundColor White
Write-Host ""

# STEP 1: COORDINATOR
Write-Host "============================================================" -ForegroundColor Magenta
Write-Host " STEP 1: Coordinator" -ForegroundColor Magenta
Write-Host "============================================================" -ForegroundColor Magenta
Write-Host "Processing..." -ForegroundColor Gray

$coordMsg = "You are the Coordinator. Task: $TaskDescription. Acknowledge this project and provide brief oversight."
$coordResponse = openclaw agent --agent coordinator --message $coordMsg --local --timeout 30 2>&1 | Out-String

Write-Host $coordResponse -ForegroundColor White
Write-Host "✓ Coordinator Complete" -ForegroundColor Green
Start-Sleep -Seconds 2

# STEP 2: PLANNER
Write-Host ""
Write-Host "============================================================" -ForegroundColor Magenta
Write-Host " STEP 2: Planner" -ForegroundColor Magenta
Write-Host "============================================================" -ForegroundColor Magenta
Write-Host "Processing..." -ForegroundColor Gray

$planMsg = "You are the Planner. Create a detailed plan for: $TaskDescription. Include structure, components, and requirements."
$planResponse = openclaw agent --agent planner --message $planMsg --local --timeout 30 2>&1 | Out-String

Write-Host $planResponse -ForegroundColor White

$planPath = Join-Path $projectPath "plan.md"
@"
# Login Form Project Plan

## Task
$TaskDescription

## Coordinator Input
$coordResponse

## Detailed Plan
$planResponse

---
Created: $(Get-Date -Format "yyyy-MM-dd HH:mm:ss")
"@ | Set-Content $planPath

Write-Host "✓ Plan saved: $planPath" -ForegroundColor Green
Write-Host "✓ Planner Complete" -ForegroundColor Green
Start-Sleep -Seconds 2

# STEP 3: CODER
Write-Host ""
Write-Host "============================================================" -ForegroundColor Magenta
Write-Host " STEP 3: Coder" -ForegroundColor Magenta
Write-Host "============================================================" -ForegroundColor Magenta
Write-Host "Processing..." -ForegroundColor Gray

$codeMsg = "You are the Coder. Implement: $TaskDescription. Provide HTML, CSS, and JavaScript code with validation."
$codeResponse = openclaw agent --agent coder --message $codeMsg --local --timeout 30 2>&1 | Out-String

Write-Host $codeResponse -ForegroundColor White

$codePath = Join-Path $projectPath "implementation.md"
@"
# Login Form Implementation

## Code Implementation
$codeResponse

---
Created: $(Get-Date -Format "yyyy-MM-dd HH:mm:ss")
"@ | Set-Content $codePath

Write-Host "✓ Implementation saved: $codePath" -ForegroundColor Green
Write-Host "✓ Coder Complete" -ForegroundColor Green
Start-Sleep -Seconds 2

# STEP 4: ANALYST
Write-Host ""
Write-Host "============================================================" -ForegroundColor Magenta
Write-Host " STEP 4: Analyst" -ForegroundColor Magenta
Write-Host "============================================================" -ForegroundColor Magenta
Write-Host "Processing..." -ForegroundColor Gray

$analystMsg = "You are the Analyst. Analyze the login form implementation. Check code quality, security, and best practices."
$analystResponse = openclaw agent --agent analyst --message $analystMsg --local --timeout 30 2>&1 | Out-String

Write-Host $analystResponse -ForegroundColor White

$analysisPath = Join-Path $projectPath "analysis.md"
@"
# Login Form Analysis

## Code Analysis
$analystResponse

---
Created: $(Get-Date -Format "yyyy-MM-dd HH:mm:ss")
"@ | Set-Content $analysisPath

Write-Host "✓ Analysis saved: $analysisPath" -ForegroundColor Green
Write-Host "✓ Analyst Complete" -ForegroundColor Green
Start-Sleep -Seconds 2

# STEP 5: REVIEWER
Write-Host ""
Write-Host "============================================================" -ForegroundColor Magenta
Write-Host " STEP 5: Reviewer" -ForegroundColor Magenta
Write-Host "============================================================" -ForegroundColor Magenta
Write-Host "Processing..." -ForegroundColor Gray

$reviewMsg = "You are the Reviewer. Review the login form project. Check plan, implementation, and analysis. Provide final approval or recommendations."
$reviewResponse = openclaw agent --agent reviewer --message $reviewMsg --local --timeout 30 2>&1 | Out-String

Write-Host $reviewResponse -ForegroundColor White

$reviewPath = Join-Path $projectPath "review.md"
@"
# Login Form Review

## Final Review
$reviewResponse

---
Created: $(Get-Date -Format "yyyy-MM-dd HH:mm:ss")
"@ | Set-Content $reviewPath

Write-Host "✓ Review saved: $reviewPath" -ForegroundColor Green
Write-Host "✓ Reviewer Complete" -ForegroundColor Green

# COMPLETION
Write-Host ""
Write-Host "============================================================" -ForegroundColor Green
Write-Host " WORKFLOW COMPLETE!" -ForegroundColor Green
Write-Host "============================================================" -ForegroundColor Green
Write-Host ""
Write-Host "Summary:" -ForegroundColor Cyan
Write-Host "  ✓ Coordinator assigned task" -ForegroundColor White
Write-Host "  ✓ Planner created plan" -ForegroundColor White
Write-Host "  ✓ Coder implemented solution" -ForegroundColor White
Write-Host "  ✓ Analyst analyzed code" -ForegroundColor White
Write-Host "  ✓ Reviewer completed review" -ForegroundColor White
Write-Host ""
Write-Host "Project Files:" -ForegroundColor Cyan
Write-Host "  Location: $projectPath" -ForegroundColor White
Write-Host "  - plan.md" -ForegroundColor Gray
Write-Host "  - implementation.md" -ForegroundColor Gray
Write-Host "  - analysis.md" -ForegroundColor Gray
Write-Host "  - review.md" -ForegroundColor Gray
Write-Host ""
Write-Host "✅ Login Form Project Complete!" -ForegroundColor Green
Write-Host ""

# Update queue status
$queue = Get-Content $queuePath -Raw | ConvertFrom-Json
$queue | ForEach-Object {
    if ($_.project_id -eq $ProjectId) {
        $_.status = "completed"
    }
}
$queue | ConvertTo-Json -Depth 10 | Set-Content $queuePath
Write-Host "✓ Queue updated" -ForegroundColor Green
Write-Host ""
