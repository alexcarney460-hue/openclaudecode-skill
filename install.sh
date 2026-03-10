#!/bin/bash
# OpenClaudeCode Installer for Claude Code
# Usage: curl -fsSL https://raw.githubusercontent.com/alexcarney460-hue/openclaudecode-skill/main/install.sh | bash

set -e

SKILL_DIR="$HOME/.claude/skills/openclaudecode"
MCP_DIR="$HOME/.claude/mcp-servers/telegram-bot"
REPO_URL="https://raw.githubusercontent.com/alexcarney460-hue/openclaudecode-skill/main"

echo "Installing OpenClaudeCode skill for Claude Code..."
echo ""

# Install skill file
echo "[1/3] Installing skill..."
mkdir -p "$SKILL_DIR"
curl -fsSL "$REPO_URL/SKILL.md" -o "$SKILL_DIR/SKILL.md"

# Install MCP server
echo "[2/3] Installing Telegram MCP server..."
mkdir -p "$MCP_DIR"
curl -fsSL "$REPO_URL/mcp-server/server.mjs" -o "$MCP_DIR/server.mjs"
curl -fsSL "$REPO_URL/mcp-server/package.json" -o "$MCP_DIR/package.json"
cd "$MCP_DIR" && npm install --silent

# Register MCP server
echo "[3/3] Registering MCP server with Claude Code..."
claude mcp add telegram -- node "$MCP_DIR/server.mjs" 2>/dev/null || true

echo ""
echo "OpenClaudeCode installed successfully!"
echo ""
echo "Next steps:"
echo "  1. Create a Telegram bot via @BotFather and save the token"
echo "  2. Set environment variables:"
echo "     export TELEGRAM_BOT_TOKEN=\"your_token\""
echo "     export TELEGRAM_CHAT_ID=\"your_chat_id\""
echo "  3. Restart Claude Code"
echo "  4. Run: /loop 1m check telegram for new messages using get_updates, summarize any new messages and respond appropriately"
echo ""
echo "Now you can control Claude Code from your phone via Telegram!"
