export function setPageSeo({
  title,
  description = "",
  keywords = "",
  canonicalPath,
} = {}) {
  if (title) document.title = String(title);

  function setMeta(name, content) {
    let element = document.querySelector(`meta[name="${name}"]`);
    if (!element) {
      element = document.createElement("meta");
      element.setAttribute("name", name);
      document.head.appendChild(element);
    }
    if (content) element.setAttribute("content", String(content));
    else element.remove();
  }

  setMeta("description", description);
  setMeta("keywords", keywords);

  if (canonicalPath) {
    let canonical =
      document.querySelector('link[rel="canonical"]') ||
      document.createElement("link");
    canonical.setAttribute("rel", "canonical");
    canonical.setAttribute("href", `${window.location.origin}${canonicalPath}`);
    if (!canonical.parentNode) document.head.appendChild(canonical);
  }
}
