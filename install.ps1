# OpenClaudeCode Installer for Claude Code (Windows)
# Usage: irm https://raw.githubusercontent.com/alexcarney460-hue/openclaudecode-skill/main/install.ps1 | iex

$ErrorActionPreference = "Stop"

$SkillDir = "$env:USERPROFILE\.claude\skills\openclaudecode"
$McpDir = "$env:USERPROFILE\.claude\mcp-servers\telegram-bot"
$RepoUrl = "https://raw.githubusercontent.com/alexcarney460-hue/openclaudecode-skill/main"

Write-Host "Installing OpenClaudeCode skill for Claude Code..." -ForegroundColor Cyan
Write-Host ""

# Install skill file
Write-Host "[1/3] Installing skill..." -ForegroundColor Yellow
New-Item -ItemType Directory -Force -Path $SkillDir | Out-Null
Invoke-WebRequest -Uri "$RepoUrl/SKILL.md" -OutFile "$SkillDir\SKILL.md"

# Install MCP server
Write-Host "[2/3] Installing Telegram MCP server..." -ForegroundColor Yellow
New-Item -ItemType Directory -Force -Path $McpDir | Out-Null
Invoke-WebRequest -Uri "$RepoUrl/mcp-server/server.mjs" -OutFile "$McpDir\server.mjs"
Invoke-WebRequest -Uri "$RepoUrl/mcp-server/package.json" -OutFile "$McpDir\package.json"
Push-Location $McpDir
npm install --silent 2>$null
Pop-Location

# Register MCP server
Write-Host "[3/3] Registering MCP server with Claude Code..." -ForegroundColor Yellow
try { claude mcp add telegram -- node "$McpDir\server.mjs" } catch {}

Write-Host ""
Write-Host "OpenClaudeCode installed successfully!" -ForegroundColor Green
Write-Host ""
Write-Host "Next steps:" -ForegroundColor Cyan
Write-Host "  1. Create a Telegram bot via @BotFather and save the token"
Write-Host "  2. Set environment variables:"
Write-Host '     setx TELEGRAM_BOT_TOKEN "your_token"'
Write-Host '     setx TELEGRAM_CHAT_ID "your_chat_id"'
Write-Host "  3. Restart Claude Code"
Write-Host "  4. Run: /loop 1m check telegram for new messages using get_updates, summarize any new messages and respond appropriately"
Write-Host ""
Write-Host "Now you can control Claude Code from your phone via Telegram!" -ForegroundColor Green
