/*
 * WorshipVerse service worker — v8 (2026-12-30)
 *
 * Offline is the main feature: after ONE online visit the whole app
 * shell (HTML + JS/CSS/font chunks) must open in airplane mode, and
 * the downloaded songs (IndexedDB) must be readable.
 *
 * What v4 got wrong on iOS:
 *  - install only precached the /offline HTML, not its JS/CSS chunks,
 *    so the cached page could not run offline.
 *  - the navigation fallback returned Response.redirect("/offline"),
 *    which iOS Safari home-screen apps reject with
 *    "This page couldn't load" instead of following it.
 *  - RSC / client-side navigation requests bypassed the worker, so
 *    tapping a song offline failed even with songs downloaded.
 *
 * v5 rules:
 *  - Precache /, /songs, /offline HTML *and every /_next/static asset
 *    those pages reference* (parsed from the HTML), plus manifest/icons.
 *  - Navigations: network-first with a short timeout, cache the page
 *    under its pathname; offline, serve the cached page directly
 *    (never a redirect). Unknown routes fall back to the cached
 *    /offline library shell, then /, then a built-in message page —
 *    the browser error page should never appear once we control a page.
 *  - RSC requests for public routes: network-first, runtime-cached,
 *    so client-side taps work offline for visited routes; a miss
 *    returns 503 so Next.js falls back to a full navigation, which
 *    the navigation handler above serves from cache.
 *  - Versioned static assets: cache-first. Images/icons/manifest:
 *    stale-while-revalidate.
 *  - Auth/API/admin HTML is never cached. Cross-origin (Supabase)
 *    is left alone; song data lives in IndexedDB.
 */

const VERSION = "v8-2026-12-30";
const SHELL_CACHE = `worshipverse-shell-${VERSION}`;
const STATIC_CACHE = `worshipverse-static-${VERSION}`;
const PAGES_CACHE = `worshipverse-pages-${VERSION}`;
const KNOWN_CACHES = [SHELL_CACHE, STATIC_CACHE, PAGES_CACHE];

const CORE_PAGES = ["/", "/songs", "/offline", "/favourites", "/playlists"];
const CORE_ASSETS = [
  "/manifest.webmanifest",
  "/icons/icon-192.png",
  "/icons/icon-512.png",
  "/icons/apple-touch-icon.png",
  "/images/worshipverse-logo.png",
];

// HTML for these is never stored (private / auth / admin surfaces).
const NO_CACHE_PREFIXES = ["/api/", "/auth/", "/admin", "/login", "/profile"];

const NAV_TIMEOUT_MS = 3500;

function isNoCachePath(pathname) {
  return NO_CACHE_PREFIXES.some((prefix) => pathname.startsWith(prefix));
}

// Collect /_next/static/... asset URLs referenced by an HTML document
// (script/link tags and the embedded RSC payload both count).
function extractStaticAssets(text) {
  const assets = new Set();
  const pattern = /\/_next\/static\/[A-Za-z0-9\-._~/%]+/g;
  for (const match of text.matchAll(pattern)) {
    const cleaned = match[0].replace(/\\+$/, "");
    if (/\.(js|css|woff2?|ttf|otf|png|jpe?g|svg|webp|ico)$/.test(cleaned)) {
      assets.add(cleaned);
    }
  }
  return [...assets];
}

async function cacheStaticAsset(cache, url) {
  try {
    const existing = await cache.match(url);
    if (existing) return;
    const response = await fetch(url, { credentials: "same-origin" });
    if (!response.ok) return;
    await cache.put(url, response.clone());
    // CSS can reference font files; cache those too.
    if (url.endsWith(".css")) {
      const css = await response.text();
      const fonts = extractStaticAssets(css);
      await Promise.allSettled(
        fonts.map((font) => cacheStaticAsset(cache, font))
      );
    }
  } catch {
    // Best-effort: one missing chunk must not fail the install.
  }
}

async function warmPage(shell, statics, path) {
  const response = await fetch(path, {
    credentials: "same-origin",
    cache: "reload",
  });
  if (!response.ok) return;
  const html = await response.clone().text();
  await shell.put(path, response);
  const assets = extractStaticAssets(html);
  await Promise.allSettled(
    assets.map((asset) => cacheStaticAsset(statics, asset))
  );
}

