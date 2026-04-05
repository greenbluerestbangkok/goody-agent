---
name: parallel
description: Orchestrate multiple parallel subagents to work simultaneously on independent tasks. Use when user says "parallel", "ทำพร้อมกัน", "แบ่งงาน", or has multiple independent tasks that don't depend on each other.
---

# /parallel — Parallel Agent Orchestration

เมื่อ user พิมพ์ `/parallel [task description]` ให้วิเคราะห์งานแล้วแบ่งเป็น parallel streams

## ขั้นตอน

### 1. วิเคราะห์งาน
- แบ่งงานเป็นส่วนที่ **ไม่พึ่งพากัน** (independent)
- ถ้างานพึ่งพากัน → ทำแบบ sequential แทน

### 2. Spawn Parallel Agents
ใช้ Agent tool สร้าง subagents พร้อมกัน:

```
Agent 1: [Task A — ไม่เกี่ยวกับ Task B]
Agent 2: [Task B — ไม่เกี่ยวกับ Task A]
Agent 3: [Task C — ไม่เกี่ยวกับ A,B]
```

### 3. รวบรวมผล
รอให้ทุก agent เสร็จ แล้ว synthesize ผลลัพธ์

### 4. Report
สรุปว่าแต่ละ agent ทำอะไรและได้ผลอะไร

## ตัวอย่าง Use Cases

**Full-stack feature:**
- Agent 1: สร้าง API endpoints
- Agent 2: สร้าง UI components
- Agent 3: เขียน tests

**Research:**
- Agent 1: วิจัย Option A
- Agent 2: วิจัย Option B
- Agent 3: วิจัย Option C
→ รวบรวมเป็น comparison

**Code review:**
- Agent 1: Security review
- Agent 2: Performance review
- Agent 3: Code quality review

## กฎ
- Max 5 agents พร้อมกัน (เกินนั้น context หนักเกิน)
- ถ้างานเล็ก (< 10 นาที) → ทำเองแทนที่จะ spawn agents
- แต่ละ agent ต้องได้ context ที่ชัดเจนและ self-contained
