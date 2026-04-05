---
name: ship
description: Full ship cycle — commit, push, create PR, done. Use when user says "ship", "deploy", "push this", "create PR", "ส่ง PR".
---

# /ship — Full Ship Cycle

เมื่อ user พิมพ์ `/ship` ให้ทำตามขั้นตอนนี้โดยไม่ถามซ้ำ:

## ขั้นตอน

### 1. ตรวจสถานะ
```bash
git status
git diff --stat
```

### 2. Review changes
- อ่าน diff แล้ว summarize ว่าเปลี่ยนอะไรบ้าง
- หา bugs หรือ issues ที่ควรแก้ก่อน ship

### 3. Commit
```bash
git add -p  # หรือ add specific files
git commit -m "feat: [สิ่งที่ทำ]

[รายละเอียดถ้าจำเป็น]

Co-Authored-By: กู๊ดดี้ <noreply@anthropic.com>"
```

### 4. Push
```bash
git push origin HEAD
```

### 5. Create PR
```bash
gh pr create --title "[ชื่อ feature/fix]" --body "$(cat <<'EOF'
## Summary
- [bullet 1]
- [bullet 2]

## Test Plan
- [ ] Manual test
- [ ] Edge cases checked

🤖 Shipped by กู๊ดดี้
EOF
)"
```

### 6. Report
บอก PR URL และ summary สั้นๆ

## กฎ
- ถ้าไม่มี changes → บอกว่าไม่มีอะไรให้ ship
- ถ้ามี conflicts → แก้ก่อน ship
- ถ้า tests fail → แจ้ง user ก่อน
