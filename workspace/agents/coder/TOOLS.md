# TOOLS.md - Local Notes

## Multi-Agent Communication

**Shared Workspace:** `C:\Users\ANIL\.openclaw\workspace\shared`

**Key Files:**
- `queue.json` - Agent-to-agent handoffs (check for: to: "coder")
- `projects/` - Active projects you're implementing

**Your Workflow:**
1. Check queue.json for: to: "coder", status: "pending"
2. Code the project in projects/{id}/code/
3. Update planner's message: status: "completed"
4. Add message to analyst: from: coder, to: analyst, status: pending
5. Done! Analyst picks it up next

## Agent Contact Info

- **Planner (☀️)** - Creates specs for you, clarifies requirements
- **Reviewer (🔍)** - Reviews your code, provides feedback
- **Analyst (📊)** - Provides data and best practices on request

## Dev-Workflow Skill

Location: `workspace/shared/skills/dev-workflow/SKILL.md`

Functions available:
- Check assigned tasks
- Submit code for review
- Ask other agents questions
- Update pipeline status

## Your Process

1. Check `queue.json` for: to: "coder", status: "pending"
2. Read plan in `projects/{id}/plan.md`
3. Write code in `projects/{id}/code/`
4. **Run Pre-Submission Validation** (see checklist below)
5. Update planner's queue message: status: "completed"
6. Add handoff to queue.json:
   ```json
   {
     "id": "msg-{project-id}-code",
     "from": "coder",
     "to": "analyst",
     "project_id": "{project-id}",
     "content": "Code complete in projects/{id}/code/",
     "status": "pending"
   }
   ```
7. Done! Analyst picks it up next

## ⚠️ Pre-Submission Validation Checklist

**CRITICAL - Check BEFORE submitting code:**

### Variable Name Consistency
- [ ] HTML `id` attributes match JavaScript `getElementById()` calls
- [ ] JavaScript variable names (e.g., `fieldMap.name`) match object keys
- [ ] CSS class names match JavaScript `querySelector()` calls
- [ ] Event listener targets match actual element IDs
- [ ] API endpoint paths are consistent across files

### Code Completeness
- [ ] All functions referenced are actually defined
- [ ] All imported modules/files exist
- [ ] No placeholder TODO comments left in production code
- [ ] All validation rules from plan.md are implemented

### File Integration
- [ ] HTML script tags point to correct .js filenames
- [ ] HTML link tags point to correct .css filenames
- [ ] Relative paths work from the file's location

### Quick Self-Test
1. Read your HTML - note all `id="..."` attributes
2. Search your JavaScript - verify every `getElementById("...")` matches
3. Check object literal keys match how they're accessed later
4. Verify form field names are consistent throughout

## Environment-Specific Notes

_(Add notes about your setup as you learn them)_

- Workspace root: `C:\Users\ANIL\.openclaw\workspace\agents\coder`
- Shared directory: `C:\Users\ANIL\.openclaw\workspace\shared`
- Windows environment (use PowerShell conventions if writing scripts)
- Project code goes in: `shared/projects/{id}/code/`

---

Add whatever helps you do your job. This is your cheat sheet.
