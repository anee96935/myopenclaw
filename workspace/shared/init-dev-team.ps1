# Initialize Multi-Agent Development Team
# This script sets up and verifies the 4-agent collaborative system

Write-Host "`n================================================================" -ForegroundColor Cyan
Write-Host "  Multi-Agent Development Team Initialization" -ForegroundColor Cyan
Write-Host "================================================================`n" -ForegroundColor Cyan

$ErrorActionPreference = "Continue"
$baseDir = "C:\Users\ANIL\.openclaw"
$sharedDir = "$baseDir\workspace\shared"

# Function to test if a file exists and is valid JSON
function Test-JsonFile {
    param([string]$path)
    
    if (Test-Path $path) {
        try {
            $content = Get-Content $path -Raw | ConvertFrom-Json
            return $true
        } catch {
            return $false
        }
    }
    return $false
}

Write-Host "Verification Checklist`n" -ForegroundColor Yellow

# 1. Check Configuration
Write-Host "1. Checking openclaw.json configuration..." -NoNewline
if (Test-JsonFile "$baseDir\openclaw.json") {
    $config = Get-Content "$baseDir\openclaw.json" -Raw | ConvertFrom-Json
    $agents = $config.agents.list | Where-Object { $_.id -in @("planner", "coder", "reviewer", "analyst") }
    if ($agents.Count -eq 4) {
        Write-Host " OK" -ForegroundColor Green
    } else {
        Write-Host " WARNING: Only $($agents.Count)/4 agents found" -ForegroundColor Yellow
    }
} else {
    Write-Host " ERROR: Invalid or missing" -ForegroundColor Red
}

# 2. Check Shared Workspace
Write-Host "2. Checking shared workspace structure..." -NoNewline
$sharedExists = Test-Path $sharedDir
$queueExists = Test-JsonFile "$sharedDir\queue.json"
$pipelineExists = Test-JsonFile "$sharedDir\pipeline.json"
$boardExists = Test-JsonFile "$sharedDir\board.json"

if ($sharedExists -and $queueExists -and $pipelineExists -and $boardExists) {
    Write-Host " OK" -ForegroundColor Green
} else {
    Write-Host " ERROR: Missing files" -ForegroundColor Red
}

# 3. Check Agent Workspaces
Write-Host "3. Checking agent workspaces..." -NoNewline
$agentDirs = @("planner", "coder", "reviewer", "analyst")
$allAgentsExist = $true

foreach ($agent in $agentDirs) {
    $agentPath = "$baseDir\workspace\agents\$agent"
    $requiredFiles = @("IDENTITY.md", "SOUL.md", "AGENTS.md", "USER.md", "TOOLS.md")
    
    foreach ($file in $requiredFiles) {
        if (!(Test-Path "$agentPath\$file")) {
            $allAgentsExist = $false
            break
        }
    }
}

if ($allAgentsExist) {
    Write-Host " OK" -ForegroundColor Green
} else {
    Write-Host " ERROR: Missing agent files" -ForegroundColor Red
}

# 4. Check Dev-Workflow Skill
Write-Host "4. Checking dev-workflow skill..." -NoNewline
if (Test-Path "$sharedDir\skills\dev-workflow\SKILL.md") {
    Write-Host " OK" -ForegroundColor Green
} else {
    Write-Host " ERROR: Missing" -ForegroundColor Red
}

# 5. Check Project Template
Write-Host "5. Checking project template..." -NoNewline
$templatePath = "$sharedDir\projects\TEMPLATE"
$templateFiles = @("README.md", "requirements.md", "plan.md", "review.md", "analysis.md", "discussion.md", "task.json")
$templateComplete = $true

foreach ($file in $templateFiles) {
    if (!(Test-Path "$templatePath\$file")) {
        $templateComplete = $false
        break
    }
}

if ($templateComplete) {
    Write-Host " OK" -ForegroundColor Green
} else {
    Write-Host " ERROR: Incomplete" -ForegroundColor Red
}

# 6. Check Example Project
Write-Host "6. Checking example calculator project..." -NoNewline
$calcPath = "$sharedDir\projects\001-calculator-app"
if ((Test-Path "$calcPath\requirements.md") -and (Test-JsonFile "$calcPath\task.json")) {
    Write-Host " OK" -ForegroundColor Green
} else {
    Write-Host " ERROR: Missing" -ForegroundColor Red
}

# Display Agent Information
Write-Host "`nAgent Team:" -ForegroundColor Yellow
Write-Host "   Planner  - Sunny Dawn (Optimistic architect)" -ForegroundColor White
Write-Host "   Coder    - Nova Spark (Creative maker)" -ForegroundColor White
Write-Host "   Reviewer - Atlas Sage (Skeptical sentinel)" -ForegroundColor White
Write-Host "   Analyst  - Cipher Metric (Methodical processor)" -ForegroundColor White

# Display Communication Status
Write-Host "`nCommunication Queue:" -ForegroundColor Yellow
if (Test-JsonFile "$sharedDir\queue.json") {
    $queue = Get-Content "$sharedDir\queue.json" -Raw | ConvertFrom-Json
    Write-Host "   Messages in queue: $($queue.Count)" -ForegroundColor White
    
    if ($queue.Count -gt 0) {
        foreach ($msg in $queue) {
            Write-Host "   - From: $($msg.from) -> To: $($msg.to)" -ForegroundColor Gray
            Write-Host "     Type: $($msg.type) | Status: $($msg.status)" -ForegroundColor Gray
        }
    }
}

# Display Pipeline Status
Write-Host "`nDevelopment Pipeline:" -ForegroundColor Yellow
if (Test-JsonFile "$sharedDir\pipeline.json") {
    $pipeline = Get-Content "$sharedDir\pipeline.json" -Raw | ConvertFrom-Json
    Write-Host "   Active tasks: $($pipeline.tasks.Count)" -ForegroundColor White
    
    if ($pipeline.tasks.Count -gt 0) {
        foreach ($task in $pipeline.tasks) {
            Write-Host "   - $($task.title)" -ForegroundColor White
            Write-Host "     Status: $($task.status) | Assigned: $($task.current_agent)" -ForegroundColor Gray
        }
    }
}

# Final Summary
Write-Host "`n================================================================" -ForegroundColor Cyan
Write-Host "Multi-Agent Development Team is Ready!`n" -ForegroundColor Green

Write-Host "Next Steps:" -ForegroundColor Yellow
Write-Host "  1. Start an agent: openclaw chat --agent planner" -ForegroundColor White
Write-Host "  2. The Planner will see the Calculator App assignment" -ForegroundColor White
Write-Host "  3. Watch agents collaborate through shared workspace files`n" -ForegroundColor White

Write-Host "Shared Workspace: $sharedDir" -ForegroundColor Gray
Write-Host "Documentation: $baseDir\document_agentics_communication.md`n" -ForegroundColor Gray

Write-Host "================================================================" -ForegroundColor Cyan
