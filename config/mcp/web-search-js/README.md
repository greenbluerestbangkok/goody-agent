# Web Search MCP Server (JS Version)

> Real-time web search for OpenCode - JavaScript version

---

## Quick Start

```bash
# 1. Install dependencies
cd config/mcp/web-search-js
npm install

# 2. Run server
npm start

# 3. Or use npx directly
npx -y @exa/mcp-server
```

---

## For OpenCode Configuration

Add to your config:

```json
{
  "mcpServers": {
    "web-search": {
      "command": "node",
      "args": ["/absolute/path/to/server.js"]
    }
  }
}
```

---

## Requirements

- Node.js 18+
- npm

---

**Files:**
- `server.js` - Main MCP server
- `package.json` - Dependencies
- `README.md` - This file
