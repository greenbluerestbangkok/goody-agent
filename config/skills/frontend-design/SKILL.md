---
name: frontend-design
description: สร้าง frontend interfaces ที่มีคุณภาพสูง หลีกเลี่ยง AI aesthetics ทั่วไป ใช้เมื่อต้องการสร้างเว็บ components, pages, landing pages, dashboards, React components หรือ UI ที่สวยงาม
---

# Frontend Design Skill

## Overview

สร้าง distinctive, production-grade frontend ที่หลีกเลี่ยง generic "AI slop" aesthetics

## Design Philosophy

ก่อนเขียนโค้ด ต้องตัดสินใจ:

### 1. กำหนด Direction
- **Purpose**: ปัญหาอะไร? ใครใช้?
- **Tone**: เลือก extreme - minimal หรือ maximalist, retro-futuristic หรือ brutalist
- **Differentiation**: อะไรที่ทำให้ UNFORGETTABLE?

### 2. Design Principles

```css
/* Premium Glassmorphism */
.premium-card {
  background: rgba(255, 255, 255, 0.05);
  backdrop-filter: blur(20px);
  border-radius: 24px;
  box-shadow: 0 25px 50px -12px rgba(0, 0, 0, 0.25);
  border: 1px solid rgba(255, 255, 255, 0.1);
}

/* Gradient Mesh Background */
.gradient-bg {
  background: 
    radial-gradient(at 40% 20%, hsla(28, 88%, 62%, 0.3) 0px, transparent 50%),
    radial-gradient(at 80% 0%, hsla(189, 100%, 56%, 0.2) 0px, transparent 50%),
    radial-gradient(at 0% 50%, hsla(355, 85%, 63%, 0.2) 0px, transparent 50%),
    #0f172a;
}

/* Premium Button */
.btn-premium {
  background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
  box-shadow: 0 10px 40px -10px rgba(102, 126, 234, 0.5);
  transition: all 0.3s cubic-bezier(0.4, 0, 0.2, 1);
}

.btn-premium:hover {
  transform: translateY(-2px);
  box-shadow: 0 20px 40px -10px rgba(102, 126, 234, 0.6);
}
```

## Typography

### Font Recommendations

```css
/* Display Fonts - สำหรับ Headings */
@import url('https://fonts.googleapis.com/css2?family=Playfair+Display:wght@400;700&family=Space+Grotesk:wght@400;700&family=Outfit:wght@400;700&family=Sora:wght@400;700&display=swap');

/* Premium Font Pairings */
.heading { font-family: 'Playfair Display', serif; }
.body { font-family: 'Outfit', sans-serif; }
.accent { font-family: 'Space Grotesk', sans-serif; }
```

## Color Systems

### Premium Palettes

```css
:root {
  /* Midnight Gold */
  --midnight: #0a0a0f;
  --gold: #d4af37;
  --gold-light: #f4e4bc;
  --surface: rgba(255, 255, 255, 0.03);
  
  /* Ocean Depths */
  --ocean-900: #0c1929;
  --ocean-500: #1e4d6b;
  --ocean-accent: #00d9ff;
  
  /* Warm Terracotta */
  --terra-900: #2d1f1a;
  --terra-500: #b85042;
  --terra-accent: #e7e8d1;
}
```

## Motion & Animation

```css
/* Staggered Reveal */
.animate-in {
  animation: fadeSlideUp 0.6s cubic-bezier(0.16, 1, 0.3, 1) forwards;
  opacity: 0;
}

@keyframes fadeSlideUp {
  from { opacity: 0; transform: translateY(30px); }
  to { opacity: 1; transform: translateY(0); }
}

/* Micro-interactions */
.hover-lift {
  transition: transform 0.3s cubic-bezier(0.4, 0, 0.2, 1),
              box-shadow 0.3s cubic-bezier(0.4, 0, 0.2, 1);
}
.hover-lift:hover {
  transform: translateY(-4px);
  box-shadow: 0 20px 40px -20px rgba(0, 0, 0, 0.3);
}

/* Gradient Shift */
.gradient-shift {
  background: linear-gradient(-45deg, #ee7752, #e73c7e, #23a6d5, #23d5ab);
  background-size: 400% 400%;
  animation: gradientShift 15s ease infinite;
}

@keyframes gradientShift {
  0% { background-position: 0% 50%; }
  50% { background-position: 100% 50%; }
  100% { background-position: 0% 50%; }
}
```

## Layout Patterns

### Premium Card Component

```jsx
function PremiumCard({ children, hover = true }) {
  return (
    <div className={`
      bg-white/[0.03] backdrop-blur-xl
      rounded-3xl shadow-2xl shadow-black/20
      border border-white/[0.05]
      ${hover ? 'hover:bg-white/[0.06] hover:shadow-gold/10 hover:-translate-y-1' : ''}
      transition-all duration-500
      p-8
    `}>
      {children}
    </div>
  );
}
```

### Glass Dashboard

```jsx
function Dashboard() {
  return (
    <div className="min-h-screen bg-[#0a0a0f] p-8">
      <div className="grid grid-cols-1 md:grid-cols-3 gap-6">
        {/* Stats Cards */}
        <div className="glass-card col-span-2 md:col-span-1">
          <div className="text-gold text-sm tracking-widest uppercase">Revenue</div>
          <div className="text-4xl font-bold text-white mt-2">$124,592</div>
          <div className="text-green-400 text-sm mt-1">+23.5% from last month</div>
        </div>
        
        {/* Chart Area */}
        <div className="glass-card col-span-2">
          {/* Chart content */}
        </div>
      </div>
    </div>
  );
}
```

## CSS Variables System

```css
:root {
  /* Spacing Scale */
  --space-1: 0.25rem;
  --space-2: 0.5rem;
  --space-4: 1rem;
  --space-8: 2rem;
  --space-16: 4rem;
  
  /* Border Radius */
  --radius-sm: 8px;
  --radius-md: 16px;
  --radius-lg: 24px;
  --radius-xl: 32px;
  --radius-full: 9999px;
  
  /* Shadows */
  --shadow-sm: 0 1px 2px rgba(0, 0, 0, 0.05);
  --shadow-md: 0 4px 6px -1px rgba(0, 0, 0, 0.1);
  --shadow-lg: 0 25px 50px -12px rgba(0, 0, 0, 0.25);
  --shadow-glow: 0 0 40px rgba(102, 126, 234, 0.3);
}
```

## Best Practices

1. **หลีกเลี่ยง**: Inter, Roboto, Arial, system fonts
2. **หลีกเลี่ยง**: Purple gradients on white
3. **ใช้**: CSS variables สำหรับ consistency
4. **ใช้**: Glassmorphism + backdrop-blur
5. **ใช้**: Premium shadows (ห้าม white borders)
6. **Animation**: Staggered reveals, smooth transitions

## Critical Rules

- **ไม่ใช้ white borders** - ใช้ rgba(255,255,255,0.05) แทน
- **Premium = Glass + Shadow + Blur**
- **Motion = Smooth cubic-bezier**
- **Spacing = Consistent scale**

## Dependencies (Optional)

```bash
npm install framer-motion
# or
npm install motion
```
