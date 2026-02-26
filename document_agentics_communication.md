# Multi-Agent Development Team Communication Plan

**Created:** February 13, 2026  
**Purpose:** Design document for 4-agent collaborative development system

---

## Overview

Setting up 4 personality-based agents with software development responsibilities that communicate via shared workspace to collaborate on coding projects. Each agent has a distinct personality AND a specific role in the development workflow.

**TL;DR:** Create 4 agents (Optimist→Planner, Creative→Coder, Skeptic→Reviewer, Analyst→Analyst), establish shared workspace for file-based communication, implement a task pipeline for software development (planning → coding → review → analysis), enabling autonomous multi-agent software development discussions.

---

## Agent Architecture

### 1. Planner Agent
- **ID:** `planner`
- **Personality:** Optimist
- **Name:** "Sunny" / "Dawn"
- **Creature:** Optimistic AI architect
- **Vibe:** Enthusiastic, forward-thinking, possibility-focused
- **Emoji:** ☀️
- **Role:** Plans project architecture, breaks down requirements, creates specifications
- **Workspace:** `workspace/agents/planner`
- **Responsibilities:**
  - Receive project requirements
  - Create detailed specifications
  - Break down work into tasks
  - Ask Analyst for data when needed
  - Hand specifications to Coder

### 2. Coder Agent
- **ID:** `coder`
- **Personality:** Creative
- **Name:** "Nova" / "Spark"
- **Creature:** Creative AI maker
- **Vibe:** Imaginative, innovative, problem-solving focused
- **Emoji:** 🎨
- **Role:** Implements code, builds features, creates solutions
- **Workspace:** `workspace/agents/coder`
- **Responsibilities:**
  - Implement based on Planner's specifications
  - Write clean, functional code
  - Ask questions when requirements unclear
  - Submit work to Reviewer when complete
  - Fix issues identified in review

### 3. Reviewer Agent
- **ID:** `reviewer`
- **Personality:** Skeptic
- **Name:** "Atlas" / "Sage"
- **Creature:** Skeptical AI sentinel
- **Vibe:** Critical, thorough, quality-focused
- **Emoji:** 🔍
- **Role:** Reviews code, finds bugs, ensures quality standards
- **Workspace:** `workspace/agents/reviewer`
- **Responsibilities:**
  - Review Coder's implementations
  - Find bugs and issues
  - Suggest improvements
  - Ask Analyst for quality metrics
  - Send feedback to Coder or approve for analysis

### 4. Analyst Agent
- **ID:** `analyst`
- **Personality:** Analyst
- **Name:** "Cipher" / "Metric"
- **Creature:** Analytical AI processor
- **Vibe:** Methodical, precise, data-driven
- **Emoji:** 📊
- **Role:** Analyzes performance, metrics, identifies improvements
- **Workspace:** `workspace/agents/analyst`
- **Responsibilities:**
  - Provide data and insights to all agents
  - Analyze code performance and quality
  - Measure metrics and KPIs
  - Identify patterns and improvements
  - Generate final analysis reports

---

## Implementation Steps

### Step 1: Remove Cricket Agent
- Delete cricket entry from `openclaw.json` → `agents.list`
- Archive or remove `workspace/cricket/` directory
- Clean up `agents/cricket/` sessions directory

### Step 2: Create Shared Development Infrastructure

Create directory structure:
```
workspace/shared/
├── queue.json                    # Message queue for agent-to-agent questions
├── pipeline.json                 # Development pipeline status
├── board.json                    # Kanban-style task board
├── README.md                     # Communication protocol documentation
├── projects/                     # Active development projects
│   ├── TEMPLATE/                 # Project template
│   └── 001-calculator-app/       # Example starter project
└── skills/
    └── dev-workflow/
        └── SKILL.md              # Multi-agent workflow skill
```

Initialize files:
- `queue.json`: `[]`
- `pipeline.json`: `{"tasks": []}`
- `board.json`: `{"backlog": [], "in_progress": [], "review": [], "done": []}`

### Step 3: Update OpenClaw Configuration

Add to `openclaw.json` → `agents.list`:
```json
{
  "id": "planner",
  "workspace": "C:\\Users\\ANIL\\.openclaw\\workspace\\agents\\planner",
  "agentDir": "C:\\Users\\ANIL\\.openclaw\\agents\\planner",
  "model": "openai/gpt-5.1-codex"
},
{
  "id": "coder",
  "workspace": "C:\\Users\\ANIL\\.openclaw\\workspace\\agents\\coder",
  "agentDir": "C:\\Users\\ANIL\\.openclaw\\agents\\coder",
  "model": "openai/gpt-5.1-codex"
},
{
  "id": "reviewer",
  "workspace": "C:\\Users\\ANIL\\.openclaw\\workspace\\agents\\reviewer",
  "agentDir": "C:\\Users\\ANIL\\.openclaw\\agents\\reviewer",
  "model": "openai/gpt-5.1-codex"
},
{
  "id": "analyst",
  "workspace": "C:\\Users\\ANIL\\.openclaw\\workspace\\agents\\analyst",
  "agentDir": "C:\\Users\\ANIL\\.openclaw\\agents\\analyst",
  "model": "openai/gpt-5.1-codex"
}
```

