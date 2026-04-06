# Telegram Bot Setup

## Prerequisites

1. Telegram Bot Token from [@BotFather](https://t.me/BotFather)
2. Node.js 18+
3. ngrok (for local development)

## Quick Setup

### 1. Get Bot Token

1. Open Telegram
2. Search for @BotFather
3. Send `/newbot`
4. Follow instructions
5. Copy your token

### 2. Configure

```bash
cd bots/telegram-bot
cp .env.example .env
```

Edit `.env`:
```bash
BOT_TOKEN=your_token_here
```

### 3. Install & Run

```bash
npm install
npm start
```

### 4. Expose Webhook (Production)

```bash
# Using ngrok
ngrok http 3000

# Set webhook
curl "https://api.telegram.org/bot<TOKEN>/setWebhook?url=https://your-domain.com/webhook"
```

## Bot Commands

| Command | Description |
|---------|-------------|
| `/start` | Start bot |
| `/help` | Show help |
| `/ai <message>` | Chat with AI |
| `/news` | Daily news |
| `/schedule` | View calendar |

## Features

### Multi-AI Support
- Claude (default)
- Gemini
- Qwen (backup)

### Capabilities
- Text chat
- Image processing
- File handling
- Voice messages
- Scheduled posts

## Troubleshooting

### Bot not responding?

1. Check token is correct
2. Verify webhook is set
3. Check logs for errors

### Webhook issues?

```bash
# Delete webhook
curl https://api.telegram.org/bot<TOKEN>/deleteWebhook

# Use polling instead
BOT_MODE=polling npm start
```

## Deployment

### Railway

```bash
# Connect GitHub repo
# Set environment variables
# Deploy
```

### Docker

```dockerfile
FROM node:18-alpine
WORKDIR /app
COPY package*.json ./
RUN npm ci --production
COPY . .
CMD ["npm", "start"]
```

### VPS

```bash
# Clone repo
git clone https://github.com/nattagid/Opencode-Telegram-Big-Pickle.git
cd Opencode-Telegram-Big-Pickle/bots/telegram-bot

# Install & run
npm install
pm2 start index.js --name gooddee-bot
```
