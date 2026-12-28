const CACHE_NAME = "7akam-pwa-v4";
const APP_SHELL = [
  "./",
  "./index.html",
  "./manifest.webmanifest",
  "./icons/icon-192.png",
  "./icons/icon-512.png",
  "./icons/icon-maskable-512.png",
  "./icons/splash-logo.png",
  "./fonts/fonts.css",
  "./fonts/RussoOne-400-cyrillic.woff2",
  "./fonts/RussoOne-400-latin-ext.woff2",
  "./fonts/RussoOne-400-latin.woff2",
  "./fonts/Tajawal-400-arabic.woff2",
  "./fonts/Tajawal-400-latin.woff2",
  "./fonts/Tajawal-500-arabic.woff2",
  "./fonts/Tajawal-500-latin.woff2",
  "./fonts/Tajawal-700-arabic.woff2",
  "./fonts/Tajawal-700-latin.woff2",
  "./fonts/Tajawal-800-arabic.woff2",
  "./fonts/Tajawal-800-latin.woff2",
  "./fonts/Tajawal-900-arabic.woff2",
  "./fonts/Tajawal-900-latin.woff2"
];

self.addEventListener("install", event => {
  event.waitUntil(
    caches.open(CACHE_NAME)
      .then(cache => cache.addAll(APP_SHELL))
      .then(() => self.skipWaiting())
  );
});

self.addEventListener("activate", event => {
  event.waitUntil(
    caches.keys()
      .then(keys => Promise.all(keys.filter(key => key.startsWith("top10-pwa-") && key !== CACHE_NAME).map(key => caches.delete(key))))
      .then(() => self.clients.claim())
  );
});

self.addEventListener("fetch", event => {
  const request = event.request;
  if (request.method !== "GET") return;
  const url = new URL(request.url);
  if (url.origin !== self.location.origin) return;

  // For page navigation, prefer the newest page and fall back to the cached app offline.
  if (request.mode === "navigate") {
    event.respondWith(
      fetch(request)
        .then(response => {
          if (response && response.ok) {
            const copy = response.clone();
            caches.open(CACHE_NAME).then(cache => cache.put("./index.html", copy));
          }
          return response;
        })
        .catch(() => caches.match("./index.html"))
    );
    return;
  }

  // App assets: cache first, then fetch and store successful responses.
  event.respondWith(
    caches.match(request).then(cached => cached || fetch(request).then(response => {
      if (response && response.ok) {
        const copy = response.clone();
        caches.open(CACHE_NAME).then(cache => cache.put(request, copy));
      }
      return response;
    }))
  );
});