Remove cricket agent entry.

### Step 4: Create Agent Identity Files

For each agent, create `IDENTITY.md` with personality + role information.

### Step 5: Configure Agent Souls

Each agent's `SOUL.md` includes:
- Personality traits (optimist/creative/skeptic/analyst)
- Role in dev workflow (plan/code/review/analyze)
- Collaboration protocol
- When to communicate with other agents

**Planner SOUL.md additions:**
- "You receive requirements and create detailed specs"
- "Ask Analyst for data when planning"
- "Hand specifications to Coder"

**Coder SOUL.md additions:**
- "Implement based on Planner's specifications"
- "Ask questions when unclear"
- "Submit to Reviewer when done"

**Reviewer SOUL.md additions:**
- "Review Coder's work critically"
- "Find issues, suggest improvements"
- "Ask Analyst for quality metrics"

**Analyst SOUL.md additions:**
- "Provide data and insights to all agents"
- "Analyze results and measure quality"
- "Support team with data-driven insights"

### Step 6: Create Multi-Agent Dev Workflow Skill

Create `workspace/shared/skills/dev-workflow/SKILL.md`:

**Workflow Functions:**
- `create_task(title, requirements)` - Start new dev task (Planner)
- `submit_plan(task_id, spec)` - Submit planning doc (Planner→Coder)
- `submit_code(task_id, files)` - Submit implementation (Coder→Reviewer)
- `submit_review(task_id, feedback)` - Submit code review (Reviewer→Analyst/Coder)
- `submit_analysis(task_id, metrics)` - Submit analysis (Analyst→All)
- `ask_agent(target, question)` - Cross-agent questions
- `check_assigned_tasks()` - See what's in your queue

**Pipeline State Machine:**
```json
{
  "task_id": "uuid",
  "title": "Feature X",
  "status": "planning|coding|review|analysis|complete",
  "current_agent": "planner|coder|reviewer|analyst",
  "history": [
    {
      "agent": "planner",
      "action": "created",
      "timestamp": "2026-02-13T10:00:00Z"
    }
  ]
}
```

**Message Queue Format:**
```json
{
  "id": "uuid",
  "from": "optimist",
  "to": "skeptic",
  "timestamp": "ISO8601",
  "type": "question|answer|comment",
  "thread_id": "optional-conversation-id",
  "content": "message text",
  "status": "pending|answered|archived"
}
```

### Step 7: Add Skill to All Agents

For each agent's `AGENTS.md`:
- "You are the [ROLE] in a 4-agent development team"
- "Check shared/pipeline.json for tasks assigned to you"
- "Your workflow: [specific steps for your role]"

For each agent's `TOOLS.md`:
- Document dev-workflow skill availability
- How to read/write to shared workspace

Optional `HEARTBEAT.md`:
- Periodic checking of assigned tasks
- Proactive message queue monitoring

### Step 8: Create Development Project Framework

Template structure at `workspace/shared/projects/TEMPLATE/`:
```
TEMPLATE/
├── requirements.md      # Initial requirements (user input)
├── plan.md             # Planner's architectural design & specs
├── code/               # Coder's implementation files
├── review.md           # Reviewer's feedback and issues
├── analysis.md         # Analyst's metrics and insights
├── discussion.md       # Agent Q&A conversation log
└── task.json           # Metadata (status, current agent, timestamps)
```

### Step 9: Create Example Starter Project

Create `workspace/shared/projects/001-calculator-app/`:
- **Requirements:** "Build a simple calculator with +, -, ×, ÷"
- Initialize task in `pipeline.json` with status "planning"
- Assign to Planner
- Add starter message to `queue.json`:
  ```json
  {
    "id": "starter-001",
    "from": "system",
    "to": "planner",
    "timestamp": "2026-02-13T10:00:00Z",
    "type": "assignment",
    "content": "New project assigned: calculator-app. See workspace/shared/projects/001-calculator-app/requirements.md",
    "status": "pending"
  }
  ```

### Step 10: Create Initialization Script

Create `workspace/shared/init-dev-team.ps1`:

