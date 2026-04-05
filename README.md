# GoodDee AI - Personal AI Assistant

> 🤖 Your personal AI assistant powered by Claude + Gemini + Qwen
> ตั้งค่าง่าย ใช้งานได้ทันที

## ✨ Features

- **Multi-AI Support** - Claude, Gemini, Qwen ผ่าน Telegram
- **61 Skills** - Office files, creative tools, dev workflows
- **Thai Constitution** - ภาษาไทย native support
- **Memory System** - จำข้อมูล ติดตาม session
- **Automation** - Schedule tasks, cron jobs, bots

## 🚀 Quick Start

### 1. Clone & Setup

```bash
git clone https://github.com/nattagid/gooddee-ai.git
cd gooddee-ai
```

### 2. Install Dependencies

```bash
# Core tools
npm install -g opencode

# Python packages
pip install pandas openpyxl reportlab pypdf pdfplumber playwright

# Install Playwright browsers
playwright install chromium
```

### 3. Configure

```bash
# Copy config template
cp config/settings.example.json config/settings.json

# Edit with your API keys:
# - TELEGRAM_BOT_TOKEN
# - ANTHROPIC_API_KEY
# - GEMINI_API_KEY
```

### 4. Install Skills

```bash
# For Claude Code
cp -r config/skills/* ~/.claude/skills/

# For OpenCode
cp -r config/skills/* ~/.config/opencode/skills/
```

### 5. Copy Constitution

```bash
cp CLAUDE.md ~/.claude/CLAUDE.md
```

## 📁 Project Structure

```
gooddee-ai/
├── CLAUDE.md              # AI Constitution (Thai)
├── README.md
├── config/
│   ├── settings.json      # Your API keys
│   └── skills/            # 61 skills
│       ├── docx/          # Word documents
│       ├── pdf/           # PDF processing
│       ├── pptx/          # PowerPoint
│       ├── xlsx/          # Excel
│       ├── mcp-builder/   # MCP servers
│       ├── frontend-design/
│       ├── algorithmic-art/
│       ├── gemini/        # Gemini integration
│       ├── telegram/      # Telegram bot
│       └── ...            # 50+ more
├── scripts/               # Automation scripts
└── bots/                 # Telegram bots
```

## 🎯 Available Skills

| Category | Skills |
|----------|--------|
| **Office** | docx, pdf, pptx, xlsx |
| **Creative** | canvas-design, algorithmic-art, frontend-design |
| **AI** | gemini, deep-research, oracle |
| **Dev** | mcp-builder, webapp-testing, git-advanced-workflows |
| **Productivity** | schedule, standup, retrospective |
| **Social** | oraclenet, telegram |

**Total: 61 skills**

## 🤖 Telegram Bots

### GoodDee Bot
```
ติดต่อ: @YourBot
Commands: /start, /help, /ai, /news
```

### Setup Bot:
```bash
cd bots/telegram-bot
npm install
cp .env.example .env
# Add your BOT_TOKEN
npm start
```

## ⚙️ Configuration

### Environment Variables

```bash
# .env
TELEGRAM_BOT_TOKEN=your_bot_token
ANTHROPIC_API_KEY=sk-ant-...
GEMINI_API_KEY=your_key
OPENAI_API_KEY=sk-...  # Optional
```

### Skills Settings

Edit `~/.claude/settings.json`:

```json
{
  "model": "claude-opus-4",
  "temperature": 0.7,
  "maxTokens": 8192
}
```

## 📚 Documentation

- [Skills Guide](docs/SKILLS.md)
- [Telegram Setup](docs/TELEGRAM.md)
- [API Keys](docs/API_KEYS.md)
- [Troubleshooting](docs/TROUBLESHOOTING.md)

## 🔧 Common Commands

```bash
# Daily standup
/standup

# Create presentation
/pptx

# Generate report
/docx

# Web testing
/webapp-testing

# Schedule check
/schedule
```

## 🙏 Credits

Built with ❤️ by [nattagid](https://github.com/nattagid)

Powered by:
- [Claude](https://claude.ai) - Anthropic
- [Gemini](https://gemini.google.com) - Google
- [OpenCode](https://opencode.ai) - CLI Framework

## 📄 License

MIT License - Free to use, modify, share

---

**Made with ❤️ for productivity**
