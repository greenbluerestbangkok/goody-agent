# Web Search MCP Server

> Real-time web search capability for OpenCode AI Assistant

---

## 🇹🇭 ภาษาไทย

### สิ่งที่ทำได้

- **ค้นหาเว็บ** — ดึงข้อมูลล่าสุดจาก internet
- **ดึงเนื้อหา** — อ่านเนื้อหาจาก URL ที่ต้องการ
- **ไม่ต้องมี API Key** — ใช้ DuckDuckGo ฟรี

### วิธีติดตั้ง

**1. ติดตั้ง Python dependencies:**
```bash
pip install mcp requests
```

**2. ตั้งค่าใน OpenCode:**

เพิ่มใน `~/.claude/config.json`:
```json
{
  "mcpServers": {
    "web-search": {
      "command": "python3",
      "args": ["/path/to/web-search/server.py"]
    }
  }
}
```

**3. รัน OpenCode ใหม่**

---

## 🇬🇧 English

### Capabilities

- **Web Search** — Get real-time information from the internet
- **Content Fetch** — Extract content from any URL
- **No API Key Required** — Uses DuckDuckGo (free)

### Installation

**1. Install Python dependencies:**
```bash
pip install mcp requests
```

**2. Configure in OpenCode:**

Add to `~/.claude/config.json`:
```json
{
  "mcpServers": {
    "web-search": {
      "command": "python3",
      "args": ["/path/to/web-search/server.py"]
    }
  }
}
```

**3. Restart OpenCode**

---

## 🔧 Tools

### web_search

```json
{
  "query": "Thai AI startups 2026",
  "num_results": 5
}
```

Returns:
```json
{
  "query": "Thai AI startups 2026",
  "num_results": 3,
  "results": [
    {
      "title": "Article Title",
      "url": "https://...",
      "snippet": "..."
    }
  ]
}
```

### web_fetch

```json
{
  "url": "https://example.com/article",
  "query": "main points"
}
```

Returns:
```json
{
  "url": "https://example.com/article",
  "title": "Page Title",
  "content": "..."
}
```

---

## 📁 Files

```
web-search/
├── server.py      # MCP server
└── README.md      # This file
```

---

## ⚡ How it works

```
User asks a question
       ↓
OpenCode calls MCP tool
       ↓
web_search server queries DuckDuckGo
       ↓
Results returned to OpenCode
       ↓
OpenCode synthesizes answer
```

---

## 🚀 Benefits

| ก่อน | หลัง |
|-------|-------|
| ตอบจาก training | **ตอบจากข้อมูลล่าสุด** |
| อาจล้าสมัย | **อัปเดตทุกวัน** |
| ไม่มี sources | **มี links อ้างอิง** |

---

## 🔒 Privacy

- ไม่เก็บ logs
- ไม่ส่งข้อมูลส่วนตัว
- ใช้ DuckDuckGo (ไม่ track)

---

## 📝 Alternative: Use Exa Search

ถ้าต้องการ results ที่ดีกว่า ใช้ Exa API:

```json
{
  "mcpServers": {
    "exa-search": {
      "command": "npx",
      "args": ["-y", "@exa MCP server"]
    }
  }
}
```

ต้องมี EXA_API_KEY จาก exa.ai

---

**Version:** 1.0  
**Author:** Goody Agent  
**Last Updated:** 2026-04-06
