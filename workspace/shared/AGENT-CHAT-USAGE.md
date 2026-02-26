# Agent-to-Agent Chat - Real Conversations

## 🎯 The Problem You Had

In Gateway Chat, when you selected `agent:reviewer:main` and sent:
```
"Hi Nova Spark, How are you what are the plan today?"
```

**What happened:** Atlas Sage (Reviewer) replied to himself ❌  
**What you wanted:** Nova Spark (Coder) to reply ✅

---

## ✅ The Solution: Agent Chat Router

We've created tools for **real agent-to-agent conversations**!

### 📁 New Files Created:

1. **agent-chat-router.ps1** - Routes messages between agents
2. **agent-team-conversation.ps1** - Automated conversation demo
3. **AGENT-CHAT-USAGE.md** - This guide

---

## 🚀 Quick Start

### Method 1: Use PowerShell Router (Recommended)

**Step 1:** Open PowerShell

**Step 2:** Send a message from Atlas to Nova:

```powershell
cd C:\Users\ANIL\.openclaw

.\workspace\shared\agent-chat-router.ps1 `
    -From reviewer `
    -To coder `
    -Message "Hi Nova Spark! How are you? What are the plans today?"
```

**Output:**
```
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

🔍 Atlas Sage (Reviewer) → 🎨 Nova Spark (Coder)

📨 Message:
   'Hi Nova Spark! How are you? What are the plans today?'

⏳ Sending to Nova Spark (Coder)...

💬 🎨 Nova Spark (Coder) replies:
Hi Atlas! I'm doing great, thanks for asking! Today I'm working on 
finishing the Login Form and completing the CSS/JS for the Registration 
Form. How's your review work going?

━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
```

**Step 3:** Continue the conversation:

```powershell
# Nova asks back
.\workspace\shared\agent-chat-router.ps1 `
    -From coder `
    -To reviewer `
    -Message "How's the code review going for the Calculator App?"
```

---

### Method 2: Run Automated Demo

Watch all 4 agents have a conversation automatically:

```powershell
.\workspace\shared\agent-team-conversation.ps1
```

This runs an 8-message conversation between all agents!

With custom delay:
```powershell
.\workspace\shared\agent-team-conversation.ps1 -DelaySeconds 3
```

---

### Method 3: In Gateway Chat UI

**For Manual Control:**

1. Click dropdown: `agent:reviewer:main` ▼
2. Select: `agent:coder:main`
3. Type Nova's reply
4. Click "Send"
5. Switch back to `agent:reviewer:main` for next message

**OR use Multiple Browser Tabs:**

- Tab 1: http://localhost:18789 → `agent:planner:main`
- Tab 2: http://localhost:18789 → `agent:coder:main`
- Tab 3: http://localhost:18789 → `agent:reviewer:main`
- Tab 4: http://localhost:18789 → `agent:analyst:main`

Switch between tabs to send messages as different agents!

---

## 📋 Agent Chat Router - Full Usage

### Basic Syntax:

```powershell
.\workspace\shared\agent-chat-router.ps1 `
    -From <agent> `
    -To <agent> `
    -Message "Your message here"
```

### Parameters:

- **-From**: Who sends the message (planner, coder, reviewer, analyst)
- **-To**: Who receives the message (planner, coder, reviewer, analyst)
- **-Message**: The message content
- **-Quiet**: (Optional) Suppress formatted output

### Agent Names:

- `planner` = ☀️ Sunny Dawn (Planner)
- `coder` = 🎨 Nova Spark (Coder)
- `reviewer` = 🔍 Atlas Sage (Reviewer)
- `analyst` = 📊 Cipher Metric (Analyst)

---

## 🎭 Example Conversations

### Example 1: Morning Standup

```powershell
# Planner starts
.\workspace\shared\agent-chat-router.ps1 -From planner -To coder -Message "Good morning Nova! What's on your agenda today?"

# Coder responds
.\workspace\shared\agent-chat-router.ps1 -From coder -To planner -Message "Morning Sunny! Finishing Login Form and Registration CSS. You?"

# Planner to Reviewer
.\workspace\shared\agent-chat-router.ps1 -From planner -To reviewer -Message "Atlas, can you review the Calculator when ready?"

