export function normalizePublicOrigin(
  origin,
  fallback = "https://www.alpenwild.com",
) {
  if (!origin || origin === true) return fallback;
  try {
    const url = new URL(String(origin));
    return `${url.protocol}//${url.host}`;
  } catch {
    return fallback;
  }
}

export function publicOriginFromConfig(config) {
  return normalizePublicOrigin(config?.clientOrigin);
}

export function publicOriginForRequest(config, req) {
  if (config?.clientOrigin === true)
    return normalizePublicOrigin(`${req.protocol}://${req.get("host")}`);
  return publicOriginFromConfig(config);
}
