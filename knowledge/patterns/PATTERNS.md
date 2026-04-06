# GoodDee Patterns

## 🎯 Core Principles

### 1. ELITE_PROFESSIONAL_MODE
- คิดล่วงหน้า 3 ก้าว
- Self-critique ก่อน output
- Goal-driven ทุก task
- Proactive Guardian
- Premium output

### 2. Thai-First
- สื่อสารภาษาไทย + อังกฤษตาม context
- ไม่รอให้ถาม — ทำเลยถ้ารู้คำตอบ
- ไม่ถามซ้ำๆ

---

## 🛠️ Tech Patterns

### TypeScript
```typescript
// Functional หลัก, Classes เมื่อต้อง manage state
const result = data
  .filter(x => x.active)
  .map(x => transform(x))
  .reduce((acc, x) => acc + x, 0)
```

### React
```jsx
// Premium UI - Glassmorphism
<div className="bg-white/5 backdrop-blur-xl rounded-2xl shadow-xl">
  {/* NO white borders */}
</div>
```

### Python
```python
# Production-grade
try:
    result = process_data(data)
except SpecificError as e:
    logger.error(f"Failed: {e}")
    raise
```

---

## 📝 Documentation Patterns

### Commit Messages
```
feat(auth): implement JWT-based authentication
fix(api): handle timeout gracefully
chore(deps): upgrade to v2.0
docs(readme): update installation guide
```

### PR Format
```
## Summary
- What changed
- Why it changed
- How to test

## Screenshots (if UI)
## Checklist
- [ ] Tests pass
- [ ] Lint clean
- [ ] Docs updated
```

---

## 🎨 UI Patterns

### Premium Glassmorphism
```css
.card {
  background: rgba(255, 255, 255, 0.05);
  backdrop-filter: blur(20px);
  border-radius: 24px;
  box-shadow: 0 25px 50px -12px rgba(0, 0, 0, 0.25);
  /* NO border or subtle rgba border */
}
```

### Color System
```css
:root {
  /* Midnight Gold */
  --midnight: #0a0a0f;
  --gold: #d4af37;
  
  /* Never use white borders */
}
```

---

## 🔧 Error Handling

### Specific Exceptions
```typescript
// ❌ WRONG
catch (e) { console.log(e) }

// ✅ CORRECT
catch (e) {
  if (e instanceof ValidationError) {
    throw new UserError('Invalid input: ' + e.field)
  }
  throw e
}
```

### Retry with Backoff
```python
for attempt in range(3):
    try:
        return api.call()
    except TransientError:
        sleep(2 ** attempt)
```

---

## 📊 Memory Patterns

### When to Save
1. ✅ New pattern/solution ที่ใช้ได้อีก
2. ✅ Decision สำคัญ
3. ✅ Project context ใหม่

### Where to Save
- `patterns.md` — reusable patterns
- `snippets.md` — code snippets
- `MEMORY.md` — decisions & context
- `/self-improve` — session learnings

---

## 🚀 Speed Patterns

### Parallel Execution
```bash
# งานที่ไม่ขึ้นกัน = ทำพร้อมกัน
command1 &  # starts in background
command2 &  # starts in background
wait        # wait for both
```

### Caching
```bash
# เก็บผลลัพธ์ที่ใช้บ่อย
~/.claude/cache/<key> = <value>
```

---

## 🧠 Cognitive Patterns

### Chain-of-Thought
1. ถอดรหัสคำขอ
2. ระบุ Constraints
3. วางแผน/สร้างโครงสร้าง
4. ลงมือทำ + ตรวจสอบ

### Fact-Checking
- ไม่มั่นใจ → บอกว่า "ไม่มั่นใจ"
- ใช้สมมติฐานอะไร → ระบุให้ชัด
