import assert from "node:assert/strict";
import { readFile } from "node:fs/promises";
import test from "node:test";

test("Security headers permit CAPTCHA, Cloudinary, and YouTube embeds", async () => {
  const app = await readFile(new URL("../src/app.js", import.meta.url), "utf8");

  assert.match(app, /"img-src": \[[\s\S]*?"https:\/\/res\.cloudinary\.com"/);
  assert.match(app, /https:\/\/alpshiking\.swisshikingvacations\.com/);
  assert.match(app, /https:\/\/switzerlandtravel\.swisshikingvacations\.com/);
  assert.match(app, /https:\/\/myswisskitchen\.swisshikingvacations\.com/);
  assert.match(
    app,
    /referrerPolicy: \{ policy: "strict-origin-when-cross-origin" \}/,
  );
  assert.match(
    app,
    /"script-src": \[[\s\S]*?https:\/\/www\.google\.com\/recaptcha\//,
  );
  assert.match(app, /https:\/\/www\.gstatic\.com\/recaptcha\//);
  assert.match(
    app,
    /"frame-src": \[[\s\S]*?https:\/\/www\.google\.com\/recaptcha\//,
  );
  assert.match(app, /https:\/\/recaptcha\.google\.com\/recaptcha\//);
  assert.match(app, /https:\/\/www\.youtube\.com/);
  assert.match(app, /https:\/\/www\.youtube-nocookie\.com/);
  assert.match(
    app,
    /"connect-src": \["'self'", "https:\/\/www\.google\.com\/recaptcha\/"\]/,
  );
});

test("reCAPTCHA can be disabled through VITE_ENABLE_RECAPTCHA", async () => {
  const originalSetting = process.env.VITE_ENABLE_RECAPTCHA;
  try {
    process.env.VITE_ENABLE_RECAPTCHA = "false";
    const disabled = await import("../src/config.js?captcha-disabled");
    assert.equal(disabled.config.recaptchaEnabled, false);

    process.env.VITE_ENABLE_RECAPTCHA = "true";
    const enabled = await import("../src/config.js?captcha-enabled");
    assert.equal(enabled.config.recaptchaEnabled, true);
  } finally {
    if (originalSetting === undefined) {
      delete process.env.VITE_ENABLE_RECAPTCHA;
    } else {
      process.env.VITE_ENABLE_RECAPTCHA = originalSetting;
    }
  }
});
