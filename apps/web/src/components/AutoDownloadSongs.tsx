'use client';

import { useEffect, useRef, useState } from 'react';
import {
  autoDownloadAllSongs,
  type AutoDownloadProgress,
} from '@/lib/offline/auto-download';

/**
 * On open (online), automatically downloads all published songs for
 * offline use in the background. Shows a small progress pill; never
 * blocks the song list. Later opens only fetch new/updated songs.
 */
export default function AutoDownloadSongs() {
  const [progress, setProgress] = useState<AutoDownloadProgress | null>(null);
  const [visible, setVisible] = useState(false);
  const startedRef = useRef(false);

  useEffect(() => {
    if (startedRef.current) return;
    startedRef.current = true;

    let hideTimer: ReturnType<typeof setTimeout> | undefined;

    const start = () => {
      if (!navigator.onLine) return;
      void autoDownloadAllSongs((next) => {
        // Only show the pill when there is real downloading to do,
        // or an error to report. A fully-synced open stays silent.
        if (next.error || next.downloaded < next.total) {
          setProgress(next);
          setVisible(true);
        } else if (next.done && next.total > 0) {
          setProgress((prev) => {
            if (prev && prev.downloaded < prev.total) {
              hideTimer = setTimeout(() => setVisible(false), 4000);
              return next;
            }
            return prev;
          });
        }
      }).catch(() => {
        // Silent: library still works online; next open retries.
      });
    };

    // Let first paint / first 10 songs render before downloading.
    const timer = setTimeout(start, 1200);
    const onOnline = () => start();
    window.addEventListener('online', onOnline);
    return () => {
      clearTimeout(timer);
      if (hideTimer) clearTimeout(hideTimer);
      window.removeEventListener('online', onOnline);
    };
  }, []);

  if (!visible || !progress) return null;

  const percent =
    progress.total > 0
      ? Math.round((progress.downloaded / progress.total) * 100)
      : 0;

  return (
    <div
      role="status"
      aria-live="polite"
      className="fixed right-4 bottom-20 left-4 z-40 mx-auto max-w-md border border-[#DDD2BE] bg-[#FFFDF8] px-4 py-3 shadow-lg sm:right-6 sm:left-auto sm:bottom-6"
    >
      {progress.error ? (
        <p className="text-sm leading-6 text-[#9B2C2C]">{progress.error}</p>
      ) : progress.done ? (
        <p className="text-sm font-semibold text-[#2E1537]">
          ✓ {progress.total} songs downloaded — internet lekunda kuda
          padukovachu (offline ready)
        </p>
      ) : (
        <>
          <p className="text-sm font-semibold text-[#2E1537]">
            Downloading songs… {progress.downloaded}/{progress.total}
          </p>
          <div className="mt-2 h-1.5 w-full bg-[#E7DCC8]">
            <div
              className="h-full bg-[#A87F35] transition-all duration-300"
              style={{ width: `${percent}%` }}
            />
          </div>
          <p className="mt-1.5 text-xs text-[#5C4A63]">
            Anni songs offline kosam download avutunnayi. Meeru songs
            chudachu, aagalsina avasaram ledu.
          </p>
        </>
      )}
    </div>
  );
}
