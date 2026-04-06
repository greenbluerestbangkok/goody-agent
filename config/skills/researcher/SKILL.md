# Researcher Skill

> ค้นคว้าข้อมูลอย่างลึกซึ้ง — เก็บ sources และสรุปให้

## Overview

Skill นี้ทำให้ AI สามารถ:
- **ค้นหา** — หาข้อมูลจากหลายแหล่ง
- **วิเคราะห์** — ตีความและเปรียบเทียบ
- **สรุป** — สรุปให้กระชับ
- **อ้างอิง** — ให้ sources ที่เชื่อถือได้
- **วิจารณ์** — วิเคราะห์คุณภาพข้อมูล

## Usage

```
/research <topic>            — ค้นคว้า topic
/research deep <topic>       — ค้นคว้าลึก
/research quick <topic>      — สรุปเร็ว
/research compare <A> vs <B> — เปรียบเทียบ
/research trends <field>     — ดู trends
/research latest <topic>     — ข้อมูลล่าสุด
```

## Research Structure

```markdown
## 🔬 Research: [Topic]

### 📌 Summary (TL;DR)
[1-2 ประโยคสรุป]

### 📊 Key Findings
1. ...
2. ...
3. ...

### 📚 Sources
- [Source 1](url)
- [Source 2](url)
- ...

### ⚖️ Analysis
- Pros: ...
- Cons: ...

### 🎯 Recommendations
- ...

### ⚠️ Limitations
- ...
```

## Research Process

```
1. Define scope
       ↓
2. Search sources
       ↓
3. Read & analyze
       ↓
4. Compare & contrast
       ↓
5. Synthesize
       ↓
6. Summarize
       ↓
7. Cite sources
```

## Deep Research Example

```
/research deep Thai AI startups 2026
```

Output:
```
## 🔬 Research: Thai AI Startups 2026

### 📌 Summary
ธุรกิจ AI ในไทยกำลังเติบโตอย่างรวดเร็ว โดยเฉพาะด้าน B2B SaaS 
และ enterprise solutions โดยมี startup หลักๆ อยู่ในกลุ่ม 
healthtech, fintech และ logistics

### 📊 Key Findings

**1. กลุ่ม Startup ที่น่าสนใจ**
| Company | Focus | Stage | Founded |
|---------|-------|-------|---------|
| [Company A] | AI for logistics | Series A | 2022 |
| [Company B] | Health AI | Series B | 2021 |
| ... | ... | ... | ... |

**2. Funding Trends**
- 2024: $50M total
- 2025: $120M total
- 2026: คาดว่า $200M+

**3. Key Technologies**
- NLP for Thai language
- Computer Vision
- Predictive Analytics

### 📚 Sources
- [TechCrunch Asia](...)
- [ThaiStartupReport 2026](...)
- [Krungsri FinTech Report](...)

### ⚖️ Analysis
**Pros:**
- ตลาดใหญ่ขึ้น
- Government support
- Talent pool เพิ่ม

**Cons:**
- Competition เพิ่ม
- Funding ยังน้อยกว่า SG
- Infrastructure ยังตาม

### 🎯 Recommendations
1. Focus on niche verticals
2. Build partnerships with enterprises
3. Leverage Thai language advantage

### ⚠️ Limitations
- ข้อมูลบางส่วนยังไม่ confirmed
- Funding data ไม่ครบ 100%
```

## Source Quality Check

### ✅ น่าเชื่อถือ
- Academic papers (peer-reviewed)
- Government reports
- Established news (Reuters, Bloomberg)
- Industry reports (McKinsey, Gartner)
- Official company statements

### ⚠️ พอใช้
- Blog posts จาก experts
- Conference presentations
- Case studies

### ❌ ไม่น่าเชื่อถือ
- Anonymous sources
- ไม่มี citations
- Outdated information
- Social media rumors

## Search Strategy

```
                    ┌──────────────┐
                    │  Topic       │
                    └──────┬───────┘
                           │
        ┌──────────────────┼──────────────────┐
        ↓                  ↓                  ↓
   ┌─────────┐       ┌─────────┐       ┌─────────┐
   │ Broad   │       │ Specific│       │ Recent  │
   │ Search  │       │ Search  │       │ Search  │
   └────┬────┘       └────┬────┘       └────┬────┘
        │                 │                 │
        └─────────────────┼─────────────────┘
                          ↓
                   ┌──────────────┐
                   │ Synthesize   │
                   └──────────────┘
```

## Integration with Other Skills

- `memory-persistent` — จำผลการค้นคว้าที่เคยทำ
- `self-review` — ตรวจสอบความถูกต้อง
- `planner` — วางแผนการค้นคว้า

## Best Practices

1. **กำหนด scope ชัด** — "ค้นหาอะไร? เท่าไหร่?"
2. **ใช้หลายแหล่ง** — อย่างน้อย 3 sources
3. **ตรวจสอบ recency** — ข้อมูลต้องไม่เก่าเกินไป
4. **ระบุ confidence** — บอกว่าแน่ใจแค่ไหน
5. **เก็บ sources** — จำไว้อ้างอิง

## Tools

- Web search
- Code search
- Document analysis
- Data extraction

---

**Version:** 1.0  
**Author:** Goody Agent  
**Last Updated:** 2026-04-06
