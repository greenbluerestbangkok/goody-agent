---
name: algorithmic-art
description: สร้าง algorithmic art ด้วย p5.js ใช้ seeded randomness และ interactive parameter exploration ใช้เมื่อต้องการ generative art, flow fields, particle systems หรือ computational aesthetics
---

# Algorithmic Art Skill

## Overview

สร้าง algorithmic philosophy แล้ว express ผ่าน p5.js code

## Process

1. สร้าง Algorithmic Philosophy
2. Express ด้วย p5.js code

## Algorithmic Philosophy Framework

### ตั้งชื่อ Movement

**"Organic Turbulence"** / **"Quantum Harmonics"** / **"Recursive Whispers"**

### Philosophy Structure

```
[Movement Name]

[Paragraph 1: Core Concept]
อธิบาย computational concept - emergence, chaos, order

[Paragraph 2: Mathematical Framework]
Mathematical relationships, noise functions, parameters

[Paragraph 3: Visual Emergence]
วิธีที่ visuals emerge จาก algorithm

[Paragraph 4: Craftsmanship]
Meticulous tuning, expert execution
```

## p5.js Implementation

### Basic Template

```html
<!DOCTYPE html>
<html>
<head>
  <script src="https://cdnjs.cloudflare.com/ajax/libs/p5.js/1.7.0/p5.min.js"></script>
  <style>
    body { margin: 0; overflow: hidden; background: #0a0a0f; }
    canvas { display: block; }
  </style>
</head>
<body>
<script>
let seed = 12345;
let params = {
  particleCount: 500,
  noiseScale: 0.002,
  colorA: '#667eea',
  colorB: '#764ba2',
  speed: 2
};

function setup() {
  createCanvas(windowWidth, windowHeight);
  randomSeed(seed);
  noiseSeed(seed);
  colorMode(HSB, 360, 100, 100, 100);
}

function draw() {
  // Your algorithm
}

function windowResized() {
  resizeCanvas(windowWidth, windowHeight);
}
</script>
</body>
</html>
```

## Seeded Randomness

```javascript
let seed = 12345;

function setup() {
  randomSeed(seed);
  noiseSeed(seed);
}

function draw() {
  let x = random(width);
  let y = random(height);
  let n = noise(x * 0.01, y * 0.01);
}
```

## Particle Systems

```javascript
class Particle {
  constructor() {
    this.pos = createVector(random(width), random(height));
    this.vel = p5.Vector.random2D().mult(random(1, 3));
    this.life = 255;
    this.hue = random(200, 300);
  }
  
  update() {
    // Flow field influence
    let angle = noise(this.pos.x * 0.01, this.pos.y * 0.01) * TWO_PI * 4;
    let force = p5.Vector.fromAngle(angle);
    this.vel.add(force);
    this.vel.limit(2);
    this.pos.add(this.vel);
    this.life -= 1;
  }
  
  display() {
    stroke(this.hue, 80, 90, this.life);
    point(this.pos.x, this.pos.y);
  }
}
```

## Flow Fields

```javascript
let particles = [];
let noiseScale = 0.002;

function setup() {
  createCanvas(windowWidth, windowHeight);
  colorMode(HSB, 360, 100, 100, 100);
  randomSeed(42);
  noiseSeed(42);
  
  for (let i = 0; i < 1000; i++) {
    particles.push(new Particle());
  }
}

function draw() {
  background(0, 0, 10, 10);
  
  for (let p of particles) {
    // Get angle from noise
    let angle = noise(p.pos.x * noiseScale, p.pos.y * noiseScale) * TWO_PI * 4;
    let force = p5.Vector.fromAngle(angle);
    force.mult(0.1);
    p.vel.add(force);
    p.vel.limit(2);
    p.pos.add(p.vel);
    
    // Draw
    stroke(200, 50, 90, 50);
    point(p.pos.x, p.pos.y);
    
    // Reset if out of bounds
    if (p.pos.x < 0 || p.pos.x > width || p.pos.y < 0 || p.pos.y > height) {
      p.pos.set(random(width), random(height));
    }
  }
}
```

