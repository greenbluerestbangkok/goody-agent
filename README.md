# GoodDee AI 🤖

> ตั้งค่าง่าย ใช้งานได้ทันที | Clone & Go

[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](https://opensource.org/licenses/MIT)

## 🚀 Quick Start (Clone & Run)

```bash
# 1. Clone
git clone https://github.com/nattagid/gooddee-ai.git ~/gooddee-ai

# 2. Setup (auto-installs everything)
chmod +x ~/gooddee-ai/clone.sh
~/gooddee-ai/clone.sh

# 3. Configure API keys
nano ~/.claude/.env

# 4. Run bot
cd ~/gooddee-ai/bots/telegram-bot-simple
python3 gooddee_bot.py
```

**✨ คนอื่นก็สามารถโคลนแล้วใช้ได้เลย!**

---

## 📦 What's Included

| Component | Description |
|-----------|-------------|
| `CLAUDE.md` | รัฐธรรมนูญ AI (ภาษาไทย) |
| `skills/` | 50+ skills พร้อมใช้ |
| `knowledge/` | Knowledge base + workflows |
| `bots/` | Telegram bots (Python + scripts) |
| `scripts/` | Automation scripts |
| `docs/` | คู่มือฉบับเต็ม |

---

## 🎯 Features

- ✅ **Multi-AI** — Claude, Gemini, Qwen
- ✅ **Thai Language** — ภาษาไทย native
- ✅ **50+ Skills** — Office, creative, dev, AI
- ✅ **Telegram Bot** — คุยผ่าน Telegram ได้เลย
- ✅ **Memory System** — จำและเรียนรู้ได้
- ✅ **Automation** — Cron jobs, scripts

---

## 📁 Project Structure

```
gooddee-ai/
├── clone.sh                      # 🚀 One-command setup
├── CLAUDE.md                     # AI Constitution
├── README.md
├── config/
│   └── skills/                  # 50+ skills
│       ├── docx/
│       ├── pdf/
│       ├── gemini/
│       └── ...
├── bots/
│   └── telegram-bot-simple/      # Ready-to-run bot
│       ├── gooddee_bot.py
│       └── requirements.txt
├── scripts/                      # Automation
├── knowledge/                    # Knowledge base
│   ├── SKILL_INDEX.md
│   └── workflows/
└── docs/
    ├── CREATION_GUIDE.md
    └── SKILLS.md
```

---

## 🔧 Setup Guide

### 1. Telegram Bot Token

```
1. เปิด Telegram → ค้นหา @BotFather
2. ส่ง /newbot
3. ตั้งชื่อ bot
4. รับ BOT_TOKEN
```

### 2. Claude API Key

```
1. ไปที่ https://console.anthropic.com/
2. API Keys → Create Key
3. คัดลอก key
```

### 3. Run

```bash
cd ~/gooddee-ai/bots/telegram-bot-simple
cp .env.example .env
nano .env  # ใส่ API keys
python3 gooddee_bot.py
```

---

## 🎮 Bot Commands

| Command | Description |
|---------|-------------|
| `/start` | เริ่มต้น |
| `/help` | แสดง help |
| `/ai <ข้อความ>` | ถาม AI |
| `/claude <ข้อความ>` | ใช้ Claude |
| `/gemini <ข้อความ>` | ใช้ Gemini |

---

## 🛠️ Customization

### เปลี่ยน Personality
แก้ไข `bots/telegram-bot-simple/gooddee_bot.py`:
```python
system = """You are [Your Name], ..."""
```

### เพิ่ม Skills
```bash
cp my-custom-skill/ ~/.claude/skills/
```

### เปลี่ยน Bot Commands
แก้ไข `gooddee_bot.py` → `handle_command()`

---

## 🌐 Deploy Online

### Railway (Free tier)
```bash
# Fork → Connect GitHub → Set env vars → Deploy
```

### Render
```bash
# Create Web Service → Connect repo
# Start command: python3 bots/telegram-bot-simple/gooddee_bot.py
```

### VPS/Docker
```bash
docker build -t gooddee .
docker run -d --env-file .env gooddee
```

---

## 📚 Documentation

| Doc | Description |
|-----|-------------|
| [CREATION_GUIDE.md](docs/CREATION_GUIDE.md) | คู่มือสร้าง step-by-step |
| [SKILLS.md](docs/SKILLS.md) | Skills ทั้งหมด |
| [TELEGRAM.md](docs/TELEGRAM.md) | Telegram setup |
| [bots/telegram-bot-simple/README.md](bots/telegram-bot-simple/README.md) | Bot setup |

---

## 🤝 Contributing

1. Fork repo
2. สร้าง feature branch
3. Commit & push
4. สร้าง PR

---

## 🙏 Credits

Built with ❤️ by [nattagid](https://github.com/nattagid)

Powered by:
- [Claude](https://claude.ai) — Anthropic
- [Gemini](https://gemini.google.com) — Google
- [Telegram](https://telegram.org) — Bot Platform

---

## 📄 License

MIT License — ใช้ได้เลย แก้ไขได้ สร้างต่อได้!

---

**⭐ Star this repo if it's useful!**
