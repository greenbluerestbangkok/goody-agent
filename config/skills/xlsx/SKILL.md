---
name: xlsx
description: สร้าง แก้ไข อ่านไฟล์ Excel (.xlsx, .csv, .tsv) ใช้เมื่อผู้ใช้พูดถึง spreadsheet, Excel, xlsx, csv หรือต้องการทำงานกับข้อมูลตาราง
---

# XLSX Skill - การสร้างและแก้ไข Spreadsheet

## Quick Reference

| Task | Tool |
|------|------|
| Data analysis | pandas |
| Formulas/Formatting | openpyxl |
| Simple export | pandas.to_excel() |

## Setup

```bash
pip install openpyxl pandas
```

## Creating New Files

```python
from openpyxl import Workbook
from openpyxl.styles import Font, PatternFill, Alignment, Border, Side
from openpyxl.utils import get_column_letter

wb = Workbook()
ws = wb.active
ws.title = "Sheet1"

# Styles
header_fill = PatternFill("solid", fgColor="4472C4")
header_font = Font(bold=True, color="FFFFFF")
thin_border = Border(
    left=Side(style='thin'),
    right=Side(style='thin'),
    top=Side(style='thin'),
    bottom=Side(style='thin')
)

# Headers
headers = ["No", "Name", "Value", "Status"]
for col, header in enumerate(headers, 1):
    cell = ws.cell(row=1, column=col, value=header)
    cell.fill = header_fill
    cell.font = header_font
    cell.alignment = Alignment(horizontal="center")
    cell.border = thin_border

# Data with formulas
data = [["001", "Item A", 1000, "Active"]]
for row_idx, row_data in enumerate(data, 2):
    for col_idx, value in enumerate(row_data, 1):
        ws.cell(row=row_idx, column=col_idx, value=value)

# Formula
ws["D2"] = "=IF(C2>500,\"High\",\"Low\")"
ws["C3"] = "=SUM(C2:C2)"

# Column widths
for col in range(1, 5):
    ws.column_dimensions[get_column_letter(col)].width = 15

wb.save("output.xlsx")
```

## Reading Data

```python
import pandas as pd

# Read all sheets
all_sheets = pd.read_excel("file.xlsx", sheet_name=None)

# Read specific sheet
df = pd.read_excel("file.xlsx", sheet_name="Sheet1")

# Analyze
print(df.head())
print(df.info())
print(df.describe())
```

## Excel Formulas (Best Practice)

### Always Use Formulas

```python
# ✅ CORRECT - Use Excel formulas
ws["B10"] = "=SUM(B2:B9)"
ws["C5"] = "=(C4-C2)/C2"
ws["D20"] = "=AVERAGE(D2:D19)"

# ❌ WRONG - Hardcoding calculated values
total = 5000
ws["B10"] = total
```

## Financial Model Standards

### Color Coding

| Color | Meaning |
|-------|---------|
| Blue text (0,0,255) | Hardcoded inputs |
| Black text (0,0,0) | Formulas/calculations |
| Green text (0,128,0) | Links from other worksheets |
| Yellow background | Key assumptions |

### Number Formatting

```python
# Currency with units in header
ws["A1"] = "Revenue ($mm)"

# Zeros as dash
ws["B2"].number_format = '$#,##0;($#,##0);-'

# Percentages
ws["C3"].number_format = '0.0%'

# Negatives in parentheses
ws["D4"].number_format = '#,##0;(#,##0)'
```

## Common Patterns

### VLOOKUP / XLOOKUP
```python
ws["F2"] = "=VLOOKUP(E2,$A$2:$C$100,2,FALSE)"
```

### IF with conditions
```python
ws["G2"] = '=IF(D2>1000,"High",IF(D2>500,"Medium","Low"))'
```

### SUMIF / COUNTIF
```python
ws["H2"] = "=SUMIF(A:A,\"Active\",C:C)"
```

## Editing Existing Files

```python
from openpyxl import load_workbook

wb = load_workbook("existing.xlsx")
ws = wb.active

# Modify
ws["A1"] = "New Value"
ws.insert_rows(2)
ws.delete_cols(3)

# Add new sheet
new_ws = wb.create_sheet("NewSheet")

wb.save("modified.xlsx")
```

## Recalculate Formulas

```bash
python scripts/recalc.py output.xlsx
```

## Data Validation

```python
from openpyxl.worksheet.datavalidation import DataValidation

dv = DataValidation(type="list", formula1='"Active,Inactive,Pending"', allow_blank=True)
ws.add_data_validation(dv)
dv.add(ws["D2:D100"])
```

## Conditional Formatting

```python
from openpyxl.formatting.rule import ColorScaleRule, DataBarRule

# Color scale
ws.conditional_formatting.add(
    "C2:C100",
    ColorScaleRule(start_type="min", start_color="F8696B",
                   mid_type="percentile", mid_value=50, mid_color="FFEB84",
                   end_type="max", end_color="63BE7B")
)

# Data bars
ws.conditional_formatting.add(
    "D2:D100",
    DataBarRule(showValue=True, color="638EC6")
)
```

## Critical Rules

- **ใช้ Formulas เสมอ** - ห้าม hardcode ค่าที่คำนวณ
- **Zero formula errors** - ตรวจสอบ #REF!, #DIV/0!, #VALUE!
- **Document sources** - ระบุแหล่งข้อมูลสำหรับ hardcoded values
- **Professional font** - Arial, Times New Roman

## Dependencies

- `pip install openpyxl pandas`
