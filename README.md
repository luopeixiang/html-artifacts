# HTML Artifacts Skill

A Claude Code Skill that generates rich, single-file HTML instead of Markdown — when the task involves visual structure, interactivity, comparison, or is meant to be read by others.

Inspired by [The Unreasonable Effectiveness of HTML](https://thariqs.github.io/html-effectiveness/).

## Installation

```bash
npx skills add git@github.com:anthropics/claude-code-skills.git
```

> Requires [Claude Code Skills](https://github.com/vercel-labs/skills) CLI.

## Core Idea

HTML is almost always the better medium for visual deliverables. This skill automatically routes prompts to the right scenario pattern and generates self-contained HTML files that open in any browser with a double-click.

## Design Principles

1. **Single-file, self-contained** — All CSS in `<style>`, JS in `<script>`, no external dependencies.
2. **Visual quality** — Modern typography, dark mode via `prefers-color-scheme`, responsive layout.
3. **Closed-loop export** — Interactive tools include "Copy as JSON / Prompt / Markdown" buttons.
4. **Keyboard navigation** — Arrow keys for sequential content, Escape to close, Tab for forms.

## Gallery

All examples below were generated from a single prompt each, with no manual editing. Click any scenario heading to see the reference pattern documentation.

---

### [Exploration & Planning](./references/exploration.md)

#### Real-Time Notifications Comparison

<p>
  <img src="./screenshots/exploration-01.png" width="100%" alt="WebSocket vs SSE vs Long Polling comparison" />
</p>

> **Prompt:** Compare 3 approaches to implement real-time notifications: WebSocket, SSE, and long polling. Show pros, cons, and when to use each.

#### Database Decision Matrix

<p>
  <img src="./screenshots/exploration-02.png" width="100%" alt="PostgreSQL vs MongoDB vs DynamoDB decision matrix" />
</p>

> **Prompt:** I need to choose between PostgreSQL, MongoDB, and DynamoDB for a multi-tenant SaaS app. Create a visual decision matrix.

---

### [Code Review](./references/code-review.md)

#### Function Review Visualization

<p>
  <img src="./screenshots/code-review-01.png" width="100%" alt="processOrder function review" />
</p>

> **Prompt:** Review this function and visualize the findings: `function processOrder(order) { ... }`

#### Module Dependency Map

<p>
  <img src="./screenshots/code-review-02.png" width="100%" alt="Express.js module dependency layers" />
</p>

> **Prompt:** Visualize the module dependencies of a typical Express.js REST API: routes -> controllers -> services -> repositories -> database. Show the layers and data flow.

#### Auth Middleware Flow

<p>
  <img src="./screenshots/code-review-03.png" width="100%" alt="JWT auth middleware flow diagram" />
</p>

> **Prompt:** Create a visual explanation of how this auth middleware works: check JWT token -> decode payload -> verify expiry -> attach user to request -> call next(). Show the happy path and error branches.

---

### [Design Systems](./references/design.md)

#### Fintech Color Palette

<p>
  <img src="./screenshots/design-01.png" width="100%" alt="Interactive fintech color palette with contrast ratios" />
</p>

> **Prompt:** Create an interactive color palette for a fintech app. Include primary, secondary, accent, success, warning, error colors with light and dark variants. Show contrast ratios.

#### Typography Scale

<p>
  <img src="./screenshots/design-02.png" width="100%" alt="Documentation site typography scale" />
</p>

> **Prompt:** Design a typography scale for a documentation site. Show heading levels h1-h6, body text, captions, and code blocks with actual rendered examples.

#### Button Variants

<p>
  <img src="./screenshots/design-03.png" width="100%" alt="Button variant contact sheet" />
</p>

> **Prompt:** Show all button variants for a design system: sizes (sm/md/lg), states (default/hover/active/disabled), and styles (primary/secondary/outline/ghost/danger).

#### Spacing System

<p>
  <img src="./screenshots/design-04.png" width="100%" alt="Spacing token visualization" />
</p>

> **Prompt:** Create a spacing system visualization: 4px base unit, show spacing tokens from xs (4px) to 3xl (64px) with visual blocks and use-case labels.

---

### [Prototyping](./references/prototyping.md)

#### Card Flip Animation Sandbox

<p>
  <img src="./screenshots/prototyping-01.png" width="100%" alt="Card flip animation with tunable parameters" />
</p>

> **Prompt:** Build an animation sandbox where I can tune a card flip animation: adjust duration, easing curve, perspective distance, and rotation axis. Show live preview.

#### Color Theme Tuner

<p>
  <img src="./screenshots/prototyping-02.png" width="100%" alt="HSL color theme tuner with live preview" />
</p>

> **Prompt:** Create a color theme tuner: let me adjust primary hue, saturation, and lightness with sliders, and show a live preview of a sample UI card, button, and nav bar with those colors.

#### Toast Notification Configurator

<p>
  <img src="./screenshots/prototyping-03.png" width="100%" alt="Toast notification system configurator" />
</p>

> **Prompt:** Prototype a toast notification system: let me configure position (top/bottom, left/right/center), animation style (slide/fade/bounce), auto-dismiss timing, and max stack count. Show live demos.

---

### [Illustrations & Diagrams](./references/illustrations.md)

#### Kubernetes Architecture

<p>
  <img src="./screenshots/illustrations-01.png" width="100%" alt="Kubernetes microservices architecture diagram" />
</p>

> **Prompt:** Draw an architecture diagram for a Kubernetes-based microservices deployment: ingress -> API gateway -> 3 services -> shared Redis cache -> PostgreSQL cluster.

#### CI/CD Pipeline Flowchart

<p>
  <img src="./screenshots/illustrations-02.png" width="100%" alt="CI/CD pipeline flowchart" />
</p>

> **Prompt:** Create a flowchart showing the CI/CD pipeline: commit -> lint -> test -> build -> staging deploy -> integration tests -> production deploy with approval gate.

#### OAuth 2.0 Sequence Diagram

<p>
  <img src="./screenshots/illustrations-03.png" width="100%" alt="OAuth 2.0 authorization code flow" />
</p>

> **Prompt:** Visualize the OAuth 2.0 authorization code flow as a sequence diagram between Browser, Client App, Auth Server, and Resource Server.

#### Real-Time Analytics Pipeline

<p>
  <img src="./screenshots/illustrations-04.png" width="100%" alt="Data flow diagram for analytics pipeline" />
</p>

> **Prompt:** Draw a data flow diagram for a real-time analytics pipeline: event producers -> Kafka -> stream processor -> time-series DB -> dashboard + alerts.

---

### [Decks / Presentations](./references/decks.md)

#### Project Kickoff Deck

<p>
  <img src="./screenshots/decks-02.png" width="100%" alt="Project kickoff presentation" />
</p>

> **Prompt:** Make a project kickoff deck: problem statement, proposed solution, timeline (3 sprints), team roles, and success metrics. Use a clean modern style.

#### AI Migration Tool Pitch

<p>
  <img src="./screenshots/decks-03.png" width="100%" alt="Developer tool pitch deck" />
</p>

> **Prompt:** Build a 4-slide pitch deck for a developer tool that uses AI to generate database migrations from natural language descriptions.

---

### [Research & Learning](./references/research.md)

#### Consistent Hashing Explainer

<p>
  <img src="./screenshots/research-01.png" width="100%" alt="Interactive consistent hashing visualization" />
</p>

> **Prompt:** Explain how consistent hashing works with an interactive visualization. Show what happens when nodes are added or removed.

#### Rust Ownership Guide

<p>
  <img src="./screenshots/research-02.png" width="100%" alt="Rust ownership system learning guide" />
</p>

> **Prompt:** Create a learning guide about Rust's ownership system: moves, borrows, lifetimes. Use progressive disclosure from beginner to advanced.

#### CAP Theorem Visual

<p>
  <img src="./screenshots/research-03.png" width="100%" alt="CAP theorem visual explanation" />
</p>

> **Prompt:** Explain the CAP theorem with visual examples of each tradeoff (CP, AP, CA). Include real-world database examples for each category.

#### JWT Token Breakdown

<p>
  <img src="./screenshots/research-04.png" width="100%" alt="Interactive JWT token explainer" />
</p>

> **Prompt:** Build an interactive explainer for how JWT tokens work: show the three parts (header, payload, signature), base64 encoding, and verification flow.

---

### [Reports](./references/reports.md)

#### Sprint Retrospective

<p>
  <img src="./screenshots/reports-01.png" width="100%" alt="Sprint 14 retrospective report" />
</p>

> **Prompt:** Create a sprint retrospective report for Sprint 14: 8 stories completed, 2 carried over, velocity 34 points (up from 28). Include what went well, what didn't, and action items.

#### Incident Post-Mortem

<p>
  <img src="./screenshots/reports-02.png" width="100%" alt="Database connection pool incident timeline" />
</p>

> **Prompt:** Generate an incident post-mortem report: database connection pool exhaustion at 3:42 AM, 47 minutes downtime, root cause was connection leak in new feature. Timeline format.

#### Weekly Engineering Status

<p>
  <img src="./screenshots/reports-03.png" width="100%" alt="Weekly engineering status report with burndown" />
</p>

> **Prompt:** Create a weekly engineering status report: 3 features shipped, 1 P0 bug fixed, 2 tech debt items resolved. Include burndown-style progress visualization.

---

### [Custom Editors](./references/custom-editors.md)

#### Prompt Template Editor

<p>
  <img src="./screenshots/custom-editors-02.png" width="100%" alt="Prompt template editor with live preview" />
</p>

> **Prompt:** Create a prompt template editor: let me define variables with {{variable_name}}, edit the template text, and see a live preview with sample values. Include a Copy Prompt button.

#### Feature Flag Editor

<p>
  <img src="./screenshots/custom-editors-03.png" width="100%" alt="Feature flag configuration editor" />
</p>

> **Prompt:** Build a feature flag configuration editor with toggles for: enable_new_checkout, show_ai_suggestions, beta_analytics_dashboard, dark_mode_v2. Show dependencies (ai_suggestions requires new_checkout). Export as JSON.

---

## Scenarios

| Scenario | Typical Triggers | Examples |
|----------|-----------------|----------|
| Exploration & Planning | Compare options, timelines, risk assessments | Decision matrices, architecture comparisons |
| Code Review | Annotated PRs, module dependency maps | Flow diagrams, code annotations |
| Design Systems | Interactive color swatches, component variant sheets | Palettes, typography scales, button sheets |
| Prototyping | Animation sandboxes, adjustable parameters | Live parameter tuning, theme editors |
| Illustrations & Diagrams | Inline SVG flowcharts, architecture diagrams | Sequence diagrams, pipeline flows |
| Decks / Presentations | Slide-based content with navigation | Kickoff decks, pitch presentations |
| Research & Learning | Collapsible explainers, tabbed code samples | Interactive visualizations, learning guides |
| Reports | Structured docs with charts and timelines | Sprint retros, incident reports, status updates |
| Custom Editors | Drag-and-drop boards, prompt tuners with export | Config editors, template builders |

