import assert from "node:assert/strict";
import { mkdtemp, readFile, rm, stat } from "node:fs/promises";
import os from "node:os";
import path from "node:path";
import sharp from "sharp";
import test from "node:test";
import { optimizeImageForUpload } from "../src/storage.js";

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
  assert.match(script, /alpenwild\/\$\{relativePath\}/);
  assert.match(script, /UPLOAD_CONCURRENCY/);
  assert.match(script, /UPLOAD_MIGRATION_LIMIT/);
  assert.match(script, /\.thumbnail-cache/);
  assert.match(script, /error\?\.error\?\.message/);
  assert.doesNotMatch(script, /cloudinary\.api\.resource/);
  assert.match(script, /isAlreadyUploaded/);
  assert.match(script, /process\.exitCode = 1/);
});

test("Cloudinary assets use nested alpenwild folders and preserve public IDs", async () => {
  const [storage, migration, organizer] = await Promise.all([
    readFile(new URL("../src/storage.js", import.meta.url), "utf8"),
    readFile(
      new URL("../scripts/migrate-uploads-to-cloudinary.js", import.meta.url),
      "utf8",
    ),
    readFile(
      new URL("../scripts/organize-cloudinary-uploads.js", import.meta.url),
      "utf8",
    ),
  ]);
  assert.match(storage, /return `alpenwild/);
  assert.match(storage, /public_id: `alpenwild\//);
  assert.match(migration, /asset_folder: details\.assetFolder/);
  assert.match(migration, /assetFolder: `alpenwild/);
  assert.match(organizer, /return `alpenwild/);
  assert.match(organizer, /asset_folder: assetFolder/);
  assert.match(
    organizer,
    /const resourcesToMove = \[\];[\s\S]*const planned = resourcesToMove\.length/,
  );
  assert.match(
    organizer,
    /Moved \$\{updated\} assets; \$\{planned - updated\} remaining/,
  );
  assert.match(organizer, /process\.argv\.includes\("--apply"\)/);
  assert.match(organizer, /CLOUDINARY_ADMIN_INTERVAL_MS \|\| 8000/);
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
    assert.ok(originalSize > 120 * 1024);

    const optimizedPath = await optimizeImageForUpload(
      sourcePath,
      120 * 1024,
    );
    assert.ok(optimizedPath);
    assert.ok((await stat(optimizedPath)).size <= 120 * 1024);
    assert.equal((await stat(sourcePath)).size, originalSize);
    assert.equal((await sharp(optimizedPath).metadata()).format, "jpeg");
  } finally {
    await rm(directory, { recursive: true, force: true });
  }
});

test("admin upload middleware allows source images for optimization", async () => {
  const app = await readFile(new URL("../src/app.js", import.meta.url), "utf8");
  assert.match(app, /const MAX_ADMIN_UPLOAD_BYTES = 50 \* 1024 \* 1024/);
  assert.equal((app.match(/fileSize: MAX_ADMIN_UPLOAD_BYTES/g) || []).length, 11);
  assert.match(app, /Maximum source upload size is 50 MB/);
  assert.match(app, /error\.code === "IMAGE_OPTIMIZATION_FAILED"/);
});
