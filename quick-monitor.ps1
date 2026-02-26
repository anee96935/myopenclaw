# Quick Monitor - Watch Queue Changes
# Shows when messages are processed

Write-Host ""
Write-Host "════════════════════════════════════════" -ForegroundColor Cyan
Write-Host "   QUEUE MONITOR - Watching for changes" -ForegroundColor Cyan
Write-Host "════════════════════════════════════════" -ForegroundColor Cyan
Write-Host ""

# Initial state
$queue = Get-Content ".\workspace\shared\queue.json" | ConvertFrom-Json
$lastCount = $queue.Count

Write-Host "Initial queue: $lastCount messages" -ForegroundColor White
Write-Host ""
Write-Host "Watching for coordinator to process..." -ForegroundColor Yellow
Write-Host "(Press Ctrl+C to stop)" -ForegroundColor Gray
Write-Host ""

$iteration = 0

while ($true) {
    Start-Sleep -Seconds 2
    $iteration++
    
    $currentQueue = Get-Content ".\workspace\shared\queue.json" | ConvertFrom-Json
    $currentCount = $currentQueue.Count
    
    # Check for changes
    if ($currentCount -ne $lastCount) {
        $timestamp = Get-Date -Format "HH:mm:ss"
        Write-Host "[$timestamp] QUEUE CHANGED!" -ForegroundColor Green
        Write-Host "  Messages: $lastCount -> $currentCount" -ForegroundColor Cyan
        Write-Host ""
        
        # Show current messages
        if ($currentCount -gt 0) {
            Write-Host "  Current queue:" -ForegroundColor White
            foreach ($msg in $currentQueue) {
                $statusColor = if ($msg.status -eq "completed") { "Green" } else { "Yellow" }
                Write-Host "    [$($msg.status)] $($msg.project_id): $($msg.from) -> $($msg.to)" -ForegroundColor $statusColor
            }
            Write-Host ""
        } else {
            Write-Host "  Queue is now empty!" -ForegroundColor Green
            Write-Host ""
        }
        
        $lastCount = $currentCount
    } else {
        Write-Host "[$iteration] Still $currentCount messages..." -NoNewline
        Write-Host "`r" -NoNewline
    }
    
    # Check for project creation
    $projects = Get-ChildItem ".\workspace\shared\projects" -Directory | Where-Object { $_.Name -ne 'TEMPLATE' }
    if ($projects.Count -gt 0) {
        Write-Host ""
        Write-Host ""
        Write-Host "PROJECTS CREATED:" -ForegroundColor Green
        $projects | ForEach-Object {
            Write-Host "  - $($_.Name)" -ForegroundColor Green
            $files = Get-ChildItem $_.FullName -Recurse -File
            Write-Host "    Files: $($files.Count)" -ForegroundColor Gray
        }
        Write-Host ""
    }
    
    # Timeout after 5 minutes
    if ($iteration -gt 150) {
        Write-Host ""
        Write-Host "Monitor timeout (5 minutes)" -ForegroundColor Yellow
        break
    }
}

Write-Host ""
Write-Host "Monitor stopped." -ForegroundColor Gray
Write-Host ""
