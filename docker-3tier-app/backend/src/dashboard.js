// Dashboard routes: /health, /db-check, /messages
// nginx strips "/api", so the browser's /api/health arrives here as /health
const express = require("express");
const db = require("./database");

const router = express.Router();
router.use(express.json()); // read JSON bodies for POST /messages

const startedAt = Date.now();

// Create the messages table once. If the db is down, try again on the next request.
let tableReady = null;
function ensureTable() {
  if (!tableReady) {
    tableReady = db.schema
      .hasTable("messages")
      .then((exists) => {
        if (exists) return;
        return db.schema.createTable("messages", (t) => {
          t.increments("id");
          t.string("text", 280).notNullable();
          t.timestamp("created_at").defaultTo(db.fn.now());
        });
      })
      .catch((err) => {
        tableReady = null;
        throw err;
      });
  }
  return tableReady;
}
setTimeout(() => ensureTable().catch(() => {}), 3000); // try once at startup

// API alive? (does not touch the database)
router.get("/health", (req, res) => {
  res.json({
    status: "ok",
    service: "backend",
    uptimeSeconds: Math.round((Date.now() - startedAt) / 1000),
  });
});

// Database alive? Measures how long the query takes
router.get("/db-check", async (req, res) => {
  const t0 = Date.now();
  try {
    const [rows] = await db.raw("SELECT VERSION() AS version, NOW() AS now");
    res.json({
      status: "ok",
      version: rows[0].version,
      dbTime: rows[0].now,
      latencyMs: Date.now() - t0,
    });
  } catch (err) {
    res.status(503).json({ status: "error", error: err.message, latencyMs: Date.now() - t0 });
  }
});

// Latest 20 messages, newest first
router.get("/messages", async (req, res) => {
  try {
    await ensureTable();
    const rows = await db("messages").orderBy("id", "desc").limit(20);
    res.json(rows);
  } catch (err) {
    res.status(503).json({ status: "error", error: err.message });
  }
});

// Save a message
router.post("/messages", async (req, res) => {
  const text = ((req.body && req.body.text) || "").trim();
  if (!text) return res.status(400).json({ status: "error", error: "Message cannot be empty" });
  if (text.length > 280) return res.status(400).json({ status: "error", error: "Max 280 characters" });
  try {
    await ensureTable();
    const [id] = await db("messages").insert({ text });
    const row = await db("messages").where({ id }).first();
    res.status(201).json(row);
  } catch (err) {
    res.status(503).json({ status: "error", error: err.message });
  }
});

module.exports = router;
