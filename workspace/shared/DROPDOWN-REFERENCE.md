# GATEWAY DROPDOWN - QUICK REFERENCE

## Your 6 Agents Available in Dropdown

1. **[MAIN]** - agent:main:main
2. **[COORD]** - agent:coordinator:coordinator  
3. **[PLAN]** - agent:planner:planner
4. **[CODE]** - agent:coder:coder
5. **[ANALZ]** - agent:analyst:analyst
6. **[REVIEW]** - agent:reviewer:reviewer

## How to Access Dropdown

### Step 1: Start Gateway (if not running)
```powershell
openclaw gateway --local
```

### Step 2: Open in Browser
```
http://localhost:18789
```

### Step 3: Find Dropdown (TOP RIGHT Corner)
Look for a box that says: `agent:main:main ▼`

### Step 4: Click to See All 6 Agents
Click the dropdown and you'll see all agents listed!

## Agent Roles

| Agent | Role |
|-------|------|
| **main** | General purpose agent |
| **coordinator** | Task assignment & oversight |
| **planner** | Creates detailed plans |
| **coder** | Implements code |
| **analyst** | Analyzes code quality |
| **reviewer** | Final review & approval |

## Team Workflow

```
User Input
    ↓
Coordinator (assign task)
    ↓
Planner (create plan)
    ↓
Coder (implement)
    ↓
Analyst (analyze)
    ↓
Reviewer (review)
    ↓
Complete!
```

## Scripts Available

```powershell
# View all agents in dropdown
.\workspace\shared\list-dropdown-agents.ps1

# Test all agents are working
.\workspace\shared\test-all-agents.ps1

# Run automated workflow
.\workspace\shared\add-task.ps1 -Task "Your task" -AutoProcess

# Start auto-router (background processing)
.\workspace\shared\auto-router.ps1
```

## Troubleshooting

**Dropdown not showing?**
- Hard refresh: `Ctrl + Shift + R`
- Restart gateway
- Clear browser cache

**Agents missing from dropdown?**
- Check: `openclaw.json` → agents.list section
- Run: `.\workspace\shared\list-dropdown-agents.ps1`
- Verify all 6 agents are configured

**Can't switch agents?**
- Make sure Gateway is running
- Click directly on agent name in dropdown
- Try different browser

---

## Quick Test

Test that all agents are working:
```powershell
.\workspace\shared\test-all-agents.ps1
```

This will verify all 6 agents are responsive!
