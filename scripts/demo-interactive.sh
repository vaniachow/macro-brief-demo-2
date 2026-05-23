#!/usr/bin/env bash
set -euo pipefail

BOLD="\033[1m"
DIM="\033[2m"
CYAN="\033[36m"
GREEN="\033[32m"
RESET="\033[0m"

ROOT="$(cd "${0%/*}/.." && pwd)"
printf -v TODAY '%(%Y-%m-%d)T' -1
SLACK_CHANNEL="${SLACK_CHANNEL:-#general}"

clear
echo ""
echo -e "${GREEN}${BOLD}Macro Dashboard Agent${RESET} — reading ${CYAN}${SLACK_CHANNEL}${RESET}"
echo ""

PROMPT="Read the Slack channel ${SLACK_CHANNEL} to find the most recent message mentioning @fintech-research. That's our research request.

React to it with :eyes:, then use the /macro-brief skill to research the topic and produce an interactive HTML dashboard. Save it to output/macro-briefing-${TODAY}.html, then post a summary as a threaded reply in Slack and react with :white_check_mark:."

claude "$PROMPT"

# --- Open the dashboard ---
echo ""
echo -e "${BOLD}${GREEN}=== Dashboard Complete ===${RESET}"
echo ""

BRIEFING="$ROOT/output/macro-briefing-${TODAY}.html"
if [ -f "$BRIEFING" ]; then
  echo -e "Dashboard saved: ${CYAN}${BRIEFING}${RESET}"
  echo "Opening in browser..."
  start "$BRIEFING" 2>/dev/null || xdg-open "$BRIEFING" 2>/dev/null || open "$BRIEFING" 2>/dev/null || echo "Open ${BRIEFING} in your browser."
else
  LATEST=$(ls -t "$ROOT"/output/macro-briefing-*.html 2>/dev/null | head -1)
  if [ -n "${LATEST:-}" ]; then
    echo -e "Found: ${CYAN}${LATEST}${RESET}"
    echo "Opening in browser..."
    start "$LATEST" 2>/dev/null || xdg-open "$LATEST" 2>/dev/null || open "$LATEST" 2>/dev/null || echo "Open ${LATEST} in your browser."
  else
    echo "Dashboard file not found at: $BRIEFING"
  fi
fi