async function precacheCore() {
  const shell = await caches.open(SHELL_CACHE);
  const statics = await caches.open(STATIC_CACHE);

  await Promise.allSettled(
    CORE_ASSETS.map(async (url) => {
      const response = await fetch(url, { credentials: "same-origin" });
      if (response.ok) await shell.put(url, response.clone());
    })
  );

  // Each core page: store its HTML and every chunk it needs to run.
  await Promise.allSettled(
    CORE_PAGES.map((path) => warmPage(shell, statics, path))
  );
}

self.addEventListener("install", (event) => {
  event.waitUntil(
    (async () => {
      await precacheCore();
      await self.skipWaiting();
    })()
  );
});

self.addEventListener("activate", (event) => {
  event.waitUntil(
    (async () => {
      const names = await caches.keys();
      await Promise.all(
        names
          .filter(
            (name) =>
              name.startsWith("worshipverse-") && !KNOWN_CACHES.includes(name)
          )
          .map((name) => caches.delete(name))
      );
      await self.clients.claim();
    })()
  );
});

function offlineMessageResponse() {
  const html = `<!doctype html>
<html lang="en"><head><meta charset="utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1, viewport-fit=cover">
<title>WorshipVerse — Offline</title>
<style>
  body{margin:0;min-height:100vh;display:flex;align-items:center;justify-content:center;
    background:#180E21;color:#FAF6EE;font-family:Georgia,serif;text-align:center;padding:24px}
  h1{font-size:28px;margin:0 0 12px} p{font-family:-apple-system,sans-serif;line-height:1.6;color:#D8CBE0}
  a{color:#C9A227}
</style></head><body><main>
<h1>WorshipVerse</h1>
<p>Internet tho okasari open cheyyandi, anni songs automatic ga download avutayi.<br>
Open once with internet — all songs download automatically for offline use.</p>
<p><a href="/offline">Open downloaded songs</a></p>
</main></body></html>`;
  return new Response(html, {
    status: 200,
    headers: { "Content-Type": "text/html; charset=utf-8" },
  });
}

// Serve a cached HTML document directly (no redirects — iOS rejects
// redirect responses from a service worker for navigations).
// Returns { response, fromCache } so the timeout path can tell a real
// shell apart from the built-in message page.
async function navigationFallback(pathname) {
  const pages = await caches.open(PAGES_CACHE);
  const shell = await caches.open(SHELL_CACHE);

  const exact =
    (await pages.match(pathname)) || (await shell.match(pathname));
  if (exact) return { response: exact, fromCache: true };

  // Song pages and every other route: the offline library shell reads
  // the song id from the URL and renders the same song-page UI as
  // online from the downloaded data.
  const offline = await shell.match("/offline");
  if (offline) return { response: offline, fromCache: true };

  const home = await shell.match("/");
  if (home) return { response: home, fromCache: true };

  return { response: offlineMessageResponse(), fromCache: false };
}

async function handleNavigation(request, url) {
  const pathname = url.pathname;
  const cacheable = !isNoCachePath(pathname);

  const network = (async () => {
    const response = await fetch(request);
    if (response.ok && cacheable) {
      const pages = await caches.open(PAGES_CACHE);
      // Key by pathname only: /?q=... and /?focus=search are the
      // same shell, and query variants must hit the cache offline.
      await pages.put(pathname, response.clone());
      // Keep the chunks this HTML needs, in case it is a route whose
      // assets were not precached (e.g. a song page).
      try {
        const html = await response.clone().text();
        const statics = await caches.open(STATIC_CACHE);
        const assets = extractStaticAssets(html);
        await Promise.allSettled(
          assets.map((asset) => cacheStaticAsset(statics, asset))
        );
      } catch {
        // Asset warming is best-effort.
      }
    }
    return response;
  })();

  // Network-first, but never hang on a dead connection: after the
  // timeout serve the cached shell while the network finishes in
  // the background and refreshes the cache for next time.
  let timer;
  const timeout = new Promise((resolve) => {
    timer = setTimeout(() => resolve(null), NAV_TIMEOUT_MS);
  });

  try {
    const winner = await Promise.race([network, timeout]);
    clearTimeout(timer);
    if (winner) return winner;
    const fallback = await navigationFallback(pathname);
    if (fallback.fromCache) {
      network.catch(() => {});
      return fallback.response;
    }
    // Nothing cached yet: the network is the only hope.
    return await network;
  } catch {
    clearTimeout(timer);
    const fallback = await navigationFallback(pathname);
    return fallback.response;
  }
}

