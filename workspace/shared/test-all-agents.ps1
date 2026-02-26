# Test All Agents - Verify all agents in dropdown are working

Write-Host "`n╔════════════════════════════════════════════════════════════╗" -ForegroundColor Cyan
Write-Host "║           AGENT DROPDOWN VERIFICATION TEST                ║" -ForegroundColor Cyan
Write-Host "╚════════════════════════════════════════════════════════════╝`n" -ForegroundColor Cyan

# Load configuration
$configPath = "C:\Users\ANIL\.openclaw\openclaw.json"
$config = Get-Content $configPath -Raw | ConvertFrom-Json

Write-Host "📋 Configured Agents:" -ForegroundColor Yellow
Write-Host "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━`n" -ForegroundColor Gray

$agents = $config.agents.list
$agentIcons = @{
    'main' = '🦞'
    'coordinator' = '🎯'
    'planner' = '☀️'
    'coder' = '🎨'
    'analyst' = '📊'
    'reviewer' = '🔍'
}

Write-Host "Total Agents: $($agents.Count)`n" -ForegroundColor Green

foreach ($agent in $agents) {
    $icon = $agentIcons[$agent.id]
    if (-not $icon) { $icon = '🤖' }
    
    Write-Host "  $icon " -NoNewline -ForegroundColor White
    Write-Host "$($agent.id.ToUpper())" -NoNewline -ForegroundColor Cyan
    Write-Host " - " -NoNewline
    Write-Host "$($agent.workspace)" -ForegroundColor Gray
}

Write-Host "`n━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━" -ForegroundColor Gray

Write-Host "`n🧪 Testing Agent Connectivity..." -ForegroundColor Yellow
Write-Host "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━`n" -ForegroundColor Gray

$testResults = @()

foreach ($agent in $agents) {
    $icon = $agentIcons[$agent.id]
    if (-not $icon) { $icon = '🤖' }
    
    Write-Host "Testing $icon $($agent.id)... " -NoNewline -ForegroundColor White
    
    try {
        $testMsg = "Hello, this is a connection test. Please respond with 'OK' or acknowledge this message."
        $response = openclaw agent --agent $agent.id --message $testMsg --local --timeout 15 2>&1
        
        if ($LASTEXITCODE -eq 0) {
            Write-Host "✅ WORKING" -ForegroundColor Green
            $testResults += @{
                agent = $agent.id
                status = "✅ Working"
                icon = $icon
            }
        } else {
            Write-Host "⚠️  ERROR" -ForegroundColor Yellow
            $testResults += @{
                agent = $agent.id
                status = "⚠️ Error"
                icon = $icon
            }
        }
    }
    catch {
        Write-Host "❌ FAILED" -ForegroundColor Red
        $testResults += @{
            agent = $agent.id
            status = "❌ Failed"
            icon = $icon
        }
    }
    
    Start-Sleep -Milliseconds 500
}

Write-Host "`n━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━" -ForegroundColor Gray

Write-Host "`n📊 Test Summary:" -ForegroundColor Cyan
Write-Host "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━`n" -ForegroundColor Gray

foreach ($result in $testResults) {
    Write-Host "  $($result.icon) $($result.agent.PadRight(12)) - $($result.status)" -ForegroundColor White
}

$workingCount = ($testResults | Where-Object { $_.status -like "*Working*" }).Count
$totalCount = $testResults.Count

Write-Host "`n━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━" -ForegroundColor Gray

if ($workingCount -eq $totalCount) {
    Write-Host "`n✅ ALL AGENTS WORKING! ($workingCount/$totalCount)" -ForegroundColor Green
} else {
    Write-Host "`n⚠️  SOME ISSUES DETECTED ($workingCount/$totalCount working)" -ForegroundColor Yellow
}

Write-Host "`n╔════════════════════════════════════════════════════════════╗" -ForegroundColor Cyan
Write-Host "║           GATEWAY DROPDOWN ACCESS                         ║" -ForegroundColor Cyan
Write-Host "╚════════════════════════════════════════════════════════════╝`n" -ForegroundColor Cyan

Write-Host "To see all agents in the dropdown:" -ForegroundColor Yellow
Write-Host "  1. Make sure Gateway is running" -ForegroundColor White
Write-Host "  2. Open: " -NoNewline -ForegroundColor White
Write-Host "http://localhost:18789" -ForegroundColor Cyan
Write-Host "  3. Look at TOP RIGHT corner for agent selector" -ForegroundColor White
Write-Host "  4. Click on the dropdown to see all $totalCount agents`n" -ForegroundColor White

Write-Host "Expected dropdown list:" -ForegroundColor Yellow
foreach ($result in $testResults) {
    Write-Host "  $($result.icon) agent:$($result.agent):$($result.agent)" -ForegroundColor Gray
}

Write-Host "`n━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━`n" -ForegroundColor Gray
