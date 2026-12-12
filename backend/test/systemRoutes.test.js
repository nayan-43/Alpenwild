import assert from "node:assert/strict";
import express from "express";
import { createServer } from "node:http";
import { readFile } from "node:fs/promises";
import test from "node:test";
import { createHealthRouter } from "../src/routes/system.js";

async function requestHealth(query) {
  const app = express();
  app.use(createHealthRouter({ query }));
  const server = createServer(app);
  await new Promise((resolve) => server.listen(0, "127.0.0.1", resolve));
  const { port } = server.address();
  try {
    return await fetch(`http://127.0.0.1:${port}/api/health`);
  } finally {
    await new Promise((resolve, reject) =>
      server.close((error) => (error ? reject(error) : resolve())),
    );
  }
}

test("health and frontend fallback routes retain their app registration order", async () => {
  const app = await readFile(new URL("../src/app.js", import.meta.url), "utf8");
  const routes = await readFile(
    new URL("../src/routes/system.js", import.meta.url),
    "utf8",
  );
  const accessIndex = app.indexOf("createApiAccessMiddleware({");
  const healthIndex = app.indexOf("app.use(createHealthRouter({ query }))");
  const errorHandlerIndex = app.indexOf("app.use((error, req, res");
  const fallbackIndex = app.indexOf("app.use(createFrontendFallbackRouter())");

  assert.ok(accessIndex >= 0);
  assert.ok(healthIndex > accessIndex);
  assert.ok(errorHandlerIndex >= 0);
  assert.ok(fallbackIndex > errorHandlerIndex);
  assert.match(routes, /router\.get\("\/api\/health"/);
  assert.match(routes, /await query\("SELECT 1"\)/);
  assert.match(routes, /res\.json\(\{ ok: true \}\)/);
  assert.match(routes, /res\.status\(503\)\.json\(\{ ok: false \}\)/);
  assert.match(routes, /router\.get\("\/\{\*splat\}"/);
  assert.match(
    routes,
    /path\.resolve\(process\.cwd\(\), "dist", "index\.html"\)/,
  );
  assert.match(routes, /fs\.access\(client\)[\s\S]*?res\.sendFile\(client\)/);
  assert.match(routes, /\.catch\(\(\) => next\(\)\)/);
});

test("health endpoint queries PostgreSQL and reports unavailable database", async () => {
  let executedSql = "";
  const healthyResponse = await requestHealth(async (sql) => {
    executedSql = sql;
    return { rows: [] };
  });
  assert.equal(healthyResponse.status, 200);
  assert.deepEqual(await healthyResponse.json(), { ok: true });
  assert.equal(executedSql, "SELECT 1");

  const originalConsoleError = console.error;
  console.error = () => {};
  try {
    const unavailableResponse = await requestHealth(async () => {
      throw new Error("database unavailable");
    });
    assert.equal(unavailableResponse.status, 503);
    assert.deepEqual(await unavailableResponse.json(), { ok: false });
  } finally {
    console.error = originalConsoleError;
  }
});
