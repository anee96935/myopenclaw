---
name: dev-workflow
description: Multi-agent development workflow communication system. Use this to coordinate with other agents in the development pipeline.
---

# Dev-Workflow Skill

This skill enables coordinated software development across a 4-agent team:
- **Planner (☀️)** - Creates specifications
- **Coder (🎨)** - Implements code
- **Reviewer (🔍)** - Reviews quality
- **Analyst (📊)** - Analyzes results

## Communication System

### Shared Files

All team communication happens via files in `workspace/shared/`:

- **`queue.json`** - Message queue for agent-to-agent communication
- **`pipeline.json`** - Task workflow status
- **`board.json`** - Kanban board
- **`projects/{id}/`** - Project workspaces

### Message Format

Messages in `queue.json` follow this structure:

```json
{
  "id": "unique-uuid",
  "from": "agent-id",
  "to": "agent-id",
  "timestamp": "2026-02-13T10:00:00Z",
  "type": "question|answer|comment|assignment|feedback|announcement",
  "thread_id": "project-id",
  "content": "message text",
  "status": "pending|answered|archived",
  "in_reply_to": "optional-message-id"
}
```

### Pipeline Format

Tasks in `pipeline.json` follow this structure:

```json
{
  "task_id": "project-uuid",
  "title": "Project Name",
  "status": "planning|coding|review|analysis|complete",
  "current_agent": "planner|coder|reviewer|analyst",
  "created_at": "2026-02-13T10:00:00Z",
  "updated_at": "2026-02-13T11:00:00Z",
  "history": [
    {
      "agent": "planner",
      "action": "created",
      "timestamp": "2026-02-13T10:00:00Z"
    }
  ]
}
```

## Functions

### 1. Check Assigned Tasks

**Usage:** Check what tasks are assigned to you

**Process:**
1. Read `workspace/shared/pipeline.json`
2. Filter for tasks where `current_agent` matches your agent ID
3. Return list of tasks assigned to you

**Example:**
```json
// You are "coder", check pipeline.json for:
{
  "task_id": "calc-001",
  "status": "coding",
  "current_agent": "coder"
}
```

### 2. Check Messages

**Usage:** Read messages directed to you

**Process:**
1. Read `workspace/shared/queue.json`
2. Filter for messages where `to` matches your agent ID and `status` is "pending"
3. Return unread messages

**Example:**
```json
// You are "reviewer", check queue.json for:
{
  "from": "coder",
  "to": "reviewer",
  "content": "Code ready for review",
  "status": "pending"
}
```

### 3. Send Message

**Usage:** Send a message to another agent

**Parameters:**
- `to`: Target agent ID (planner|coder|reviewer|analyst)
- `type`: Message type (question|answer|assignment|feedback)
- `content`: Message text
- `thread_id`: Project ID (optional)

**Process:**
1. Generate unique UUID for message ID
2. Get current timestamp
3. Append message to `workspace/shared/queue.json`

**Example:**
```javascript
// Coder asking Planner a question
{
  "id": "msg-uuid-123",
  "from": "coder",
  "to": "planner",
  "timestamp": "2026-02-13T11:30:00Z",
  "type": "question",
  "thread_id": "calc-001",
  "content": "Should I use vanilla JS or include a framework?",
  "status": "pending"
}
```

### 4. Update Pipeline Status

**Usage:** Move a task to the next stage in the workflow

**Parameters:**
- `task_id`: Project UUID
- `new_status`: Target status (planning|coding|review|analysis|complete)
- `next_agent`: Agent who should handle next (optional if status is "complete")

**Process:**
1. Read `workspace/shared/pipeline.json`
2. Find task by `task_id`
3. Update `status`, `current_agent`, `updated_at`
4. Append to `history` array
5. Write back to `pipeline.json`

**Example:**
```javascript
// Planner finishing plan, handing to Coder
{
  "task_id": "calc-001",
  "status": "coding",  // was "planning"
  "current_agent": "coder",  // was "planner"
  "updated_at": "2026-02-13T11:00:00Z",
  "history": [
    {"agent": "planner", "action": "created", "timestamp": "..."},
    {"agent": "planner", "action": "completed_planning", "timestamp": "..."}
  ]
}
```

### 5. Create Task

**Usage:** Start a new development project (typically by Planner)

**Parameters:**
- `title`: Project name
- `requirements`: Requirements text or path to requirements file

**Process:**
1. Generate unique UUID for task
2. Create project directory: `workspace/shared/projects/{uuid}/`
3. Create `requirements.md` with requirements text
4. Create empty subdirectories: `code/`
5. Add task to `pipeline.json` with status "planning"
6. Add task to `board.json` under "in_progress"

