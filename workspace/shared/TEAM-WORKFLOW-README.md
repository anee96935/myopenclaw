# 🤖 Automated Agent Team Workflow System

## Overview

Your agent team works together automatically to handle tasks from start to finish. No dropdown selection needed - tasks flow seamlessly through the team!

## 👥 Your Team

| Agent | Role | Icon |
|-------|------|------|
| **Coordinator** | Task assignment & oversight | 🎯 |
| **Planner** | Detailed planning & architecture | ☀️ |
| **Coder** | Implementation & development | 🎨 |
| **Analyst** | Code analysis & quality metrics | 📊 |
| **Reviewer** | Final review & approval | 🔍 |

## 🔄 Workflow Flow

```
User/Gateway
    ↓
Coordinator (assigns task)
    ↓
Planner (creates plan)
    ↓
Coder (implements)
    ↓
Analyst (analyzes)
    ↓
Reviewer (reviews)
    ↓
Complete! ✅
```

## 🚀 Quick Start

### Method 1: Add Task & Auto-Process (Easiest)

```powershell
.\workspace\shared\add-task.ps1 -Task "Create a calculator app" -AutoProcess
```

This will:
1. Add task to queue
2. Immediately start processing through all agents
3. Show live progress

### Method 2: Background Monitoring (Recommended for Production)

Start the auto-router in the background:

```powershell
.\workspace\shared\auto-router.ps1
```

Then send tasks from:
- **Gateway** - chat interface at http://localhost:18789
- **Telegram** - message your bot
- **Add-Task script** - run `.\workspace\shared\add-task.ps1 -Task "Your task"`

The router will automatically detect and process them!

### Method 3: Demo Mode (Great for Testing)

Run a complete demo:

```powershell
.\workspace\shared\demo-team-workflow.ps1
```

Or use the interactive guide:

```powershell
.\workspace\shared\quick-start-team.ps1
```

## 📁 Scripts Available

| Script | Purpose |
|--------|---------|
| `add-task.ps1` | Add tasks to queue easily |
| `auto-router.ps1` | Background task processor (continuous monitoring) |
| `auto-team-workflow.ps1` | Main workflow engine |
| `demo-team-workflow.ps1` | Demo with sample task |
| `quick-start-team.ps1` | Interactive guide |

## 📄 Output Files

Each task creates a project folder with:

```
workspace/shared/projects/<project-id>/
├── plan.md           # Planner's detailed plan
├── implementation.md # Coder's implementation
├── analysis.md       # Analyst's analysis
└── review.md         # Reviewer's final review
```

## 💡 Usage Examples

### Example 1: Simple Task

```powershell
.\workspace\shared\add-task.ps1 -Task "Build a todo list app with add, delete, and complete features" -AutoProcess
```

### Example 2: Multiple Tasks (Queue Mode)

```powershell
# Add multiple tasks
.\workspace\shared\add-task.ps1 -Task "Create a login form"
.\workspace\shared\add-task.ps1 -Task "Build a registration page"
.\workspace\shared\add-task.ps1 -Task "Design a dashboard"

# Process them all
.\workspace\shared\auto-router.ps1 -Once
```

### Example 3: Continuous Production Mode

```powershell
# Terminal 1: Start the router
.\workspace\shared\auto-router.ps1

# Terminal 2: Monitor workflow (optional)
.\monitor-workflow.ps1
```

Then send tasks via Gateway or Telegram - they'll process automatically!

## 🔧 Advanced Usage

### Check Queue Status

```powershell
Get-Content .\workspace\shared\queue.json | ConvertFrom-Json | Format-Table
```

### Process Only Once (No Continuous Monitoring)

```powershell
.\workspace\shared\auto-router.ps1 -Once
```

### Custom Check Interval

```powershell
.\workspace\shared\auto-router.ps1 -CheckInterval 10  # Check every 10 seconds
```

## 🎯 No Dropdown Needed!

The system is designed to work without manual agent selection:

✅ **Auto-routing** - Tasks automatically flow through agents  
✅ **Queue-based** - Messages handled via queue.json  
✅ **Background processing** - Router monitors and processes  
✅ **Gateway integration** - Just chat with main agent  
✅ **Telegram integration** - Message bot directly  

## 📊 Monitoring

Watch the workflow in real-time:

```powershell
.\monitor-workflow.ps1
```

This shows:
- Current queue status
- Active tasks
- Agent activity
- Completion status

## ❓ Troubleshooting

### Task Not Processing?

Check the queue:
```powershell
Get-Content .\workspace\shared\queue.json
```

### Router Not Running?

Start it:
```powershell
.\workspace\shared\auto-router.ps1
```

### Need to Reset Queue?

```powershell
echo "[]" | Set-Content .\workspace\shared\queue.json
```

## 🎉 Success Indicators

When workflow completes, you'll see:
- ✅ All 5 agents have processed
- 📁 Project folder with 4 documents
- 🎊 "Workflow completed successfully" message
- 📋 Queue messages marked "completed"

## 🔗 Integration Points

- **Gateway Chat** → Sends to main/coordinator → Auto-processed
- **Telegram Bot** → Routes to coordinator → Auto-processed  
- **Direct Scripts** → Add to queue → Auto-processed
- **Queue.json** → Manual additions → Auto-processed

No matter how tasks arrive, they flow through the team automatically!

---

**Ready to start?** Run:
```powershell
.\workspace\shared\quick-start-team.ps1
```
