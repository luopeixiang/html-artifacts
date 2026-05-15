#!/usr/bin/env bash
# =============================================================================
# html-artifacts Skill Evaluation Runner
# =============================================================================
#
# Runs real Claude Code sessions with prompts targeting each scenario of the
# html-artifacts skill, verifies skill triggering, and saves generated HTML
# outputs for human review.
#
# Usage:
#   ./run-eval.sh                     # Run all scenarios, save to outputs/eval_<date>
#   ./run-eval.sh --output-dir /path  # Custom output directory
#   ./run-eval.sh --scenario design   # Run only the "design" scenario
#   ./run-eval.sh --prompt-index 2    # Run only prompt #2 from each scenario
#   ./run-eval.sh --list              # List all scenarios and prompts
#
# Environment Variables:
#   CLAUDE_BIN       Path to claude binary (default: $(which claude))
#   CLAUDE_HOME      Path to claude home dir (default: ~/.claude)
#   EVAL_TIMEOUT     Timeout per prompt in seconds (default: 300)
#
# Requirements:
#   - Claude Code CLI installed and authenticated
#   - html-artifacts skill enabled (via superpowers plugin)
# =============================================================================

set -uo pipefail

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
SKILL_DIR="$(cd "$SCRIPT_DIR/.." && pwd)"

# === Environment / Configuration ===
CLAUDE_BIN="${CLAUDE_BIN:-$(which claude 2>/dev/null || echo "claude")}"
CLAUDE_HOME="${CLAUDE_HOME:-$HOME/.claude}"
EVAL_TIMEOUT="${EVAL_TIMEOUT:-300}"

# === CLI Arguments ===
OUTPUT_DIR=""
FILTER_SCENARIO=""
FILTER_PROMPT_INDEX=""
LIST_MODE=false

while [[ $# -gt 0 ]]; do
  case "$1" in
    --output-dir) OUTPUT_DIR="$2"; shift 2 ;;
    --scenario) FILTER_SCENARIO="$2"; shift 2 ;;
    --prompt-index) FILTER_PROMPT_INDEX="$2"; shift 2 ;;
    --list) LIST_MODE=true; shift ;;
    --help|-h)
      head -25 "$0" | grep "^#" | sed 's/^# \?//'
      exit 0
      ;;
    *) echo "Unknown argument: $1"; exit 1 ;;
  esac
done

# Default output directory
if [[ -z "$OUTPUT_DIR" ]]; then
  OUTPUT_DIR="$SKILL_DIR/outputs/eval_$(date +%Y%m%d_%H%M%S)"
fi

