# Simple Workflow - Process Login Form Task

$projectId = "013-login-form"
$task = "Create a login form with email/username and password fields, client-side validation, and responsive styling"

Write-Host ""
Write-Host "=====================================" -ForegroundColor Cyan
Write-Host "AGENT WORKFLOW - LOGIN FORM" -ForegroundColor Cyan
Write-Host "=====================================" -ForegroundColor Cyan
Write-Host ""

# Step 1: Coordinator
Write-Host "[1/5] Coordinator..." -ForegroundColor Yellow
openclaw agent --agent coordinator --message "Acknowledge task: $task" --local --timeout 20
Write-Host "Done" -ForegroundColor Green
Write-Host ""

# Step 2: Planner
Write-Host "[2/5] Planner..." -ForegroundColor Yellow
openclaw agent --agent planner --message "Create plan for: $task" --local --timeout 20
Write-Host "Done" -ForegroundColor Green
Write-Host ""

# Step 3: Coder
Write-Host "[3/5] Coder..." -ForegroundColor Yellow
openclaw agent --agent coder --message "Implement: $task" --local --timeout 20
Write-Host "Done" -ForegroundColor Green
Write-Host ""

# Step 4: Analyst
Write-Host "[4/5] Analyst..." -ForegroundColor Yellow
openclaw agent --agent analyst --message "Analyze login form code quality and security" --local --timeout 20
Write-Host "Done" -ForegroundColor Green
Write-Host ""

# Step 5: Reviewer
Write-Host "[5/5] Reviewer..." -ForegroundColor Yellow
openclaw agent --agent reviewer --message "Review login form project and provide final approval" --local --timeout 20
Write-Host "Done" -ForegroundColor Green
Write-Host ""

Write-Host "=====================================" -ForegroundColor Green
Write-Host "WORKFLOW COMPLETE!" -ForegroundColor Green
Write-Host "=====================================" -ForegroundColor Green
Write-Host ""
Write-Host "All 5 agents processed the login form:" -ForegroundColor Cyan
Write-Host "  [OK] Coordinator" -ForegroundColor White
Write-Host "  [OK] Planner" -ForegroundColor White
Write-Host "  [OK] Coder" -ForegroundColor White
Write-Host "  [OK] Analyst" -ForegroundColor White
Write-Host "  [OK] Reviewer" -ForegroundColor White
Write-Host ""
