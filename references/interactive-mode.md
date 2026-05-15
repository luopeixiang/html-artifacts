# Interactive Mode

Real-time browser-based interaction where user selections feed back into the conversation. Used when the task involves iterative visual decision-making across multiple turns.

## Architecture

```
Claude writes HTML fragment
  → Server watches filesystem
    → Pushes reload to browser via WebSocket
      → User clicks options
        → Events written to state_dir/events (JSONL)
          → Claude reads events on next turn
```

## Infrastructure Location

Scripts are bundled in this skill package under `scripts/`:

```
scripts/
├── server.cjs          # Zero-dependency Node.js server (HTTP + WS + file watcher)
├── start-server.sh     # Launch script (platform-aware)
├── stop-server.sh      # Shutdown script
├── frame-template.html # UI chrome wrapping content fragments
└── helper.js           # Client-side event capture
```

Resolve the absolute path at runtime:
```bash
SCRIPTS_DIR="$(cd "$(dirname "$0")/../scripts" && pwd)"
# Or simply use the skill's installed path + /scripts
```

## Starting a Session

```bash
<skill-dir>/scripts/start-server.sh --project-dir /path/to/project
```

Where `<skill-dir>` is the installed location of this skill (the directory containing `SKILL.md`).

Returns JSON:
```json
{
  "type": "server-started",
  "port": 52341,
  "url": "http://localhost:52341",
  "screen_dir": "/path/to/project/.superpowers/brainstorm/<id>/content",
  "state_dir": "/path/to/project/.superpowers/brainstorm/<id>/state"
}
```

Save `screen_dir` and `state_dir` from the response. Tell the user to open the URL.

### Platform Notes

| Platform | Behavior |
|----------|----------|
| macOS / Linux | Default mode — script backgrounds itself |
| Windows (Git Bash) | Auto-detects, uses foreground mode |
| Codex CI | Auto-detects `$CODEX_CI`, foreground mode |

If the URL is unreachable (remote/containerized setups):
```bash
<skill-dir>/scripts/start-server.sh --project-dir /path --host 0.0.0.0 --url-host localhost
```

## The Loop

1. **Check server is alive**, then **write HTML fragment** to a new file in `screen_dir`:
   - Before each write, verify `$STATE_DIR/server-info` exists. If not (or `$STATE_DIR/server-stopped` exists), restart the server.
   - Use semantic filenames: `options.html`, `layout.html`, `style-direction.html`
   - **Never reuse filenames** — each screen gets a fresh file
   - Use the Write tool — never cat/heredoc
   - Server automatically serves the newest file by modification time

2. **End your turn** with:
   - Reminder of the URL (every step, not just first)
   - Brief text summary of what's on screen
   - Ask user to respond in terminal: "Take a look and let me know what you think."

3. **On next turn** — read `$STATE_DIR/events` if it exists:
   - JSONL format, one event per line
   - Merge with user's terminal text for the full picture
   - Terminal text is primary; events provide structured interaction data

4. **Iterate or advance**:
   - If feedback changes current screen, write a new version (`layout-v2.html`)
   - Only move to the next question when current step is validated

5. **Unload when returning to terminal-only discussion**:
   ```html
   <div style="display:flex;align-items:center;justify-content:center;min-height:60vh">
     <p class="subtitle">Continuing in terminal...</p>
   </div>
   ```

6. Repeat until done.

## Writing Content Fragments

Write just the inner content. The server wraps it in the frame template automatically (header, CSS theme, selection indicator, interactive infrastructure).

**No `<html>`, no `<head>`, no `<style>` tags needed.** Only write a full document (`<!DOCTYPE html>`) when you need complete control over the page.

### Minimal Example

```html
<h2>Which layout works better?</h2>
<p class="subtitle">Consider readability and visual hierarchy</p>

<div class="options">
  <div class="option" data-choice="a" onclick="toggleSelect(this)">
    <div class="letter">A</div>
    <div class="content">
      <h3>Single Column</h3>
      <p>Clean, focused reading experience</p>
    </div>
  </div>
  <div class="option" data-choice="b" onclick="toggleSelect(this)">
    <div class="letter">B</div>
    <div class="content">
      <h3>Two Column</h3>
      <p>Sidebar navigation with main content</p>
    </div>
  </div>
</div>
```