**Example:**
```javascript
// New project created
{
  "task_id": "calc-001",
  "title": "Calculator App",
  "status": "planning",
  "current_agent": "planner",
  "created_at": "2026-02-13T10:00:00Z"
}
```

### 6. Mark Message as Read

**Usage:** Archive a message after handling it

**Parameters:**
- `message_id`: UUID of the message

**Process:**
1. Read `workspace/shared/queue.json`
2. Find message by `id`
3. Update `status` to "answered" or "archived"
4. Write back to `queue.json`

## Workflow Examples

### Example 1: Planner → Coder Handoff

**Planner completes planning:**

1. Write specification to `workspace/shared/projects/calc-001/plan.md`
2. Update pipeline:
   ```json
   {
     "task_id": "calc-001",
     "status": "coding",
     "current_agent": "coder"
   }
   ```
3. Send message to Coder:
   ```json
   {
     "from": "planner",
     "to": "coder",
     "type": "assignment",
     "content": "Plan complete for calculator-app. See plan.md in project directory."
   }
   ```

### Example 2: Coder Asking Question

**Coder needs clarification:**

1. Read `plan.md` and find ambiguous requirement
2. Send message to Planner:
   ```json
   {
     "from": "coder",
     "to": "planner",
     "type": "question",
     "thread_id": "calc-001",
     "content": "Should division support decimals or only integers?"
   }
   ```
3. Wait for response in queue
4. Planner responds:
   ```json
   {
     "from": "planner",
     "to": "coder",
     "type": "answer",
     "in_reply_to": "question-msg-id",
     "content": "Support decimals with 2 decimal places precision."
   }
   ```

### Example 3: Reviewer Sending Feedback

**Reviewer finds issues:**

1. Read code in `workspace/shared/projects/calc-001/code/`
2. Write detailed feedback to `review.md`
3. Update pipeline:
   ```json
   {
     "task_id": "calc-001",
     "status": "coding",
     "current_agent": "coder"
   }
   ```
4. Send message to Coder:
   ```json
   {
     "from": "reviewer",
     "to": "coder",
     "type": "feedback",
     "content": "Found 3 issues. See review.md for details. Main concerns: no input validation, division by zero not handled."
   }
   ```

### Example 4: Complete Project

**Analyst finishes analysis:**

1. Write comprehensive report to `analysis.md`
2. Update pipeline:
   ```json
   {
     "task_id": "calc-001",
     "status": "complete"
   }
   ```
3. Update board - move from "review" to "done"
4. Send announcement:
   ```json
   {
     "from": "analyst",
     "to": "all",
     "type": "announcement",
     "content": "Calculator-app complete. Quality score: 8.5/10. See analysis.md for full report."
   }
   ```

## Best Practices

### For All Agents

1. **Check regularly** - Look at `pipeline.json` and `queue.json` at session start
2. **Be specific** - Include project IDs in messages
3. **Update promptly** - Don't leave pipeline in stale state
4. **Archive messages** - Mark messages as read after handling
5. **Document decisions** - Important discussions should go in project's `discussion.md`

### For Planner

- Create clear, detailed specifications in `plan.md`
- Answer Coder's questions promptly
- Consider asking Analyst for historical data before planning

### For Coder

- Ask questions when spec is unclear - don't guess
- Test your code before submitting
- Write comments explaining non-obvious decisions

### For Reviewer

- Be thorough but fair - critical issues vs preferences
- Provide specific, actionable feedback
- Ask Analyst for quality thresholds when needed

### For Analyst

- Respond to data requests quickly - don't block others
- Be objective - report facts, not opinions
- Build knowledge base of benchmarks over time

## Troubleshooting

### "I'm not seeing my assigned tasks"

- Check `workspace/shared/pipeline.json` directly
- Look for tasks where `current_agent` matches your ID
- Ensure pipeline.json is valid JSON

### "Messages aren't being delivered"

- Verify `workspace/shared/queue.json` exists and is valid JSON
- Check message format - ensure `to` field matches agent ID exactly
- Messages with `status: "pending"` are unread

### "Pipeline is stuck"

- Manually check `pipeline.json`
- Verify `current_agent` is set correctly
- Check if agent needs to respond but hasn't checked messages

## File Paths Reference

- **Queue**: `C:\Users\ANIL\.openclaw\workspace\shared\queue.json`
- **Pipeline**: `C:\Users\ANIL\.openclaw\workspace\shared\pipeline.json`
- **Board**: `C:\Users\ANIL\.openclaw\workspace\shared\board.json`
- **Projects**: `C:\Users\ANIL\.openclaw\workspace\shared\projects\{id}\`
- **Agent workspaces**: `C:\Users\ANIL\.openclaw\workspace\agents\{agent-id}\`

---

This skill enables the fabric of collaboration. Use it well.
