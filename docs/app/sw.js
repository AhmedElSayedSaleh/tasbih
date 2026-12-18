// Offline support for the web version.
// Pages: network first (so updates show up at once), cache as the offline fallback.
// Fonts and icons: cache first (they rarely change).
// VERSION is replaced by build-site.sh with a hash of the app files.
const VERSION = "tasbih-b684d448a4";
const FILES = [
  "./", "./index.html", "./manifest.webmanifest",
  "./fonts/Amiri-Regular.ttf", "./fonts/Amiri-Bold.ttf",
  "./icons/icon-192.png", "./icons/icon-512.png", "./icons/apple-touch-icon.png"
];

self.addEventListener("install", (e) => {
  e.waitUntil(caches.open(VERSION).then((c) => c.addAll(FILES)).then(() => self.skipWaiting()));
});

self.addEventListener("activate", (e) => {
  e.waitUntil(
    caches.keys()
      .then((keys) => Promise.all(keys.filter((k) => k !== VERSION).map((k) => caches.delete(k))))
      .then(() => self.clients.claim())
  );
});

function isPage(req) {
  return req.mode === "navigate" || /\/(index\.html)?$/.test(new URL(req.url).pathname) ||
    new URL(req.url).pathname.endsWith(".webmanifest");
}

self.addEventListener("fetch", (e) => {
  const req = e.request;
  if (req.method !== "GET" || new URL(req.url).origin !== location.origin) return;

  if (isPage(req)) {
    e.respondWith(
      fetch(req, { cache: "no-cache" }).then((res) => {
        if (res.ok) {
          const copy = res.clone();
          caches.open(VERSION).then((c) => c.put(new URL(req.url).pathname, copy));
        }
        return res;
      }).catch(() => caches.match(new URL(req.url).pathname).then((hit) => hit || caches.match("./index.html")))
    );
    return;
  }

  e.respondWith(
    caches.match(req).then((hit) => hit || fetch(req).then((res) => {
      if (res.ok) {
        const copy = res.clone();
        caches.open(VERSION).then((c) => c.put(req, copy));
      }
      return res;
    }))
  );
});
