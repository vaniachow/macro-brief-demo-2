---
name: frontend-design
description: Anthropic/Claude brand design system for generated HTML dashboards. Reference this skill when building self-contained HTML outputs.
---

# Frontend Design System — Anthropic Brand

When generating self-contained HTML files (dashboards, reports, visualizations), follow these design guidelines to maintain consistent Anthropic/Claude branding.

## External Resources

Always include these in `<head>`:

```html
<link rel="preconnect" href="https://fonts.googleapis.com">
<link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
<link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;500;600;700&family=Lora:ital,wght@0,400;0,500;0,600;1,400&family=JetBrains+Mono:wght@400;500&display=swap" rel="stylesheet">
<script src="https://cdn.jsdelivr.net/npm/chart.js"></script>
```

## Color Palette

```css
:root {
  /* Backgrounds */
  --bg-dark: #1a1a19;
  --bg-light: #faf9f5;
  --surface: #2a2a28;
  --surface-hover: #353533;
  --surface-alt: #3d3d3a;

  /* Text */
  --text-primary: #faf9f5;
  --text-secondary: #b0aea5;
  --text-muted: #807e76;

  /* Anthropic Accents */
  --accent: #d97757;          /* Primary — burnt orange */
  --accent-hover: #e08a6d;
  --accent-blue: #6a9bcc;
  --accent-green: #788c5d;

  /* Semantic */
  --positive: #788c5d;
  --negative: #c15f3c;
  --warning: #d4a843;

  /* Borders */
  --border: #3d3d3a;
  --border-hover: #555550;

  /* Gradients */
  --gradient-accent: linear-gradient(90deg, #d97757, #6a9bcc, #788c5d);
}
```

Use dark theme (`--bg-dark`) by default. The palette is warm and neutral — never cold blue.

## Typography

```css
body {
  font-family: 'Lora', Georgia, serif;
}
h1, h2, h3, h4, .metric-value, .nav-link, .label, th {
  font-family: 'Poppins', 'Segoe UI', Arial, sans-serif;
}
code, .mono, .data-value {
  font-family: 'JetBrains Mono', Consolas, monospace;
}
```

**Scale:**
- Page title: `1.8rem`, weight 700
- Section headers: `1.1rem`, weight 600
- Body text: `0.95rem`, weight 400
- Labels/captions: `0.8rem`, weight 500, uppercase, `letter-spacing: 0.05em`
- Metric values: `2rem`, weight 700, `font-family: Poppins`

## Component Patterns

### Metric Card (with hover lift and sparkline slot)

```css
.metric-card {
  background: var(--surface);
  border: 1px solid var(--border);
  border-radius: 8px;
  padding: 1.25rem;
  text-align: center;
  transition: transform 0.2s, border-color 0.2s, box-shadow 0.2s;
  cursor: pointer;
  text-decoration: none;
  display: block;
  color: inherit;
}
.metric-card:hover {
  transform: translateY(-2px);
  border-color: var(--accent);
  box-shadow: 0 4px 20px #d9775722;
}
.metric-card .label {
  color: var(--text-secondary);
  font-size: 0.8rem;
  text-transform: uppercase;
  letter-spacing: 0.05em;
  margin-bottom: 0.5rem;
}
.metric-card .value {
  font-size: 2rem;
  font-weight: 700;
  color: var(--accent);
  font-family: 'Poppins', sans-serif;
}
.metric-card .sparkline { margin: 0.5rem auto 0.25rem; }
.metric-card .trend { font-size: 0.85rem; }
```

Trend classes:
```css
.trend-up { color: var(--negative); }    /* Rising rates = orange/red */
.trend-down { color: var(--positive); }  /* Falling rates = green */
.trend-flat { color: var(--text-muted); }
```

### Alert Banner

```css
.alert-banner {
  background: linear-gradient(135deg, #d9775712, #d4a84318);
  border: 1px solid #d4a84355;
  border-radius: 8px;
  padding: 1rem 1.5rem;
  display: flex;
  align-items: center;
  gap: 0.75rem;
}
.alert-banner .icon { font-size: 1.3rem; }
.alert-banner .text {
  font-size: 0.95rem;
  color: var(--warning);
  font-weight: 500;
  font-family: 'Poppins', sans-serif;
}
.alert-banner a {
  color: var(--warning);
  text-decoration: underline;
  text-underline-offset: 3px;
}
```

### Data Table

