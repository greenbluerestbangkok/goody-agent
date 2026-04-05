#!/bin/bash
# Auto-cleanup script - ทำความสะอาดอัตโนมัติ

echo "🧹 เริ่มทำความสะอาด..."

# ลบไฟล์ชั่วคราว
echo "📁 ลบไฟล์ชั่วคราว..."
rm ~/Downloads/write_*.txt 2>/dev/null
rm ~/write_*.txt 2>/dev/null
rm ~/.claude/scripts/write_*.txt 2>/dev/null

# ย้าย PDF ไปที่ Pdf
find ~/Downloads -maxdepth 1 -name "*.pdf" -exec mv {} ~/Downloads/Pdf/ \; 2>/dev/null

# ย้าย MD ไปที่ Notes
find ~/Downloads -maxdepth 1 -name "*.md" -exec mv {} ~/Downloads/Notes/ \; 2>/dev/null

# ลบ empty folders
find ~/Downloads -maxdepth 2 -type d -empty -delete 2>/dev/null

echo "✅ เสร็จแล้ว!"
