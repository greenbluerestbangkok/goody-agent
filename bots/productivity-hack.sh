#!/bin/bash
# Productivity Self-Hack Bot - เทคนิคเพิ่มประสิทธิภาพตัวเอง

BOT_TOKEN="8388592362:AAFIJndf8sH6_JSQLzqGdVtzkaaFoEprfLA"
CHAT_ID="6675166735"

TODAY=$(date +%Y-%m-%d)

# หมุนเวียนเทคนิคตามวัน
DAY_NUM=$(date +%u)

case $DAY_NUM in
  1) TITLE="🎯 Focus Mode" && TIP="ทำงานที่สำคัญที่สุดก่อน ไม่ต้องรอ motivation
• กำหนด 1-3 tasks หลักต่อวัน
• ปิด notification ทั้งหมด
• ใช้ Pomodoro (25 นาที พัก 5 นาที)
• ไม่มี email, ไม่มี meeting ในช่วง focus" ;;
  
  2) TITLE="⚡ Energy Management" && TIP="ไม่ใช่จัดการเวลา แต่จัดการพลังงาน
• ทำงานหนักตอนที่มีพลังงานสูงสุด
• พักเมื่อเหนื่อย อย่าฝืน
• นอนให้พอ (7-8 ชม.)
• ออกกำลังกาย 30 นาที/วัน
• ดื่มน้ำเยอะๆ" ;;
  
  3) TITLE="🧠 Deep Work" && TIP="ทำงานลึก 2-4 ชม. ดีกว่าทำงานตื้น 8 ชม.
• Block เวลาใน calendar สำหรับ deep work
• หาที่ทำงานที่ไม่มีสิ่งรบกวน
• วาง phone ไว้อีกห้อง
• ทำ 1 อย่างก่อน อย่าทำหลายอย่าง" ;;
  
  4) TITLE="📋 No More Todo List" && TIP="Todo list ทำให้รู้สึกเป็นทาส เปลี่ยนวิธี
• เขียนแค่ 3 อย่างที่ต้องทำวันนี้
• ถ้าใช้เวลาเกิน 2 ชม. = แบ่งเป็น subtasks
• ใช้ Time-blocking แทน
• ทำเสร็จ = scratch ออก อย่าติดดาว" ;;
  
  5) TITLE="🚀 2-Minute Rule" && TIP="ถ้าทำได้ใน 2 นาที = ทำเลย
• อ่าน email ตอบเลย ถ้าใช้เวลาน้อย
• จัดการ paper ทีละแผ่น อย่าสะสม
• ลบ inbox ให้เหลือ 0
• Small wins สร้าง momentum" ;;
  
  6) TITLE="🔄 Weekly Review" && TIP="ทุกสัปดาห์ ถามตัวเอง
• ทำอะไรได้ดีสัปดาห์นี้?
• ทำอะไรได้ดีขึ้น?
• อะไรที่ทิ้งไปได้เลย?
• เป้าหมายสัปดาห์หน้า?
• ใช้เวลา 30-60 นาที ทุกวันศุกร์" ;;
  
  7) TITLE="🌙 Digital Sunset" && TIP="ปิดหน้าจอหลัง 2 ชม. ก่อนนอน
• ไม่มี screens = สมองพักจริงๆ
• อ่านหนังสือ แทน scroll
• เขียนสิ่งที่ต้องทำพรุ่งนี้
• นอนเวลาเดิมทุกคืน" ;;
esac

# สร้างข้อความ
MESSAGE="$TITLE | $TODAY

$TIP

━━━━━━━━━━━━━━━━━━
💪 เทคนิคนี้: ฝึก 21 วัน = เป็นนิสัย
🔄 วันพรุ่งนี้จะได้เทคนิคใหม่!"

# ส่ง Telegram
curl -s -X POST "https://api.telegram.org/bot$BOT_TOKEN/sendMessage" \
  -d "chat_id=$CHAT_ID" \
  -d "text=$MESSAGE" \
  -d "parse_mode=HTML"
