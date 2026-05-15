# Code Review & Understanding

Generate HTML that makes code structure, changes, and logic visually scannable.

## When to Use

- Reviewing a PR or set of changes
- Explaining how a module/system works
- Visualizing dependencies and execution paths
- "Help me understand this code" requests

## Layout Patterns

### Annotated Diff View
- Side-by-side or unified diff with syntax highlighting
- Margin annotations with severity badges (critical/warning/info)
- Jump links between related changes
- Collapsible file sections with summary badges

### Module Map
- Boxes-and-arrows diagram (inline SVG)
- Color-coded by responsibility/layer
- Highlighted execution path for a specific flow
- Click to expand module details

### PR Description
- Motivation section (why this change exists)
- Before/after comparison (visual or code)
- File-by-file tour with reasoning for each change
- Testing notes and edge cases

## Key Elements

- **Syntax highlighting**: Use CSS classes for language-aware coloring
- **Severity indicators**: Color-coded badges (red=critical, yellow=warning, blue=info)
- **Line references**: Clickable line numbers that scroll to the relevant code
- **Collapsible sections**: File-level collapse with change summary visible
- **Copy buttons**: For individual code blocks or the full review summary

## Example Prompt Patterns

- "Help me review this PR by creating an HTML artifact that describes it. Render the actual diff with inline margin annotations, color-code findings by severity."
- "Explain how the authentication middleware works. Show the module map with execution flow highlighted."
- "Create a code review document I can share with the team. Focus on the streaming/backpressure logic."

## Structure Template

```html
<div class="code-review">
  <header class="pr-header">
    <h1>PR #123: Add rate limiting</h1>
    <div class="pr-meta">3 files changed, +142 -28</div>
  </header>

  <section class="motivation">
    <h2>Why</h2>
    <p>Brief motivation...</p>
  </section>

  <section class="file-tour">
    <div class="file-section" data-file="src/middleware/rateLimit.ts">
      <div class="file-header">
        <span class="filename">src/middleware/rateLimit.ts</span>
        <span class="badge badge-new">New file</span>
      </div>
      <div class="diff-view">
        <!-- Syntax-highlighted diff lines with annotations -->
        <div class="diff-line added">
          <span class="line-num">12</span>
          <code>const bucket = await getBucket(clientId);</code>
          <div class="annotation warning">Consider race condition under concurrent requests</div>
        </div>
      </div>
    </div>
  </section>

  <section class="summary">
    <h2>Key Findings</h2>
    <!-- Ordered by severity -->
  </section>
</div>
```

## Export

Include "Copy review summary as markdown" for pasting into PR comments.
