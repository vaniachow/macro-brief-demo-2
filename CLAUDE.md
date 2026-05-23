# Macro Briefing Research Agent — Demo 2

This repo contains a demo showcasing Claude Code capabilities: **MCP**, **Agent SDK / headless mode**, and **subagents (context engineering)**.

## Scenario

A treasury team needs a macro briefing on the Fed rate decision's impact on cost of capital and merchant pricing. Claude decomposes the request, spawns parallel subagents (FRED data + web research), and synthesizes an interactive HTML dashboard with Chart.js charts, metric cards, and styled analysis sections.

## Architecture

- **FRED MCP Server** (`mcp-servers/fred-server/`): Custom TypeScript MCP server querying Federal Reserve Economic Data
- **Skill file** (`.claude/skills/macro-brief/SKILL.md`): Orchestration instructions for the research workflow
- **Demo scripts** (`scripts/`): Setup, interactive demo (Part A), and headless demo (Part B)

## Running

1. Get a free FRED API key: https://fred.stlouisfed.org/docs/api/api_key.html
2. `export FRED_API_KEY=your_key`
3. `bash scripts/setup.sh`
4. `bash scripts/demo-interactive.sh` (Part A) or `bash scripts/demo-headless.sh` (Part B)
