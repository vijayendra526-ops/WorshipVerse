'use client';

import { useEffect, useState } from 'react';
import { Bell, X } from 'lucide-react';

type State =
  | 'loading'
  | 'unsupported'
  | 'ios-install'
  | 'default'
  | 'denied'
  | 'subscribed'
  | 'busy'
  | 'error';

const DISMISS_KEY = 'wv-daily-verse-dismissed-at';
const DISMISS_DAYS = 30;

function urlBase64ToUint8Array(base64: string) {
  const padding = '='.repeat((4 - (base64.length % 4)) % 4);
  const raw = atob((base64 + padding).replace(/-/g, '+').replace(/_/g, '/'));
  return Uint8Array.from([...raw].map((c) => c.charCodeAt(0)));
}

function isIos() {
  return (
    /iphone|ipad|ipod/i.test(navigator.userAgent) ||
    (navigator.platform === 'MacIntel' && navigator.maxTouchPoints > 1)
  );
}

function isStandalone() {
  return (
    window.matchMedia('(display-mode: standalone)').matches ||
    (navigator as { standalone?: boolean }).standalone === true
  );
}

// Daily verse push opt-in. No login: the device subscription itself
// is stored. iPhone: only works from the home-screen app (iOS 16.4+).
export default function DailyVerseNotifications() {
  const [state, setState] = useState<State>('loading');
  const [dismissed, setDismissed] = useState(true);

  useEffect(() => {
    if (new URLSearchParams(window.location.search).has('notifications')) {
      localStorage.removeItem(DISMISS_KEY);
    }
    const dismissedAt = Number(localStorage.getItem(DISMISS_KEY) || 0);
    setDismissed(Date.now() - dismissedAt < DISMISS_DAYS * 86400000);

    (async () => {
      if (!('serviceWorker' in navigator) || !('PushManager' in window)) {
        setState(isIos() && !isStandalone() ? 'ios-install' : 'unsupported');
        return;
      }
      if (Notification.permission === 'denied') {
        setState('denied');
        return;
      }
      try {
        const registration = await navigator.serviceWorker.ready;
        const existing = await registration.pushManager.getSubscription();
        setState(existing ? 'subscribed' : 'default');
      } catch {
        setState('default');
      }
    })();
  }, []);

  async function subscribe() {
    setState('busy');
    try {
      const publicKey = process.env.NEXT_PUBLIC_VAPID_PUBLIC_KEY;
      if (!publicKey) throw new Error('missing vapid key');
      const permission = await Notification.requestPermission();
      if (permission !== 'granted') {
        setState(permission === 'denied' ? 'denied' : 'default');
        return;
      }
      const registration = await navigator.serviceWorker.ready;
      const subscription =
        (await registration.pushManager.getSubscription()) ||
        (await registration.pushManager.subscribe({
          userVisibleOnly: true,
          applicationServerKey: urlBase64ToUint8Array(publicKey),
        }));
      const response = await fetch('/api/push/subscribe', {
        method: 'POST',
        headers: { 'Content-Type': 'application/json' },
        body: JSON.stringify(subscription.toJSON()),
      });
      if (!response.ok) throw new Error('save failed');
      setState('subscribed');
    } catch {
      setState('error');
    }
  }

  async function unsubscribe() {
    setState('busy');
    try {
      const registration = await navigator.serviceWorker.ready;
      const subscription = await registration.pushManager.getSubscription();
      if (subscription) {
        await fetch('/api/push/subscribe', {
          method: 'DELETE',
          headers: { 'Content-Type': 'application/json' },
          body: JSON.stringify({ endpoint: subscription.endpoint }),
        });
        await subscription.unsubscribe();
      }
      setState('default');
    } catch {
      setState('error');
    }
  }

  function dismiss() {
    localStorage.setItem(DISMISS_KEY, String(Date.now()));
    setDismissed(true);
  }

  if (state === 'loading' || state === 'unsupported') return null;
  if (dismissed && state !== 'subscribed') return null;

  return (
    <section
      aria-label="Daily verse notifications"
      className="mx-auto mt-4 w-full max-w-3xl rounded-3xl border border-[#D8B66C]/50 bg-[#FAF6EE] px-4 py-4 dark:bg-[#241331]"
    >
      <div className="flex flex-wrap items-center justify-between gap-3">
        <div className="min-w-0">
          <p className="flex items-center gap-2 text-sm font-semibold text-[#2E1537] dark:text-[#F7EFE0]">
            <Bell aria-hidden="true" size={24} strokeWidth={1.5} className="shrink-0 text-[#6E5518]" />
            నేటి వాక్యము · Daily verse notifications
          </p>
          <p className="mt-1 text-sm text-[#6B2D4F] dark:text-[#D8C9E8]">
            {state === 'subscribed'
              ? 'On — ప్రతిరోజూ ఉదయం 6 గంటలకు వాక్యము వస్తుంది. Every morning at 6 AM.'
              : state === 'ios-install'
                ? 'iPhone lo mundu Share → Add to Home Screen chai, tarvata home-screen app nunchi notifications on cheyyochu.'
                : state === 'denied'
                  ? 'Notifications blocked. Browser settings lo Allow cheyyandi.'
                  : state === 'error'
                    ? 'Edaina problem vachindi, malli try cheyyandi.'
                    : 'ప్రతిరోజూ ఉదయం 6 గంటలకు వాక్యము. Login avasaram ledu.'}
          </p>
        </div>
        <div className="flex shrink-0 items-center gap-2">
          {(state === 'default' || state === 'error') && (
            <button
              type="button"
              onClick={subscribe}
              className="min-h-[44px] rounded-full bg-[#6B2D4F] px-4 py-2 text-sm font-semibold text-[#FAF6EE]"
            >
              Allow notifications
            </button>
          )}
          {state === 'busy' && (
            <span className="text-sm text-[#6B2D4F] dark:text-[#D8C9E8]">…</span>
          )}
          {state === 'subscribed' && (
            <button
              type="button"
              onClick={unsubscribe}
              className="min-h-[44px] rounded-full border border-[#D8B66C]/60 px-4 py-2 text-sm font-semibold text-[#6B2D4F] dark:text-[#F7EFE0]"
            >
              Turn off
            </button>
          )}
          {state !== 'subscribed' && (
            <button
              type="button"
              onClick={dismiss}
              aria-label="Dismiss"
              className="flex min-h-[44px] min-w-[44px] items-center justify-center text-[#5C4A63]"
            >
              <X aria-hidden="true" size={24} strokeWidth={1.5} />
            </button>
          )}
        </div>
      </div>
    </section>
  );
}
