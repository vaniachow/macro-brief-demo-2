#!/usr/bin/env bash
set -euo pipefail

BOLD="\033[1m"
GREEN="\033[32m"
RED="\033[31m"
YELLOW="\033[33m"
RESET="\033[0m"

info()  { echo -e "${BOLD}${GREEN}[OK]${RESET}   $1"; }
warn()  { echo -e "${BOLD}${YELLOW}[WARN]${RESET} $1"; }
fail()  { echo -e "${BOLD}${RED}[FAIL]${RESET} $1"; exit 1; }

ROOT="$(cd "${0%/*}/.." && pwd)"

echo -e "\n${BOLD}=== Macro Briefing Demo Setup ===${RESET}\n"

# --- Check Node.js & npm ---
command -v node &>/dev/null && info "Node.js $(node --version)" || fail "Node.js not found. Install from https://nodejs.org"
command -v npm &>/dev/null  && info "npm $(npm --version)"      || fail "npm not found."

# --- Check glow (optional) ---
if command -v glow &>/dev/null; then
  info "glow found"
else
  warn "glow not installed (optional). Install: winget install charmbracelet.glow"
fi

# --- FRED API Key ---
if [ -z "${FRED_API_KEY:-}" ]; then
  echo ""
  echo -e "${YELLOW}FRED_API_KEY not set.${RESET} Get a free key: https://fred.stlouisfed.org/docs/api/api_key.html"
  read -rp "Enter your FRED API key: " FRED_API_KEY
  export FRED_API_KEY
  echo ""
fi

sed -i "s/USER_SETS_THIS/${FRED_API_KEY}/" "$ROOT/.mcp.json" 2>/dev/null || true
info "FRED API key configured"

# --- Build FRED MCP Server ---
echo -e "\n${BOLD}Building FRED MCP server...${RESET}"
cd "$ROOT/mcp-servers/fred-server"
npm install
npm run build
cd "$ROOT"
info "FRED MCP server built"

# --- Output directory ---
mkdir -p "$ROOT/output"
info "Output directory ready"

# --- Validate FRED API Key ---
RESPONSE=$(curl -sf "https://api.stlouisfed.org/fred/series?series_id=FEDFUNDS&api_key=${FRED_API_KEY}&file_type=json" 2>&1) || true
if echo "$RESPONSE" | grep -q '"seriess"'; then
  info "FRED API key valid"
else
  warn "Could not validate FRED API key"
fi

# --- Check Slack bot token ---
echo ""
if grep -q '"SLACK_BOT_TOKEN"' "$ROOT/.mcp.json" 2>/dev/null; then
  info "Slack bot token configured in .mcp.json"
  warn "Make sure the bot is invited to your target channel (/invite @BotName)"
else
  warn "No SLACK_BOT_TOKEN in .mcp.json. Add one from https://api.slack.com/apps"
fi

echo -e "\n${BOLD}${GREEN}=== Setup Complete ===${RESET}"
echo ""
echo "Next:"
echo "  scripts/demo-interactive.sh   (interactive)"
echo "  scripts/demo-headless.sh      (headless, zero interaction)"
echo ""
