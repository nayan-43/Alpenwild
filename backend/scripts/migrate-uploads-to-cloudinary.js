
import fs from "node:fs/promises";
import path from "node:path";
import { v2 as cloudinary } from "cloudinary";
import { config } from "../src/config.js";

const imageExtensions = new Set([
  ".avif",
  ".gif",
  ".heic",
  ".jfif",
  ".jpeg",
  ".jpg",
  ".png",
  ".tif",
  ".tiff",
  ".webp",
]);

if (
  !config.cloudinaryCloudName ||
  !config.cloudinaryApiKey ||
  !config.cloudinaryApiSecret
) {
  throw new Error(
    "CLOUDINARY_CLOUD_NAME, CLOUDINARY_API_KEY, and CLOUDINARY_API_SECRET are required.",
  );
}

cloudinary.config({
  cloud_name: config.cloudinaryCloudName,
  api_key: config.cloudinaryApiKey,
  api_secret: config.cloudinaryApiSecret,
  secure: true,
});

async function filesIn(directory) {
  const entries = await fs.readdir(directory, { withFileTypes: true });
  const files = [];

  for (const entry of entries) {
    const fullPath = path.join(directory, entry.name);

    if (entry.isDirectory()) {
      if (entry.name === ".thumbnail-cache") continue;
      files.push(...(await filesIn(fullPath)));
    } else if (entry.isFile() && entry.name !== ".gitkeep") {
      files.push(fullPath);
    }
  }

  return files;
}

function uploadDetails(filePath) {
  const relativePath = path
    .relative(config.uploadDir, filePath)
    .replaceAll(path.sep, "/");

  const extension = path.posix.extname(relativePath).toLowerCase();
  const image = imageExtensions.has(extension);
  const assetFolder = path.posix.dirname(relativePath);

  const publicId = image
    ? `alpenwild/${relativePath.slice(0, -extension.length)}`
    : `alpenwild/${relativePath}`;

  return {
    publicId,
    assetFolder: `alpenwild${assetFolder === "." ? "" : `/${assetFolder}`}`,
    resourceType: image ? "image" : "raw",
    relativePath,
  };
}

function describeError(error) {
  const message =
    error?.message ??
    error?.error?.message ??
    error?.response?.data?.error?.message ??
    error?.cause?.message;

  const httpCode =
    error?.http_code ??
    error?.error?.http_code ??
    error?.response?.status ??
    error?.statusCode;

  const code = error?.code ?? error?.error?.code;

  const details = [
    message,
    httpCode ? `HTTP ${httpCode}` : "",
    code ? `code ${code}` : "",
  ].filter(Boolean);

  return (
    details.join("; ") ||
    (typeof error === "string" ? error : "Unknown error (no message provided)")
  );
}

function isAlreadyUploaded(error) {
  const message =
    error?.message ??
    error?.error?.message ??
    error?.response?.data?.error?.message;

  return (
    typeof message === "string" &&
    /(?:already exists|already been taken|public_id.*exists|asset.*exists)/i.test(
      message,
    )
  );
}

async function upload(filePath) {
  const details = uploadDetails(filePath);

  try {
    await cloudinary.uploader.upload(filePath, {
      public_id: details.publicId,
      asset_folder: details.assetFolder,
      resource_type: details.resourceType,
      overwrite: false,
      unique_filename: false,
      use_filename: false,
    });

    return true;
  } catch (error) {
    if (isAlreadyUploaded(error)) return false;
    throw error;
  }
}

// Get all files
const allFiles = await filesIn(config.uploadDir);

// Apply optional migration limit
const requestedLimit = process.env.UPLOAD_MIGRATION_LIMIT;

let files = allFiles;

if (requestedLimit) {
  const limit = Number(requestedLimit);

  if (!Number.isSafeInteger(limit) || limit < 1) {
    throw new Error("UPLOAD_MIGRATION_LIMIT must be a positive integer.");
  }

  files = allFiles.slice(0, limit);

  console.log(
    `Limited run: processing ${files.length} of ${allFiles.length} file(s).`,
  );
}

// Upload concurrency
const concurrency = Math.max(
  1,
  Number(process.env.UPLOAD_CONCURRENCY || 4),
);

// Counters
let completed = 0;
let uploaded = 0;
let skipped = 0;
let failed = 0;
let index = 0;

async function worker() {
  while (index < files.length) {
    const current = index;
    index += 1;

    try {
      const wasUploaded = await upload(files[current]);

      if (wasUploaded) {
        uploaded += 1;
      } else {
        skipped += 1;
      }
    } catch (error) {
      failed += 1;

      console.error(
        `Failed: ${files[current]} — ${describeError(error)}`,
      );
    }

    completed += 1;

    if (completed % 25 === 0 || completed === files.length) {
      console.log(
        `Processed ${completed}/${files.length} | Uploaded: ${uploaded} | Skipped: ${skipped} | Failed: ${failed}`,
      );
    }
  }
}

// Start migration
await Promise.all(
  Array.from(
    { length: Math.min(concurrency, files.length) },
    worker,
  ),
);

// Final summary
console.log("\n========== Migration Summary ==========");
console.log(`Total files found: ${allFiles.length}`);
console.log(`Files processed: ${completed}`);
console.log(`Successfully uploaded: ${uploaded}`);
console.log(`Already present (skipped): ${skipped}`);
console.log(`Failed: ${failed}`);
console.log("=======================================");

if (failed > 0) {
  console.error(
    `Migration finished with ${failed} failure(s) out of ${files.length} processed file(s).`,
  );

  process.exitCode = 1;
} else {
  console.log("Migration finished successfully.");
}
