'use client';

import Link from 'next/link';
import { useEffect, useMemo, useState } from 'react';
import {
  getAllOfflineSongs,
  removeAllOfflineSongs,
  type OfflineSong,
} from '@/lib/offline/song-storage';
import SongDetailClient from '../songs/SongDetailClient';
import { findLyricsMatch } from '@/lib/lyrics-search';
import { toTeluguSearchQuery } from '@/lib/indic-transliteration';

type LanguageFilter = 'all' | 'te' | 'en';

const languageOptions: {
  value: LanguageFilter;
  label: string;
}[] = [
  { value: 'all', label: 'All Songs' },
  { value: 'te', label: 'తెలుగు' },
  { value: 'en', label: 'English' },
];

export default function OfflinePage() {
  const [songs, setSongs] = useState<OfflineSong[]>([]);
  const [search, setSearch] = useState('');
  const [language, setLanguage] =
    useState<LanguageFilter>('all');

  const [online, setOnline] = useState(true);
  const [loading, setLoading] = useState(true);
  const [removing, setRemoving] = useState(false);
  const [error, setError] = useState('');
  // Selected song opens in the SAME song-page UI as online
  // (SongDetailClient), reading from downloaded data offline.
  const [selectedId, setSelectedId] =
    useState<string | null>(null);

  useEffect(() => {
    let active = true;

    async function loadSongs() {
      try {
        // Never spin forever if IndexedDB is blocked (airplane mode etc.).
        const savedSongs = await Promise.race([
          getAllOfflineSongs(),
          new Promise<never>((_, reject) =>
            setTimeout(() => reject(new Error('timeout')), 4000)
          ),
        ]);

        if (active) {
          setSongs(savedSongs);
          setError('');

          // Offline deep link: when the service worker serves this
          // library shell for a /songs/<id> URL (airplane mode), open
          // that downloaded song straight away.
          const fromPath =
            window.location.pathname.match(/^\/songs\/([^/]+)$/)?.[1];
          const fromQuery = new URLSearchParams(
            window.location.search
          ).get('song');
          const wantedId = fromPath
            ? decodeURIComponent(fromPath)
            : fromQuery;
          if (
            wantedId &&
            savedSongs.some((song) => song.id === wantedId)
          ) {
            setSelectedId(wantedId);
          }
        }
      } catch {
        if (active) {
          setError(
            'Unable to access offline songs on this device.'
          );
        }
      } finally {
        if (active) setLoading(false);
      }
    }

    setOnline(navigator.onLine);

    const handleOnline = () => setOnline(true);
    const handleOffline = () => setOnline(false);

    window.addEventListener('online', handleOnline);
    window.addEventListener('offline', handleOffline);

    void loadSongs();

    // Refresh counts live while auto-download runs in background.
    const onUpdated = () => void loadSongs();
    window.addEventListener('wv-offline-updated', onUpdated);

    return () => {
      window.removeEventListener('wv-offline-updated', onUpdated);
      active = false;
      window.removeEventListener('online', handleOnline);
      window.removeEventListener('offline', handleOffline);
    };
  }, []);

  // Title, artist and lyrics-line (pallavi) search over the
  // downloaded songs, with fuzzy Roman spelling variants.
  const searchResults = useMemo(() => {
    const term = search.trim();
    const candidates = term
      ? [...new Set([term, toTeluguSearchQuery(term)])]
      : [];
    return songs
      .filter((song) => language === 'all' || song.language === language)
      .map((song) => {
        if (!term) return { song, snippet: null as string | null, score: 0 };
        const lower = term.toLowerCase();
        const titleMatch =
          song.title.toLowerCase().includes(lower) ||
          (song.artist ?? '').toLowerCase().includes(lower);
        const lyricsMatch = findLyricsMatch(song, candidates);
        return {
          song,
          snippet: lyricsMatch?.snippet ?? null,
          score: titleMatch ? 100 : (lyricsMatch?.score ?? 0),
        };
      })
      .filter((item) => !term || item.score > 0)
      .sort((a, b) => b.score - a.score);
  }, [songs, search, language]);
  const filteredSongs = searchResults.map((item) => item.song);
  const snippetById = new Map(
    searchResults.map((item) => [item.song.id, item.snippet])
  );

  const teluguCount = songs.filter(
    (song) => song.language === 'te'
  ).length;

  const englishCount = songs.filter(
    (song) => song.language === 'en'
  ).length;

  async function handleRemoveAll() {
    if (removing) return;

    const confirmed = window.confirm(
      'Remove all downloaded songs from this device?'
    );

    if (!confirmed) return;

    setRemoving(true);
    setError('');

    try {
      await removeAllOfflineSongs();
      setSongs([]);
      setSelectedId(null);
    } catch {
      setError('Unable to remove offline songs.');
    } finally {
      setRemoving(false);
    }
  }

  if (selectedId) {
    return (
      <SongDetailClient
        key={selectedId}
        id={selectedId}
        onBack={() => {
          setSelectedId(null);
          try {
            window.history.pushState(null, '', '/offline');
          } catch {
            // URL update is cosmetic; the library still shows.
          }
        }}
        onOpenSong={(nextId) => {
          setSelectedId(nextId);
          window.scrollTo({ top: 0 });
        }}
      />
    );
  }

  return (
    <main className="min-h-screen bg-[#FAF6EE] text-[#2E1537]">
      {/* Masthead */}
      <header className="sticky top-0 z-30 border-b border-[#DDD2BE] bg-[#FAF6EE]">
        <div className="mx-auto flex max-w-5xl items-center justify-between px-5 py-3.5 sm:px-8">
          <Link href="/" className="font-serif text-xl font-bold tracking-tight">
            WorshipVerse
            <span className="mt-0.5 block font-sans text-[9px] font-medium tracking-[0.28em] text-[#A87F35] uppercase">
              Sharon A.G. Church
            </span>
          </Link>
          <Link
            href="/songs"
            className="inline-flex min-h-[40px] items-center border-b border-[#A87F35] px-1 pb-0.5 text-sm font-medium hover:text-[#6B2D4F] focus-visible:outline-2 focus-visible:outline-offset-4 focus-visible:outline-[#A87F35]"
          >
            Song Library
          </Link>
        </div>
      </header>

      <section className="mx-auto min-h-[75vh] max-w-5xl px-5 py-10 sm:px-8 sm:py-14">
        {/* Heading */}
        <p className="text-[11px] font-semibold tracking-[0.22em] text-[#A87F35] uppercase">
          Your Saved Worship Songs
        </p>

        <div className="mt-3 flex flex-wrap items-end justify-between gap-4 border-b-2 border-[#2E1537] pb-5">
          <div>
            <h1 className="font-serif text-4xl font-bold tracking-tight sm:text-5xl">
              Offline Song Library
            </h1>
            <p className="mt-2 max-w-md text-sm leading-6 text-[#5C4A63]">
              Read your downloaded lyrics anytime, even
              without an internet connection.
            </p>
          </div>

          <span
            role="status"
            className={`inline-flex min-h-[40px] items-center gap-2.5 border px-3.5 py-2 text-[11px] font-semibold tracking-[0.18em] uppercase ${
              online
                ? 'border-[#DDD2BE] bg-[#FFFDF8] text-[#5C4A63]'
                : 'border-[#DDD2BE] bg-[#F3ECDD] text-[#6B2D4F]'
            }`}
          >
            <span
              aria-hidden="true"
              className={`h-2 w-2 shrink-0 rounded-full ${
                online ? 'bg-[#3F7A4E]' : 'bg-[#A87F35]'
              }`}
            />
            {online ? 'Online' : 'Offline Mode'}
          </span>
        </div>

        {/* Index strip */}
        <dl className="mt-8 grid grid-cols-3 border border-[#DDD2BE] bg-[#FFFDF8]">
          <div className="min-w-0 border-r border-[#E7DCC8] px-3 py-5 sm:px-6">
            <dt className="text-[10px] font-semibold tracking-[0.06em] whitespace-nowrap text-[#A87F35] uppercase sm:text-[11px] sm:tracking-[0.18em]">
              Downloaded
            </dt>
            <dd className="mt-1.5 font-serif text-3xl font-bold tabular-nums">
              {songs.length}
            </dd>
          </div>

          <div className="min-w-0 border-r border-[#E7DCC8] px-3 py-5 sm:px-6">
            <dt className="text-[10px] font-semibold tracking-[0.06em] whitespace-nowrap text-[#A87F35] uppercase sm:text-[11px] sm:tracking-[0.18em]">
              తెలుగు
            </dt>
            <dd className="mt-1.5 font-serif text-3xl font-bold tabular-nums">
              {teluguCount}
            </dd>
          </div>

          <div className="min-w-0 px-3 py-5 sm:px-6">
            <dt className="text-[10px] font-semibold tracking-[0.06em] whitespace-nowrap text-[#A87F35] uppercase sm:text-[11px] sm:tracking-[0.18em]">
              English
            </dt>
            <dd className="mt-1.5 font-serif text-3xl font-bold tabular-nums">
              {englishCount}
            </dd>
          </div>
        </dl>

        {/* Search */}
        <div className="mt-8">
          <label
            htmlFor="offline-search"
            className="block text-[11px] font-semibold tracking-[0.22em] text-[#A87F35] uppercase"
          >
            Search Downloaded Songs
          </label>

          <div className="mt-2.5 flex items-center border border-[#C9B995] bg-[#FFFDF8] px-4 focus-within:border-[#2E1537]">
            <input
              id="offline-search"
              type="search"
              value={search}
              onChange={(event) =>
                setSearch(event.target.value)
              }
              placeholder="Search songs, artists or lyrics..."
              className="min-h-[48px] min-w-0 flex-1 bg-transparent py-2 font-serif text-lg text-[#2E1537] outline-none placeholder:text-[#B4A68E]"
              autoComplete="off"
            />
          </div>

          {/* Language tabs */}
          <div className="mt-6 flex gap-8 border-b border-[#DDD2BE]">
            {languageOptions.map((option) => (
              <button
                key={option.value}
                type="button"
                onClick={() => setLanguage(option.value)}
                aria-pressed={language === option.value}
                className={`-mb-px min-h-[40px] border-b-2 pb-2.5 text-base focus-visible:outline-2 focus-visible:outline-offset-2 focus-visible:outline-[#A87F35] ${
                  language === option.value
                    ? 'border-[#A87F35] font-bold text-[#2E1537]'
                    : 'border-transparent text-[#5C4A63] hover:text-[#2E1537]'
                }`}
              >
                {option.label}
              </button>
            ))}
          </div>
        </div>

        {error && (
          <p
            role="alert"
            className="mt-5 border border-[#D8A7A7] bg-[#F9EFEA] p-4 text-sm text-[#9B2C2C]"
          >
            {error}
          </p>
        )}

        {/* Song index */}
        <div className="mt-10">
          {loading ? (
            <p className="border-t border-[#DDD2BE] py-12 font-serif text-lg text-[#5C4A63] italic">
              Loading downloaded songs...
            </p>
          ) : filteredSongs.length > 0 ? (
            <ol className="border-t border-[#DDD2BE]">
              {filteredSongs.map((song, index) => (
                <li
                  key={song.id}
                  id={`offline-song-${song.id}`}
                  className="scroll-mt-24 border-b border-[#E7DCC8] py-4"
                >
                  <div className="flex flex-wrap items-start gap-x-3 gap-y-3 sm:flex-nowrap sm:items-center sm:gap-6">
                    <span className="w-8 shrink-0 pt-1 text-right font-serif text-sm sm:w-10 text-[#A87F35] italic tabular-nums sm:pt-0">
                      {String(index + 1).padStart(2, '0')}
                    </span>

                    <div className="min-w-0 flex-1 basis-[calc(100%-2.75rem)] sm:basis-auto">
                      <h2 className="font-serif text-lg leading-snug font-bold break-words sm:text-xl">
                        <button
                          type="button"
                          onClick={() => {
                            setSelectedId(song.id);
                            window.scrollTo({ top: 0 });
                          }}
                          className="text-left hover:text-[#6B2D4F] hover:underline hover:underline-offset-4"
                        >
                          {song.title}
                        </button>
                      </h2>

                      <p className="mt-0.5 truncate text-xs tracking-[0.08em] text-[#8A7A68] uppercase">
                        {song.artist
                          ? `${song.artist} · `
                          : ''}
                        {song.language === 'te'
                          ? 'తెలుగు'
                          : 'English'}
                      </p>
                      {search.trim() && snippetById.get(song.id) && (
                        <p className="mt-1.5 font-serif text-sm leading-snug text-[#5C4A63] italic">
                          “{snippetById.get(song.id)}”
                        </p>
                      )}
                    </div>

                    <button
                      type="button"
                      onClick={() => {
                        setSelectedId(song.id);
                        window.scrollTo({ top: 0 });
                      }}
                      className="ml-11 min-h-[40px] shrink-0 border border-[#2E1537] px-4 py-2 text-sm font-semibold sm:ml-0 hover:bg-[#F3ECDD] focus-visible:outline-2 focus-visible:outline-offset-3 focus-visible:outline-[#A87F35]"
                    >
                      View Lyrics
                    </button>
                  </div>

                </li>
              ))}
            </ol>
          ) : (
            <div className="border border-dashed border-[#C9B995] bg-[#FFFDF8] px-6 py-12 text-center">
              <h2 className="font-serif text-2xl font-bold">
                {songs.length === 0
                  ? 'No downloaded songs yet'
                  : 'No matching songs found'}
              </h2>

              <p className="mx-auto mt-2 max-w-sm text-sm leading-6 text-[#5C4A63]">
                {songs.length === 0
                  ? online
                    ? 'Songs automatic ga download avutunnayi, konchem wait cheyyandi. (Songs are downloading automatically — please wait a moment.)'
                    : 'Internet tho okasari open cheyyandi, anni songs download avutayi. (Open once with internet — all songs download automatically for offline use.)'
                  : 'Try another search or language filter.'}
              </p>

              {songs.length === 0 && online && (
                <Link
                  href="/songs"
                  className="mt-6 inline-flex min-h-[48px] items-center bg-[#2E1537] px-6 py-3 text-sm font-semibold text-[#FAF6EE] hover:bg-[#43204F] focus-visible:outline-2 focus-visible:outline-offset-3 focus-visible:outline-[#A87F35]"
                >
                  Browse Song Library
                </Link>
              )}
            </div>
          )}
        </div>

        {!loading && songs.length > 0 && (
          <div className="mt-10 flex flex-wrap items-center justify-between gap-4 border border-[#DDD2BE] bg-[#FFFDF8] p-5 sm:p-6">
            <div>
              <h3 className="font-serif text-lg font-bold">
                Manage Offline Storage
              </h3>

              <p className="mt-1 text-sm text-[#5C4A63]">
                Remove downloaded song data from this device.
              </p>
            </div>

            <button
              type="button"
              onClick={handleRemoveAll}
              disabled={removing}
              className="min-h-[44px] border border-[#9B2C2C] px-5 py-2.5 text-sm font-semibold text-[#9B2C2C] hover:bg-[#F9EFEA] focus-visible:outline-2 focus-visible:outline-offset-3 focus-visible:outline-[#9B2C2C] disabled:opacity-50"
            >
              {removing
                ? 'Removing...'
                : 'Remove All Offline Songs'}
            </button>
          </div>
        )}
      </section>

      {/* Footer */}
      <footer className="border-t border-[#DDD2BE]">
        <div className="mx-auto flex max-w-5xl flex-col gap-2 px-5 py-8 sm:flex-row sm:items-baseline sm:justify-between sm:px-8">
          <p className="font-serif text-lg font-bold">WorshipVerse</p>
          <p className="font-serif text-sm text-[#5C4A63] italic">
            Every song, a prayer. Every lyric, an offering.
          </p>
          <p className="text-xs text-[#8A7A68]">
            © 2026 WorshipVerse
          </p>
        </div>
      </footer>
    </main>
  );
}