## CSS Classes Available

The frame template provides these classes for content fragments:

### Options (A/B/C choices)

```html
<div class="options">
  <div class="option" data-choice="a" onclick="toggleSelect(this)">
    <div class="letter">A</div>
    <div class="content">
      <h3>Title</h3>
      <p>Description</p>
    </div>
  </div>
</div>
```

**Multi-select:** Add `data-multiselect` to the container to let users select multiple options.

```html
<div class="options" data-multiselect>
  <!-- same option markup — users can select/deselect multiple -->
</div>
```

### Cards (visual designs)

```html
<div class="cards">
  <div class="card" data-choice="design1" onclick="toggleSelect(this)">
    <div class="card-image"><!-- mockup content --></div>
    <div class="card-body">
      <h3>Name</h3>
      <p>Description</p>
    </div>
  </div>
</div>
```

### Mockup Container

```html
<div class="mockup">
  <div class="mockup-header">Preview: Dashboard Layout</div>
  <div class="mockup-body"><!-- your mockup HTML --></div>
</div>
```

### Split View (side-by-side)

```html
<div class="split">
  <div class="mockup"><!-- left --></div>
  <div class="mockup"><!-- right --></div>
</div>
```

### Pros/Cons

```html
<div class="pros-cons">
  <div class="pros"><h4>Pros</h4><ul><li>Benefit</li></ul></div>
  <div class="cons"><h4>Cons</h4><ul><li>Drawback</li></ul></div>
</div>
```

### Mock Elements (wireframe building blocks)

```html
<div class="mock-nav">Logo | Home | About | Contact</div>
<div style="display: flex;">
  <div class="mock-sidebar">Navigation</div>
  <div class="mock-content">Main content area</div>
</div>
<button class="mock-button">Action Button</button>
<input class="mock-input" placeholder="Input field">
<div class="placeholder">Placeholder area</div>
```

### Typography and Sections

- `h2` — page title
- `h3` — section heading
- `.subtitle` — secondary text below title
- `.section` — content block with bottom margin
- `.label` — small uppercase label text

## Events Format

When the user clicks options, interactions are recorded to `$STATE_DIR/events` (one JSON object per line). The file is cleared automatically when you push a new screen.

```jsonl
{"type":"click","choice":"a","text":"Option A - Simple Layout","timestamp":1706000101}
{"type":"click","choice":"c","text":"Option C - Complex Grid","timestamp":1706000108}
{"type":"click","choice":"b","text":"Option B - Hybrid","timestamp":1706000115}
```

The full event stream shows the user's exploration path — they may click multiple options before settling. The last `choice` event is typically the final selection, but the pattern of clicks can reveal hesitation or preferences worth asking about.

If `$STATE_DIR/events` doesn't exist, the user didn't interact with the browser — use only their terminal text.

## File Naming

- Use semantic names: `options.html`, `visual-style.html`, `layout.html`
- Never reuse filenames — each screen must be a new file
- For iterations: append version suffix like `layout-v2.html`, `layout-v3.html`
- Server serves newest file by modification time

## Stopping the Server

```bash
<skill-dir>/scripts/stop-server.sh $SESSION_DIR
```

The server also auto-exits after 30 minutes of inactivity.

If the session used `--project-dir`, mockup files persist in `.superpowers/brainstorm/` for reference. Only `/tmp` sessions get deleted on stop.

## Relationship to Static Mode

Interactive mode is **not** a replacement for static HTML. It's a tool for decision-making conversations. Once the user has made their choices, the *output* of the interactive session might be a static HTML artifact (report, deck, design doc) that captures the final decisions.

Common pattern: **Interactive exploration → Final static deliverable**

## Design Tips

- **2-4 options max** per screen — more causes decision fatigue
- **Scale fidelity to the question** — wireframes for layout, polish for polish questions
- **Explain the question on each page** — "Which layout feels more professional?" not just "Pick one"
- **Iterate before advancing** — if feedback changes current screen, write a new version
- **Use real content when it matters** — placeholder content obscures design issues

## Reference

- Frame template (CSS reference): [`scripts/frame-template.html`](../scripts/frame-template.html)
- Helper script (client-side): [`scripts/helper.js`](../scripts/helper.js)
