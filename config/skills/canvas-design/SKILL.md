---
name: canvas-design
description: สร้างงานออกแบบ visual art สวยงามในรูปแบบ PNG และ PDF ใช้ design philosophy ที่มีเอกลักษณ์ ใช้เมื่อต้องการสร้าง poster, artwork, design, หรือ visual piece
---

# Canvas Design Skill

## Overview

สร้าง visual art ที่ใช้ design philosophy เป็นพื้นฐาน

## Design Philosophy Framework

### ขั้นตอนที่ 1: สร้าง Design Philosophy

**ตั้งชื่อ Movement** (1-2 คำ):
- "Brutalist Joy"
- "Chromatic Silence"
- "Metabolist Dreams"

**Philosophy** (4-6 paragraphs):

```
[Movement Name]

[Paragraph 1: Core Philosophy]
อธิบายแนวคิดหลัก - อะไรคือสิ่งที่ movement นี้สื่อสาร?

[Paragraph 2: Visual Language]
ภาษาภาพ - รูปทรง สี พื้นที่ องค์ประกอบ

[Paragraph 3: Craftsmanship]
การสร้างงาน - ต้อง meticulous, labor-intensive, expert-level

[Paragraph 4: Execution]
การปฏิบัติ - ทุก element ต้อง perfect, intentional
```

### ตัวอย่าง Philosophy

**"Concrete Poetry"**
Communication through monumental form and bold geometry. Massive color blocks, sculptural typography (huge single words, tiny labels), Brutalist spatial divisions. Ideas expressed through visual weight and spatial tension, not explanation. Text as rare, powerful gesture - never paragraphs, only essential words integrated into the visual architecture.

**"Chromatic Language"**
Color as the primary information system. Geometric precision where color zones create meaning. Typography minimal - small sans-serif labels letting chromatic fields communicate. Josef Albers' interaction meets data visualization. Information encoded spatially and chromatically.

**"Analog Meditation"**
Quiet visual contemplation through texture and breathing room. Paper grain, ink bleeds, vast negative space. Japanese photobook aesthetic. Images breathe across pages. Text appears sparingly - short phrases, never explanatory blocks.

## Canvas Creation

### ใช้ reportlab สำหรับ PDF

```python
from reportlab.lib.pagesizes import letter, A4
from reportlab.pdfgen import canvas
from reportlab.lib.colors import HexColor
from reportlab.lib.units import inch
from reportlab.pdfbase import pdfmetrics
from reportlab.pdfbase.ttfonts import TTFont

# Page size
width, height = letter

# Create canvas
c = canvas.Canvas("design.pdf", pagesize=letter)

# Background
c.setFillColor(HexColor("#0a0a0f"))
c.rect(0, 0, width, height, fill=True, stroke=False)

# Gradient mesh effect (manual)
c.setFillColor(HexColor("#1a1a2e"))
c.circle(width * 0.2, height * 0.8, 200, fill=True)

c.setFillColor(HexColor("#16213e"))
c.circle(width * 0.8, height * 0.3, 250, fill=True)

# Typography
c.setFillColor(HexColor("#eaeaea"))
c.setFont("Helvetica-Bold", 120)
c.drawCentredString(width/2, height/2, "DESIGN")

# Subtle details
c.setStrokeColor(HexColor("#333333"))
c.setLineWidth(0.5)
for i in range(20):
    c.line(0, i * height/20, width, i * height/20)

c.save()
```

### ใช้ PIL/Pillow สำหรับ PNG

```python
from PIL import Image, ImageDraw, ImageFont
import random

# Canvas size
width, height = 2400, 3200

# Create image
img = Image.new('RGB', (width, height), '#0a0a0f')
draw = ImageDraw.Draw(img)

# Geometric shapes
colors = ['#667eea', '#764ba2', '#f093fb', '#f5576c']

# Layer 1: Gradient circles
for i, color in enumerate(colors):
    x = random.randint(0, width)
    y = random.randint(0, height)
    r = random.randint(100, 400)
    draw.ellipse([x-r, y-r, x+r, y+r], fill=color)

# Layer 2: Grid lines
for i in range(0, width, 50):
    draw.line([(i, 0), (i, height)], fill='#ffffff', width=1)
for i in range(0, height, 50):
    draw.line([(0, i), (width, i)], fill='#ffffff', width=1)

# Layer 3: Typography
try:
    font_large = ImageFont.truetype("Arial.ttf", 200)
    font_small = ImageFont.truetype("Arial.ttf", 40)
except:
    font_large = ImageFont.load_default()
    font_small = ImageFont.load_default()

draw.text((width/2, height/2), "ART", fill='#ffffff', font=font_large, anchor='mm')

img.save('design.png')
```

## Premium Techniques

### Glassmorphism

```python
def draw_glass_card(draw, x, y, w, h):
    # Semi-transparent background
    overlay = Image.new('RGBA', (w, h), (255, 255, 255, 30))
    img.paste(overlay, (x, y), overlay)
    
    # Subtle border
    draw.rectangle([x, y, x+w, y+h], outline=(255, 255, 255, 50), width=1)
```

### Noise Texture

```python
def add_noise(img, intensity=10):
    import random
    pixels = img.load()
    width, height = img.size
    for i in range(width):
        for j in range(height):
            r, g, b = pixels[i, j][:3]
            noise = random.randint(-intensity, intensity)
            r = max(0, min(255, r + noise))
            g = max(0, min(255, g + noise))
            b = max(0, min(255, b + noise))
            pixels[i, j] = (r, g, b)
```

### Mesh Gradient

```python
def mesh_gradient(width, height, colors):
    img = Image.new('RGB', (width, height))
    pixels = img.load()
    
    for y in range(height):
        for x in range(width):
            u, v = x / width, y / height
            # Blend colors based on position
            r = int(colors[0][0] * (1-u) * (1-v) + 
                   colors[1][0] * u * (1-v) +
                   colors[2][0] * (1-u) * v +
                   colors[3][0] * u * v)
            g = int(colors[0][1] * (1-u) * (1-v) + 
                   colors[1][1] * u * (1-v) +
                   colors[2][1] * (1-u) * v +
                   colors[3][1] * u * v)
            b = int(colors[0][2] * (1-u) * (1-v) + 
                   colors[1][2] * u * (1-v) +
                   colors[2][2] * (1-u) * v +
                   colors[3][2] * u * v)
            pixels[x, y] = (r, g, b)
    
    return img
```

## Design Principles

1. **Visual Philosophy**: สร้าง aesthetic worldview
2. **Minimal Text**: text น้อยที่สุด, essential only
3. **Spatial Expression**: ความหมายอยู่ใน design ไม่ใช่คำอธิบาย
4. **Expert Craftsmanship**: ทุก detail ต้อง perfect

## Critical Rules

- **ห้าม generic** - ต้องมีเอกลักษณ์
- **ห้าม AI slop** - ทุก element intentional
- **Craftsmanship** - ดูเหมือน labored over
- **Visual-first** - text เป็น accent ไม่ใช่หลัก

## Dependencies

```bash
pip install Pillow reportlab
```
