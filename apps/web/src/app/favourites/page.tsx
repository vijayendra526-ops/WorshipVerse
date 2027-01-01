'use client';

import { useEffect, useState } from 'react';
import Link from 'next/link';
import { createClient } from '@/lib/supabase/client';
import {
  DEVICE_LIBRARY_EVENT,
  mergeDeviceFavourites,
  readDeviceFavourites,
  removeDeviceFavourite,
  type DeviceSongRef,
} from '@/lib/device-library';
import { getAllOfflineSongs } from '@/lib/offline/song-storage';

type Song = DeviceSongRef & { youtube_url?: string | null };

// Favourites live on this device (no login needed, works offline
// with downloaded songs). Signed-in account favourites merge in.
export default function FavouritesPage() {
  const [supabase] = useState<ReturnType<typeof createClient> | null>(() => {
    try {
      return typeof window === 'undefined' ? null : createClient();
    } catch {
      return null;
    }
  });
  const [songs, setSongs] = useState<Song[]>([]);
  const [loading, setLoading] = useState(true);
  const [signedIn, setSignedIn] = useState(false);
  const [removingId, setRemovingId] = useState<string | null>(null);

  useEffect(() => {
    let active = true;

    async function loadFavourites() {
      // 1) Device list first — instant, offline-safe.
      let refs = readDeviceFavourites();

      // Fill any missing titles from downloaded songs.
      try {
        const downloaded = await getAllOfflineSongs();
        const byId = new Map(downloaded.map((song) => [song.id, song]));
        refs = refs.map((ref) => {
          const full = byId.get(ref.id);
          return full
            ? {
                id: full.id,
                title: full.title,
                artist: full.artist,
                language: full.language,
              }
            : ref;
        });
      } catch {
        // Downloaded data unavailable; device snapshots still show.
      }
      if (active) {
        setSongs(refs.filter((ref) => ref.title));
        setLoading(false);
      }

      // 2) Signed in? Merge account favourites into the device list.
      if (!supabase) return;
      try {
        const {
          data: { user },
        } = await supabase.auth.getUser();
        if (!active || !user) return;
        setSignedIn(true);
        const { data } = await supabase
          .from('favourites')
          .select('song_id, songs ( id, title, artist, language )')
          .eq('user_id', user.id)
          .order('created_at', { ascending: false });
        const rows = (data ?? []) as unknown as {
          songs: DeviceSongRef | DeviceSongRef[] | null;
        }[];
        const accountSongs = rows.flatMap((row) => {
          const joined = Array.isArray(row.songs)
            ? row.songs[0]
            : row.songs;
          return joined ? [joined] : [];
        });
        const merged = mergeDeviceFavourites(accountSongs);
        if (active) setSongs(merged.filter((ref) => ref.title));
      } catch {
        // Offline / signed out: device list already shown.
      }
    }

    void loadFavourites();
    const refresh = () => {
      setSongs(readDeviceFavourites().filter((ref) => ref.title));
    };
    window.addEventListener(DEVICE_LIBRARY_EVENT, refresh);
    return () => {
      active = false;
      window.removeEventListener(DEVICE_LIBRARY_EVENT, refresh);
    };
  }, [supabase]);

  async function removeFavourite(songId: string) {
    if (removingId) return;
    setRemovingId(songId);
    removeDeviceFavourite(songId);
    setSongs((current) => current.filter((song) => song.id !== songId));
    // Keep the account copy in sync when signed in.
    if (!supabase) { setRemovingId(null); return; }
    try {
      const {
        data: { user },
      } = await supabase.auth.getUser();
      if (user) {
        await supabase
          .from('favourites')
          .delete()
          .eq('user_id', user.id)
          .eq('song_id', songId);
      }
    } catch {
      // Device removal already done.
    } finally {
      setRemovingId(null);
    }
  }

  const labelClass =
    'text-[11px] font-semibold uppercase tracking-[0.22em] text-[#A87F35]';
  const focusClass =
    'focus-visible:outline-2 focus-visible:outline-offset-2 focus-visible:outline-[#A87F35]';

  return (
    <main className="min-h-screen bg-[#FAF6EE] text-[#2E1537]">
      <header className="wv-header sticky top-0 z-30 backdrop-blur-md">
        <div className="mx-auto flex max-w-5xl items-center justify-between gap-4 px-5 py-3.5 sm:px-8">
          <Link
            href="/"
            className={`font-serif text-xl font-bold tracking-tight ${focusClass}`}
          >
            WorshipVerse
            <span className="mt-0.5 block font-sans text-[9px] font-medium tracking-[0.28em] text-[#A87F35] uppercase">
              Sharon A.G. Church
            </span>
          </Link>
          <Link
            href="/songs"
            className={`border-b border-[#A87F35] pb-0.5 text-sm font-medium hover:text-[#6B2D4F] ${focusClass}`}
          >
            Browse Songs
          </Link>
        </div>
      </header>

      <section className="mx-auto min-h-[75vh] max-w-5xl px-5 py-10 sm:px-8 sm:py-14">
        <p className={labelClass}>Your Personal Library</p>
        <div className="mt-3 flex flex-wrap items-end justify-between gap-4 border-b-2 border-[#2E1537] pb-5">
          <div>
            <h1 className="font-serif text-4xl font-bold tracking-tight sm:text-5xl">
              My Favourites
            </h1>
            <p className="mt-2 text-sm text-[#5C4A63]">
              Saved on this device — no login needed, works offline.
              {signedIn ? ' Account favourites are included.' : ''}
            </p>
          </div>
          {!loading && (
            <p className="font-serif text-lg text-[#6B2D4F] italic">
              {songs.length} {songs.length === 1 ? 'Song' : 'Songs'}
            </p>
          )}
        </div>

        <div className="mt-10">
          {loading ? (
            <div role="status" aria-label="Loading favourites">
              <span className="sr-only">Loading your favourites...</span>
              <div aria-hidden="true" className="space-y-3">
                {[0, 1, 2].map((index) => (
                  <div
                    key={index}
                    className="animate-pulse rounded-2xl border border-[#E7DCC8] bg-[#FFFDF8] p-4"
                  >
                    <div className="h-5 w-2/3 bg-[#E7DCC8]" />
                    <div className="mt-2 h-3 w-1/3 bg-[#EFE6D2]" />
                  </div>
                ))}
              </div>
            </div>
          ) : songs.length > 0 ? (
            <ol className="border-t border-[#DDD2BE]">
              {songs.map((song, index) => (
                <li key={song.id} className="border-b border-[#E7DCC8] py-5">
                  <div className="flex items-start gap-4 sm:gap-6">
                    <span className="w-10 shrink-0 pt-1 text-right font-serif text-sm text-[#A87F35] italic tabular-nums">
                      {String(index + 1).padStart(2, '0')}
                    </span>
                    <div className="min-w-0 flex-1">
                      <Link href={`/songs/${song.id}`} className={`group ${focusClass}`}>
                        <span className="block font-serif text-lg leading-snug font-bold break-words group-hover:text-[#6B2D4F] group-hover:underline group-hover:underline-offset-4 sm:text-xl">
                          {song.title}
                        </span>
                      </Link>
                      <p className="mt-1 text-xs tracking-[0.08em] text-[#8A7A68] uppercase">
                        {song.artist ? `${song.artist} · ` : ''}
                        {song.language === 'te' ? 'Telugu' : 'English'}
                      </p>
                      <div className="mt-3 flex flex-wrap items-center gap-3">
                        <Link
                          href={`/songs/${song.id}`}
                          className={`inline-flex min-h-[44px] items-center border border-[#2E1537] px-4 py-2 text-xs font-semibold hover:bg-[#F3ECDD] ${focusClass}`}
                        >
                          View Lyrics
                        </Link>
                      </div>
                    </div>
                    <button
                      type="button"
                      onClick={() => void removeFavourite(song.id)}
                      disabled={removingId !== null}
                      title="Remove from favourites"
                      aria-label={`Remove ${song.title} from favourites`}
                      className={`min-h-[44px] shrink-0 border border-[#D8A7A7] px-3 py-2 text-xs font-semibold text-[#9B2C2C] hover:bg-[#F9EFEA] disabled:cursor-wait disabled:opacity-50 ${focusClass}`}
                    >
                      {removingId === song.id ? 'Removing…' : 'Remove'}
                    </button>
                  </div>
                </li>
              ))}
            </ol>
          ) : (
            <div className="border border-dashed border-[#C9B995] bg-[#FFFDF8] px-6 py-12 text-center">
              <h2 className="font-serif text-2xl font-bold">No favourites yet</h2>
              <p className="mx-auto mt-2 max-w-sm text-sm leading-6 text-[#5C4A63]">
                Browse songs and tap the heart ♡ to save your favourites
                on this device.
              </p>
              <Link
                href="/songs"
                className={`mt-6 inline-flex min-h-[44px] items-center bg-[#2E1537] px-6 py-3 text-sm font-semibold text-[#FAF6EE] hover:bg-[#43204F] ${focusClass}`}
              >
                Explore Songs
              </Link>
            </div>
          )}
        </div>
      </section>

      <footer className="border-t border-[#DDD2BE]">
        <div className="mx-auto flex max-w-5xl flex-col gap-2 px-5 py-8 sm:flex-row sm:items-baseline sm:justify-between sm:px-8">
          <p className="font-serif text-lg font-bold">WorshipVerse</p>
          <p className="text-xs text-[#8A7A68]">
            © 2026 WorshipVerse · Sharon A.G. Church
          </p>
        </div>
      </footer>
    </main>
  );
}
