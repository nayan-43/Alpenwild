import fs from "node:fs/promises";
import path from "node:path";
import { v2 as cloudinary } from "cloudinary";
import { config } from "./config.js";

const cloudinaryConfigured = Boolean(
  config.cloudinaryCloudName &&
  config.cloudinaryApiKey &&
  config.cloudinaryApiSecret,
);

if (cloudinaryConfigured) {
  cloudinary.config({
    cloud_name: config.cloudinaryCloudName,
    api_key: config.cloudinaryApiKey,
    api_secret: config.cloudinaryApiSecret,
    secure: true,
  });
}

function cloudinaryFolder(targetDirectory) {
  const relativeDirectory = path
    .relative(config.uploadDir, targetDirectory)
    .replaceAll(path.sep, "/");
  return `alpenwild/${relativeDirectory || "root"}`;
}

export function storageEnabled() {
  return cloudinaryConfigured;
}

export async function storeUploadedFile(file, targetDirectory, filename) {
  if (!cloudinaryConfigured) {
    await fs.rename(file.path, path.join(targetDirectory, filename));
    return;
  }

  try {
    await cloudinary.uploader.upload(file.path, {
      folder: cloudinaryFolder(targetDirectory),
      public_id: path.basename(filename, path.extname(filename)),
      resource_type: "image",
      overwrite: false,
      unique_filename: false,
      use_filename: false,
    });
  } finally {
    await fs.rm(file.path, { force: true });
  }
}

export async function deleteStoredFile(relativePath) {
  if (!relativePath) return;
  if (!cloudinaryConfigured) return;
  const normalized = String(relativePath).replace(/^\/?uploads\//, "");
  const extension = path.extname(normalized).toLowerCase();
  const imageExtension = [
    ".jpg",
    ".jpeg",
    ".png",
    ".gif",
    ".webp",
    ".avif",
    ".heic",
  ].includes(extension);
  const publicId = imageExtension
    ? `alpenwild/${normalized.slice(0, -extension.length).replaceAll("\\", "/")}`
    : `alpenwild/${normalized.replaceAll("\\", "/")}`;
  await cloudinary.uploader.destroy(publicId, {
    resource_type: imageExtension ? "image" : "raw",
  });
}

export function cloudinaryUrlForUploadPath(uploadPath) {
  if (!cloudinaryConfigured) return "";
  const normalized = String(uploadPath || "")
    .replace(/^\/?uploads\//, "")
    .replaceAll("\\", "/");
  const extension = path.posix.extname(normalized);
  if (!extension) return "";
  const imageExtension = [
    ".jpg",
    ".jpeg",
    ".png",
    ".gif",
    ".webp",
    ".avif",
    ".heic",
  ].includes(extension.toLowerCase());
  const publicId = imageExtension
    ? `alpenwild/${normalized.slice(0, -extension.length)}`
    : `alpenwild/${normalized}`;
  return cloudinary.url(publicId, {
    secure: true,
    resource_type: imageExtension ? "image" : "raw",
    ...(imageExtension ? { format: extension.slice(1) } : {}),
  });
}
