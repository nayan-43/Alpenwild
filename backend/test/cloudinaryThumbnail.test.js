import assert from "node:assert/strict";
import test from "node:test";

process.env.CLOUDINARY_CLOUD_NAME = "demo";
process.env.CLOUDINARY_API_KEY = "test";
process.env.CLOUDINARY_API_SECRET = "test";

const { cloudinaryThumbnailUrlForUploadPath } =
  await import("../src/storage.js");

test("Cloudinary thumbnails use CDN resizing and automatic image optimization", () => {
  const url = cloudinaryThumbnailUrlForUploadPath("trip/banner/example.jpg", {
    width: 1170,
    height: 448,
    zoomCrop: 1,
  });

  assert.match(url, /^https:\/\/res\.cloudinary\.com\/demo\/image\/upload\//);
  assert.match(url, /c_fill,g_center,h_448,w_1170/);
  assert.match(url, /f_auto,q_90/);
  assert.match(url, /alpenwild\/trip\/banner\/example(?:\?|$)/);
  assert.doesNotMatch(url, /\.auto(?:\?|$)/);
});

test("Cloudinary thumbnail preserves contain mode with a white background", () => {
  const url = cloudinaryThumbnailUrlForUploadPath("product/cover.png", {
    width: 300,
    height: 200,
    zoomCrop: 2,
  });

  assert.match(url, /b_rgb:ffffff,c_pad/);
});

test("Cloudinary thumbnail honors the requested image quality", () => {
  const url = cloudinaryThumbnailUrlForUploadPath("trip/banner/example.jpg", {
    width: 800,
    height: 400,
    zoomCrop: 1,
    quality: 75,
  });

  assert.match(url, /q_75/);
});

test("Cloudinary thumbnail rejects unsupported asset types", () => {
  assert.equal(
    cloudinaryThumbnailUrlForUploadPath("trip/document.pdf", {
      width: 300,
      height: 200,
      zoomCrop: 1,
    }),
    "",
  );
});
