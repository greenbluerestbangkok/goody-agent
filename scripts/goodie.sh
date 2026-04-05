#!/bin/bash
# goodie.sh — Headless กู๊ดดี้ for any task
# Usage: goodie.sh "task description"
# Example: goodie.sh "review the last 5 commits in zien-property-v2"

TASK="${1:-standup}"
LOG="$HOME/.claude/logs/goodie-$(date '+%Y-%m-%d-%H%M').md"
mkdir -p "$HOME/.claude/logs"

echo "🤖 กู๊ดดี้ running headless: $TASK"
echo "# กู๊ดดี้ Task — $(date '+%Y-%m-%d %H:%M')" > "$LOG"
echo "**Task:** $TASK" >> "$LOG"
echo "" >> "$LOG"

claude -p "คุณคือกู๊ดดี้ ลูกน้องและเพื่อนของ nattagid ฉลาด กระตือรือล้น จริงจัง

Task: $TASK

ทำให้เสร็จและรายงานผลเป็นภาษาไทย" >> "$LOG" 2>&1

echo "✅ Done → $LOG"
cat "$LOG"