async function handleRsc(request, url) {
  // Client-side navigation payloads for public routes. Cache key is
  // the pathname; the _rsc token changes per build/request.
  const key = `rsc:${url.pathname}`;
  try {
    const response = await fetch(request);
    if (response.ok) {
      const pages = await caches.open(PAGES_CACHE);
      await pages.put(key, response.clone());
    }
    return response;
  } catch {
    const pages = await caches.open(PAGES_CACHE);
    const cached = await pages.match(key);
    if (cached) return cached;
    // 503 makes Next.js fall back to a full-page navigation, which
    // handleNavigation serves from the cached shell.
    return new Response(null, { status: 503, statusText: "Offline" });
  }
}

async function cacheFirst(request, cacheName) {
  const cache = await caches.open(cacheName);
  const cached = await cache.match(request);
  if (cached) return cached;
  const response = await fetch(request);
  if (response.ok) await cache.put(request, response.clone());
  return response;
}

async function staleWhileRevalidate(request, cacheName) {
  const cache = await caches.open(cacheName);
  const cached = await cache.match(request);
  const network = fetch(request)
    .then(async (response) => {
      if (response.ok) await cache.put(request, response.clone());
      return response;
    })
    .catch(() => null);
  return cached || (await network) || Response.error();
}

self.addEventListener("fetch", (event) => {
  const { request } = event;
  if (request.method !== "GET") return;

  const url = new URL(request.url);
  if (url.origin !== self.location.origin) return; // Supabase etc.

  // Never touch API/auth endpoints.
  if (url.pathname.startsWith("/api/") || url.pathname.startsWith("/auth/")) {
    return;
  }

  if (request.mode === "navigate") {
    event.respondWith(handleNavigation(request, url));
    return;
  }

  const isRsc = request.headers.has("RSC") || url.searchParams.has("_rsc");
  if (isRsc) {
    if (isNoCachePath(url.pathname)) return;
    event.respondWith(handleRsc(request, url));
    return;
  }

  if (url.pathname.startsWith("/_next/static/")) {
    event.respondWith(cacheFirst(request, STATIC_CACHE));
    return;
  }

  if (
    url.pathname.startsWith("/icons/") ||
    url.pathname.startsWith("/images/") ||
    url.pathname === "/manifest.webmanifest" ||
    url.pathname === "/favicon.ico"
  ) {
    event.respondWith(staleWhileRevalidate(request, SHELL_CACHE));
    return;
  }

  // Anything else same-origin (fonts, text files): SWR so offline
  // reloads do not die on a missing subresource.
  event.respondWith(staleWhileRevalidate(request, STATIC_CACHE));
});

// The page asks us to warm specific URLs (current page + its assets)
// right after registration, covering the very first visit where
// assets loaded before this worker controlled the page.
self.addEventListener("message", (event) => {
  if (!event.data) return;
  if (event.data.type === "SKIP_WAITING") {
    self.skipWaiting();
    return;
  }
  if (event.data.type !== "CACHE_URLS") return;
  const urls = (event.data.urls || []).filter(
    (u) => typeof u === "string" && u.startsWith(self.location.origin)
  );
  event.waitUntil(
    (async () => {
      const shell = await caches.open(SHELL_CACHE);
      const statics = await caches.open(STATIC_CACHE);
      await Promise.allSettled(
        urls.map(async (u) => {
          const parsed = new URL(u);
          if (parsed.pathname.startsWith("/_next/static/")) {
            await cacheStaticAsset(statics, parsed.pathname);
            return;
          }
          if (isNoCachePath(parsed.pathname)) return;
          await warmPage(shell, statics, parsed.pathname);
        })
      );
    })()
  );
});

// Daily verse web-push (no login). Payload: {title, body, url}.
self.addEventListener("push", (event) => {
  let data = {};
  try {
    data = event.data ? event.data.json() : {};
  } catch {
    data = { body: event.data ? event.data.text() : "" };
  }
  const title = data.title || "నేటి వాక్యము · WorshipVerse";
  event.waitUntil(
    self.registration.showNotification(title, {
      body: data.body || "",
      icon: "/icons/icon-192.png",
      badge: "/icons/icon-192.png",
      data: { url: data.url || "/" },
    })
  );
});

self.addEventListener("notificationclick", (event) => {
  event.notification.close();
  const url = (event.notification.data && event.notification.data.url) || "/";
  event.waitUntil(
    (async () => {
      const windows = await self.clients.matchAll({
        type: "window",
        includeUncontrolled: true,
      });
      for (const client of windows) {
        if (new URL(client.url).origin === self.location.origin) {
          await client.focus();
          if ("navigate" in client) await client.navigate(url);
          return;
        }
      }
      await self.clients.openWindow(url);
    })()
  );
});
