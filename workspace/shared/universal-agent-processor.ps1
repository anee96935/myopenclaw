# Universal Agent Task Processor
# Processes ALL pending agent tasks in the queue automatically

param(
    [int]$CheckInterval = 10,
    [switch]$Once
)

$queuePath = "C:\Users\ANIL\.openclaw\workspace\shared\queue.json"

Write-Host ""
Write-Host "============================================================" -ForegroundColor Cyan
Write-Host " UNIVERSAL AGENT TASK PROCESSOR" -ForegroundColor Cyan
Write-Host "============================================================" -ForegroundColor Cyan
Write-Host ""
Write-Host "Processing all pending agent tasks automatically..." -ForegroundColor Green
Write-Host "Agents: Coordinator, Planner, Coder, Analyst, Reviewer" -ForegroundColor Yellow
Write-Host ""

if (-not $Once) {
    Write-Host "Press Ctrl+C to stop" -ForegroundColor Gray
    Write-Host ""
}

function Process-AgentTask {
    param($Task)
    
    $agentName = $Task.to
    $projectId = $Task.project_id
    $content = $Task.content
    
    Write-Host ""
    Write-Host "------------------------------------------------------------" -ForegroundColor Cyan
    Write-Host " Processing: $($Task.from) -> $agentName" -ForegroundColor Yellow
    Write-Host "------------------------------------------------------------" -ForegroundColor Cyan
    Write-Host "Project: $projectId" -ForegroundColor White
    Write-Host "Task: $content" -ForegroundColor Gray
    Write-Host ""
    
    # Mark as in-progress
    $queue = Get-Content $queuePath -Raw | ConvertFrom-Json
    $queue | ForEach-Object {
        if ($_.id -eq $Task.id) {
            $_.status = "in_progress"
        }
    }
    $queue | ConvertTo-Json -Depth 10 | Set-Content $queuePath
    
    # Call the agent
    Write-Host "Calling $agentName agent..." -ForegroundColor Yellow
    try {
        $result = openclaw agent --agent $agentName --message $content --local --timeout 60 2>&1
        if ($LASTEXITCODE -eq 0) {
            Write-Host "[OK] $agentName completed successfully" -ForegroundColor Green
            
            # Mark as completed
            $queue = Get-Content $queuePath -Raw | ConvertFrom-Json
            $queue | ForEach-Object {
                if ($_.id -eq $Task.id) {
                    $_.status = "completed"
                }
            }
            $queue | ConvertTo-Json -Depth 10 | Set-Content $queuePath
        } else {
            Write-Host "[WARN] $agentName had warnings" -ForegroundColor Yellow
        }
    } catch {
        Write-Host "[ERROR] $agentName failed: $_" -ForegroundColor Red
    }
    
    Start-Sleep -Seconds 2
}

# Main monitoring loop
do {
    $timestamp = Get-Date -Format "yyyy-MM-dd HH:mm:ss"
    
    if (Test-Path $queuePath) {
        $queue = Get-Content $queuePath -Raw | ConvertFrom-Json
        
        # Find ALL pending tasks for ANY agent
        $pendingTasks = $queue | Where-Object {
            $_.status -eq "pending" -and
            $_.to -in @("coordinator", "planner", "coder", "analyst", "reviewer")
        } | Sort-Object timestamp
        
        if ($pendingTasks) {
            $taskCount = ($pendingTasks | Measure-Object).Count
            Write-Host "[$timestamp] Found $taskCount pending task(s)" -ForegroundColor Green
            
            foreach ($task in $pendingTasks) {
                Process-AgentTask -Task $task
            }
        } else {
            if (-not $Once) {
                Write-Host "[$timestamp] No pending tasks. Monitoring..." -ForegroundColor DarkGray
            }
        }
    }
    
    if (-not $Once) {
        Start-Sleep -Seconds $CheckInterval
    }
    
} while (-not $Once)

if ($Once) {
    Write-Host ""
    Write-Host "Single check completed" -ForegroundColor Green
    Write-Host ""
}
