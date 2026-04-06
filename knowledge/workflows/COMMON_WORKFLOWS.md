# GoodDee Workflows

## 🚀 Daily Workflow

### Morning (9:00 AM)
```bash
/standup              # Check pending tasks
/schedule --today     # View today's calendar
/recap               # See where we left off
```

### During Work
```bash
/project learn <url>  # Learn new repo
/mcp-builder          # Build MCP when needed
/webapp-testing       # Test web apps

# When done with tasks:
/self-improve         # Save lessons learned
```

### End of Session
```bash
/retrospective        # Wrap up and summarize
/forward             # Handoff to next session
```

---

## 📂 Project Workflow

### 1. Clone & Study
```
/project learn <repo_url>
    ↓
/learn <repo_name>      # Explore codebase
    ↓
/recap                  # Document findings
```

### 2. Develop
```
/ship                   # Create feature branch
    ↓
[Do work]
    ↓
/ship                   # Commit & PR
```

### 3. Parallel Work
```
/worktree new <feature>
    ↓
[Work on main in parallel]
    ↓
/merged                 # Cleanup after merge
```

---

## 🎨 Creative Workflow

### Office Files Pipeline
```
/docx "report title"
    ↓
/xlsx "data analysis"
    ↓
/pptx "presentation"
    ↓
/pdf [if needed]
```

### Design Pipeline
```
/frontend-design       # UI/UX first
    ↓
/canvas-design         # Visual art
    ↓
/algorithmic-art       # Generative elements
```

---

## 🤖 AI Research Workflow

### Deep Research
```
/deep-research "topic"
    ↓
/notebooklm create notebook
    ↓
/notebooklm add sources
    ↓
/notebooklm generate podcast
```

### Oracle Workflow
```
/oracle check          # Current profile
    ↓
/oracle switch <name>  # If needed
    ↓
/awaken               # If new Oracle
```

---

## 🧪 Testing Workflow

### Web Testing
```
/webapp-testing
    ↓
[Write Playwright script]
    ↓
[Run and verify]
```

### Code Quality
```
/code-review-excellence
    ↓
/refactor [if needed]
    ↓
/ship
```

---

## 🔄 Update Workflows

### Skill Update
```
/skill-creator edit <skill>
    ↓
[Modify and test]
    ↓
/self-improve
```

### Oracle Sync
```
/oracle-soul-sync-update
    ↓
/oracle-family-scan
```

---

## 📊 Monitoring

### Error Watch
```bash
bash ~/.claude/scripts/watch-errors.sh <project>
```

### Project Scan
```bash
bash ~/.claude/scripts/scan-projects.sh
```
