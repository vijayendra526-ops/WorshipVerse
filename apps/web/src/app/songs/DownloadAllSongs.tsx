
'use client';

import { useState } from 'react';
import { createClient } from '@/lib/supabase/client';
import {
  saveAllSongs,
  type OfflineSong,
} from '@/lib/offline/song-storage';

export default function DownloadAllSongs() {
  const [loading, setLoading] = useState(false);
  const [message, setMessage] = useState('');

  async function downloadSongs() {
    setLoading(true);
    setMessage('');

    try {
      const supabase = createClient();
      const allSongs: OfflineSong[] = [];
      const pageSize = 500;
      let offset = 0;

      // Published songs only; before the admin-features migration there is
      // no status column, so fall back to the unfiltered query on error.
      let useStatusFilter = true;

      while (true) {
        const query = supabase
          .from('songs')
          .select(
            'id, title, artist, language, lyrics, lyrics_transliteration, youtube_url, created_at'
          )
          .in('language', ['te', 'en']);

        let { data, error } = await (useStatusFilter
          ? query.eq('status', 'published')
          : query
        )
          .order('created_at', { ascending: false })
          .range(offset, offset + pageSize - 1);

        if (error && useStatusFilter) {
          useStatusFilter = false;
          ({ data, error } = await supabase
            .from('songs')
            .select(
              'id, title, artist, language, lyrics, lyrics_transliteration, youtube_url, created_at'
            )
            .in('language', ['te', 'en'])
            .order('created_at', { ascending: false })
            .range(offset, offset + pageSize - 1));
        }

        if (error) throw error;

        const batch = (data ?? []) as OfflineSong[];
        allSongs.push(...batch);

        setMessage(
          `Preparing songs... ${allSongs.length} downloaded`
        );

        if (batch.length < pageSize) break;

        offset += pageSize;
      }

      await saveAllSongs(allSongs);

      setMessage(
        allSongs.length > 0
          ? `Success! ${allSongs.length} songs saved for offline use.`
          : 'No published songs found.'
      );
    } catch (error) {
      setMessage(
        error instanceof Error
          ? error.message
          : 'Unable to download songs. Please try again.'
      );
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
        Download all published Telugu and English songs to this device.
        Telugu transliterations are included.
      </p>

      <button
        type="button"
        onClick={downloadSongs}
        disabled={loading}
        className="wv-press mt-4 rounded-full bg-[#2E1537] px-5 py-3 text-sm font-semibold text-white shadow-md transition hover:bg-[#43204F] disabled:cursor-not-allowed disabled:opacity-60"
      >
        {loading ? 'Downloading...' : 'Download All Songs'}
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
