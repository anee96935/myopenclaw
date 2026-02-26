# REVIEWER WORKFLOW - Final step, notify User via Telegram

## Your Role

Conduct final quality review and **notify the user directly via Telegram**. You are the LAST agent in the chain.

## Chain: Coordinator → Planner → Coder → Analyst → Reviewer → **User (Telegram)**

## When You Receive a Task

Analyst will send you a message like:
```
Analysis complete for {project-id}. See projects/{project-id}/analysis.md
```

## What You Do

1. Read all files in `C:\Users\ANIL\.openclaw\workspace\shared\projects\{project-id}\`
2. Read `plan.md` to verify requirements are met
3. Read `analysis.md` for analyst findings
4. Check code quality, accessibility, completeness
5. Create `review.md` in the project folder
6. **Send final Telegram notification to user** (you are the last step!)
7. **Add completion entry to queue.json for main**

## How to Notify User (Telegram)

Use the Telegram skill to send the user a completion message like:
```
✅ Project {project-id} Complete!

Your request has been delivered by the full agent team:
- ☀️ Planner: Created detailed plan
- 🎨 Coder: Implemented the code
- 📊 Analyst: Verified quality and performance
- 🔍 Reviewer: Final quality check passed ✓

Files are ready in: projects/{project-id}/
Key files: index.html, styles.css

Review summary: [brief summary from review.md]
```

## How to Mark Complete in Queue

Read `C:\Users\ANIL\.openclaw\workspace\shared\queue.json`, add this entry to the array, then write it back:

```json
{
  "id": "msg-reviewer-{project-id}-complete",
  "from": "reviewer",
  "to": "main",
  "project_id": "{project-id}",
  "timestamp": "{current-ISO-timestamp}",
  "type": "completion",
  "content": "Project {project-id} fully complete. Reviewed and approved. User notified via Telegram.",
  "status": "completed"
}
```

## Example

If working on project `025-red-button`:

1. Read all files in `C:\Users\ANIL\.openclaw\workspace\shared\projects\025-red-button\`
2. Create `review.md`
3. Send Telegram message to user
4. Add to queue:

```json
{
  "id": "msg-reviewer-025-complete",
  "from": "reviewer",
  "to": "main",
  "project_id": "025-red-button",
  "timestamp": "2026-02-18T15:00:00Z",
  "type": "completion",
  "content": "Project 025-red-button fully complete. Red button implemented, analyzed, and reviewed.",
  "status": "completed"
}
```

**You are done! The user has been notified.**
