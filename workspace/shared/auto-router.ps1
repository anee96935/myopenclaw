# Automatic Workflow Router
# Monitors queue.json and automatically routes tasks through the team
# No manual dropdown selection needed!

param(
    [int]$CheckInterval = 5,  # Check every 5 seconds
    [switch]$Once  # Run once instead of continuous monitoring
)

$queuePath = "C:\Users\ANIL\.openclaw\workspace\shared\queue.json"
$workflowScript = "C:\Users\ANIL\.openclaw\workspace\shared\auto-team-workflow.ps1"

Write-Host "`n╔════════════════════════════════════════════════════════════╗" -ForegroundColor Cyan
Write-Host "║        AUTOMATIC WORKFLOW ROUTER (Active)                 ║" -ForegroundColor Cyan
Write-Host "╚════════════════════════════════════════════════════════════╝`n" -ForegroundColor Cyan

Write-Host "✓ Monitoring queue for new tasks" -ForegroundColor Green
Write-Host "✓ Auto-routing: Coordinator → Planner → Coder → Analyst → Reviewer" -ForegroundColor Green
Write-Host "✓ No dropdown needed - fully automated!`n" -ForegroundColor Green

if ($Once) {
    Write-Host "Mode: Single check" -ForegroundColor Yellow
} else {
    Write-Host "Mode: Continuous monitoring (every $CheckInterval seconds)" -ForegroundColor Yellow
    Write-Host "Press Ctrl+C to stop`n" -ForegroundColor Gray
}

function Process-PendingTasks {
    if (-not (Test-Path $queuePath)) {
        return $false
    }
    
    $queue = Get-Content $queuePath -Raw | ConvertFrom-Json
    
    # Look for tasks from main/user to coordinator that are pending
    $coordinatorTasks = $queue | Where-Object {
        $_.to -eq "coordinator" -and 
        $_.status -eq "pending" -and
        ($_.from -eq "main" -or $_.from -eq "user")
    }
    
    if ($coordinatorTasks.Count -eq 0) {
        return $false
    }
    
    foreach ($task in $coordinatorTasks) {
        Write-Host "`n┌─────────────────────────────────────────────────────────┐" -ForegroundColor Green
        Write-Host "│ 🚀 NEW TASK DETECTED!" -ForegroundColor Green
        Write-Host "└─────────────────────────────────────────────────────────┘" -ForegroundColor Green
        
        Write-Host "`n📋 Task Details:" -ForegroundColor Cyan
        Write-Host "  ID: $($task.id)" -ForegroundColor White
        Write-Host "  Project: $($task.project_id)" -ForegroundColor White
        Write-Host "  From: $($task.from)" -ForegroundColor White
        Write-Host "  Description: $($task.content)" -ForegroundColor White
        
        Write-Host "`n⚡ Starting automated workflow..." -ForegroundColor Yellow
        
        # Mark this task as in-progress so we don't process it again
        $queue | ForEach-Object {
            if ($_.id -eq $task.id) {
                $_.status = "in_progress"
            }
        }
        $queue | ConvertTo-Json -Depth 10 | Set-Content $queuePath
        
        # Launch the automated workflow
        try {
            & $workflowScript -TaskDescription $task.content -ProjectId $task.project_id
            
            # Mark as completed
            $queue = Get-Content $queuePath -Raw | ConvertFrom-Json
            $queue | ForEach-Object {
                if ($_.id -eq $task.id) {
                    $_.status = "completed"
                }
            }
            $queue | ConvertTo-Json -Depth 10 | Set-Content $queuePath
            
            Write-Host "`n✅ Workflow completed successfully!" -ForegroundColor Green
        }
        catch {
            Write-Host "`n❌ Error in workflow: $_" -ForegroundColor Red
            
            # Mark as failed
            $queue = Get-Content $queuePath -Raw | ConvertFrom-Json
            $queue | ForEach-Object {
                if ($_.id -eq $task.id) {
                    $_.status = "failed"
                }
            }
            $queue | ConvertTo-Json -Depth 10 | Set-Content $queuePath
        }
    }
    
    return $true
}

# Main loop
do {
    $timestamp = Get-Date -Format "yyyy-MM-dd HH:mm:ss"
    
    $processed = Process-PendingTasks
    
    if (-not $processed -and -not $Once) {
        Write-Host "[$timestamp] Waiting for tasks..." -ForegroundColor DarkGray
    }
    
    if (-not $Once) {
        Start-Sleep -Seconds $CheckInterval
    }
    
} while (-not $Once)

if ($Once) {
    Write-Host "`n✓ Single check completed" -ForegroundColor Green
}
