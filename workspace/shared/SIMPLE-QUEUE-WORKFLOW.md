# Simple Agent Handoff Example

## Current Projects - Clean State

Let's reset to the simple queue-only workflow:

### Current Situation
- 005-contact-form: Code complete
- 006-registration-form: Code complete

### New Queue State (Simple Handoff)

```json
[
  {
    "id": "msg-005-analysis",
    "from": "coder",
    "to": "analyst",
    "project_id": "005-contact-form",
    "timestamp": "2026-02-17T16:00:00Z",
    "content": "Code complete in projects/005-contact-form/code/ - HTML/CSS/JS form with validation",
    "status": "pending"
  },
  {
    "id": "msg-006-analysis",
    "from": "coder",
    "to": "analyst",
    "project_id": "006-registration-form",
    "timestamp": "2026-02-17T16:00:00Z",
    "content": "Code complete in projects/006-registration-form/code/ - Registration form with password validation",
    "status": "pending"
  }
]
```

**Next Step:** Analyst checks queue, sees 2 pending tasks, analyzes both projects

---

## How to Use This Workflow

### Via Telegram

**Start new project:**
```
Coordinator: Create a todo list app with add/delete/complete functions
```

**Flow automatically:**
1. Planner → creates plan.md → adds to queue (to: coder)
2. Coder → checks queue → writes code → adds to queue (to: analyst)
3. Analyst → checks queue → analyzes → adds to queue (to: reviewer)
4. Reviewer → checks queue → reviews → marks completed ✅

**Check status:**
```
Coordinator: What tasks are in the queue?
```

---

## Via PowerShell (Manual Testing)

### 1. Read Queue
```powershell
Get-Content .\workspace\shared\queue.json | ConvertFrom-Json | Format-Table
```

### 2. Agent Checks Their Messages
```powershell
# Example: Analyst checking for pending work
$queue = Get-Content .\workspace\shared\queue.json | ConvertFrom-Json
$myTasks = $queue | Where-Object { $_.to -eq "analyst" -and $_.status -eq "pending" }
$myTasks
```

### 3. Complete and Hand Off
```powershell
# Update queue file manually or let agent do it
# Agent marks their task completed and adds new handoff
```

---

## Advantages of Queue-Only Workflow

✅ **Simple** - Only one file (queue.json) to manage  
✅ **Clear** - Each message shows who → who  
✅ **Flexible** - Easy to see what's pending  
✅ **No Pipeline** - No complex status tracking needed  
✅ **Direct** - Agent-to-agent handoff is obvious  

---

## File You Can DELETE

You can remove or ignore:
- ❌ `pipeline.json` (not needed with queue-only workflow)
- ❌ `board.json` (not needed)

Keep:
- ✅ `queue.json` (ONLY FILE NEEDED for workflow)
- ✅ `projects/` (your actual work)
