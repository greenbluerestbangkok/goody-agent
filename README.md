# Goody Agent 🤖

> AI Assistant พร้อมใช้ ขับเคลื่อนด้วย Big-Pickle | Powered by OpenCode

[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](https://opensource.org/licenses/MIT)
[![OpenCode](https://img.shields.io/badge/OpenCode-Big--Pickle-blue)]()

---

## 🇹🇭 ภาษาไทย

### 🚀 เริ่มต้นใช้งาน (OpenCode CLI)

```bash
# 1. ติดตั้ง OpenCode CLI
npm install -g opencode-cli

# 2. Clone setup files
git clone https://github.com/nattagid/Opencode-Telegram-Big-Pickle.git ~/.goody-agent

# 3. Copy config ไปยัง OpenCode
cp ~/.goody-agent/CLAUDE.md ~/.claude/CLAUDE.md
cp -r ~/.goody-agent/config/skills/* ~/.claude/skills/
cp -r ~/.goody-agent/knowledge ~/.claude/

# 4. เริ่มใช้งาน
opencode "ช่วยเขียน Python"
```

### 📦 มีอะไรบ้าง

| ส่วน | คำอธิบาย |
|------|----------|
| `CLAUDE.md` | รัฐธรรมนูญ AI (Personality, Rules) |
| `skills/` | 50+ skills พร้อมใช้ |
| `knowledge/` | Knowledge base + workflows |
| `scripts/` | Automation scripts |

---

## 🇬🇧 English

### 🚀 Quick Start (OpenCode CLI)

```bash
# 1. Install OpenCode CLI
npm install -g opencode-cli

# 2. Clone setup files
git clone https://github.com/nattagid/Opencode-Telegram-Big-Pickle.git ~/.goody-agent

# 3. Copy config to OpenCode
cp ~/.goody-agent/CLAUDE.md ~/.claude/CLAUDE.md
cp -r ~/.goody-agent/config/skills/* ~/.claude/skills/
cp -r ~/.goody-agent/knowledge ~/.claude/

# 4. Start using
opencode "help me write Python"
```

### 📦 What's Included

| Component | Description |
|-----------|-------------|
| `CLAUDE.md` | AI Constitution (Personality, Rules) |
| `skills/` | 50+ ready-to-use skills |
| `knowledge/` | Knowledge base + workflows |
| `scripts/` | Automation scripts |

---

## 🎯 Features | ฟีเจอร์

- ✅ **Big-Pickle Model** — AI ขับเคลื่อนด้วย OpenCode
- ✅ **ไม่ต้องมี API Key** — ใช้งานได้เลยหลังติดตั้ง
- ✅ **Bilingual** — ภาษาไทย + English
- ✅ **50+ Skills** — Office, creative, dev, AI
- ✅ **Memory System** — จำและเรียนรู้ได้
- ✅ **Automation** — Scripts, workflows

---

## 📁 Project Structure

```
Opencode-Telegram-Big-Pickle/
├── CLAUDE.md                     # AI Constitution (Personality)
├── README.md                     # This file
├── config/
│   └── skills/                   # 50+ skills
│       ├── docx/ pdf/ pptx/ xlsx/
│       ├── ship/ parallel/ self-improve/
│       └── ...
├── scripts/                      # Automation scripts
│   ├── daily-standup.sh
│   └── auto-learn.sh
├── knowledge/                    # Knowledge base
│   ├── SKILL_INDEX.md
│   ├── workflows/
│   └── patterns/
└── docs/                         # Documentation
```

---

## 🔧 Setup Details | รายละเอียดการตั้งค่า

### OpenCode CLI Installation

**macOS/Linux:**
```bash
npm install -g opencode-cli
```

**Windows:**
```bash
npm install -g opencode-cli
```

### Clone & Setup

```bash
# Clone repo
git clone https://github.com/nattagid/Opencode-Telegram-Big-Pickle.git ~/.goody-agent

# Copy AI Constitution
cp ~/.goody-agent/CLAUDE.md ~/.claude/CLAUDE.md

# Copy Skills
mkdir -p ~/.claude/skills
cp -r ~/.goody-agent/config/skills/* ~/.claude/skills/

# Copy Knowledge Base
cp -r ~/.goody-agent/knowledge ~/.claude/
```

### Usage | วิธีใช้งาน

```bash
# ถาม AI ทั่วไป
opencode "เขียนโค้ด Python ส่ง email"

# สร้างโปรเจค
opencode "สร้าง Next.js app"

# ใช้ skill
opencode "/ship commit message"

# ดู skills ทั้งหมด
opencode "/learn"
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

## 📚 Documentation | เอกสาร

| Doc | Description |
|-----|-------------|
| [CLAUDE.md](CLAUDE.md) | AI Constitution — Personality & Rules |
| [SKILLS.md](docs/SKILLS.md) | All skills reference |
| [KNOWLEDGE](knowledge/) | Knowledge base |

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
- [OpenCode](https://opencode.ai) — Big-Pickle Model
- [Anthropic](https://claude.ai) — Claude

---

## 📄 License

MIT License — Use it, modify it, build on it!

---

**⭐ Star this repo if it's useful! | ถ้าชอบ กด Star ให้หน่อยนะ!**
