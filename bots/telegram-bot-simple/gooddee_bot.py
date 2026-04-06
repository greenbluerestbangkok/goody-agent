#!/usr/bin/env python3
"""
GoodDee Telegram Bot
Simple AI assistant powered by Claude/Qwen/Gemini
"""

import os
import sys
import json
import requests
from dotenv import load_dotenv

# Load environment
load_dotenv(os.path.expanduser("~/.claude/.env"))

# API Keys
ANTHROPIC_API_KEY = os.getenv("ANTHROPIC_API_KEY", "")
GEMINI_API_KEY = os.getenv("GEMINI_API_KEY", "")
BOT_TOKEN = os.getenv("TELEGRAM_BOT_TOKEN", "")

# API Endpoints
CLAUDE_API = "https://api.anthropic.com/v1/messages"
GEMINI_API = "https://generativelanguage.googleapis.com/v1beta/models/gemini-2.0-flash:generateContent"


class GoodDeeBot:
    def __init__(self, token):
        self.token = token
        self.api_url = f"https://api.telegram.org/bot{token}"
        self.offset = 0

    def get_updates(self):
        """Get new messages"""
        url = f"{self.api_url}/getUpdates"
        params = {"offset": self.offset, "timeout": 30}
        response = requests.get(url, params=params, timeout=35)
        return response.json().get("result", [])

    def send_message(self, chat_id, text, parse_mode="Markdown"):
        """Send message to chat"""
        url = f"{self.api_url}/sendMessage"
        data = {
            "chat_id": chat_id,
            "text": text[:4096],  # Telegram limit
            "parse_mode": parse_mode,
        }
        requests.post(url, json=data)

    def call_claude(self, message, chat_id):
        """Call Claude API"""
        if not ANTHROPIC_API_KEY:
            return "❌ Claude API key not configured. Set ANTHROPIC_API_KEY in ~/.claude/.env"

        headers = {
            "x-api-key": ANTHROPIC_API_KEY,
            "anthropic-version": "2023-06-01",
            "content-type": "application/json",
        }

        # Build conversation context
        system = """You are GoodDee (กู๊ดดี้), a helpful AI assistant. 
You communicate in Thai and English. Be friendly, proactive, and efficient.
Never ask repetitive questions. If you know the answer, just do it."""

        data = {
            "model": "claude-sonnet-4-20250514",
            "max_tokens": 1024,
            "system": system,
            "messages": [{"role": "user", "content": message}],
        }

        try:
            response = requests.post(CLAUDE_API, headers=headers, json=data, timeout=60)
            result = response.json()

            if "content" in result:
                return result["content"][0]["text"]
            elif "error" in result:
                return f"❌ Error: {result['error']}"
            else:
                return f"❌ Unknown error: {result}"
        except Exception as e:
            return f"❌ Connection error: {str(e)}"

    def call_gemini(self, message):
        """Call Gemini API"""
        if not GEMINI_API_KEY:
            return "❌ Gemini API key not configured"

        url = f"{GEMINI_API}?key={GEMINI_API_KEY}"
        data = {"contents": [{"parts": [{"text": message}]}]}

        try:
            response = requests.post(url, json=data, timeout=30)
            result = response.json()

            if "candidates" in result:
                return result["candidates"][0]["content"]["parts"][0]["text"]
            else:
                return f"❌ Error: {result.get('error', {}).get('message', 'Unknown')}"
        except Exception as e:
            return f"❌ Error: {str(e)}"

    def handle_command(self, update):
        """Handle /commands"""
        text = update.get("message", {}).get("text", "")
        chat_id = update["message"]["chat"]["id"]

        if text.startswith("/start"):
            self.send_message(
                chat_id,
                "🤖 *GoodDee Bot*\n\n"
                "สวัสดี! ฉันคือกู๊ดดี้ AI assistant\n\n"
                "Commands:\n"
                "/help - แสดง help\n"
                "/ai <message> - ถาม AI\n"
                "/claude - ใช้ Claude\n"
                "/gemini - ใช้ Gemini",
            )
        elif text.startswith("/help"):
            self.send_message(
                chat_id,
                "📖 *Help*\n\n"
                "/start - เริ่มต้น\n"
                "/help - แสดง help\n"
                "/ai <ข้อความ> - ถาม AI (default: Claude)\n"
                "/claude <ข้อความ> - ใช้ Claude\n"
                "/gemini <ข้อความ> - ใช้ Gemini",
            )
        elif text.startswith("/ai ") or text.startswith("/claude "):
            message = text.split(" ", 1)[1] if " " in text else ""
            self.send_message(chat_id, "🤖 กำลังคิด...")
            response = self.call_claude(message, chat_id)
            self.send_message(chat_id, f"*{response}*")
        elif text.startswith("/gemini "):
            message = text.split(" ", 1)[1] if " " in text else ""
            response = self.call_gemini(message)
            self.send_message(chat_id, response)
        else:
            # Default: treat as AI question
            self.send_message(chat_id, "🤖 กำลังคิด...")
            response = self.call_claude(text, chat_id)
            self.send_message(chat_id, f"*{response}*")

    def run(self):
        """Main loop"""
        print("🤖 GoodDee Bot started!")
        print(f"Token: {self.token[:10]}...")
        print("Waiting for messages...")

        while True:
            try:
                updates = self.get_updates()

                for update in updates:
                    self.offset = update["update_id"] + 1

                    if "message" in update and "text" in update["message"]:
                        self.handle_command(update)

            except KeyboardInterrupt:
                print("\n👋 Bot stopped")
                break
            except Exception as e:
                print(f"Error: {e}")
                continue


def main():
    if not BOT_TOKEN:
        print("❌ BOT_TOKEN not set!")
        print("1. Create bot: @BotFather → /newbot")
        print("2. Add token to ~/.claude/.env")
        sys.exit(1)

    bot = GoodDeeBot(BOT_TOKEN)
    bot.run()


if __name__ == "__main__":
    main()
