import assert from "node:assert/strict";
import { mkdtemp, rm, stat } from "node:fs/promises";
import crypto from "node:crypto";
import express from "express";
import { createServer } from "node:http";
import os from "node:os";
import path from "node:path";
import sharp from "sharp";
import test from "node:test";

process.env.CLOUDINARY_CLOUD_NAME = "demo";
process.env.CLOUDINARY_API_KEY = "test";
process.env.CLOUDINARY_API_SECRET = "test";

const { createPublicCategoriesRouter } =
  await import("../src/routes/categories.js");

test("missing category listing thumbnails redirect to Cloudinary", async () => {
  const uploadDir = await mkdtemp(path.join(os.tmpdir(), "alpen-category-"));
  const app = express();
  app.use(
    createPublicCategoriesRouter({
      config: {
        uploadDir,
        categoryListingUploadDir: path.join(uploadDir, "category", "listing"),
      },
      query: async () => ({ rows: [], rowCount: 0 }),
      fs: { stat },
      path,
      crypto,
      sharp,
      categorySelect: () => "",
      serializeCategory: (row) => row,
      categoryBoxImagesFor: async () => new Map(),
      productSelect: () => "",
    }),
  );
  const server = createServer(app);
  await new Promise((resolve) => server.listen(0, "127.0.0.1", resolve));
  const { port } = server.address();

  try {
    const response = await fetch(
      `http://127.0.0.1:${port}/api/public-category-images/listing/17_all_maps.png`,
      { redirect: "manual" },
    );

    assert.equal(response.status, 302);
    assert.equal(response.headers.get("cache-control"), "no-store");
    assert.match(
      response.headers.get("location"),
      /c_fill,g_center,h_183,w_270/,
    );
    assert.match(
      response.headers.get("location"),
      /alpenwild\/category\/listing\/17_all_maps(?:\?|$)/,
    );
    assert.match(response.headers.get("location"), /q_90/);
  } finally {
    await new Promise((resolve, reject) =>
      server.close((error) => (error ? reject(error) : resolve())),
    );
    await rm(uploadDir, { recursive: true, force: true });
  }
});
