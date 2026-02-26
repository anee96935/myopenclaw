# Simple Auto-Agent Processor - Processes ALL pending agent tasks
# Run this in background to enable full Telegram workflow automation

$queuePath = "C:\Users\ANIL\.openclaw\workspace\shared\queue.json"

Write-Host "Starting Simple Auto-Agent Processor..." -ForegroundColor Green
Write-Host "Checking queue every 5 seconds..." -ForegroundColor Yellow
Write-Host "Press Ctrl+C to stop" -ForegroundColor Gray
Write-Host ""

while ($true) {
    try {
        if (Test-Path $queuePath) {
            # Read queue
            $queueContent = Get-Content $queuePath -Raw
            if ($queueContent.Trim().Length -eq 0 -or $queueContent.Trim() -eq "{}") {
                $queue = @()
            } else {
                $queue = $queueContent | ConvertFrom-Json
                if ($queue -isnot [array]) {
                    $queue = @($queue)
                }
            }
            
            # Find pending tasks
            $pending = $queue | Where-Object {
                $_.status -eq "pending" -and 
                $_.to -in @("coordinator", "planner", "coder", "analyst", "reviewer")
            } | Sort-Object timestamp | Select-Object -First 1
            
            if ($pending) {
                $agent = $pending.to
                $msg = $pending.content
                $proj = $pending.project_id
                
                Write-Host "[$(Get-Date -Format 'HH:mm:ss')] Processing: $agent for $proj" -ForegroundColor Cyan
                
                # Mark in-progress
                foreach ($item in $queue) {
                    if ($item.id -eq $pending.id) {
                        $item.status = "in_progress"
                    }
                }
                $queue | ConvertTo-Json -Depth 10 | Set-Content $queuePath
                
                # Call agent
                $output = openclaw agent --agent $agent --message $msg --local --timeout 90 2>&1
                
                # Mark completed
                $queue = Get-Content $queuePath -Raw | ConvertFrom-Json
                if ($queue -isnot [array]) { $queue = @($queue) }
                foreach ($item in $queue) {
                    if ($item.id -eq $pending.id) {
                        $item.status = "completed"
                    }
                }
                $queue | ConvertTo-Json -Depth 10 | Set-Content $queuePath
                
                Write-Host "  [DONE] $agent completed" -ForegroundColor Green
                Write-Host ""
                
                Start-Sleep -Seconds 2
            } else {
                Start-Sleep -Seconds 5
            }
        } else {
            Start-Sleep -Seconds 5
        }
    } catch {
        Write-Host "[ERROR] $_" -ForegroundColor Red
        Start-Sleep -Seconds 5
    }
}
