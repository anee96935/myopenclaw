# Automated Agent Pipeline Trigger
# This script monitors queue.json and automatically triggers agents

param(
    [string]$ProjectId,
    [switch]$Watch,
    [int]$IntervalSeconds = 30
)

$ErrorActionPreference = "Stop"
$baseDir = Split-Path -Parent $PSCommandPath

function Get-PendingMessages {
    param([string]$AgentName)
    
    $queuePath = "$baseDir\queue.json"
    $queue = Get-Content $queuePath | ConvertFrom-Json
    
    return $queue | Where-Object { 
        $_.to -eq $AgentName -and $_.status -eq "pending" 
    }
}

function Invoke-AgentTurn {
    param(
        [string]$AgentName,
        [string]$Message
    )
    
    Write-Host "`n🤖 Triggering $AgentName..." -ForegroundColor Cyan
    
    $cmd = "openclaw agent --agent $AgentName --message `"$Message`" --local --timeout 90"
    Write-Host "   Command: $cmd" -ForegroundColor Gray
    
    try {
        $result = Invoke-Expression $cmd
        Write-Host "   ✓ $AgentName completed" -ForegroundColor Green
        return $true
    }
    catch {
        Write-Host "   ✗ $AgentName failed: $_" -ForegroundColor Red
        return $false
    }
}

function Process-Pipeline {
    Write-Host "`n" ("="*60)
    Write-Host " Automated Agent Pipeline - $(Get-Date -Format 'HH:mm:ss')" -ForegroundColor Yellow
    Write-Host ("="*60)
    
    # Check each agent in order
    $agents = @(
        @{Name="planner"; Message="Check queue for pending tasks. Complete planning and forward to coder automatically."},
        @{Name="coder"; Message="Check queue for pending tasks from planner. Implement the project and forward to reviewer automatically."},
        @{Name="reviewer"; Message="Check queue for pending tasks from coder. Review the code and forward to analyst automatically."},
        @{Name="analyst"; Message="Check queue for pending tasks from reviewer. Analyze the project and deliver results to user."}
    )
    
    foreach ($agent in $agents) {
        $pending = Get-PendingMessages -AgentName $agent.Name
        
        if ($pending) {
            Write-Host "`n📬 $($pending.Count) pending message(s) for $($agent.Name)" -ForegroundColor Cyan
            
            foreach ($msg in $pending) {
                Write-Host "   From: $($msg.from) | Thread: $($msg.thread_id)" -ForegroundColor Gray
                
                $fullMessage = "$($agent.Message) Message: $($msg.content)"
                $success = Invoke-AgentTurn -AgentName $agent.Name -Message $fullMessage
                
                if (-not $success) {
                    Write-Host "   ⚠️  Pipeline stopped due to error" -ForegroundColor Yellow
                    return
                }
                
                Start-Sleep -Seconds 2
            }
        }
        else {
            Write-Host "✓ $($agent.Name): No pending tasks" -ForegroundColor Green
        }
    }
    
    Write-Host "`n" ("="*60)
    Write-Host " Pipeline cycle complete" -ForegroundColor Green
    Write-Host ("="*60) "`n"
}

# Main execution
if ($Watch) {
    Write-Host @"
    
╔══════════════════════════════════════════════════════════╗
║                                                          ║
║        🤖 AUTOMATED AGENT PIPELINE WATCHER 🤖           ║
║                                                          ║
║  Monitoring queue.json every $IntervalSeconds seconds          ║
║  Press Ctrl+C to stop                                    ║
║                                                          ║
╚══════════════════════════════════════════════════════════╝

"@ -ForegroundColor Cyan

    while ($true) {
        Process-Pipeline
        Write-Host "Waiting $IntervalSeconds seconds..." -ForegroundColor Gray
        Start-Sleep -Seconds $IntervalSeconds
    }
}
else {
    # Single run
    Process-Pipeline
}
