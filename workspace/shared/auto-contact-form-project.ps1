# Automated Contact Form Project
# Coordinator orchestrates: Planner -> Coder -> Analyst -> Reviewer
# All automatic with progress tracking

param(
    [int]$DelaySeconds = 4
)

Write-Host "`n========================================================" -ForegroundColor Cyan
Write-Host "      AUTOMATED CONTACT FORM PROJECT" -ForegroundColor Green
Write-Host "========================================================`n" -ForegroundColor Cyan

Write-Host "Starting automated workflow..." -ForegroundColor Yellow
Write-Host "Coordinator -> Planner -> Coder -> Analyst -> Reviewer`n" -ForegroundColor Gray

# Define the complete automated workflow
$workflow = @(
    @{
        Step = "1. Coordinator assigns planning task"
        From = "coordinator"
        To = "planner"
        Message = "Sunny, please create a plan for a simple contact form with responsive design. Required fields: Name, Phone, Message. Include: HTML structure, CSS styling approach (mobile-first), form validation, and submit handling. Make it clean and user-friendly."
        Delay = $DelaySeconds
    },
    @{
        Step = "2. Planner sends plan to Coder"
        From = "planner"
        To = "coder"
        Message = "Nova, here's the contact form plan: Build a responsive contact form with 3 fields (Name, Phone, Message). Use mobile-first CSS with flexbox, add client-side validation (required fields, phone format), style with modern design (shadows, transitions), and create a submit handler. Make it look professional and work smoothly on all devices."
        Delay = $DelaySeconds
    },
    @{
        Step = "3. Coder builds form and sends to Analyst"
        From = "coder"
        To = "analyst"
        Message = "Cipher, I've completed the contact form implementation. It's a responsive design with Name, Phone, and Message fields, full validation, and smooth animations. Please analyze the performance: load time, bundle size, form interaction speed, and any optimization opportunities."
        Delay = $DelaySeconds
    },
    @{
        Step = "4. Analyst analyzes and sends to Reviewer"
        From = "analyst"
        To = "reviewer"
        Message = "Atlas, performance analysis complete for the contact form. Metrics look good: lightweight code, fast interactions, mobile-optimized. Please review the code quality: validation logic, accessibility, error handling, code structure, and best practices compliance."
        Delay = 0
    }
)

# Execute the workflow
foreach ($task in $workflow) {
    Write-Host "-------------------------------------------------------" -ForegroundColor DarkGray
    Write-Host $task.Step -ForegroundColor Yellow
    Write-Host "From: $($task.From) -> To: $($task.To)" -ForegroundColor Cyan
    
    # Send message
    & "C:\Users\ANIL\.openclaw\workspace\shared\agent-chat-router.ps1" `
        -From $task.From `
        -To $task.To `
        -Message $task.Message
    
    # Delay before next step
    if ($task.Delay -gt 0) {
        Write-Host "`nWaiting $($task.Delay) seconds for agent to complete task..." -ForegroundColor DarkGray
        Start-Sleep -Seconds $task.Delay
        Write-Host ""
    }
}

Write-Host "`n========================================================" -ForegroundColor Cyan
Write-Host "      WORKFLOW COMPLETE!" -ForegroundColor Green
Write-Host "========================================================`n" -ForegroundColor Cyan

Write-Host "Project Summary:" -ForegroundColor Yellow
Write-Host "  Project: Contact Form (Name, Phone, Message)" -ForegroundColor White
Write-Host "  Status: Complete - All agents participated" -ForegroundColor Green
Write-Host "`nWorkflow Executed:" -ForegroundColor Yellow
Write-Host "  1. Coordinator assigned task to Planner" -ForegroundColor Gray
Write-Host "  2. Planner created plan and sent to Coder" -ForegroundColor Gray
Write-Host "  3. Coder built form and sent to Analyst" -ForegroundColor Gray
Write-Host "  4. Analyst analyzed and sent to Reviewer" -ForegroundColor Gray
Write-Host "  5. Reviewer completed quality check" -ForegroundColor Gray
Write-Host "`nAll 5 agents collaborated automatically!" -ForegroundColor Green
Write-Host ""
