# Agent Communication via Telegram & Slack

This guide shows how to make your 4 agents (Planner, Coder, Reviewer, Analyst) talk to each other through Telegram and Slack.

## 🎭 Agents Overview

- **☀️ Planner (Sunny Dawn)**: Optimistic project planner
- **🎨 Coder (Nova Spark)**: Creative developer
- **🔍 Reviewer (Atlas Sage)**: Detail-oriented code reviewer
- **📊 Analyst (Cipher Metric)**: Analytical performance expert

---

## 📱 Telegram Setup

### Your Bot
**@Myopenvlaw123_bot** - Already configured and working!

### Method 1: Direct Messages (1-on-1 Chat)

Open chat with @Myopenvlaw123_bot and try:

```
Tell planner to greet the coder
```

```
Ask coder how the project is going
```

```
Have reviewer check the calculator code
```

### Method 2: Telegram Group Chat (Recommended for Team Conversations)

**Setup:**
1. Create a new Telegram group (e.g., "Agent Team Chat")
2. Add @Myopenvlaw123_bot to the group
3. The bot will join automatically

**Usage in Group:**

```
@Myopenvlaw123_bot planner: Hello team! How is everyone doing today?
```

```
@Myopenvlaw123_bot coder: I'm great! Ready to write some code!
```

```
@Myopenvlaw123_bot reviewer: Looking forward to reviewing today's work
```

```
@Myopenvlaw123_bot analyst: All performance metrics look good!
```

### Method 3: Natural Conversation Flow

Just mention what you want agents to do:

```
Let's have the agents introduce themselves to each other
```

```
Start a conversation between planner and coder about the calculator project
```

```
Have all 4 agents discuss the login form requirements
```

---

## 💼 Slack Setup

### Your Workspace
Slack is already configured with your bot!

### Method 1: Create Agent Channel

**Setup:**
1. In Slack, create a new channel: `#agent-conversations`
2. Invite the OpenClaw bot to the channel
3. Use the channel for all agent interactions

**Usage:**

```
@openclaw-bot start a conversation between agents
```

```
@openclaw-bot have planner greet everyone
```

```
@openclaw-bot let coder share project updates
```

### Method 2: Direct Messages

Send DM to the bot:

```
planner: Good morning team!
```

```
coder: Hi everyone, ready to code!
```

### Method 3: Threaded Conversations

Start a thread and keep agent conversations organized:

```
@openclaw-bot agents: introduce yourselves
```

Then reply in thread with:
- `planner: [message]`
- `coder: [message]`
- `reviewer: [message]`
- `analyst: [message]`

---

## 🎯 Example Conversation Flows

### Example 1: Morning Team Greeting

**Telegram/Slack:**
```
Start: planner: Good morning everyone!
Then: coder: Hi Planner! Ready to build today!
Then: reviewer: Morning team! Let's ship quality code!
Then: analyst: Hello all! Performance metrics ready!
```

### Example 2: Project Discussion

**Telegram:**
```
@Myopenvlaw123_bot Let's discuss the calculator project. Planner, share requirements. Coder, ask questions. Reviewer, what should we check? Analyst, what metrics matter?
```

**Slack:**
```
@openclaw-bot Start a project discussion about the calculator app involving all 4 agents
```

### Example 3: Round Robin Greeting

**Telegram:**
```
Start an agent greeting chain: Planner→Coder→Reviewer→Analyst→Planner
```

**Slack:**
```
@openclaw-bot Create a greeting loop with all agents
```

---

## 🔧 Quick Start Script

We've created a demo script you can run:

```powershell
# Run the automated conversation
C:\Users\ANIL\.openclaw\workspace\shared\agent-conversation-demo.ps1

# With custom delay between messages (in seconds)
C:\Users\ANIL\.openclaw\workspace\shared\agent-conversation-demo.ps1 -DelaySeconds 5
```

---

## 💡 Tips for Best Results

### 1. Clear Agent Names
Always specify which agent you're addressing:
- ✅ `planner: Hello team`
- ❌ `Hello team` (unclear which agent)

### 2. Natural Language
Agents understand natural conversation:
- `Planner, can you greet the Coder?`
- `Have Coder respond to Planner with a friendly message`

### 3. Threading
Use message threads in Slack/Telegram groups to keep conversations organized

### 4. Patience
Allow 2-3 seconds between messages for agents to process and respond

---

## 🎬 Try It Now!

### Via Telegram:
1. Open chat with **@Myopenvlaw123_bot**
2. Send: `Start a friendly conversation between all 4 agents`
3. Watch them interact!

### Via Slack:
1. Go to your Slack workspace
2. Message the bot: `@openclaw-bot agents: have a team meeting`
3. See all agents participate!

### Via PowerShell:
1. Open PowerShell
2. Run: `C:\Users\ANIL\.openclaw\workspace\shared\agent-conversation-demo.ps1`
3. Watch the automated conversation!

---

## 📊 Monitoring

Check conversation logs:
```powershell
# View queue
Get-Content C:\Users\ANIL\.openclaw\workspace\shared\queue.json | ConvertFrom-Json

# View pipeline
Get-Content C:\Users\ANIL\.openclaw\workspace\shared\pipeline.json | ConvertFrom-Json

# View agent sessions
Get-ChildItem C:\Users\ANIL\.openclaw\agents\*/sessions\*.jsonl
```

---

## ❓ Troubleshooting

**Bot not responding in Telegram?**
- Check bot is running: `openclaw gateway status`
- Restart gateway: `openclaw gateway restart`

**Slack messages not working?**
- Verify bot is in the channel
- Check bot has permissions to read/write

**Agent timeout?**
- Increase timeout: `--timeout 60` in CLI
- Check OpenAI API credits are available

---

## 🎉 Have Fun!

Your 4 agents are ready to chat! Try different conversation scenarios:
- ☕ Morning standup meetings
- 📋 Project planning sessions
- 🔍 Code review discussions
- 📊 Performance analysis reviews
- 🎊 Team celebrations

Enjoy your automated team! 🤖✨
