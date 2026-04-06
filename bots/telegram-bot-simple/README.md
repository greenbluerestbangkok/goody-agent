# GoodDee Telegram Bot - Simple Setup

## ⚡ Quick Start

```bash
# 1. Clone
git clone https://github.com/nattagid/Opencode-Telegram-Big-Pickle.git ~/Opencode-Telegram-Big-Pickle
cd ~/Opencode-Telegram-Big-Pickle/bots/telegram-bot-simple

# 2. Install
pip3 install -r requirements.txt

# 3. Configure
cp .env.example .env
# Edit .env with your BOT_TOKEN and API keys

# 4. Run
python3 gooddee_bot.py
```

## 🔑 Getting API Keys

### Telegram Bot Token
1. Open Telegram → Search @BotFather
2. Send `/newbot`
3. Follow instructions
4. Copy the token

### Claude API Key
1. Go to https://console.anthropic.com/
2. API Keys → Create Key
3. Copy the key

### Gemini API Key (Optional)
1. Go to https://makersuite.google.com/app/apikey
2. Create API Key
3. Copy the key

## 📁 Files

```
telegram-bot-simple/
├── gooddee_bot.py      # Main bot script
├── requirements.txt    # Python dependencies
├── .env.example      # Environment template
└── .env              # Your API keys (create this)
```

## 🚀 Run Options

### Direct
```bash
python3 gooddee_bot.py
```

### Background (Linux/macOS)
```bash
nohup python3 gooddee_bot.py > bot.log 2>&1 &
```

### Systemd (Linux)
```bash
sudo tee /etc/systemd/system/gooddee-bot.service << 'EOF'
[Unit]
Description=GoodDee Telegram Bot

[Service]
Type=simple
User=YOUR_USER
WorkingDirectory=/home/YOUR_USER/Opencode-Telegram-Big-Pickle/bots/telegram-bot-simple
ExecStart=/usr/bin/python3 gooddee_bot.py
Restart=always

[Install]
WantedBy=multi-user.target
EOF

sudo systemctl enable gooddee-bot
sudo systemctl start gooddee-bot
```

### PM2 (Node ecosystem)
```bash
npm install -g pm2
pm2 start gooddee_bot.py --name gooddee
pm2 save
pm2 startup
```

## 🎮 Bot Commands

| Command | Description |
|---------|-------------|
| `/start` | เริ่มต้น bot |
| `/help` | แสดง help |
| `/ai <message>` | ถาม AI (default: Claude) |
| `/claude <message>` | ถาม Claude |
| `/gemini <message>` | ถาม Gemini |

## 🔧 Troubleshooting

### Bot not responding?
```bash
# Check token
python3 -c "from dotenv import load_dotenv; import os; load_dotenv(os.path.expanduser('~/.claude/.env')); print(os.getenv('BOT_TOKEN'))"

# Check logs
tail -f bot.log
```

### API errors?
```bash
# Verify API keys work
curl -H "x-api-key: YOUR_KEY" https://api.anthropic.com/v1/messages \
  -H "anthropic-version: 2023-06-01" \
  -H "content-type: application/json" \
  -d '{"model":"claude-sonnet-4-20250514","max_tokens":10,"messages":[{"role":"user","content":"hi"}]}'
```

## 🌐 Deploy Online

### Railway
1. Connect GitHub repo
2. Set environment variables
3. Deploy!

### Render
1. Create Web Service
2. Connect repo
3. Set start command: `python3 bots/telegram-bot-simple/gooddee_bot.py`

### Fly.io
```bash
fly launch
fly secrets set TELEGRAM_BOT_TOKEN=xxx
fly secrets set ANTHROPIC_API_KEY=xxx
fly deploy
```

---

**Made with ❤️ by nattagid**
