---
name: docx
description: สร้าง อ่าน แก้ไขไฟล์ Word (.docx) ใช้เมื่อผู้ใช้พูดถึง Word document, .docx, รายงาน, เอกสาร, memo, letter, template หรือต้องการสร้างเอกสารมืออาชีพที่มีหัวข้อ ตาราง เลขหน้า สารบัญ
---

# DOCX Skill - การสร้างและแก้ไขเอกสาร Word

## Overview

ไฟล์ .docx คือ ZIP archive ที่บรรจุ XML files

## Quick Reference

| Task | Approach |
|------|----------|
| อ่าน/วิเคราะห์ | `pandoc` หรือ unpack ดู raw XML |
| สร้างใหม่ | ใช้ `docx-js` - ดู Creating New Documents |
| แก้ไข existing | Unpack → edit XML → repack |

## Setup

```bash
npm install -g docx
```

## Creating New Documents

```javascript
const { Document, Packer, Paragraph, TextRun, Table, TableRow, TableCell,
        Header, Footer, AlignmentType, HeadingLevel, BorderStyle, WidthType,
        ShadingType, PageNumber, PageBreak } = require('docx');
const fs = require('fs');

const doc = new Document({
  styles: {
    default: { document: { run: { font: "Arial", size: 24 } } },
    paragraphStyles: [
      { id: "Heading1", name: "Heading 1", basedOn: "Normal", next: "Normal", quickFormat: true,
        run: { size: 32, bold: true, font: "Arial" },
        paragraph: { spacing: { before: 240, after: 240 }, outlineLevel: 0 } },
      { id: "Heading2", name: "Heading 2", basedOn: "Normal", next: "Normal", quickFormat: true,
        run: { size: 28, bold: true, font: "Arial" },
        paragraph: { spacing: { before: 180, after: 180 }, outlineLevel: 1 } },
    ]
  },
  numbering: {
    config: [
      { reference: "bullets",
        levels: [{ level: 0, format: "bullet", text: "•", alignment: AlignmentType.LEFT,
          style: { paragraph: { indent: { left: 720, hanging: 360 } } } }] },
      { reference: "numbers",
        levels: [{ level: 0, format: "decimal", text: "%1.", alignment: AlignmentType.LEFT,
          style: { paragraph: { indent: { left: 720, hanging: 360 } } } }] },
    ]
  },
  sections: [{
    properties: {
      page: {
        size: { width: 12240, height: 15840 },
        margin: { top: 1440, right: 1440, bottom: 1440, left: 1440 }
      }
    },
    headers: {
      default: new Header({ children: [new Paragraph({ children: [new TextRun("Header Text")] })] })
    },
    footers: {
      default: new Footer({ children: [new Paragraph({
        children: [new TextRun("Page "), new TextRun({ children: [PageNumber.CURRENT] })]
      })] })
    },
    children: [
      new Paragraph({ heading: HeadingLevel.HEADING_1, children: [new TextRun("หัวข้อใหญ่")] }),
      new Paragraph({ heading: HeadingLevel.HEADING_2, children: [new TextRun("หัวข้อย่อย")] }),
      new Paragraph({ children: [new TextRun("เนื้อหาหลัก")] }),
      new Paragraph({ numbering: { reference: "bullets", level: 0 },
        children: [new TextRun("Bullet item")] }),
      new Paragraph({ numbering: { reference: "numbers", level: 0 },
        children: [new TextRun("Numbered item")] }),
    ]
  }]
});

Packer.toBuffer(doc).then(buffer => fs.writeFileSync("output.docx", buffer));
```

## Page Sizes (DXA units)

| Paper | Width | Height |
|-------|-------|--------|
| US Letter | 12,240 | 15,840 |
| A4 | 11,906 | 16,838 |

## Tables

```javascript
const border = { style: BorderStyle.SINGLE, size: 1, color: "CCCCCC" };
const borders = { top: border, bottom: border, left: border, right: border };

new Table({
  width: { size: 9360, type: WidthType.DXA },
  columnWidths: [4680, 4680],
  rows: [
    new TableRow({
      children: [
        new TableCell({
          borders,
          width: { size: 4680, type: WidthType.DXA },
          shading: { fill: "D5E8F0", type: ShadingType.CLEAR },
          margins: { top: 80, bottom: 80, left: 120, right: 120 },
          children: [new Paragraph({ children: [new TextRun("Cell 1")] })]
        }),
        new TableCell({
          borders,
          width: { size: 4680, type: WidthType.DXA },
          margins: { top: 80, bottom: 80, left: 120, right: 120 },
          children: [new Paragraph({ children: [new TextRun("Cell 2")] })]
        })
      ]
    })
  ]
})
```

## Critical Rules

- **ตั้ง page size เสมอ** - docx-js default เป็น A4
- **ห้ามใช้ \n** - ใช้ Paragraph แยก
- **ห้ามใช้ unicode bullets** - ใช้ numbering config
- **PageBreak ต้องอยู่ใน Paragraph**
- **ใช้ WidthType.DXA เสมอ** - ไม่ใช้ PERCENTAGE

## Reading Content

```bash
# Extract text
pandoc document.docx -o output.md

# Convert to PDF
soffice --headless --convert-to pdf document.docx
```

## Dependencies

- `npm install -g docx`
- `pandoc`
- LibreOffice (สำหรับ convert เป็น PDF)
