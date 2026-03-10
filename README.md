# OpenClaudeCode

Control Claude Code remotely from Telegram. Send commands from your phone and Claude Code executes them — build features, fix bugs, deploy to production, all without touching a terminal.

## Install

**macOS / Linux:**
```bash
curl -fsSL https://raw.githubusercontent.com/alexcarney460-hue/openclaudecode-skill/main/install.sh | bash
```

**Windows (PowerShell):**
```powershell
irm https://raw.githubusercontent.com/alexcarney460-hue/openclaudecode-skill/main/install.ps1 | iex
```

## Setup

1. Create a Telegram bot via [@BotFather](https://t.me/BotFather) — save the token
2. Message your bot, then get your chat ID from `https://api.telegram.org/bot<TOKEN>/getUpdates`
3. Set environment variables:
   ```bash
   export TELEGRAM_BOT_TOKEN="your_token"
   export TELEGRAM_CHAT_ID="your_chat_id"
   ```
4. Register the MCP server:
   ```bash
   claude mcp add telegram -- node ~/.claude/mcp-servers/telegram-bot/server.mjs
   ```
5. Start Claude Code and run:
   ```
   /loop 1m check telegram for new messages using get_updates, summarize any new messages and respond appropriately
   ```

Now message your bot from your phone. Claude Code picks it up within 60 seconds and executes your request.

## Examples

Send these messages to your Telegram bot:

- "Build a landing page for mysite.com"
- "Fix the login bug"
- "Push to GitHub and deploy to Vercel"
- "Add a dark mode toggle"
- "Run tests and tell me what failed"

## How It Works

```
Phone (Telegram) → Telegram Bot API → MCP Server → Claude Code → Execute → Reply
```

A polling loop checks for new Telegram messages every minute. When it finds one, Claude Code reads it, executes the task, and sends results back via the bot.

## Pricing

Available on [SKYNETx.io](https://skynetx.io) for **$5** (one-time).

Payment methods:
- **Stripe** (card)
- **Crypto** (USDC/USDT on Ethereum, Base, Polygon, Arbitrum, BSC, Solana)

## What's Included

- Telegram MCP server (5 tools: send_message, get_updates, get_chat, send_photo, send_document)
- Claude Code skill file with full documentation
- Install scripts (bash + PowerShell)
- Loop configuration for auto-polling

## License

MIT
