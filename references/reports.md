# Reports

Generate HTML reports with visual structure that people actually read.

## When to Use

- Weekly/monthly status updates
- Incident reports and post-mortems
- Project summaries for leadership
- Any recurring document that needs to be scannable

## Layout Patterns

### Status Report
- Header with date range and overall status (on track / at risk / blocked)
- Highlights section: 3-5 wins with visual indicators
- Shipping/slipping classification with colored badges
- Metrics section with mini-charts (sparklines or bar charts)
- Next week's priorities

### Incident Timeline
- Minute-by-minute vertical timeline
- Color-coded by severity/phase (detection → investigation → mitigation → resolved)
- Log excerpts at key moments (collapsible)
- Impact metrics (duration, affected users, etc.)
- Follow-up checklist with checkboxes

### Project Summary
- Progress bar or milestone tracker at the top
- Key decisions made (with reasoning)
- Risks and blockers (colored by severity)
- Team contributions
- Next steps with owners

## Key Elements

- **Scannability**: Someone should get 80% of the value in 30 seconds of scrolling
- **Visual hierarchy**: Important things are big and colored, details are collapsible
- **Charts**: Use inline SVG for simple charts (sparklines, bar charts, progress rings)
- **Status badges**: Color-coded (green=shipped, yellow=in progress, red=blocked)
- **Timestamps**: Clear, human-readable dates and times
- **Collapsible details**: Log excerpts, full data tables hidden by default

## Example Prompt Patterns

- "Generate my weekly status report. Read my git commits and Slack messages from this week. Make it scannable for my boss on a Monday morning."
- "Write an incident report for yesterday's outage. Include a timeline, root cause, and follow-up actions."
- "Create a project summary for leadership. Focus on progress, blockers, and what we need from them."

## Structure Template

```html
<div class="report">
  <header class="report-header">
    <div class="report-meta">
      <h1>Weekly Status Report</h1>
      <span class="date-range">May 6 – May 12, 2026</span>
      <span class="status-badge on-track">On Track</span>
    </div>
  </header>

  <section class="highlights">
    <h2>Highlights</h2>
    <div class="highlight-cards">
      <div class="highlight-card shipped">
        <span class="icon">🚀</span>
        <div class="highlight-text">
          <strong>Launched rate limiting</strong>
          <p>Now handling 10K+ req/s with graceful degradation</p>
        </div>
      </div>
    </div>
  </section>

  <section class="metrics">
    <h2>Metrics</h2>
    <div class="metric-grid">
      <div class="metric-card">
        <span class="metric-value">99.97%</span>
        <span class="metric-label">Uptime</span>
        <svg class="sparkline"><!-- Mini chart --></svg>
      </div>
    </div>
  </section>

  <section class="timeline" id="incident-timeline">
    <h2>Incident Timeline</h2>
    <div class="timeline-track">
      <div class="timeline-event detection">
        <time>14:23 UTC</time>
        <div class="event-content">
          <strong>Alert fired</strong>
          <p>Error rate exceeded 5% threshold</p>
          <details>
            <summary>Log excerpt</summary>
            <pre>ERROR: connection pool exhausted...</pre>
          </details>
        </div>
      </div>
    </div>
  </section>

  <section class="next-steps">
    <h2>Next Week</h2>
    <ul class="priority-list">
      <li class="priority-high">Complete database migration (owner: @alice)</li>
      <li class="priority-medium">Write integration tests for new API</li>
    </ul>
  </section>
</div>
```

## CSS for Scannability

```css
/* Status badges */
.status-badge { padding: 4px 12px; border-radius: 12px; font-weight: 600; }
.status-badge.on-track { background: #dcfce7; color: #166534; }
.status-badge.at-risk { background: #fef9c3; color: #854d0e; }
.status-badge.blocked { background: #fecaca; color: #991b1b; }

/* Timeline */
.timeline-track { border-left: 3px solid var(--border); padding-left: 2rem; }
.timeline-event { position: relative; margin-bottom: 1.5rem; }
.timeline-event::before {
  content: ''; width: 12px; height: 12px; border-radius: 50%;
  position: absolute; left: -2.45rem; top: 0.3rem;
}
.timeline-event.detection::before { background: #f59e0b; }
.timeline-event.resolved::before { background: #10b981; }
```

## Export

- Print-friendly layout via `@media print`
- "Copy as markdown" for pasting into Slack
- Shareable: upload HTML to S3/internal hosting