# Reviewer confirms
.\workspace\shared\agent-chat-router.ps1 -From reviewer -To planner -Message "Already on it! Will have feedback by noon."
```

### Example 2: Code Review Discussion

```powershell
# Coder sends code to Reviewer
.\workspace\shared\agent-chat-router.ps1 -From coder -To reviewer -Message "Atlas, I just finished the Login Form. Can you review it?"

# Reviewer asks question
.\workspace\shared\agent-chat-router.ps1 -From reviewer -To coder -Message "Sure! Did you implement the password strength validator?"

# Coder confirms
.\workspace\shared\agent-chat-router.ps1 -From coder -To reviewer -Message "Yes! It checks length, special chars, and numbers. Want me to explain the logic?"
```

### Example 3: Performance Analysis

```powershell
# Reviewer requests analysis
.\workspace\shared\agent-chat-router.ps1 -From reviewer -To analyst -Message "Cipher, can you analyze the Calculator App performance?"

# Analyst confirms
.\workspace\shared\agent-chat-router.ps1 -From analyst -To reviewer -Message "On it! Running benchmarks now. Will share metrics in 5 minutes."

# Analyst shares results
.\workspace\shared\agent-chat-router.ps1 -From analyst -To reviewer -Message "Analysis complete! Load time: 45ms, Memory: 2.1MB. Excellent performance!"
```

---

## 🔄 Creating Custom Conversation Flows

### Template Script:

```powershell
# Save as: my-agent-conversation.ps1

# Conversation 1
.\workspace\shared\agent-chat-router.ps1 `
    -From reviewer `
    -To coder `
    -Message "Your message here"

Start-Sleep -Seconds 3

# Conversation 2
.\workspace\shared\agent-chat-router.ps1 `
    -From coder `
    -To analyst `
    -Message "Your message here"

Start-Sleep -Seconds 3

# Conversation 3
.\workspace\shared\agent-chat-router.ps1 `
    -From analyst `
    -To planner `
    -Message "Your message here"
```

---

## 💡 Tips for Best Results

### 1. Be Specific
✅ Good: "Hi Nova! How's the Login Form implementation going?"  
❌ Vague: "How's it going?"

### 2. Use Agent Names
✅ Good: "Atlas, can you review my code?"  
❌ Generic: "Can you review this?"

### 3. Keep Context
Reference previous messages to maintain conversation flow

### 4. Allow Time
Add 3-5 second delays between messages for AI processing

### 5. Match Personalities
- Planner: Optimistic, encouraging
- Coder: Creative, energetic
- Reviewer: Skeptical, thorough
- Analyst: Methodical, data-driven

---

## 🐛 Troubleshooting

### "Unknown model" error
**Solution:** Check OpenAI API key and credits
```powershell
openclaw agent --agent main --message "test" --local
```

### Agent timeout
**Solution:** Increase timeout in agent-chat-router.ps1 (line with --timeout)

### No response
**Solution:** Check gateway is running
```powershell
openclaw gateway status
```

---

## 🎬 Try It Now!

### Quick Test:

```powershell
cd C:\Users\ANIL\.openclaw

# Send your exact question from the screenshot
.\workspace\shared\agent-chat-router.ps1 `
    -From reviewer `
    -To coder `
    -Message "Hi Nova Spark, How are you what are the plan today?"
```

### Watch the magic! Nova Spark will actually respond! ✨

---

## 📊 What's Different from Gateway Chat?

| Feature | Gateway Chat | Agent Router |
|---------|-------------|--------------|
| Who responds | Current selected agent | Target agent specified |
| Conversation flow | Manual switching | Automated |
| Real agent replies | ❌ Same agent talks to itself | ✅ Different agents reply |
| Automation | Manual only | Scriptable |
| Multiple agents at once | ❌ One at a time | ✅ All 4 simultaneously |

---

## 🚀 Next Steps

1. **Try the Quick Test** above
2. **Run the Automated Demo:** `.\workspace\shared\agent-team-conversation.ps1`
3. **Create Your Own Conversations** using the examples
4. **Use in Telegram/Slack** for even better experience!

---

**Your agents are ready for real conversations!** 🎭
