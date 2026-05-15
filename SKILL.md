---
name: html-artifacts
version: 2.0.0
description: "Generate rich HTML artifacts instead of markdown for Claude Code outputs. Use this skill whenever the user asks to create an HTML file, HTML artifact, visual report, interactive document, slide deck, code explainer, design prototype, or any output that benefits from rich formatting beyond plain markdown. Also trigger when the user says 'make it visual', 'I want to see it', 'create a diagram', 'make a report', 'explain this code visually', 'make a deck', or wants to compare multiple options side by side. Proactively suggest HTML output when the task involves: exploration/planning with multiple options, code review, design systems, prototyping interactions, technical diagrams, presentations, research summaries, status reports, or building custom editing interfaces."
---

# HTML Artifacts

Generate rich, interactive HTML files as Claude Code output — replacing markdown when richer expression is needed.

## Core Philosophy

HTML is the most expressive format Claude can produce. When the user's task involves visual structure, interactivity, comparison, or needs to be shared/read by others, HTML is almost always better than markdown.

**When to default to HTML over markdown:**
- Output will be read by someone other than the author
- Information is spatial, comparative, or hierarchical
- The user wants to interact with the output (sliders, toggles, drag-and-drop)
- The document is longer than ~100 lines
- Diagrams, flowcharts, or illustrations are needed

## Mode Selection

Before generating output, determine the delivery mode:

| Mode | When to use | Output |
|------|-------------|--------|
| **Static** | One-shot output; user reads/exports but doesn't need to make live selections that feed back to Claude | Single `.html` file, opened with `open file.html` |
| **Interactive** | Multi-turn exploration where the user picks options, iterates on choices, and their browser selections feed back into the conversation | HTML fragments served via WebSocket server; user clicks → events → Claude reads |

### Choose Interactive when ALL of these hold:

1. The task involves **iterative selection** — user needs to pick between options and Claude will act on that choice in the same session
2. There are **multiple rounds** of visual decisions (not a single comparison)
3. The user benefits from **clicking to choose** rather than typing "I pick option B"
4. Real-time feedback loop matters — the conversation will branch based on selections

### Choose Static when ANY of these hold:

1. The output is a **deliverable** (report, deck, diagram) not a decision process
2. The user's interaction is read-only or exports via copy button
3. It's a **single-shot** visual — no follow-up iteration expected
4. The user is reviewing/learning, not deciding

### Gray Area (use judgment per-task)

- Simple 2-option comparison → static (export button is sufficient)
- Complex 4-option brainstorm with follow-up refinement → interactive
- Design system documentation → static
- Iterating on a design's visual direction across multiple rounds → interactive
- Code review → always static
- Custom editor (drag-and-drop with export button) → static
- Multi-step wizard design exploration → interactive

## Scenario Detection

Identify which scenario fits the user's request, then read the corresponding reference file for detailed patterns and examples.

| Scenario | Trigger signals | Reference |
|----------|----------------|-----------|
| Exploration & Planning | "compare options", "brainstorm", "explore approaches", "what are my choices" | [references/exploration.md](references/exploration.md) |
| Code Review & Understanding | "review this PR", "explain this code", "show me the diff", "how does this module work" | [references/code-review.md](references/code-review.md) |
| Design | "design system", "color palette", "component variants", "typography" | [references/design.md](references/design.md) |
| Prototyping | "prototype this animation", "test this interaction", "adjust the easing", "make it draggable" | [references/prototyping.md](references/prototyping.md) |
| Illustrations & Diagrams | "draw a diagram", "flowchart", "architecture diagram", "visualize this process" | [references/illustrations.md](references/illustrations.md) |
| Decks | "make a deck", "presentation", "slides", "slide show" | [references/decks.md](references/decks.md) |
| Research & Learning | "explain this topic", "research summary", "learning guide", "how does X work" | [references/research.md](references/research.md) |
| Reports | "status report", "incident report", "weekly update", "post-mortem" | [references/reports.md](references/reports.md) |
| Custom Editors | "let me reorder these", "build me an editor", "drag and drop interface", "let me tune this" | [references/custom-editors.md](references/custom-editors.md) |

## Interactive Mode

When interactive mode is selected, read the detailed workflow guide:
**[references/interactive-mode.md](references/interactive-mode.md)**

Key differences from static mode:
- Write **fragments**, not full HTML documents
- Server provides CSS chrome, selection infrastructure, and event capture
- Content goes to `screen_dir`, not a project file
- Feedback comes via `state_dir/events` (JSONL), not export buttons
- Infrastructure is bundled at `scripts/` within this skill directory

## Universal HTML Principles (Static Mode)

These apply to static mode output:

### 1. Single-File, Self-Contained
- Everything in one `.html` file (CSS inline or in `<style>`, JS in `<script>`)
- No external dependencies unless absolutely necessary (CDN links for libraries like D3 are OK)
- File should open correctly when double-clicked in a browser

### 2. Visual Quality
- Use a clean, modern design system: good typography, spacing, and color
- Dark mode support via `prefers-color-scheme` media query
- Responsive layout that works on mobile and desktop
- Subtle animations for state transitions (not gratuitous)

### 3. Structure
```html
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>[Descriptive Title]</title>
    <style>/* All styles here */</style>
</head>
<body>
    <!-- Content -->
    <script>/* All scripts here */</script>
</body>
</html>
```

### 4. Export Pattern
When the HTML is an interactive tool (editors, prototypes, tuners), ALWAYS include an export mechanism:
- "Copy as JSON" button
- "Copy as Prompt" button (for pasting back into Claude Code)
- "Copy as Markdown" button
- Or download as file

This closes the loop: user adjusts in HTML → exports → feeds back into Claude Code.

### 5. Keyboard Navigation
- Arrow keys for sequential content (slides, tabs)
- Escape to close modals or reset
- Tab for form elements

## Workflow

### Static Workflow

1. Identify the scenario from user's request
2. Read the corresponding reference file
3. Generate the HTML file
4. Save to the project directory (suggest a descriptive filename)
5. Open in browser: `open <filename>.html`

### Interactive Workflow

1. Identify that interactive mode fits (per Mode Selection criteria above)
2. Read [references/interactive-mode.md](references/interactive-mode.md)
3. Start the server (if not already running)
4. Write HTML fragments to `screen_dir`
5. Tell user what's on screen, end turn
6. Read events on next turn, iterate
7. When decisions are complete, optionally produce a final static deliverable
8. Server auto-exits after 30 min idle, or stop manually

## When NOT to use HTML

- Quick one-off answers that don't need formatting
- File edits (use Edit tool directly)
- Terminal output or logs (plain text is fine)
- When the user explicitly asks for markdown
