---
name: webapp-testing
description: ทดสอบ web applications ใช้ Playwright สำหรับ verify functionality, debug UI, capture screenshots และดู browser logs ใช้เมื่อต้องการทดสอบเว็บแอป หรือ automate browser actions
---

# Web Application Testing

## Overview

ใช้ Playwright สำหรับทดสอบ web applications

## Setup

```bash
pip install playwright
playwright install chromium
```

## Basic Playwright Script

```python
from playwright.sync_api import sync_playwright

with sync_playwright() as p:
    browser = p.chromium.launch(headless=True)
    page = browser.new_page()
    
    # Navigate and wait
    page.goto('http://localhost:3000')
    page.wait_for_load_state('networkidle')
    
    # Interact
    page.click('button#submit')
    page.fill('input[name="email"]', 'test@example.com')
    
    # Wait for result
    page.wait_for_selector('.result')
    
    # Screenshot
    page.screenshot(path='screenshot.png', full_page=True)
    
    browser.close()
```

## Server Management

### Using with_server.py

```bash
python scripts/with_server.py --server "npm run dev" --port 3000 -- python test.py
```

### Multiple Servers

```bash
python scripts/with_server.py \
  --server "cd backend && python server.py" --port 5000 \
  --server "npm run dev" --port 3000 \
  -- python test.py
```

## Common Patterns

### Element Discovery

```python
# Find elements
buttons = page.locator('button').all()
links = page.locator('a[href^="/"]').all()
forms = page.locator('form').all()

# Get text/content
title = page.locator('h1').text_content()
items = [el.text_content() for el in page.locator('.item').all()]

# Check visibility
is_visible = page.locator('.modal').is_visible()
is_enabled = page.locator('button').is_enabled()
```

### Interactions

```python
# Click
page.click('button#submit')
page.click('text=Submit', timeout=5000)

# Fill forms
page.fill('input[name="email"]', 'test@example.com')
page.select_option('select#country', 'Thailand')

# Hover
page.hover('.menu-item')

# Scroll
page.evaluate('window.scrollTo(0, document.body.scrollHeight)')
```

### Assertions

```python
# Check content
assert 'Success' in page.content()
assert page.locator('.error').count() == 0

# Check URL
assert '/dashboard' in page.url

# Screenshot comparison
page.screenshot(path='baseline.png')
```

## Navigation Patterns

```python
# Go to URL
page.goto('https://example.com')

# Click and wait
page.click('a[href="/page2"]')
page.wait_for_url('**/page2')

# Back/Forward
page.go_back()
page.go_forward()
```

## Waiting Strategies

```python
# Wait for selector
page.wait_for_selector('.loading', state='hidden')

# Wait for URL
page.wait_for_url('**/success')

# Wait for function
page.wait_for_function("document.querySelector('.count').textContent === '10'")

# Wait for network
page.wait_for_load_state('networkidle')

# Timeout
page.wait_for_selector('.element', timeout=10000)
```

## Console & Network

```python
# Capture console logs
logs = []
page.on('console', lambda msg: logs.append(f"{msg.type}: {msg.text}"))

# Capture network requests
requests = []
page.on('request', lambda req: requests.append(req.url))

# Block resources
page.route('**/*.{png,jpg,css}', lambda route: route.abort())

# Mock API
page.route('**/api/data', lambda route: route.fulfill(
    status=200,
    content_type='application/json',
    body='{"data": "mocked"}'
))
```

## Form Testing

```python
def test_login_form():
    page.goto('/login')
    
    # Fill form
    page.fill('input[name="email"]', 'user@example.com')
    page.fill('input[name="password"]', 'password123')
    
    # Submit
    page.click('button[type="submit"]')
    
    # Verify redirect
    page.wait_for_url('**/dashboard')
    
    # Verify success
    assert page.locator('.welcome-message').is_visible()
```

## Error Handling

```python
from playwright.sync_api import expect

try:
    page.click('button#nonexistent', timeout=2000)
except Exception as e:
    print(f"Error: {e}")
    page.screenshot(path='error.png')

# Using expect
expect(page.locator('.success')).to_be_visible(timeout=5000)
```

## Best Practices

1. **Wait for networkidle** - ก่อน inspect DOM บน dynamic apps
2. **Use descriptive selectors** - `text=`, `role=`, CSS, IDs
3. **Headless by default** - `headless=True`
4. **Close browser** - เสมอเมื่อเสร็จ
5. **Take screenshots** - สำหรับ debug

## Quick Reference

| Task | Code |
|------|------|
| Launch browser | `p.chromium.launch(headless=True)` |
| Navigate | `page.goto('url')` |
| Click | `page.click('selector')` |
| Fill | `page.fill('input', 'text')` |
| Screenshot | `page.screenshot(path='.png')` |
| Wait | `page.wait_for_load_state('networkidle')` |

## Dependencies

```bash
pip install playwright
playwright install chromium
```
