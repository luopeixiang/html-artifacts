# Prototyping

Generate HTML that lets users experience and tune interactions, animations, and flows directly.

## When to Use

- Prototyping animations or transitions
- Tuning easing curves, durations, colors
- Testing multi-screen flows or interactions
- "Let me see how it feels" type requests

## Mode Guidance

- **Parameter tuner** (sliders, live preview, copy CSS): Static mode. The interaction is self-contained and exports via copy button.
- **Multi-screen flow iteration** ("which transition feels right? OK, now which screen layout for step 2?"): Interactive mode if Claude needs the feedback to generate the next screen.

## Layout Patterns

### Animation Sandbox
- Live preview area showing the animation
- Control panel with sliders for:
  - Duration (ms)
  - Easing curve (preset dropdown + custom cubic-bezier)
  - Delay
  - Scale/translate values
- Play/reset buttons
- Real-time CSS output showing current values

### Multi-Screen Flow
- Clickable prototype with multiple "screens"
- Navigation between screens via buttons/links
- Transition animations between screens
- Breadcrumb or progress indicator

### Parameter Tuner
- Split layout: preview on one side, controls on the other
- Sliders, color pickers, dropdowns for adjustable values
- Live update as values change (no "apply" button needed)
- "Copy parameters" export button

## Key Elements

- **Real-time feedback**: Changes reflected instantly, no reload needed
- **Easing curve visualizer**: Draw the bezier curve alongside the animation
- **Comparison mode**: A/B toggle to compare two sets of parameters
- **Responsive preview**: Test at different viewport sizes with a resize handle
- **Copy parameters**: Export current values as CSS, JSON, or a prompt

## Example Prompt Patterns

- "I want to prototype a checkout button animation — when clicked it plays an animation and turns purple. Create sliders for me to tune duration, easing, and color. Give me a copy button for the final parameters."
- "Build a clickable prototype of this 3-screen onboarding flow. I want to feel the transitions between screens."
- "Create an easing curve playground. Let me drag control points and see the resulting animation in real-time."

## Structure Template

```html
<div class="prototype-sandbox">
  <div class="preview-area">
    <div class="preview-element" id="target">
      <!-- The thing being animated -->
    </div>
    <div class="preview-controls">
      <button id="play">Play</button>
      <button id="reset">Reset</button>
    </div>
  </div>

  <div class="control-panel">
    <div class="control-group">
      <label>Duration</label>
      <input type="range" min="100" max="2000" value="300" id="duration">
      <output>300ms</output>
    </div>
    <div class="control-group">
      <label>Easing</label>
      <select id="easing">
        <option value="ease">ease</option>
        <option value="ease-in-out">ease-in-out</option>
        <option value="cubic-bezier(0.68,-0.55,0.27,1.55)">bounce</option>
      </select>
    </div>
    <!-- More controls -->

    <div class="output-section">
      <h4>Generated CSS</h4>
      <pre><code id="css-output">transition: all 300ms ease;</code></pre>
      <button id="copy-css">Copy CSS</button>
      <button id="copy-prompt">Copy as Prompt</button>
    </div>
  </div>
</div>

<script>
  // Real-time binding: slider changes → preview update → code output update
</script>
```

## Export

- "Copy CSS" — the exact transition/animation CSS
- "Copy as Prompt" — formatted for pasting back into Claude Code:
  ```
  Use these animation parameters: duration 300ms, easing cubic-bezier(0.68,-0.55,0.27,1.55), transform scale(1.1)
  ```
