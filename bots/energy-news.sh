#!/bin/bash
# Energy News Bot - ส่งข่าวพลังงานทุก 3 เวลา

BOT_TOKEN="8388592362:AAFIJndf8sH6_JSQLzqGdVtzkaaFoEprfLA"
CHAT_ID="6675166735"

TODAY=$(date +%Y-%m-%d)
TIMESTAMP=$(date "+%H:%M น.")

# ดึงข่าวจาก Google News RSS
NEWS=$(curl -s "https://news.google.com/rss/search?q=พลังงาน+ไฟฟ้า+น้ำมัน&hl=th-TH&gl=TH&ceid=TH:th" 2>/dev/null | \
    tr '>' '\n' | grep -i "พลังงาน\|น้ำมัน\|ไฟฟ้า\|การไฟฟ้า\|พีทีที\|บาทจำกัด" | \
    head -5 | sed 's/<!\[CDATA\[//g; s/\]\]//g; s/<\/title//g; s/<!\[CDATA//g' | \
    while read line; do
        trimmed=$(echo "$line" | xargs)
        [ -n "$trimmed" ] && echo "• $trimmed"
    done)

if [ -z "$NEWS" ]; then
    NEWS="• ไม่พบข่าวในรอบนี้"
fi

# สร้างข้อความ
MESSAGE="⚡ ข่าวพลังงาน $TODAY | $TIMESTAMP

$NEWS

---
🕐 ส่งอัตโนมัติจาก Energy News Bot"

# ส่ง Telegram
curl -s -X POST "https://api.telegram.org/bot$BOT_TOKEN/sendMessage" \
  -d "chat_id=$CHAT_ID" \
  -d "text=$MESSAGE" \
  -d "parse_mode=HTML"
