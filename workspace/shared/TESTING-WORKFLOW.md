# Testing the Agent Workflow

**Date:** 2026-02-17  
**Status:** System configured and ready for testing

---

## What Was Fixed

1. **Main Agent** - Now routes project requests to coordinator instead of creating files directly
2. **Coordinator Agent** - Configured to delegate to specialist team (Planner → Coder → Analyst → Reviewer)
3. **All Sessions Cleared** - Fresh start for all 6 agents

---

## How to Test

### Step 1: Request a Project via Telegram

Send this message to your bot:

```
Create a simple calculator app with add, subtract, multiply, divide functions
```

**OR** if you want to be specific:

```
Main: Create a registration form with name, email, password fields
```

---

### Step 2: Check the Queue

After sending the request, check if the workflow is working:

```powershell
# Check queue messages
Get-Content .\workspace\shared\queue.json | ConvertFrom-Json | ConvertTo-Json -Depth 10
```

**Expected result:** You should see messages being added to the queue

**First message should look like:**
```json
[
  {
    "id": "msg-main-to-coord-...",
    "from": "main",
    "to": "coordinator",
    "content": "User requests: calculator app...",
    "status": "pending"
  }
]
```

Then after coordinator processes it:
```json
[
  {
    "id": "msg-main-to-coord-...",
    "from": "main",
    "to": "coordinator",
    "status": "completed"
  },
  {
    "id": "msg-coord-to-planner-...",
    "from": "coordinator",
    "to": "planner",
    "content": "Create plan for: calculator app...",
    "status": "pending"
  }
]
```

---

### Step 3: Monitor Progress

Watch as messages flow through the team:

1. **Main → Coordinator** ✅ "Got your request, delegating to team"
2. **Coordinator → Planner** ☀️ "Creating specifications..."
3. **Planner → Coder** 🎨 "Implementing code..."
4. **Coder → Analyst** 📊 "Analyzing performance..."
5. **Analyst → Reviewer** 🔍 "Reviewing quality..."
6. **Reviewer → Done** ✅ "Project approved!"

---

### Step 4: Verify Project Files

After workflow completes, check:

```powershell
# See created projects
Get-ChildItem .\workspace\shared\projects -Directory | Select-Object Name

# Check a specific project
Get-ChildItem .\workspace\shared\projects\008-calculator-app -Recurse
```

**Expected structure:**
```
008-calculator-app/
├── requirements.md  (created by coordinator)
├── plan.md          (created by planner)
├── analysis.md      (created by analyst)
├── review.md        (created by reviewer)
└── code/
    ├── index.html   (created by coder)
    ├── styles.css   (created by coder)
    └── script.js    (created by coder)
```

---

## What Success Looks Like

✅ **Queue has messages** from multiple agents (not empty)  
✅ **Each agent adds their work** to the queue before next agent  
✅ **Project folder contains files** from different specialists  
✅ **Telegram shows progress updates** from each stage

---

## Troubleshooting

### Problem: Queue stays empty

**Solution:** Check if main agent's session was cleared:
```powershell
Get-ChildItem .\agents\main\sessions\*.jsonl
```

Should show 0 files. If files exist, clear them:
```powershell
Remove-Item .\agents\main\sessions\*.jsonl -Force
"{}" | Set-Content .\agents\main\sessions\sessions.json
```

### Problem: Main agent still creates files directly

**Solution:** Make sure you're using latest session. Type in Telegram:
```
Tell me your role in the project workflow
```

Main should respond: *"I delegate projects to the coordinator"*

### Problem: Coordinator doesn't delegate

**Solution:** Check coordinator's TOOLS.md has the delegation guide:
```powershell
Get-Content .\workspace\agents\coordinator\TOOLS.md | Select-Object -First 20
```

Should show: "⚠️ CRITICAL: Your Role is to DELEGATE, Not Execute"

---

## Quick Verification Commands

```powershell
# 1. Check all agent configurations exist
Write-Host "`nAgent Configurations:" -ForegroundColor Cyan
foreach ($agent in @('main', 'coordinator', 'planner', 'coder', 'analyst', 'reviewer')) {
    $toolsFile = ".\workspace\agents\$agent\TOOLS.md"
    if (-not (Test-Path $toolsFile)) { $toolsFile = ".\workspace\$agent\TOOLS.md" }
    $exists = Test-Path $toolsFile
    $status = if ($exists) { "✅" } else { "❌" }
    Write-Host "  $status $agent/TOOLS.md"
}

# 2. Check queue status
Write-Host "`nQueue Status:" -ForegroundColor Cyan
$queue = Get-Content .\workspace\shared\queue.json | ConvertFrom-Json
Write-Host "  Messages: $($queue.Count)"

# 3. Check active sessions
Write-Host "`nActive Sessions:" -ForegroundColor Cyan
foreach ($agent in @('main', 'coordinator', 'planner', 'coder', 'analyst', 'reviewer')) {
    $count = (Get-ChildItem ".\agents\$agent\sessions\*.jsonl" -ErrorAction SilentlyContinue).Count
    Write-Host "  $agent: $count"
}
```

---

**Next Step:** Send a project request via Telegram and watch the magic happen! 🚀
