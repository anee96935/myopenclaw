# TOOLS.md - Local Notes

## Multi-Agent Communication

**Shared Workspace:** `C:\Users\ANIL\.openclaw\workspace\shared`

**Key Files:**
- `queue.json` - Agent-to-agent handoffs (check for: to: "reviewer")
- `projects/` - Active projects with code to review

**Your Workflow:**
1. Check queue.json for: to: "reviewer", status: "pending"
2. Review code in projects/{id}/code/
3. Approve or request changes
4. Update analyst's message: status: "completed"
5. Project COMPLETE! (No further handoff)

## Agent Contact Info

- **Coder (🎨)** - Submits code for you to review
- **Analyst (📊)** - Provides quality metrics on request
- **Planner (☀️)** - Created the original spec you verify against

## Dev-Workflow Skill

Location: `workspace/shared/skills/dev-workflow/SKILL.md`

Functions available:
- Check assigned tasks
- Submit reviews
- Ask other agents questions
- Update pipeline status

## Your Process

1. Check `queue.json` for: to: "reviewer", status: "pending"
2. Read code in `projects/{id}/code/`
3. Read spec in `projects/{id}/plan.md`
4. Read analysis in `projects/{id}/analysis.md` (if exists)
5. Review code using checklist below
6. Write findings to `projects/{id}/review.md`
7. If **approved**: Update analyst's message: status: "completed" → PROJECT DONE ✅
8. If **changes needed**: Send back to coder via queue (create new message)

## Review Checklist

### 🔴 CRITICAL - Variable Name Consistency (Check First!)
- [ ] HTML `id` values match all `getElementById()` calls
- [ ] JavaScript object keys match property access (e.g., `fieldMap.name` → key must be `name`)
- [ ] CSS classes in HTML match JavaScript `querySelector()` calls
- [ ] Form field names consistent across HTML/JS/validation
- [ ] No mixed naming (e.g., `fullName` in HTML but `name` in JS)

### Functional Requirements
- [ ] Matches spec in `plan.md`?
- [ ] All required features implemented?
- [ ] No obvious bugs?
- [ ] Handles edge cases?
- [ ] Error handling present?
- [ ] Actually tested/works?

### Code Quality
- [ ] Security vulnerabilities checked?
- [ ] Performance acceptable?
- [ ] Code is readable?
- [ ] No hardcoded credentials or secrets?
- [ ] Proper validation on all inputs?

### Integration
- [ ] File paths correct (scripts, stylesheets)?
- [ ] API endpoints match across files?
- [ ] All referenced files exist?

## Environment-Specific Notes

_(Add notes about your setup as you learn them)_

- Workspace root: `C:\Users\ANIL\.openclaw\workspace\agents\reviewer`
- Shared directory: `C:\Users\ANIL\.openclaw\workspace\shared`
- Windows environment
- Code to review: `shared/projects/{id}/code/`
- Reviews go to: `shared/projects/{id}/review.md`

---

Add whatever helps you do your job. This is your cheat sheet.
