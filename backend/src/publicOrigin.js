export function normalizePublicOrigin(
  origin,
  fallback = "http://localhost:5173",
) {
  if (!origin || origin === true) return fallback;
  try {
    const url = new URL(String(origin));
    return ["https:", "http:"].includes(url.protocol) ? url.origin : fallback;
  } catch {
    return fallback;
  }
}

export function publicOriginFromConfig(config = { clientOrigin: process.env.CLIENT_ORIGIN }) {
  return normalizePublicOrigin(config?.clientOrigin);
}

export function publicOriginForRequest(config, req) {
  if (config?.clientOrigin === true)
    return normalizePublicOrigin(`${req.protocol}://${req.get("host")}`);
  return publicOriginFromConfig(config);
}

// Localize links in stored templates without changing email addresses or unrelated hosts.
export function localizeSiteLinks(value, origin = publicOriginFromConfig()) {
  return String(value ?? "").replace(
    /https?:\/\/(?:www\.)?alpenwild\.com(?=[/?#\s"'<>)]|$)/gi,
    () => origin,
  );
}