## Noise Patterns

```javascript
function draw() {
  loadPixels();
  for (let x = 0; x < width; x++) {
    for (let y = 0; y < height; y++) {
      let n = noise(x * 0.01, y * 0.01, frameCount * 0.01);
      let bright = map(n, 0, 1, 0, 255);
      let index = (x + y * width) * 4;
      pixels[index] = bright;
      pixels[index + 1] = bright;
      pixels[index + 2] = bright;
    }
  }
  updatePixels();
}
```

## Recursive Patterns

```javascript
function setup() {
  createCanvas(800, 800);
  noLoop();
}

function draw() {
  background(0);
  stroke(255);
  noFill();
  recursiveCircle(width/2, height/2, 380, 6);
}

function recursiveCircle(x, y, r, depth) {
  if (depth <= 0) return;
  
  // Add slight variation
  let offset = random(-5, 5);
  
  ellipse(x + offset, y + offset, r * 2, r * 2);
  
  // Recursive calls
  let newR = r * 0.4;
  recursiveCircle(x - r * 0.5, y - r * 0.5, newR, depth - 1);
  recursiveCircle(x + r * 0.5, y - r * 0.5, newR, depth - 1);
  recursiveCircle(x, y + r * 0.3, newR * 1.5, depth - 1);
}
```

## Voronoi Tessellation

```javascript
let points = [];

function setup() {
  createCanvas(800, 800);
  for (let i = 0; i < 50; i++) {
    points.push({ x: random(width), y: random(height) });
  }
  noLoop();
}

function draw() {
  loadPixels();
  for (let x = 0; x < width; x++) {
    for (let y = 0; y < height; y++) {
      let minDist = Infinity;
      let closest = 0;
      
      for (let i = 0; i < points.length; i++) {
        let d = dist(x, y, points[i].x, points[i].y);
        if (d < minDist) {
          minDist = d;
          closest = i;
        }
      }
      
      let c = color((closest * 30) % 360, 70, 90);
      let index = (x + y * width) * 4;
      pixels[index] = red(c);
      pixels[index + 1] = green(c);
      pixels[index + 2] = blue(c);
    }
  }
  updatePixels();
  
  // Draw points
  fill(255);
  noStroke();
  for (let p of points) {
    ellipse(p.x, p.y, 5, 5);
  }
}
```

## Interactive Controls

```javascript
let params = {
  count: 200,
  speed: 2,
  noiseScale: 0.005
};

function setup() {
  createCanvas(windowWidth, windowHeight);
  
  // Create sliders
  createSlider('Count', 50, 500, params.count, (v) => params.count = v);
  createSlider('Speed', 0.5, 5, params.speed, (v) => params.speed = v);
  createSlider('Noise Scale', 0.001, 0.02, params.noiseScale, (v) => params.noiseScale = v);
}

function createSlider(label, min, max, val, callback) {
  let div = createDiv(label + ': ');
  let slider = createSlider(min, max, val);
  slider.input(() => callback(parseFloat(slider.value())));
  div.child(slider);
  div.style('color', 'white');
}
```

## Download & Save

```javascript
function keyPressed() {
  if (key === 's' || key === 'S') {
    saveCanvas('artwork_' + millis(), 'png');
  }
}

function mousePressed() {
  saveCanvas('artwork_' + Date.now(), 'png');
}
```

## Best Practices

1. **Seeded randomness** - ผลลัพธ์เดิมจาก seed เดิม
2. **Parameter controls** - sliders สำหรับ exploration
3. **Smooth performance** - ใช้ noLoop()/loop() อย่างเหมาะสม
4. **Canvas sizing** - handle window resize

## Critical Rules

- **Meticulous tuning** - ทุก parameter ต้อง intentional
- **Emergent beauty** - ไม่ใช่ random noise
- **Reproducible** - seed ต้อง work
- **Interactive** - ให้ user explore

## Dependencies

```html
<script src="https://cdnjs.cloudflare.com/ajax/libs/p5.js/1.7.0/p5.min.js"></script>
```
