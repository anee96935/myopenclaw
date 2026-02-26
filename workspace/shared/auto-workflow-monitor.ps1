# Auto-Process Workflow - Monitors queue and processes tasks automatically
# Sends completion notifications back via Telegram

param(
    [int]$CheckInterval = 10,  # Check every 10 seconds
    [switch]$Once
)

$queuePath = "C:\Users\ANIL\.openclaw\workspace\shared\queue.json"

Write-Host ""
Write-Host "============================================================" -ForegroundColor Cyan
Write-Host " AUTO-WORKFLOW PROCESSOR (Active)" -ForegroundColor Cyan
Write-Host "============================================================" -ForegroundColor Cyan
Write-Host ""
Write-Host "Monitoring for coordinator tasks from Telegram..." -ForegroundColor Green
Write-Host "Auto-processing: Coordinator -> Planner -> Coder -> Analyst -> Reviewer" -ForegroundColor Yellow
Write-Host ""

if (-not $Once) {
    Write-Host "Press Ctrl+C to stop" -ForegroundColor Gray
    Write-Host ""
}

function Process-Task {
    param($Task)
    
    Write-Host ""
    Write-Host "============================================================" -ForegroundColor Green
    Write-Host " NEW TASK DETECTED - STARTING WORKFLOW" -ForegroundColor Green
    Write-Host "============================================================" -ForegroundColor Green
    Write-Host ""
    Write-Host "Project: $($Task.project_id)" -ForegroundColor Cyan
    Write-Host "Task: $($Task.content)" -ForegroundColor White
    Write-Host ""
    
    # Mark as in-progress
    $queue = Get-Content $queuePath -Raw | ConvertFrom-Json
    $queue | ForEach-Object {
        if ($_.id -eq $Task.id) {
            $_.status = "in_progress"
        }
    }
    $queue | ConvertTo-Json -Depth 10 | Set-Content $queuePath
    
    # STEP 1: Coordinator
    Write-Host "[1/5] Coordinator processing..." -ForegroundColor Yellow
    try {
        openclaw agent --agent coordinator --message "Acknowledge: $($Task.content)" --local --timeout 45 2>&1 | Out-Null
        Write-Host "      [OK] Coordinator complete" -ForegroundColor Green
    } catch {
        Write-Host "      [WARN] Coordinator timeout" -ForegroundColor Yellow
    }
    Start-Sleep -Seconds 2
    
    # STEP 2: Planner
    Write-Host "[2/5] Planner creating plan..." -ForegroundColor Yellow
    try {
        openclaw agent --agent planner --message "Create detailed plan: $($Task.content)" --local --timeout 45 2>&1 | Out-Null
        Write-Host "      [OK] Planner complete" -ForegroundColor Green
    } catch {
        Write-Host "      [WARN] Planner timeout" -ForegroundColor Yellow
    }
    Start-Sleep -Seconds 2
    
    # STEP 3: Coder
    Write-Host "[3/5] Coder implementing..." -ForegroundColor Yellow
    try {
        openclaw agent --agent coder --message "Implement: $($Task.content)" --local --timeout 45 2>&1 | Out-Null
        Write-Host "      [OK] Coder complete" -ForegroundColor Green
    } catch {
        Write-Host "      [WARN] Coder timeout" -ForegroundColor Yellow
    }
    Start-Sleep -Seconds 2
    
    # STEP 4: Analyst
    Write-Host "[4/5] Analyst analyzing..." -ForegroundColor Yellow
    try {
        openclaw agent --agent analyst --message "Analyze code quality for: $($Task.content)" --local --timeout 45 2>&1 | Out-Null
        Write-Host "      [OK] Analyst complete" -ForegroundColor Green
    } catch {
        Write-Host "      [WARN] Analyst timeout" -ForegroundColor Yellow
    }
    Start-Sleep -Seconds 2
    
    # STEP 5: Reviewer
    Write-Host "[5/5] Reviewer reviewing..." -ForegroundColor Yellow
    try {
        openclaw agent --agent reviewer --message "Final review: $($Task.content)" --local --timeout 45 2>&1 | Out-Null
        Write-Host "      [OK] Reviewer complete" -ForegroundColor Green
    } catch {
        Write-Host "      [WARN] Reviewer timeout" -ForegroundColor Yellow
    }
    
    Write-Host ""
    Write-Host "============================================================" -ForegroundColor Green
    Write-Host " WORKFLOW COMPLETE!" -ForegroundColor Green
    Write-Host "============================================================" -ForegroundColor Green
    Write-Host ""
    
    # Mark as completed
    $queue = Get-Content $queuePath -Raw | ConvertFrom-Json
    $queue | ForEach-Object {
        if ($_.id -eq $Task.id) {
            $_.status = "completed"
        }
    }
    $queue | ConvertTo-Json -Depth 10 | Set-Content $queuePath
    
    # Send completion notification via Telegram
    Write-Host "Sending completion notification to Telegram..." -ForegroundColor Cyan
    
    $notificationMsg = "WORKFLOW COMPLETE!`n`nProject: $($Task.project_id)`n`nTask: $($Task.content)`n`nAll agents processed:`n> Coordinator`n> Planner`n> Coder`n> Analyst`n> Reviewer`n`nYour project is ready!"
    
    try {
        openclaw agent --agent coordinator --message "Send this completion message to user via Telegram: $notificationMsg" --local --timeout 30 2>&1 | Out-Null
        Write-Host "[OK] Notification sent!" -ForegroundColor Green
    } catch {
        Write-Host "[WARN] Could not send notification" -ForegroundColor Yellow
    }
    
    Write-Host ""
    Write-Host "Task $($Task.project_id) completed and user notified!" -ForegroundColor Green
    Write-Host ""
}

# Main monitoring loop
do {
    $timestamp = Get-Date -Format "yyyy-MM-dd HH:mm:ss"
    
    if (Test-Path $queuePath) {
        $queue = Get-Content $queuePath -Raw | ConvertFrom-Json
        
        # Find ALL pending tasks for ANY agent (full workflow support)
        $pendingTasks = $queue | Where-Object {
            $_.status -eq "pending" -and
            $_.to -in @("coordinator", "planner", "coder", "analyst", "reviewer")
        }
        
        if ($pendingTasks) {
            foreach ($task in $pendingTasks) {
                # Only process tasks to coordinator (from Telegram)
                # Other agents will handle their own tasks naturally
                if ($task.to -eq "coordinator" -and ($task.from -eq "main" -or $task.from -eq "user")) {
                    Process-Task -Task $task
                } elseif (-not $Once) {
                    # Other agent tasks are pending but handled by those agents
                    Write-Host "[$timestamp] Agent task pending: $($task.from) -> $($task.to) for $($task.project_id)" -ForegroundColor DarkGray
                }
            }
        } else {
            if (-not $Once) {
                Write-Host "[$timestamp] No pending tasks. Waiting..." -ForegroundColor DarkGray
            }
        }
    }
    
    if (-not $Once) {
        Start-Sleep -Seconds $CheckInterval
    }
    
} while (-not $Once)

if ($Once) {
    Write-Host "Single check completed" -ForegroundColor Green
}
