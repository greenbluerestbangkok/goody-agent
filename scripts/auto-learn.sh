#!/bin/bash
# auto-learn.sh — Extract learnings from Claude session and append to memory
# Called by Stop hook after each session

MEMORY_DIR="$HOME/.claude/projects/-Users-nattagid/memory"
TIMESTAMP=$(date '+%Y-%m-%d %H:%M')
SESSION_LOG="$HOME/.claude/session-learnings.log"

# บันทึก timestamp ของ session ที่จบ
echo "[$TIMESTAMP] Session ended" >> "$SESSION_LOG"

# Reminder ใน terminal
echo ""
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo "🧠 กู๊ดดี้ Session Complete — $TIMESTAMP"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo "พิมพ์ /self-improve เพื่ออัปเดต memory"
echo "พิมพ์ /ship เพื่อ push งานที่ทำ"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
