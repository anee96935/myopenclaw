# Automated Team Workflow
# Coordinator → Planner → Coder → Analyst → Reviewer

param(
    [Parameter(Mandatory=$true)]
    [string]$TaskDescription,
    
    [string]$ProjectId = ("task-" + (Get-Date -Format "yyyyMMddHHmmss"))
)

$ErrorActionPreference = "Stop"
$queuePath = "C:\Users\ANIL\.openclaw\workspace\shared\queue.json"
$projectsPath = "C:\Users\ANIL\.openclaw\workspace\shared\projects"

# Ensure projects directory exists
if (-not (Test-Path $projectsPath)) {
    New-Item -ItemType Directory -Path $projectsPath -Force | Out-Null
}

$projectPath = Join-Path $projectsPath $ProjectId
if (-not (Test-Path $projectPath)) {
    New-Item -ItemType Directory -Path $projectPath -Force | Out-Null
}

Write-Host "`n╔════════════════════════════════════════════════════════════╗" -ForegroundColor Cyan
Write-Host "║         AUTOMATED TEAM WORKFLOW SYSTEM                    ║" -ForegroundColor Cyan
Write-Host "╚════════════════════════════════════════════════════════════╝`n" -ForegroundColor Cyan

Write-Host "📋 Project ID: " -NoNewline -ForegroundColor Yellow
Write-Host $ProjectId -ForegroundColor White
Write-Host "📝 Task: " -NoNewline -ForegroundColor Yellow
Write-Host $TaskDescription -ForegroundColor White
Write-Host ""

# Helper function to add message to queue
function Add-QueueMessage {
    param($From, $To, $Content, $Status = "pending")
    
    $queue = if (Test-Path $queuePath) {
        Get-Content $queuePath -Raw | ConvertFrom-Json
    } else {
        @()
    }
    
    $message = @{
        id = "msg-$From-$To-" + (Get-Date -Format "yyyyMMddHHmmss")
        project_id = $ProjectId
        timestamp = (Get-Date -Format "o")
        from = $From
        to = $To
        status = $Status
        content = $Content
    }
    
    $queue += $message
    $queue | ConvertTo-Json -Depth 10 | Set-Content $queuePath
    
    return $message
}

# Helper function to update message status
function Update-MessageStatus {
    param($MessageId, $NewStatus)
    
    $queue = Get-Content $queuePath -Raw | ConvertFrom-Json
    $queue | ForEach-Object {
        if ($_.id -eq $MessageId) {
            $_.status = $NewStatus
        }
    }
    $queue | ConvertTo-Json -Depth 10 | Set-Content $queuePath
}

# Helper function to call agent
function Invoke-Agent {
    param($AgentName, $Message, $Icon)
    
    Write-Host "`n┌─────────────────────────────────────────────────────────┐" -ForegroundColor Gray
    Write-Host "│ $Icon  $AgentName" -ForegroundColor Cyan
    Write-Host "└─────────────────────────────────────────────────────────┘" -ForegroundColor Gray
    Write-Host "Processing..." -ForegroundColor DarkGray
    
    $response = openclaw agent --agent $AgentName --message $Message --local --timeout 60 2>&1 | Out-String
    
    # Extract clean response
    $cleanResponse = ($response -split "`n" | Where-Object { 
        $_ -notmatch "🦞" -and 
        $_ -notmatch "OpenClaw" -and 
        $_ -notmatch "^\s*$"
    } | Select-Object -Skip 1) -join "`n"
    
    Write-Host $cleanResponse -ForegroundColor White
    Write-Host "✓ Complete" -ForegroundColor Green
    
    return $cleanResponse
}

# ═══════════════════════════════════════════════════════════
# STEP 1: COORDINATOR ASSIGNS TASK
# ═══════════════════════════════════════════════════════════

Write-Host "`n════════════════════════════════════════════════════════════" -ForegroundColor Magenta
Write-Host " STEP 1: Coordinator Assignment" -ForegroundColor Magenta
Write-Host "════════════════════════════════════════════════════════════" -ForegroundColor Magenta

