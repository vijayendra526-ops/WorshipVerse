'use client';

import { useState } from 'react';
import { autoDownloadAllSongs } from '@/lib/offline/auto-download';

/**
 * Songs now download automatically on open; this card remains as a
 * manual re-check / status button using the same incremental sync.
 */
export default function DownloadAllSongs() {
  const [loading, setLoading] = useState(false);
  const [message, setMessage] = useState('');

  async function downloadSongs() {
    setLoading(true);
    setMessage('');
    try {
      const result = await autoDownloadAllSongs((progress) => {
        setMessage(
          `Downloading songs... ${progress.downloaded}/${progress.total}`
        );
      });
      setMessage(
        result.error ??
          (result.total > 0
            ? `Success! ${result.total} songs saved for offline use.`
            : 'No published songs found.')
      );
    } catch {
      setMessage('Unable to download songs. Please try again.');
    } finally {
      setLoading(false);
    }
  }

  return (
    <div className="wv-card mt-6 rounded-2xl border border-[#DDD2BE] bg-[#FFFDF8] p-5">
      <h2 className="font-serif text-lg font-bold text-[#2E1537]">
        Offline Song Library
      </h2>

      <p className="mt-2 text-sm text-gray-600">
        All published Telugu and English songs download automatically
        when you open WorshipVerse with internet. Telugu
        transliterations are included.
      </p>

      <button
        type="button"
        onClick={downloadSongs}
        disabled={loading}
        className="wv-press mt-4 rounded-full bg-[#2E1537] px-5 py-3 text-sm font-semibold text-white shadow-md transition hover:bg-[#43204F] disabled:cursor-not-allowed disabled:opacity-60"
      >
        {loading ? 'Downloading...' : 'Check / Download All Songs'}
      </button>

      {message && (
        <p
          className="mt-3 text-sm text-[#65409A]"
          aria-live="polite"
        >
          {message}
        </p>
      )}
    </div>
  );
}
