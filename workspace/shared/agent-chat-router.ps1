# Agent Chat Router - Real Agent-to-Agent Conversation
# Routes messages between agents for authentic multi-agent conversations

param(
    [Parameter(Mandatory=$true)]
    [string]$Message,
    
    [Parameter(Mandatory=$true)]
    [ValidateSet('planner','coder','reviewer','analyst','coordinator')]
    [string]$From,
    
    [Parameter(Mandatory=$true)]
    [ValidateSet('planner','coder','reviewer','analyst','coordinator')]
    [string]$To,
    
    [switch]$Quiet
)

# Agent icons
$icons = @{
    'planner' = '☀️'
    'coder' = '🎨'
    'reviewer' = '🔍'
    'analyst' = '📊'
    'coordinator' = '🎯'
}

# Agent names
$names = @{
    'planner' = 'Sunny Dawn (Planner)'
    'coder' = 'Nova Spark (Coder)'
    'reviewer' = 'Atlas Sage (Reviewer)'
    'analyst' = 'Cipher Metric (Analyst)'
    'coordinator' = 'Orion Lead (Coordinator)'
}

if (-not $Quiet) {
    Write-Host "`n================================================" -ForegroundColor Gray
    Write-Host "`n$($icons[$From]) $($names[$From]) -> $($icons[$To]) $($names[$To])" -ForegroundColor Cyan
    Write-Host "`nMessage:" -ForegroundColor Yellow
    Write-Host "  '$Message'" -ForegroundColor White
    Write-Host "`nSending to $($names[$To])..." -ForegroundColor DarkGray
}

# Construct message for target agent
$fullMessage = "You received a message from $($names[$From]): '$Message'. Please respond directly to them as yourself."

# Send to target agent
$response = openclaw agent --agent $To --message $fullMessage --local --timeout 30 2>&1

# Extract actual response (remove OpenClaw branding)
$responseLines = $response -split "`n"
$actualResponse = $responseLines | Where-Object { 
    $_ -notmatch "🦞" -and 
    $_ -notmatch "OpenClaw" -and 
    $_ -notmatch "^\s*$" -and
    $_ -notmatch "agent/embedded"
} | Select-Object -Last 3 | Out-String

if (-not $Quiet) {
    Write-Host "`n$($icons[$To]) $($names[$To]) replies:" -ForegroundColor Green
    Write-Host "$actualResponse" -ForegroundColor Cyan
    Write-Host "================================================`n" -ForegroundColor Gray
}

# Return response for chaining
return $actualResponse