# === Colors ===
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[0;33m'
BLUE='\033[0;34m'
CYAN='\033[0;36m'
BOLD='\033[1m'
NC='\033[0m'

# === Prompt Definitions ===
# Each scenario has 3-4 prompts of varying complexity/style
# Format: scenario_name|prompt_text

declare -a PROMPTS=(
  # --- Exploration & Planning (4 prompts) ---
  "exploration|Compare 3 approaches to implement real-time notifications: WebSocket, SSE, and long polling. Show pros, cons, and when to use each."
  "exploration|I need to choose between PostgreSQL, MongoDB, and DynamoDB for a multi-tenant SaaS app. Create a visual decision matrix."
  "exploration|Brainstorm 4 different architecture patterns for a video processing pipeline: monolith, microservices, event-driven, and serverless. Visual comparison please."
  "exploration|Show me my options for state management in a React app: Redux, Zustand, Jotai, and React Context. Compare bundle size, learning curve, and DX."

  # --- Code Review (3 prompts) ---
  "code-review|Review this function and visualize the findings:\n\nfunction processOrder(order) {\n  let total = 0;\n  for (let i = 0; i < order.items.length; i++) {\n    if (order.items[i].price > 0) {\n      total += order.items[i].price * order.items[i].quantity;\n      if (order.items[i].discount) {\n        total -= order.items[i].discount;\n      }\n    }\n  }\n  if (order.coupon) { total = total * 0.9; }\n  order.total = total;\n  return order;\n}"
  "code-review|Visualize the module dependencies of a typical Express.js REST API: routes -> controllers -> services -> repositories -> database. Show the layers and data flow."
  "code-review|Create a visual explanation of how this auth middleware works: check JWT token -> decode payload -> verify expiry -> attach user to request -> call next(). Show the happy path and error branches."

  # --- Design Systems (4 prompts) ---
  "design|Create an interactive color palette for a fintech app. Include primary, secondary, accent, success, warning, error colors with light and dark variants. Show contrast ratios."
  "design|Design a typography scale for a documentation site. Show heading levels h1-h6, body text, captions, and code blocks with actual rendered examples."
  "design|Show all button variants for a design system: sizes (sm/md/lg), states (default/hover/active/disabled), and styles (primary/secondary/outline/ghost/danger)."
  "design|Create a spacing system visualization: 4px base unit, show spacing tokens from xs (4px) to 3xl (64px) with visual blocks and use-case labels."

  # --- Prototyping (3 prompts) ---
  "prototyping|Build an animation sandbox where I can tune a card flip animation: adjust duration, easing curve, perspective distance, and rotation axis. Show live preview."
  "prototyping|Create a color theme tuner: let me adjust primary hue, saturation, and lightness with sliders, and show a live preview of a sample UI card, button, and nav bar with those colors."
  "prototyping|Prototype a toast notification system: let me configure position (top/bottom, left/right/center), animation style (slide/fade/bounce), auto-dismiss timing, and max stack count. Show live demos."

  # --- Illustrations & Diagrams (4 prompts) ---
  "illustrations|Draw an architecture diagram for a Kubernetes-based microservices deployment: ingress -> API gateway -> 3 services -> shared Redis cache -> PostgreSQL cluster."
  "illustrations|Create a flowchart showing the CI/CD pipeline: commit -> lint -> test -> build -> staging deploy -> integration tests -> production deploy with approval gate."
  "illustrations|Visualize the OAuth 2.0 authorization code flow as a sequence diagram between Browser, Client App, Auth Server, and Resource Server."
  "illustrations|Draw a data flow diagram for a real-time analytics pipeline: event producers -> Kafka -> stream processor -> time-series DB -> dashboard + alerts."

  # --- Decks / Presentations (3 prompts) ---
  "decks|Create a 5-slide technical presentation about WebAssembly: what it is, how it works, performance benefits, use cases, and getting started."
  "decks|Make a project kickoff deck: problem statement, proposed solution, timeline (3 sprints), team roles, and success metrics. Use a clean modern style."
  "decks|Build a 4-slide pitch deck for a developer tool that uses AI to generate database migrations from natural language descriptions."

  # --- Research & Learning (4 prompts) ---
  "research|Explain how consistent hashing works with an interactive visualization. Show what happens when nodes are added or removed."
  "research|Create a learning guide about Rust's ownership system: moves, borrows, lifetimes. Use progressive disclosure from beginner to advanced."
  "research|Explain the CAP theorem with visual examples of each tradeoff (CP, AP, CA). Include real-world database examples for each category."
  "research|Build an interactive explainer for how JWT tokens work: show the three parts (header, payload, signature), base64 encoding, and verification flow."

  # --- Reports (3 prompts) ---
  "reports|Create a sprint retrospective report for Sprint 14: 8 stories completed, 2 carried over, velocity 34 points (up from 28). Include what went well, what didn't, and action items."
  "reports|Generate an incident post-mortem report: database connection pool exhaustion at 3:42 AM, 47 minutes downtime, root cause was connection leak in new feature. Timeline format."
  "reports|Create a weekly engineering status report: 3 features shipped, 1 P0 bug fixed, 2 tech debt items resolved. Include burndown-style progress visualization."

  # --- Custom Editors (3 prompts) ---
  "custom-editors|Build a drag-and-drop priority board where I can arrange these items into Now/Next/Later/Never columns: API rate limiting, dark mode, SSO integration, mobile app, search rewrite, monitoring dashboard. Include export as markdown."
  "custom-editors|Create a prompt template editor: let me define variables with {{variable_name}}, edit the template text, and see a live preview with sample values. Include a Copy Prompt button."
  "custom-editors|Build a feature flag configuration editor with toggles for: enable_new_checkout, show_ai_suggestions, beta_analytics_dashboard, dark_mode_v2. Show dependencies (ai_suggestions requires new_checkout). Export as JSON."
)

# === List Mode ===
if [[ "$LIST_MODE" == true ]]; then
  echo ""
  echo "html-artifacts Eval Prompts"
  echo "==========================="
  echo ""
  current_scenario=""
  idx=0
  for entry in "${PROMPTS[@]}"; do
    IFS='|' read -r scenario prompt <<< "$entry"
    if [[ "$scenario" != "$current_scenario" ]]; then
      current_scenario="$scenario"
      echo -e "${BOLD}${CYAN}[$scenario]${NC}"
    fi
    idx=$((idx + 1))
    echo "  $idx. ${prompt:0:100}..."
    echo ""
  done
  echo "Total: ${#PROMPTS[@]} prompts across 9 scenarios"
  exit 0
fi

# === Preflight Checks ===
echo -e "${BOLD}╔══════════════════════════════════════════════╗${NC}"
echo -e "${BOLD}║   html-artifacts Skill Evaluation            ║${NC}"
echo -e "${BOLD}╚══════════════════════════════════════════════╝${NC}"
echo ""

# Check claude binary
if ! command -v "$CLAUDE_BIN" &>/dev/null; then
  echo -e "${RED}ERROR:${NC} Claude binary not found at: $CLAUDE_BIN"
  echo "  Set CLAUDE_BIN environment variable or install Claude Code."
  exit 1
fi
echo -e "  Claude binary: ${GREEN}$CLAUDE_BIN${NC}"
echo -e "  Claude home:   $CLAUDE_HOME"
echo -e "  Timeout:       ${EVAL_TIMEOUT}s per prompt"
echo -e "  Output dir:    $OUTPUT_DIR"
echo -e "  Skill dir:     $SKILL_DIR"

if [[ -n "$FILTER_SCENARIO" ]]; then
  echo -e "  Filter:        scenario=${CYAN}$FILTER_SCENARIO${NC}"
fi
if [[ -n "$FILTER_PROMPT_INDEX" ]]; then
  echo -e "  Filter:        prompt_index=$FILTER_PROMPT_INDEX"
fi
echo ""

# Create output directory
mkdir -p "$OUTPUT_DIR"

# === Run Evaluations ===
TOTAL=0
PASSED=0
FAILED=0
SKIPPED=0

# Track results for summary
declare -a RESULTS=()

run_prompt() {
  local scenario="$1"
  local prompt="$2"
  local idx="$3"

  local scenario_dir="$OUTPUT_DIR/$scenario"
  mkdir -p "$scenario_dir"

  local slug="${scenario}_$(printf '%02d' "$idx")"
  local html_output="$scenario_dir/${slug}.html"
  local log_file="$scenario_dir/${slug}.log"
  local transcript_file="$scenario_dir/${slug}_transcript.jsonl"

  echo -e "  ${BLUE}[$scenario #$idx]${NC} ${prompt:0:80}..."

  # Create a temp project for the session
  local temp_project
  temp_project=$(mktemp -d)
  trap "rm -rf '$temp_project'" RETURN

  # Create a timestamp marker before running (for file discovery)
  local marker_file="$scenario_dir/.marker_${slug}"
  touch "$marker_file"
  sleep 1  # ensure filesystem timestamp granularity

  # Run Claude Code
  local start_time
  start_time=$(date +%s)

  # Use timeout/gtimeout if available, otherwise a shell-based fallback
  local TIMEOUT_CMD=""
  if command -v gtimeout &>/dev/null; then
    TIMEOUT_CMD="gtimeout"
  elif command -v timeout &>/dev/null; then
    TIMEOUT_CMD="timeout"
  fi

  if [[ -n "$TIMEOUT_CMD" ]]; then
    "$TIMEOUT_CMD" "$EVAL_TIMEOUT" "$CLAUDE_BIN" -p "$prompt" \
      --allowed-tools=all \
      --add-dir "$temp_project" \
      --permission-mode bypassPermissions \
      > "$log_file" 2>&1 || true
  else
    # Shell-based timeout fallback for macOS without coreutils
    "$CLAUDE_BIN" -p "$prompt" \
      --allowed-tools=all \
      --add-dir "$temp_project" \
      --permission-mode bypassPermissions \
      > "$log_file" 2>&1 &
    local pid=$!
    local elapsed=0
    while kill -0 "$pid" 2>/dev/null; do
      sleep 2
      elapsed=$((elapsed + 2))
      if [[ $elapsed -ge $EVAL_TIMEOUT ]]; then
        kill -9 "$pid" 2>/dev/null || true
        wait "$pid" 2>/dev/null || true
        echo "    [TIMEOUT after ${EVAL_TIMEOUT}s]" >> "$log_file"
        break
      fi
    done
    wait "$pid" 2>/dev/null || true
  fi

  local end_time
  end_time=$(date +%s)
  local duration=$((end_time - start_time))

  # Find session transcript
  local working_dir_escaped
  working_dir_escaped=$(echo "$SKILL_DIR" | tr '/' '-' | sed 's/^-//')
  local session_dir="$CLAUDE_HOME/projects/$working_dir_escaped"
  local session_file
  session_file=$(find "$session_dir" -name "*.jsonl" -type f -mmin -$((EVAL_TIMEOUT / 60 + 2)) 2>/dev/null | sort -r | head -1)

  # Copy transcript if found
  if [[ -n "$session_file" && -f "$session_file" ]]; then
    cp "$session_file" "$transcript_file"
  fi

  # Check 1: Was the skill triggered?
  local skill_triggered=false
  if [[ -n "$session_file" && -f "$session_file" ]]; then
    if grep -q '"skill"' "$session_file" 2>/dev/null; then
      skill_triggered=true
    fi
  fi

  # Check 2: Was an HTML file generated?
  local html_found=false
  local generated_html=""

  # Look in temp project first
  generated_html=$(find "$temp_project" -name "*.html" -type f 2>/dev/null | head -1)

  # Also look in the current directory (skill dir) for recently created HTML
  if [[ -z "$generated_html" ]]; then
    generated_html=$(find "$SKILL_DIR" -maxdepth 1 -name "*.html" -type f -newer "$marker_file" 2>/dev/null | head -1)
  fi

  # Also check subdirectories (Claude might create in a subdirectory)
  if [[ -z "$generated_html" ]]; then
    generated_html=$(find "$SKILL_DIR" -name "*.html" -type f -newer "$marker_file" \
      -not -path "*/scripts/*" -not -path "*/outputs/*" -not -path "*/node_modules/*" \
      2>/dev/null | head -1)
  fi

  # Clean up marker
  rm -f "$marker_file"

  if [[ -n "$generated_html" && -f "$generated_html" ]]; then
    html_found=true
    cp "$generated_html" "$html_output"
    # Clean up if it was generated in skill dir
    if [[ "$generated_html" == "$SKILL_DIR/"* ]]; then
      rm -f "$generated_html"
    fi
  fi

  # Check 3: HTML quality (basic checks if file exists)
  local html_valid=false
  if [[ "$html_found" == true && -f "$html_output" ]]; then
    if grep -qi "<!DOCTYPE html>" "$html_output" && \
       grep -qi "charset" "$html_output" && \
       grep -q "<style>" "$html_output"; then
      html_valid=true
    fi
  fi

  # Report results
  local status="FAIL"
  if [[ "$html_found" == true && "$html_valid" == true ]]; then
    status="PASS"
    PASSED=$((PASSED + 1))
    echo -e "    ${GREEN}[PASS]${NC} HTML generated ($(wc -c < "$html_output" | tr -d ' ') bytes, ${duration}s)"
    if [[ "$skill_triggered" == true ]]; then
      echo -e "    ${GREEN}  ✓${NC} Skill tool invoked"
    else
      echo -e "    ${YELLOW}  ~${NC} Skill tool not explicitly invoked (may have triggered implicitly)"
    fi
  elif [[ "$html_found" == true ]]; then
    status="WARN"
    PASSED=$((PASSED + 1))
    echo -e "    ${YELLOW}[WARN]${NC} HTML generated but may be incomplete (${duration}s)"
  else
    status="FAIL"
    FAILED=$((FAILED + 1))
    echo -e "    ${RED}[FAIL]${NC} No HTML output generated (${duration}s)"
    if [[ "$skill_triggered" == true ]]; then
      echo -e "    ${YELLOW}  ~${NC} Skill was triggered but no file produced"
    fi
  fi

  RESULTS+=("$status|$scenario|$idx|$duration|$(basename "$html_output")")
  echo ""
}

# Main evaluation loop
echo -e "${BOLD}Running evaluations...${NC}"
echo ""

current_scenario=""
prompt_within_scenario=0

for i in "${!PROMPTS[@]}"; do
  IFS='|' read -r scenario prompt <<< "${PROMPTS[$i]}"

  # Track per-scenario index
  if [[ "$scenario" != "$current_scenario" ]]; then
    current_scenario="$scenario"
    prompt_within_scenario=0
  fi
  prompt_within_scenario=$((prompt_within_scenario + 1))

  # Apply filters
  if [[ -n "$FILTER_SCENARIO" && "$scenario" != "$FILTER_SCENARIO" ]]; then
    SKIPPED=$((SKIPPED + 1))
    continue
  fi
  if [[ -n "$FILTER_PROMPT_INDEX" && "$prompt_within_scenario" != "$FILTER_PROMPT_INDEX" ]]; then
    SKIPPED=$((SKIPPED + 1))
    continue
  fi

  TOTAL=$((TOTAL + 1))

  # Print scenario header on first prompt
  if [[ $prompt_within_scenario -eq 1 || -n "$FILTER_PROMPT_INDEX" ]]; then
    echo -e "${BOLD}━━━ ${CYAN}$scenario${NC} ${BOLD}━━━${NC}"
    echo ""
  fi

  # Must run from skill directory for skill to be loaded
  cd "$SKILL_DIR"
  run_prompt "$scenario" "$prompt" "$prompt_within_scenario"
done

# === Generate Summary Report ===
SUMMARY_FILE="$OUTPUT_DIR/eval-summary.md"
cat > "$SUMMARY_FILE" << EOF
# html-artifacts Eval Results

**Date:** $(date '+%Y-%m-%d %H:%M:%S')
**Claude:** $CLAUDE_BIN
**Total:** $TOTAL prompts | **Pass:** $PASSED | **Fail:** $FAILED | **Skipped:** $SKIPPED

## Results

| Status | Scenario | # | Time | Output |
|--------|----------|---|------|--------|
EOF

for result in "${RESULTS[@]}"; do
  IFS='|' read -r status scenario idx duration filename <<< "$result"
  case "$status" in
    PASS) badge="✅" ;;
    WARN) badge="⚠️" ;;
    FAIL) badge="❌" ;;
    *) badge="❓" ;;
  esac
  echo "| $badge $status | $scenario | $idx | ${duration}s | $filename |" >> "$SUMMARY_FILE"
