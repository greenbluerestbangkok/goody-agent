#!/usr/bin/env python3
"""
Web Search MCP Server
Provides real-time web search capability for AI assistants

Usage:
    npx @modelcontextprotocol/server-filesystem
    or
    python3 web_search_server.py
"""

import asyncio
import json
import sys
from typing import Any, Sequence
from mcp.server import Server
from mcp.types import Tool, TextContent
from mcp.server.stdio import stdio_server
import requests

server = Server("web-search")

WEB_SEARCH_TOOL = Tool(
    name="web_search",
    description="Search the web for current information. Use this when you need up-to-date data, news, or information that may not be in the training data.",
    inputSchema={
        "type": "object",
        "properties": {
            "query": {"type": "string", "description": "The search query"},
            "num_results": {
                "type": "number",
                "description": "Number of results to return (default: 5)",
                "default": 5,
            },
        },
        "required": ["query"],
    },
)

WEB_FETCH_TOOL = Tool(
    name="web_fetch",
    description="Fetch content from a specific URL. Use this to get detailed information from a webpage.",
    inputSchema={
        "type": "object",
        "properties": {
            "url": {"type": "string", "description": "The URL to fetch"},
            "query": {
                "type": "string",
                "description": "What information to extract from the page (optional)",
            },
        },
        "required": ["url"],
    },
)


def search_web(query: str, num_results: int = 5) -> str:
    """
    Search the web using DuckDuckGo HTML
    """
    try:
        headers = {
            "User-Agent": "Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36"
        }

        url = f"https://html.duckduckgo.com/html/?q={requests.utils.quote(query)}"
        response = requests.get(url, headers=headers, timeout=10)

        if response.status_code != 200:
            return json.dumps(
                {
                    "error": f"Search failed with status {response.status_code}",
                    "results": [],
                }
            )

        results = []
        lines = response.text.split("\n")

        for i, line in enumerate(lines):
            if '<a href="' in line and 'class="result__a"' in line:
                start = line.find('">') + 2
                end = line.find("</a>")
                if start > 1 and end > start:
                    title = line[start:end].strip()

                    # Get URL from same or nearby line
                    url_line = lines[i] if i < len(lines) else ""
                    if 'href="' not in url_line:
                        url_line = lines[i - 1] if i > 0 else ""

                    url_start = url_line.find('href="') + 6
                    url_end = url_line.find('"', url_start)
                    if url_start > 5 and url_end > url_start:
                        link = url_line[url_start:url_end]

                        # Get snippet from nearby line
                        snippet = ""
                        for j in range(max(0, i - 2), min(len(lines), i + 5)):
                            if (
                                '<a href="' not in lines[j]
                                and 'class="result__snippet"' in lines[j]
                            ):
                                snippet_start = lines[j].find(">") + 1
                                snippet_end = lines[j].find("<", snippet_start)
                                if snippet_start > 0 and snippet_end > snippet_start:
                                    snippet = lines[j][
                                        snippet_start:snippet_end
                                    ].strip()
                                    break

                        if title and link:
                            results.append(
                                {
                                    "title": title,
                                    "url": link,
                                    "snippet": snippet[:200] if snippet else "",
                                }
                            )

            if len(results) >= num_results:
                break

        return json.dumps(
            {"query": query, "num_results": len(results), "results": results},
            ensure_ascii=False,
            indent=2,
        )

    except Exception as e:
        return json.dumps({"error": str(e), "results": []})


def fetch_url(url: str, query: str = None) -> str:
    """
    Fetch content from a URL
    """
    try:
        headers = {
            "User-Agent": "Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36"
        }

        response = requests.get(url, headers=headers, timeout=15)

        if response.status_code != 200:
            return json.dumps(
                {
                    "error": f"Fetch failed with status {response.status_code}",
                    "content": "",
                }
            )

        # Simple text extraction
        content = response.text

        # Remove scripts and styles
        import re

        content = re.sub(r"<script[^>]*>.*?</script>", "", content, flags=re.DOTALL)
        content = re.sub(r"<style[^>]*>.*?</style>", "", content, flags=re.DOTALL)

        # Remove HTML tags
        content = re.sub(r"<[^>]+>", " ", content)

        # Clean whitespace
        content = re.sub(r"\s+", " ", content).strip()

        # Limit content
        if len(content) > 5000:
            content = content[:5000] + "..."

        return json.dumps(
            {
                "url": url,
                "title": extract_title(response.text),
                "content": content[:2000] if query else content[:500],
                "full_content_length": len(content),
            },
            ensure_ascii=False,
            indent=2,
        )

    except Exception as e:
        return json.dumps({"error": str(e), "content": ""})


def extract_title(html: str) -> str:
    """Extract title from HTML"""
    import re

    match = re.search(r"<title[^>]*>([^<]+)</title>", html, re.IGNORECASE)
    return match.group(1).strip() if match else ""


@server.list_tools()
async def list_tools() -> list[Tool]:
    return [WEB_SEARCH_TOOL, WEB_FETCH_TOOL]


@server.call_tool()
async def call_tool(name: str, arguments: dict[str, Any]) -> Sequence[TextContent]:
    if name == "web_search":
        query = arguments.get("query", "")
        num_results = arguments.get("num_results", 5)

        results = search_web(query, num_results)
        return [TextContent(type="text", text=results)]

    elif name == "web_fetch":
        url = arguments.get("url", "")
        query = arguments.get("query", None)

        results = fetch_url(url, query)
        return [TextContent(type="text", text=results)]

    else:
        raise ValueError(f"Unknown tool: {name}")


async def main():
    async with stdio_server() as (read_stream, write_stream):
        await server.run(
            read_stream, write_stream, server.create_initialization_options()
        )


if __name__ == "__main__":
    asyncio.run(main())
