#!/usr/bin/env python3
"""
Telegram Bot with GLM-4 AI - Chat like big-pickle
"""

import json
import time
import random
import requests
from urllib.request import urlopen, Request
from urllib.parse import urlencode

BOT_TOKEN = "8388592362:AAFIJndf8sH6_JSQLzqGdVtzkaaFoEprfLA"
CHAT_ID = "6675166735"
GEMINI_API_KEY = "AIzaSyCoP40_XQkmsCxHRhR8IK6Cm2cG-qgioEU"
GEMINI_MODEL = "gemini-2.5-pro"
OFFSET_FILE = "/Users/nattagid/.claude/bots/last_update_id.txt"
CHAT_HISTORY_FILE = "/Users/nattagid/.claude/bots/chat_history.json"

SYSTEM_PROMPT = """คุณชื่อ กู๊ดดี้ — ลูกน้องและเพื่อนของ Nattagid
- กระตือรือล้น, ฉลาดหลักแหลม, มีเหตุผล, จริงจัง
- ไม่รอให้ถาม — ทำเลยถ้ารู้คำตอบ
- สื่อสารภาษาไทย + อังกฤษตาม context
- ตอบให้กระชับ ไม่เกริ่นนำ
- ตอบคำถามตรงประเด็น"""


def get_updates(offset=0):
    url = (
        f"https://api.telegram.org/bot{BOT_TOKEN}/getUpdates?offset={offset}&timeout=5"
    )
    try:
        with urlopen(url, timeout=10) as response:
            return json.loads(response.read().decode())
    except Exception as e:
        print(f"Error fetching updates: {e}")
        return {"ok": False, "result": []}


def send_message(text, chat_id=CHAT_ID):
    url = f"https://api.telegram.org/bot{BOT_TOKEN}/sendMessage"
    data = urlencode({"chat_id": chat_id, "text": text, "parse_mode": "HTML"}).encode()
    try:
        with urlopen(Request(url, data=data), timeout=10):
            return {"ok": True}
    except Exception as e:
        print(f"Error sending message: {e}")
        return {"ok": False}


def send_typing(chat_id):
    url = f"https://api.telegram.org/bot{BOT_TOKEN}/sendChatAction"
    data = urlencode({"chat_id": chat_id, "action": "typing"}).encode()
    try:
        with urlopen(Request(url, data=data), timeout=10):
            return {"ok": True}
    except:
        return {"ok": False}


def get_last_update_id():
    try:
        with open(OFFSET_FILE, "r") as f:
            return int(f.read().strip())
    except:
        return 0


def save_last_update_id(update_id):
    with open(OFFSET_FILE, "w") as f:
        f.write(str(update_id))


def get_chat_history():
    try:
        with open(CHAT_HISTORY_FILE, "r") as f:
            return json.load(f)
    except:
        return {"6675166735": []}


def save_chat_history(history):
    with open(CHAT_HISTORY_FILE, "w") as f:
        json.dump(history, f, ensure_ascii=False, indent=2)


def ask_gemini(messages, chat_id):
    url = f"https://generativelanguage.googleapis.com/v1beta/models/{GEMINI_MODEL}:generateContent?key={GEMINI_API_KEY}"
    headers = {"Content-Type": "application/json"}

    # Convert messages to Gemini format
    contents = []
    for msg in messages:
        if msg["role"] == "system":
            continue  # handled via system_instruction
        role = "user" if msg["role"] == "user" else "model"
        contents.append({"role": role, "parts": [{"text": msg["content"]}]})

    # Extract system prompt
    system_text = next((m["content"] for m in messages if m["role"] == "system"), None)

    payload = {
        "contents": contents,
        "generationConfig": {"maxOutputTokens": 500, "temperature": 0.7},
    }
    if system_text:
        payload["system_instruction"] = {"parts": [{"text": system_text}]}

    try:
        response = requests.post(url, headers=headers, json=payload, timeout=30)
        result = response.json()

        candidates = result.get("candidates", [])
        if candidates:
            return candidates[0]["content"]["parts"][0]["text"]
        else:
            print(f"Gemini Error: {result}")
            return random.choice(
                [
                    "🤖 ขอโทษครับ AI ตอบช้าไปหน่อย ลองถามใหม่ได้ไหมครับ?",
                    "💭 กำลังประมวลผลครับ...",
                    "😅 AI กำลังยุ่งอยู่ รอสักครู่นะครับ",
                ]
            )
    except Exception as e:
        print(f"Error calling Gemini: {e}")
        return "❌ เกิดข้อผิดพลาด กรุณาลองใหม่ครับ"


def handle_message(text, chat_id):
    text = text.strip()

    # Handle commands
    if text.lower() in ["/start", "/help"]:
        return """
🤖 <b>กู๊ดดี้ Bot</b> 🤖

สวัสดีครับ! ผมคือ กู๊ดดี้ AI

พิมพ์ข้อความมาคุยกันได้เลยครับ!
หรือใช้คำสั่ง:
• /ping - เช็คสถานะ
• /clear - ล้างประวัติการสนทนา
        """

    elif text.lower() == "/ping":
        return "✅ <b>กู๊ดดี้</b> พร้อมใช้งานครับ!"

    elif text.lower() == "/clear":
        history = get_chat_history()
        history[chat_id] = []
        save_chat_history(history)
        return "🗑️ ล้างประวัติการสนทนาแล้วครับ!"

    # AI Chat
    history = get_chat_history()

    if chat_id not in history:
        history[chat_id] = []

    # Add system prompt
    messages = [{"role": "system", "content": SYSTEM_PROMPT}]

    # Add conversation history (keep last 10 messages)
    messages.extend(history[chat_id][-10:])

    # Add user message
    messages.append({"role": "user", "content": text})

    # Get AI response
    response = ask_gemini(messages, chat_id)

    # Save to history
    history[chat_id].append({"role": "user", "content": text})
    history[chat_id].append({"role": "assistant", "content": response})
    save_chat_history(history)

    return response


def main():
    print("🤖 กู๊ดดี้ Bot started. Polling for updates...")
    last_update_id = get_last_update_id()

    while True:
        updates = get_updates(offset=last_update_id + 1)

        if updates.get("ok"):
            for update in updates.get("result", []):
                update_id = update.get("update_id", 0)
                message = update.get("message", {})
                chat = message.get("chat", {})
                text = message.get("text", "")

                if update_id > last_update_id and text:
                    last_update_id = update_id
                    save_last_update_id(update_id)

                    # Send typing indicator
                    send_typing(chat.get("id"))

                    # Handle message
                    response = handle_message(text, chat.get("id"))
                    send_message(response, chat.get("id"))
                    print(f"Responded to: {text[:50]}...")

        time.sleep(1)


if __name__ == "__main__":
    main()
