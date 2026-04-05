#!/bin/bash
# watch-errors.sh — Monitor project build errors and auto-suggest fixes
# Usage: watch-errors.sh [project-path]

PROJECT="${1:-$(pwd)}"
LOG="$HOME/.claude/logs/errors-$(date '+%Y-%m-%d').md"
mkdir -p "$HOME/.claude/logs"

echo "🔍 กู๊ดดี้ watching: $PROJECT"

# Run build/typecheck and capture errors
cd "$PROJECT"

if [ -f "package.json" ]; then
  # TypeScript check
  if grep -q "typescript" package.json 2>/dev/null; then
    echo "Running TypeScript check..."
    ERRORS=$(npx tsc --noEmit 2>&1 | grep "error TS" | head -20)

    if [ -n "$ERRORS" ]; then
      echo "## TypeScript Errors Found — $(date '+%H:%M')" >> "$LOG"
      echo "\`\`\`" >> "$LOG"
      echo "$ERRORS" >> "$LOG"
      echo "\`\`\`" >> "$LOG"

      # Ask Claude for fixes
      FIXES=$(claude -p "TypeScript errors ต่อไปนี้ แก้ยังไง (ตอบสั้นๆ เฉพาะ fix):
$ERRORS" 2>/dev/null)

      echo "### Suggested Fixes" >> "$LOG"
      echo "$FIXES" >> "$LOG"
      echo "" >> "$LOG"

      osascript -e "display notification \"TypeScript errors found! Check ~/.claude/logs/\" with title \"กู๊ดดี้ Error Watch\" sound name \"Basso\"" 2>/dev/null || true
      echo "⚠️ Errors found — fixes saved to $LOG"
    else
      echo "✅ No TypeScript errors"
    fi
  fi
fi
