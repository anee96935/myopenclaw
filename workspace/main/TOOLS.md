# Tools & Environment Configuration

This document contains environment-specific information, preferences, and tool configurations for the main agent.

---

## ⚠️ CRITICAL: Project Creation Workflow

**When a user requests a project (login form, calculator, etc.), you MUST delegate to the coordinator agent.**

### How to Delegate Project Requests

**User says:** *"Create a registration form"* or *"Build a todo app"*

**❌ DON'T:**
- Create files yourself in `shared/projects/`
- Write code directly
- Create plans yourself

**✅ DO:**
1. Add message to `workspace/shared/queue.json` with `to: "coordinator"`
2. Tell user you've delegated to the coordinator

**Example queue message:**
```json
[
  {
    "id": "msg-main-to-coord-{timestamp}",
    "from": "main",
    "to": "coordinator",
    "project_id": "new-project-request",
    "timestamp": "2026-02-17T16:45:00Z",
    "content": "User requests: {describe what user wants}",
    "status": "pending"
  }
]
```

**Then respond to user:**
```
"I've forwarded your request to the Coordinator (Orion Lead). 
The project workflow will be: Planner → Coder → Analyst → Reviewer
You'll get updates as it progresses."
```

### Expected Workflow Chain

```
User → Main (you) → Coordinator → Planner → Coder → Analyst → Reviewer → Done
        ↓
     Add queue.json message
     (Don't create files!)
```

**Queue location:** `C:\Users\ANIL\.openclaw\workspace\shared\queue.json`

---

## Available Skills

### Twitter Post Skill

**Location:** `skills/twitter/SKILL.md`

**Purpose:** Post content to X/Twitter, including fetching latest items from RSS feeds and sharing them as tweets.

**Usage:**
```powershell
# Post 5 latest items from an RSS feed
powershell -ExecutionPolicy Bypass -File "c:\Users\ANIL\.openclaw\workspace\main\scripts\rss_to_twitter.ps1" -RssUrl "https://example.com/feed.xml" -Count 5

# Post a custom tweet
powershell -ExecutionPolicy Bypass -File "c:\Users\ANIL\.openclaw\workspace\main\scripts\post_tweet.ps1" -Text "Your tweet text here"
```

**Configuration:**
- Config file: `twitter-config.json`
- Set `defaultRssUrl` to avoid specifying URL each time
- Credentials stored in `.env` file (TWITTER_API_KEY, TWITTER_API_SECRET, TWITTER_ACCESS_TOKEN, TWITTER_ACCESS_TOKEN_SECRET)

**Rate Limits:**
- Default delay of 5 seconds between posts
- Max 10 items per run to avoid rate limiting
- Twitter API v2 free tier: 1,500 tweets per month

## Environment Variables

Required in `c:\Users\ANIL\.openclaw\.env`:

```
TWITTER_API_KEY=your_api_key_here
TWITTER_API_SECRET=your_api_secret_here
TWITTER_ACCESS_TOKEN=your_access_token_here
TWITTER_ACCESS_TOKEN_SECRET=your_access_token_secret_here
```

## Notes

- Always use the orchestrator script (`rss_to_twitter.ps1`) for RSS-to-Twitter workflows
- Individual scripts (`fetch_rss.ps1`, `post_tweet.ps1`) can be used for debugging or custom workflows
- Tweet length is automatically truncated to fit 280 character limit (accounting for link shortening)
- OAuth 1.0a authentication is used for posting tweets
