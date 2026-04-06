# Web Search MCP Configuration for OpenCode

# Add this to your OpenCode MCP config

# For OpenCode Desktop App:
# Settings > MCP > Add Server

# For OpenCode CLI:
# Add to your config file (~/.claude/config.json or opencode.json)

# ============================================
# Option 1: Python Server (Recommended)
# ============================================

{
  "mcpServers": {
    "web-search": {
      "command": "python3",
      "args": [
        "PATH/TO/web-search/server.py"
      ],
      "env": {}
    }
  }
}

# ============================================
# Option 2: Use Exa Search (Better Results)
# ============================================

# Sign up at https://exa.ai and get API key

{
  "mcpServers": {
    "exa-search": {
      "command": "npx",
      "args": [
        "-y",
        "@exa/mcp-server"
      ],
      "env": {
        "EXA_API_KEY": "your-exa-api-key"
      }
    }
  }
}

# ============================================
# Option 3: Use Tavily (Good for AI)
# ============================================

# Sign up at https://tavily.com and get API key

{
  "mcpServers": {
    "tavily-search": {
      "command": "npx",
      "args": [
        "-y",
        "@tavily/mcp-server"
      ],
      "env": {
        "TAVILY_API_KEY": "your-tavily-api-key"
      }
    }
  }
}

# ============================================
# Notes
# ============================================

# 1. Path should be absolute, not relative
# 2. Python server requires: pip install mcp requests
# 3. Restart OpenCode after adding config
# 4. Check MCP status with: opencode --mcp
