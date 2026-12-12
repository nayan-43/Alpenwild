import fs from "node:fs/promises";
import path from "node:path";
import express from "express";

export function createHealthRouter({ query }) {
  const router = express.Router();
  router.get("/api/health", async (_req, res) => {
    try {
      await query("SELECT 1");
      res.json({ ok: true });
    } catch (error) {
      console.error("Health check database query failed:", error);
      res.status(503).json({ ok: false });
    }
  });
  return router;
}

export function createFrontendFallbackRouter() {
  const router = express.Router();
  router.get("/{*splat}", (_req, res, next) => {
    const client = path.resolve(process.cwd(), "dist", "index.html");
    fs.access(client)
      .then(() => res.sendFile(client))
      .catch(() => next());
  });
  return router;
}
