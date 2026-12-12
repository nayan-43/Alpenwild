import assert from "node:assert/strict";
import { readFile } from "node:fs/promises";
import test from "node:test";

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
