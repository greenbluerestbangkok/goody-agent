#!/bin/bash
# YouTube Transcript Bot - ดึงข้อความจากวิดีโอ

if [ -z "$1" ]; then
    echo "Usage: yt-transcribe.sh <YouTube_URL>"
    exit 1
fi

URL="$1"
OUTPUT_DIR="$HOME/Desktop/yt-transcripts"

mkdir -p "$OUTPUT_DIR"

# ดึง subtitle
echo "กำลังดึง subtitles..."
yt-dlp --write-sub --write-auto-sub --sub-langs th,en --skip-download --convert-subs srt -o "$OUTPUT_DIR/%(title)s" "$URL" 2>&1

# ดึง description
echo "กำลังดึง description..."
yt-dlp --print description -o "$OUTPUT_DIR/%(title)s.txt" "$URL" 2>&1

# แสดงผล
echo ""
echo "✅ เสร็จแล้ว! ไฟล์อยู่ที่: $OUTPUT_DIR"
ls -la "$OUTPUT_DIR" | tail -5
