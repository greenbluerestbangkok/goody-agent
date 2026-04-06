# Self-Review Skill

> ตรวจสอบคำตอบของตัวเองก่อนส่ง — ลด hallucination และ error

## Overview

Skill นี้ทำให้ AI สามารถ:
- **ตรวจสอบ** — วิเคราะห์คำตอบของตัวเอง
- **แก้ไข** — แก้ข้อผิดพลาดก่อนส่ง
- **ยืนยัน** — ตรวจสอบความถูกต้อง
- **ปรับปรุง** — ทำให้คำตอบดีขึ้น

## Usage

```
/review                    — ตรวจสอบคำตอบล่าสุด
/review <text>            — ตรวจสอบ text ที่ให้
/review code <code>       — ตรวจสอบโค้ด
/review plan <plan>       — ตรวจสอบแผนการทำงาน
/self-critique            — วิจารณ์ตัวเองอย่างรุนแรง
```

## Review Checklist

### 1. Factual Accuracy
- [ ] ข้อมูลถูกต้องหรือไม่?
- [ ] มี hallucination หรือไม่?
- [ ] อ้างอิงจากแหล่งไหน?

### 2. Logic & Reasoning
- [ ] เหตุผลสอดคล้องกัน?
- [ ] มี logical fallacy หรือไม่?
- [ ] มี assumption ที่ต้องระบุ?

### 3. Completeness
- [ ] คำตอบครบถ้วนหรือยัง?
- [ ] มี edge cases ที่ยังไม่ครอบคลุม?
- [ ] มีส่วนที่ขาดหายไป?

### 4. Clarity
- [ ] เข้าใจง่ายหรือไม่?
- [ ] ใช้ภาษาที่เหมาะสม?
- [ ] structure ชัดเจน?

### 5. Actionability
- [ ] คำแนะนำสามารถทำตามได้?
- [ ] มี next steps ที่ชัดเจน?

## Review Process

```
1. Generate answer
       ↓
2. Apply checklist
       ↓
3. Identify issues
       ↓
4. Fix issues
       ↓
5. Re-verify
       ↓
6. Final answer
```

## Code Review Template

```markdown
## Code Review

### Issues Found
1. [CRITICAL] ...
2. [WARNING] ...
3. [INFO] ...

### Suggestions
- ...

### Security Concerns
- ...

### Performance Issues
- ...

### Final Verdict
✅ Approved / ❌ Needs Changes
```

## Self-Critique Questions

1. **"ถ้าฉันเป็น user จะพอใจกับคำตอบนี้ไหม?"**
2. **"มีวิธีที่ดีกว่านี้ไหม?"**
3. **"ข้อมูลนี้มาจากไหน? แน่ใจได้ไง?"**
4. **"ถ้าคนถามต่อ จะตอบได้ไหม?"**
5. **"คำตอบนี้ช่วย user จริงๆ หรือแค่ดูดี?"**

## Integration

ใช้กับทุก task โดยเฉพาะ:
- Code generation
- Technical explanation
- Business advice
- Research summary

## Best Practices

1. **ตรวจสอบก่อนส่งทุกครั้ง** — ให้เป็น habit
2. **ตรวจสอบจากมุม user** — คิดว่า user ต้องการอะไร
3. **ระบุ uncertainty** — บอกว่าไม่แน่ใจตรงไหน
4. **แก้ไขทันที** — ถ้าเจอปัญหา แก้ก่อนส่ง

## Related Skills

- `memory-persistent` — จำว่าเคยผิดพลาดตรงไหน
- `planner` — ตรวจสอบแผนก่อน execute
- `researcher` — ตรวจสอบข้อมูลก่อนสรุป

---

**Version:** 1.0  
**Author:** Goody Agent  
**Last Updated:** 2026-04-06
