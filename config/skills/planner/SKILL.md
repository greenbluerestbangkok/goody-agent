# Planner Skill

> วางแผนหลายขั้นตอนล่วงหน้า — แยก task ใหญ่เป็น task ย่อย

## Overview

Skill นี้ทำให้ AI สามารถ:
- **แยก task** — แบ่งงานใหญ่เป็นขั้นเล็ก
- **จัดลำดับ** — วางลำดับการทำงาน
- **ประมาณเวลา** — บอกว่าใช้เวลาเท่าไหร่
- **ระบุ dependencies** — บอกว่าอะไรต้องทำก่อน
- **ติดตาม progress** — ดูว่าทำไปถึงไหนแล้ว

## Usage

```
/plan <task>               — วางแผนสำหรับ task
/plan ref <task>           — วางแผนแบบละเอียด
/plan simple <task>        — วางแผนแบบง่าย
/plan status               — ดูแผนปัจจุบัน
/plan update <step>        — อัปเดตสถานะ
/plan done <step>          — ทำเสร็จแล้ว
```

## Plan Structure

```markdown
## 📋 แผน: [Task Name]

### 🎯 เป้าหมาย
[Goal]

### 📊 ขั้นตอน

| # | ขั้นตอน | สถานะ | เวลา | Dependencies |
|---|---------|--------|------|--------------|
| 1 | ...     | ⬜     | 10m | - |
| 2 | ...     | ⬜     | 15m | #1 |
| 3 | ...     | ⬜     | 20m | #2 |

### ⏱️ รวม
- เวลาโดยประมาณ: XX นาที
- จำนวนขั้นตอน: X ขั้น

### ⚠️ Risks
- ...
```

## Examples

### Simple Planning
```
/plan simple สร้างเว็บ E-commerce
```

Output:
```
## 📋 แผน: สร้างเว็บ E-commerce

1. ⬜ ออกแบบ database schema
2. ⬜ สร้าง backend API
3. ⬜ สร้าง frontend pages
4. ⬜ เชื่อมต่อ payment
5. ⬜ Deploy

⏱️ รวม: ~4-6 ชั่วโมง
```

### Detailed Planning
```
/plan ref สร้างเว็บ E-commerce
```

Output:
```
## 📋 แผน: สร้างเว็บ E-commerce

### 🎯 เป้าหมาย
สร้างเว็บขายของออนไลน์พร้อม cart, payment, admin

### 📊 ขั้นตอน

| # | ขั้นตอน | สถานะ | เวลา | Dependencies |
|---|---------|--------|------|--------------|
| 1 | Design database schema | ⬜ | 30m | - |
| 2 | Setup Next.js project | ⬜ | 15m | - |
| 3 | Create Supabase project | ⬜ | 10m | #1 |
| 4 | Build auth system | ⬜ | 1h | #3 |
| 5 | Create product pages | ⬜ | 2h | #4 |
| 6 | Build cart functionality | ⬜ | 1.5h | #4 |
| 7 | Integrate Stripe | ⬜ | 1h | #6 |
| 8 | Create admin dashboard | ⬜ | 2h | #4 |
| 9 | Deploy to Vercel | ⬜ | 30m | #5,#6,#8 |
| 10 | Test & fix bugs | ⬜ | 2h | #9 |

⏱️ รวม: ~11 ชั่วโมง

### ⚠️ Risks
- Payment integration อาจมีปัญหา
- Database design อาจต้องปรับ
```

## Planning Principles

### 1. Start with Goal
```
"ทำไมต้องทำสิ่งนี้?" → "เพื่ออะไร?"
```

### 2. Identify Constraints
- เวลา
- งบประมาณ
- ทักษะ
- Resources

### 3. Break Down
```
งานใหญ่ → งานย่อย → งานเล็ก → action items
```

### 4. Find Dependencies
```
A → B หมายความว่า B ต้องรอ A
```

### 5. Estimate Realistically
```
เวลาที่คิด × 1.5 = เวลาจริง
```

## Decision Framework

```
                ┌─────────────────┐
                │   งานใหญ่       │
                └────────┬────────┘
                         │
          ┌──────────────┼──────────────┐
          ↓              ↓              ↓
    ┌───────────┐  ┌───────────┐  ┌───────────┐
    │ ทำได้เลย   │  │ ต้องแบ่ง   │  │ ทำไม่ได้   │
    └───────────┘  └─────┬─────┘  └───────────┘
                          ↓
                    ┌───────────┐
                    │ แบ่งยังไง? │
                    └───────────┘
```

## Integration with Other Skills

- `memory-persistent` — จำแผนที่เคยวาง
- `self-review` — ตรวจสอบแผนก่อนทำ
- `researcher` — หาข้อมูลก่อนวางแผน

## Best Practices

1. **ถาม user ก่อน** — อยากได้แบบ simple หรือ detailed?
2. **ระบุ constraints** — เวลา, งบ, ทักษะ
3. **มี buffer** — เพิ่มเวลาสำรอง 20-30%
4. **update สถานะ** — เมื่อทำเสร็จแต่ละขั้น
5. **ถาม confirmation** — ก่อนเริ่มทำ

---

**Version:** 1.0  
**Author:** Goody Agent  
**Last Updated:** 2026-04-06
