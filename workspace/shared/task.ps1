# Simple Task CLI - Easy task creation and management

param(
    [Parameter(Position=0, Mandatory=$false)]
    [string]$Action = "help",
    
    [Parameter(Position=1, ValueFromRemainingArguments=$true)]
    [string[]]$Arguments
)

$queuePath = "C:\Users\ANIL\.openclaw\workspace\shared\queue.json"

function Show-Help {
    Write-Host ""
    Write-Host "TASK CLI - Simple Task Management" -ForegroundColor Cyan
    Write-Host "=================================" -ForegroundColor Cyan
    Write-Host ""
    Write-Host "USAGE:" -ForegroundColor Yellow
    Write-Host "  task create <description>     - Create a new task" -ForegroundColor White
    Write-Host "  task run <description>        - Create and auto-run task" -ForegroundColor White
    Write-Host "  task list                     - List all tasks" -ForegroundColor White
    Write-Host "  task process                  - Process pending tasks" -ForegroundColor White
    Write-Host "  task clear                    - Clear completed tasks" -ForegroundColor White
    Write-Host "  task help                     - Show this help" -ForegroundColor White
    Write-Host ""
    Write-Host "EXAMPLES:" -ForegroundColor Yellow
    Write-Host '  task create "Build a calculator app"' -ForegroundColor Gray
    Write-Host '  task run "Create a login form"' -ForegroundColor Gray
    Write-Host "  task list" -ForegroundColor Gray
    Write-Host "  task process" -ForegroundColor Gray
    Write-Host ""
}

function New-Task {
    param([string]$Description, [bool]$AutoRun = $false)
    
    if (-not $Description) {
        Write-Host "Error: Task description required" -ForegroundColor Red
        Write-Host 'Usage: task create "Your task description"' -ForegroundColor Yellow
        return
    }
    
    $queue = if (Test-Path $queuePath) {
        Get-Content $queuePath -Raw | ConvertFrom-Json
    } else {
        @()
    }
    
    $projectId = "task-" + (Get-Date -Format "yyyyMMddHHmmss")
    
    $message = @{
        id = "msg-user-coordinator-" + (Get-Date -Format "yyyyMMddHHmmss")
        project_id = $projectId
        timestamp = (Get-Date -Format "o")
        from = "user"
        to = "coordinator"
        status = "pending"
        content = $Description
    }
    
    $queue += $message
    $queue | ConvertTo-Json -Depth 10 | Set-Content $queuePath
    
    Write-Host ""
    Write-Host "Task Created!" -ForegroundColor Green
    Write-Host "  ID: $($message.id)" -ForegroundColor Gray
    Write-Host "  Project: $projectId" -ForegroundColor Gray
    Write-Host "  Task: $Description" -ForegroundColor White
    Write-Host ""
    
    if ($AutoRun) {
        Write-Host "Auto-processing..." -ForegroundColor Yellow
        Write-Host ""
        & "C:\Users\ANIL\.openclaw\workspace\shared\auto-router.ps1" -Once
    } else {
        Write-Host "To process:" -ForegroundColor Cyan
        Write-Host "  task process" -ForegroundColor Gray
        Write-Host ""
    }
}

function Get-Tasks {
    if (-not (Test-Path $queuePath)) {
        Write-Host ""
        Write-Host "No tasks found" -ForegroundColor Yellow
        Write-Host ""
        return
    }
    
    $queue = Get-Content $queuePath -Raw | ConvertFrom-Json
    
    if ($queue.Count -eq 0) {
        Write-Host ""
        Write-Host "No tasks found" -ForegroundColor Yellow
        Write-Host ""
        return
    }
    
    Write-Host ""
    Write-Host "TASKS" -ForegroundColor Cyan
    Write-Host "=====" -ForegroundColor Cyan
    Write-Host ""
    
    $pending = $queue | Where-Object { $_.status -eq "pending" }
    $inProgress = $queue | Where-Object { $_.status -eq "in_progress" }
    $completed = $queue | Where-Object { $_.status -eq "completed" }
    
    if ($pending.Count -gt 0) {
        Write-Host "PENDING ($($pending.Count)):" -ForegroundColor Yellow
        foreach ($task in $pending) {
            Write-Host "  [ ] $($task.content)" -ForegroundColor White
            Write-Host "      From: $($task.from) -> To: $($task.to)" -ForegroundColor DarkGray
        }
        Write-Host ""
    }
    
    if ($inProgress.Count -gt 0) {
        Write-Host "IN PROGRESS ($($inProgress.Count)):" -ForegroundColor Cyan
        foreach ($task in $inProgress) {
            Write-Host "  [~] $($task.content)" -ForegroundColor White
            Write-Host "      From: $($task.from) -> To: $($task.to)" -ForegroundColor DarkGray
        }
        Write-Host ""
    }
    
    if ($completed.Count -gt 0) {
        Write-Host "COMPLETED ($($completed.Count)):" -ForegroundColor Green
        foreach ($task in $completed | Select-Object -Last 5) {
            Write-Host "  [X] $($task.content)" -ForegroundColor DarkGray
        }
        if ($completed.Count -gt 5) {
            Write-Host "  ... and $($completed.Count - 5) more" -ForegroundColor DarkGray
        }
        Write-Host ""
    }
    
    Write-Host "Total: $($queue.Count) tasks" -ForegroundColor Gray
    Write-Host ""
}

function Invoke-ProcessTasks {
    Write-Host ""
    Write-Host "Processing pending tasks..." -ForegroundColor Yellow
    Write-Host ""
    & "C:\Users\ANIL\.openclaw\workspace\shared\auto-router.ps1" -Once
}

function Clear-CompletedTasks {
    if (-not (Test-Path $queuePath)) {
        Write-Host ""
        Write-Host "No tasks to clear" -ForegroundColor Yellow
        Write-Host ""
        return
    }
    
    $queue = Get-Content $queuePath -Raw | ConvertFrom-Json
    $completed = $queue | Where-Object { $_.status -eq "completed" }
    
    if ($completed.Count -eq 0) {
        Write-Host ""
        Write-Host "No completed tasks to clear" -ForegroundColor Yellow
        Write-Host ""
        return
    }
    
    $newQueue = $queue | Where-Object { $_.status -ne "completed" }
    $newQueue | ConvertTo-Json -Depth 10 | Set-Content $queuePath
    
    Write-Host ""
    Write-Host "Cleared $($completed.Count) completed tasks" -ForegroundColor Green
    Write-Host ""
}

# Main logic
switch ($Action.ToLower()) {
    "create" {
        $taskDesc = $Arguments -join " "
        New-Task -Description $taskDesc -AutoRun $false
    }
    "run" {
        $taskDesc = $Arguments -join " "
        New-Task -Description $taskDesc -AutoRun $true
    }
    "list" {
        Get-Tasks
    }
    "process" {
        Invoke-ProcessTasks
    }
    "clear" {
        Clear-CompletedTasks
    }
    "help" {
        Show-Help
    }
    default {
        if ($Action) {
            # Treat everything as task description for quick create
            $fullDesc = @($Action) + $Arguments -join " "
            Write-Host ""
            Write-Host "Quick create mode..." -ForegroundColor Cyan
            New-Task -Description $fullDesc -AutoRun $false
        } else {
            Show-Help
        }
    }
}
