import assert from "node:assert/strict";
import { mkdtemp, readFile, rm, stat } from "node:fs/promises";
import os from "node:os";
import path from "node:path";
import sharp from "sharp";
import test from "node:test";
import {
  cloudinaryPublicIdForUploadPath,
  optimizeImageForUpload,
} from "../src/storage.js";

test("Cloudinary storage replaces local upload writes", async () => {
  const files = await Promise.all([
    readFile(new URL("../src/storage.js", import.meta.url), "utf8"),
    readFile(new URL("../src/routes/banners.js", import.meta.url), "utf8"),
    readFile(
      new URL("../src/routes/admin/products.js", import.meta.url),
      "utf8",
    ),
  ]);
  assert.match(files[0], /cloudinary\.uploader\.upload/);
  assert.match(files[0], /cloudinaryUrlForUploadPath/);
  assert.match(files[1], /storeUploadedFile/);
  assert.match(files[2], /storeUploadedFile/);
});

test("Cloudinary migration script preserves upload folders", async () => {
  const script = await readFile(
    new URL("../scripts/migrate-uploads-to-cloudinary.js", import.meta.url),
    "utf8",
  );
  assert.match(script, /UPLOAD_CONCURRENCY/);
  assert.match(script, /UPLOAD_MIGRATION_LIMIT/);
  assert.match(script, /\.thumbnail-cache/);
  assert.match(script, /"\.gitkeep", "\.htaccess"/);
  assert.match(script, /Non-media files excluded/);
  assert.match(script, /cloudinary\.uploader\.upload_stream/);
  assert.match(
    script,
    /filename: path\.basename\(filePath\)\.replace\(\/\[\^a-zA-Z0-9\._-\]\/g, "_"\)/,
  );
  assert.match(script, /optimizeImageForUpload\(filePath\)/);
  assert.match(
    script,
    /cloudinaryPublicIdForUploadPath\(relativePath, resourceType\)/,
  );
  assert.match(script, /optimizedPath \|\| filePath/);
  assert.match(script, /fs\.rm\(optimizedPath, \{ force: true \}\)/);
  assert.match(script, /error\?\.error\?\.message/);
  assert.doesNotMatch(script, /cloudinary\.api\.resource/);
  assert.match(script, /isAlreadyUploaded/);
  assert.match(script, /return result\.existing !== true/);
  assert.match(script, /function isTransientUploadError/);
  assert.match(script, /ECONNRESET/);
  assert.match(script, /\[408, 425, 429, 499, 500, 502, 503, 504\]/);
  assert.match(script, /attempt >= 3/);
  assert.match(script, /process\.exitCode = 1/);
});

test("Cloudinary assets use nested alpenwild folders and preserve public IDs", async () => {
  const [storage, migration] = await Promise.all([
    readFile(new URL("../src/storage.js", import.meta.url), "utf8"),
    readFile(
      new URL("../scripts/migrate-uploads-to-cloudinary.js", import.meta.url),
      "utf8",
    ),
  ]);
  assert.match(storage, /return `alpenwild/);
  assert.match(
    storage,
    /public_id: cloudinaryPublicIdForUploadPath\(relativePath, "image"\)/,
  );
  assert.match(migration, /asset_folder: details\.assetFolder/);
  assert.match(migration, /assetFolder: `alpenwild/);
});

