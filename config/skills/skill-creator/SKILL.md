---
name: skill-creator
description: สร้าง skills ใหม่ แก้ไขและปรับปรุง skills ที่มีอยู่ ใช้เมื่อต้องการสร้าง skill จาก workflow หรือ optimize skill description
---

# Skill Creator

## Overview

สร้างและปรับปรุง skills สำหรับ Claude Code

## Skill Structure

```
skill-name/
├── SKILL.md (required)
│   ├── YAML frontmatter (name, description required)
│   └── Markdown instructions
└── Bundled Resources (optional)
    ├── scripts/    - Executable code
    ├── references/ - Documentation
    └── assets/     - Files
```

## Creating a New Skill

### Step 1: Capture Intent

ตอบคำถามเหล่านี้:
1. Skill นี้ทำอะไรได้?
2. เมื่อไหร่ควร trigger? (user phrases/contexts)
3. Output format ที่คาดหวัง?
4. ต้องมี test cases ไหม?

### Step 2: Write SKILL.md

```markdown
---
name: my-skill
description: คำอธิบายเมื่อใช้ skill นี้ - ใช้เมื่อผู้ใช้พูดถึง... (trigger contexts)
---

# My Skill

## Overview

อธิบายว่า skill นี้ทำอะไร

## Quick Reference

| Task | Approach |
|------|----------|
| Task 1 | วิธีทำ 1 |
| Task 2 | วิธีทำ 2 |

## Detailed Instructions

### Topic 1

```code example
```

## Critical Rules

1. Rule 1
2. Rule 2

## Dependencies

- dependency1
- dependency2
```

## Skill Description Guidelines

### Good Examples

```markdown
description: "สร้าง REST APIs ด้วย Express.js ใช้เมื่อผู้ใช้ต้องการสร้าง API, endpoints, 
middleware หรือต้องการ RESTful services รวมถึงกรณีที่พูดถึง express, api routes, 
request/response handling"
```

### Tips

- ทำให้ description "pushy" ขึ้น - บอกว่าควรใช้เมื่อไหร่
- รวม trigger keywords
- อธิบาย capabilities

## Testing Skills

### Create Test Prompts

```json
{
  "skill_name": "example-skill",
  "evals": [
    {
      "id": 1,
      "prompt": "User's task prompt",
      "expected_output": "Description of expected result"
    }
  ]
}
```

### Run Tests

```bash
# Spawn subagent with skill
claude -p "task prompt" --skill-path ~/.config/opencode/skills/my-skill
```

## Skill Writing Best Practices

### Anatomy of Good Skills

1. **Metadata**: name + description (~100 words)
2. **Body**: <500 lines, ใช้เมื่อ trigger
3. **Resources**: ตามต้องการ

### Patterns

- ใช้ imperative form
- มี Quick Reference table
- มี code examples
- มี error handling
- มี dependencies list

## Improving Existing Skills

1. รัน test cases
2. ดู outputs และ feedback
3. ปรับปรุง based on results
4. ทำซ้ำจนกว่าจะพอใจ

## Quality Checklist

- [ ] Description ชัดเจน?
- [ ] Trigger contexts ครบ?
- [ ] Code examples ทำงานได้?
- [ ] Dependencies ระบุ?
- [ ] Error handling มี?
- [ ] ไม่มี hardcoded assumptions?

## Common Mistakes

1. **Description กว้างเกินไป** - ทำให้ trigger ผิด
2. **ไม่มี examples** - ยากต่อการ implement
3. **ลืม edge cases** - test แล้วแก้
4. **Instructions ยาวเกิน** - ใช้ progressive disclosure

## Save Location

```bash
~/.config/opencode/skills/my-skill/SKILL.md
```
