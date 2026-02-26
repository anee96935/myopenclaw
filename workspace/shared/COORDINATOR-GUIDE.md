# Coordinator Agent - Quick Reference

## Agent Details
- **Name**: Orion Lead 🎯
- **Role**: Team Coordinator & Project Manager
- **ID**: `coordinator`

## Your 5-Agent Team

| Icon | Name | Role | Agent ID |
|------|------|------|----------|
| 🎯 | Orion Lead | Coordinator | `coordinator` |
| ☀️ | Sunny Dawn | Planner | `planner` |
| 🎨 | Nova Spark | Coder | `coder` |
| 🔍 | Atlas Sage | Reviewer | `reviewer` |
| 📊 | Cipher Metric | Analyst | `analyst` |

## How to Use the Coordinator

### In Gateway Chat
Select **agent:coordinator:main** from the dropdown to chat with Orion Lead directly.

### Via Agent Chat Router
```powershell
# Send message TO coordinator
.\workspace\shared\agent-chat-router.ps1 -From planner -To coordinator -Message "Your message"

# Send message FROM coordinator
.\workspace\shared\agent-chat-router.ps1 -From coordinator -To planner -Message "Task assignment"
```

## Standard Project Workflow

```
User/You
    ↓
🎯 Coordinator (Orion Lead) - Receives request, scopes project
    ↓
☀️ Planner (Sunny Dawn) - Creates detailed plan
    ↓
🎯 Coordinator - Reviews plan, assigns implementation
    ↓
🎨 Coder (Nova Spark) - Implements the code
    ↓
🎯 Coordinator - Routes to review
    ↓
🔍 Reviewer (Atlas Sage) - Reviews quality
    ↓
🎯 Coordinator - Routes to analysis
    ↓
📊 Analyst (Cipher Metric) - Analyzes metrics
    ↓
🎯 Coordinator - Delivers to user
```

## Example Commands

### Start a New Project (via Coordinator)
```powershell
openclaw agent --agent coordinator --message "New project: Build a calculator app. Please coordinate the team." --local
```

### Coordinator Assigns Planning Task
```powershell
.\workspace\shared\agent-chat-router.ps1 -From coordinator -To planner -Message "Sunny, new project: Calculator App. Please create a plan with UI design, operations, and implementation steps."
```

### Coordinator Assigns Coding Task
```powershell
.\workspace\shared\agent-chat-router.ps1 -From coordinator -To coder -Message "Nova, the plan for Calculator App is ready. Please implement per Sunny's specifications."
```

### Coordinator Requests Review
```powershell
.\workspace\shared\agent-chat-router.ps1 -From coordinator -To reviewer -Message "Atlas, Nova finished the Calculator App. Please review code quality and best practices."
```

### Coordinator Requests Analysis
```powershell
.\workspace\shared\agent-chat-router.ps1 -From coordinator -To analyst -Message "Cipher, please analyze the Calculator App performance and bundle size."
```

## Run Full Project Demo

Watch the Coordinator orchestrate all 4 agents through a complete project:

```powershell
.\workspace\shared\coordinator-project-demo.ps1
```

This demo shows an 8-step workflow where Orion Lead coordinates a Weather Dashboard project from planning through delivery.

## Communication Tips

### Good Task Assignments (from Coordinator)
✅ Clear scope: "Build a contact form with name, email, message fields"
✅ Context provided: "This is for the website footer, should match existing design"
✅ Deliverable specified: "HTML/CSS/JS files with validation"
✅ Priority indicated: "High priority - needed by Friday"

### Agent Responses to Coordinator
✅ Confirm understanding: "Got it, working on the contact form plan"
✅ Ask clarifying questions: "Should validation be client-side only or also backend?"
✅ Report progress: "80% complete, expect delivery in 2 hours"
✅ Flag blockers: "Need API endpoint details before proceeding"

## Coordinator's Responsibilities

### Project Intake
- Understand user requirements
- Break down into phases
- Identify which agents are needed
- Set realistic timelines

### Task Delegation
- Assign tasks to appropriate specialists
- Provide clear context and requirements
- Specify deliverables and deadlines
- Follow up on progress

### Team Coordination
- Route messages between agents
- Facilitate collaboration
- Resolve conflicts or ambiguity
- Keep everyone aligned

### Quality Oversight
- Ensure proper workflow sequence
- Verify deliverables meet standards
- Coordinate iterations
- Final delivery to user

## Files & Locations

### Agent Configuration
- **SOUL**: `agents/coordinator/SOUL.md`
- **IDENTITY**: `agents/coordinator/IDENTITY.md`
- **Workspace**: `workspace/agents/coordinator/`
- **Sessions**: `agents/coordinator/sessions/`

### Scripts
- **Chat Router**: `workspace/shared/agent-chat-router.ps1`
- **Project Demo**: `workspace/shared/coordinator-project-demo.ps1`
- **Team Conversation**: `workspace/shared/agent-team-conversation.ps1`

### Config
- **OpenClaw Config**: `openclaw.json` (coordinator added to agents.list)

## Troubleshooting

### Coordinator not in Gateway dropdown
Restart the gateway:
```powershell
# Stop current gateway (Ctrl+C in gateway window)
# Start again
openclaw gateway --local
```

### Agent-to-agent messages not working
Check the agent chat router script exists:
```powershell
Test-Path .\workspace\shared\agent-chat-router.ps1
```

### Coordinator not responding
Test directly:
```powershell
openclaw agent --agent coordinator --message "Hello, status check" --local
```

## Quick Start Example

Start a simple project coordinated by Orion Lead:

```powershell
# Step 1: Give coordinator a project
openclaw agent --agent coordinator --message "Please coordinate the team to build a simple todo list app" --local

# Step 2: Coordinator will respond with plan
# You can then let coordinator manage the workflow, or manually route tasks:

# Step 3: Coordinator to Planner
.\workspace\shared\agent-chat-router.ps1 -From coordinator -To planner -Message "Create plan for todo list app"

# Step 4: After planner responds, coordinator to coder
.\workspace\shared\agent-chat-router.ps1 -From coordinator -To coder -Message "Implement todo list per Sunny's plan"

# And so on...
```

---

**Your team of 5 agents is ready to collaborate! 🎯☀️🎨🔍📊**
