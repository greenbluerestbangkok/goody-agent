#!/bin/bash
# ============================================
# Goody Agent - OpenCode CLI Setup
# One-command setup for your AI assistant
# Powered by Big-Pickle
# ============================================

set -e

echo "🤖 Goody Agent - OpenCode CLI Setup"
echo "===================================="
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
    if [[ "$OSTYPE" == "darwin"* ]]; then
        brew install node
    else
        curl -fsSL https://deb.nodesource.com/setup_20.x | sudo -E bash -
        sudo apt install -y nodejs
    fi
fi

echo -e "${GREEN}✓ Prerequisites OK${NC}"
echo ""

# Step 2: Install OpenCode CLI
echo -e "${YELLOW}Step 2: Installing OpenCode CLI...${NC}"

npm install -g opencode-cli 2>/dev/null || npm install -g opencode@latest

echo -e "${GREEN}✓ OpenCode CLI installed${NC}"
echo ""

# Step 3: Clone repository
echo -e "${YELLOW}Step 3: Cloning Goody Agent files...${NC}"

GOODY_DIR="$HOME/.goody-agent"

if [ -d "$GOODY_DIR" ]; then
    echo "⚠️ Directory exists, updating..."
    cd "$GOODY_DIR" && git pull
else
    git clone https://github.com/nattagid/Opencode-Telegram-Big-Pickle.git "$GOODY_DIR"
fi

echo -e "${GREEN}✓ Cloned${NC}"
echo ""

# Step 4: Setup configuration
echo -e "${YELLOW}Step 4: Setting up configuration...${NC}"

# Create directories
mkdir -p ~/.claude/{skills,scripts,knowledge,logs,backups,projects}

# Copy AI Constitution
cp "$GOODY_DIR/CLAUDE.md" ~/.claude/CLAUDE.md
echo -e "${GREEN}✓ CLAUDE.md copied${NC}"

# Copy Skills
if [ -d "$GOODY_DIR/config/skills" ]; then
    cp -r "$GOODY_DIR/config/skills/"* ~/.claude/skills/ 2>/dev/null || true
    echo -e "${GREEN}✓ Skills copied${NC}"
fi

# Copy Knowledge Base
if [ -d "$GOODY_DIR/knowledge" ]; then
    cp -r "$GOODY_DIR/knowledge/"* ~/.claude/knowledge/ 2>/dev/null || true
    echo -e "${GREEN}✓ Knowledge base copied${NC}"
fi

# Copy Scripts
if [ -d "$GOODY_DIR/scripts" ]; then
    cp -r "$GOODY_DIR/scripts/"* ~/.claude/scripts/ 2>/dev/null || true
    chmod +x ~/.claude/scripts/*.sh 2>/dev/null || true
    echo -e "${GREEN}✓ Scripts copied${NC}"
fi

echo -e "${GREEN}✓ Configuration complete${NC}"
echo ""

# Completion
echo "=========================================="
echo -e "${GREEN}✅ Goody Agent Setup Complete!${NC}"
echo "=========================================="
echo ""
echo "🎉 พร้อมใช้งานแล้ว!"
echo ""
echo "วิธีใช้งาน:"
echo "  opencode \"ช่วยเขียนโค้ด Python\""
echo "  opencode \"/ship commit message\""
echo "  opencode \"ช่วยสร้างเว็บ Next.js\""
echo ""
echo "ดู skills ทั้งหมด:"
echo "  opencode \"/learn\""
echo ""
echo "📚 Documentation: https://github.com/nattagid/Opencode-Telegram-Big-Pickle"
