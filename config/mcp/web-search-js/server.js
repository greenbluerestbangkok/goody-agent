#!/usr/bin/env node

import { Server } from '@modelcontextprotocol/sdk/server/index.js';
import { StdioServerTransport } from '@modelcontextprotocol/sdk/server/stdio.js';
import { 
  CallToolRequestSchema, 
  ListToolsRequestSchema 
} from '@modelcontextprotocol/sdk/types.js';
import * as cheerio from 'cheerio';

const server = new Server(
  { name: 'web-search', version: '1.0.0' },
  { capabilities: { tools: true } }
);

const tools = [
  {
    name: 'web_search',
    description: 'Search the web for current information. Use when you need up-to-date data, news, or information not in training data.',
    inputSchema: {
      type: 'object',
      properties: {
        query: { type: 'string', description: 'The search query' },
        num_results: { type: 'number', description: 'Number of results (default: 5)', default: 5 }
      },
      required: ['query']
    }
  },
  {
    name: 'web_fetch',
    description: 'Fetch content from a specific URL. Use to get detailed information from a webpage.',
    inputSchema: {
      type: 'object',
      properties: {
        url: { type: 'string', description: 'The URL to fetch' },
        query: { type: 'string', description: 'What to extract (optional)' }
      },
      required: ['url']
    }
  }
];

server.setRequestHandler(ListToolsRequestSchema, async () => {
  return { tools };
});

server.setRequestHandler(CallToolRequestSchema, async (request) => {
  const { name, arguments: args } = request.params;

  try {
    if (name === 'web_search') {
      const results = await searchWeb(args.query, args.num_results || 5);
      return { content: [{ type: 'text', text: JSON.stringify(results, null, 2) }] };
    }
    
    if (name === 'web_fetch') {
      const results = await fetchUrl(args.url);
      return { content: [{ type: 'text', text: JSON.stringify(results, null, 2) }] };
    }

    throw new Error(`Unknown tool: ${name}`);
  } catch (error) {
    return { 
      content: [{ type: 'text', text: JSON.stringify({ error: error.message }) }],
      isError: true 
    };
  }
});

async function searchWeb(query, numResults = 5) {
  const url = `https://html.duckduckgo.com/html/?q=${encodeURIComponent(query)}`;
  
  try {
    const response = await fetch(url, {
      headers: {
        'User-Agent': 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36'
      }
    });
    
    const html = await response.text();
    const $ = cheerio.load(html);
    const results = [];

    $('.result').each((i, el) => {
      if (i >= numResults) return;
      
      const title = $(el).find('.result__a').text().trim();
      const link = $(el).find('.result__a').attr('href');
      const snippet = $(el).find('.result__snippet').text().trim();
      
      if (title && link) {
        results.push({ title, url: link, snippet });
      }
    });

    return {
      query,
      num_results: results.length,
      results
    };
  } catch (error) {
    return { error: error.message, results: [] };
  }
}

async function fetchUrl(url) {
  try {
    const response = await fetch(url, {
      headers: {
        'User-Agent': 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36'
      }
    });

    const html = await response.text();
    const $ = cheerio.load(html);

    // Extract title
    const title = $('title').text().trim();

    // Remove scripts and styles
    $('script, style').remove();

    // Get text content
    let content = $('body').text();
    content = content.replace(/\s+/g, ' ').trim();

    // Limit content
    if (content.length > 5000) {
      content = content.substring(0, 5000) + '...';
    }

    return {
      url,
      title,
      content: content.substring(0, 2000),
      full_length: content.length
    };
  } catch (error) {
    return { error: error.message, content: '' };
  }
}

async function main() {
  const transport = new StdioServerTransport();
  await server.connect(transport);
}

main().catch(console.error);
