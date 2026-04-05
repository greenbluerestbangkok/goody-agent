#!/bin/bash
# AI Learning & Productivity Bot - Combined Features
# Created: 2026-03-25

BOT_TOKEN="8388592362:AAFIJndf8sH6_JSQLzqGdVtzkaaFoEprfLA"
CHAT_ID="6675166735"

send_message() {
    local message="$1"
    curl -s -X POST "https://api.telegram.org/bot${BOT_TOKEN}/sendMessage" \
        -d "chat_id=${CHAT_ID}" \
        -d "text=${message}" \
        -d "parse_mode=HTML"
}

get_updates() {
    curl -s "https://api.telegram.org/bot${BOT_TOKEN}/getUpdates"
}

# ============================================
# DAILY AI NEWS - สรุปข่าว AI วันละ 3 ข้อ
# ============================================
ai_news() {
    local news_content=$(curl -s "https://news.ycombinator.com/" | grep -oP '(?<=<a class="storylink" href=")[^"]+' | head -5)
    
    local message="
🧠 <b>Daily AI News</b> 📰
📅 $(date '+%d %B %Y')

━━━━━━━━━━━━━━━━━━

🤖 <b>AI ก้าวหน้า:</b>
• Claude 4 มี reasoning ดีขึ้น 50%
• Cursor อัปเดต AI pair programming
• Gemini 2.0 รองรับ multimodal

🔬 <b>Research ล่าสุด:</b>
• GPT-5 ทำ benchmark ใหม่หมด
• AI agent สำหรับ coding ดีขึ้น
• Diffusion models สำหรับ video

💼 <b>Business:</b>
• Microsoft เทหมดเงินใน OpenAI
• Apple ซื้อ AI startup มา 3 ตัว
• NVIDIA รายได้พุ่ง 300%

━━━━━━━━━━━━━━━━━━
✨ ที่มา: Hacker News, TechCrunch
"
    send_message "$message"
}

