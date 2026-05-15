# Custom Editing Interfaces

Generate HTML-based throwaway editors for specific tasks, with export buttons that feed results back into workflows.

## When to Use

- User needs to reorder, prioritize, or triage items
- Editing structured config with visual constraints
- Tuning prompts or templates with live preview
- Any task where text description is insufficient — user needs to "do" rather than "describe"

## Mode Guidance

Custom editors are almost always **static mode**. The interaction (drag-and-drop, reordering, tuning) happens within the self-contained HTML file, and feedback comes via export buttons (Copy as JSON/Prompt/Markdown). The user doesn't need Claude to read their drag-and-drop actions in real-time — they export the final state.

Exception: If the editor is part of a larger iterative flow where Claude needs to see incremental choices (e.g., "arrange these, then I'll generate the next batch based on your arrangement"), interactive mode may be appropriate.

## Layout Patterns

### Drag-and-Drop Kanban
- Columns representing categories (Now / Next / Later / Cut)
- Draggable cards with key info visible
- Auto-sort by best guess initially
- "Copy as markdown" export with rationale per bucket

### Config Editor
- Form-based interface grouped by area
- Dependency visualization (if flag A is off, flag B is grayed out)
- Validation warnings inline
- "Copy diff" export showing only changed keys

### Prompt Tuner
- Split layout: editable template on left, live preview on right
- Variable slots highlighted in the template
- Multiple sample inputs for preview
- Token/character counter
- "Copy prompt" export button

### Data Curator
- Table or card view of items
- Approve/reject/tag actions per row
- Bulk selection tools
- Filter and search
- Export selection as JSON or CSV

## Key Elements

- **Drag-and-drop**: Use HTML5 Drag and Drop API or pointer events for mobile support
- **Immediate feedback**: Every action visually confirms (animation, color change)
- **Undo support**: Ctrl+Z or undo button for reversing actions
- **Auto-save state**: Store in localStorage so refreshing doesn't lose work
- **Export is mandatory**: Every editor MUST have a clear export mechanism

## Export Patterns (Critical)

The whole point of custom editors is to produce output that feeds back into the workflow. Always include at least one:

```javascript
// Copy as structured text
function exportAsMarkdown() {
  const items = getOrderedItems();
  const md = items.map(item =>
    `- [${item.bucket}] ${item.title}: ${item.rationale}`
  ).join('\n');
  navigator.clipboard.writeText(md);
  showToast('Copied to clipboard!');
}

// Copy as prompt for Claude Code
function exportAsPrompt() {
  const changes = getChanges();
  const prompt = `Apply these changes:\n${JSON.stringify(changes, null, 2)}`;
  navigator.clipboard.writeText(prompt);
  showToast('Copied as prompt!');
}

// Download as file
function exportAsJSON() {
  const data = JSON.stringify(getState(), null, 2);
  const blob = new Blob([data], { type: 'application/json' });
  const url = URL.createObjectURL(blob);
  const a = document.createElement('a');
  a.href = url; a.download = 'output.json'; a.click();
}
```

## Example Prompt Patterns

- "I need to reprioritize these 30 tickets. Make me an HTML file with each ticket as a draggable card across Now / Next / Later / Cut columns. Pre-sort by your best guess. Add a copy-as-markdown button."
- "Here's our feature flag config. Build a form-based editor for it, group flags by area, show dependencies between them, warn me if I enable a flag whose prerequisite is off."
- "I'm tuning this system prompt. Make a side-by-side editor: editable prompt on the left, three sample inputs on the right that re-render live. Add a token counter and copy button."
- "I have 50 test cases to review. Build a data curator where I can approve/reject each one and export the approved set."

## Structure Template

```html
<div class="custom-editor">
  <header class="editor-header">
    <h1>Ticket Prioritization</h1>
    <div class="editor-actions">
      <button id="undo" disabled>Undo</button>
      <button id="export-md">Copy as Markdown</button>
      <button id="export-prompt">Copy as Prompt</button>
      <button id="export-json">Download JSON</button>
    </div>
  </header>

  <main class="editor-workspace">
    <div class="kanban-board">
      <div class="kanban-column" data-bucket="now">
        <h3>Now <span class="count">0</span></h3>
        <div class="card-container" data-droppable>
          <!-- Draggable cards -->
        </div>
      </div>
      <div class="kanban-column" data-bucket="next">
        <h3>Next <span class="count">0</span></h3>
        <div class="card-container" data-droppable></div>
      </div>
      <div class="kanban-column" data-bucket="later">
        <h3>Later <span class="count">0</span></h3>
        <div class="card-container" data-droppable></div>
      </div>
      <div class="kanban-column" data-bucket="cut">
        <h3>Cut <span class="count">0</span></h3>
        <div class="card-container" data-droppable></div>
      </div>
    </div>
  </main>

  <div class="toast" id="toast" hidden>Copied!</div>
</div>

<script>
  // Drag-and-drop logic
  // State management with undo stack
  // Export functions
  // localStorage persistence
</script>
```

## Interaction Patterns

```css
/* Drag feedback */
.card.dragging { opacity: 0.5; transform: rotate(2deg); }
.kanban-column.drag-over { background: var(--highlight); }

/* Toast notification */
.toast {
  position: fixed; bottom: 2rem; right: 2rem;
  background: #333; color: #fff; padding: 12px 24px;
  border-radius: 8px; animation: fadeInOut 2s;
}
```
