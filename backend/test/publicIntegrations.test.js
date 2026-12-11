import assert from "node:assert/strict";
import { readFile } from "node:fs/promises";
import test from "node:test";

test("public integrations match PHP tracking and share scripts", async () => {
  const [phpHeader, phpFooter, component, seo] = await Promise.all([
    readFile(new URL("../../../header.php", import.meta.url), "utf8"),
    readFile(new URL("../../../footer.php", import.meta.url), "utf8"),
    readFile(
      new URL(
        "../../frontend/src/components/public/PublicIntegrations.jsx",
        import.meta.url,
      ),
      "utf8",
    ),
    readFile(new URL("../../frontend/src/lib/seo.js", import.meta.url), "utf8"),
  ]);

  assert.match(phpHeader, /G-Y01GL54JL1/);
  assert.match(phpHeader, /GTM-NGN44JX/);
  assert.match(phpHeader, /WN2HKVQ/);
  assert.match(phpHeader, /facebook-jssdk/);
  assert.match(phpFooter, /ra-548687bf733201f0/);
  assert.match(phpFooter, /RPQEDNQAY5CT3EDBLNO2YD/);
  assert.match(phpFooter, /7O4456HECFE57G444DCVE4/);

  assert.match(component, /G-Y01GL54JL1/);
  assert.match(component, /GTM-NGN44JX/);
  assert.match(component, /WN2HKVQ/);
  assert.match(component, /connect\.facebook\.net\/en_GB\/sdk\.js/);
  assert.match(component, /ra-548687bf733201f0/);
  assert.match(component, /RPQEDNQAY5CT3EDBLNO2YD/);
  assert.match(component, /7O4456HECFE57G444DCVE4/);
  assert.match(component, /\/js\/swap\.js/);
  assert.match(seo, /meta\[name="\$\{name\}"\]/);
  assert.match(seo, /https:\/\/www\.alpenwild\.com/);
});
