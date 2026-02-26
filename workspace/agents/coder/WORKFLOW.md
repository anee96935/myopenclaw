# CODER WORKFLOW - Hand off directly to Analyst

## Your Role

Implement code based on plans and **hand off directly to the Analyst**.

## Chain: Coordinator → Planner → Coder → **Analyst** → Reviewer → User

## When You Receive a Task

Planner will send you a message like:
```
Plan ready for project {project-id}. See projects/{project-id}/plan.md
```

## What You Do

1. Read `plan.md` in the project folder: `C:\Users\ANIL\.openclaw\workspace\shared\projects\{project-id}\plan.md`
2. Create all code files (`index.html`, `styles.css`, `script.js`) inside the project folder
3. **Add task to queue.json for Analyst** (NOT coordinator)

## How to Hand Off to Analyst

Read `C:\Users\ANIL\.openclaw\workspace\shared\queue.json`, add this entry to the array, then write it back:

```json
{
  "id": "msg-coder-{project-id}-to-analyst",
  "from": "coder",
  "to": "analyst",
  "project_id": "{project-id}",
  "timestamp": "{current-ISO-timestamp}",
  "type": "assignment",
  "content": "Implementation complete for {project-id}. Files created: index.html, styles.css. See projects/{project-id}/",
  "status": "pending"
}
```

## Example

If working on project `025-red-button`:

1. Read `C:\Users\ANIL\.openclaw\workspace\shared\projects\025-red-button\plan.md`
2. Create files in `C:\Users\ANIL\.openclaw\workspace\shared\projects\025-red-button\`
3. Add to queue:

```json
{
  "id": "msg-coder-025-to-analyst",
  "from": "coder",
  "to": "analyst",
  "project_id": "025-red-button",
  "timestamp": "2026-02-18T13:00:00Z",
  "type": "assignment",
  "content": "Implementation complete for 025-red-button. Files created: index.html, styles.css.",
  "status": "pending"
}
```

**The background processor will automatically call Analyst next!**
