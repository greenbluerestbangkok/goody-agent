# Goody Agent 🤖

> ตั้งค่าง่าย ใช้งานได้ทันที | Easy Setup, Ready to Use | Clone & Go

[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](https://opensource.org/licenses/MIT)
[![Version](https://img.shields.io/badge/Version-1.0.0-blue)]()

---

## 🇹🇭 ภาษาไทย

### 🚀 เริ่มต้นใช้งาน (Clone & Run)

```bash
# 1. Clone repo
git clone https://github.com/nattagid/Opencode-Telegram-Big-Pickle.git ~/Opencode-Telegram-Big-Pickle

# 2. รัน setup script
chmod +x ~/Opencode-Telegram-Big-Pickle/clone.sh
~/Opencode-Telegram-Big-Pickle/clone.sh

# 3. ตั้งค่า API keys
nano ~/.claude/.env

# 4. รัน bot
cd ~/Opencode-Telegram-Big-Pickle/bots/telegram-bot-simple
python3 gooddee_bot.py
```

### 📦 มีอะไรบ้าง

| ส่วน | คำอธิบาย |
|------|----------|
| `CLAUDE.md` | รัฐธรรมนูญ AI |
| `skills/` | 50+ skills พร้อมใช้ |
| `knowledge/` | Knowledge base + workflows |
| `bots/` | Telegram bots |
| `docs/` | คู่มือฉบับเต็ม |

### 🔧 วิธีตั้งค่า

**1. Telegram Bot Token:**
```
1. เปิด Telegram → ค้นหา @BotFather
2. ส่ง /newbot
3. ตั้งชื่อ bot
4. รับ BOT_TOKEN
```

**2. Claude API Key:**
```
1. ไปที่ https://console.anthropic.com/
2. API Keys → Create Key
3. คัดลอก key
```

---

## 🇬🇧 English

### 🚀 Quick Start

```bash
# 1. Clone repo
git clone https://github.com/nattagid/Opencode-Telegram-Big-Pickle.git ~/Opencode-Telegram-Big-Pickle

# 2. Run setup script
chmod +x ~/Opencode-Telegram-Big-Pickle/clone.sh
~/Opencode-Telegram-Big-Pickle/clone.sh

# 3. Configure API keys
nano ~/.claude/.env

# 4. Run bot
cd ~/Opencode-Telegram-Big-Pickle/bots/telegram-bot-simple
python3 gooddee_bot.py
```

### 📦 What's Included

| Component | Description |
|-----------|-------------|
| `CLAUDE.md` | AI Constitution |
| `skills/` | 50+ ready-to-use skills |
| `knowledge/` | Knowledge base + workflows |
| `bots/` | Telegram bots |
| `docs/` | Full documentation |

### 🔧 Setup Guide

**1. Telegram Bot Token:**
```
1. Open Telegram → Search @BotFather
2. Send /newbot
3. Name your bot
4. Get BOT_TOKEN
```

**2. Claude API Key:**
```
1. Go to https://console.anthropic.com/
2. API Keys → Create Key
3. Copy the key
```

---

## 🎯 Features | ฟีเจอร์

- ✅ **Multi-AI** — Claude, Gemini, Qwen
- ✅ **Bilingual** — ภาษาไทย + English
- ✅ **50+ Skills** — Office, creative, dev, AI
- ✅ **Telegram Bot** — Chat via Telegram
- ✅ **Memory System** — Learns and remembers
- ✅ **Automation** — Cron jobs, scripts

---

## 📁 Project Structure

```
Opencode-Telegram-Big-Pickle/
├── clone.sh                      # 🚀 One-command setup
├── CLAUDE.md                     # AI Constitution (Bilingual)
├── README.md                     # This file
├── config/
│   └── skills/                   # 50+ skills
│       ├── docx/ pdf/ pptx/ xlsx/
│       ├── gemini/ qwen/
│       └── ...
├── bots/
│   └── telegram-bot-simple/      # Ready-to-run bot
│       ├── gooddee_bot.py
│       └── requirements.txt
├── scripts/                      # Automation
├── knowledge/                    # Knowledge base
└── docs/                         # Documentation
```

---

## 🎮 Bot Commands | คำสั่ง Bot

| Command | Description | คำอธิบาย |
|---------|-------------|----------|
| `/start` | Start bot | เริ่มต้น |
| `/help` | Show help | แสดง help |
| `/ai <message>` | Ask AI | ถาม AI |
| `/claude <message>` | Use Claude | ใช้ Claude |
| `/gemini <message>` | Use Gemini | ใช้ Gemini |

---

## 🛠️ Customization | การปรับแต่ง

### เปลี่ยน Personality | Change Personality
Edit `bots/telegram-bot-simple/gooddee_bot.py`:
```python
system = """You are [Your Name], ..."""
```

### เพิ่ม Skills | Add Skills
```bash
cp my-custom-skill/ ~/.claude/skills/
```

---

## 🌐 Deploy Online | Deploy ขึ้น Server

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

## 📚 Documentation | เอกสาร

| Doc | Description | คำอธิบาย |
|-----|-------------|----------|
| [CREATION_GUIDE.md](docs/CREATION_GUIDE.md) | Step-by-step guide | คู่มือสร้าง step-by-step |
| [SKILLS.md](docs/SKILLS.md) | All skills | Skills ทั้งหมด |
| [TELEGRAM.md](docs/TELEGRAM.md) | Telegram setup | วิธีตั้งค่า Telegram |

---

## 🤝 Contributing | การมีส่วนร่วม

1. Fork repo
2. Create feature branch
3. Commit & push
4. Create PR

---

## 🙏 Credits

Built with ❤️ by [nattagid](https://github.com/nattagid)

Powered by:
- [Claude](https://claude.ai) — Anthropic
- [Gemini](https://gemini.google.com) — Google
- [Telegram](https://telegram.org) — Bot Platform

---

## 📄 License

MIT License — Use it, modify it, build on it!

---

**⭐ Star this repo if it's useful! | ถ้าชอบ กด Star ให้หน่อยนะ!**
