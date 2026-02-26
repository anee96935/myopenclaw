# Coordinator-Led Team Project Demo
# Watch the Coordinator orchestrate all 4 agents on a project

param(
    [int]$DelaySeconds = 3
)

Write-Host "`n========================================================" -ForegroundColor Cyan
Write-Host "      COORDINATOR-LED TEAM PROJECT DEMO" -ForegroundColor Green
Write-Host "========================================================`n" -ForegroundColor Cyan

Write-Host "Orion Lead (Coordinator) manages a new project through the full workflow:" -ForegroundColor White
Write-Host "User Request -> Plan -> Code -> Review -> Analyze -> Deliver`n" -ForegroundColor Gray

# Project workflow coordinated by the Coordinator
$workflow = @(
    @{
        From = "coordinator"
        To = "planner"
        Message = "Sunny, we have a new project: Build a Weather Dashboard. Please create a comprehensive plan with features, data sources, UI design, and implementation steps."
        Delay = $DelaySeconds
    },
    @{
        From = "planner"
        To = "coordinator"
        Message = "Plan complete for Weather Dashboard! I've outlined: real-time weather data, 5-day forecast, location search, responsive design, and API integration with OpenWeather. Implementation steps are ready."
        Delay = $DelaySeconds
    },
    @{
        From = "coordinator"
        To = "coder"
        Message = "Nova, Sunny's plan for the Weather Dashboard is ready. Please implement: fetch weather API, display current conditions, 5-day forecast cards, location search, and responsive layout. Focus on clean code and smooth UX."
        Delay = $DelaySeconds
    },
    @{
        From = "coder"
        To = "coordinator"
        Message = "Weather Dashboard is coded and ready! Built with async/await for API calls, responsive grid layout, smooth animations, and error handling. All features from the plan are implemented."
        Delay = $DelaySeconds
    },
    @{
        From = "coordinator"
        To = "reviewer"
        Message = "Atlas, Nova completed the Weather Dashboard code. Please review: API error handling, code structure, accessibility, security (API key management), and overall quality. Provide feedback on any improvements needed."
        Delay = $DelaySeconds
    },
    @{
        From = "reviewer"
        To = "coordinator"
        Message = "Review complete! Code quality is solid. Suggestions: add loading states, implement retry logic for failed API calls, and enhance keyboard navigation. Overall structure is clean and maintainable."
        Delay = $DelaySeconds
    },
    @{
        From = "coordinator"
        To = "analyst"
        Message = "Cipher, the Weather Dashboard is code-reviewed and ready. Please analyze: page load performance, API response times, bundle size, render performance, and any optimization opportunities."
        Delay = $DelaySeconds
    },
    @{
        From = "analyst"
        To = "coordinator"
        Message = "Analysis complete! Performance metrics: 1.2s load time, 45KB bundle size, smooth 60fps animations. Recommendations: lazy load forecast cards, cache API responses, compress images. Overall excellent performance!"
        Delay = 0
    }
)

# Execute the coordinated workflow
$stepNumber = 1
foreach ($step in $workflow) {
    Write-Host "-------------------------------------------------------" -ForegroundColor DarkGray
    Write-Host "Step #$stepNumber of $($workflow.Count): $($step.From) -> $($step.To)" -ForegroundColor Yellow
    
    # Send message using router
    & "C:\Users\ANIL\.openclaw\workspace\shared\agent-chat-router.ps1" `
        -From $step.From `
        -To $step.To `
        -Message $step.Message
    
    $stepNumber++
    
    # Delay before next step
    if ($step.Delay -gt 0) {
        Write-Host "Pausing $($step.Delay) seconds before next step..." -ForegroundColor DarkGray
        Start-Sleep -Seconds $step.Delay
        Write-Host ""
    }
}

Write-Host "`n========================================================" -ForegroundColor Cyan
Write-Host "      PROJECT WORKFLOW COMPLETE!" -ForegroundColor Green
Write-Host "========================================================`n" -ForegroundColor Cyan

Write-Host "Summary:" -ForegroundColor Yellow
Write-Host "  - Coordinator orchestrated entire project" -ForegroundColor White
Write-Host "  - Planner created the design" -ForegroundColor White
Write-Host "  - Coder built the implementation" -ForegroundColor White
Write-Host "  - Reviewer ensured quality" -ForegroundColor White
Write-Host "  - Analyst optimized performance" -ForegroundColor White
Write-Host "  - All 5 agents collaborated seamlessly`n" -ForegroundColor White

Write-Host "Try coordinating your own projects:" -ForegroundColor Cyan
Write-Host "   .\workspace\shared\agent-chat-router.ps1 -From coordinator -To planner -Message 'New project: ...'" -ForegroundColor Gray
Write-Host ""
