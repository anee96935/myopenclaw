# View All Configured Agents

Write-Host ""
Write-Host "============================================================" -ForegroundColor Cyan
Write-Host "              CONFIGURED AGENTS LIST                       " -ForegroundColor Cyan
Write-Host "============================================================" -ForegroundColor Cyan
Write-Host ""

$configPath = "C:\Users\ANIL\.openclaw\openclaw.json"
$config = Get-Content $configPath -Raw | ConvertFrom-Json

$agents = $config.agents.list

Write-Host "Total Agents: $($agents.Count)" -ForegroundColor Green
Write-Host "Gateway Port: $($config.gateway.port)" -ForegroundColor Green
$gatewayUrl = "http://localhost:" + $config.gateway.port
Write-Host "Gateway URL: $gatewayUrl" -ForegroundColor Cyan
Write-Host ""

Write-Host "============================================================" -ForegroundColor Gray
Write-Host "AGENT DETAILS" -ForegroundColor Cyan
Write-Host "============================================================" -ForegroundColor Gray
Write-Host ""

$agentDetails = @{
    'main' = @{
        icon = '🦞'
        role = 'General Purpose Agent'
        description = 'Default agent for general tasks'
    }
    'coordinator' = @{
        icon = '🎯'
        role = 'Project Coordinator'
        description = 'Assigns and manages tasks'
    }
    'planner' = @{
        icon = '☀️'
        role = 'Architecture Planner'
        description = 'Creates detailed plans and designs'
    }
    'coder' = @{
        icon = '🎨'
        role = 'Implementation Developer'
        description = 'Writes and implements code'
    }
    'analyst' = @{
        icon = '📊'
        role = 'Code Analyst'
        description = 'Analyzes code quality and metrics'
    }
    'reviewer' = @{
        icon = '🔍'
        role = 'Quality Reviewer'
        description = 'Reviews and approves work'
    }
}

$index = 1
foreach ($agent in $agents) {
    $details = $agentDetails[$agent.id]
    if (-not $details) {
        $details = @{
            icon = '🤖'
            role = 'Custom Agent'
            description = 'User-defined agent'
        }
    }
    
    Write-Host "[$index] " -NoNewline -ForegroundColor Gray
    Write-Host "$($details.icon) " -NoNewline
    Write-Host "$($agent.id.ToUpper())" -ForegroundColor Cyan
    Write-Host "    Role: " -NoNewline -ForegroundColor Gray
    Write-Host "$($details.role)" -ForegroundColor White
    Write-Host "    Description: " -NoNewline -ForegroundColor Gray
    Write-Host "$($details.description)" -ForegroundColor DarkGray
    Write-Host "    Workspace: " -NoNewline -ForegroundColor Gray
    Write-Host "$($agent.workspace)" -ForegroundColor DarkGray
    Write-Host "    Model: " -NoNewline -ForegroundColor Gray
    Write-Host "$($agent.model)" -ForegroundColor DarkGray
    Write-Host "    Dropdown: " -NoNewline -ForegroundColor Gray
    Write-Host "agent:$($agent.id):$($agent.id)" -ForegroundColor Yellow
    Write-Host ""
    
    $index++
}
============================================================" -ForegroundColor Gray
Write-Host ""
Write-Host "AGENT WORKFLOW CHAIN" -ForegroundColor Cyan
Write-Host "============================================================" -ForegroundColor Gray
Write-Host ""

Write-Host "  User/Main" -ForegroundColor White
Write-Host "     |" -ForegroundColor DarkGray
Write-Host "  Coordinator  (Assigns task)" -ForegroundColor Cyan
Write-Host "     |" -ForegroundColor DarkGray
Write-Host "  Planner      (Creates plan)" -ForegroundColor Cyan
Write-Host "     |" -ForegroundColor DarkGray
Write-Host "  Coder        (Implements)" -ForegroundColor Cyan
Write-Host "     |" -ForegroundColor DarkGray
Write-Host "  Analyst      (Analyzes)" -ForegroundColor Cyan
Write-Host "     |" -ForegroundColor DarkGray
Write-Host "  Reviewer     (Reviews)" -ForegroundColor Cyan
Write-Host "     |" -ForegroundColor DarkGray
Write-Host "  Complete!" -ForegroundColor Green
Write-Host ""

Write-Host "============================================================" -ForegroundColor Gray
Write-Host ""
Write-Host "HOW TO ACCESS IN GATEWAY DROPDOWN" -ForegroundColor Yellow
Write-Host "============================================================" -ForegroundColor Gray
Write-Host ""

Write-Host "1. Open Gateway: http://localhost:18789" -ForegroundColor White
Write-Host "2. Look at TOP RIGHT corner" -ForegroundColor White
Write-Host "3. Click the dropdown box showing current agent" -ForegroundColor White
Write-Host "4. Select from $($agents.Count) available agents" -ForegroundColor White
Write-Host ""

Write-Host "============================================================" -ForegroundColor Gray
Write-Host ""

Write-Host "Tip: Use .\workspace\shared\show-dropdown-help.ps1 for visual guide" -ForegroundColor Yellow
Write-Host ""-NoNewline -ForegroundColor Cyan
Write-Host " for visual guide`n" -ForegroundColor White
