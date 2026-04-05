#!/bin/bash
# Daily Web Digest - สรุปข่าวจากเว็บทุกเช้า

BOT_TOKEN="8388592362:AAFIJndf8sH6_JSQLzqGdVtzkaaFoEprfLA"
CHAT_ID="6675166735"

TODAY=$(date +%Y-%m-%d)

# ดึงข่าวจากหลายแหล่ง
fetch_news() {
    local source=$1
    local topic=$2
    
    case $source in
        "thairath")
            curl -s "https://www.thairath.co.th/technology" 2>/dev/null | grep -oP '(?<=<h3>)[^<]+' | head -5
            ;;
        "pantip")
            curl -s "https://pantip.com/hot" 2>/dev/null | grep -oP '(?<=<h2>)[^<]+' | head -5
            ;;
        *)
            echo "Unknown source"
            ;;
    esac
}

# สร้างข้อความ
MESSAGE="🌐 Web Digest | $TODAY

📰 Tech News:
• $(curl -s "https://news.google.com/rss/search?q=technology+thailand&hl=th-TH" 2>/dev/null | grep -oP '(?<=<title>)[^<]+' | sed 1d | head -3 | tr '\n' '\n' | sed 's/^/• /')

━━━━━━━━━━━━━━━━━━
🤖 ส่งอัตโนมัติจาก Web Digest Bot"

# ส่ง Telegram
curl -s -X POST "https://api.telegram.org/bot$BOT_TOKEN/sendMessage" \
  -d "chat_id=$CHAT_ID" \
  -d "text=$MESSAGE" \
  -d "parse_mode=HTML" > /dev/null

echo "✅ Web Digest sent!"
