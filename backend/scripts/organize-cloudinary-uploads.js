import { v2 as cloudinary } from "cloudinary";
import path from "node:path";
import { config } from "../src/config.js";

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

const applyChanges = process.argv.includes("--apply");
const intervalMs = Number(process.env.CLOUDINARY_ADMIN_INTERVAL_MS || 8000);

if (!Number.isSafeInteger(intervalMs) || intervalMs < 8000) {
  throw new Error(
    "CLOUDINARY_ADMIN_INTERVAL_MS must be an integer of at least 8000 to stay below the 500-operations-per-hour limit.",
  );
}

function targetFolder(publicId) {
  const relativePath = publicId.replace(/^alpenwild\//, "");
  const directory = path.posix.dirname(relativePath);
  return `alpenwild${directory === "." ? "" : `/${directory}`}`;
}

function wait(ms) {
  return new Promise((resolve) => setTimeout(resolve, ms));
}

let updated = 0;
let skipped = 0;
let lastRequestAt = 0;

function needsFolderUpdate(resource) {
  const assetFolder = targetFolder(resource.public_id);
  if (resource.asset_folder === assetFolder) {
    skipped += 1;
    return false;
  }

  return true;
}

async function updateFolder(resource) {
  const assetFolder = targetFolder(resource.public_id);

  if (!applyChanges) return;

  const waitFor = intervalMs - (Date.now() - lastRequestAt);
  if (lastRequestAt && waitFor > 0) await wait(waitFor);

  await cloudinary.api.update(resource.public_id, {
    asset_folder: assetFolder,
    resource_type: resource.resource_type,
    type: resource.type,
  });
  lastRequestAt = Date.now();
  updated += 1;

  if (updated % 25 === 0) {
    console.log(`Moved ${updated} assets; ${planned - updated} remaining.`);
  }
}

const resourcesToMove = [];

for (const resourceType of ["image", "raw"]) {
  let nextCursor;
  do {
    const response = await cloudinary.api.resources({
      resource_type: resourceType,
      type: "upload",
      prefix: "alpenwild/",
      max_results: 500,
      ...(nextCursor ? { next_cursor: nextCursor } : {}),
    });

    for (const resource of response.resources || []) {
      if (needsFolderUpdate(resource)) resourcesToMove.push(resource);
    }

    nextCursor = response.next_cursor;
  } while (nextCursor);
}

const planned = resourcesToMove.length;

for (const resource of resourcesToMove) {
  await updateFolder(resource);
}

console.log(
  `${applyChanges ? "Organization complete" : "Dry run complete"}: ${planned} asset(s) to move, ${skipped} already organized${applyChanges ? `, ${updated} moved` : ""}.`,
);
if (!applyChanges && planned > 0) {
  console.log("Review the count, then rerun with -- --apply to move the assets.");
}
