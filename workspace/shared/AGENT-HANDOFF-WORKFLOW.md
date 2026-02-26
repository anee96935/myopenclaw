# Agent-to-Agent Handoff Workflow

## Simple Linear Workflow (No Pipeline)

**Flow:** Planner → Coder → Analyst → Reviewer

Each agent:
1. Completes their work
2. Adds message to `queue.json` for next agent
3. Marks their own message as "completed"
4. Next agent picks up the message

---

## Queue.json Structure

```json
[
  {
    "id": "unique-msg-id",
    "from": "planner",
    "to": "coder",
    "project_id": "006-registration-form",
    "timestamp": "2026-02-17T10:00:00Z",
    "content": "Plan ready in projects/006-registration-form/plan.md",
    "status": "pending"
  }
]
```

**Status Values:**
- `pending` - Waiting for recipient to start
- `in_progress` - Recipient is working on it
- `completed` - Work done, handed off to next agent

---

## Workflow Steps

### 1. Planner (Start)
```
Task: Create plan.md
When done:
  → Add message to queue.json (from: planner, to: coder)
  → Status: pending
```

### 2. Coder
```
Check queue for: to: "coder", status: "pending"
Task: Create code files
When done:
  → Update planner's message: status: "completed"
  → Add new message (from: coder, to: analyst)
  → Status: pending
```

### 3. Analyst
```
Check queue for: to: "analyst", status: "pending"
Task: Analyze code, create metrics
When done:
  → Update coder's message: status: "completed"
  → Add new message (from: analyst, to: reviewer)
  → Status: pending
```

### 4. Reviewer (End)
```
Check queue for: to: "reviewer", status: "pending"
Task: Review code, approve/reject
When done:
  → Update analyst's message: status: "completed"
  → Mark project as DONE (no further handoff)
```

---

## Example: Full Project Workflow

### Initial State (Coordinator creates project)
```json
[]
```

### After Planner Completes
```json
[
  {
    "id": "msg-001",
    "from": "planner",
    "to": "coder",
    "project_id": "007-todo-app",
    "timestamp": "2026-02-17T16:00:00Z",
    "content": "Plan ready: projects/007-todo-app/plan.md - CRUD operations, local storage",
    "status": "pending"
  }
]
```

### After Coder Completes
```json
[
  {
    "id": "msg-001",
    "from": "planner",
    "to": "coder",
    "project_id": "007-todo-app",
    "timestamp": "2026-02-17T16:00:00Z",
    "content": "Plan ready: projects/007-todo-app/plan.md - CRUD operations, local storage",
    "status": "completed"
  },
  {
    "id": "msg-002",
    "from": "coder",
    "to": "analyst",
    "project_id": "007-todo-app",
    "timestamp": "2026-02-17T16:15:00Z",
    "content": "Code complete: index.html, app.js, styles.css - CRUD with localStorage",
    "status": "pending"
  }
]
```

### After Analyst Completes
```json
[
  {
    "id": "msg-001",
    "from": "planner",
    "to": "coder",
    "project_id": "007-todo-app",
    "status": "completed"
  },
  {
    "id": "msg-002",
    "from": "coder",
    "to": "analyst",
    "project_id": "007-todo-app",
    "status": "completed"
  },
  {
    "id": "msg-003",
    "from": "analyst",
    "to": "reviewer",
    "project_id": "007-todo-app",
    "timestamp": "2026-02-17T16:25:00Z",
    "content": "Analysis complete: Performance good, no critical issues found",
    "status": "pending"
  }
]
```

### After Reviewer Completes (Project DONE)
```json
[
  {
    "id": "msg-001",
    "from": "planner",
    "to": "coder",
    "project_id": "007-todo-app",
    "status": "completed"
  },
  {
    "id": "msg-002",
    "from": "coder",
    "to": "analyst",
    "project_id": "007-todo-app",
    "status": "completed"
  },
  {
    "id": "msg-003",
    "from": "analyst",
    "to": "reviewer",
    "project_id": "007-todo-app",
    "status": "completed"
  }
]
```

**Cleanup:** Can remove all "completed" messages for this project, or keep for history.

---

## Agent Instructions

### For Each Agent (TOOLS.md)

**When you start work:**
```
1. Read queue.json
2. Find messages where: to: "your-name", status: "pending"
3. Update that message: status: "in_progress"
4. Do your work
```

**When you finish work:**
```
1. Update your message: status: "completed"
2. Create new message for next agent
3. Save queue.json
```

---

## No Pipeline Needed

❌ **Don't use:** `pipeline.json` (removed complexity)  
✅ **Only use:** `queue.json` (simple message passing)

Each agent only needs to:
- Check queue for their pending messages
- Complete work
- Hand off to next agent

**Simple and clean!**