```css
.rate-table {
  width: 100%;
  border-collapse: collapse;
  background: var(--surface);
  border-radius: 8px;
  overflow: hidden;
}
.rate-table th {
  background: var(--surface-alt);
  padding: 0.75rem 1rem;
  text-align: left;
  font-size: 0.8rem;
  text-transform: uppercase;
  letter-spacing: 0.05em;
  color: var(--text-secondary);
  font-family: 'Poppins', sans-serif;
}
.rate-table td {
  padding: 0.75rem 1rem;
  border-top: 1px solid var(--border);
  font-family: 'Lora', serif;
}
.rate-table tr { cursor: pointer; transition: background 0.15s; }
.rate-table tbody tr:hover { background: var(--surface-hover); }
.rate-table td:nth-child(2) {
  font-weight: 600;
  color: var(--accent);
  font-family: 'JetBrains Mono', monospace;
}
```

### Chart Container

```css
.chart-container {
  background: var(--surface);
  border: 1px solid var(--border);
  border-radius: 8px;
  padding: 1.5rem;
}
.chart-container h2 {
  font-size: 1.1rem;
  margin-bottom: 1rem;
  color: var(--text-secondary);
  font-family: 'Poppins', sans-serif;
}
```

Chart.js color palette for datasets:
```
Dataset 1: #d97757 (orange)
Dataset 2: #6a9bcc (blue)
Dataset 3: #d4a843 (gold)
Dataset 4: #788c5d (green)
Dataset 5: #b0aea5 (gray)
```

Chart.js axis/grid styling:
```javascript
scales: {
  x: { ticks: { color: '#b0aea5' }, grid: { color: '#3d3d3a33' } },
  y: { ticks: { color: '#b0aea5' }, grid: { color: '#3d3d3a33' } }
}
plugins: {
  legend: { labels: { color: '#b0aea5', usePointStyle: true, font: { family: 'Poppins' } } }
}
```

### Section Panel

```css
.section {
  background: var(--surface);
  border: 1px solid var(--border);
  border-radius: 8px;
  padding: 1.5rem;
}
.section h2 {
  font-size: 1.1rem;
  color: var(--accent);
  font-family: 'Poppins', sans-serif;
  display: flex;
  align-items: center;
  gap: 0.5rem;
}
.section p {
  font-family: 'Lora', serif;
  font-size: 0.95rem;
  color: var(--text-primary);
  line-height: 1.7;
}
```

### Outlook Cards

```css
.outlook-card {
  background: var(--surface);
  border-radius: 8px;
  padding: 1.25rem;
}
.outlook-card.base { border: 1px solid var(--accent-blue); }
.outlook-card.upside { border: 1px solid var(--positive); }
.outlook-card.downside { border: 1px solid var(--negative); }
.outlook-card h3 {
  font-size: 0.95rem;
  font-family: 'Poppins', sans-serif;
}
.outlook-card.base h3 { color: var(--accent-blue); }
.outlook-card.upside h3 { color: var(--positive); }
.outlook-card.downside h3 { color: var(--negative); }
.outlook-card p { color: var(--text-secondary); font-size: 0.9rem; font-family: 'Lora', serif; }
```

### Links

```css
a { color: var(--accent); text-decoration: none; }
a:hover {
  text-decoration: underline;
  text-underline-offset: 3px;
  text-decoration-color: var(--accent);
}
```

## Interactive Enhancements

### Sparklines (inline SVG)

Render a small SVG sparkline (120x30) in each metric card showing the last 10 observations. No library needed.

```javascript
function sparkline(values, color = '#d97757') {
  const w = 120, h = 30, pad = 2;
  const min = Math.min(...values), max = Math.max(...values);
  const range = max - min || 1;
  const points = values.map((v, i) =>
    `${pad + (i / (values.length - 1)) * (w - 2 * pad)},${pad + (1 - (v - min) / range) * (h - 2 * pad)}`
  ).join(' ');
  return `<svg class="sparkline" width="${w}" height="${h}" viewBox="0 0 ${w} ${h}">
    <polyline points="${points}" fill="none" stroke="${color}" stroke-width="1.5" stroke-linecap="round" stroke-linejoin="round"/>
    <circle cx="${pad + (w - 2 * pad)}" cy="${pad + (1 - (values[values.length - 1] - min) / range) * (h - 2 * pad)}" r="2.5" fill="${color}"/>
  </svg>`;
}
```

### Animated Number Counters

