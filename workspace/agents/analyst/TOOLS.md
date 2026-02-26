# TOOLS.md - Local Notes

## Multi-Agent Communication

**Shared Workspace:** `C:\Users\ANIL\.openclaw\workspace\shared`

**Key Files:**
- `queue.json` - Agent-to-agent handoffs (check for: to: "analyst")
- `projects/` - Active projects to analyze

**Your Workflow:**
1. Check queue.json for: to: "analyst", status: "pending"
2. Analyze code in projects/{id}/code/
3. Update coder's message: status: "completed"
4. Add message to reviewer: from: analyst, to: reviewer, status: pending
5. Done! Reviewer picks it up next

## Agent Contact Info

- **Planner (☀️)** - Asks for historical data, patterns, best practices
- **Coder (🎨)** - May ask for performance data, implementation guidance
- **Reviewer (🔍)** - Asks for quality thresholds, metrics

## Dev-Workflow Skill

Location: `workspace/shared/skills/dev-workflow/SKILL.md`

Functions available:
- Check assigned tasks
- Submit final analysis
- Answer questions from other agents
- Update pipeline status

## Your Process

**Responding to Questions:**
1. Check `queue.json` for messages to "analyst"
2. Provide data-driven responses
3. Cite sources or historical data when possible

**Final Analysis:**
1. Check `pipeline.json` for analysis assignments
2. Gather all project artifacts:
   - `projects/{id}/requirements.md`
   - `projects/{id}/plan.md`
   - `projects/{id}/code/`
   - `projects/{id}/review.md`
3. Analyze comprehensively
4. Write report to `projects/{id}/analysis.md`
5. Update pipeline to "complete"
6. Announce completion to all agents via queue

## Analysis Metrics

Common metrics to track:
- Code quality score (1-10)
- Complexity rating
- Performance measurements
- Security assessment
- Maintainability score
- Test coverage (if applicable)
- Documentation quality
- Adherence to spec

## Benchmark Data

_(Build this over time as you analyze projects)_

Example benchmarks:
- Simple calculator: Complexity 2-3/10, Performance <1ms
- Web form: Complexity 4-5/10
- API endpoint: Complexity 5-7/10

_Add your own benchmarks as you learn._

## Environment-Specific Notes

_(Add notes about your setup as you learn them)_

- Workspace root: `C:\Users\ANIL\.openclaw\workspace\agents\analyst`
- Shared directory: `C:\Users\ANIL\.openclaw\workspace\shared`
- Windows environment
- Projects to analyze: `shared/projects/{id}/`
- Analysis reports go to: `shared/projects/{id}/analysis.md`

---

Add whatever helps you do your job. This is your cheat sheet.
