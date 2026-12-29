"use client";

import { useEffect } from "react";

export default function ServiceWorkerRegistration() {
  useEffect(() => {
    if (!("serviceWorker" in navigator)) return;

    // If a new worker takes over a page that an old worker controlled,
    // reload once so the page and its cached shell are the same build.
    // (First-ever install has no previous controller: no reload.)
    const hadController = Boolean(navigator.serviceWorker.controller);
    let reloading = false;
    const onControllerChange = () => {
      if (!hadController || reloading) return;
      reloading = true;
      window.location.reload();
    };
    navigator.serviceWorker.addEventListener(
      "controllerchange",
      onControllerChange
    );

    let registration: ServiceWorkerRegistration | null = null;

    const checkForUpdate = () => {
      registration?.update().catch(() => {});
    };
    const onVisible = () => {
      if (document.visibilityState === "visible") checkForUpdate();
    };
    document.addEventListener("visibilitychange", onVisible);

    navigator.serviceWorker
      // updateViaCache "none": always check the network for a new
      // worker script instead of trusting the HTTP cache (iOS can
      // otherwise pin an old worker for a long time).
      .register("/sw.js", { scope: "/", updateViaCache: "none" })
      .then(async (reg) => {
        registration = reg;
        checkForUpdate();

        // Ask the browser to keep our caches/IndexedDB instead of
        // evicting them under storage pressure. iOS grants this most
        // readily to home-screen apps; harmless elsewhere.
        try {
          await navigator.storage?.persist?.();
        } catch {
          // Best-effort only.
        }

        // First visit: assets loaded before the worker controlled the
        // page, so ask it to cache the core pages + static assets now.
        // That makes the very next offline open work fully.
        try {
          await navigator.serviceWorker.ready;
          const worker =
            reg.active || reg.waiting || reg.installing;
          if (!worker) return;
          const urls = new Set<string>([
            window.location.href,
            "/",
            "/songs",
            "/offline",
          ]);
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

    return () => {
      navigator.serviceWorker.removeEventListener(
        "controllerchange",
        onControllerChange
      );
      document.removeEventListener("visibilitychange", onVisible);
    };
  }, []);

  return null;
}
