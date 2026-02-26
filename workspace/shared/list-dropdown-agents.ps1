# View All Configured Agents - Simple Version

$configPath = "C:\Users\ANIL\.openclaw\openclaw.json"
$config = Get-Content $configPath -Raw | ConvertFrom-Json

Write-Host ""
Write-Host "============================================================" -ForegroundColor Cyan
Write-Host " CONFIGURED AGENTS - DROPDOWN LIST" -ForegroundColor Cyan
Write-Host "============================================================" -ForegroundColor Cyan
Write-Host ""

$agents = $config.agents.list

Write-Host "Total Agents: " -NoNewline -ForegroundColor Yellow
Write-Host $agents.Count -ForegroundColor Green

Write-Host "Gateway URL: " -NoNewline -ForegroundColor Yellow
Write-Host "http://localhost:18789" -ForegroundColor Cyan

Write-Host ""
Write-Host "------------------------------------------------------------" -ForegroundColor Gray
Write-Host "AGENTS IN DROPDOWN" -ForegroundColor Cyan
Write-Host "------------------------------------------------------------" -ForegroundColor Gray
Write-Host ""

$num = 1
foreach ($agent in $agents) {
    $icon = switch ($agent.id) {
        "main" { "[MAIN]" }
        "coordinator" { "[COORD]" }
        "planner" { "[PLAN]" }
        "coder" { "[CODE]" }
        "analyst" { "[ANALZ]" }
        "reviewer" { "[REVIEW]" }
        default { "[AGENT]" }
    }
    
    Write-Host " $num. " -NoNewline -ForegroundColor Gray
    Write-Host "$icon " -NoNewline -ForegroundColor White
    Write-Host "agent:$($agent.id):$($agent.id)" -ForegroundColor Cyan
    $num++
}

Write-Host ""
Write-Host "------------------------------------------------------------" -ForegroundColor Gray
Write-Host ""

Write-Host "HOW TO ACCESS DROPDOWN:" -ForegroundColor Yellow
Write-Host "  1. Open http://localhost:18789 in browser" -ForegroundColor White
Write-Host "  2. Look at TOP RIGHT corner" -ForegroundColor White  
Write-Host "  3. Click on the agent selector dropdown" -ForegroundColor White
Write-Host "  4. You will see all $($agents.Count) agents listed above" -ForegroundColor White

Write-Host ""
Write-Host "WORKFLOW:" -ForegroundColor Yellow
Write-Host "  User -> Coordinator -> Planner -> Coder -> Analyst -> Reviewer" -ForegroundColor Cyan

Write-Host ""
Write-Host "TEST AGENTS:" -ForegroundColor Yellow
Write-Host "  Run: .\workspace\shared\test-all-agents.ps1" -ForegroundColor Gray

Write-Host ""
Write-Host "============================================================" -ForegroundColor Cyan
Write-Host ""