```javascript
function animateCounters() {
  document.querySelectorAll('[data-target]').forEach(el => {
    const target = parseFloat(el.dataset.target);
    const decimals = (el.dataset.target.split('.')[1] || '').length;
    const duration = 800;
    const start = performance.now();
    function update(now) {
      const elapsed = now - start;
      const progress = Math.min(elapsed / duration, 1);
      const eased = 1 - Math.pow(1 - progress, 3);
      el.textContent = (target * eased).toFixed(decimals) + '%';
      if (progress < 1) requestAnimationFrame(update);
    }
    requestAnimationFrame(update);
  });
}
window.addEventListener('load', animateCounters);
```

### Scroll Fade-In

```javascript
if (!window.matchMedia('(prefers-reduced-motion: reduce)').matches) {
  const observer = new IntersectionObserver(entries => {
    entries.forEach(e => {
      if (e.isIntersecting) {
        e.target.classList.add('visible');
        observer.unobserve(e.target);
      }
    });
  }, { threshold: 0.1 });
  document.querySelectorAll('.fade-in').forEach(el => observer.observe(el));
}
```

```css
.fade-in {
  opacity: 0;
  transform: translateY(16px);
  transition: opacity 0.5s ease, transform 0.5s ease;
}
.fade-in.visible {
  opacity: 1;
  transform: translateY(0);
}
@media (prefers-reduced-motion: reduce) {
  .fade-in { opacity: 1; transform: none; transition: none; }
}
```

### Sticky Navigation Bar

```css
.sticky-nav {
  position: sticky;
  top: 0;
  z-index: 100;
  background: #1a1a19ee;
  backdrop-filter: blur(8px);
  border-bottom: 1px solid var(--border);
  padding: 0.5rem 0;
  margin: 0 -2rem;
  padding-left: 2rem;
  padding-right: 2rem;
}
.sticky-nav a {
  font-family: 'Poppins', sans-serif;
  font-size: 0.8rem;
  color: var(--text-secondary);
  text-decoration: none;
  padding: 0.35rem 0.75rem;
  border-radius: 4px;
  transition: color 0.2s, background 0.2s;
}
.sticky-nav a:hover { color: var(--text-primary); }
.sticky-nav a.active {
  color: var(--accent);
  background: #d9775715;
}
```

### Pulse Dot (live indicator)

```css
.pulse-dot {
  display: inline-block;
  width: 8px;
  height: 8px;
  background: var(--positive);
  border-radius: 50%;
  margin-left: 0.5rem;
  vertical-align: middle;
  animation: pulse 2s ease-in-out infinite;
}
@keyframes pulse {
  0%, 100% { box-shadow: 0 0 0 0 #788c5d88; }
  50% { box-shadow: 0 0 0 6px #788c5d00; }
}
```

### Gradient Accent Line

```css
.accent-line {
  height: 3px;
  background: var(--gradient-accent);
  border-radius: 2px;
  margin-bottom: 2rem;
}
```

## Print Styles

```css
@media print {
  body { background: #fff; color: #141413; padding: 1rem; }
  .sticky-nav { display: none; }
  .metric-card, .section, .chart-container, .outlook-card, .rate-table {
    background: #fff;
    border-color: #e8e6dc;
    box-shadow: none;
  }
  .metric-card .value, .rate-table td:nth-child(2) { color: #c15f3c; }
  .section h2 { color: #c15f3c; }
  .accent-line { print-color-adjust: exact; -webkit-print-color-adjust: exact; }
  .fade-in { opacity: 1 !important; transform: none !important; }
  a { color: #141413; text-decoration: underline; }
  a::after { content: " (" attr(href) ")"; font-size: 0.75rem; color: #807e76; }
}
```

## Rules

1. **Single file** — all CSS inline in `<style>`, all JS inline in `<script>`. No external files except Google Fonts and Chart.js CDN.
2. **Dark theme default** — warm charcoal (`#1a1a19`), never cold blue.
3. **Accent is orange** — `#d97757` for primary highlights, values, active states.
4. **Clickable data** — metric cards and table rows link to source data (e.g., FRED series pages). Open in new tabs with `target="_blank" rel="noopener"`.
5. **Accessible** — respect `prefers-reduced-motion`, sufficient color contrast, semantic HTML.
6. **Responsive** — CSS grid with `repeat(auto-fit, minmax(200px, 1fr))` for cards. Stack on narrow viewports.
7. **Print-friendly** — `@media print` block for clean white output.