done

cat >> "$SUMMARY_FILE" << EOF

## How to Review

Open the generated HTML files in a browser to evaluate quality:

\`\`\`bash
# Open all outputs for a scenario
open $OUTPUT_DIR/exploration/*.html

# Open a specific output
open $OUTPUT_DIR/design/design_01.html
\`\`\`

## Quality Checklist

For each HTML file, verify:
- [ ] Self-contained (opens correctly when double-clicked)
- [ ] Dark mode support
- [ ] Responsive layout
- [ ] Content matches the prompt intent
- [ ] Visual quality is high (modern typography, spacing, colors)
- [ ] Interactive elements work (if applicable)
- [ ] Export buttons present (for editor/tool type outputs)
EOF

# === Print Final Summary ===
echo ""
echo -e "${BOLD}╔══════════════════════════════════════════════╗${NC}"
echo -e "${BOLD}║   Evaluation Summary                         ║${NC}"
echo -e "${BOLD}╠══════════════════════════════════════════════╣${NC}"
echo -e "║  Total run:    $TOTAL"
echo -e "║  ${GREEN}Passed:${NC}      $PASSED"
echo -e "║  ${RED}Failed:${NC}      $FAILED"
echo -e "║  Skipped:     $SKIPPED"
echo -e "║"
echo -e "║  Output dir:  $OUTPUT_DIR"
echo -e "║  Summary:     $SUMMARY_FILE"
echo -e "${BOLD}╚══════════════════════════════════════════════╝${NC}"
echo ""

if [[ $FAILED -gt 0 ]]; then
  echo -e "${RED}Some prompts failed to generate HTML.${NC}"
  echo "Check individual logs: $OUTPUT_DIR/<scenario>/<slug>.log"
  exit 1
else
  echo -e "${GREEN}All prompts generated HTML successfully.${NC}"
  echo "Review outputs: open $OUTPUT_DIR/<scenario>/*.html"
  exit 0
fi