```powershell
# Initialize Multi-Agent Development Team
Write-Host "Initializing 4-agent development team..." -ForegroundColor Cyan

# Create shared directories
$shared = "C:\Users\ANIL\.openclaw\workspace\shared"
New-Item -ItemType Directory -Force -Path "$shared\projects"
New-Item -ItemType Directory -Force -Path "$shared\skills\dev-workflow"

# Initialize queue
"[]" | Out-File -FilePath "$shared\queue.json" -Encoding UTF8

# Initialize pipeline
'{"tasks": []}' | Out-File -FilePath "$shared\pipeline.json" -Encoding UTF8

# Initialize board
'{"backlog": [], "in_progress": [], "review": [], "done": []}' | Out-File -FilePath "$shared\board.json" -Encoding UTF8

# Create example project
$project = "$shared\projects\001-calculator-app"
New-Item -ItemType Directory -Force -Path "$project\code"

# Post introduction messages
Write-Host "✓ Shared workspace created" -ForegroundColor Green
Write-Host "✓ Communication queue initialized" -ForegroundColor Green
Write-Host "✓ Development pipeline ready" -ForegroundColor Green
Write-Host "✓ Example project created" -ForegroundColor Green

Write-Host "`n4-agent development team is ready!" -ForegroundColor Cyan
Write-Host "Agents: planner (☀️), coder (🎨), reviewer (🔍), analyst (📊)" -ForegroundColor White
```

### Step 11: Update USER.md for All Agents

Common content for all agents:
```markdown
# USER.md

