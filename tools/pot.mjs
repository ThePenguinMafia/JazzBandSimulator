// Potassium MCP helper (run with Bun).
// Token is read from %APPDATA%/com.pot.potassium-tauri/mcp-token (never hardcoded).
//
// Usage:
//   bun tools/pot.mjs clients
//   bun tools/pot.mjs tools
//   bun tools/pot.mjs run <file.luau> [pid] [waitMs]   execute + read console after it
//   bun tools/pot.mjs exec <file.luau> [pid]
//   bun tools/pot.mjs console [after_cursor] [wait_ms] [pid]
import fs from "node:fs";
import path from "node:path";
import os from "node:os";

const appData = process.env.APPDATA || path.join(os.homedir(), "AppData", "Roaming");
const tokenFile = path.join(appData, "com.pot.potassium-tauri", "mcp-token");
const TOKEN = fs.readFileSync(tokenFile, "utf8").trim();
const ENDPOINT = process.env.POTASSIUM_MCP_URL || "http://127.0.0.1:8225/mcp";

let nextId = 1;

async function rpc(method, params) {
  const res = await fetch(ENDPOINT, {
    method: "POST",
    headers: {
      Authorization: `Bearer ${TOKEN}`,
      "Content-Type": "application/json",
      Accept: "application/json, text/event-stream",
    },
    body: JSON.stringify({ jsonrpc: "2.0", id: nextId++, method, params }),
  });
  const text = await res.text();
  if (!res.ok) throw new Error(`HTTP ${res.status}: ${text}`);
  const dataLines = text.split(/\r?\n/).filter((l) => l.startsWith("data:"));
  const raw = dataLines.length ? dataLines.map((l) => l.slice(5).trim()).join("") : text;
  const json = JSON.parse(raw);
  if (json.error) throw new Error(JSON.stringify(json.error));
  return json.result;
}

async function callTool(name, args) {
  return rpc("tools/call", { name, arguments: args });
}

function printConsole(sc) {
  for (const e of sc.entries ?? []) {
    console.log(`[${e.level}] ${e.text}`);
  }
  console.log(`-- next_cursor=${sc.next_cursor} latest_cursor=${sc.latest_cursor} entries=${(sc.entries ?? []).length}`);
}

const [cmd, ...rest] = process.argv.slice(2);

try {
  if (cmd === "tools") {
    const r = await rpc("tools/list", {});
    for (const t of r.tools) console.log(t.name);
  } else if (cmd === "clients") {
    const r = await callTool("list_clients", {});
    console.log(JSON.stringify(r.structuredContent ?? r, null, 2));
  } else if (cmd === "exec") {
    const source = fs.readFileSync(rest[0], "utf8");
    const r = await callTool("execute_script", { source, pid: rest[1] ?? null });
    console.log(JSON.stringify(r.structuredContent ?? r, null, 2));
  } else if (cmd === "run") {
    const file = rest[0];
    const pid = rest[1] ?? null;
    const waitMs = rest[2] ? Number(rest[2]) : 1500;
    const source = fs.readFileSync(file, "utf8");
    const r = await callTool("execute_script", { source, pid });
    const sc = r.structuredContent ?? {};
    console.log(`dispatched to [${(sc.targets ?? []).join(", ")}] cursor=${sc.console_cursor} (${sc.message ?? ""})`);
    const c = await callTool("read_console", {
      after_cursor: sc.console_cursor ?? null,
      pid,
      wait_ms: waitMs,
      limit: 1000,
    });
    printConsole(c.structuredContent ?? c);
  } else if (cmd === "console") {
    const r = await callTool("read_console", {
      after_cursor: rest[0] !== undefined ? Number(rest[0]) : null,
      wait_ms: rest[1] !== undefined ? Number(rest[1]) : 1000,
      limit: 1000,
      pid: rest[2] ?? null,
    });
    printConsole(r.structuredContent ?? r);
  } else {
    console.log("usage: clients | tools | run <file.luau> [pid] [waitMs] | exec <file.luau> [pid] | console [after] [waitMs] [pid]");
  }
} catch (err) {
  console.error("pot.mjs error:", err?.message ?? err);
  process.exit(1);
}
