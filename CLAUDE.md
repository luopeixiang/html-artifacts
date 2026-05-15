# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## What This Is

`html-artifacts/` is a Claude Code Skill. Core idea: when a task involves visual structure, interactivity, comparison, or is meant to be read by others, generate rich HTML instead of Markdown.

Inspired by: [The Unreasonable Effectiveness of HTML](https://thariqs.github.io/html-effectiveness/)

## Delivery Modes

This skill supports two delivery modes:

1. **Static** — Self-contained single-file HTML opened in browser. The default for most scenarios.
2. **Interactive** — HTML fragments served by a WebSocket server for real-time click-to-select feedback loops. Used for iterative visual decision-making across multiple turns.

Mode is chosen per-task based on whether the user needs to make iterative visual selections that feed back into the conversation. See `SKILL.md` for decision criteria.

## Directory Structure

```
html-artifacts/
├── SKILL.md              # Skill definition, mode selection & scenario routing
├── README.md             # Project overview
├── scripts/              # Interactive mode server infrastructure
│   ├── server.cjs        # Zero-dependency Node.js server (HTTP + WS + file watcher)
│   ├── start-server.sh   # Launch script (platform-aware)
│   ├── stop-server.sh    # Shutdown script
│   ├── frame-template.html # UI chrome wrapping content fragments
│   └── helper.js         # Client-side event capture
└── references/           # Detailed patterns & examples per scenario
    ├── interactive-mode.md # Interactive mode workflow & infrastructure
    ├── exploration.md    # Exploration & planning (compare options, decision matrices)
    ├── code-review.md    # Code review (annotated PRs, module dependency maps)
    ├── design.md         # Design systems (color swatches, component variants)
    ├── prototyping.md    # Prototyping (animation sandboxes, parameter tuners)
    ├── illustrations.md  # Illustrations (inline SVG flowcharts, architecture diagrams)
    ├── decks.md          # Decks (keyboard-navigable presentations)
    ├── research.md       # Research & learning (collapsible explainers)
    ├── reports.md        # Reports (status reports, incident timelines)
    └── custom-editors.md # Custom editors (drag-and-drop boards, prompt tuners)
```

## Hard Constraints

### Static Mode

1. **Single-file, self-contained** — All CSS in `<style>`, JS in `<script>`, double-click to open in any browser. CDN links (e.g. D3) are acceptable but not required.
2. **Visual quality** — Modern typography, `prefers-color-scheme` dark mode, responsive layout.
3. **Closed-loop export** — Interactive tools must include export buttons (Copy as JSON / Prompt / Markdown) so results flow back into Claude Code.
4. **Keyboard navigation** — Arrow keys for sequential content, Escape to close, Tab for forms.

### Interactive Mode

1. **Fragments only** — No full HTML boilerplate; the server wraps content in its frame template.
2. **Never reuse filenames** — Each screen is a fresh file in `screen_dir`.
3. **Scripts are bundled** — Server infrastructure lives in `scripts/` within this skill.
4. **Events are the feedback loop** — No export buttons needed; user clicks feed directly back via `state_dir/events`.
5. **Clean transitions** — Push a waiting screen when returning to terminal-only discussion.

## Workflow

### Static

1. Identify scenario → 2. Read reference → 3. Generate HTML → 4. Save → 5. `open file.html`

### Interactive

1. Decide interactive fits → 2. Read `references/interactive-mode.md` → 3. Start server →
4. Write fragments to `screen_dir` → 5. End turn → 6. Read events → 7. Iterate →
8. Produce final static deliverable if needed → 9. Server auto-exits or stop manually

## When NOT to Use HTML

- Quick one-off answers that don't need formatting
- Direct file edits (use Edit tool)
- Terminal output or logs
- When the user explicitly asks for Markdown