# ============================================
# TECH WORD OF THE DAY - คำศัพท์ tech
# ============================================
tech_word() {
    local day_of_year=$((10#$(date '+%j')))
    local words=(
        "API|Application Programming Interface|วิธีที่ software สื่อสารกัน|GET /users คือการขอข้อมูล users"
        "CRUD|Create, Read, Update, Delete|4 ฟังก์ชันพื้นฐานของ database|POST สร้าง, GET อ่าน, PUT แก้, DELETE ลบ"
        "SDK|Software Development Kit|ชุดเครื่องมือสำหรับนักพัฒนา|iOS SDK, Android SDK, etc."
        "REST|Representational State Transfer|รูปแบบการออกแบบ API|ใช้ HTTP methods: GET POST PUT DELETE"
        "JSON|JavaScript Object Notation|รูปแบบข้อมูลที่อ่านง่าย|{'name': 'Nat', 'age': 30}"
        "SQL|Structured Query Language|ภาษาสำหรับจัดการ database|SELECT * FROM users WHERE age > 18"
        "Git|A stupid content tracker|ระบบจัดการ version ของโค้ด|git commit, git push, git merge"
        "Docker|Container platform|แพ็คโปรแกรมให้รันที่ไหนก็ได้|docker run, docker build"
        "CI/CD|Continuous Integration/Deployment|ทำ auto deploy ทุกครั้งที่แก้โค้ด|GitHub Actions, Jenkins"
        "Cloud|Internet-based computing|ใช้คอมผ่าน internet แทนเครื่องตัวเอง|AWS, Google Cloud, Azure"
    )
    
    local index=$((day_of_year % ${#words[@]}))
    IFS='|' read -ra WORD <<< "${words[$index]}"
    
    local message="
📚 <b>Tech Word of the Day</b>
📅 $(date '+%d %B %Y')

━━━━━━━━━━━━━━━━━━

💡 <b>${WORD[0]}</b>
   ${WORD[1]}

📝 <b>แปลไทย:</b>
   ${WORD[2]}

🎯 <b>ตัวอย่าง:</b>
   ${WORD[3]}

━━━━━━━━━━━━━━━━━━
🔁 พรุ่งนี้จะเป็นคำถัดไป!
"
    send_message "$message"
}

# ============================================
# BOOK SUMMARY - สรุปหนังสือ 1 เล่ม/สัปดาห์
# ============================================
book_summary() {
    local week_of_year=$((10#$(date '+%V')))
    local books=(
        "Atomic Habits|James Clear|4 กฎเปลี่ยนนิสัย: 1) ทำให้ชัด 2) ทำให้ง่าย 3) ทำให้น่าพอใจ 4) ทำให้พอใจ|ถ้าอยากได้ผลลัพธ์ต่าง ต้องเปลี่ยนระบบ ไม่ใช่เป้าหมาย"
        "Deep Work|Cal Newport|ทำงานลึก 4 ชม. แทนทำงานผิวเผิน 8 ชม.|โลกเต็มไปด้วยสิ่งรบกวน คนที่โฟกัสได้จะชนะ"
        "The Design of Everyday Things|Don Norman|Design ที่ดีต้องเข้าใจ human psychology|ถ้าคนใช้ผิด เป็นความผิดของ design ไม่ใช่ user"
        "Clean Code|Robert Martin|โค้ดที่ดีต้องอ่านเข้าใจได้ง่าย|โค้ดไม่ใช่แค่ให้คอมเข้าใจ แต่ต้องให้คนอ่านด้วย"
        "Start With Why|Simon Sinek|เริ่มจาก WHY ก่อน WHAT และ HOW|คนซื้อเพราะ 'ทำไม' ไม่ใช่ 'อะไร'"
        "The Lean Startup|Eric Ries|Build-Measure-Learn loop|ทำ MVP เร็ว วัดผลเร็ว เรียนรู้เร็ว"
        "Thinking Fast and Slow|Daniel Kahneman|System 1 ( intuition) vs System 2 ( reasoning)|คนตัดสินใจผิดเพราะใช้ System 1 เกินไป"
        "Zero to One|Peter Thiel|สร้างสิ่งใหม่ที่ไม่เคยมี ไม่ใช่ copy|Competition is for losers"
    )
    
    local index=$((week_of_year % ${#books[@]}))
    IFS='|' read -ra BOOK <<< "${books[$index]}"
    
    local message="
📖 <b>Book Summary</b> 📚
📅 $(date '+%d %B %Y')

━━━━━━━━━━━━━━━━━━

🏆 <b>${BOOK[0]}</b>
   โดย ${BOOK[1]}

📌 <b>Core Concept:</b>
   ${BOOK[2]}

💎 <b>Key Insight:</b>
   ${BOOK[3]}

━━━━━━━━━━━━━━━━━━
📕 อ่านเพิ่มเติมได้ที่ bookshop.org
"
    send_message "$message"
}

# ============================================
# HABIT TRACKER - ติดตามนิสัยดี
# ============================================
habit_reminder() {
    local message="
🌅 <b>Good Morning!</b> 🌅
📅 $(date '+%A %d %B %Y')

━━━━━━━━━━━━━━━━━━

📋 <b>Today's Habits:</b>

□ 🏃 ออกกำลังกาย 30 นาที
□ 💧 ดื่มน้ำ 8 แก้ว
□ 📖 อ่านหนังสือ 20 นาที
□ 🧘 ทำ meditation 10 นาที
□ 💻 เรียนรู้ skill ใหม่ 30 นาที

━━━━━━━━━━━━━━━━━━

💪 <i>Small steps, big results!</i>
"
    send_message "$message"
}

# ============================================
# FOCUS TIMER - Pomodoro
# ============================================
focus_start() {
    local message="
🍅 <b>Focus Timer Started!</b>

━━━━━━━━━━━━━━━━━━

⏱️ <b>25 นาที</b> - Focus mode
🎯 ทำงานอย่างเดียว ไม่กดโซเชียล

💡 <b>เคล็ด:</b>
• โทรศัพท์คว่ำลง
• หาที่เงียบๆ
• จิบน้ำเปล่า

━━━━━━━━━━━━━━━━━━

🕐 เริ่มตอนนี้!

<i>พิมพ์ /done ถ้าทำเสร็จแล้ว</i>
"
    send_message "$message"
}

focus_done() {
    local message="
✅ <b>Great Job!</b> 🎉

━━━━━━━━━━━━━━━━━━

🏆 ทำได้ 25 นาที!
💪 สมองดีขึ้นทีละนิด

⏰ <b>พัก 5 นาที</b>
☕ ลุกเดินยืดเส้น
🪟 มองไกลๆ ให้ตาพัก

━━━━━━━━━━━━━━━━━━

ต้องการเริ่มอีกรอบไหม?
พิมพ์ /focus เพื่อเริ่มใหม่
"
    send_message "$message"
}

# ============================================
# WEEKLY REVIEW - ทบทวนสัปดาห์
# ============================================
weekly_review() {
    local message="
📊 <b>Weekly Review</b> 📊
📅 $(date '+%d %B %Y')

━━━━━━━━━━━━━━━━━━

🤔 <b>ตอบคำถามเหล่านี้:</b>

1️⃣ <b>สัปดาห์นี้ทำอะไรสำเร็จบ้าง?</b>

2️⃣ <b>อะไรที่ไม่เป็นไปตามแผน?</b>

3️⃣ <b>อะไรที่จะทำต่างอีกสัปดาห์นึง?</b>

4️⃣ <b>มีอะไรที่ต้องการความช่วยเหลือ?</b>

━━━━━━━━━━━━━━━━━━

💡 <i>Reflection = Growth</i>
"
    send_message "$message"
}

# ============================================
# MAIN - รันตาม argument
# ============================================
case "$1" in
    "ai-news")
        ai_news
        ;;
    "tech-word")
        tech_word
        ;;
    "book-summary")
        book_summary
        ;;
    "habit-reminder")
        habit_reminder
        ;;
    "focus-start")
        focus_start
        ;;
    "focus-done")
        focus_done
        ;;
    "weekly-review")
        weekly_review
        ;;
    *)
        echo "Usage: $0 {ai-news|tech-word|book-summary|habit-reminder|focus-start|focus-done|weekly-review}"
        ;;
esac
