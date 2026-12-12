import fs from "node:fs/promises";
import path from "node:path";
import { randomUUID } from "node:crypto";
import { v2 as cloudinary } from "cloudinary";
import sharp from "sharp";
import { config } from "./config.js";

const optimizedImageMaxBytes = 9 * 1024 * 1024;
const supportedImageFormats = new Set(["jpeg", "png", "webp", "gif"]);

function imageOptimizationError(message) {
  const error = new Error(message);
  error.code = "IMAGE_OPTIMIZATION_FAILED";
  return error;
}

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
  return `alpenwild${relativeDirectory ? `/${relativeDirectory}` : ""}`;
}

export async function optimizeImageForUpload(
  filePath,
  maxBytes = optimizedImageMaxBytes,
) {
  const { size } = await fs.stat(filePath);
  if (size <= maxBytes) return null;

  let metadata;
  try {
    metadata = await sharp(filePath, { animated: true }).metadata();
  } catch {
    throw imageOptimizationError(
      "This image could not be read. Please choose a valid image and try again.",
    );
  }
  if (!supportedImageFormats.has(metadata.format) || !metadata.width) {
    throw imageOptimizationError(
      "This image format cannot be automatically resized. Please convert it to JPEG, PNG, WebP, or GIF and try again.",
    );
  }

  const outputPath = path.join(
    path.dirname(filePath),
    `.optimized-${randomUUID()}.${metadata.format === "jpeg" ? "jpg" : metadata.format}`,
  );
  const originalWidth = metadata.width;
  const originalHeight = metadata.height || metadata.width;
  let scale = Math.min(1, Math.sqrt(maxBytes / size) * 0.94);
  let optimized = false;

  try {
    for (let attempt = 0; attempt < 10; attempt += 1) {
      const width = Math.max(1, Math.floor(originalWidth * scale));
      const height = Math.max(1, Math.floor(originalHeight * scale));
      let pipeline = sharp(filePath, { animated: true }).resize({
        width,
        height,
        fit: "inside",
        withoutEnlargement: true,
      });

      if (metadata.format === "jpeg") {
        pipeline = pipeline.jpeg({
          quality: Math.max(48, 84 - attempt * 5),
          mozjpeg: true,
        });
      } else if (metadata.format === "png") {
        pipeline = pipeline.png({ compressionLevel: 9, adaptiveFiltering: true });
      } else if (metadata.format === "webp") {
        pipeline = pipeline.webp({
          quality: Math.max(48, 84 - attempt * 5),
          effort: 6,
        });
      } else {
        pipeline = pipeline.gif({ effort: 10 });
      }

      await pipeline.toFile(outputPath);
      const output = await fs.stat(outputPath);
      if (output.size <= maxBytes) {
        optimized = true;
        return outputPath;
      }

      scale *= 0.82;
    }

    throw imageOptimizationError(
      "This image could not be reduced below 9 MB. Please resize or convert it and try again.",
    );
  } finally {
    if (!optimized) await fs.rm(outputPath, { force: true });
  }
}

export function storageEnabled() {
  return cloudinaryConfigured;
}

export async function storeUploadedFile(file, targetDirectory, filename) {
  let optimizedPath;
  try {
    optimizedPath = await optimizeImageForUpload(file.path);
    const uploadPath = optimizedPath || file.path;
    if (!cloudinaryConfigured) {
      await fs.rename(uploadPath, path.join(targetDirectory, filename));
      return;
    }

    const relativePath = path
      .relative(config.uploadDir, path.join(targetDirectory, filename))
      .replaceAll(path.sep, "/");
    const extension = path.posix.extname(relativePath);
    const publicIdPath = extension
      ? relativePath.slice(0, -extension.length)
      : relativePath;
    await cloudinary.uploader.upload(uploadPath, {
      asset_folder: cloudinaryFolder(targetDirectory),
      public_id: `alpenwild/${publicIdPath}`,
      resource_type: "image",
      overwrite: false,
      unique_filename: false,
      use_filename: false,
    });
  } finally {
    await fs.rm(file.path, { force: true });
    if (optimizedPath) await fs.rm(optimizedPath, { force: true });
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
