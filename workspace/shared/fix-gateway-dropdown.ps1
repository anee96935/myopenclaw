# Fix Gateway Dropdown - Show All Agents

Write-Host ""
Write-Host "============================================================" -ForegroundColor Cyan
Write-Host " FIXING GATEWAY DROPDOWN - SHOW ALL 6 AGENTS" -ForegroundColor Cyan
Write-Host "============================================================" -ForegroundColor Cyan
Write-Host ""

# Check configuration
$configPath = "C:\Users\ANIL\.openclaw\openclaw.json"
$config = Get-Content $configPath -Raw | ConvertFrom-Json
$agents = $config.agents.list

Write-Host "Step 1: Verify Agent Configuration" -ForegroundColor Yellow
Write-Host "-----------------------------------" -ForegroundColor Gray
Write-Host "Found $($agents.Count) agents in openclaw.json:" -ForegroundColor White
foreach ($agent in $agents) {
    Write-Host "  [OK] $($agent.id)" -ForegroundColor Green
}
Write-Host ""

Write-Host "Step 2: Test Agent Connectivity" -ForegroundColor Yellow
Write-Host "--------------------------------" -ForegroundColor Gray
Write-Host "Testing if agents respond..." -ForegroundColor White

$workingAgents = 0
foreach ($agent in $agents) {
    Write-Host "  Testing $($agent.id)... " -NoNewline -ForegroundColor Gray
    try {
        $result = openclaw agent --agent $agent.id --message "ping" --local --timeout 5 2>&1
        if ($LASTEXITCODE -eq 0) {
            Write-Host "OK" -ForegroundColor Green
            $workingAgents++
        } else {
            Write-Host "FAILED" -ForegroundColor Red
        }
    } catch {
        Write-Host "ERROR" -ForegroundColor Red
    }
}
Write-Host "  Working agents: $workingAgents / $($agents.Count)" -ForegroundColor Cyan
Write-Host ""

Write-Host "Step 3: Gateway Restart Required" -ForegroundColor Yellow
Write-Host "---------------------------------" -ForegroundColor Gray
Write-Host "The Gateway needs to be restarted to show all agents." -ForegroundColor White
Write-Host ""
Write-Host "Current Gateway Status:" -ForegroundColor Cyan

# Check if gateway is running
$gatewayProcess = Get-Process | Where-Object { $_.ProcessName -like "*openclaw*" }
if ($gatewayProcess) {
    Write-Host "  Gateway is RUNNING (PID: $($gatewayProcess.Id -join ', '))" -ForegroundColor Green
    Write-Host ""
    Write-Host "ACTION REQUIRED:" -ForegroundColor Red
    Write-Host "  1. Close the current Gateway window/process" -ForegroundColor White
    Write-Host "  2. Restart Gateway with: " -NoNewline -ForegroundColor White
    Write-Host "openclaw gateway --local" -ForegroundColor Cyan
    Write-Host "  3. Refresh browser (Ctrl + Shift + R)" -ForegroundColor White
    Write-Host ""
    Write-Host "Would you like to kill the Gateway process now? (Y/N): " -NoNewline -ForegroundColor Yellow
    $response = Read-Host
    
    if ($response -eq "Y" -or $response -eq "y") {
        Write-Host "  Stopping Gateway..." -ForegroundColor Yellow
        Stop-Process -Id $gatewayProcess.Id -Force
        Start-Sleep -Seconds 2
        Write-Host "  Gateway stopped!" -ForegroundColor Green
        Write-Host ""
        Write-Host "Now restart it:" -ForegroundColor Cyan
        Write-Host "  openclaw gateway --local" -ForegroundColor White
        Write-Host ""
    }
} else {
    Write-Host "  Gateway is NOT running" -ForegroundColor Red
    Write-Host ""
    Write-Host "Start Gateway with:" -ForegroundColor Cyan
    Write-Host "  openclaw gateway --local" -ForegroundColor White
    Write-Host ""
}

Write-Host "Step 4: Browser Cache Clear" -ForegroundColor Yellow
Write-Host "---------------------------" -ForegroundColor Gray
Write-Host "After restarting Gateway, clear browser cache:" -ForegroundColor White
Write-Host "  1. Press F12 to open DevTools" -ForegroundColor Gray
Write-Host "  2. Right-click the refresh button" -ForegroundColor Gray
Write-Host "  3. Select 'Empty Cache and Hard Reload'" -ForegroundColor Gray
Write-Host "  OR just press: Ctrl + Shift + R" -ForegroundColor Cyan
Write-Host ""

Write-Host "Step 5: Verify Dropdown" -ForegroundColor Yellow
Write-Host "-----------------------" -ForegroundColor Gray
Write-Host "After restart and refresh, you should see:" -ForegroundColor White
Write-Host ""
Write-Host "  Dropdown should show:" -ForegroundColor Cyan
foreach ($agent in $agents) {
    Write-Host "    - agent:$($agent.id):$($agent.id)" -ForegroundColor White
}
Write-Host ""

Write-Host "============================================================" -ForegroundColor Cyan
Write-Host " SUMMARY" -ForegroundColor Cyan
Write-Host "============================================================" -ForegroundColor Cyan
Write-Host ""
Write-Host "Total Agents Configured: $($agents.Count)" -ForegroundColor Green
Write-Host "Agents Working: $workingAgents" -ForegroundColor Green
Write-Host ""
Write-Host "Next Steps:" -ForegroundColor Yellow
Write-Host "  1. Restart Gateway: openclaw gateway --local" -ForegroundColor White
Write-Host "  2. Hard refresh browser: Ctrl + Shift + R" -ForegroundColor White
Write-Host "  3. Click dropdown at TOP RIGHT" -ForegroundColor White
Write-Host "  4. You should see all $($agents.Count) agents!" -ForegroundColor White
Write-Host ""
