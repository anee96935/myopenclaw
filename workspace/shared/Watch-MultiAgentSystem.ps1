# Real-time Multi-Agent System Monitor
# Watches the shared workspace and displays live updates

param(
    [int]$RefreshInterval = 2  # Seconds between refreshes
)

$sharedDir = "C:\Users\ANIL\.openclaw\workspace\shared"

function Show-Dashboard {
    Clear-Host
    
    Write-Host "================================================================" -ForegroundColor Cyan
    Write-Host "  Multi-Agent System - Live Monitor" -ForegroundColor Cyan
    Write-Host "  Press Ctrl+C to exit | Refresh: every $RefreshInterval sec" -ForegroundColor Gray
    Write-Host "================================================================" -ForegroundColor Cyan
    
    # Pipeline Status
    Write-Host "`nPIPELINE STATUS:" -ForegroundColor Yellow
    Write-Host "-----------------------------------------------------------" -ForegroundColor Gray
    
    try {
        $pipeline = Get-Content "$sharedDir\pipeline.json" -Raw | ConvertFrom-Json
        
        foreach ($task in $pipeline.tasks) {
            $statusColor = switch ($task.status) {
                "planning" { "Cyan" }
                "coding" { "Blue" }
                "review" { "Magenta" }
                "analysis" { "Yellow" }
                "complete" { "Green" }
                default { "White" }
            }
            
            Write-Host "  [$($task.status.ToUpper())]" -ForegroundColor $statusColor -NoNewline
            Write-Host " $($task.title)" -ForegroundColor White
            Write-Host "    Current Agent: $($task.current_agent)" -ForegroundColor Gray
            Write-Host "    Updated: $($task.updated_at)" -ForegroundColor Gray
        }
    } catch {
        Write-Host "  Error reading pipeline" -ForegroundColor Red
    }
    
    # Message Queue
    Write-Host "`nMESSAGE QUEUE:" -ForegroundColor Yellow
    Write-Host "-----------------------------------------------------------" -ForegroundColor Gray
    
    try {
        $queue = Get-Content "$sharedDir\queue.json" -Raw | ConvertFrom-Json
        $pending = $queue | Where-Object { $_.status -eq "pending" }
        
        if ($pending.Count -eq 0) {
            Write-Host "  No pending messages" -ForegroundColor Gray
        } else {
            foreach ($msg in $pending) {
                Write-Host "  From: " -NoNewline -ForegroundColor Gray
                Write-Host "$($msg.from)" -NoNewline -ForegroundColor Cyan
                Write-Host " -> To: " -NoNewline -ForegroundColor Gray
                Write-Host "$($msg.to)" -ForegroundColor Cyan
                Write-Host "    Type: $($msg.type)" -ForegroundColor Gray
                Write-Host "    $($msg.content.Substring(0, [Math]::Min(60, $msg.content.Length)))..." -ForegroundColor White
            }
        }
    } catch {
        Write-Host "  Error reading queue" -ForegroundColor Red
    }
    
    # Agent Activity
    Write-Host "`nAGENT STATUS:" -ForegroundColor Yellow
    Write-Host "-----------------------------------------------------------" -ForegroundColor Gray
    
    $agents = @("planner", "coder", "reviewer", "analyst")
    foreach ($agent in $agents) {
        $agentDir = "C:\Users\ANIL\.openclaw\agents\$agent\sessions"
        
        $icon = switch ($agent) {
            "planner" { "Sun" }
            "coder" { "Art" }
            "reviewer" { "Mag" }
            "analyst" { "Chart" }
        }
        
        if (Test-Path $agentDir) {
            $sessions = Get-ChildItem "$agentDir\*.jsonl" -ErrorAction SilentlyContinue
            $sessionCount = if ($sessions) { $sessions.Count } else { 0 }
            $lastActivity = if ($sessions) { 
                ($sessions | Sort-Object LastWriteTime -Descending | Select-Object -First 1).LastWriteTime.ToString("HH:mm:ss")
            } else { 
                "Never" 
            }
            
            Write-Host "  [$icon] " -NoNewline -ForegroundColor Gray
            Write-Host "$agent" -NoNewline -ForegroundColor White
            Write-Host " - Sessions: $sessionCount, Last: $lastActivity" -ForegroundColor Gray
        } else {
            Write-Host "  [$icon] " -NoNewline -ForegroundColor Gray
            Write-Host "$agent" -NoNewline -ForegroundColor White
            Write-Host " - Not active" -ForegroundColor DarkGray
        }
    }
    
    # Project Files
    Write-Host "`nPROJECT FILES (Calculator App):" -ForegroundColor Yellow
    Write-Host "-----------------------------------------------------------" -ForegroundColor Gray
    
    $projectDir = "$sharedDir\projects\001-calculator-app"
    $files = @("requirements.md", "plan.md", "review.md", "analysis.md")
    
    foreach ($file in $files) {
        $path = "$projectDir\$file"
        if (Test-Path $path) {
            $size = (Get-Item $path).Length
            $modified = (Get-Item $path).LastWriteTime.ToString("HH:mm:ss")
            Write-Host "  [OK] " -NoNewline -ForegroundColor Green
            Write-Host "$file" -NoNewline -ForegroundColor White
            Write-Host " ($size bytes, $modified)" -ForegroundColor Gray
        } else {
            Write-Host "  [ ] " -NoNewline -ForegroundColor DarkGray
            Write-Host "$file" -NoNewline -ForegroundColor DarkGray
            Write-Host " (not created yet)" -ForegroundColor DarkGray
        }
    }
    
    # Code directory
    $codeDir = "$projectDir\code"
    if (Test-Path $codeDir) {
        $codeFiles = Get-ChildItem $codeDir -File -ErrorAction SilentlyContinue
        Write-Host "  [OK] " -NoNewline -ForegroundColor Green
        Write-Host "code/" -NoNewline -ForegroundColor White
        Write-Host " ($($codeFiles.Count) files)" -ForegroundColor Gray
    } else {
        Write-Host "  [ ] " -NoNewline -ForegroundColor DarkGray
        Write-Host "code/" -NoNewline -ForegroundColor DarkGray
        Write-Host " (not created yet)" -ForegroundColor DarkGray
    }
    
    Write-Host "`n================================================================" -ForegroundColor Cyan
    Write-Host "  Monitoring... (Ctrl+C to exit)" -ForegroundColor Gray
    Write-Host "================================================================`n" -ForegroundColor Cyan
}

# Main loop
Write-Host "Starting Multi-Agent System Monitor...`n" -ForegroundColor Green
Start-Sleep -Seconds 1

while ($true) {
    Show-Dashboard
    Start-Sleep -Seconds $RefreshInterval
}
