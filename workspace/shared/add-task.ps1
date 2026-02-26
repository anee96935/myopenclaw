# Task Injector - Add tasks to the queue easily

param(
    [Parameter(Mandatory=$true)]
    [string]$Task,
    
    [switch]$AutoProcess  # Automatically process the task immediately
)

$queuePath = "C:\Users\ANIL\.openclaw\workspace\shared\queue.json"
$projectId = "project-" + (Get-Date -Format "yyyyMMddHHmmss")

Write-Host "`n┌─────────────────────────────────────────────────────────┐" -ForegroundColor Cyan
Write-Host "│ 📋 TASK INJECTOR" -ForegroundColor Cyan
Write-Host "└─────────────────────────────────────────────────────────┘`n" -ForegroundColor Cyan

# Load existing queue
$queue = if (Test-Path $queuePath) {
    Get-Content $queuePath -Raw | ConvertFrom-Json
} else {
    @()
}

# Create new task message
$message = @{
    id = "msg-user-coordinator-" + (Get-Date -Format "yyyyMMddHHmmss")
    project_id = $projectId
    timestamp = (Get-Date -Format "o")
    from = "user"
    to = "coordinator"
    status = "pending"
    content = $Task
}

# Add to queue
$queue += $message
$queue | ConvertTo-Json -Depth 10 | Set-Content $queuePath

Write-Host "✅ Task added to queue!" -ForegroundColor Green
Write-Host "`nTask Details:" -ForegroundColor Yellow
Write-Host "  ID: $($message.id)" -ForegroundColor White
Write-Host "  Project: $projectId" -ForegroundColor White
Write-Host "  Description: $Task" -ForegroundColor White
Write-Host "  Status: pending`n" -ForegroundColor White

if ($AutoProcess) {
    Write-Host "⚡ Auto-processing enabled - starting workflow now...`n" -ForegroundColor Yellow
    & "C:\Users\ANIL\.openclaw\workspace\shared\auto-router.ps1" -Once
} else {
    Write-Host "Task is waiting in queue." -ForegroundColor Cyan
    Write-Host "`nTo process it, run:" -ForegroundColor Yellow
    Write-Host "  .\workspace\shared\auto-router.ps1 -Once" -ForegroundColor Gray
    Write-Host "`nOr start continuous monitoring:" -ForegroundColor Yellow
    Write-Host "  .\workspace\shared\auto-router.ps1`n" -ForegroundColor Gray
}
