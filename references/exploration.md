# Exploration & Planning

Generate HTML that presents multiple directions side-by-side for decision-making.

## When to Use

- User wants to compare approaches, architectures, or designs
- Brainstorming session that needs visual organization
- Implementation planning with multiple paths
- "Show me my options" type requests

## Mode Guidance

- **Simple comparison (2-3 options, one round):** Static mode. A grid comparison with an export button is sufficient feedback.
- **Multi-round exploration (user picks → Claude refines → user picks again):** Interactive mode. The click-to-select loop avoids "I pick option B" typing and enables rapid iteration.
- **Decision matrix with adjustable weights:** Static mode — the sliders are self-contained interaction within the HTML file.

## Layout Patterns

### Grid Comparison (2-4 options)
Each option as a card in a responsive grid. Include:
- Title + one-line summary
- Pros/cons list
- Complexity/effort indicator (visual bar or badge)
- Code snippets if relevant
- A "select" visual indicator (highlight on hover)

### Timeline/Roadmap
When comparing implementation plans:
- Horizontal timeline with milestones
- Parallel tracks for different approaches
- Risk indicators (colored badges)
- Dependencies shown as connecting lines

### Decision Matrix
When criteria are explicit:
- Interactive table with sortable columns
- Color-coded scores (green/yellow/red)
- Weighted total with adjustable weights (sliders)
- "Copy decision as prompt" export button

## Key Elements

- **Trade-off callouts**: Each option should clearly state what it sacrifices
- **Data flow diagrams**: Use inline SVG for architecture comparisons
- **Code samples**: Side-by-side syntax-highlighted snippets
- **Mockups**: Simple HTML/CSS mockups for UI options

## Example Prompt Patterns

- "I'm not sure what direction to take. Generate 4 distinctly different approaches — vary complexity and trade-offs — lay them out so I can compare side by side."
- "Explore 3 ways to implement caching here. Show the data flow for each."
- "Create a thorough implementation plan — include mockups, data flow diagrams, and code snippets. Make it easy to digest."

## Structure Template

```html
<div class="exploration-grid">
  <div class="option-card" data-option="1">
    <div class="option-header">
      <h3>Option A: [Name]</h3>
      <span class="complexity-badge">Medium</span>
    </div>
    <div class="option-summary">One sentence on what this approach does differently</div>
    <div class="option-diagram"><!-- Inline SVG --></div>
    <div class="option-pros-cons">
      <div class="pros">...</div>
      <div class="cons">...</div>
    </div>
    <div class="option-code"><!-- Code snippet --></div>
  </div>
  <!-- Repeat for each option -->
</div>
```

## Export

Include a "Copy selection as prompt" button that outputs something like:
```
I've chosen Option B (Redis-based caching). Please implement it following the plan outlined.
```
