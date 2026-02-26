$gatewayCmd    = "C:\Users\ANIL\.openclaw\gateway.cmd"
$processorPs1  = "C:\Users\ANIL\.openclaw\workspace\shared\workflow-processor.ps1"
$gatewayPort   = 18789
$chatId        = "6525400162"
$logFile       = "C:\Users\ANIL\.openclaw\startup-init.log"
$agents        = @("coordinator","planner","coder","analyst","reviewer")

function Write-Log($msg) {
    $ts = Get-Date -Format "yyyy-MM-dd HH:mm:ss"
    $line = "[$ts] $msg"
    Write-Host $line
    Add-Content -Path $logFile -Value $line -Encoding UTF8
}

function Get-GatewayPid {
    $line = netstat -ano | Select-String ":18789\s.*LISTENING"
    if ($line) { return ($line.ToString().Trim() -split "\s+")[-1] }
    return $null
}

function Wait-ForGateway {
    for ($i = 0; $i -lt 20; $i++) {
        if (Get-GatewayPid) { return $true }
        Start-Sleep -Seconds 2
    }
    return $false
}

function Send-Telegram($text) {
    openclaw agent --agent main --message $text --local --deliver --channel telegram --reply-to $chatId 2>&1 | Out-Null
}

function Is-ProcessorRunning {
    $procs = Get-WmiObject Win32_Process | Where-Object {
        $_.CommandLine -like "*workflow-processor*"
    }
    return ($procs.Count -gt 0)
}

Write-Log "=== OpenClaw Startup Init BEGIN ==="
Start-Sleep -Seconds 10

# -------------------------------------------------------
# STEP 1: Kill duplicate gateways, start fresh
# -------------------------------------------------------
Write-Log "Checking for existing gateway processes..."
$pids = @()
netstat -ano | Select-String ":18789\s.*LISTENING" | ForEach-Object {
    $pids += ($_.ToString().Trim() -split "\s+")[-1]
}
if ($pids.Count -gt 0) {
    Write-Log "Stopping PIDs: $($pids -join ',')"
    $pids | ForEach-Object { Stop-Process -Id $_ -Force -ErrorAction SilentlyContinue }
    Start-Sleep -Seconds 3
}

Write-Log "Starting fresh gateway..."
Start-Process cmd -ArgumentList "/c `"$gatewayCmd`"" -WindowStyle Normal

# -------------------------------------------------------
# STEP 2: Wait for gateway
# -------------------------------------------------------
Write-Log "Waiting for gateway on port $gatewayPort..."
if (-not (Wait-ForGateway)) {
    Write-Log "ERROR: Gateway did not start - starting processor anyway then exiting."
    if (-not (Is-ProcessorRunning)) {
        Start-Process powershell.exe -ArgumentList "-NoProfile -ExecutionPolicy Bypass -WindowStyle Minimized -File `"$processorPs1`"" -WorkingDirectory "C:\Users\ANIL\.openclaw"
        Write-Log "Processor started (gateway-fail fallback)."
    }
    Send-Telegram "OpenClaw startup WARNING - gateway not responding. Run gateway.cmd manually. Processor launched as fallback."
    exit 1
}
Write-Log "Gateway UP."
Start-Sleep -Seconds 5

# -------------------------------------------------------
# STEP 3: Initialize all agent sessions
# -------------------------------------------------------
Write-Log "Initializing agent sessions..."
$results = @{}
foreach ($a in $agents) {
    Write-Log "  Pinging $a..."
    openclaw agent --agent $a --message "System startup - initialize session." --local --timeout 90 2>&1 | Out-Null
    $ok = ($LASTEXITCODE -eq 0)
    $results[$a] = $ok
    Write-Log "  [$(if ($ok) { 'OK' } else { 'WARN' })] $a"
    Start-Sleep -Seconds 2
}

# -------------------------------------------------------
# STEP 4: Start workflow processor (if not already running)
# -------------------------------------------------------
Write-Log "Checking workflow processor..."
if (Is-ProcessorRunning) {
    Write-Log "Workflow processor already running - skipping."
} else {
    Write-Log "Starting workflow processor..."
    Start-Process powershell.exe -ArgumentList "-NoProfile -ExecutionPolicy Bypass -WindowStyle Minimized -File `"$processorPs1`"" -WorkingDirectory "C:\Users\ANIL\.openclaw"
    Start-Sleep -Seconds 10
    if (Is-ProcessorRunning) {
        Write-Log "Workflow processor started OK."
    } else {
        Write-Log "WARN: Workflow processor may not have started."
    }
}

# -------------------------------------------------------
# STEP 5: Send Telegram summary
# -------------------------------------------------------
$okCount = ($results.Values | Where-Object { $_ }).Count
$dt = Get-Date -Format "dd-MMM-yyyy hh:mm tt"
$lines = ($agents | ForEach-Object { $i = if ($results[$_]) { "v" } else { "!" }; "  [$i] $_" }) -join "`n"
$procStatus = if (Is-ProcessorRunning) { "RUNNING" } else { "WARN: not detected" }
$msg = "OpenClaw System Started - $dt`nGateway: RUNNING port $gatewayPort`nAgents: $okCount / $($agents.Count) ready`nWorkflow Processor: $procStatus`n`n$lines`n`nOpen http://localhost:18789 + Ctrl+Shift+R`nAll agents ready! Send tasks via Telegram."
Write-Log "Sending Telegram notification..."
Send-Telegram $msg
Write-Log "=== Startup complete: $okCount/$($agents.Count) agents, Processor: $procStatus ==="
