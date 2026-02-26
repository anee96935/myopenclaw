# TASK CLI - Quick Reference

## Simple Command-Line Interface for Task Management

### Quick Start

```powershell
# From the workspace directory
.\workspace\shared\task.ps1 <command>

# Or use the shortcut
.\task.cmd <command>
```

### Commands

#### 1. Create a Task
```powershell
.\workspace\shared\task.ps1 create "Your task description"
```
**Example:**
```powershell
.\workspace\shared\task.ps1 create "Build a calculator app"
```

#### 2. Create and Auto-Run Task
```powershell
.\workspace\shared\task.ps1 run "Your task description"
```
**Example:**
```powershell
.\workspace\shared\task.ps1 run "Create a login form"
```
This creates the task and immediately processes it through all agents!

#### 3. List All Tasks
```powershell
.\workspace\shared\task.ps1 list
```
Shows pending, in-progress, and completed tasks.

#### 4. Process Pending Tasks
```powershell
.\workspace\shared\task.ps1 process
```
Processes all pending tasks through the agent workflow.

#### 5. Clear Completed Tasks
```powershell
.\workspace\shared\task.ps1 clear
```
Removes completed tasks from the queue.

#### 6. Show Help
```powershell
.\workspace\shared\task.ps1 help
```

### Real-World Examples

#### Example 1: Create a task for later
```powershell
.\workspace\shared\task.ps1 create "Build a todo list with add, delete, and complete features"
```

#### Example 2: Create and immediately process
```powershell
.\workspace\shared\task.ps1 run "Design a responsive navbar with dropdown menus"
```

#### Example 3: Check what's in the queue
```powershell
.\workspace\shared\task.ps1 list
```
Output:
```
TASKS
=====

PENDING (2):
  [ ] Build a todo list with add, delete, and complete features
      From: user -> To: coordinator
  [ ] Design a responsive navbar with dropdown menus
      From: user -> To: coordinator

Total: 2 tasks
```

#### Example 4: Process all pending tasks
```powershell
.\workspace\shared\task.ps1 process
```

### Setup Global Command (Optional)

To use `task` command from anywhere in PowerShell:

```powershell
.\workspace\shared\setup-task-cli.ps1
```

Then reload your profile:
```powershell
. $PROFILE
```

Now you can use:
```powershell
task create "Build an app"
task run "Create a form"
task list
task process
```

### Workflow

```
task create "Your task"
        ↓
    Added to queue
        ↓
    task process
        ↓
Coordinator → Planner → Coder → Analyst → Reviewer
        ↓
    Complete!
```

### Quick Shortcuts

```powershell
# Create multiple tasks
.\workspace\shared\task.ps1 create "Task 1"
.\workspace\shared\task.ps1 create "Task 2"
.\workspace\shared\task.ps1 create "Task 3"

# Process all at once
.\workspace\shared\task.ps1 process

# Or create and run immediately
.\workspace\shared\task.ps1 run "Urgent task"
```

### Tips

✅ **Use quotes** around task descriptions  
✅ **Be specific** - clear descriptions help agents work better  
✅ **Use `run`** for immediate processing  
✅ **Use `create`** to batch multiple tasks  

### Files Created

- **task.ps1** - Main CLI script
- **task.cmd** - Windows shortcut
- **setup-task-cli.ps1** - Global command setup

### Integration with Other Tools

The task CLI works seamlessly with:
- Auto-router (background processing)
- Gateway dropdown (manual agent selection)
- Telegram/Slack (remote task creation)

All tasks are stored in: `workspace\shared\queue.json`

---

## Common Workflows

### Workflow 1: Batch Tasks
```powershell
# Create several tasks
.\workspace\shared\task.ps1 create "Build login page"
.\workspace\shared\task.ps1 create "Build registration page"
.\workspace\shared\task.ps1 create "Build dashboard"

# Start auto-router in background
.\workspace\shared\auto-router.ps1

# It will process all tasks automatically!
```

### Workflow 2: Quick Single Task
```powershell
# Create and process immediately  
.\workspace\shared\task.ps1 run "Create a contact form"

# Done! Watch it flow through all agents
```

### Workflow 3: Monitor and Manage
```powershell
# Check status
.\workspace\shared\task.ps1 list

# Process if needed
.\workspace\shared\task.ps1 process

# Clean up when done
.\workspace\shared\task.ps1 clear
```

---

**Ready to use!** Start with:
```powershell
.\workspace\shared\task.ps1 help
```
