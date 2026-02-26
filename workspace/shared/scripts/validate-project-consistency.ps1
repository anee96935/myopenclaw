<#
.SYNOPSIS
    Validates project code for common consistency issues

.DESCRIPTION
    Checks for variable name mismatches between HTML, CSS, and JavaScript files
    Run this before submitting code for review to catch common errors

.PARAMETER ProjectId
    The project ID (e.g., "006-registration-form")

.EXAMPLE
    .\validate-project-consistency.ps1 -ProjectId "006-registration-form"
#>

param(
    [Parameter(Mandatory=$true)]
    [string]$ProjectId
)

$ErrorActionPreference = "Stop"
$projectPath = Join-Path $PSScriptRoot "..\projects\$ProjectId\code"

if (-not (Test-Path $projectPath)) {
    Write-Host "❌ Project code directory not found: $projectPath" -ForegroundColor Red
    exit 1
}

Write-Host "`n🔍 Validating Project: $ProjectId" -ForegroundColor Cyan
Write-Host "=" * 60

$issues = @()
$warnings = @()

# Get all HTML, CSS, and JS files
$htmlFiles = Get-ChildItem -Path $projectPath -Filter "*.html" -File
$cssFiles = Get-ChildItem -Path $projectPath -Filter "*.css" -File
$jsFiles = Get-ChildItem -Path $projectPath -Filter "*.js" -File

Write-Host "`n📁 Files found:" -ForegroundColor Yellow
Write-Host "   HTML: $($htmlFiles.Count)" -ForegroundColor Gray
Write-Host "   CSS:  $($cssFiles.Count)" -ForegroundColor Gray
Write-Host "   JS:   $($jsFiles.Count)" -ForegroundColor Gray

# === CHECK 1: HTML IDs match JavaScript getElementById() === #
Write-Host "`n[1/5] Checking HTML id ↔ JavaScript getElementById()..." -ForegroundColor Cyan

$htmlIds = @()
foreach ($htmlFile in $htmlFiles) {
    $content = Get-Content $htmlFile.FullName -Raw
    $matches = [regex]::Matches($content, 'id=[''"]([^''"]+)[''"]')
    foreach ($match in $matches) {
        $htmlIds += $match.Groups[1].Value
    }
}

$jsGetElementByIds = @()
foreach ($jsFile in $jsFiles) {
    $content = Get-Content $jsFile.FullName -Raw
    $matches = [regex]::Matches($content, 'getElementById\([''"]([^''"]+)[''"]\)')
    foreach ($match in $matches) {
        $jsGetElementByIds += $match.Groups[1].Value
    }
}

# Check for mismatches
foreach ($jsId in $jsGetElementByIds) {
    if ($jsId -notin $htmlIds) {
        $issues += "❌ JavaScript references ID '$jsId' but it's not in HTML"
    }
}

if ($htmlIds.Count -gt 0 -and $jsGetElementByIds.Count -eq 0) {
    $warnings += "⚠️  HTML has $($htmlIds.Count) IDs but no getElementById() calls in JS"
}

# === CHECK 2: Object literal keys match property access === #
Write-Host "[2/5] Checking JavaScript object consistency..." -ForegroundColor Cyan

foreach ($jsFile in $jsFiles) {
    $content = Get-Content $jsFile.FullName -Raw
    
    # Look for fieldMap or similar object definitions
    $objectMatches = [regex]::Matches($content, '(?:const|let|var)\s+(\w+)\s*=\s*\{([^}]+)\}')
    
    foreach ($objMatch in $objectMatches) {
        $objName = $objMatch.Groups[1].Value
        $objBody = $objMatch.Groups[2].Value
        
        # Extract keys from object literal
        $keyMatches = [regex]::Matches($objBody, '(\w+)\s*:')
        $declaredKeys = $keyMatches | ForEach-Object { $_.Groups[1].Value }
        
        # Find property accesses (e.g., fieldMap.name)
        $accessMatches = [regex]::Matches($content, "$objName\.(\w+)")
        $accessedKeys = $accessMatches | ForEach-Object { $_.Groups[1].Value } | Select-Object -Unique
        
        # Check for accesses to undefined keys
        foreach ($accessKey in $accessedKeys) {
            if ($accessKey -notin $declaredKeys -and $accessKey -ne 'value' -and $accessKey -ne 'length') {
                $issues += "❌ '$objName.$accessKey' used but key '$accessKey' not in $objName object (has: $($declaredKeys -join ', '))"
            }
        }
    }
}

