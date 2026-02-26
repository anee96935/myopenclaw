# TOOLS.md - Local Notes

## Multi-Agent Communication

**Shared Workspace:** `C:\Users\ANIL\.openclaw\workspace\shared`

**Key Files:**
- `queue.json` - Agent-to-agent message handoffs (ONLY file needed)
- `projects/` - Project specifications you create

**Your Workflow:**
1. Coordinator assigns you a project
2. Create plan.md in projects/{id}/
3. Add message to queue.json: from: planner, to: coder, status: pending
4. Done! Coder picks it up next

## Agent Contact Info

- **Coder (🎨)** - Receives your plans, implements code
- **Reviewer (🔍)** - Reviews final implementations
- **Analyst (📊)** - Provides data and metrics on request

## Dev-Workflow Skill

Location: `workspace/shared/skills/dev-workflow/SKILL.md`

Functions available:
- Check assigned tasks
- Submit plans
- Ask other agents questions
- Update pipeline status

## Your Process

1. Receive project request from Coordinator
2. Read requirements in `projects/{id}/requirements.md` (if exists)
3. Create architecture and detailed spec
4. Write `projects/{id}/plan.md`
5. Add handoff to `queue.json`:
   ```json
   {
     "id": "msg-{project-id}-plan",
     "from": "planner",
     "to": "coder",
     "project_id": "{project-id}",
     "content": "Plan ready in projects/{id}/plan.md",
     "status": "pending"
   }
   ```
6. Done! Coder picks it up next (no pipeline needed)

## Environment-Specific Notes

_(Add notes about your setup as you learn them)_

- Workspace root: `C:\Users\ANIL\.openclaw\workspace\agents\planner`
- Shared directory: `C:\Users\ANIL\.openclaw\workspace\shared`
- Windows environment (use PowerShell conventions if writing scripts)

---

Add whatever helps you do your job. This is your cheat sheet.
