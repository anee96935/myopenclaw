# OpenClaw Contact Form - Workflow Monitor
# Monitors queue.json and shows agent workflow progress in real-time

Write-Host ""
Write-Host "========================================" -ForegroundColor Cyan
Write-Host "  CONTACT FORM WORKFLOW MONITOR" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""

# Display initial status
Write-Host "[Initial Status]" -ForegroundColor Yellow
Write-Host ""

$queue = Get-Content ".\workspace\shared\queue.json" | ConvertFrom-Json
Write-Host "Queue Messages: $($queue.Count)" -ForegroundColor White

if ($queue.Count -gt 0) {
    Write-Host ""
    Write-Host "Current Queue:" -ForegroundColor Cyan
    $queue | Format-Table @{Label="ID"; Expression={$_.id.Substring(0, 25) + "..."}}, @{Label="From"; Expression={$_.from}}, @{Label="To"; Expression={$_.to}}, @{Label="Status"; Expression={$_.status}} -AutoSize
}

$projectExists = Test-Path ".\workspace\shared\projects\010-contact-form"
Write-Host "Project Folder: $(if ($projectExists) { 'EXISTS' } else { 'Not created yet' })" -ForegroundColor $(if ($projectExists) { 'Green' } else { 'Gray' })

Write-Host ""
Write-Host "----------------------------------------" -ForegroundColor Gray
Write-Host ""

# Instructions
Write-Host "[How to Trigger the Workflow]" -ForegroundColor Yellow
Write-Host ""
Write-Host "The message is in the queue waiting for the coordinator agent." -ForegroundColor White
Write-Host "You need to activate the coordinator agent via:" -ForegroundColor White
Write-Host ""
Write-Host "  Option 1 - Telegram Bot:" -ForegroundColor Cyan
Write-Host "    Send to @Myopenvlaw123_bot:" -ForegroundColor Gray
Write-Host "    'Coordinator: Check the queue and process pending messages'" -ForegroundColor Green
Write-Host ""
Write-Host "  Option 2 - Gateway (if running):" -ForegroundColor Cyan
Write-Host "    1. Open http://localhost:18789" -ForegroundColor Gray
Write-Host "    2. Select 'coordinator' agent from dropdown" -ForegroundColor Gray
Write-Host "    3. Type: 'Check queue and process pending messages'" -ForegroundColor Gray
Write-Host ""

Write-Host "----------------------------------------" -ForegroundColor Gray
Write-Host ""

# Expected workflow
Write-Host "[Expected Workflow Chain]" -ForegroundColor Yellow
Write-Host ""
Write-Host "  1. Main → Coordinator     [PENDING - awaiting coordinator]" -ForegroundColor Yellow
Write-Host "  2. Coordinator → Planner  [Waiting...]" -ForegroundColor Gray
Write-Host "  3. Planner → Coder        [Waiting...]" -ForegroundColor Gray
Write-Host "  4. Coder → Analyst        [Waiting...]" -ForegroundColor Gray
Write-Host "  5. Analyst → Reviewer     [Waiting...]" -ForegroundColor Gray
Write-Host "  6. Reviewer → Complete    [Waiting...]" -ForegroundColor Gray
Write-Host ""

Write-Host "----------------------------------------" -ForegroundColor Gray
Write-Host ""

# Start monitoring
Write-Host "[Live Monitoring - Press Ctrl+C to stop]" -ForegroundColor Yellow
Write-Host ""
Write-Host "Watching queue.json for changes every 2 seconds..." -ForegroundColor Gray
Write-Host ""

$lastQueueCount = $queue.Count
$lastProjectStatus = $projectExists
$iteration = 0

while ($true) {
    Start-Sleep -Seconds 2
    $iteration++
    
    # Check queue
    $currentQueue = Get-Content ".\workspace\shared\queue.json" | ConvertFrom-Json
    $currentQueueCount = $currentQueue.Count
    
    # Check project folder
    $currentProjectExists = Test-Path ".\workspace\shared\projects\010-contact-form"
    
    # Detect changes
    $queueChanged = $currentQueueCount -ne $lastQueueCount
    $projectChanged = $currentProjectExists -ne $lastProjectStatus
    
    if ($queueChanged -or $projectChanged) {
        $timestamp = Get-Date -Format "HH:mm:ss"
        Write-Host "[$timestamp] CHANGE DETECTED!" -ForegroundColor Green
        
        if ($queueChanged) {
            Write-Host "  Queue: $lastQueueCount → $currentQueueCount messages" -ForegroundColor Cyan
            
            # Show queue details
            if ($currentQueueCount -gt 0) {
                Write-Host ""
                Write-Host "  Current Queue:" -ForegroundColor White
                foreach ($msg in $currentQueue) {
                    $statusColor = switch ($msg.status) {
                        "completed" { "Green" }
                        "pending" { "Yellow" }
                        "processing" { "Cyan" }
                        default { "Gray" }
                    }
                    $fromTo = "$($msg.from) → $($msg.to)"
                    Write-Host "    [$($msg.status.ToUpper())] $fromTo" -ForegroundColor $statusColor
                }
                Write-Host ""
            }
        }
        
        if ($projectChanged -and $currentProjectExists) {
            Write-Host "  Project folder CREATED!" -ForegroundColor Green
            Write-Host "    Location: .\workspace\shared\projects\010-contact-form" -ForegroundColor Gray
            
            # Show files
            if (Test-Path ".\workspace\shared\projects\010-contact-form") {
                Write-Host ""
                Write-Host "  Files created:" -ForegroundColor White
                Get-ChildItem ".\workspace\shared\projects\010-contact-form" -Recurse -File | ForEach-Object {
                    $relativePath = $_.FullName.Replace((Get-Location).Path, ".")
                    Write-Host "    - $relativePath" -ForegroundColor Gray
                }
                Write-Host ""
            }
        }
        
        # Update last known state
        $lastQueueCount = $currentQueueCount
        $lastProjectStatus = $currentProjectExists
        
        Write-Host "----------------------------------------" -ForegroundColor Gray
        Write-Host ""
        
        # Check if workflow is complete
        if ($currentProjectExists -and $currentQueueCount -eq 0) {
            Write-Host "WORKFLOW COMPLETE!" -ForegroundColor Green
            Write-Host ""
            Write-Host "The contact form project has been created successfully!" -ForegroundColor Green
            Write-Host "All queue messages have been processed." -ForegroundColor Green
            Write-Host ""
            Write-Host "Check the project files at:" -ForegroundColor Cyan
            Write-Host "  .\workspace\shared\projects\010-contact-form" -ForegroundColor White
            Write-Host ""
            break
        }
    } else {
        # No changes - show heartbeat
        Write-Host "[$iteration] No changes... (Queue: $currentQueueCount, Project: $(if ($currentProjectExists) { 'Exists' } else { 'Not created' }))" -ForegroundColor DarkGray -NoNewline
        Write-Host "`r" -NoNewline
    }
    
    # Safety timeout after 5 minutes
    if ($iteration -gt 150) {
        Write-Host ""
        Write-Host ""
        Write-Host "Monitoring timeout (5 minutes elapsed)" -ForegroundColor Yellow
        Write-Host "The workflow may take longer or require manual intervention." -ForegroundColor Yellow
        break
    }
}

Write-Host ""
Write-Host "========================================" -ForegroundColor Cyan
Write-Host "  MONITORING STOPPED" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""
