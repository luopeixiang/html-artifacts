# Decks (Slide Presentations)

Generate HTML-based slide decks as single files with keyboard navigation.

## When to Use

- Creating presentations or pitch decks
- Converting documentation into slide format
- Quick status presentations
- "Make this into slides" requests

## Layout Patterns

### Full-Screen Slides
- Each `<section>` is one slide
- Full viewport height per slide
- Arrow keys navigate between slides
- Progress indicator (dots or bar)
- Slide counter (e.g., "3 / 12")

### Split Layouts Within Slides
- Title slide: centered, large text
- Content slide: heading + bullets or two-column
- Diagram slide: full-bleed SVG with minimal text
- Code slide: syntax-highlighted snippet with annotations
- Comparison slide: left/right columns

## Key Elements

- **Keyboard navigation**: Left/Right arrows, also Up/Down for vertical sections
- **Slide transitions**: Subtle fade or slide animation (not distracting)
- **Progress indicator**: Visual dots or progress bar
- **Presenter notes**: Hidden by default, toggle with 'N' key
- **Print-friendly**: `@media print` styles for exporting to PDF
- **Responsive text**: Scales with viewport for projection vs. laptop viewing

## Minimal JavaScript Required

```javascript
const slides = document.querySelectorAll('.slide');
let current = 0;

function showSlide(index) {
  slides.forEach((s, i) => {
    s.classList.toggle('active', i === index);
  });
  updateProgress(index);
}

document.addEventListener('keydown', (e) => {
  if (e.key === 'ArrowRight' || e.key === 'ArrowDown') {
    current = Math.min(current + 1, slides.length - 1);
    showSlide(current);
  } else if (e.key === 'ArrowLeft' || e.key === 'ArrowUp') {
    current = Math.max(current - 1, 0);
    showSlide(current);
  }
});

showSlide(0);
```

## Example Prompt Patterns

- "Turn this Slack thread into a 5-slide deck I can present in standup."
- "Create a presentation explaining our new architecture. Include diagrams."
- "Make a pitch deck for this feature proposal. Keep it to 8 slides max."

## Structure Template

```html
<div class="deck">
  <div class="progress-bar"><div class="progress-fill"></div></div>

  <section class="slide active" data-slide="1">
    <div class="slide-content title-slide">
      <h1>Presentation Title</h1>
      <p class="subtitle">Author — Date</p>
    </div>
  </section>

  <section class="slide" data-slide="2">
    <div class="slide-content">
      <h2>Key Point</h2>
      <ul>
        <li>First insight</li>
        <li>Second insight</li>
        <li>Third insight</li>
      </ul>
    </div>
    <aside class="presenter-notes">
      Expand on the second point — mention the customer feedback.
    </aside>
  </section>

  <section class="slide" data-slide="3">
    <div class="slide-content diagram-slide">
      <svg viewBox="0 0 800 500"><!-- Architecture diagram --></svg>
    </div>
  </section>

  <div class="slide-counter"><span id="current">1</span> / <span id="total">3</span></div>
</div>
```

## CSS Essentials

```css
.slide {
  display: none;
  width: 100vw;
  height: 100vh;
  align-items: center;
  justify-content: center;
  padding: 4rem;
}
.slide.active { display: flex; }

/* Print: one slide per page */
@media print {
  .slide { display: block !important; page-break-after: always; height: auto; }
  .progress-bar, .slide-counter { display: none; }
}
```

## Export

- Print to PDF via browser print (Cmd+P)
- Presenter notes visible only in print or with 'N' toggle
- "Copy slide content as markdown" for pasting into docs
