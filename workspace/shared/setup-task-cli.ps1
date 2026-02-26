# Task CLI Alias Setup
# Run this to set up the 'task' command globally

Write-Host ""
Write-Host "Setting up TASK CLI command..." -ForegroundColor Cyan
Write-Host ""

# Create function in PowerShell profile
$profilePath = $PROFILE.CurrentUserAllHosts
$profileDir = Split-Path $profilePath -Parent

# Create profile directory if it doesn't exist
if (-not (Test-Path $profileDir)) {
    New-Item -ItemType Directory -Path $profileDir -Force | Out-Null
}

# Add function to profile
$functionCode = @'

# Task CLI Command
function task {
    param(
        [Parameter(Position=0)]
        [string]$Action,
        
        [Parameter(Position=1, ValueFromRemainingArguments=$true)]
        [string[]]$Arguments
    )
    
    & "C:\Users\ANIL\.openclaw\workspace\shared\task.ps1" $Action @Arguments
}

'@

if (Test-Path $profilePath) {
    $currentProfile = Get-Content $profilePath -Raw
    if ($currentProfile -notmatch "function task") {
        Add-Content $profilePath $functionCode
        Write-Host "Task CLI function added to profile" -ForegroundColor Green
    } else {
        Write-Host "Task CLI function already exists in profile" -ForegroundColor Yellow
    }
} else {
    Set-Content $profilePath $functionCode
    Write-Host "Created profile and added Task CLI function" -ForegroundColor Green
}

Write-Host ""
Write-Host "Setup Complete!" -ForegroundColor Green
Write-Host ""
Write-Host "To use immediately, run:" -ForegroundColor Yellow
Write-Host "  . `$PROFILE" -ForegroundColor White
Write-Host ""
Write-Host "Or restart PowerShell" -ForegroundColor Yellow
Write-Host ""
Write-Host "Then you can use:" -ForegroundColor Cyan
Write-Host '  task create "Build an app"' -ForegroundColor White
Write-Host '  task run "Create a form"' -ForegroundColor White
Write-Host "  task list" -ForegroundColor White
Write-Host "  task process" -ForegroundColor White
Write-Host ""
