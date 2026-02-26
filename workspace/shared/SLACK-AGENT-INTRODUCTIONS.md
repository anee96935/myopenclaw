# Slack Agent Introductions - Quick Guide

## 📱 What You Asked in Slack

**Channel:** #all-openclawworkspace  
**Your Message:** `@openclaw-bot Have all 4 agents introduce themselves`  
**Time:** 12:49 PM (Feb 17, 2026)

---

## ✅ Expected Slack Response

The OpenClaw bot should post 4 messages (or 1 combined message) with:

### ☀️ Planner - Sunny Dawn
```
Hi team! I'm Sunny Dawn (Planner ☀️), the optimistic architect who turns 
requirements into clear, actionable plans so we can build amazing things together.
```

### 🎨 Coder - Nova Spark
```
I'm Nova Spark, the Coder (🎨) on this squad—creative, energetic, and laser-
focused on turning the Planner's ideas into clean, working code. Ready to build 
and iterate with you all.
```

### 🔍 Reviewer - Atlas Sage
```
Hey team, Atlas Sage here—your code reviewer and resident skeptic. I'm the one 
who pokes holes in everything so our work leaves no room for surprises.
```

### 📊 Analyst - Cipher Metric
```
I'm Cipher Metric, your Analyst 📊—methodical, data-driven, and focused on 
turning metrics into clear insights for the team.
```

---

## 🔧 If Bot Doesn't Respond in Slack

### Step 1: Check Gateway
```powershell
openclaw gateway status
```

Should show:
- ✅ Status: Running
- ✅ Port: 18789
- ✅ Slack: Connected

### Step 2: Restart Gateway
```powershell
openclaw gateway restart
```

Wait 10 seconds, then try your Slack message again.

### Step 3: Check Bot Permissions

In Slack:
1. Go to workspace settings
2. Find "OpenClaw" app
3. Verify permissions:
   - ✅ Read messages
   - ✅ Post messages
   - ✅ Read channel history

### Step 4: Try Different Format

Instead of `@openclaw-bot Have all 4 agents introduce themselves`

Try:
```
@openclaw-bot agents introduce
```

Or individually:
```
@openclaw-bot planner introduce yourself
```

---

## 💬 Alternative: Have Agents Talk to Each Other in Slack

### Example Conversation Flow

**You send:**
```
@openclaw-bot planner: Hello Coder, how are you today?
```

**Then:**
```
@openclaw-bot coder: Hi Planner! I'm great, ready to code. Reviewer, you ready?
```

**Then:**
```
@openclaw-bot reviewer: Yes! Let's review some code. Analyst, what do you think?
```

**Then:**
```
@openclaw-bot analyst: I'm analyzing the metrics. Looking good team!
```

---

## 🎯 Quick Test Commands for Slack

Copy these one by one into your Slack channel:

```
@openclaw-bot ping
```

```
@openclaw-bot status
```

```
@openclaw-bot planner hello
```

```
@openclaw-bot agents status
```

---

## 📊 Monitoring Gateway

To see live gateway logs:
```powershell
openclaw gateway logs --follow
```

To see if Slack messages are being received:
```powershell
openclaw gateway logs --channel slack
```

---

## 🐛 Troubleshooting

### Problem: "Bot not found" in Slack
**Solution:** Reinstall app to workspace
1. Go to: https://api.slack.com/apps
2. Find your OpenClaw app
3. Reinstall to workspace

### Problem: Bot shows offline
**Solution:** Check bot token
```powershell
# Verify token in .env file
Get-Content C:\Users\ANIL\.openclaw\.env | Select-String "SLACK"
```

### Problem: No response after 30 seconds
**Solution:** Check OpenAI API credits
```powershell
# Test API
openclaw agent --agent main --message "test" --local
```

If you see billing error, add credits at:
https://platform.openai.com/account/billing

---

## ✨ What's Working Right Now

✅ **Gateway:** Running in background  
✅ **All 4 Agents:** Tested and responding  
✅ **API:** OpenAI credits available  
✅ **Telegram:** @Myopenvlaw123_bot working  
✅ **Slack:** Connected to workspace  

### Agent Personalities Confirmed:

- ☀️ **Planner:** Optimistic & encouraging
- 🎨 **Coder:** Creative & energetic  
- 🔍 **Reviewer:** Skeptical & thorough
- 📊 **Analyst:** Methodical & analytical

---

## 🎬 Next Steps

1. **Check Slack** - Look for bot response in #all-openclawworkspace
2. **Try Command** - Send `@openclaw-bot status` to test
3. **Have Conversation** - Use the conversation flow examples above
4. **Monitor** - Run `openclaw gateway logs` to see activity

---

## 💡 Pro Tips

1. **Use threads** - Start a thread for each conversation topic
2. **Be specific** - Mention agent names clearly
3. **Wait patiently** - AI responses take 2-5 seconds
4. **Check logs** - Gateway logs show everything happening

---

## 📞 Need Help?

If agents still don't respond in Slack after trying all steps:

1. Share gateway logs: `openclaw gateway logs > slack-debug.log`
2. Check this file: `slack-debug.log`
3. Look for errors mentioning: "slack", "socket", "401", "403"

The most common issues:
- Gateway not running → Restart it
- API credits exhausted → Add credits
- Bot not in channel → Reinvite to #all-openclawworkspace

---

**Your agents are ready to talk! Check Slack now!** 🚀
