# GoodDee References

## 🔑 API Keys & Credentials

### Required
```bash
ANTHROPIC_API_KEY=sk-ant-...     # Claude
TELEGRAM_BOT_TOKEN=...           # Telegram
```

### Optional
```bash
GEMINI_API_KEY=...               # Gemini
OPENAI_API_KEY=sk-...           # GPT
GOOGLE_CALENDAR_ID=...           # Calendar
```

---

## 📁 Directory Structure

```
~/.claude/
├── CLAUDE.md              # Constitution
├── agents/               # Subagents
├── backups/              # Backups
├── bots/                 # Telegram bots
├── knowledge/            # Knowledge base
│   ├── workflows/
│   ├── patterns/
│   └── references/
├── logs/                 # Session logs
├── mcp-needs-auth-cache.json
├── projects/             # Project tracking
├── scripts/              # Automation scripts
├── session-learnings.log # Session learnings
├── settings.json         # AI settings
├── skills/               # 50 skills
└── todos/                # Todo tracking
```

---

## 🛠️ Tools & Commands

### Git
```bash
git status              # Check changes
git add . && git commit # Stage & commit
git push origin HEAD     # Push current branch
gh pr create            # Create PR
```

### NPM
```bash
npm install -g <package>  # Global install
npx <command>             # Run without install
```

### Python
```bash
pip install <package>     # Install package
python3 -m <module>       # Run module
```

---

## 🌐 Services

### Telegram
- BotFather: @BotFather
- GoodDee Bot: @gooddee_bot
- Claude Bot: @claude_qwen_bot

### GitHub
- nattagid/gooddee-ai
- nattagid/gooddee-config

### Cloudflare
- Workers & D1 databases
- KV storage

---

## 📊 Monitoring

### Cron Jobs
```bash
crontab -l                    # List cron jobs
0 8 * * * script.sh          # Daily at 8 AM
```

### LaunchAgents
```bash
~/Library/LaunchAgents/       # macOS auto-start
launchctl load/unload <plist>
```

---

## 🎯 Skill Locations

| Platform | Path |
|----------|------|
| Claude Code | `~/.claude/skills/` |
| OpenCode | `~/.config/opencode/skills/` |

### Update Skills
```bash
# For Claude Code
cp -r skills/* ~/.claude/skills/

# For OpenCode
cp -r skills/* ~/.config/opencode/skills/
```
