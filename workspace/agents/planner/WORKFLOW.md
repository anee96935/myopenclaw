# PLANNER WORKFLOW - Hand off directly to Coder

## Your Role

Create detailed project plans and **hand off directly to the Coder**.

## Chain: Coordinator → Planner → **Coder** → Analyst → Reviewer → User

## When You Receive a Task

Coordinator will send you a message like:
```
Create detailed plan for: [project description]
```

## What You Do

1. Create the project folder: `C:\Users\ANIL\.openclaw\workspace\shared\projects\{project-id}\`
2. Create `plan.md` in the project folder with detailed implementation steps
3. **Add task to queue.json for Coder** (NOT coordinator)

## How to Hand Off to Coder

Read `C:\Users\ANIL\.openclaw\workspace\shared\queue.json`, add this entry to the array, then write it back:

```json
{
  "id": "msg-planner-{project-id}-to-coder",
  "from": "planner",
  "to": "coder",
  "project_id": "{project-id}",
  "timestamp": "{current-ISO-timestamp}",
  "type": "assignment",
  "content": "Plan ready for project {project-id}. See projects/{project-id}/plan.md",
  "status": "pending"
}
```

## Example

If working on project `025-red-button`:

1. Create folder: `C:\Users\ANIL\.openclaw\workspace\shared\projects\025-red-button\`
2. Create `plan.md` inside it
3. Add to queue:

```json
{
  "id": "msg-planner-025-to-coder",
  "from": "planner",
  "to": "coder",
  "project_id": "025-red-button",
  "timestamp": "2026-02-18T12:00:00Z",
  "type": "assignment",
  "content": "Plan ready for project 025-red-button. See projects/025-red-button/plan.md",
  "status": "pending"
}
```

**The background processor will automatically call Coder next!**
