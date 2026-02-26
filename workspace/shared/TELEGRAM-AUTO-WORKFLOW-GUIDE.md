# TELEGRAM AUTO-WORKFLOW QUICK START

## System is NOW ACTIVE! ✅

The auto-workflow monitor is running in the background and will automatically process all tasks.

## How to Use

### 1. Send Task via Telegram
Send a message to your bot in this format:
```
coordinator: <your task description>
```

**Examples:**
- `coordinator: create a registration form`
- `coordinator: build a contact form with name, email, and message`
- `coordinator: create a login page with authentication`

### 2. Automatic Processing
The system will automatically:
1. ✅ Receive your Telegram message
2. ✅ Process through **Coordinator** (understand requirements)
3. ✅ Process through **Planner** (create implementation plan)
4. ✅ Process through **Coder** (write the code)
5. ✅ Process through **Analyst** (review and analyze)
6. ✅ Process through **Reviewer** (final quality check)

### 3. Completion Notification
When all agents finish, you'll receive a Telegram message:
```
WORKFLOW COMPLETE!

Project: 014-registration-form
Task: create a registration form

All agents processed:
> Coordinator
> Planner
> Coder
> Analyst
> Reviewer

Your project is ready!
```

## Background Monitor Status

**Currently Running:** YES ✅

The monitor runs in a minimized PowerShell window and:
- Checks the queue every 10 seconds
- Processes pending coordinator tasks automatically
- Sends completion notifications via Telegram

## Control Commands

### Start Monitor
```cmd
.\workspace\shared\start-background-monitor.cmd
```

### Check Queue
```powershell
task list
```

### View Tasks
```powershell
Get-Content .\workspace\shared\queue.json | ConvertFrom-Json | Format-Table
```

### Stop Monitor
Close the minimized PowerShell window, or run:
```powershell
Get-Process powershell | Where-Object {$_.MainWindowTitle -like "*auto-workflow*"} | Stop-Process
```

## Current Queue

There are **5 pending tasks** ready to be processed:
- Project 010: Contact form
- Project 011: Login form
- Project 012: Login form
- Project 013: Login form
- Project 014: Registration form

The monitor will process each one sequentially.

## Troubleshooting

### If tasks aren't processing:
1. Check if monitor is running: Look for minimized PowerShell window
2. Restart monitor: Run `start-background-monitor.cmd`
3. Check queue: Run `task list`

### If Gateway doesn't show all agents:
1. Restart Gateway: `openclaw gateway --local`
2. Hard refresh browser: Press `Ctrl+Shift+R`
3. Check dropdown at top-right: Should show all 6 agents

### If completion notifications aren't received:
1. Check Telegram bot is running: `@Myopenvlaw123_bot`
2. Verify coordinator agent can access Telegram
3. Check task was marked complete: Run `task list`

## Files

- **Monitor Script:** `workspace/shared/auto-workflow-monitor.ps1`
- **Launcher:** `workspace/shared/start-background-monitor.cmd`
- **Queue:** `workspace/shared/queue.json`
- **Task CLI:** `workspace/shared/task.ps1`

---

**You're all set!** Just send tasks via Telegram and they'll process automatically! 🎉
