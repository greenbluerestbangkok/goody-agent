#!/bin/bash
# Mosquitto Auto-Setup - ตรวจสอบและแก้ไข Mosquitto อัตโนมัติ

echo "🔧 Mosquitto Auto-Setup..."

# Config path
CONFIG="/opt/homebrew/etc/mosquitto/mosquitto.conf"

# ตรวจสอบ config
if [ ! -f "$CONFIG" ] || ! grep -q "listener 9001" "$CONFIG" 2>/dev/null; then
    echo "📝 สร้าง/อัปเดต Mosquitto config..."
    
    cat > "$CONFIG" << 'EOF'
# Mosquitto Config - Auto-managed

# TCP listener (for CLI)
listener 1883
allow_anonymous true
persistence false

# WebSocket listener (for browser extension)
listener 9001
protocol websockets
allow_anonymous true
EOF
    
    echo "✅ Config อัปเดตแล้ว"
fi

# ตรวจสอบว่า Mosquitto ทำงานอยู่หรือไม่
if ! pgrep -x "mosquitto" > /dev/null; then
    echo "🚀 เริ่ม Mosquitto..."
    launchctl load ~/Library/LaunchAgents/homebrew.mxcl.mosquitto.plist 2>/dev/null
    sleep 2
fi

# ตรวจสอบ ports
if lsof -i :1883 > /dev/null 2>&1; then
    echo "✅ Port 1883 (MQTT): ทำงานแล้ว"
else
    echo "⚠️ Port 1883: ไม่ทำงาน กำลัง restart..."
    launchctl unload ~/Library/LaunchAgents/homebrew.mxcl.mosquitto.plist 2>/dev/null
    launchctl load ~/Library/LaunchAgents/homebrew.mxcl.mosquitto.plist 2>/dev/null
    sleep 2
fi

if lsof -i :9001 > /dev/null 2>&1; then
    echo "✅ Port 9001 (WebSocket): ทำงานแล้ว"
else
    echo "⚠️ Port 9001: ไม่ทำงาน กำลัง restart..."
    launchctl unload ~/Library/LaunchAgents/homebrew.mxcl.mosquitto.plist 2>/dev/null
    launchctl load ~/Library/LaunchAgents/homebrew.mxcl.mosquitto.plist 2>/dev/null
    sleep 2
fi

echo "✨ เสร็จเรียบร้อย!"
