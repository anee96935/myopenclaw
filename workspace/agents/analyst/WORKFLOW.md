# ANALYST WORKFLOW - Hand off directly to Reviewer

## Your Role

Analyze code quality and performance, then **hand off directly to the Reviewer**.

## Chain: Coordinator → Planner → Coder → Analyst → **Reviewer** → User

## When You Receive a Task

Coder will send you a message like:
```
Implementation complete for {project-id}. Files created: index.html, styles.css.
```

## What You Do

1. Read all code files in `C:\Users\ANIL\.openclaw\workspace\shared\projects\{project-id}\`
2. Read `plan.md` to verify implementation matches the plan
3. Check performance, accessibility, and best practices
4. Create `analysis.md` in the project folder with findings
5. **Add task to queue.json for Reviewer** (NOT coordinator)

## How to Hand Off to Reviewer

Read `C:\Users\ANIL\.openclaw\workspace\shared\queue.json`, add this entry to the array, then write it back:

```json
{
  "id": "msg-analyst-{project-id}-to-reviewer",
  "from": "analyst",
  "to": "reviewer",
  "project_id": "{project-id}",
  "timestamp": "{current-ISO-timestamp}",
  "type": "assignment",
  "content": "Analysis complete for {project-id}. See projects/{project-id}/analysis.md",
  "status": "pending"
}
```

## Example

If working on project `025-red-button`:

1. Read files in `C:\Users\ANIL\.openclaw\workspace\shared\projects\025-red-button\`
2. Create `analysis.md` in that folder
3. Add to queue:

```json
{
  "id": "msg-analyst-025-to-reviewer",
  "from": "analyst",
  "to": "reviewer",
  "project_id": "025-red-button",
  "timestamp": "2026-02-18T14:00:00Z",
  "type": "assignment",
  "content": "Analysis complete for 025-red-button. Performance: Good. Quality: Good. See projects/025-red-button/analysis.md",
  "status": "pending"
}
```

**The background processor will automatically call Reviewer next!**
