---
name: mcp-builder
description: สร้าง MCP (Model Context Protocol) servers ที่ทำให้ LLMs สามารถเชื่อมต่อกับ external services ผ่าน tools ใช้เมื่อต้องการสร้าง MCP server ใหม่, integrate external APIs, หรือขยายความสามารถของ AI
---

# MCP Server Development Guide

## Overview

MCP servers ทำให้ LLMs สามารถทำงานกับ external services ผ่าน well-designed tools

## Quick Start - TypeScript

```bash
mkdir my-mcp-server && cd my-mcp-server
npm init -y
npm install @modelcontextprotocol/sdk zod
```

## Basic Server Structure

```typescript
import { Server } from "@modelcontextprotocol/sdk/server/index.js";
import { StdioServerTransport } from "@modelcontextprotocol/sdk/server/stdio.js";
import { CallToolRequestSchema, ListToolsRequestSchema } from "@modelcontextprotocol/sdk/types.js";
import { z } from "zod";

const server = new Server(
  { name: "my-mcp-server", version: "1.0.0" },
  { capabilities: { tools: {} } }
);

// Define tools
server.setRequestHandler(ListToolsRequestSchema, async () => {
  return {
    tools: [
      {
        name: "my_tool",
        description: "Does something useful",
        inputSchema: {
          type: "object",
          properties: {
            param1: { type: "string", description: "First parameter" },
            param2: { type: "number", description: "Second parameter" }
          },
          required: ["param1"]
        }
      }
    ]
  };
});

server.setRequestHandler(CallToolRequestSchema, async (request) => {
  const { name, arguments: args } = request.params;
  
  if (name === "my_tool") {
    const { param1, param2 } = args as { param1: string; param2?: number };
    // Do something
    return {
      content: [{ type: "text", text: `Result: ${param1} ${param2}` }]
    };
  }
  
  throw new Error(`Unknown tool: ${name}`);
});

async function main() {
  const transport = new StdioServerTransport();
  await server.connect(transport);
  console.error("Server running on stdio");
}

main();
```

## Tool Schema Best Practices

```typescript
{
  name: "github_create_issue",
  description: "Create a new issue in GitHub repository. Use this when user wants to create a bug report, feature request, or task.",
  inputSchema: {
    type: "object",
    properties: {
      owner: { type: "string", description: "Repository owner (username or organization)" },
      repo: { type: "string", description: "Repository name" },
      title: { type: "string", description: "Issue title (max 256 characters)" },
      body: { type: "string", description: "Issue description (markdown supported)" },
      labels: { type: "array", items: { type: "string" }, description: "Labels to apply" },
      assignees: { type: "array", items: { type: "string" }, description: "Users to assign" }
    },
    required: ["owner", "repo", "title"]
  }
}
```

## Error Handling

```typescript
server.setRequestHandler(CallToolRequestSchema, async (request) => {
  try {
    // Your logic
    if (error) {
      return {
        content: [{ type: "text", text: `Error: ${error.message}` }],
        isError: true
      };
    }
    return { content: [{ type: "text", text: "Success" }] };
  } catch (error) {
    return {
      content: [{ 
        type: "text", 
        text: `Error: ${error instanceof Error ? error.message : 'Unknown error'}. Suggestions: [action to fix]` 
      }],
      isError: true
    };
  }
});
```

## Resources

```typescript
server.setRequestHandler(ListResourcesRequestSchema, async () => {
  return {
    resources: [{
      uri: "my://data",
      name: "My Data",
      description: "Some data",
      mimeType: "application/json"
    }]
  };
});
```

## Building and Testing

```bash
# Build
npm run build

# Test with MCP Inspector
npx @modelcontextprotocol/inspector
```

## Quick Reference

| Component | Purpose |
|-----------|---------|
| Server | Main entry point |
| Transport | Communication (stdio/HTTP) |
| Tools | Actions LLM can call |
| Resources | Data LLM can read |
| Prompts | Templated prompts |

## Best Practices

1. **Tool Naming**: Use `prefix_action` format (e.g., `github_create_issue`)
2. **Descriptions**: Clear, concise, actionable error messages
3. **Schema**: Zod validation, required fields marked
4. **Error Handling**: Specific errors with suggestions
5. **Pagination**: Support pagination for lists

## Dependencies

```bash
npm install @modelcontextprotocol/sdk zod
```
