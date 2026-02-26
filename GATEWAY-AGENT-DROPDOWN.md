# Gateway Agent Dropdown - Quick Guide

## How to Access the Agent Dropdown

### Step 1: Make Sure Gateway is Running
The gateway should now be running in a separate PowerShell window.
You'll see output like: "OpenClaw Gateway listening on http://localhost:18789"

### Step 2: Open Gateway in Browser
Go to: **http://localhost:18789**

### Step 3: Find the Agent Selector
Look at the **TOP RIGHT** of the page where you see:
```
agent:main:main  [dropdown icon]
```

### Step 4: Click to Open Dropdown
Click on "agent:main:main" box in the top right corner.

You should see a dropdown menu with all 6 agents:
- ✅ agent:main:main (currently selected)
- 🎯 agent:coordinator:coordinator
- ☀️ agent:planner:planner
- 🎨 agent:coder:coder
- 📊 agent:analyst:analyst
- 🔍 agent:reviewer:reviewer

### Step 5: Select Coordinator
Click on **agent:coordinator:coordinator** from the dropdown

### Step 6: Send Message to Coordinator
Once coordinator is selected, type in the chat:
```
Check the queue and process pending messages
```

---

## If Dropdown Still Doesn't Appear

### Option A: Hard Refresh Browser
Press **Ctrl + Shift + R** (or Cmd + Shift + R on Mac) to force refresh

### Option B: Clear Browser Cache
1. Press F12 to open DevTools
2. Right-click the refresh button
3. Select "Empty Cache and Hard Reload"

### Option C: Restart Gateway
1. Close the Gateway PowerShell window
2. Run: `openclaw gateway --local`
3. Refresh browser at http://localhost:18789

---

## Alternative: Use Telegram Instead

If gateway dropdown still doesn't work, you can trigger agents via Telegram:

Send to **@Myopenvlaw123_bot**:
```
Coordinator: Check the queue and process the contact form request
```

The bot will route the message to the coordinator agent, which will start the workflow!

---

## Current Workflow Status

Queue message is waiting:
- **From:** main
- **To:** coordinator
- **Project:** 010-contact-form
- **Status:** pending

Once coordinator processes it, the workflow will proceed through:
Coordinator → Planner → Coder → Analyst → Reviewer

---

## Monitor the Workflow

In a separate PowerShell window, run:
```powershell
.\monitor-workflow.ps1
```

This will show real-time updates as agents process the workflow!
