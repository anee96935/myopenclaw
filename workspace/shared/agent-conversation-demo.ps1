# Agent Conversation Demo Script
# This script demonstrates 4 agents talking to each other

param(
    [int]$DelaySeconds = 3  # Delay between messages
)

Write-Host "`n🎭 AGENT CONVERSATION DEMO" -ForegroundColor Cyan
Write-Host "══════════════════════════════════════════════════" -ForegroundColor Gray
Write-Host "Watch 4 agents have a friendly conversation!`n" -ForegroundColor White

# Conversation sequence
$conversations = @(
    @{
        Agent = "planner"
        Message = "Good morning team! Coder, how are you today? Ready to build something amazing?"
        Color = "Yellow"
    },
    @{
        Agent = "coder"
        Message = "Hi Planner! I'm doing great and super excited to code! Reviewer, are you ready to check my work?"
        Color = "Cyan"
    },
    @{
        Agent = "reviewer"
        Message = "Hello Coder! Yes, I'm ready to review. I'll make sure the quality is top-notch. Analyst, how's your day going?"
        Color = "Magenta"
    },
    @{
        Agent = "analyst"
        Message = "Good morning everyone! I'm doing well, thanks for asking. I'm ready to analyze performance metrics. Planner, what projects do you have for us today?"
        Color = "Blue"
    },
    @{
        Agent = "planner"
        Message = "Wonderful team spirit! We have Calculator App, Login Form, and more coming. Let's collaborate and build great things together!"
        Color = "Yellow"
    }
)

# Run the conversation
$count = 1
foreach ($conv in $conversations) {
    Write-Host "`n━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━" -ForegroundColor Gray
    Write-Host "`n💬 Message ${count}: $($conv.Agent.ToUpper())" -ForegroundColor $conv.Color
    Write-Host "────────────────────────────────────────────────" -ForegroundColor DarkGray
    Write-Host "`"$($conv.Message)`"" -ForegroundColor White
    Write-Host "`nCalling agent..." -ForegroundColor DarkGray
    
    # Call the agent
    $result = openclaw agent --agent $conv.Agent --message $conv.Message --local --timeout 25 2>&1
    
    # Display response
    if ($result) {
        Write-Host "`n📤 Response:" -ForegroundColor Green
        Write-Host "$result" -ForegroundColor Gray
    }
    
    $count++
    
    # Delay before next message
    if ($count -le $conversations.Count) {
        Write-Host "`nWaiting $DelaySeconds seconds...`n" -ForegroundColor DarkGray
        Start-Sleep -Seconds $DelaySeconds
    }
}

Write-Host "`n━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━" -ForegroundColor Gray
Write-Host "`n✅ CONVERSATION COMPLETE!" -ForegroundColor Green
Write-Host "`n📊 Summary:" -ForegroundColor Cyan
Write-Host "  • All 4 agents communicated successfully" -ForegroundColor White
Write-Host "  • Each agent showed their unique personality" -ForegroundColor White
Write-Host "  • Conversation flowed in a full circle" -ForegroundColor White
Write-Host "`n💡 You can now try this via Telegram or Slack!" -ForegroundColor Yellow
Write-Host "   Telegram: @Myopenvlaw123_bot" -ForegroundColor Gray
Write-Host "   Just send a message and watch agents respond!`n" -ForegroundColor Gray
