'use client';

import { useEffect, useState } from 'react';

const DISMISS_KEY = 'wv-ios-install-guide-dismissed';
const RESHOW_AFTER_MS = 30 * 24 * 60 * 60 * 1000;

// iPhone/iPad Safari only: there is no install prompt on iOS, so
// show the Share → Add to Home Screen steps once in a while.
// Hidden when already installed (standalone) or recently dismissed.
export default function IosInstallGuide() {
  const [visible, setVisible] = useState(false);

  useEffect(() => {
    try {
      const ua = window.navigator.userAgent;
      const isIos =
        /iPhone|iPad|iPod/.test(ua) ||
        // iPadOS reports as Macintosh with touch points.
        (/Macintosh/.test(ua) && window.navigator.maxTouchPoints > 1);
      if (!isIos) return;
      const isSafari =
        /Safari/.test(ua) &&
        !/CriOS|FxiOS|EdgiOS|OPiOS|GSA/.test(ua);
      if (!isSafari) return;

      const standalone =
        window.matchMedia('(display-mode: standalone)').matches ||
        (window.navigator as { standalone?: boolean }).standalone ===
          true;
      if (standalone) return;

      const dismissedAt = Number(
        window.localStorage.getItem(DISMISS_KEY) ?? 0
      );
      if (dismissedAt && Date.now() - dismissedAt < RESHOW_AFTER_MS) {
        return;
      }

      // Let the songs paint first; the guide is a gentle nudge.
      const timer = window.setTimeout(() => setVisible(true), 2500);
      return () => window.clearTimeout(timer);
    } catch {
      // Detection is best-effort only.
    }
  }, []);

  if (!visible) return null;

  function dismiss() {
    try {
      window.localStorage.setItem(DISMISS_KEY, String(Date.now()));
    } catch {
      // Ignore storage failures.
    }
    setVisible(false);
  }

  return (
    <div
      role="note"
      aria-label="Add WorshipVerse to your Home Screen"
      className="wv-animate-in fixed inset-x-3 bottom-[calc(76px+env(safe-area-inset-bottom))] z-40 mx-auto max-w-md rounded-2xl border border-[#C9B995] bg-[#FFFDF8] p-4 shadow-xl sm:bottom-6"
    >
      <div className="flex items-start gap-3">
        <div className="min-w-0 flex-1">
          <p className="font-serif text-base font-bold text-[#2E1537]">
            Add WorshipVerse to your Home Screen
          </p>
          <p className="mt-1 text-sm leading-6 text-[#5C4A63]">
            Tap the{' '}
            <span className="font-semibold text-[#2E1537]">
              Share
            </span>{' '}
            button{' '}
            <span aria-hidden="true" className="font-semibold">
              ⬆
            </span>{' '}
            below, then{' '}
            <span className="font-semibold text-[#2E1537]">
              “Add to Home Screen”
            </span>
            . Songs then open offline like an app.
          </p>
        </div>
        <button
          type="button"
          onClick={dismiss}
          aria-label="Dismiss install guide"
          className="flex h-10 w-10 shrink-0 items-center justify-center rounded-full text-[#8A7A68] hover:bg-[#F3ECDD] hover:text-[#2E1537]"
        >
          ✕
        </button>
      </div>
    </div>
  );
}
