import { McpServer } from "@modelcontextprotocol/sdk/server/mcp.js";
import { StdioServerTransport } from "@modelcontextprotocol/sdk/server/stdio.js";
import { z } from "zod";

const BOT_TOKEN = process.env.TELEGRAM_BOT_TOKEN;
const DEFAULT_CHAT_ID = process.env.TELEGRAM_CHAT_ID;
const API = `https://api.telegram.org/bot${BOT_TOKEN}`;

if (!BOT_TOKEN) {
  console.error("TELEGRAM_BOT_TOKEN environment variable is required");
  process.exit(1);
}

async function tg(method, params = {}) {
  const res = await fetch(`${API}/${method}`, {
    method: "POST",
    headers: { "Content-Type": "application/json" },
    body: JSON.stringify(params),
  });
  return res.json();
}

const server = new McpServer({
  name: "telegram-bot",
  version: "1.0.0",
});

server.tool(
  "send_message",
  "Send a message via Telegram bot",
  {
    text: z.string().describe("Message text (supports Markdown)"),
    chat_id: z.string().optional().describe("Chat ID (defaults to configured chat)"),
    parse_mode: z.enum(["Markdown", "MarkdownV2", "HTML"]).optional().describe("Parse mode"),
  },
  async ({ text, chat_id, parse_mode }) => {
    const result = await tg("sendMessage", {
      chat_id: chat_id || DEFAULT_CHAT_ID,
      text,
      parse_mode: parse_mode || "Markdown",
    });
    return { content: [{ type: "text", text: JSON.stringify(result, null, 2) }] };
  }
);

server.tool(
  "get_updates",
  "Get recent messages/updates sent to the bot",
  {
    limit: z.number().optional().describe("Max updates to return (default 10)"),
    offset: z.number().optional().describe("Update offset for pagination"),
  },
  async ({ limit, offset }) => {
    const params = { limit: limit || 10 };
    if (offset) params.offset = offset;
    const result = await tg("getUpdates", params);
    return { content: [{ type: "text", text: JSON.stringify(result, null, 2) }] };
  }
);

server.tool(
  "get_chat",
  "Get info about a chat",
  {
    chat_id: z.string().optional().describe("Chat ID (defaults to configured chat)"),
  },
  async ({ chat_id }) => {
    const result = await tg("getChat", { chat_id: chat_id || DEFAULT_CHAT_ID });
    return { content: [{ type: "text", text: JSON.stringify(result, null, 2) }] };
  }
);

server.tool(
  "send_photo",
  "Send a photo via Telegram bot",
  {
    photo: z.string().describe("Photo URL or file_id"),
    caption: z.string().optional().describe("Photo caption"),
    chat_id: z.string().optional().describe("Chat ID (defaults to configured chat)"),
  },
  async ({ photo, caption, chat_id }) => {
    const params = { chat_id: chat_id || DEFAULT_CHAT_ID, photo };
    if (caption) params.caption = caption;
    const result = await tg("sendPhoto", params);
    return { content: [{ type: "text", text: JSON.stringify(result, null, 2) }] };
  }
);

server.tool(
  "send_document",
  "Send a document/file via Telegram bot",
  {
    document: z.string().describe("Document URL or file_id"),
    caption: z.string().optional().describe("Document caption"),
    chat_id: z.string().optional().describe("Chat ID (defaults to configured chat)"),
  },
  async ({ document, caption, chat_id }) => {
    const params = { chat_id: chat_id || DEFAULT_CHAT_ID, document };
    if (caption) params.caption = caption;
    const result = await tg("sendDocument", params);
    return { content: [{ type: "text", text: JSON.stringify(result, null, 2) }] };
  }
);

const transport = new StdioServerTransport();
await server.connect(transport);
