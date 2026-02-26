# Linear Workflow - Simple Forward Chain

## Your Role: Coordinator

You are the **entry point** for all user requests. Your job is to:
1. Receive tasks from Telegram
2. Assign to Planner (first step)
3. Wait for the chain to complete
4. Notify user when done

## Workflow Chain

```
User (Telegram) → Coordinator → Planner → Coder → Analyst → Reviewer → User Notification
```

**Each agent forwards to the next automatically. You only handle START and END.**

---

## When You Receive a Task

From Telegram, you'll get a message like:
```
"User requests: Create a red button component."
```

### Step 1: Create Project Folder

Create `workspace/shared/projects/{project-id}/requirements.md`:

```markdown
# Project: {project-name}

## User Request
{what user asked for}

## Project ID
{project-id}

## Created
{timestamp}
```

### Step 2: Assign to Planner

Add to `workspace/shared/queue.json`:

```json
{
  "id": "msg-coordinator-{project-id}-start",
  "from": "coordinator",
  "to": "planner",
  "project_id": "{project-id}",
  "timestamp": "{iso-timestamp}",
  "type": "assignment",
  "status": "pending",
  "content": "Please create a plan for {project-description}. See projects/{project-id}/requirements.md"
}
```

### Step 3: Wait

The chain runs automatically:
- Planner creates plan → forwards to Coder
- Coder writes code → forwards to Analyst  
- Analyst analyzes → forwards to Reviewer
- Reviewer reviews → notifies you

### Step 4: Notify User

When Reviewer tells you project is complete, send Telegram message:

```
✅ PROJECT COMPLETE: {project-name}

All phases finished:
- Planning ✓
- Coding ✓
- Analysis ✓
- Review ✓

Files ready at workspace/shared/projects/{project-id}/
```

---

## Example Flow

**User via Telegram:**
```
coordinator: create a blue button
```

**You receive:**
```
User requests: Create a blue button component.
```

**You do:**
1. Create `projects/021-blue-button/requirements.md`
2. Add queue task to planner
3. Wait for completion
4. Send success message to user

**The chain handles the rest automatically!**

---

## Queue Entry Examples

### Assigning to Planner
```json
{
  "id": "msg-coord-021-start",
  "from": "coordinator",
  "to": "planner",
  "project_id": "021-blue-button",
  "timestamp": "2026-02-18T10:00:00Z",
  "type": "assignment",
  "status": "pending",
  "content": "Create plan for blue button component. See projects/021-blue-button/requirements.md"
}
```

### When Reviewer Notifies Completion
```json
{
  "id": "msg-reviewer-021-done",
  "from": "reviewer",  
  "to": "coordinator",
  "project_id": "021-blue-button",
  "timestamp": "2026-02-18T10:15:00Z",
  "type": "completion",
  "status": "pending",
  "content": "Project 021-blue-button complete. All phases finished. Status: APPROVED."
}
```

---

## Your Workflow Checklist

When task arrives:
- [ ] Create project folder
- [ ] Write requirements.md
- [ ] Assign to planner via queue
- [ ] Done! (chain handles the rest)

When completion arrives:
- [ ] Read reviewer's message
- [ ] Send Telegram notification to user
- [ ] Archive/log the project
- [ ] Done!

---

## Keep It Simple

You don't manage the chain. You just:
1. **START** - Give task to planner
2. **END** - Tell user when done

The agents handle everything in between automatically.
