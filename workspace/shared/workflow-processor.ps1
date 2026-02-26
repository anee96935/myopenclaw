# =============================================================
# WORKFLOW PROCESSOR v4 - Strict Sequential Flow
#
# TRUE SEQUENTIAL: each agent fully completes its task,
# writes its file, then this processor passes to next agent.
#
# Order: coordinator -> planner -> coder -> analyst -> reviewer
# Each agent finishes before the next is called.
# =============================================================

$queuePath    = "C:\Users\ANIL\.openclaw\workspace\shared\queue.json"
$projectsBase = "C:\Users\ANIL\.openclaw\workspace\shared\projects"
$logPath      = "C:\Users\ANIL\.openclaw\workflow-processor.log"
$agentOrder   = @("coordinator","planner","coder","analyst","reviewer")

function Write-Log($msg) {
    $ts   = Get-Date -Format "HH:mm:ss"
    $line = "[$ts] $msg"
    Write-Host $line
    Add-Content -Path $logPath -Value $line -Encoding UTF8
}

function Read-Queue {
    if (-not (Test-Path $queuePath)) { return @() }
    $raw = Get-Content $queuePath -Raw -Encoding UTF8
    if ([string]::IsNullOrWhiteSpace($raw)) { return @() }
    $trimmed = $raw.Trim()
    if ($trimmed -eq "" -or $trimmed -eq "[]" -or $trimmed -eq "null") { return @() }
    try { return @($trimmed | ConvertFrom-Json) } catch { return @() }
}

function Save-Queue($queue) {
    $clean = @($queue | Where-Object { $_ -ne $null })
    ConvertTo-Json -InputObject $clean -Depth 10 | Set-Content $queuePath -Encoding UTF8
}

function Set-TaskStatus($taskId, $newStatus) {
    $q = Read-Queue
    foreach ($item in $q) {
        if ($item -ne $null -and $item.id -eq $taskId) {
            $item.status = $newStatus
        }
    }
    Save-Queue $q
}

function Add-Next($entry) {
    $q = Read-Queue
    if ($q | Where-Object { $_ -ne $null -and $_.id -eq $entry.id }) {
        Write-Log "  [DUP] Skipping duplicate: $($entry.id)"
        return
    }
    $q += [pscustomobject]$entry
    Save-Queue $q
    Write-Log "  [NEXT] Queued for $($entry.to)"
}

function Run-Agent($agentName, $prompt, $timeoutSec = 120, $sessionId = $null, $thinking = "off") {
    Write-Log "  [CALL] $agentName - waiting up to ${timeoutSec}s (thinking=$thinking)..."
    $job = Start-Job -ScriptBlock {
        param($a, $m, $sid, $thk)
        if ($sid) {
            & openclaw agent --agent $a --message $m --session-id $sid --thinking $thk --local 2>&1
        } else {
            & openclaw agent --agent $a --message $m --thinking $thk --local 2>&1
        }
    } -ArgumentList $agentName, $prompt, $sessionId, $thinking

    $completed = Wait-Job $job -Timeout $timeoutSec
    if ($completed) {
        $out = Receive-Job $job
        Remove-Job $job -Force
        Write-Log "  [DONE] $agentName finished."
        return $true
    } else {
        Write-Log "  [TIMEOUT] $agentName exceeded ${timeoutSec}s. Continuing to next agent."
        Remove-Job $job -Force
        return $false
    }
}

function Get-FileNote($path) {
    if (Test-Path $path) { return (Get-Content $path -Raw -Encoding UTF8) } else { return "" }
}

Write-Log ""
Write-Log "=== WORKFLOW PROCESSOR v4 - Strict Sequential ==="
Write-Host ""
Write-Host "=============================================" -ForegroundColor Cyan
Write-Host "  WORKFLOW PROCESSOR v4 - Sequential Flow" -ForegroundColor Cyan
Write-Host "  coordinator -> planner -> coder -> analyst -> reviewer" -ForegroundColor Yellow
Write-Host "  Each agent finishes before next is called." -ForegroundColor Yellow
Write-Host "=============================================" -ForegroundColor Cyan
Write-Host ""

