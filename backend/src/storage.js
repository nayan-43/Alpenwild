import fs from "node:fs/promises";
import path from "node:path";
import { createHash, randomUUID } from "node:crypto";
import { v2 as cloudinary } from "cloudinary";
import sharp from "sharp";
import { config } from "./config.js";

const optimizedImageMaxBytes = 9 * 1024 * 1024;
const supportedImageFormats = new Set(["jpeg", "png", "webp", "gif", "tiff"]);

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

export function cloudinaryPublicIdForUploadPath(relativePath, resourceType) {
  const normalized = String(relativePath || "")
    .replaceAll("\\", "/")
    .replace(/^\/+/, "")
    .replace(/^uploads\//i, "");
  const extension = path.posix.extname(normalized);
  const idPath =
    resourceType === "image" && extension
      ? normalized.slice(0, -extension.length)
      : normalized;
  const safePath = idPath
    .split("/")
    .map((segment) => {
      if (!/[?&#\\%<>+]/.test(segment)) return segment;
      const safeSegment = segment.replace(/[?&#\\%<>+]/g, "_");
      const suffix = createHash("sha256")
        .update(segment)
        .digest("hex")
        .slice(0, 12);
      return `${safeSegment}--${suffix}`;
    })
    .join("/");

  return `alpenwild/${safePath}`;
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
      "This image format cannot be automatically resized. Please convert it to JPEG, PNG, WebP, TIFF, or GIF and try again.",
    );
  }

  const outputExtension =
    metadata.format === "jpeg"
      ? "jpg"
      : metadata.format === "tiff"
        ? "tif"
        : metadata.format;
  const outputPath = path.join(
    path.dirname(filePath),
    `.optimized-${randomUUID()}.${outputExtension}`,
  );
  const originalWidth = metadata.width;
  const originalHeight = metadata.height || metadata.width;
  let scale = 1;
  let optimized = false;

  try {
    async function encode(width, height, quality) {
      let pipeline = sharp(filePath, { animated: true }).resize({
        width,
        height,
        fit: "inside",
        withoutEnlargement: true,
      });

      if (metadata.format === "jpeg") {
        pipeline = pipeline.jpeg({ quality, mozjpeg: true });
      } else if (metadata.format === "png") {
        pipeline = pipeline.png({
          compressionLevel: 9,
          adaptiveFiltering: true,
        });
      } else if (metadata.format === "webp") {
        pipeline = pipeline.webp({ quality, effort: 6 });
      } else if (metadata.format === "tiff") {
        pipeline = pipeline.tiff({ quality, compression: "jpeg" });
      } else {
        pipeline = pipeline.gif({ effort: 10 });
      }

      await pipeline.toFile(outputPath);
      return (await fs.stat(outputPath)).size;
    }

    for (let resizeAttempt = 0; resizeAttempt < 20; resizeAttempt += 1) {
      const width = Math.max(1, Math.floor(originalWidth * scale));
      const height = Math.max(1, Math.floor(originalHeight * scale));

      if (
        metadata.format === "jpeg" ||
        metadata.format === "webp" ||
        metadata.format === "tiff"
      ) {
        for (let quality = 100; quality >= 50; quality -= 5) {
          if ((await encode(width, height, quality)) <= maxBytes) {
            optimized = true;
            return outputPath;
          }
        }
      } else if ((await encode(width, height)) <= maxBytes) {
        optimized = true;
        return outputPath;
      }

      scale *= 0.9;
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
    await cloudinary.uploader.upload(uploadPath, {
      asset_folder: cloudinaryFolder(targetDirectory),
      public_id: cloudinaryPublicIdForUploadPath(relativePath, "image"),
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
    ".tif",
    ".tiff",
  ].includes(extension);
  const publicId = cloudinaryPublicIdForUploadPath(
    normalized,
    imageExtension ? "image" : "raw",
  );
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
    ".tif",
    ".tiff",
  ].includes(extension.toLowerCase());
  const publicId = cloudinaryPublicIdForUploadPath(
    normalized,
    imageExtension ? "image" : "raw",
  );
  return cloudinary.url(publicId, {
    secure: true,
    resource_type: imageExtension ? "image" : "raw",
    ...(imageExtension ? { format: extension.slice(1) } : {}),
  });
}

export function cloudinaryThumbnailUrlForUploadPath(
  uploadPath,
  { width, height, zoomCrop },
) {
  if (!cloudinaryConfigured) return "";
  const normalized = String(uploadPath || "")
    .replaceAll("\\", "/")
    .replace(/^\/?uploads\//i, "");
  const extension = path.posix.extname(normalized).toLowerCase();
  if (
    ![
      ".jpg",
      ".jpeg",
      ".png",
      ".gif",
      ".webp",
      ".avif",
      ".heic",
      ".tif",
      ".tiff",
    ].includes(extension)
  ) {
    return "";
  }

  const cropModes = ["scale", "fill", "pad", "limit"];
  return cloudinary.url(cloudinaryPublicIdForUploadPath(normalized, "image"), {
    secure: true,
    resource_type: "image",
    format: "auto",
    quality: "auto:good",
    fetch_format: "auto",
    transformation: [
      {
        width,
        height,
        crop: cropModes[zoomCrop],
        gravity: "center",
        ...(zoomCrop === 2 ? { background: "#ffffff" } : {}),
      },
    ],
  });
}