test("Cloudinary public IDs safely map reserved filename characters", () => {
  const invalidName = cloudinaryPublicIdForUploadPath(
    "trip/gallery/10_new_small_#10.JPG",
    "image",
  );
  const similarValidName = cloudinaryPublicIdForUploadPath(
    "trip/gallery/10_new_small__10.JPG",
    "image",
  );

  assert.ok(
    invalidName.startsWith("alpenwild/trip/gallery/10_new_small__10--"),
  );
  assert.doesNotMatch(invalidName, /[?&#\\%<>+]/);
  assert.notEqual(invalidName, similarValidName);
  assert.equal(
    cloudinaryPublicIdForUploadPath("trip/boximage/248_Korčula.jpg", "image"),
    "alpenwild/trip/boximage/248_Korčula",
  );
  assert.equal(
    cloudinaryPublicIdForUploadPath("/site-logo.png", "image"),
    "alpenwild/site-logo",
  );
  assert.equal(
    cloudinaryPublicIdForUploadPath("/uploads/site-logo.png", "image"),
    "alpenwild/site-logo",
  );
});

test("oversized admin images are optimized without changing the source", async () => {
  const directory = await mkdtemp(path.join(os.tmpdir(), "alpen-upload-test-"));
  const sourcePath = path.join(directory, "large-image.jpg");
  const pixels = Buffer.alloc(800 * 800 * 3);
  for (let index = 0; index < pixels.length; index += 1) {
    pixels[index] = (index * 73 + Math.floor(index / 11) * 31) % 256;
  }

  try {
    await sharp(pixels, { raw: { width: 800, height: 800, channels: 3 } })
      .jpeg({ quality: 100 })
      .toFile(sourcePath);
    const originalSize = (await stat(sourcePath)).size;
    assert.ok(originalSize > 600 * 1024);

    const optimizedPath = await optimizeImageForUpload(sourcePath, 600 * 1024);
    assert.ok(optimizedPath);
    const optimizedSize = (await stat(optimizedPath)).size;
    assert.ok(optimizedSize <= 600 * 1024);
    assert.ok(optimizedSize >= 450 * 1024);
    assert.equal((await stat(sourcePath)).size, originalSize);
    const optimizedMetadata = await sharp(optimizedPath).metadata();
    assert.equal(optimizedMetadata.format, "jpeg");
    assert.deepEqual(
      [optimizedMetadata.width, optimizedMetadata.height],
      [800, 800],
    );
  } finally {
    await rm(directory, { recursive: true, force: true });
  }
});

test("oversized TIFF images are compressed without changing their dimensions", async () => {
  const directory = await mkdtemp(path.join(os.tmpdir(), "alpen-tiff-test-"));
  const sourcePath = path.join(directory, "large-image.tiff");
  const pixels = Buffer.alloc(800 * 800 * 3);
  for (let index = 0; index < pixels.length; index += 1) {
    pixels[index] = (index * 73 + Math.floor(index / 11) * 31) % 256;
  }

  try {
    await sharp(pixels, { raw: { width: 800, height: 800, channels: 3 } })
      .tiff({ compression: "none" })
      .toFile(sourcePath);
    const originalSize = (await stat(sourcePath)).size;
    assert.ok(originalSize > 600 * 1024);

    const optimizedPath = await optimizeImageForUpload(sourcePath, 600 * 1024);
    assert.ok(optimizedPath);
    assert.ok((await stat(optimizedPath)).size <= 600 * 1024);
    assert.equal((await stat(sourcePath)).size, originalSize);
    const optimizedMetadata = await sharp(optimizedPath).metadata();
    assert.equal(optimizedMetadata.format, "tiff");
    assert.deepEqual(
      [optimizedMetadata.width, optimizedMetadata.height],
      [800, 800],
    );
  } finally {
    await rm(directory, { recursive: true, force: true });
  }
});

test("admin upload middleware allows source images for optimization", async () => {
  const app = await readFile(new URL("../src/app.js", import.meta.url), "utf8");
  assert.match(app, /const MAX_ADMIN_UPLOAD_BYTES = 50 \* 1024 \* 1024/);
  assert.equal(
    (app.match(/fileSize: MAX_ADMIN_UPLOAD_BYTES/g) || []).length,
    11,
  );
  assert.match(app, /Maximum source upload size is 50 MB/);
  assert.match(app, /error\.code === "IMAGE_OPTIMIZATION_FAILED"/);
});
