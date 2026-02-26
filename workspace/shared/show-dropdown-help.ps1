# Gateway Dropdown Helper - Visual Guide

Write-Host "`n╔════════════════════════════════════════════════════════════╗" -ForegroundColor Cyan
Write-Host "║        HOW TO ACCESS THE AGENT DROPDOWN                  ║" -ForegroundColor Cyan
Write-Host "╚════════════════════════════════════════════════════════════╝`n" -ForegroundColor Cyan

Write-Host "📍 STEP-BY-STEP GUIDE" -ForegroundColor Yellow
Write-Host "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━`n" -ForegroundColor Gray

Write-Host "1️⃣  Start the Gateway (if not running)" -ForegroundColor Green
Write-Host "   Run in a new PowerShell window:" -ForegroundColor White
Write-Host "   " -NoNewline
Write-Host "openclaw gateway --local" -ForegroundColor Cyan
Write-Host "   " -NoNewline
Write-Host "Or:" -ForegroundColor Gray
Write-Host "   " -NoNewline
Write-Host ".\gateway.cmd`n" -ForegroundColor Cyan

Write-Host "2️⃣  Open Gateway in Browser" -ForegroundColor Green
Write-Host "   URL: " -NoNewline -ForegroundColor White
Write-Host "http://localhost:18789`n" -ForegroundColor Cyan

Write-Host "3️⃣  Find the Agent Selector (TOP RIGHT)" -ForegroundColor Green
Write-Host "   Look for a box that says:" -ForegroundColor White
Write-Host "   " -NoNewline
Write-Host "┌──────────────────────────┐" -ForegroundColor Gray
Write-Host "   " -NoNewline
Write-Host "│ agent:main:main         ▼│" -ForegroundColor Cyan
Write-Host "   " -NoNewline
Write-Host "└──────────────────────────┘`n" -ForegroundColor Gray

Write-Host "4️⃣  Click the Dropdown" -ForegroundColor Green
Write-Host "   You should see ALL 6 agents:" -ForegroundColor White
Write-Host "   " -NoNewline
Write-Host "┌──────────────────────────────┐" -ForegroundColor Gray
Write-Host "   " -NoNewline
Write-Host "│ 🦞 agent:main:main          │" -ForegroundColor White
Write-Host "   " -NoNewline
Write-Host "│ 🎯 agent:coordinator:...    │" -ForegroundColor White
Write-Host "   " -NoNewline
Write-Host "│ ☀️  agent:planner:planner    │" -ForegroundColor White
Write-Host "   " -NoNewline
Write-Host "│ 🎨 agent:coder:coder        │" -ForegroundColor White
Write-Host "   " -NoNewline
Write-Host "│ 📊 agent:analyst:analyst    │" -ForegroundColor White
Write-Host "   " -NoNewline
Write-Host "│ 🔍 agent:reviewer:reviewer  │" -ForegroundColor White
Write-Host "   " -NoNewline
Write-Host "└──────────────────────────────┘`n" -ForegroundColor Gray

Write-Host "5️⃣  Select Any Agent" -ForegroundColor Green
Write-Host "   Click on any agent to switch to it" -ForegroundColor White
Write-Host "   The chat will now go to that agent!`n" -ForegroundColor White

Write-Host "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━" -ForegroundColor Gray

Write-Host "`n🔧 TROUBLESHOOTING" -ForegroundColor Yellow
Write-Host "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━`n" -ForegroundColor Gray

Write-Host "❌ Dropdown not showing?" -ForegroundColor Red
Write-Host "   • Hard refresh: " -NoNewline -ForegroundColor White
Write-Host "Ctrl + Shift + R" -ForegroundColor Cyan
Write-Host "   • Clear cache: " -NoNewline -ForegroundColor White
Write-Host "F12 → Application → Clear Storage" -ForegroundColor Cyan
Write-Host "   • Restart Gateway: Close and run " -NoNewline -ForegroundColor White
Write-Host "openclaw gateway --local`n" -ForegroundColor Cyan

Write-Host "❌ Dropdown shows but agents missing?" -ForegroundColor Red
Write-Host "   • Run: " -NoNewline -ForegroundColor White
Write-Host ".\workspace\shared\test-all-agents.ps1" -ForegroundColor Cyan
Write-Host "   • Check: " -NoNewline -ForegroundColor White
Write-Host "openclaw.json" -ForegroundColor Cyan
Write-Host "     Look for 'agents.list' section`n" -ForegroundColor Gray

Write-Host "❌ Can't switch agents?" -ForegroundColor Red
Write-Host "   • Make sure you're clicking inside the dropdown" -ForegroundColor White
Write-Host "   • Try clicking directly on the agent name" -ForegroundColor White
Write-Host "   • Verify agent is working: " -NoNewline -ForegroundColor White
Write-Host "openclaw agent --agent coordinator --message 'test'`n" -ForegroundColor Cyan

Write-Host "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━" -ForegroundColor Gray

Write-Host "`n💡 QUICK ACTIONS" -ForegroundColor Yellow
Write-Host "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━`n" -ForegroundColor Gray

Write-Host "[1] Start Gateway Now" -ForegroundColor Cyan
Write-Host "[2] Test All Agents" -ForegroundColor Cyan
Write-Host "[3] Open Gateway in Browser" -ForegroundColor Cyan
Write-Host "[4] View Agent Configuration" -ForegroundColor Cyan
Write-Host "[Q] Quit`n" -ForegroundColor Cyan

Write-Host "Select an option: " -NoNewline -ForegroundColor Green
$choice = Read-Host

switch ($choice) {
    "1" {
        Write-Host "`nStarting Gateway...`n" -ForegroundColor Yellow
        Start-Process powershell -ArgumentList "-NoExit", "-Command", "openclaw gateway --local"
        Start-Sleep -Seconds 3
        Write-Host "Gateway should now be running!" -ForegroundColor Green
        Write-Host "Open: " -NoNewline
        Write-Host "http://localhost:18789`n" -ForegroundColor Cyan
    }
    "2" {
        Write-Host "`nTesting all agents...`n" -ForegroundColor Yellow
        & "C:\Users\ANIL\.openclaw\workspace\shared\test-all-agents.ps1"
    }
    "3" {
        Write-Host "`nOpening Gateway in browser...`n" -ForegroundColor Yellow
        Start-Process "http://localhost:18789"
    }
    "4" {
        Write-Host "`nAgent Configuration:`n" -ForegroundColor Yellow
        $config = Get-Content "C:\Users\ANIL\.openclaw\openclaw.json" -Raw | ConvertFrom-Json
        $config.agents.list | ForEach-Object {
            Write-Host "  🤖 $($_.id)" -ForegroundColor Cyan
            Write-Host "     Workspace: $($_.workspace)" -ForegroundColor Gray
        }
        Write-Host ""
    }
    "Q" {
        Write-Host "`nGoodbye!`n" -ForegroundColor Yellow
    }
    default {
        Write-Host "`nInvalid option`n" -ForegroundColor Red
    }
}
