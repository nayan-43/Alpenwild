import assert from "node:assert/strict";
import test from "node:test";
import { publicOriginFromConfig, localizeSiteLinks } from "../src/publicOrigin.js";
import { createPaymentConfirmationHtml } from "../src/tripBookingEmail.js";
import { createPublicRouter } from "../src/routes/public.js";

const config = { clientOrigin: "https://stage.example.org/" };
test("template links use the configured origin and preserve external hosts and email addresses", () => {
  const origin = publicOriginFromConfig(config);
  assert.equal(origin, "https://stage.example.org");
  assert.equal(
    localizeSiteLinks("http://alpenwild.com/trip/a?b=1#c info@alpenwild.com https://www.alpenwild.com.example.org/", origin),
    "https://stage.example.org/trip/a?b=1#c info@alpenwild.com https://www.alpenwild.com.example.org/",
  );
  const html = createPaymentConfirmationHtml("Test", "https://www.alpenwild.com/pay", origin);
  assert.ok(html.includes(origin + "/pay"));
  assert.ok(!html.includes("www.alpenwild.com"));
});

test("robots advertises the configured sitemap", () => {
  const router = createPublicRouter({ config });
  const handler = router.stack.find(layer => layer.route.path === "/robots.txt").route.stack[0].handle;
  let body;
  handler({}, { type(){ return this; }, send(text){ body = text; } });
  assert.ok(body.includes("Sitemap: https://stage.example.org/sitemap.xml"));
});
