# Automated Agent Workflow - Quick Reference

## 🎯 One-Command Project Execution

### Contact Form Project (Already Complete)
```powershell
.\workspace\shared\auto-contact-form-project.ps1
```

This single command automatically:
1. 🎯 Coordinator assigns task to Planner
2. ☀️ Planner creates plan and sends to Coder
3. 🎨 Coder builds the form and sends to Analyst
4. 📊 Analyst analyzes performance and sends to Reviewer
5. 🔍 Reviewer completes quality check

**Output**: Fully functional contact form with validation in `workspace/shared/projects/contact-form/`

---

## 📋 How to Create Your Own Automated Workflow

### Template Structure
```powershell
$workflow = @(
    @{
        Step = "Description"
        From = "coordinator"  # or planner, coder, analyst, reviewer
        To = "planner"        # target agent
        Message = "Task details here"
        Delay = 4             # seconds to wait
    }
)
```

### Example: Todo List App Workflow
```powershell
$workflow = @(
    @{
        Step = "1. Coordinator to Planner"
        From = "coordinator"
        To = "planner"
        Message = "Create plan for a todo list app with add/edit/delete tasks"
        Delay = 4
    },
    @{
        Step = "2. Planner to Coder"
        From = "planner"
        To = "coder"
        Message = "Build todo list app per plan with localStorage"
        Delay = 4
    },
    @{
        Step = "3. Coder to Analyst"
        From = "coder"
        To = "analyst"
        Message = "Analyze todo app performance and bundle size"
        Delay = 4
    },
    @{
        Step = "4. Analyst to Reviewer"
        From = "analyst"
        To = "reviewer"
        Message = "Review todo app code quality and best practices"
        Delay = 0
    }
)
```

---

## 🚀 Available Workflows

### 1. Contact Form (Complete)
**Script**: `.\workspace\shared\auto-contact-form-project.ps1`  
**Output**: HTML/CSS/JS contact form  
**Fields**: Name, Phone, Message

### 2. Custom Project Template
**Create your own**: Copy `auto-contact-form-project.ps1` and modify the workflow array

---

## 💡 Tips for Automated Workflows

### Agent Assignments
- **Coordinator** → Start projects, orchestrate team
- **Planner** → Requirements, architecture, specifications
- **Coder** → Implementation, build features
- **Analyst** → Performance metrics, optimization
- **Reviewer** → Quality assurance, best practices

### Delay Times
- **Planning**: 3-5 seconds (thinking time)
- **Coding**: 4-6 seconds (implementation time)
- **Analysis**: 3-4 seconds (metrics review)
- **Review**: 3-5 seconds (quality check)
- **Last step**: 0 seconds (no need to wait)

### Message Quality
✅ **Good**: "Build a responsive navbar with logo, menu items, and mobile hamburger"  
❌ **Bad**: "Make a navbar"

✅ **Good**: "Analyze bundle size, load time, and interaction performance"  
❌ **Bad**: "Check performance"

---

## 📁 Project Structure

All automated projects output to:
```
workspace/shared/projects/
├── contact-form/          (✅ Complete)
│   ├── index.html
│   ├── contact-form-styles.css
│   ├── contact-form-script.js
│   └── README.md
├── your-next-project/
│   └── ...
```

---

## 🔄 Workflow Patterns

### Standard Web Component
```
Coordinator → Planner → Coder → Analyst → Reviewer
```

### Iteration Workflow
```
Coordinator → Planner → Coder → Reviewer → Coder (fixes) → Reviewer → Analyst
```

### Research & Build
```
Coordinator → Analyst (research) → Planner → Coder → Reviewer
```

---

## 🎨 Example Projects You Can Build

1. **Todo List App**
   - Add/edit/delete tasks
   - Mark as complete
   - localStorage persistence

2. **Weather Dashboard**
   - API integration
   - 5-day forecast
   - Location search

3. **Calculator**
   - Basic operations
   - Clear/backspace
   - Keyboard support

4. **Login Form**
   - Username/password
   - Validation
   - "Remember me" checkbox

5. **Navigation Bar**
   - Logo + menu items
   - Mobile hamburger menu
   - Smooth scroll

6. **Image Gallery**
   - Grid layout
   - Lightbox modal
   - Lazy loading

7. **Pricing Table**
   - 3 tiers (Basic/Pro/Enterprise)
   - Feature comparison
   - Call-to-action buttons

8. **FAQ Accordion**
   - Expandable sections
   - Smooth animations
   - Keyboard accessible

---

## 📊 Viewing Results

### Open in Browser
```powershell
cd workspace\shared\projects\contact-form
start index.html
```

### Check Project Files
```powershell
Get-ChildItem workspace\shared\projects\contact-form
```

### Read Documentation
```powershell
Get-Content workspace\shared\projects\contact-form\README.md
```

---

## 🛠️ Troubleshooting

### Workflow Doesn't Start
```powershell
# Check script exists
Test-Path .\workspace\shared\auto-contact-form-project.ps1

# Check agent-chat-router exists
Test-Path .\workspace\shared\agent-chat-router.ps1
```

### Agents Not Responding
```powershell
# Test individual agent
openclaw agent --agent planner --message "Hello" --local
```

### Gateway Not Running
```powershell
# Start gateway
openclaw gateway --local
```

---

## 📚 Learn More

- **Coordinator Guide**: `.\workspace\shared\COORDINATOR-GUIDE.md`
- **Agent Chat Usage**: `.\workspace\shared\AGENT-CHAT-USAGE.md`
- **Team Demo**: `.\workspace\shared\coordinator-project-demo.ps1`

---

**Your 5-Agent Team**: 🎯 Coordinator | ☀️ Planner | 🎨 Coder | 📊 Analyst | 🔍 Reviewer

**One command. Full project. Automatic collaboration.** ✨
