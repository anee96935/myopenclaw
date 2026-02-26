# Complete Workflow - Login Form with Proper Delays

$task = "Create a login form with email/username and password fields, client-side validation, and responsive styling"
$projectId = "013-login-form"

Write-Host ""
Write-Host "==========================================" -ForegroundColor Cyan
Write-Host " COMPLETE AGENT WORKFLOW" -ForegroundColor Cyan
Write-Host " Task: Login Form Project" -ForegroundColor Cyan
Write-Host "==========================================" -ForegroundColor Cyan
Write-Host ""

# Step 1: Coordinator
Write-Host "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━" -ForegroundColor Gray
Write-Host "[STEP 1/5] COORDINATOR" -ForegroundColor Yellow
Write-Host "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━" -ForegroundColor Gray
Write-Host "Assigning task..." -ForegroundColor DarkGray
Write-Host ""

$coordMsg = "You are the Project Coordinator. A new task has been assigned: $task. Please acknowledge this task and provide brief project oversight."

openclaw agent --agent coordinator --message $coordMsg --local --timeout 60

Write-Host ""
Write-Host "[OK] Coordinator Complete" -ForegroundColor Green
Write-Host ""
Start-Sleep -Seconds 3

# Step 2: Planner
Write-Host "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━" -ForegroundColor Gray
Write-Host "[STEP 2/5] PLANNER" -ForegroundColor Yellow
Write-Host "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━" -ForegroundColor Gray
Write-Host "Creating detailed plan..." -ForegroundColor DarkGray
Write-Host ""

$planMsg = "You are the Planner. Create a detailed plan for this project: $task. Include structure, components, file organization, and implementation steps."

openclaw agent --agent planner --message $planMsg --local --timeout 60

Write-Host ""
Write-Host "[OK] Planner Complete" -ForegroundColor Green
Write-Host ""
Start-Sleep -Seconds 3

# Step 3: Coder
Write-Host "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━" -ForegroundColor Gray
Write-Host "[STEP 3/5] CODER" -ForegroundColor Yellow
Write-Host "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━" -ForegroundColor Gray
Write-Host "Implementing code..." -ForegroundColor DarkGray
Write-Host ""

$codeMsg = "You are the Coder. Implement this project: $task. Provide complete HTML, CSS, and JavaScript code with proper form validation and responsive design."

openclaw agent --agent coder --message $codeMsg --local --timeout 60

Write-Host ""
Write-Host "[OK] Coder Complete" -ForegroundColor Green
Write-Host ""
Start-Sleep -Seconds 3

# Step 4: Analyst
Write-Host "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━" -ForegroundColor Gray
Write-Host "[STEP 4/5] ANALYST" -ForegroundColor Yellow
Write-Host "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━" -ForegroundColor Gray
Write-Host "Analyzing code..." -ForegroundColor DarkGray
Write-Host ""

$analystMsg = "You are the Analyst. Analyze the login form implementation. Check code quality, security best practices, validation logic, and user experience."

openclaw agent --agent analyst --message $analystMsg --local --timeout 60

Write-Host ""
Write-Host "[OK] Analyst Complete" -ForegroundColor Green
Write-Host ""
Start-Sleep -Seconds 3

# Step 5: Reviewer
Write-Host "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━" -ForegroundColor Gray
Write-Host "[STEP 5/5] REVIEWER" -ForegroundColor Yellow
Write-Host "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━" -ForegroundColor Gray
Write-Host "Conducting final review..." -ForegroundColor DarkGray
Write-Host ""

$reviewMsg = "You are the Reviewer. Provide final review of the login form project. Check if all requirements are met, code quality is good, and approve or request changes."

openclaw agent --agent reviewer --message $reviewMsg --local --timeout 60

Write-Host ""
Write-Host "[OK] Reviewer Complete" -ForegroundColor Green
Write-Host ""

# Completion
Write-Host "==========================================" -ForegroundColor Green
Write-Host " WORKFLOW COMPLETED SUCCESSFULLY!" -ForegroundColor Green
Write-Host "==========================================" -ForegroundColor Green
Write-Host ""
Write-Host "Project: $projectId" -ForegroundColor Cyan
Write-Host ""
Write-Host "Agents Executed:" -ForegroundColor Yellow
Write-Host "  1. [OK] Coordinator - Task assignment" -ForegroundColor White
Write-Host "  2. [OK] Planner     - Detailed planning" -ForegroundColor White
Write-Host "  3. [OK] Coder       - Implementation" -ForegroundColor White
Write-Host "  4. [OK] Analyst     - Code analysis" -ForegroundColor White
Write-Host "  5. [OK] Reviewer    - Final review" -ForegroundColor White
Write-Host ""
Write-Host "The login form project has been processed through" -ForegroundColor Cyan
Write-Host "all 5 agents in the workflow!" -ForegroundColor Cyan
Write-Host ""
