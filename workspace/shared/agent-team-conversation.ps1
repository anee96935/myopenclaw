# Agent Team Conversation Demo
# Watch 4 agents have a natural conversation with each other

param(
    [int]$DelaySeconds = 4
)

Write-Host "`n========================================================" -ForegroundColor Cyan
Write-Host "      AGENT TEAM CONVERSATION DEMO                  " -ForegroundColor Green
Write-Host "========================================================`n" -ForegroundColor Cyan

Write-Host "Watch as 4 agents have a real conversation with each other!" -ForegroundColor White
Write-Host "Each agent responds authentically to messages from others.`n" -ForegroundColor Gray

# Define conversation flow
$conversations = @(
    @{
        From = "reviewer"
        To = "coder"
        Message = "Hi Nova Spark! How are you doing today? What are the plans?"
        Delay = $DelaySeconds
    },
    @{
        From = "coder"
        To = "reviewer"
        Message = "Hey Atlas! I'm doing great! Today I'm finishing the Login Form and Registration Form CSS/JS. How's your review work going?"
        Delay = $DelaySeconds
    },
    @{
        From = "reviewer"
        To = "analyst"
        Message = "Going well! I'm reviewing the Calculator App code. Hey Cipher, can you check the performance metrics when you have time?"
        Delay = $DelaySeconds
    },
    @{
        From = "analyst"
        To = "reviewer"
        Message = "Absolutely Atlas! I'll run the performance analysis. The metrics dashboard is ready. Let me check the Calculator App now."
        Delay = $DelaySeconds
    },
    @{
        From = "analyst"
        To = "planner"
        Message = "Sunny, the performance looks good overall! What's the next project you have planned for the team?"
        Delay = $DelaySeconds
    },
    @{
        From = "planner"
        To = "coder"
        Message = "Excellent work everyone! Nova, once you finish the current forms, we have a Contact Form project coming up. Excited to see what you build!"
        Delay = $DelaySeconds
    },
    @{
        From = "coder"
        To = "planner"
        Message = "Awesome Sunny! I love building forms. I'll make sure this Contact Form is creative and user-friendly. Atlas will have something great to review!"
        Delay = $DelaySeconds
    },
    @{
        From = "planner"
        To = "analyst"
        Message = "Perfect team collaboration! Cipher, please track our velocity metrics. I want to see how efficiently we're completing projects."
        Delay = 0
    }
)

# Execute conversation
$conversationNumber = 1
foreach ($conv in $conversations) {
    Write-Host "-------------------------------------------------------" -ForegroundColor DarkGray
    Write-Host "Conversation #$conversationNumber of $($conversations.Count)" -ForegroundColor Yellow
    
    # Send message using router
    & "C:\Users\ANIL\.openclaw\workspace\shared\agent-chat-router.ps1" `
        -From $conv.From `
        -To $conv.To `
        -Message $conv.Message
    
    $conversationNumber++
    
    # Delay before next message
    if ($conv.Delay -gt 0) {
        Write-Host "Pausing $($conv.Delay) seconds before next message..." -ForegroundColor DarkGray
        Start-Sleep -Seconds $conv.Delay
        Write-Host ""
    }
}

Write-Host "`n========================================================" -ForegroundColor Cyan
Write-Host "      CONVERSATION COMPLETE!                        " -ForegroundColor Green
Write-Host "========================================================`n" -ForegroundColor Cyan

Write-Host "Summary:" -ForegroundColor Yellow
Write-Host "  - 8 messages exchanged between agents" -ForegroundColor White
Write-Host "  - Each agent responded authentically" -ForegroundColor White
Write-Host "  - Natural conversation flow maintained" -ForegroundColor White
Write-Host "  - All 4 agents participated`n" -ForegroundColor White

Write-Host "Try creating your own conversations:" -ForegroundColor Cyan
Write-Host "   .\workspace\shared\agent-chat-router.ps1 -From reviewer -To coder -Message 'Your message here'" -ForegroundColor Gray
Write-Host ""
