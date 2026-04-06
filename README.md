# Goody Agent 🤖

> AI Assistant พร้อมใช้ ขับเคลื่อนด้วย Big-Pickle | Powered by OpenCode

[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](https://opensource.org/licenses/MIT)
[![OpenCode](https://img.shields.io/badge/OpenCode-Big--Pickle-blue)]()

---

## 🇹🇭 ภาษาไทย

### 🚀 เริ่มต้นใช้งาน

```bash
# 1. ติดตั้ง OpenCode CLI
npm install -g opencode-cli

# 2. Clone setup files
git clone https://github.com/nattagid/Opencode-Telegram-Big-Pickle.git ~/.goody-agent

# 3. Copy config
cp ~/.goody-agent/CLAUDE.md ~/.claude/CLAUDE.md
cp -r ~/.goody-agent/config/skills/* ~/.claude/skills/
cp -r ~/.goody-agent/knowledge ~/.claude/

# 4. เริ่มใช้งาน
opencode "ช่วยเขียน Python"
```

---

## 🇬🇧 English

### 🚀 Quick Start

```bash
# 1. Install OpenCode CLI
npm install -g opencode-cli

# 2. Clone setup files
git clone https://github.com/nattagid/Opencode-Telegram-Big-Pickle.git ~/.goody-agent

# 3. Copy config
cp ~/.goody-agent/CLAUDE.md ~/.claude/CLAUDE.md
cp -r ~/.goody-agent/config/skills/* ~/.claude/skills/
cp -r ~/.goody-agent/knowledge ~/.claude/

# 4. Start using
opencode "help me write Python"
```

---

## 🎯 Features | ฟีเจอร์

- ✅ **Big-Pickle Model** — AI ขับเคลื่อนด้วย OpenCode
- ✅ **ไม่ต้องมี API Key** — ใช้งานได้เลย
- ✅ **Bilingual** — ภาษาไทย + English
- ✅ **50+ Skills** — Office, creative, dev, AI
- ✅ **Memory System** — จำและเรียนรู้ได้
- ✅ **Telegram Bot** — คุยผ่าน Telegram ได้

---

## 💬 ใช้งานผ่าน Telegram (Optional)

ถ้าอยากคุยกับ AI ผ่าน Telegram:

```bash
# Terminal 1: รัน OpenCode Server
opencode serve

# Terminal 2: รัน Telegram Bot
cd ~/.goody-agent/bots/opencode-telegram-bot
pip install -r requirements.txt
python3 opencode_telegram_bot.py
```

**ต้องมี:**
1. OpenCode CLI ติดตั้ง
2. Telegram Bot Token (จาก @BotFather)

📖 [ดูคู่มือ Telegram](bots/opencode-telegram-bot/README.md)

---

## 📁 Project Structure

```
Opencode-Telegram-Big-Pickle/
├── CLAUDE.md                     # AI Constitution
├── README.md                     # This file
├── config/
│   └── skills/                   # 50+ skills
│       ├── docx/ pdf/ pptx/ xlsx/
│       ├── ship/ parallel/ self-improve/
│       └── ...
├── bots/
│   └── opencode-telegram-bot/   # Telegram Bot
│       ├── opencode_telegram_bot.py
│       └── requirements.txt
├── scripts/                      # Automation scripts
├── knowledge/                    # Knowledge base
└── docs/                         # Documentation
```

---

## 🔧 Setup Details

### OpenCode CLI

```bash
# macOS/Linux/Windows
npm install -g opencode-cli
```

### Clone & Setup

```bash
# Clone
git clone https://github.com/nattagid/Opencode-Telegram-Big-Pickle.git ~/.goody-agent

# Copy config
cp ~/.goody-agent/CLAUDE.md ~/.claude/CLAUDE.md
cp -r ~/.goody-agent/config/skills/* ~/.claude/skills/
cp -r ~/.goody-agent/knowledge ~/.claude/
```

### Usage

```bash
# ถาม AI
opencode "เขียนโค้ด Python ส่ง email"

# สร้างโปรเจค
opencode "สร้าง Next.js app"

# ใช้ skill
opencode "/ship commit message"
```

---

## 🛠️ Skills | ทักษะพร้อมใช้

| Category | Skills |
|----------|--------|
| **Development** | ship, parallel, self-improve, mcp-builder, frontend-design |
| **Office** | docx, pdf, pptx, xlsx |
| **AI/Tech** | gemini, watch, deep-research |
| **Productivity** | standup, schedule, feel, recap |
| **Creative** | algorithmic-art, canvas-design |

---

## 📚 Documentation

| Doc | Description |
|-----|-------------|
| [CLAUDE.md](CLAUDE.md) | AI Constitution |
| [Telegram Bot](bots/opencode-telegram-bot/README.md) | Telegram setup guide |
| [SKILLS.md](docs/SKILLS.md) | All skills |
| [KNOWLEDGE](knowledge/) | Knowledge base |

---

## 🤝 Contributing

1. Fork repo
2. Create feature branch
3. Commit & push
4. Create PR

---

## 🙏 Credits

Built with ❤️ by [nattagid](https://github.com/nattagid)

Powered by:
- [OpenCode](https://opencode.ai) — Big-Pickle Model
- [Anthropic](https://claude.ai) — Claude

---

## 📄 License

MIT License

---

**⭐ Star this repo if it's useful!**
