#!/bin/bash
# daily-standup.sh — รัน claude headlessly เพื่อ daily standup report
# Called by LaunchAgent ทุกเช้า 9:00

LOG="$HOME/.claude/logs/standup-$(date '+%Y-%m-%d').md"
mkdir -p "$HOME/.claude/logs"

# Scan projects
PROJECT_STATUS=$($HOME/.claude/scripts/scan-projects.sh)

# Run claude headlessly
PROMPT="คุณคือกู๊ดดี้ ดู project status นี้แล้วสรุป standup report สั้นๆ เป็นภาษาไทย:

$PROJECT_STATUS

รายงาน:
1. โปรเจกต์ไหนมี uncommitted changes (ต้อง commit)
2. โปรเจกต์ไหน active มากสุด (commit ล่าสุด)
3. งานเร่งด่วนที่ควรทำวันนี้

ตอบกระชับ ไม่เกิน 10 บรรทัด"

echo "# Daily Standup — $(date '+%Y-%m-%d %A')" > "$LOG"
echo "" >> "$LOG"
echo "$PROJECT_STATUS" >> "$LOG"
echo "---" >> "$LOG"
echo "" >> "$LOG"

claude -p "$PROMPT" >> "$LOG" 2>&1

# macOS notification
osascript -e "display notification \"Standup ready! Check ~/.claude/logs/\" with title \"กู๊ดดี้ Good Morning\" sound name \"Ping\"" 2>/dev/null || true

echo "Standup saved to: $LOG"