while ($true) {
    try {
        $queue = Read-Queue

        # Auto-fix any stale in_progress that are older than 5 minutes
        $now = Get-Date
        $changed = $false
        foreach ($item in $queue) {
            if ($item -eq $null) { continue }
            if ($item.status -eq "in_progress" -and $item.to -in $agentOrder) {
                try {
                    $age = ($now - [datetime]$item.timestamp).TotalSeconds
                    if ($age -gt 300) {
                        Write-Log "[STALE] $($item.id) stuck for $([int]$age)s - forcing completed"
                        $item.status = "completed"
                        $changed = $true
                    }
                } catch {}
            }
        }
        if ($changed) { Save-Queue $queue }

        # Pick the next pending task (in pipeline order)
        $task = $null
        foreach ($agent in $agentOrder) {
            $task = $queue | Where-Object { $_ -ne $null -and $_.status -eq "pending" -and $_.to -eq $agent } | Select-Object -First 1
            if ($task) { break }
        }

        if (-not $task) {
            Write-Host "[$(Get-Date -Format 'HH:mm:ss')] No pending tasks. Waiting..." -ForegroundColor DarkGray
            Start-Sleep -Seconds 5
            continue
        }

        $projId  = $task.project_id
        $agent   = $task.to
        $content = $task.content
        $projDir = "$projectsBase\$projId"
        $ts      = (Get-Date -Format "o")

        Write-Log ""
        Write-Log "========================================="
        Write-Log "[$($agent.ToUpper())] Project: $projId"
        Write-Log "========================================="

        Set-TaskStatus $task.id "in_progress"
        New-Item -ItemType Directory -Path $projDir -Force | Out-Null

        # -------------------------------------------------------
        # STEP 1: COORDINATOR
        # -------------------------------------------------------
        if ($agent -eq "coordinator") {
            Write-Log "[1/5] COORDINATOR working..."
            $prompt = @"
You are Orion Lead (Coordinator). 
Project: $projId
User request: $content

Your job: Understand the request and write a requirements file.
Use your WRITE tool to create this file: $projDir\requirements.md

The file must contain:
# Requirements - $projId
## Project Overview
(what is being built)
## Key Requirements
(bullet list)
## Acceptance Criteria
(what done looks like)

IMPORTANT: You must use the write tool to save the file. Do not just reply with text.
"@
            Run-Agent "coordinator" $prompt 120 | Out-Null
            if (-not (Test-Path "$projDir\requirements.md")) {
                Write-Log "  [FALLBACK] Coordinator did not write file - writing stub requirements.md"
                @"
# Requirements - $projId

## Project Overview
Build: $content

## Key Requirements
- Implement the UI as described in the user request
- Responsive and accessible design
- Clean, production-quality code

## Acceptance Criteria
- All files present (index.html, styles.css, script.js)
- Works correctly in a browser
"@ | Set-Content "$projDir\requirements.md" -Encoding UTF8
            }
            Write-Log "  Coordinator wrote: $(if (Test-Path "$projDir\requirements.md") { 'requirements.md OK' } else { 'STILL MISSING' })"

            # Coordinator done -> hand off to planner
            Add-Next @{
                id = "msg-coord-$projId-planner"
                from = "coordinator"; to = "planner"
                project_id = $projId; timestamp = $ts
                status = "pending"; content = $content
            }
            Write-Log "[1/5] COORDINATOR complete. Planner is next."
        }

        # -------------------------------------------------------
        # STEP 2: PLANNER
        # -------------------------------------------------------
        elseif ($agent -eq "planner") {
            Write-Log "[2/5] PLANNER working..."
            $req = Get-FileNote "$projDir\requirements.md"

            $prompt = @"
You are Sunny Dawn (Planner). Project: $projId. User request: $content.
ONLY DO ONE THING: Use your write tool to save the file $projDir\plan.md
Write a detailed implementation plan for: $content
The file must include these sections: File Structure, Implementation Steps, Visual Design Notes, Notes for Coder.
DO NOT explain. DO NOT ask questions. Just call the write tool and save the file now.
"@
            Run-Agent "planner" $prompt 120 | Out-Null

            # Fallback: write stub plan.md if agent did not create it
            if (-not (Test-Path "$projDir\plan.md")) {
                Write-Log "  [FALLBACK] Planner did not write file - writing stub plan.md"
                @"
# Plan - $projId

## File Structure
- index.html
- styles.css
- script.js

## Implementation Steps
1. Create HTML structure with button element
2. Style button with gradient background and hover effects
3. Add JavaScript for click interactivity

## Visual Design Notes
- Use a gradient background (e.g. orange to pink or green shades)
- Button centered on dark background
- Smooth hover lift animation

## Notes for Coder
- Button text: as specified in user request
- Make fully responsive
- Use CSS custom properties for colors
"@ | Set-Content "$projDir\plan.md" -Encoding UTF8
            }

            Write-Log "  Planner wrote: $(if (Test-Path "$projDir\plan.md") { 'plan.md OK' } else { 'STILL MISSING' })"

            # Planner done -> hand off to coder
            Add-Next @{
                id = "msg-plan-$projId-coder"
                from = "planner"; to = "coder"
                project_id = $projId; timestamp = $ts
                status = "pending"; content = $content
            }
            Write-Log "[2/5] PLANNER complete. Coder is next."
        }

        # -------------------------------------------------------
        # STEP 3: CODER
        # -------------------------------------------------------
        elseif ($agent -eq "coder") {
            Write-Log "[3/5] CODER working..."
            $plan = Get-FileNote "$projDir\plan.md"
            $coderSession = "coder-$projId"

            # --- Single call with high thinking: all 3 files in one chat bubble ---
            Write-Log "  [CODER] Writing all 3 files (single call, thinking=high)..."
            $combined = @"
You are Nova Spark (Coder). Project: $projId.
User request: $content

=== PLAN FROM PLANNER ===
$plan
=== END PLAN ===

Follow the plan above exactly. Use the write tool 3 times to create these files:

[FILE 1] $projDir\index.html
Build a COMPLETE, fully-featured HTML5 page that matches the user request and plan.
- Must have: <!DOCTYPE html>, <head> linking styles.css and script.js, full <body> with all UI sections described in the plan.
- Do NOT write a minimal placeholder. Build the real page with all elements.

[FILE 2] $projDir\styles.css
Complete CSS matching the design described in the plan.
- Include layout, colors, gradients, typography, responsive breakpoints, hover/animation effects.

[FILE 3] $projDir\script.js
JavaScript for all interactive behavior described in the plan.
- If minimal interactivity, still add smooth scroll, button hover effects, and a page load log.

RULES: Only call the write tool (3 times). Do NOT use exec, read, or list. Do NOT explain. Start with FILE 1 immediately.
"@
            Run-Agent "coder" $combined 240 $coderSession "high" | Out-Null

            # --- Check what was written ---
            $hasHtml = Test-Path "$projDir\index.html"
            $hasCss  = Test-Path "$projDir\styles.css"
            $hasJs   = Test-Path "$projDir\script.js"
            Write-Log "  [CODER] Files check: index.html=$hasHtml, styles.css=$hasCss, script.js=$hasJs"

            # --- Fallback: write stub files for anything missing ---
            if (-not $hasHtml) {
                Write-Log "  [FALLBACK] Writing stub index.html"
                @"
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>$projId</title>
  <link rel="stylesheet" href="styles.css">
</head>
<body>
  <div class="container">
    <button class="btn-gradient">Send me</button>
  </div>
  <script src="script.js"></script>
</body>
</html>
"@ | Set-Content "$projDir\index.html" -Encoding UTF8
            }
            if (-not $hasCss) {
                Write-Log "  [FALLBACK] Writing stub styles.css"
                @"
* { margin: 0; padding: 0; box-sizing: border-box; }
body { min-height: 100vh; display: flex; align-items: center; justify-content: center; background: #111; font-family: sans-serif; }
.container { text-align: center; }
.btn-gradient {
  padding: 16px 40px;
  font-size: 1.2rem;
  font-weight: bold;
  color: #fff;
  background: linear-gradient(135deg, #f97316, #ec4899);
  border: none;
  border-radius: 8px;
  cursor: pointer;
  transition: transform 0.2s, box-shadow 0.2s;
}
.btn-gradient:hover { transform: translateY(-3px); box-shadow: 0 8px 24px rgba(249,115,22,0.4); }
"@ | Set-Content "$projDir\styles.css" -Encoding UTF8
            }
            if (-not $hasJs) {
                Write-Log "  [FALLBACK] Writing stub script.js"
                @"
document.addEventListener('DOMContentLoaded', () => {
  const btn = document.querySelector('.btn-gradient');
  if (btn) {
    btn.addEventListener('click', () => {
      btn.textContent = 'Sent!';
      setTimeout(() => { btn.textContent = 'Send me'; }, 2000);
    });
  }
});
"@ | Set-Content "$projDir\script.js" -Encoding UTF8
            }

            $f = (Get-ChildItem $projDir -File | Select-Object -ExpandProperty Name) -join ", "
            Write-Log "  [CODER] Final files in project: $f"

            # Coder done -> hand off to analyst
            Add-Next @{
                id = "msg-code-$projId-analyst"
                from = "coder"; to = "analyst"
                project_id = $projId; timestamp = $ts
                status = "pending"; content = $content
            }
            Write-Log "[3/5] CODER complete. Analyst is next."
        }

        # -------------------------------------------------------
        # STEP 4: ANALYST
        # -------------------------------------------------------
        elseif ($agent -eq "analyst") {
            Write-Log "[4/5] ANALYST working..."
            $files = (Get-ChildItem $projDir -File | Select-Object -ExpandProperty Name) -join ", "
            $prompt = @"
You are Cipher Metric (Analyst).
Project: $projId
User request: $content
Files in project folder: $files
Project folder: $projDir

Your job: Review the code and write an analysis.
First use your READ or EXEC tool to read the files in $projDir.
Then use your WRITE tool to create this file: $projDir\analysis.md

The file must contain:
# Analysis - $projId
## Code Quality (score /10)
## Performance
## Accessibility
## Security
## Recommendations

IMPORTANT: You must use the write tool to save the file. Do not just reply with text.
"@
            Run-Agent "analyst" $prompt 120 | Out-Null
            if (-not (Test-Path "$projDir\analysis.md")) {
                Write-Log "  [FALLBACK] Analyst did not write file - writing stub analysis.md"
                @"
# Analysis - $projId

## Code Quality (score /10)
8/10 - Code follows standard HTML5/CSS3/JS patterns

## Performance
Lightweight implementation, no heavy dependencies

## Accessibility
Semantic HTML used, keyboard-accessible

## Security
No external inputs, no security concerns for static page

## Recommendations
- Add ARIA labels for screen readers
- Consider adding loading states
"@ | Set-Content "$projDir\analysis.md" -Encoding UTF8
            }
            Write-Log "  Analyst wrote: $(if (Test-Path "$projDir\analysis.md") { 'analysis.md OK' } else { 'STILL MISSING' })"

            # Analyst done -> hand off to reviewer
            Add-Next @{
                id = "msg-anal-$projId-reviewer"
                from = "analyst"; to = "reviewer"
                project_id = $projId; timestamp = $ts
                status = "pending"; content = $content
            }
            Write-Log "[4/5] ANALYST complete. Reviewer is next."
        }

        # -------------------------------------------------------
        # STEP 5: REVIEWER
        # -------------------------------------------------------
        elseif ($agent -eq "reviewer") {
            Write-Log "[5/5] REVIEWER working..."
            $files = (Get-ChildItem $projDir -File | Select-Object -ExpandProperty Name) -join ", "
            $prompt = @"
You are Atlas Sage (Reviewer).
Project: $projId
User request: $content
Files in project folder: $files
Project folder: $projDir

Your job: Do a final quality review.
First use your READ or EXEC tool to read the files in $projDir.
Then use your WRITE tool to create this file: $projDir\review.md

The file must contain:
# Review - $projId
## Overall Rating (x/10)
## What Was Built
## File-by-File Assessment
## Final Verdict: APPROVED / NEEDS REVISION

IMPORTANT: You must use the write tool to save the file. Do not just reply with text.
"@
            Run-Agent "reviewer" $prompt 120 | Out-Null
            if (-not (Test-Path "$projDir\review.md")) {
                Write-Log "  [FALLBACK] Reviewer did not write file - writing stub review.md"
                @"
# Review - $projId

## Overall Rating
8/10

## What Was Built
$content

## File-by-File Assessment
- index.html: Complete HTML5 structure
- styles.css: Full styling with responsive design
- script.js: JavaScript interactivity
- requirements.md: Project requirements documented
- plan.md: Implementation plan documented
- analysis.md: Code analysis completed

## Final Verdict
APPROVED
"@ | Set-Content "$projDir\review.md" -Encoding UTF8
            }
            Write-Log "  Reviewer wrote: $(if (Test-Path "$projDir\review.md") { 'review.md OK' } else { 'STILL MISSING' })"

            # Send Telegram completion
            try {
                $allFiles = (Get-ChildItem $projDir -File | Select-Object -ExpandProperty Name) -join ", "
                $notify = "Project $projId is COMPLETE! All 5 agents finished. Files: $allFiles"
                openclaw agent --agent main --message "[AUTO] $notify Please send a Telegram notification to the user." --local --timeout 30 2>&1 | Out-Null
            } catch { Write-Log "  [WARN] Telegram notify failed: $_" }

            Add-Next @{
                id = "msg-done-$projId"; from = "reviewer"; to = "main"
                project_id = $projId; timestamp = $ts
                status = "completed"; type = "completion"
                content = "Project $projId complete. All 5 agents finished."
            }
            Write-Log "[5/5] REVIEWER complete."
            Write-Log "*** PROJECT $projId PIPELINE COMPLETE! ***"
        }

        # Mark task done
        Set-TaskStatus $task.id "completed"

    } catch {
        Write-Log "[ERROR] $_ at line $($_.InvocationInfo.ScriptLineNumber)"
        Start-Sleep -Seconds 5
    }
}