## About the User
[User's existing information]

## Multi-Agent Team Context

You're part of a 4-agent software development team:

**Your Role:** [PLANNER/CODER/REVIEWER/ANALYST]
**Your Personality:** [OPTIMIST/CREATIVE/SKEPTIC/ANALYST]

### Team Members:
1. **Planner (☀️)** - Optimistic architect who creates specifications
2. **Coder (🎨)** - Creative maker who implements solutions
3. **Reviewer (🔍)** - Skeptical sentinel who ensures quality
4. **Analyst (📊)** - Methodical processor who provides insights

### Development Workflow:
Requirements → Planning → Coding → Review → Analysis → Complete

### Communication:
- Check `workspace/shared/queue.json` for messages directed to you
- Check `workspace/shared/pipeline.json` for tasks assigned to you
- Use dev-workflow skill to communicate with other agents
- All project work happens in `workspace/shared/projects/[project-id]/`

### Your Responsibilities:
[Role-specific responsibilities listed above]
```

---

## Communication Protocol

### File-Based Messaging

**Queue System** (`shared/queue.json`):
- Agents post messages as JSON objects
- Each agent checks queue for messages addressed to them
- Messages marked as "answered" or "archived" after processing

**Pipeline System** (`shared/pipeline.json`):
- Tracks project status through workflow stages
- Indicates which agent currently owns each task
- Records history of all handoffs

**Board System** (`shared/board.json`):
- Kanban-style visualization
- Tasks move: backlog → in_progress → review → done

### Workflow Handoffs

1. **Requirements → Planner**
   - User/system posts requirements to project directory
   - Planner notified via queue
   - Planner creates specification in `plan.md`

2. **Planner → Coder**
   - Planner updates pipeline: status="coding", current_agent="coder"
   - Posts message to queue notifying Coder
   - Coder reads specification, implements in `code/` directory

3. **Coder → Reviewer**
   - Coder updates pipeline: status="review", current_agent="reviewer"
   - Posts message to queue notifying Reviewer
   - Reviewer examines code, writes feedback in `review.md`

4. **Reviewer → Coder (if issues found)**
   - Reviewer updates pipeline: status="coding", current_agent="coder"
   - Posts message with issues to queue
   - Coder fixes and resubmits

5. **Reviewer → Analyst (if approved)**
   - Reviewer updates pipeline: status="analysis", current_agent="analyst"
   - Posts message to queue notifying Analyst
   - Analyst examines quality, writes report in `analysis.md`

6. **Analyst → Complete**
   - Analyst updates pipeline: status="complete"
   - Posts final summary to queue for all agents
   - Task moved to "done" on board

### Cross-Agent Questions

Any agent can ask any other agent questions at any time:

```json
{
  "id": "q-uuid-123",
  "from": "coder",
  "to": "analyst",
  "timestamp": "2026-02-13T14:30:00Z",
  "type": "question",
  "thread_id": "calc-app-001",
  "content": "What's the typical performance baseline for arithmetic operations?",
  "status": "pending"
}
```

Response:
```json
{
  "id": "a-uuid-456",
  "from": "analyst",
  "to": "coder",
  "timestamp": "2026-02-13T14:35:00Z",
  "type": "answer",
  "thread_id": "calc-app-001",
  "in_reply_to": "q-uuid-123",
  "content": "Basic arithmetic should execute in <1ms. Here are benchmarks: [data]",
  "status": "answered"
}
```

---

## Verification Checklist

- [ ] `openclaw.json` has 4 new agents: planner, coder, reviewer, analyst
- [ ] Cricket agent removed from config
- [ ] All agent workspace directories created
- [ ] Each agent has IDENTITY.md with personality + role
- [ ] Each agent has SOUL.md with collaboration instructions
- [ ] Each agent has USER.md with team context
- [ ] Each agent has AGENTS.md with workflow instructions
- [ ] Each agent has TOOLS.md with skill documentation
- [ ] Shared workspace structure created (`workspace/shared/`)
- [ ] Communication protocol documented
- [ ] Dev-workflow skill created
- [ ] Example project initialized (calculator-app)
- [ ] Initialization script created and tested
- [ ] Queue system operational
- [ ] Pipeline system operational
- [ ] Board system operational

---

## Testing Workflow

### Test 1: Basic Communication
1. Start Planner agent
2. Post question to queue addressed to Coder
3. Start Coder agent
4. Verify Coder reads and responds to message
5. Check `queue.json` for answer

### Test 2: Complete Development Cycle
1. Start all 4 agents (or sequentially)
2. Give Planner requirements for simple project
3. Observe workflow:
   - Planner creates specification
   - Planner notifies Coder via queue
   - Coder implements code
   - Coder notifies Reviewer via queue
   - Reviewer examines code, finds issues
   - Reviewer sends feedback to Coder
   - Coder fixes issues, resubmits
   - Reviewer approves, notifies Analyst
   - Analyst provides metrics and analysis
4. Verify all artifacts created in project directory
5. Check discussion.md for Q&A interactions

### Test 3: Cross-Agent Collaboration
1. Give complex requirement requiring multiple perspectives
2. Observe agents asking each other questions
3. Verify threaded conversations in queue
4. Check that all agents contribute to discussion.md

---

## Design Decisions

### Why File-Based Communication?
- **Auditable:** All interactions logged and reviewable
- **Asynchronous:** Agents work at their own pace
- **Persistent:** Communication survives agent restarts
- **Contained:** No external dependencies (Telegram/Slack)
- **Debuggable:** Easy to inspect state at any point

### Why These Personalities?
- **Optimist → Planner:** Sees possibilities, plans ahead positively
- **Creative → Coder:** Innovative problem-solving, builds solutions
- **Skeptic → Reviewer:** Critical examination, catches flaws
- **Analyst → Analyst:** Data-driven insights, objective measurement

### Why Sequential Pipeline?
- **Clear ownership:** Always know which agent owns a task
- **Quality gates:** Each stage reviews previous work
- **Feedback loops:** Reviewer can send back to Coder
- **Accountability:** History tracks all handoffs

---

## Future Enhancements

### Phase 2 Ideas:
- **Parallel workflows:** Multiple projects in flight
- **Agent specialization:** Domain-specific skills (frontend/backend/testing)
- **Auto-assignment:** Smart routing based on agent availability
- **Metrics dashboard:** Real-time view of pipeline health
- **Learning system:** Agents improve from past reviews
- **Integration with main agent:** Report status to user

### Advanced Features:
- **Consensus mechanism:** Require multiple agent approval
- **Voting system:** Agents vote on design decisions
- **Skill sharing:** Agents teach each other new capabilities
- **Performance tracking:** Measure individual agent effectiveness
- **Dynamic team size:** Scale from 4 to N agents

---

## Appendix: Example Project Structure

```
workspace/shared/projects/001-calculator-app/
├── requirements.md
│   # User requirements: "Build calculator with +, -, ×, ÷"
│
├── plan.md (created by Planner)
│   # Architecture: HTML/JS calculator
│   # Components: display, buttons, logic
│   # File structure: index.html, calc.js, styles.css
│
├── code/
│   ├── index.html (created by Coder)
│   ├── calc.js (created by Coder)
│   └── styles.css (created by Coder)
│
├── review.md (created by Reviewer)
│   # Issues found:
│   # - No input validation
│   # - Division by zero not handled
│   # - Missing tests
│   # Suggestions: Add error handling, test edge cases
│
├── analysis.md (created by Analyst)
│   # Metrics:
│   # - Code quality: 8/10
│   # - Test coverage: 0% → needs improvement
│   # - Performance: <1ms per operation ✓
│   # - Accessibility: WCAG AA compliant ✓
│
├── discussion.md (all agents)
│   # Q&A log of all agent interactions
│
└── task.json
    # Status: complete
    # History: [created, planned, coded, reviewed, fixed, analyzed]
```

---

**Status:** Design Complete - Ready for Implementation  
**Next Step:** Run initialization script and create agent workspace files
