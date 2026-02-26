# Quick Start Script for Multi-Agent Demo
# Run each agent command in sequence to see the workflow

Write-Host "`n================================================================" -ForegroundColor Cyan
Write-Host "  Multi-Agent System - Quick Start Guide" -ForegroundColor Cyan
Write-Host "================================================================`n" -ForegroundColor Cyan

Write-Host "CORRECT COMMANDS TO RUN AGENTS:`n" -ForegroundColor Yellow

Write-Host "Option 1: Interactive TUI (Best for testing)" -ForegroundColor Cyan
Write-Host "  openclaw tui" -ForegroundColor White
Write-Host "  - Opens interactive terminal" -ForegroundColor Gray
Write-Host "  - Select agent from menu" -ForegroundColor Gray
Write-Host "  - Chat naturally with the agent`n" -ForegroundColor Gray

Write-Host "Option 2: Single Agent Turn" -ForegroundColor Cyan
Write-Host "  openclaw agent --agent-id planner --message 'Your message' --local" -ForegroundColor White
Write-Host "  - Runs one agent turn" -ForegroundColor Gray
Write-Host "  - Good for scripting`n" -ForegroundColor Gray

Write-Host "Option 3: Via Telegram (UI-based)" -ForegroundColor Cyan
Write-Host "  1. Open Telegram chat with OpenClaw bot" -ForegroundColor White
Write-Host "  2. Send: /agent planner" -ForegroundColor White
Write-Host "  3. Chat with agent in Telegram`n" -ForegroundColor White

Write-Host "================================================================" -ForegroundColor Cyan
Write-Host "  DEMO: Let's run the TUI" -ForegroundColor Green
Write-Host "================================================================`n" -ForegroundColor Cyan

Write-Host "Press any key to launch TUI (Ctrl+C to cancel)..." -ForegroundColor Yellow
$null = $Host.UI.RawUI.ReadKey('NoEcho,IncludeKeyDown')

Write-Host "`nLaunching TUI...`n" -ForegroundColor Green
openclaw tui
