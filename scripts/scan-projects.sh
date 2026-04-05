#!/bin/bash
# scan-projects.sh — Scan all git repos and output project index
# Used by daily LaunchAgent and /standup skill

echo "# Project Index — $(date '+%Y-%m-%d %H:%M')"
echo ""

PROJECTS=(
  "/Users/nattagid/Code Project/Miss Wellness World Thailand Project/MWW|MWW|React+Supabase+Framer"
  "/Users/nattagid/Code Project/Zien Project/zien-property-v2|zien-property-v2|Next.js+Supabase+Radix"
  "/Users/nattagid/Code Project/Siam Araya Project/Siamaraya-Donation-Member|Siamaraya-Donation|Next.js+Supabase"
  "/Users/nattagid/Code Project/Siam Araya Project/can-do-ecommerce|can-do-ecommerce|Next.js+Supabase"
  "/Users/nattagid/Code Project/SAFETist Project/Farm Base Project/safetist-farm|safetist-farm|Astro+Cloudflare"
  "/Users/nattagid/Code Project/Good Prompt/thai-prompt-genius|thai-prompt-genius|React"
)

for entry in "${PROJECTS[@]}"; do
  IFS='|' read -r path name stack <<< "$entry"
  if [ -d "$path" ]; then
    last_commit=$(git -C "$path" log -1 --format="%ar — %s" 2>/dev/null || echo "no commits")
    branch=$(git -C "$path" branch --show-current 2>/dev/null || echo "unknown")
    uncommitted=$(git -C "$path" status --porcelain 2>/dev/null | wc -l | tr -d ' ')
    echo "## $name"
    echo "- Stack: $stack"
    echo "- Branch: $branch"
    echo "- Last commit: $last_commit"
    echo "- Uncommitted changes: $uncommitted files"
    echo ""
  fi
done
