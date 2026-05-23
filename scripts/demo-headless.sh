#!/usr/bin/env bash
set -euo pipefail

BOLD="\033[1m"
DIM="\033[2m"
CYAN="\033[36m"
GREEN="\033[32m"
YELLOW="\033[33m"
RESET="\033[0m"

ROOT="$(cd "${0%/*}/.." && pwd)"
printf -v TODAY '%(%Y-%m-%d)T' -1
SLACK_CHANNEL="${SLACK_CHANNEL:-#general}"

# --- Allowed tools ---
ALLOWED_TOOLS="mcp__fred-economic-data__get_rate_data,mcp__fred-economic-data__get_series_info,mcp__slack__slack_get_channel_history,mcp__slack__slack_post_message,mcp__slack__slack_reply_to_thread,mcp__slack__slack_add_reaction,mcp__slack__slack_get_thread_replies,mcp__slack__slack_list_channels,WebFetch,WebSearch,Task,Write,Read,Glob,Grep,Bash(node *),Bash(mkdir *),Bash(start *)"

clear
echo ""
echo -e "${GREEN}${BOLD}Macro Dashboard Agent (headless)${RESET} — ${CYAN}${SLACK_CHANNEL}${RESET}"
echo -e "${DIM}Zero interaction. Reads Slack, researches, builds dashboard, posts summary.${RESET}"
echo ""

PROMPT="Read the Slack channel ${SLACK_CHANNEL} to find the most recent message mentioning @fintech-research. That's our research request.

React to it with :eyes:, then use the /macro-brief skill to research the topic and produce an interactive HTML dashboard. Save it to output/macro-briefing-${TODAY}.html, then post a summary as a threaded reply in Slack and react with :white_check_mark:."

# --- Run Claude headless ---
RESULT=$(claude -p "$PROMPT" \
  --output-format json \
  --allowedTools "$ALLOWED_TOOLS" \
  2>/dev/null)

echo -e "${BOLD}${GREEN}=== Headless Run Complete ===${RESET}"
echo ""

if command -v jq &>/dev/null; then
  echo -e "${BOLD}Result preview:${RESET}"
  echo "$RESULT" | jq -r '.result // .content // "No result field"' 2>/dev/null | head -20
  echo "..."
  echo ""

  COST=$(echo "$RESULT" | jq -r '.cost_usd // "N/A"' 2>/dev/null)
  DURATION=$(echo "$RESULT" | jq -r '.duration_ms // "N/A"' 2>/dev/null)
  SESSION=$(echo "$RESULT" | jq -r '.session_id // "N/A"' 2>/dev/null)

  echo -e "${BOLD}Stats:${RESET}"
  echo -e "  Cost:       ${GREEN}\$${COST}${RESET}"
  echo -e "  Duration:   ${DURATION}ms"
  echo -e "  Session ID: ${DIM}${SESSION}${RESET}"
else
  echo "$RESULT" | head -30
fi

echo ""

# --- Follow-up hint ---
if [ -n "${SESSION:-}" ] && [ "$SESSION" != "N/A" ]; then
  echo -e "${DIM}To follow up:${RESET}"
  echo -e "  claude -p --resume ${SESSION} \"Dig deeper into yield curve inversion risk.\""
  echo ""
fi

# --- Open the dashboard ---
BRIEFING="$ROOT/output/macro-briefing-${TODAY}.html"
if [ -f "$BRIEFING" ]; then
  echo -e "${BOLD}Saved dashboard:${RESET} $BRIEFING"
  echo ""
  echo "Opening in browser..."
  start "$BRIEFING" 2>/dev/null || xdg-open "$BRIEFING" 2>/dev/null || open "$BRIEFING" 2>/dev/null || echo "Open ${BRIEFING} in your browser."
fi
