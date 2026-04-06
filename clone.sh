#!/bin/bash
# ============================================
# GoodDee Clone Script
# One-command setup for your AI assistant
# ============================================

set -e

echo "🤖 GoodDee Clone Setup"
echo "========================"
echo ""

# Colors
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m'

# Step 1: Check prerequisites
echo -e "${YELLOW}Step 1: Checking prerequisites...${NC}"

if ! command -v git &> /dev/null; then
    echo "❌ Git not found. Installing..."
    if [[ "$OSTYPE" == "darwin"* ]]; then
        xcode-select --install
    else
        sudo apt update && sudo apt install git
    fi
fi

if ! command -v node &> /dev/null; then
    echo "❌ Node.js not found. Installing..."
    curl -fsSL https://deb.nodesource.com/setup_20.x | sudo -E bash -
    sudo apt install -y nodejs
fi

if ! command -v python3 &> /dev/null; then
    echo "❌ Python not found. Installing..."
    sudo apt install -y python3 python3-pip
fi

echo -e "${GREEN}✓ Prerequisites OK${NC}"
echo ""

# Step 2: Clone repository
echo -e "${YELLOW}Step 2: Cloning GoodDee...${NC}"

if [ -d "~/Opencode-Telegram-Big-Pickle" ]; then
    echo "⚠️ Directory exists, updating..."
    cd ~/Opencode-Telegram-Big-Pickle && git pull
else
    git clone https://github.com/nattagid/Opencode-Telegram-Big-Pickle.git ~/Opencode-Telegram-Big-Pickle
fi

echo -e "${GREEN}✓ Cloned${NC}"
echo ""

# Step 3: Install dependencies
echo -e "${YELLOW}Step 3: Installing dependencies...${NC}"

cd ~/Opencode-Telegram-Big-Pickle

# Node packages
npm install 2>/dev/null || true

# Python packages
pip3 install requests python-dotenv --quiet

# Claude Code
echo -e "${YELLOW}Installing Claude Code...${NC}"
npm install -g @anthropic-ai/claude-code 2>/dev/null || true

echo -e "${GREEN}✓ Dependencies installed${NC}"
echo ""

# Step 4: Setup configuration
echo -e "${YELLOW}Step 4: Setting up configuration...${NC}"

# Create directories
mkdir -p ~/.claude/{skills,scripts,knowledge,logs,backups,projects}

# Copy files
cp -r skills/* ~/.claude/skills/ 2>/dev/null || true
cp -r scripts/* ~/.claude/scripts/ 2>/dev/null || true
cp -r knowledge/* ~/.claude/knowledge/ 2>/dev/null || true
cp CLAUDE.md ~/.claude/CLAUDE.md

# Create .env
if [ ! -f ~/.claude/.env ]; then
    cat > ~/.claude/.env << 'EOF'
# GoodDee Configuration
# ====================

# Required
ANTHROPIC_API_KEY=sk-ant-your-key-here

# Telegram (optional)
TELEGRAM_BOT_TOKEN=your-telegram-bot-token

# Gemini (optional)
GEMINI_API_KEY=your-gemini-key
EOF
    echo -e "${YELLOW}⚠️ Created ~/.claude/.env - Please edit with your API keys${NC}"
fi

echo -e "${GREEN}✓ Configuration complete${NC}"
echo ""

# Step 5: Telegram Bot Setup
echo -e "${YELLOW}Step 5: Telegram Bot Setup${NC}"
echo ""
echo "To setup Telegram bot:"
echo "1. Open Telegram and search @BotFather"
echo "2. Send /newbot"
echo "3. Follow instructions and get your BOT_TOKEN"
echo "4. Edit ~/.claude/bots/.env with your token"
echo ""

# Completion
echo "=========================================="
echo -e "${GREEN}✅ GoodDee Clone Complete!${NC}"
echo "=========================================="
echo ""
echo "Next steps:"
echo "1. Edit ~/.claude/.env with your API keys"
echo "2. Run: cd ~/Opencode-Telegram-Big-Pickle && npm start"
echo "3. Start chatting with your bot on Telegram!"
echo ""
echo "Documentation: https://github.com/nattagid/Opencode-Telegram-Big-Pickle"