# === CHECK 3: CSS classes in HTML match querySelector() === #
Write-Host "[3/5] Checking HTML classes ↔ JavaScript querySelector()..." -ForegroundColor Cyan

$htmlClasses = @()
foreach ($htmlFile in $htmlFiles) {
    $content = Get-Content $htmlFile.FullName -Raw
    $matches = [regex]::Matches($content, 'class=[''"]([^''"]+)[''"]')
    foreach ($match in $matches) {
        $classes = $match.Groups[1].Value -split '\s+'
        $htmlClasses += $classes
    }
}
$htmlClasses = $htmlClasses | Select-Object -Unique

$jsQuerySelectors = @()
foreach ($jsFile in $jsFiles) {
    $content = Get-Content $jsFile.FullName -Raw
    $matches = [regex]::Matches($content, 'querySelector(?:All)?\([''"]\.([^''".\s]+)[''"]?\)')
    foreach ($match in $matches) {
        $jsQuerySelectors += $match.Groups[1].Value
    }
}

foreach ($jsClass in $jsQuerySelectors) {
    if ($jsClass -notin $htmlClasses) {
        $issues += "❌ JavaScript queries class '.$jsClass' but it's not in HTML"
    }
}

# === CHECK 4: Script/link tags point to existing files === #
Write-Host "[4/5] Checking file references (script/link tags)..." -ForegroundColor Cyan

foreach ($htmlFile in $htmlFiles) {
    $content = Get-Content $htmlFile.FullName -Raw
    
    # Check script src
    $scriptMatches = [regex]::Matches($content, '<script[^>]+src=[''"]([^''"]+)[''"]')
    foreach ($match in $scriptMatches) {
        $src = $match.Groups[1].Value
        if (-not $src.StartsWith('http')) {
            $refPath = Join-Path $projectPath $src
            if (-not (Test-Path $refPath)) {
                $issues += "❌ $($htmlFile.Name) references script '$src' but file not found"
            }
        }
    }
    
    # Check link href (CSS)
    $linkMatches = [regex]::Matches($content, '<link[^>]+href=[''"]([^''"]+\.css)[''"]')
    foreach ($match in $linkMatches) {
        $href = $match.Groups[1].Value
        if (-not $href.StartsWith('http')) {
            $refPath = Join-Path $projectPath $href
            if (-not (Test-Path $refPath)) {
                $issues += "❌ $($htmlFile.Name) references stylesheet '$href' but file not found"
            }
        }
    }
}

# === CHECK 5: Look for common incomplete patterns === #
Write-Host "[5/5] Checking for incomplete code patterns..." -ForegroundColor Cyan

foreach ($file in ($htmlFiles + $cssFiles + $jsFiles)) {
    $content = Get-Content $file.FullName -Raw
    
    if ($content -match 'TODO|FIXME|XXX') {
        $warnings += "⚠️  $($file.Name) contains TODO/FIXME comments"
    }
    
    if ($content -match 'undefined' -and $file.Extension -eq '.js') {
        $warnings += "⚠️  $($file.Name) contains 'undefined' - verify this is intentional"
    }
}

# === REPORT RESULTS === #
Write-Host "`n" + ("=" * 60)
Write-Host "`n📊 VALIDATION REPORT" -ForegroundColor Cyan

if ($issues.Count -eq 0 -and $warnings.Count -eq 0) {
    Write-Host "`n✅ All checks passed! No issues found.`n" -ForegroundColor Green
    exit 0
}

if ($issues.Count -gt 0) {
    Write-Host "`n🔴 CRITICAL ISSUES ($($issues.Count)):" -ForegroundColor Red
    foreach ($issue in $issues) {
        Write-Host "   $issue" -ForegroundColor Red
    }
}

if ($warnings.Count -gt 0) {
    Write-Host "`n🟡 WARNINGS ($($warnings.Count)):" -ForegroundColor Yellow
    foreach ($warning in $warnings) {
        Write-Host "   $warning" -ForegroundColor Yellow
    }
}

Write-Host ""

if ($issues.Count -gt 0) {
    Write-Host "❌ Validation failed with $($issues.Count) critical issue(s)" -ForegroundColor Red
    Write-Host "   Please fix these issues before submitting for review.`n" -ForegroundColor Gray
    exit 1
} else {
    Write-Host "⚠️  Validation passed with warnings" -ForegroundColor Yellow
    Write-Host "   Review warnings before submitting.`n" -ForegroundColor Gray
    exit 0
}
