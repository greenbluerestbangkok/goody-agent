#!/bin/bash
# Daily Knowledge Bot - ส่งความรู้ทุกเช้า

BOT_TOKEN="8388592362:AAFIJndf8sH6_JSQLzqGdVtzkaaFoEprfLA"
CHAT_ID="6675166735"

TODAY=$(date +%Y-%m-%d)
TIMESTAMP=$(date "+%H:%M น.")
DAY=$(date "+%A" | sed 's/Monday/วันจันทร์/;s/Tuesday/วันอังคาร/;s/Wednesday/วันพุธ/;s/Thursday/วันพฤหัสบดี/;s/Friday/วันศุกร์/;s/Saturday/วันเสาร์/;s/Sunday/วันอาทิตย์/')

# หมุนเวียนหัวข้อตามวัน
DAY_NUM=$(date +%u)

case $DAY_NUM in
  1) TOPIC="AI & Machine Learning" && EMOJI="🤖" ;;
  2) TOPIC="Web Development" && EMOJI="💻" ;;
  3) TOPIC="Cloud & DevOps" && EMOJI="☁️" ;;
  4) TOPIC="Business & Startup" && EMOJI="🚀" ;;
  5) TOPIC="Productivity & Tools" && EMOJI="⚡" ;;
  6) TOPIC="Tech News" && EMOJI="📰" ;;
  7) TOPIC="Weekend Special: Career Tips" && EMOJI="💡" ;;
esac

# ดึงข่าวตามหัวข้อ
case $DAY_NUM in
  1) QUERY="AI+Machine+Learning+2026" ;;
  2) QUERY="Web+Development+JavaScript+2026" ;;
  3) QUERY="Cloud+DevOps+Docker+Kubernetes" ;;
  4) QUERY="Startup+Business+Technology" ;;
  5) QUERY="Productivity+Tools+AI+Automation" ;;
  6) QUERY="Technology+News+Tech+2026" ;;
  7) QUERY="Software+Developer+Career+Tips" ;;
esac

# ดึงข่าวจาก web
NEWS=$(curl -s "https://news.google.com/rss/search?q=$QUERY&hl=en-US&gl=US&ceid=US:en" 2>/dev/null | \
  grep -o '<title>[^<]*</title>' 2>/dev/null | \
  sed 's/<title>//g; s/<\/title>//g' | \
  head -6 | tail -5 | \
  while read line; do
    [ -n "$line" ] && echo "• $line"
  done)

# ถ้าไม่มีข่าว
if [ -z "$NEWS" ]; then
  NEWS="• ความรู้เกี่ยวกับ $TOPIC
• ฝึกฝนทักษะใหม่ๆ ทุกวัน
• ติดตาม trends ล่าสุด
• สร้าง portfolio สะสมผลงาน
• เรียนรู้จาก open source projects"
fi

# สร้างข้อความ
MESSAGE="$EMOJI $TOPIC | $DAY $TODAY

$NEWS

━━━━━━━━━━━━━━━━━━
📚 ที่มา: Google News
🤖 ส่งอัตโนมัติจาก Knowledge Bot"

# ส่ง Telegram
curl -s -X POST "https://api.telegram.org/bot$BOT_TOKEN/sendMessage" \
  -d "chat_id=$CHAT_ID" \
  -d "text=$MESSAGE" \
  -d "parse_mode=HTML"
