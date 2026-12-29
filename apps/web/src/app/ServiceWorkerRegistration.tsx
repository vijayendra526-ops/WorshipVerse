"use client";

import { useEffect } from "react";

export default function ServiceWorkerRegistration() {
  useEffect(() => {
    if (!("serviceWorker" in navigator)) return;
    navigator.serviceWorker
      .register("/sw.js")
      .then(async (registration) => {
        console.log(
          "WorshipVerse service worker registered:",
          registration.scope
        );
        // First visit: assets loaded before the worker controlled the
        // page, so ask it to cache this page + static assets now.
        // That makes the very next offline open work fully.
        try {
          await navigator.serviceWorker.ready;
          const worker =
            registration.active || registration.waiting || registration.installing;
          if (!worker) return;
          const urls = new Set<string>([window.location.href, "/offline", "/"]);
          for (const entry of performance.getEntriesByType("resource")) {
            if (entry.name.includes("/_next/static/")) urls.add(entry.name);
          }
          worker.postMessage({ type: "CACHE_URLS", urls: [...urls] });
        } catch {
          // Offline caching is best-effort; songs still auto-download.
        }
      })
      .catch((error) => {
        console.error("Service worker registration failed:", error);
      });
  }, []);

  return null;
}
