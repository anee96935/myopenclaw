# Automated Agent Workflow System

## 🔄 Automatic Task Pipeline

**User Input (Telegram)** → **Planner** → **Coder** → **Reviewer** → **Analyst** → **User Output (Telegram)**

---

## Workflow Rules

### 1️⃣ **Planner** (Entry Point)
**Receives:** User task request via Telegram
**Actions:**
1. Read task description from user or queue
2. Create architecture/design plan in `projects/{id}/plan.md`
3. **AUTO-FORWARD:** Add message to queue.json for Coder
4. Update pipeline.json status to "coding"

**Exit Condition:** When plan.md is complete

---

### 2️⃣ **Coder** (Implementation)
**Receives:** Message from Planner in queue.json
**Actions:**
1. Check queue.json for pending messages from Planner
2. Read plan from `projects/{id}/plan.md`
3. Implement all files (HTML/CSS/JS/etc)
4. **AUTO-FORWARD:** Add message to queue.json for Reviewer
5. Update pipeline.json status to "review"

**Exit Condition:** When all implementation files are created

---

### 3️⃣ **Reviewer** (Quality Check)
**Receives:** Message from Coder in queue.json
**Actions:**
1. Check queue.json for pending messages from Coder
2. Review implementation files against plan
3. Create review report in `projects/{id}/review.md`
4. **AUTO-FORWARD:** Add message to queue.json for Analyst
5. Update pipeline.json status to "analysis"

**Exit Condition:** When review.md is complete

---

### 4️⃣ **Analyst** (Final Analysis)
**Receives:** Message from Reviewer in queue.json
**Actions:**
1. Check queue.json for pending messages from Reviewer
2. Analyze code quality, performance, best practices
3. Create analysis report in `projects/{id}/analysis.md`
4. **AUTO-DELIVER:** Send results to user via Telegram
5. Update pipeline.json status to "complete"

**Exit Condition:** When analysis.md is complete and result delivered

---

## Message Format in queue.json

```json
{
  "id": "unique-id",
  "from": "planner|coder|reviewer|analyst",
  "to": "coder|reviewer|analyst|user",
  "timestamp": "ISO-8601",
  "type": "auto_workflow",
  "thread_id": "project-id",
  "content": "Brief message about completion",
  "status": "pending|done",
  "metadata": {
    "project_id": "001-project-name",
    "stage": "planning|coding|review|analysis|complete"
  }
}
```

---

## Pipeline Status Flow

```
user_request → planning → coding → review → analysis → complete
```

---

## Telegram Integration

**User sends to bot:**
```
@planner Build a todo list app with add, delete, and mark complete features
```

**Bot delivers final result:**
```
✅ Task Complete: Todo List App

📋 Delivered by: Analyst
⏱️ Completed in: 4 agents, full pipeline

📂 Project: 004-todo-list-app
   - Planner: Architecture designed ✓
   - Coder: Implementation complete ✓
   - Reviewer: Code reviewed ✓
   - Analyst: Performance analyzed ✓

📊 Analysis Summary:
[Key findings from analyst]

🌐 Files created:
   - index.html
   - styles.css
   - script.js

View at: workspace/shared/projects/004-todo-list-app/
```

---

## Activation Command

To enable auto-workflow, each agent must:
1. Check queue.json on every invocation
2. Process messages addressed to them
3. Complete their stage
4. Create next message automatically
5. Update pipeline.json status

This is already configured in the dev-workflow skill!
