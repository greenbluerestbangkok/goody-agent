---
name: pptx
description: สร้าง แก้ไข อ่านไฟล์ PowerPoint (.pptx) ใช้เมื่อผู้ใช้พูดถึง deck, slides, presentation, .pptx หรือต้องการสร้างสไลด์
---

# PPTX Skill - การสร้างและแก้ไข Presentation

## Quick Reference

| Task | Approach |
|------|----------|
| อ่าน/ดู content | `python -m markitdown` หรือ unpack |
| สร้างใหม่ | pptxgenjs |
| แก้ไข template | Unpack → edit XML → repack |

## Setup

```bash
npm install -g pptxgenjs
pip install markitdown
```

## Creating from Scratch

```javascript
const pptxgen = require("pptxgenjs");

async function createPresentation() {
  const pptx = new pptxgen();
  
  pptx.layout = "LAYOUT_16x9";
  pptx.author = "กู๊ดดี้";
  pptx.title = "Presentation Title";

  // Color palettes
  const colors = {
    primary: "1E2761",    // Navy
    secondary: "CADCFC",  // Ice blue
    accent: "FFFFFF"      // White
  };

  // Slide 1 - Title
  let slide = pptx.addSlide();
  slide.background = { color: colors.primary };
  slide.addText("หัวข้อ Presentation", {
    x: 0.5, y: 2.5, w: 9, h: 1,
    fontSize: 44, bold: true, color: colors.accent,
    fontFace: "Arial", align: "center"
  });
  slide.addText("คำอธิบายย่อ", {
    x: 0.5, y: 3.5, w: 9, h: 0.5,
    fontSize: 20, color: colors.secondary, align: "center"
  });

  // Slide 2 - Content
  slide = pptx.addSlide();
  slide.background = { color: "F5F5F5" };
  slide.addText("หัวข้อเนื้อหา", {
    x: 0.5, y: 0.3, w: 9, h: 0.7,
    fontSize: 32, bold: true, color: colors.primary
  });
  
  // Bullet list
  slide.addText([
    { text: "ข้อ 1", options: { bullet: true, breakLine: true } },
    { text: "ข้อ 2", options: { bullet: true, breakLine: true } },
    { text: "ข้อ 3", options: { bullet: true } }
  ], { x: 0.5, y: 1.2, w: 5, h: 3, fontSize: 18 });

  // Chart
  slide.addChart(pptx.ChartType.bar, [{
    name: "Series 1",
    labels: ["A", "B", "C"],
    values: [25, 35, 40]
  }], { x: 6, y: 1.2, w: 3.5, h: 2.5 });

  await pptx.writeFile({ fileName: "presentation.pptx" });
}

createPresentation();
```

## Design Tips

### Color Palettes

| Theme | Primary | Secondary | Accent |
|-------|---------|-----------|--------|
| Midnight Executive | `1E2761` | `CADCFC` | `FFFFFF` |
| Ocean Gradient | `065A82` | `1C7293` | `21295C` |
| Teal Trust | `028090` | `00A896` | `02C39A` |
| Warm Terracotta | `B85042` | `E7E8D1` | `A7BEAE` |

### Typography

| Element | Size |
|---------|------|
| Slide title | 36-44pt bold |
| Section header | 20-24pt bold |
| Body text | 14-16pt |
| Captions | 10-12pt muted |

### Layout Ideas

- Two-column (text + illustration)
- Icon + text rows
- 2x2 grid cards
- Large stat callouts (big numbers)
- Timeline/flow

## Reading Content

```bash
python -m markitdown presentation.pptx
```

## Convert to Images

```bash
soffice --headless --convert-to pdf output.pptx
pdftoppm -jpeg -r 150 output.pdf slide
```

## Critical Rules

- **อย่าสร้าง slides น่าเบื่อ** - ต้องมี visual element
- **ใช้ colors ที่ match topic** - ไม่ใช่ generic blue
- **หลีกเลี่ยง text-only slides**
- **Left-align body text** - center แค่ title
- **มี spacing ที่ดี** - 0.5" margins

## Dependencies

- `npm install -g pptxgenjs`
- `pip install markitdown Pillow`
- LibreOffice (สำหรับ convert เป็น PDF)
