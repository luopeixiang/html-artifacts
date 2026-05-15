# Research & Learning

Generate HTML that structures complex topics into navigable, interactive explainers.

## When to Use

- Explaining how a system/feature/concept works
- Summarizing research across multiple sources
- Creating learning materials or onboarding docs
- "Help me understand X" type requests

## Layout Patterns

### Structured Explainer
- Table of contents (sticky sidebar or top nav)
- TL;DR box at the top (collapsible)
- Progressive disclosure: overview → details → deep dive
- Glossary terms linked inline (hover for definition)

### Tabbed Exploration
- Multiple implementations/examples as tabs
- "Show me in Python / TypeScript / Go" pattern
- Each tab is a complete, runnable example
- Shared explanation above, language-specific below

### Interactive Demonstration
- Live widget that demonstrates the concept
- e.g., consistent hashing ring you can add/remove nodes
- e.g., regex tester with live matching
- e.g., algorithm visualizer with step-through

## Key Elements

- **TL;DR section**: 3-sentence summary at the top, collapsible
- **Progressive depth**: Headers clearly signal depth level (Overview → Implementation → Edge Cases)
- **Collapsible sections**: Click to expand detailed explanations
- **Inline glossary**: Technical terms have hover definitions
- **Code samples**: Syntax highlighted, with annotations
- **"Gotchas" section**: Common mistakes and misunderstandings at the bottom
- **Cross-references**: Jump links between related concepts

## Example Prompt Patterns

- "I don't understand how our rate limiter works. Read the code and produce an HTML explainer: diagram of the token-bucket flow, key code snippets annotated, and a gotchas section."
- "Create a learning page for the team about our event sourcing architecture. Include interactive diagrams."
- "Explain consistent hashing to me. Include an interactive demo where I can add/remove nodes."

## Structure Template

```html
<div class="explainer">
  <nav class="toc-sidebar">
    <ul>
      <li><a href="#overview">Overview</a></li>
      <li><a href="#how-it-works">How It Works</a></li>
      <li><a href="#code">Key Code</a></li>
      <li><a href="#gotchas">Gotchas</a></li>
    </ul>
  </nav>

  <main class="content">
    <header>
      <h1>Understanding Rate Limiting</h1>
      <div class="tldr">
        <strong>TL;DR:</strong> We use a token-bucket algorithm that...
        <button class="expand-btn">Read more</button>
      </div>
    </header>

    <section id="overview">
      <h2>Overview</h2>
      <p>...</p>
      <svg class="concept-diagram"><!-- High-level diagram --></svg>
    </section>

    <section id="how-it-works">
      <h2>How It Works</h2>
      <div class="step-by-step">
        <div class="step">
          <span class="step-number">1</span>
          <div class="step-content">...</div>
        </div>
      </div>
    </section>

    <section id="code">
      <h2>Key Code</h2>
      <div class="code-tabs">
        <button class="tab active" data-lang="ts">TypeScript</button>
        <button class="tab" data-lang="py">Python</button>
      </div>
      <pre class="code-block" data-lang="ts"><code>...</code></pre>
    </section>

    <section id="interactive" class="demo-section">
      <h2>Try It</h2>
      <!-- Interactive widget -->
    </section>

    <section id="gotchas">
      <h2>Gotchas</h2>
      <div class="gotcha-card">
        <span class="gotcha-icon">⚠️</span>
        <div class="gotcha-content">
          <strong>Race condition under concurrent requests</strong>
          <p>When two requests arrive simultaneously...</p>
        </div>
      </div>
    </section>
  </main>
</div>
```

## Export

- "Copy summary as markdown" for sharing in Slack/docs
- Printable version via `@media print`
- Self-contained: share the HTML file directly, works offline
