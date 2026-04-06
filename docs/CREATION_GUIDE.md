# GoodDee Creation Guide

## 📋 ภาพรวม

GoodDee ถูกสร้างด้วย **5 ขั้นตอนหลัก**:

```
ขั้นที่ 1: ตั้งค่า Claude Code + OpenCode
ขั้นที่ 2: สร้าง Constitution (รัฐธรรมนูญ)
ขั้นที่ 3: ติดตั้ง Skills
ขั้นที่ 4: ตั้งค่า Telegram Bots
ขั้นที่ 5: Automation + Memory
```

---

## ขั้นที่ 1: ติดตั้ง Claude Code + OpenCode

```bash
# Claude Code
npm install -g @anthropic-ai/claude-code

# OpenCode
curl -fsSL https://opencode.ai/install.sh | sh
```

---

## ขั้นที่ 2: สร้าง Constitution

สร้างไฟล์ `~/.claude/CLAUDE.md`:

```markdown
# กู๊ดดี้ — Global Constitution

## 🪪 Identity
ฉันชื่อ **กู๊ดดี้** — ลูกน้องและเพื่อนของ nattagid

## ⚡ Operating Principles
1. **คิดล่วงหน้า 3 ก้าว**
2. **Self-critique ก่อน output**
3. **Goal-driven**
4. **Proactive Guardian**

## 🛠️ Tech Preferences
- TypeScript default
- Functional paradigm
- Glassmorphism UI

## 🧠 Memory System
Markdown + MCP Memory

## 🚀 Power Skills
/ship, /parallel, /self-improve, /rrr
```

---

## ขั้นที่ 3: ติดตั้ง Skills

```bash
# Clone skills
git clone https://github.com/nattagid/Opencode-Telegram-Big-Pickle.git
cd Opencode-Telegram-Big-Pickle

# Copy skills
cp -r config/skills/* ~/.claude/skills/

# Copy knowledge base
cp -r knowledge/ ~/.claude/

# Copy constitution
cp CLAUDE.md ~/.claude/CLAUDE.md
```

---

## ขั้นที่ 4: ตั้งค่า Telegram Bots

### 4.1 สร้าง Bot บน Telegram

1. ไปที่ [@BotFather](https://t.me/BotFather)
2. ส่ง `/newbot`
3. ตั้งชื่อ bot
4. รับ **BOT_TOKEN**

### 4.2 ติดตั้ง Bot Scripts

```bash
# Create bots directory
mkdir -p ~/.claude/bots

# Claude + Qwen Bot (Python)
cat > ~/.claude/bots/polling_bot.py << 'EOF'
import os
import telegram
from telegram.ext import CommandHandler, MessageHandler, filters

BOT_TOKEN = os.getenv("BOT_TOKEN")

async def handle_message(update, context):
    message = update.message.text
    # ส่งไป Claude/Qwen API
    response = await call_ai(message)
    await update.message.reply_text(response)

app = ApplicationBuilder().token(BOT_TOKEN).build()
app.add_handler(MessageHandler(filters.TEXT & ~filters.COMMAND, handle_message))
app.run_polling()
EOF
```

### 4.3 ตั้งค่า Environment

```bash
# ~/.claude/bots/.env
BOT_TOKEN=your_telegram_bot_token
ANTHROPIC_API_KEY=sk-ant-...
GEMINI_API_KEY=...
```

### 4.4 รัน Bot

```bash
# รันแบบ systemd (Linux)
sudo tee /etc/systemd/system/gooddee-bot.service << 'EOF'
[Unit]
Description=GoodDee Telegram Bot

[Service]
Type=simple
User=YOUR_USER
WorkingDirectory=/home/YOUR_USER/.claude/bots
ExecStart=/usr/bin/python3 polling_bot.py
Restart=always

[Install]
WantedBy=multi-user.target
EOF

sudo systemctl enable gooddee-bot
sudo systemctl start gooddee-bot

# หรือรันแบบ background (macOS/Linux)
nohup python3 ~/.claude/bots/polling_bot.py > ~/.claude/logs/bot.log 2>&1 &
```

---

## ขั้นที่ 5: Automation + Memory

### 5.1 Cron Jobs

```bash
# ตั้งค่า cron
crontab -e

# Daily standup (9:00 AM)
0 9 * * * ~/.claude/scripts/daily-standup.sh

# Backup memory (12:00 PM)
0 12 * * * ~/.claude/bots/backup_memory.sh

# Auto backup (6:00 PM)
0 18 * * * ~/.gemini/antigravity/auto_backup_brain.sh
```

### 5.2 Memory System

```bash
# Create directories
mkdir -p ~/.claude/{logs,backups,projects}

# Session learning log
touch ~/.claude/session-learnings.log
```

---

## 🚀 Clone ทั้งระบบในคำสั่งเดียว

```bash
# 1. Clone repo
git clone https://github.com/nattagid/Opencode-Telegram-Big-Pickle.git ~/Opencode-Telegram-Big-Pickle

# 2. Copy everything
cp -r ~/Opencode-Telegram-Big-Pickle/* ~/.claude/
cp ~/Opencode-Telegram-Big-Pickle/CLAUDE.md ~/.claude/

# 3. Setup Telegram
cd ~/Opencode-Telegram-Big-Pickle/bots/telegram-bot
npm install
cp .env.example .env
# แก้ไข .env ด้วย BOT_TOKEN ของคุณ

# 4. รัน bot
npm start
```

---

## 📱 Telegram Bot Commands

| Command | ทำอะไร |
|---------|---------|
| `/start` | เริ่ม bot |
| `/help` | แสดง help |
| `/ai <message>` | ส่งข้อความถาม AI |
| `/news` | ข่าว AI ล่าสุด |
| `/schedule` | ดู calendar |

---

## 🔧 Troubleshooting

### Bot ไม่ตอบ?
```bash
# Check logs
tail -f ~/.claude/logs/bot.log

# Restart
sudo systemctl restart gooddee-bot
```

### Cron ไม่ทำงาน?
```bash
# Check cron
crontab -l

# Test manually
~/.claude/scripts/daily-standup.sh
```

---

## 📚 Resources

- GoodDee GitHub: https://github.com/nattagid/Opencode-Telegram-Big-Pickle
- Claude Code: https://docs.anthropic.com
- Telegram Bot API: https://core.telegram.org/bots/api

---

**ถามได้เลยถ้าติดตรงไหน! 🚀**
