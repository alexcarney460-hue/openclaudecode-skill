---
name: openclaudecode
description: Control Claude Code remotely from Telegram. Send messages to your Telegram bot and Claude Code executes them — build features, fix bugs, deploy sites, run commands, all from your phone. Includes a Telegram MCP server and a polling loop that checks for new messages.
license: MIT
metadata:
  author: https://github.com/alexcarney460-hue
  version: "1.0.0"
  domain: remote-control
  triggers: telegram, remote control, mobile control, claude code telegram, bot control, remote development, phone coding
  role: integration
  scope: system
  output-format: mcp-server
  related-skills: skynetx, mcp-developer
---

# OpenClaudeCode

Control Claude Code remotely from Telegram. Send commands from your phone and Claude Code executes them — build features, fix bugs, deploy to production, manage repos, all without touching a terminal.

## How It Works

1. You message your Telegram bot from your phone
2. Claude Code polls for new messages every 1 minute via `/loop`
3. Claude Code reads your message, executes the task, and replies via Telegram
4. You get real-time progress updates in the chat

## Prerequisites

- [Claude Code](https://claude.ai/claude-code) CLI installed
- A Telegram bot (create one via [@BotFather](https://t.me/BotFather))
- Node.js 18+

## Quick Start

### 1. Create a Telegram Bot

1. Open Telegram and message [@BotFather](https://t.me/BotFather)
2. Send `/newbot` and follow the prompts
3. Save the bot token (looks like `123456:ABC-DEF...`)
4. Message your new bot to start a chat
5. Get your chat ID by visiting `https://api.telegram.org/bot<TOKEN>/getUpdates` after sending a message

### 2. Install the Skill

**macOS / Linux:**
```bash
curl -fsSL https://raw.githubusercontent.com/alexcarney460-hue/openclaudecode-skill/main/install.sh | bash
```

**Windows (PowerShell):**
```powershell
irm https://raw.githubusercontent.com/alexcarney460-hue/openclaudecode-skill/main/install.ps1 | iex
```

**Manual:**
```bash
# Install skill files
mkdir -p ~/.claude/skills/openclaudecode
curl -fsSL https://raw.githubusercontent.com/alexcarney460-hue/openclaudecode-skill/main/SKILL.md \
  -o ~/.claude/skills/openclaudecode/SKILL.md

# Install MCP server
mkdir -p ~/.claude/mcp-servers/telegram-bot
curl -fsSL https://raw.githubusercontent.com/alexcarney460-hue/openclaudecode-skill/main/mcp-server/server.mjs \
  -o ~/.claude/mcp-servers/telegram-bot/server.mjs
curl -fsSL https://raw.githubusercontent.com/alexcarney460-hue/openclaudecode-skill/main/mcp-server/package.json \
  -o ~/.claude/mcp-servers/telegram-bot/package.json
cd ~/.claude/mcp-servers/telegram-bot && npm install
```

### 3. Configure Environment

Add your bot credentials:

```bash
# macOS/Linux — add to ~/.zshrc or ~/.bashrc
export TELEGRAM_BOT_TOKEN="your_bot_token_here"
export TELEGRAM_CHAT_ID="your_chat_id_here"

# Windows — set via System Environment Variables or:
setx TELEGRAM_BOT_TOKEN "your_bot_token_here"
setx TELEGRAM_CHAT_ID "your_chat_id_here"
```

### 4. Register the MCP Server

```bash
claude mcp add telegram -- node ~/.claude/mcp-servers/telegram-bot/server.mjs
```

### 5. Start the Loop

In Claude Code, run:
```
/loop 1m check telegram for new messages using get_updates, summarize any new messages and respond appropriately
```

That's it. Now message your bot from Telegram and Claude Code will pick it up within 60 seconds.

## What You Can Do

From your phone, send messages like:

- "Build a landing page for mysite.com"
- "Fix the login bug in the auth module"
- "Push the latest changes to GitHub"
- "Deploy to Vercel"
- "Add a signup button to the header"
- "Run the test suite and tell me what failed"
- "Refactor the API routes to use middleware"

Claude Code will execute the task and reply with progress updates in Telegram.

## MCP Server Tools

The Telegram MCP server provides 5 tools:

| Tool | Description |
|------|-------------|
| `send_message` | Send text messages (supports Markdown/HTML) |
| `get_updates` | Poll for new messages with offset pagination |
| `get_chat` | Get chat info |
| `send_photo` | Send photos by URL |
| `send_document` | Send files/documents |

## Architecture

```
Phone (Telegram) → Telegram API → MCP Server → Claude Code → Execute → Reply via MCP
```

The `/loop` command creates a cron job that fires every minute. Each tick:
1. Calls `get_updates` with offset to get only new messages
2. Summarizes what the user asked
3. Executes the request (code changes, builds, deploys, etc.)
4. Sends results back via `send_message`

## Tips

- **Offset tracking**: Always use the `offset` parameter in `get_updates` to avoid re-processing old messages. Set offset to `last_update_id + 1`.
- **Parse mode**: Use `HTML` parse mode for messages containing special characters like `@`, `_`, or code blocks to avoid Telegram Markdown parser issues.
- **Long tasks**: Claude Code will send intermediate updates for tasks that take multiple steps.
- **Multiple chats**: Set `chat_id` per message to support multiple users/groups.

## Troubleshooting

| Issue | Fix |
|-------|-----|
| Bot not responding | Check `TELEGRAM_BOT_TOKEN` env var is set and restart Claude Code |
| Getting old messages | Use `offset` parameter — set to last `update_id + 1` |
| Markdown parse errors | Switch to `parse_mode: "HTML"` — Telegram's Markdown parser is strict |
| MCP server not loading | Run `claude mcp list` to verify registration, check `~/.claude.json` |

## Uninstall

```bash
rm -rf ~/.claude/skills/openclaudecode
rm -rf ~/.claude/mcp-servers/telegram-bot
claude mcp remove telegram
```

## Links

- [SKYNETx.io](https://skynetx.io) — Agent runtime platform
- [Claude Code](https://claude.ai/claude-code) — Anthropic CLI
- [Telegram Bot API](https://core.telegram.org/bots/api)

## License

MIT