$coordinatorMsg = @"
You are the Coordinator. A new task has been assigned to you:

PROJECT ID: $ProjectId
TASK: $TaskDescription

Your responsibilities:
1. Acknowledge the task assignment
2. Create a brief project overview
3. Assign this to the Planner for detailed planning

Please provide a brief acknowledgment and project overview.
"@

$coordinatorResponse = Invoke-Agent -AgentName "coordinator" -Message $coordinatorMsg -Icon "🎯"

# Coordinator forwards to Planner
$msg1 = Add-QueueMessage -From "coordinator" -To "planner" -Content "New project assigned: $TaskDescription"
Write-Host "`n→ Forwarded to Planner (Message ID: $($msg1.id))" -ForegroundColor Yellow

Start-Sleep -Seconds 2

# ═══════════════════════════════════════════════════════════
# STEP 2: PLANNER CREATES PLAN
# ═══════════════════════════════════════════════════════════

Write-Host "`n════════════════════════════════════════════════════════════" -ForegroundColor Magenta
Write-Host " STEP 2: Planner Creates Plan" -ForegroundColor Magenta
Write-Host "════════════════════════════════════════════════════════════" -ForegroundColor Magenta

$plannerMsg = @"
You are the Planner. You have received a task from the Coordinator:

PROJECT ID: $ProjectId
TASK: $TaskDescription

Your responsibilities:
1. Create a detailed implementation plan
2. Break down the task into components
3. Define requirements and architecture
4. Prepare specifications for the Coder

Please create a comprehensive plan.
"@

$plannerResponse = Invoke-Agent -AgentName "planner" -Message $plannerMsg -Icon "☀️"

# Save plan
$planPath = Join-Path $projectPath "plan.md"
@"
# Project Plan: $ProjectId

## Task Description
$TaskDescription

## Coordinator Overview
$coordinatorResponse

## Detailed Plan
$plannerResponse

---
Created: $(Get-Date -Format "yyyy-MM-dd HH:mm:ss")
"@ | Set-Content $planPath

Update-MessageStatus -MessageId $msg1.id -NewStatus "completed"
$msg2 = Add-QueueMessage -From "planner" -To "coder" -Content "Plan ready at: $planPath"
Write-Host "`n→ Forwarded to Coder (Message ID: $($msg2.id))" -ForegroundColor Yellow

Start-Sleep -Seconds 2

# ═══════════════════════════════════════════════════════════
# STEP 3: CODER IMPLEMENTS
# ═══════════════════════════════════════════════════════════

Write-Host "`n════════════════════════════════════════════════════════════" -ForegroundColor Magenta
Write-Host " STEP 3: Coder Implementation" -ForegroundColor Magenta
Write-Host "════════════════════════════════════════════════════════════" -ForegroundColor Magenta

$coderMsg = @"
You are the Coder. You have received work from the Planner:

PROJECT ID: $ProjectId
TASK: $TaskDescription

The plan is available at: $planPath

Your responsibilities:
1. Review the plan
2. Write clean, efficient code
3. Follow best practices
4. Document your implementation

Please provide your implementation details and code structure.
"@

$coderResponse = Invoke-Agent -AgentName "coder" -Message $coderMsg -Icon "🎨"

# Save implementation
$codePath = Join-Path $projectPath "implementation.md"
@"
# Implementation: $ProjectId

## Code Implementation
$coderResponse

---
Created: $(Get-Date -Format "yyyy-MM-dd HH:mm:ss")
"@ | Set-Content $codePath

Update-MessageStatus -MessageId $msg2.id -NewStatus "completed"
$msg3 = Add-QueueMessage -From "coder" -To "analyst" -Content "Implementation ready at: $codePath"
Write-Host "`n→ Forwarded to Analyst (Message ID: $($msg3.id))" -ForegroundColor Yellow

Start-Sleep -Seconds 2

# ═══════════════════════════════════════════════════════════
# STEP 4: ANALYST ANALYZES
# ═══════════════════════════════════════════════════════════

