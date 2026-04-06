# Memory Persistent Skill

> จำข้อมูลได้ตลอดชีวิต — เก็บและเรียกคืนข้อมูลจาก long-term memory

## Overview

Skill นี้ทำให้ AI สามารถ:
- **จดจำ** — เก็บข้อมูลสำคัญลง persistent storage
- **เรียกคืน** — ดึงข้อมูลจาก memory ที่เก็บไว้
- **ค้นหา** — หา information ที่เกี่ยวข้อง
- **ลบ** — ลบ memory ที่ไม่ต้องการ

## Usage

```
/memory save <key> <value>     — บันทึกข้อมูล
/memory recall <key>           — เรียกคืนข้อมูล
/memory search <query>         — ค้นหาข้อมูล
/memory list                   — แสดง memory ทั้งหมด
/memory delete <key>          — ลบข้อมูล
/memory clear                  — ลบ memory ทั้งหมด
```

## Examples

### Save a fact
```
/memory save user_name "สมชาย"
/memory save preferences "ชอบ dark mode"
```

### Recall information
```
/memory recall user_name
→ "สมชาย"
```

### Search memory
```
/memory search "ชอบ"
→ ["preferences: ชอบ dark mode"]
```

## Implementation

```bash
# Memory storage location
MEMORY_DIR="$HOME/.claude/memory"

# Save to file
save_memory() {
  local key="$1"
  local value="$2"
  echo "$value" > "$MEMORY_DIR/$key.txt"
}

# Recall from file
recall_memory() {
  local key="$1"
  cat "$MEMORY_DIR/$key.txt" 2>/dev/null
}
```

## Memory Structure

```
~/.claude/memory/
├── user_name.txt
├── preferences.txt
├── projects.txt
├── context.txt
└── ...
```

## Best Practices

1. **ใช้ key ที่สื่อความหมาย** — `user_name` แทน `k1`
2. **บันทึกเมื่อสำคัญ** — ไม่ต้องบันทึกทุกอย่าง
3. **อัปเดตเมื่อเปลี่ยน** — memory ไม่ควรล้าสมัย
4. **ลบเมื่อไม่ต้องการ** — รักษา memory ให้สะอาด

## Integration with Memory MCP

ใช้ร่วมกับ `memory` MCP server:
- MCP Memory — สำหรับ structured data
- File-based — สำหรับ backup และ portability
- Both — สำหรับ redundancy

## Related Skills

- `self-review` — ใช้ memory ในการตรวจสอบตัวเอง
- `planner` — ใช้ memory ในการวางแผน
- `researcher` — ใช้ memory ในการเก็บผลการค้นคว้า

---

**Version:** 1.0  
**Author:** Goody Agent  
**Last Updated:** 2026-04-06
