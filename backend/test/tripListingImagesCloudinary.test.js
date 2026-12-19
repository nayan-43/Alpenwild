import assert from "node:assert/strict";
import { mkdtemp, rm } from "node:fs/promises";
import express from "express";
import { createServer } from "node:http";
import os from "node:os";
import path from "node:path";
import test from "node:test";

process.env.CLOUDINARY_CLOUD_NAME = "demo";
process.env.CLOUDINARY_API_KEY = "test";
process.env.CLOUDINARY_API_SECRET = "test";

const { createTripListingImagesRouter } =
  await import("../src/routes/tripListingImages.js");

test("trip listing thumbnail routes redirect missing local files to Cloudinary", async () => {
  const uploadDir = await mkdtemp(path.join(os.tmpdir(), "alpen-thumbnails-"));
  const app = express();
  app.use(
    createTripListingImagesRouter({
      config: {
        uploadDir,
        tripTypeListingUploadDir: path.join(uploadDir, "triptype", "listing"),
        tripListingUploadDir: path.join(uploadDir, "trip", "listing"),
      },
    }),
  );
  const server = createServer(app);
  await new Promise((resolve) => server.listen(0, "127.0.0.1", resolve));
  const { port } = server.address();

  try {
    const tripTypeResponse = await fetch(
      `http://127.0.0.1:${port}/api/trip-type-images/listing/style.jpg`,
      { redirect: "manual" },
    );
    assert.equal(tripTypeResponse.status, 302);
    assert.equal(tripTypeResponse.headers.get("cache-control"), "no-store");
    assert.match(
      tripTypeResponse.headers.get("location"),
      /c_fill,g_center,h_183,w_370/,
    );
    assert.match(
      tripTypeResponse.headers.get("location"),
      /alpenwild\/triptype\/listing\/style(?:\?|$)/,
    );

    const tripResponse = await fetch(
      `http://127.0.0.1:${port}/api/trip-images/listing/summit.jpg`,
      { redirect: "manual" },
    );
    assert.equal(tripResponse.status, 302);
    assert.match(
      tripResponse.headers.get("location"),
      /c_fill,g_center,h_183,w_270/,
    );
    assert.match(
      tripResponse.headers.get("location"),
      /alpenwild\/trip\/listing\/summit(?:\?|$)/,
    );
  } finally {
    await new Promise((resolve, reject) =>
      server.close((error) => (error ? reject(error) : resolve())),
    );
    await rm(uploadDir, { recursive: true, force: true });
  }
});