Write-Host "`n════════════════════════════════════════════════════════════" -ForegroundColor Magenta
Write-Host " STEP 4: Analyst Analysis" -ForegroundColor Magenta
Write-Host "════════════════════════════════════════════════════════════" -ForegroundColor Magenta

$analystMsg = @"
You are the Analyst. You have received work from the Coder:

PROJECT ID: $ProjectId
TASK: $TaskDescription

The implementation is at: $codePath

Your responsibilities:
1. Analyze code quality and structure
2. Check performance implications
3. Identify potential issues
4. Provide metrics and insights

Please provide your analysis.
"@

$analystResponse = Invoke-Agent -AgentName "analyst" -Message $analystMsg -Icon "📊"

# Save analysis
$analysisPath = Join-Path $projectPath "analysis.md"
@"
# Analysis: $ProjectId

## Code Analysis
$analystResponse

---
Created: $(Get-Date -Format "yyyy-MM-dd HH:mm:ss")
"@ | Set-Content $analysisPath

Update-MessageStatus -MessageId $msg3.id -NewStatus "completed"
$msg4 = Add-QueueMessage -From "analyst" -To "reviewer" -Content "Analysis ready at: $analysisPath"
Write-Host "`n→ Forwarded to Reviewer (Message ID: $($msg4.id))" -ForegroundColor Yellow

Start-Sleep -Seconds 2

# ═══════════════════════════════════════════════════════════
# STEP 5: REVIEWER REVIEWS
# ═══════════════════════════════════════════════════════════

Write-Host "`n════════════════════════════════════════════════════════════" -ForegroundColor Magenta
Write-Host " STEP 5: Reviewer Final Review" -ForegroundColor Magenta
Write-Host "════════════════════════════════════════════════════════════" -ForegroundColor Magenta

$reviewerMsg = @"
You are the Reviewer. You have received work from the Analyst:

PROJECT ID: $ProjectId
TASK: $TaskDescription

Documents available:
- Plan: $planPath
- Implementation: $codePath
- Analysis: $analysisPath

Your responsibilities:
1. Review all work comprehensively
2. Verify quality standards
3. Approve or request changes
4. Provide final verdict

Please provide your final review.
"@

$reviewerResponse = Invoke-Agent -AgentName "reviewer" -Message $reviewerMsg -Icon "🔍"

# Save review
$reviewPath = Join-Path $projectPath "review.md"
@"
# Final Review: $ProjectId

## Review Results
$reviewerResponse

---
Created: $(Get-Date -Format "yyyy-MM-dd HH:mm:ss")
"@ | Set-Content $reviewPath

Update-MessageStatus -MessageId $msg4.id -NewStatus "completed"

# ═══════════════════════════════════════════════════════════
# COMPLETION SUMMARY
# ═══════════════════════════════════════════════════════════

Write-Host "`n╔════════════════════════════════════════════════════════════╗" -ForegroundColor Green
Write-Host "║              WORKFLOW COMPLETED SUCCESSFULLY               ║" -ForegroundColor Green
Write-Host "╚════════════════════════════════════════════════════════════╝`n" -ForegroundColor Green

Write-Host "📊 Summary:" -ForegroundColor Cyan
Write-Host "  ✓ Coordinator assigned task" -ForegroundColor White
Write-Host "  ✓ Planner created plan" -ForegroundColor White
Write-Host "  ✓ Coder implemented solution" -ForegroundColor White
Write-Host "  ✓ Analyst analyzed code" -ForegroundColor White
Write-Host "  ✓ Reviewer completed review" -ForegroundColor White

Write-Host "`n📁 Project Files:" -ForegroundColor Cyan
Write-Host "  Location: $projectPath" -ForegroundColor White
Write-Host "  - plan.md" -ForegroundColor Gray
Write-Host "  - implementation.md" -ForegroundColor Gray
Write-Host "  - analysis.md" -ForegroundColor Gray
Write-Host "  - review.md" -ForegroundColor Gray

Write-Host "`n✅ All tasks completed and documented!`n" -ForegroundColor Green
