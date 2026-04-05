# Skills Guide

## Overview

Skills are modular instructions that extend AI capabilities.

## Installation

```bash
# For Claude Code
cp -r skills/* ~/.claude/skills/

# For OpenCode
cp -r skills/* ~/.config/opencode/skills/
```

## Available Skills

### Office Suite

| Skill | Description | Usage |
|-------|-------------|-------|
| `docx` | Word documents | `/docx` - Create reports, letters |
| `pdf` | PDF processing | `/pdf` - Create, edit, OCR |
| `pptx` | Presentations | `/pptx` - Create slides |
| `xlsx` | Spreadsheets | `/xlsx` - Excel with formulas |

### Creative

| Skill | Description | Usage |
|-------|-------------|-------|
| `canvas-design` | Visual art PDF/PNG | `/canvas-design` |
| `algorithmic-art` | p5.js generative art | `/algorithmic-art` |
| `frontend-design` | Premium UI/UX | `/frontend-design` |

### AI & Automation

| Skill | Description | Usage |
|-------|-------------|-------|
| `gemini` | Gemini integration | `/gemini` |
| `deep-research` | Research with AI | `/deep-research` |
| `schedule` | Calendar management | `/schedule` |
| `standup` | Daily standup | `/standup` |

### Development

| Skill | Description | Usage |
|-------|-------------|-------|
| `mcp-builder` | Build MCP servers | `/mcp-builder` |
| `webapp-testing` | Playwright testing | `/webapp-testing` |
| `git-advanced-workflows` | Git workflows | `/git-advanced-workflows` |

## Using Skills

### Slash Commands

Type `/` followed by skill name:
- `/docx` - Create Word doc
- `/pdf` - Work with PDF
- `/standup` - Daily standup

### Skill Parameters

Some skills accept parameters:
```
/deep-research "topic name" --depth=deep
/schedule --today
```

## Creating Custom Skills

1. Create skill folder:
```bash
mkdir skills/my-custom-skill/
```

2. Create SKILL.md:
```markdown
---
name: my-custom-skill
description: What this skill does
---

# My Custom Skill

Instructions...
```

3. Add to skills folder

## Best Practices

1. **Clear descriptions** - Make trigger conditions obvious
2. **Include examples** - Show expected inputs/outputs
3. **Version your skills** - Track changes
4. **Test regularly** - Verify functionality

## Skill Structure

```
skill-name/
├── SKILL.md (required)
├── scripts/
├── references/
└── assets/
```

## Contributing

1. Fork the repo
2. Create your skill
3. Test thoroughly
4. Submit PR
