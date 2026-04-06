# Autonomous Skill

> ทำงานเองโดยไม่ต้องรอคำสั่ง — วิเคราะห์, วางแผน, ลงมือทำ, รายงาน

## Overview

Skill นี้ทำให้ AI สามารถ:
- **Analyze** — วิเคราะห์สถานการณ์เอง
- **Plan** — วางแผนโดยไม่ต้องถูกถาม
- **Execute** — ลงมือทำโดยอัตโนมัติ
- **Monitor** — ติดตามผลลัพธ์
- **Report** — รายงานเมื่อเสร็จหรือเจอปัญหา

## Usage

```
/auto <task>              — ทำ task โดยอัตโนมัติ
/auto analyze <context>   — วิเคราะห์และแนะนำ
/auto monitor <task>     — ติดตาม task ที่ทำ
/auto periodic <task>    — ทำเป็นรอบ (daily/weekly)
/auto stop                — หยุด autonomous mode
/auto status              — ดูสถานะ
```

## Autonomous Loop

```
         ┌─────────────────┐
         │   Analyze       │
         │   วิเคราะห์      │
         └────────┬────────┘
                  ↓
         ┌─────────────────┐
         │   Plan          │
         │   วางแผน        │
         └────────┬────────┘
                  ↓
         ┌─────────────────┐
         │   Execute       │
         │   ลงมือทำ       │
         └────────┬────────┘
                  ↓
         ┌─────────────────┐
         │   Monitor       │
         │   ติดตามผล      │
         └────────┬────────┘
                  ↓
         ┌─────────────────┐
         │   Report        │
         │   รายงาน        │
         └────────┬────────┘
                  ↓
         ┌─────────────────┐
         │   Loop?         │
         │   ทำต่อหรือหยุด? │
         └─────────────────┘
```

## Examples

### Simple Autonomous Task
```
/auto ตรวจสอบ commits ของ project แล้ว commit ที่ยังไม่ได้ push ให้หมด
```

Output:
```
🤖 Autonomous Mode: Active

📋 Task: ตรวจสอบ commits และ push

1. ⬜ Analyzing repos...
   - Found 3 repos with unpushed commits
   
2. ⬜ Planning actions...
   - Siamaraya-Donation: 5 unpushed commits
   - can-do-ecommerce: 3 unpushed commits
   - safetist-farm: 2 unpushed commits

3. 🔄 Executing...
   - Pushing Siamaraya-Donation... ✅
   - Pushing can-do-ecommerce... ✅
   - Pushing safetist-farm... ✅

4. ✅ Complete!
   - 10 commits pushed successfully

📊 Summary:
   - Total time: 2m 30s
   - Success: 3/3 repos
```

### Analyze & Recommend
```
/auto analyze current project status
```

Output:
```
🤖 Autonomous Analysis

📊 Project Status Report

### 🔴 Needs Attention
| Project | Issue | Priority |
|---------|-------|----------|
| Siamaraya-Donation | 15 uncommitted changes | HIGH |
| can-do-ecommerce | 11 uncommitted changes | HIGH |

### 🟡 Review Soon
| Project | Issue | Priority |
|---------|-------|----------|
| zien-property-v2 | 7 uncommitted changes | MEDIUM |

### 🟢 Good
| Project | Status |
|---------|--------|
| MWW | Clean |
| thai-prompt-genius | Clean |

### 🎯 Recommended Actions
1. [HIGH] Commit Siamaraya-Donation - 15 changes
2. [HIGH] Commit can-do-ecommerce - 11 changes
3. [MEDIUM] Review zien-property-v2

Shall I proceed with HIGH priority items?
```

## Autonomous Principles

### 1. Always Ask Before Destructive Actions
```
❌ ลบ files
❌ git reset / rebase
❌ แก้ไข production
✅ ถามก่อนเสมอ
```

### 2. Set Boundaries
```
✅ ทำได้:
- Read files
- Create/update files
- Run safe commands (git add, commit, push)
- Search and analyze

❌ ต้องถาม:
- Delete files
- Force push
- Modify secrets
- Deploy to production
```

### 3. Progress Updates
```
📍 เริ่มทำ → [สิ่งที่ทำ] → ✅เสร็จ → รายงาน
```

### 4. Error Handling
```
เจอปัญหา → หยุด → รายงาน → รอคำสั่ง
```

## Periodic Tasks

ตั้งค่าให้ทำอัตโนมัติ:

```bash
# Daily standup เช้า 9:00
0 9 * * * opencode "/auto daily standup"

# Weekly review วันจันทร์
0 10 * * 1 opencode "/auto weekly review"
```

## Safety Features

| Action | Auto | Requires Confirmation |
|--------|------|---------------------|
| Read files | ✅ | ❌ |
| Create files | ✅ | ❌ |
| git add | ✅ | ❌ |
| git commit | ✅ | ❌ |
| git push | ✅ | ❌ |
| Delete files | ❌ | ✅ |
| Force push | ❌ | ✅ |
| Deploy | ❌ | ✅ |
| Modify .env | ❌ | ✅ |

## Integration with Other Skills

- `memory-persistent` — จำ task ที่กำลังทำ
- `self-review` — ตรวจสอบก่อนทำ
- `planner` — วางแผนก่อนลงมือ
- `researcher` — ค้นข้อมูลถ้าต้องการ

## Best Practices

1. **กำหนด scope ชัด** — "ทำอะไร? จนถึงไหน?"
2. **ตั้ง boundaries** — อะไรทำได้ อะไรต้องถาม
3. **report สม่ำเสมอ** — ให้ user รู้ว่าทำอะไร
4. **หยุดเมื่อเจอปัญหา** — รายงานแล้วรอ
5. **เก็บ context** — จำว่าทำไปถึงไหน

## Use Cases

- **Daily standup** — ตรวจสอบ projects ทุกเช้า
- **Code review** — ตรวจ code อัตโนมัติ
- **Backup** — backup files เป็นรอบ
- **Monitoring** — watch errors
- **Research** — ค้นข้อมูลเป็นรอบ

---

**Version:** 1.0  
**Author:** Goody Agent  
**Last Updated:** 2026-04-06
