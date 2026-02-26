# Test Agent Workflow - CLI Testing Script
# This script simulates a user request and monitors the agent workflow

Write-Host "`n=== OpenClaw Agent Workflow Test ===" -ForegroundColor Cyan
Write-Host "Date: $(Get-Date -Format 'yyyy-MM-dd HH:mm:ss')`n" -ForegroundColor Gray

# Step 1: Verify clean state
Write-Host "[Step 1] Verifying clean state..." -ForegroundColor Yellow
$queue = Get-Content ".\workspace\shared\queue.json" | ConvertFrom-Json
$projects = Get-ChildItem ".\workspace\shared\projects" -Directory | Where-Object { $_.Name -ne 'TEMPLATE' }

Write-Host "  Queue messages: $($queue.Count)" -ForegroundColor Gray
Write-Host "  Active projects: $($projects.Count)" -ForegroundColor Gray

if ($queue.Count -gt 0) {
    Write-Host "  Queue not empty - clearing..." -ForegroundColor Yellow
    "[]" | Set-Content ".\workspace\shared\queue.json" -Force
}

# Step 2: Add test message to queue (simulating main agent)
Write-Host "`n[Step 2] Simulating user request to main agent..." -ForegroundColor Yellow

$testMessage = @{
    id = "msg-test-$(Get-Date -Format 'yyyyMMddHHmmss')"
    from = "main"
    to = "coordinator"
    project_id = "009-todo-app"
    timestamp = (Get-Date -Format "yyyy-MM-ddTHH:mm:ssZ")
    content = "User requests: Create a todo app with add, delete, and mark complete features. Include local storage and responsive design."
    status = "pending"
}

$queueData = @($testMessage)
$queueData | ConvertTo-Json -Depth 10 | Set-Content ".\workspace\shared\queue.json" -Force

Write-Host "  Added message to queue (from: main, to: coordinator)" -ForegroundColor Green
Write-Host "     Message ID: $($testMessage.id)" -ForegroundColor Gray
Write-Host "     Project: $($testMessage.project_id)" -ForegroundColor Gray

# Step 3: Display queue state
Write-Host "`n[Step 3] Current queue state:" -ForegroundColor Yellow
$currentQueue = Get-Content ".\workspace\shared\queue.json" | ConvertFrom-Json
$currentQueue | ConvertTo-Json -Depth 10 | Write-Host -ForegroundColor White

# Step 4: Instructions for manual agent triggering
Write-Host "`n[Step 4] Next Steps - Trigger Agents Manually:" -ForegroundColor Yellow
Write-Host "  The workflow should proceed automatically via Telegram/Gateway." -ForegroundColor Gray
Write-Host "  Or you can trigger manually:" -ForegroundColor Gray
Write-Host ""
Write-Host "  1. Open Gateway chat (http://localhost:18789)" -ForegroundColor Cyan
Write-Host "  2. Switch to 'coordinator' agent" -ForegroundColor Cyan
Write-Host "  3. Coordinator should see pending message and process it" -ForegroundColor Cyan
Write-Host ""

# Step 5: Monitor queue for changes
Write-Host "`n[Step 5] Monitoring queue for 30 seconds..." -ForegroundColor Yellow
Write-Host "  (Press Ctrl+C to stop monitoring)" -ForegroundColor Gray
Write-Host ""

$startTime = Get-Date
$lastMessageCount = 1

for ($i = 0; $i -lt 30; $i++) {
    Start-Sleep -Seconds 1
    
    $currentQueue = Get-Content ".\workspace\shared\queue.json" | ConvertFrom-Json
    $messageCount = $currentQueue.Count
    
    if ($messageCount -ne $lastMessageCount) {
        Write-Host "  [$(($i + 1))s] Queue changed: $lastMessageCount → $messageCount messages" -ForegroundColor Green
        
        # Show latest message
        if ($messageCount -gt 0) {
            $latestMsg = $currentQueue[-1]
            Write-Host "     Latest: from=$($latestMsg.from) to=$($latestMsg.to) status=$($latestMsg.status)" -ForegroundColor Cyan
        }
        
        $lastMessageCount = $messageCount
    } else {
        Write-Host "  [$(($i + 1))s] No changes ($messageCount messages)" -ForegroundColor Gray -NoNewline
        Write-Host "`r" -NoNewline
    }
    
    # Check if project folder was created
    if (Test-Path ".\workspace\shared\projects\009-todo-app") {
        Write-Host "`n  Project folder created!" -ForegroundColor Green
        break
    }
}

# Step 6: Final status
Write-Host "`n`n[Step 6] Final Status:" -ForegroundColor Yellow

$finalQueue = Get-Content ".\workspace\shared\queue.json" | ConvertFrom-Json
Write-Host "  Queue messages: $($finalQueue.Count)" -ForegroundColor White

if ($finalQueue.Count -gt 0) {
    Write-Host "`n  Queue contents:" -ForegroundColor Cyan
    foreach ($msg in $finalQueue) {
        $statusColor = switch ($msg.status) {
            "completed" { "Green" }
            "pending" { "Yellow" }
            default { "Gray" }
        }
        Write-Host "    [$($msg.status)] $($msg.from) → $($msg.to)" -ForegroundColor $statusColor
    }
}

$projectExists = Test-Path ".\workspace\shared\projects\009-todo-app"
if ($projectExists) {
    Write-Host "`n  Project created: 009-todo-app" -ForegroundColor Green
    Write-Host "     Files:" -ForegroundColor Gray
    Get-ChildItem ".\workspace\shared\projects\009-todo-app" -Recurse -File | ForEach-Object {
        Write-Host "       - $($_.FullName.Replace((Get-Location).Path, '.'))" -ForegroundColor White
    }
} else {
    Write-Host "`n  Project not created yet (may need more time or agent activation)" -ForegroundColor Yellow
}

# Step 7: Recommendations
Write-Host "`n[Step 7] What This Test Shows:" -ForegroundColor Yellow

if ($finalQueue.Count -eq 1 -and $finalQueue[0].status -eq "pending") {
    Write-Host "  Message is still pending - agents have not processed it yet" -ForegroundColor Yellow
    Write-Host "     This means:" -ForegroundColor Gray
    Write-Host "       1. Gateway might not be running" -ForegroundColor Gray
    Write-Host "       2. Agents need to be activated via Gateway/Telegram" -ForegroundColor Gray
    Write-Host "       3. Agents are not auto-processing queue messages" -ForegroundColor Gray
} elseif ($finalQueue.Count -gt 1) {
    Write-Host "  Workflow is progressing! Multiple messages in queue" -ForegroundColor Green
} else {
    Write-Host "  Queue state: $($finalQueue.Count) messages" -ForegroundColor Cyan
}

Write-Host ""
Write-Host "=== Test Complete ===" -ForegroundColor Cyan
Write-Host ""
