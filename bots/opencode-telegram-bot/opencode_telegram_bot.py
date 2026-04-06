#!/usr/bin/env python3
"""
Goody Agent - Telegram Bot powered by OpenCode Server API
Uses Big-Pickle model without needing Claude API key
"""

import os
import sys
import json
import asyncio
import requests
from telegram import Update
from telegram.ext import Application, CommandHandler, MessageHandler, filters

OPENCODE_HOST = os.getenv("OPENCODE_HOST", "127.0.0.1")
OPENCODE_PORT = os.getenv("OPENCODE_PORT", "4096")
OPENCODE_PASSWORD = os.getenv("OPENCODE_SERVER_PASSWORD", "")
BOT_TOKEN = os.getenv("TELEGRAM_BOT_TOKEN", "")

BASE_URL = f"http://{OPENCODE_HOST}:{OPENCODE_PORT}"

session_id = None


def get_headers():
    headers = {"Content-Type": "application/json"}
    if OPENCODE_PASSWORD:
        headers["Authorization"] = f"Basic {OPENCODE_PASSWORD}"
    return headers


def check_server_health():
    try:
        resp = requests.get(
            f"{BASE_URL}/global/health", headers=get_headers(), timeout=5
        )
        return resp.status_code == 200
    except:
        return False


def create_session():
    global session_id
    try:
        resp = requests.post(
            f"{BASE_URL}/session", headers=get_headers(), json={}, timeout=30
        )
        if resp.status_code == 200:
            session_id = resp.json().get("id")
            return session_id
    except Exception as e:
        print(f"Error creating session: {e}")
    return None


def send_message(message: str) -> str:
    global session_id
    if not session_id:
        session_id = create_session()
    if not session_id:
        return "❌ ไม่สามารถเชื่อมต่อ OpenCode Server"

    try:
        resp = requests.post(
            f"{BASE_URL}/session/{session_id}/message",
            headers=get_headers(),
            json={"parts": [{"type": "text", "text": message}]},
            timeout=120,
        )
        if resp.status_code == 200:
            data = resp.json()
            parts = data.get("parts", [])
            for part in parts:
                if part.get("type") == "text":
                    return part.get("text", "")
            return "✅ ตอบกลับแล้ว"
        return f"❌ Error: {resp.status_code}"
    except Exception as e:
        return f"❌ Error: {str(e)}"


async def cmd_start(update: Update):
    if not check_server_health():
        await update.message.reply_text(
            "❌ OpenCode Server ไม่ทำงาน\n\n"
            "กรุณาตรวจสอบว่า OpenCode กำลังรันอยู่:\n"
            "```\nopencode serve\n```"
        )
        return

    await update.message.reply_text(
        "🤖 **Goody Agent** — พร้อมใช้งาน!\n\n"
        "ส่งข้อความมาสิ่งที่อยากให้ช่วย\n"
        "เช่น: 'ช่วยเขียน Python', 'สร้างเว็บ Next.js'"
    )


async def cmd_help(update: Update):
    await update.message.reply_text(
        "📖 **วิธีใช้ Goody Agent**\n\n"
        "1. พิมพ์ข้อความที่อยากให้ช่วย\n"
        "2. รอ Goody Agent ตอบ\n\n"
        "**ตัวอย่าง:**\n"
        "• 'ช่วยเขียนโค้ด Python'\n"
        "• 'สร้าง component React'\n"
        "• 'วิเคราะห์ข้อมูลนี้'"
    )


async def handle_message(update: Update):
    if not update.message or not update.message.text:
        return

    user_msg = update.message.text
    chat_id = update.message.chat_id

    await update.message.reply_text("🤖 กำลังคิด...")

    response = send_message(user_msg)

    await update.message.reply_text(response[:4096], parse_mode="Markdown")


async def main():
    if not BOT_TOKEN:
        print("❌ กรุณาตั้งค่า TELEGRAM_BOT_TOKEN")
        sys.exit(1)

    if not check_server_health():
        print("⚠️ OpenCode Server ไม่ทำงาน")
        print("   รัน: opencode serve")
        print("   หรือ ตั้งค่า OPENCODE_HOST, OPENCODE_PORT")

    app = Application.builder().token(BOT_TOKEN).build()

    app.add_handler(CommandHandler("start", cmd_start))
    app.add_handler(CommandHandler("help", cmd_help))
    app.add_handler(MessageHandler(filters.TEXT & ~filters.COMMAND, handle_message))

    print("🤖 Goody Agent Telegram Bot started!")
    print(f"📡 OpenCode Server: {BASE_URL}")
    print("💬 รอข้อความ...")

    await app.run_polling()


if __name__ == "__main__":
    asyncio.run(main())
