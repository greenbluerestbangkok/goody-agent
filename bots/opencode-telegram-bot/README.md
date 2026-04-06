# Goody Agent - Telegram Bot

> Telegram Bot ที่ใช้ OpenCode Server API — ไม่ต้องมี Claude API Key!

---

## 🇹🇭 ภาษาไทย

### สิ่งที่ต้องมี

1. **OpenCode CLI** ติดตั้งแล้ว
2. **Telegram Bot Token** จาก @BotFather

### วิธีตั้งค่า

**1. ติดตั้ง OpenCode และรัน Server:**

```bash
# ติดตั้ง OpenCode
npm install -g opencode-cli

# รัน OpenCode Server (Terminal 1)
opencode serve
```

**2. สร้าง Telegram Bot:**

```
1. เปิด Telegram → ค้นหา @BotFather
2. ส่ง /newbot
3. ตั้งชื่อ bot
4. ได้ BOT_TOKEN
```

**3. ตั้งค่า Bot:**

```bash
cd bots/opencode-telegram-bot

# Copy .env
cp .env.example .env
nano .env  # ใส่ TELEGRAM_BOT_TOKEN
```

**4. ติดตั้งและรัน Bot:**

```bash
# Terminal 2
pip install -r requirements.txt
python3 opencode_telegram_bot.py
```

---

## 🇬🇧 English

### Prerequisites

1. **OpenCode CLI** installed
2. **Telegram Bot Token** from @BotFather

### Setup

**1. Install OpenCode and run Server:**

```bash
# Install OpenCode
npm install -g opencode-cli

# Run OpenCode Server (Terminal 1)
opencode serve
```

**2. Create Telegram Bot:**

```
1. Open Telegram → Search @BotFather
2. Send /newbot
3. Name your bot
4. Get BOT_TOKEN
```

**3. Configure Bot:**

```bash
cd bots/opencode-telegram-bot

# Copy .env
cp .env.example .env
nano .env  # Add TELEGRAM_BOT_TOKEN
```

**4. Install and run Bot:**

```bash
# Terminal 2
pip install -r requirements.txt
python3 opencode_telegram_bot.py
```

---

## 🔧 Environment Variables

| Variable | Required | Default | Description |
|----------|----------|---------|-------------|
| `TELEGRAM_BOT_TOKEN` | ✅ | - | Telegram Bot Token |
| `OPENCODE_HOST` | ❌ | `127.0.0.1` | OpenCode Server host |
| `OPENCODE_PORT` | ❌ | `4096` | OpenCode Server port |
| `OPENCODE_PASSWORD` | ❌ | - | Server password (if set) |

---

## 📁 Files

```
opencode-telegram-bot/
├── opencode_telegram_bot.py   # Main bot script
├── requirements.txt           # Python dependencies
├── .env.example              # Environment template
└── README.md                 # This file
```

---

## 🚀 How it works

```
User → Telegram → Bot → OpenCode Server API → Big-Pickle → Response
```

---

## ⚠️ Important

- **OpenCode Server ต้องรันอยู่ตลอดเวลา**
- ถ้า server หยุด → bot จะแจ้ง error
- Bot ใช้ **Big-Pickle** ผ่าน OpenCode — ไม่ต้องมี Claude API Key!

---

## 🤖 Bot Commands

| Command | Description |
|---------|-------------|
| `/start` | เริ่มต้น |
| `/help` | วิธีใช้ |

---

## 📜 License

MIT License
