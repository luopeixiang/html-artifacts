# Illustrations & Diagrams

Generate HTML with inline SVG for technical diagrams, flowcharts, and visual explanations.

## When to Use

- Architecture diagrams, system overviews
- Process flowcharts, deploy pipelines
- Data flow diagrams
- Any visual explanation that would be ASCII art in markdown

## Layout Patterns

### Flowchart
- SVG with connected nodes (boxes + arrows)
- Clickable steps that expand details
- Color-coded by status/type (success=green, failure=red, pending=gray)
- Horizontal or vertical flow depending on complexity

### Architecture Diagram
- Layered SVG: client → API → services → database
- Groups/clusters for related services
- Labeled connections with protocol/format info
- Hover for details on each component

### Sequence Diagram
- SVG with vertical lifelines
- Horizontal arrows between actors
- Timestamps or order numbers
- Expandable message details

### Entity Relationship
- Tables as boxes with field lists
- Lines showing relationships (1:1, 1:N, N:M)
- Color-coded by domain/bounded context

## Key Elements

- **Inline SVG**: All diagrams as `<svg>` elements in the HTML (not external files)
- **Interactivity**: Hover tooltips, click-to-expand, zoom controls for complex diagrams
- **Responsive**: SVG should scale with `viewBox`, not fixed width/height
- **Annotations**: Text labels directly on the diagram, not in a separate legend
- **Color system**: Consistent color palette across diagrams (use CSS variables)

## SVG Best Practices

```svg
<svg viewBox="0 0 800 400" xmlns="http://www.w3.org/2000/svg" class="diagram">
  <!-- Define reusable markers for arrows -->
  <defs>
    <marker id="arrowhead" markerWidth="10" markerHeight="7" refX="10" refY="3.5" orient="auto">
      <polygon points="0 0, 10 3.5, 0 7" fill="var(--arrow-color)"/>
    </marker>
  </defs>

  <!-- Nodes -->
  <g class="node" data-id="api-gateway">
    <rect x="100" y="50" width="120" height="60" rx="8"/>
    <text x="160" y="85" text-anchor="middle">API Gateway</text>
  </g>

  <!-- Connections -->
  <line x1="220" y1="80" x2="300" y2="80" marker-end="url(#arrowhead)"/>
</svg>
```

## Example Prompt Patterns

- "Draw the architecture diagram for our system. Show how requests flow from client to database."
- "Create a deploy pipeline flowchart. Make each step clickable to show what happens."
- "Visualize the data flow through our ETL pipeline. Color-code by data format."

## Structure Template

```html
<div class="diagram-container">
  <div class="diagram-header">
    <h2>System Architecture</h2>
    <div class="diagram-controls">
      <button id="zoom-in">+</button>
      <button id="zoom-out">-</button>
      <button id="zoom-reset">Reset</button>
    </div>
  </div>

  <div class="diagram-viewport">
    <svg viewBox="0 0 1000 600" class="architecture-diagram">
      <!-- Layers -->
      <g class="layer" data-layer="client">...</g>
      <g class="layer" data-layer="api">...</g>
      <g class="layer" data-layer="services">...</g>
      <g class="layer" data-layer="data">...</g>
    </svg>
  </div>

  <div class="diagram-legend">
    <!-- Auto-generated from node types -->
  </div>

  <!-- Detail panel that appears on click -->
  <aside class="detail-panel" id="detail-panel" hidden>
    <h3 id="detail-title"></h3>
    <p id="detail-description"></p>
    <pre><code id="detail-code"></code></pre>
  </aside>
</div>
```

## Export

- "Copy as SVG" for embedding elsewhere
- "Download as PNG" using canvas rendering
- The SVG itself is extractable from the HTML source
