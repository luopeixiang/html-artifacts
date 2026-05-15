# Design

Generate HTML that presents design systems, tokens, and component variants as interactive visual collections.

## When to Use

- Building or documenting a design system
- Showing color palettes, typography scales, spacing systems
- Presenting component variants across sizes/states
- "Show me all the button styles" type requests

## Mode Guidance

- **Design system documentation** (token swatches, component contact sheets): Static mode. It's a reference document.
- **Iterating on design direction** ("which of these 3 visual styles do you prefer? OK now which layout variant for that style?"): Interactive mode. Multiple rounds of visual selection benefit from click-to-choose.

## Layout Patterns

### Token Swatches
- Color grid with hex/rgb values, click-to-copy
- Typography scale with live rendering at each size
- Spacing system as visual blocks with values
- Border radius / shadow collections

### Component Contact Sheet
- Single page showing ALL variants of a component
- Grid: columns = sizes, rows = states (default/hover/active/disabled)
- Live-rendered HTML for each variant (not screenshots)
- Code snippet below each variant (collapsible)

### Design System Overview
- Tabbed navigation: Colors | Typography | Spacing | Components
- Each tab is a self-contained visual reference
- "Copy CSS variable" buttons on every token

## Key Elements

- **Click-to-copy**: Every token value should be copyable (hex, CSS var, class name)
- **Live rendering**: Components should be actual HTML/CSS, not images
- **State visualization**: Show hover/active/focus states with CSS
- **Dark/light toggle**: Preview how tokens work in both modes
- **Responsive preview**: Show components at different breakpoints

## Example Prompt Patterns

- "Read my codebase and create a design system HTML file showing all our colors, typography, and spacing tokens."
- "Show me all button variants in a contact sheet — every size, every state, every intent."
- "Create an interactive color palette explorer. Let me adjust hue/saturation and copy the values."

## Structure Template

```html
<div class="design-system">
  <nav class="ds-tabs">
    <button class="tab active" data-tab="colors">Colors</button>
    <button class="tab" data-tab="typography">Typography</button>
    <button class="tab" data-tab="spacing">Spacing</button>
    <button class="tab" data-tab="components">Components</button>
  </nav>

  <section id="colors" class="tab-panel active">
    <div class="swatch-grid">
      <div class="swatch" style="--color: #1a73e8">
        <div class="swatch-preview"></div>
        <div class="swatch-info">
          <span class="swatch-name">Primary</span>
          <span class="swatch-value">#1a73e8</span>
          <button class="copy-btn" data-copy="#1a73e8">Copy</button>
        </div>
      </div>
    </div>
  </section>

  <section id="components" class="tab-panel">
    <div class="component-sheet">
      <table class="variant-matrix">
        <thead><tr><th></th><th>Small</th><th>Medium</th><th>Large</th></tr></thead>
        <tbody>
          <tr>
            <td>Default</td>
            <td><button class="btn btn-sm">Button</button></td>
            <td><button class="btn btn-md">Button</button></td>
            <td><button class="btn btn-lg">Button</button></td>
          </tr>
        </tbody>
      </table>
    </div>
  </section>
</div>
```

## Export

- Copy individual token values (click on any swatch/value)
- "Export as CSS variables" button for the full token set
- "Copy component HTML" for individual variants
