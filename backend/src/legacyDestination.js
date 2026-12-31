import aliases from "./legacyRedirects.json" with { type: "json" };

const pages = new Map([
  ["trip_type_details", ["trip_type_slug", "triptype"]],
  ["trip_leader_details", ["trip_leader_slug", "tripleader"]],
  ["page", ["static_page_slug", "staticpage"]],
  ["product_category", ["static_page_slug", "staticpage"]],
  ["category_details", ["category_slug", "category"]],
  ["product_details", ["product_slug", "product"]],
]);
const fixed = new Map(
  Object.entries({
    "/index.php": "/",
    "/shopping_cart.php": "/cart",
    "/checkout.php": "/checkout",
    "/checkout_confirm.php": "/checkoutconfirm",
    "/user_registration.php": "/user-registration",
    "/newsletter-signup.php": "/staticpage/newsletter-signup/",
    "/request-a-call.php": "/request-a-call",
    "/trip-finder.php": "/trip-finder",
    "/trip_leader_listing.php": "/staticpage/guides-and-trip-leaders/",
    "/site_search.php": "/search",
  }),
);
const blogs = new Map([
  ["alpshiking", "alpshiking"],
  ["switzerlandtravel", "switzerlandtravel"],
  ["myswisskitchen", "myswisskitchen"],
]);
function segment(value) {
  return typeof value === "string" && /^[\p{L}\p{N}_-]+$/u.test(value)
    ? encodeURIComponent(value)
    : "";
}

export function legacyDestination(path, query = {}) {
  if (path === "/site_search.php" && typeof query.stse === "string")
    return "/search?" + new URLSearchParams({ stse: query.stse });
  if (path === "/paymetsnow.php") {
    // An unsigned booking number is not proof of access.
    if (!query.signature) return "/staticpage/make-a-payment/?legacy=1";
    const params = new URLSearchParams();
    for (const key of ["bookingid", "type", "adminamount", "signature"]) {
      if (typeof query[key] === "string") params.set(key, query[key]);
    }
    return "/staticpage/make-a-payment/?" + params;
  }
  let key;
  try {
    key = decodeURI(path).replace(/\/+$/, "");
  } catch {
    return null;
  }
  if (fixed.has(key)) return fixed.get(key);
  const trip = key.match(
    /^\/trip_(details|overview|gallery|itinerary|faq|booking)\.php$/,
  );
  const page = pages.get(key.slice(1, -4));
  const param = trip ? "trip_slug" : page?.[0];
  if (param && key.endsWith(".php")) {
    const slug = segment(query[param]);
    if (!slug) return null;
    return (
      aliases[key + "?" + param + "=" + slug] ||
      (trip
        ? "/trip/" + slug + "/" + trip[1] + "/"
        : "/" + page[1] + "/" + slug + "/")
    );
  }
  if (aliases[key]) return aliases[key];
  const oldTrip = key.match(/^\/trip\/(type\/)?details\/([^/]+)$/);
  if (oldTrip && segment(oldTrip[2]))
    return oldTrip[1]
      ? "/triptype/" + segment(oldTrip[2]) + "/"
      : "/trip/" + segment(oldTrip[2]) + "/overview/";
  const [, prefix, slug, ...rest] = key.split("/");
  if (
    ["haute-route", "swiss-tours", "hike-alps", "welcome"].includes(prefix) &&
    !rest.length &&
    segment(slug)
  )
    return "/staticpage/" + segment(slug) + "/";
  const blog = blogs.get(prefix?.toLowerCase());
  if (blog && (!slug || [slug, ...rest].every(segment)))
    return (
      "https://" +
      blog +
      ".swisshikingvacations.com/" +
      (slug ? [slug, ...rest].map(segment).join("/") + "/" : "")
    );
  return null;
}
