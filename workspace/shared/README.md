# Shared Workspace - Multi-Agent Communication

This directory contains the infrastructure for 4-agent collaborative development.

## Communication System

### Queue (`queue.json`)
Message queue for agent-to-agent communication. Each message format:
```json
{
  "id": "unique-uuid",
  "from": "agent-id",
  "to": "agent-id",
  "timestamp": "ISO8601",
  "type": "question|answer|comment|assignment",
  "thread_id": "optional-conversation-id",
  "content": "message text",
  "status": "pending|answered|archived"
}
```

### Pipeline (`pipeline.json`)
Development workflow tracking. Each task format:
```json
{
  "task_id": "unique-uuid",
  "title": "Task name",
  "status": "planning|coding|review|analysis|complete",
  "current_agent": "planner|coder|reviewer|analyst",
  "history": [
    {"agent": "planner", "action": "created", "timestamp": "..."}
  ]
}
```

### Board (`board.json`)
Kanban-style task visualization:
- `backlog`: Tasks not yet started
- `in_progress`: Currently being worked on
- `review`: Under review
- `done`: Completed tasks

## Directories

- `projects/`: Active development projects
- `skills/`: Shared skills available to all agents

## Workflow

1. **Planning**: Planner receives requirements, creates specifications
2. **Coding**: Coder implements based on specifications
3. **Review**: Reviewer examines code, provides feedback
4. **Analysis**: Analyst measures quality and provides insights

## Agents

- **Planner (☀️)**: Optimistic architect - plans and designs
- **Coder (🎨)**: Creative maker - implements solutions
- **Reviewer (🔍)**: Skeptical sentinel - ensures quality
- **Analyst (📊)**: Methodical processor - provides data insights
