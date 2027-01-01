
'use client';

import Link from 'next/link';
import { useEffect, useRef, useState } from 'react';

import { createClient } from '@/lib/supabase/client';
import {
  getAllOfflineSongs,
  getOfflineSong,
  saveSong,
  type OfflineSong,
} from '@/lib/offline/song-storage';
import { recordRecentlyViewed } from '@/lib/recently-viewed';
import FavouriteButton from './FavouriteButton';
import AddToPlaylistButton from './AddToPlaylistButton';
import { transposeChordsText, transposeKeyLabel } from '@/lib/chords';
import { Pause, Play, X } from 'lucide-react';

type Props = {
  id: string;
  // When rendered inside the offline library (same component, same look),
  // back / related-song taps stay in-page instead of navigating.
  onBack?: () => void;
  onOpenSong?: (id: string) => void;
};

// OfflineSong plus the optional admin-features columns (present only after
// the migration runs and the song is refreshed from Supabase).
type SongDetail = OfflineSong & {
  category?: string | null;
  chords?: string | null;
  musical_key?: string | null;
};

type RelatedSong = {
  id: string;
  title: string;
  artist: string | null;
  category?: string | null;
  created_at?: string | null;
};

const DEFAULT_FONT_SIZE = 22;
const MIN_FONT_SIZE = 14;
const MAX_FONT_SIZE = 44;
const FONT_SIZE_STEP = 2;
const FONT_STORAGE_KEY = 'worshipverse-lyrics-font-size';
const BOLD_STORAGE_KEY = 'worshipverse-lyrics-bold';
const SCROLL_SPEED_KEY = 'worshipverse-autoscroll-speed';

const YOUTUBE_HOSTS = [
  'youtube.com',
  'www.youtube.com',
  'm.youtube.com',
  'youtu.be',
  'www.youtu.be',
  'youtube-nocookie.com',
  'www.youtube-nocookie.com',
];

// Accept only recognised YouTube URLs and valid 11-character video IDs.
function getYouTubeVideoId(value?: string | null): string | null {
  if (!value?.trim()) return null;

  const trimmed = value.trim();

  // Also support a video ID entered on its own.
  if (/^[A-Za-z0-9_-]{11}$/.test(trimmed)) {
    return trimmed;
  }

  try {
    const url = new URL(
      /^https?:\/\//i.test(trimmed) ? trimmed : `https://${trimmed}`
    );

    if (!YOUTUBE_HOSTS.includes(url.hostname.toLowerCase())) {
      return null;
    }

    let videoId: string | null = null;

    if (url.hostname.toLowerCase().includes('youtu.be')) {
      videoId = url.pathname.split('/').filter(Boolean)[0] || null;
    } else {
      videoId =
        url.searchParams.get('v') ||
        url.pathname.match(/\/(?:embed|shorts|live)\/([^/?]+)/)?.[1] ||
        null;
    }

    return videoId && /^[A-Za-z0-9_-]{11}$/.test(videoId)
      ? videoId
      : null;
  } catch {
    return null;
  }
}

// Return a safe YouTube URL for the fallback link.
function getSafeYouTubeUrl(value?: string | null): string | null {
  if (!value?.trim()) return null;

  const trimmed = value.trim();

  if (/^[A-Za-z0-9_-]{11}$/.test(trimmed)) {
    return `https://www.youtube.com/watch?v=${trimmed}`;
  }

  try {
    const url = new URL(
      /^https?:\/\//i.test(trimmed) ? trimmed : `https://${trimmed}`
    );

    if (!YOUTUBE_HOSTS.includes(url.hostname.toLowerCase())) {
      return null;
    }

    if (url.protocol !== 'https:' && url.protocol !== 'http:') {
      return null;
    }

    return url.toString();
  } catch {
    return null;
  }
}

export default function SongDetailClient({ id, onBack, onOpenSong }: Props) {
  const [song, setSong] = useState<SongDetail | null>(null);
  const [loading, setLoading] = useState(true);
  const [offline, setOffline] = useState(false);
  const [error, setError] = useState('');
  const [relatedSongs, setRelatedSongs] = useState<RelatedSong[]>([]);

  const [lyricsView, setLyricsView] = useState<'te' | 'en'>('te');
  const [pageUrl, setPageUrl] = useState('');
  const [linkCopied, setLinkCopied] = useState(false);

  const [fontSize, setFontSize] = useState(DEFAULT_FONT_SIZE);
  const [lyricsBold, setLyricsBold] = useState(false);
  const [transpose, setTranspose] = useState(0);
  const [autoScrolling, setAutoScrolling] = useState(false);
  const [scrollSpeed, setScrollSpeed] = useState(2);
  const [fontControlsOpen, setFontControlsOpen] = useState(false);
  const [playerLoaded, setPlayerLoaded] = useState(false);
  const playerRef = useRef<HTMLElement>(null);
  const [fontPreferenceLoaded, setFontPreferenceLoaded] = useState(false);

  const fontControlsRef = useRef<HTMLDivElement>(null);

  // Remember this song in the device-local recently viewed list.
  useEffect(() => {
    setPlayerLoaded(false);
    if (song) {
      recordRecentlyViewed({
        id: song.id,
        title: song.title,
        language: song.language,
      });
    }
  }, [song]);

  // More songs: same language, same category first, then latest.
  useEffect(() => {
    if (!song) return;
    let active = true;
    const current = song;

    function pickRelated(candidates: RelatedSong[]) {
      const others = candidates.filter((item) => item.id !== current.id);
      const sameCategory = current.category?.trim()
        ? others.filter(
            (item) => item.category?.trim() === current.category?.trim()
          )
        : [];
      const rest = others.filter((item) => !sameCategory.includes(item));
      const byLatest = (a: RelatedSong, b: RelatedSong) =>
        new Date(b.created_at ?? 0).getTime() -
        new Date(a.created_at ?? 0).getTime();
      return [...sameCategory.sort(byLatest), ...rest.sort(byLatest)].slice(
        0,
        5
      );
    }

    async function loadRelated() {
      if (!navigator.onLine) {
        try {
          const cached = await getAllOfflineSongs();
          if (active) {
            setRelatedSongs(
              pickRelated(
                cached.filter((item) => item.language === current.language)
              )
            );
          }
        } catch {
          if (active) setRelatedSongs([]);
        }
        return;
      }

      try {
        const supabase = createClient();
        let { data, error: fetchError }: {
          data: RelatedSong[] | null;
          error: { message: string } | null;
        } = await supabase
          .from('songs')
          .select('id, title, artist, category, created_at')
          .eq('language', current.language)
          .eq('status', 'published')
          .neq('id', current.id)
          .order('created_at', { ascending: false })
          .limit(24);

        if (fetchError) {
          ({ data, error: fetchError } = await supabase
            .from('songs')
            .select('id, title, artist, created_at')
            .eq('language', current.language)
            .neq('id', current.id)
            .order('created_at', { ascending: false })
            .limit(24));
        }

        if (active && !fetchError && data) {
          setRelatedSongs(pickRelated(data as RelatedSong[]));
        }
      } catch {
        if (active) setRelatedSongs([]);
      }
    }

    void loadRelated();
    return () => {
      active = false;
    };
    // Re-run only when a different song loads, not on every song refresh.
    // eslint-disable-next-line react-hooks/exhaustive-deps
  }, [song?.id]);

  // Load the saved lyrics font size.
  useEffect(() => {
    try {
      const savedSize = localStorage.getItem(FONT_STORAGE_KEY);

      if (savedSize) {
        const parsedSize = Number(savedSize);

        if (Number.isFinite(parsedSize)) {
          setFontSize(
            Math.min(MAX_FONT_SIZE, Math.max(MIN_FONT_SIZE, parsedSize))
          );
        }
      }
    } catch (error) {
      console.warn('Unable to load lyrics font preference:', error);
    } finally {
      setFontPreferenceLoaded(true);
    }
  }, []);

  // Load bold + auto-scroll speed preferences.
  useEffect(() => {
    try {
      setLyricsBold(localStorage.getItem(BOLD_STORAGE_KEY) === '1');
      const savedSpeed = Number(localStorage.getItem(SCROLL_SPEED_KEY));
      if (savedSpeed >= 1 && savedSpeed <= 5) setScrollSpeed(savedSpeed);
    } catch {
      // Preferences are optional.
    }
  }, []);

  useEffect(() => {
    try {
      localStorage.setItem(BOLD_STORAGE_KEY, lyricsBold ? '1' : '0');
    } catch {}
  }, [lyricsBold]);

  useEffect(() => {
    try {
      localStorage.setItem(SCROLL_SPEED_KEY, String(scrollSpeed));
    } catch {}
  }, [scrollSpeed]);

  // New song: start untransposed, not scrolling.
  useEffect(() => {
    setTranspose(0);
    setAutoScrolling(false);
  }, [id]);

  // Keep the screen awake while a song is open (singing in church).
  useEffect(() => {
    if (!song) return;
    type WakeLockSentinel = { release: () => Promise<void> };
    let sentinel: WakeLockSentinel | null = null;
    let cancelled = false;
    async function acquire() {
      try {
        const nav = navigator as Navigator & {
          wakeLock?: {
            request: (type: 'screen') => Promise<WakeLockSentinel>;
          };
        };
        if (!nav.wakeLock || document.visibilityState !== 'visible') return;
        sentinel = await nav.wakeLock.request('screen');
        if (cancelled) void sentinel.release().catch(() => undefined);
      } catch {
        // Wake lock unsupported/denied: screen may sleep, lyrics fine.
      }
    }
    void acquire();
    const onVisibility = () => {
      if (document.visibilityState === 'visible') void acquire();
    };
    document.addEventListener('visibilitychange', onVisibility);
    return () => {
      cancelled = true;
      document.removeEventListener('visibilitychange', onVisibility);
      void sentinel?.release().catch(() => undefined);
    };
  }, [song?.id]);

  // Auto-scroll the lyrics at the chosen speed; stops at the bottom.
  useEffect(() => {
    if (!autoScrolling) return;
    let frame = 0;
    let last = performance.now();
    const step = (now: number) => {
      const elapsed = (now - last) / 1000;
      last = now;
      const pixelsPerSecond = 12 + scrollSpeed * 14;
      window.scrollBy(0, pixelsPerSecond * elapsed);
      const atBottom =
        window.innerHeight + window.scrollY >=
        document.documentElement.scrollHeight - 4;
      if (atBottom) {
        setAutoScrolling(false);
        return;
      }
      frame = requestAnimationFrame(step);
    };
    frame = requestAnimationFrame(step);
    return () => cancelAnimationFrame(frame);
  }, [autoScrolling, scrollSpeed]);

  // Save the font size whenever it changes.
  useEffect(() => {
    if (!fontPreferenceLoaded) return;

    try {
      localStorage.setItem(FONT_STORAGE_KEY, String(fontSize));
    } catch (error) {
      console.warn('Unable to save lyrics font preference:', error);
    }
  }, [fontSize, fontPreferenceLoaded]);

  // Close font controls when clicking outside or pressing Escape.
  useEffect(() => {
    if (!fontControlsOpen) return;

    const handleOutsideClick = (event: PointerEvent) => {
      if (
        fontControlsRef.current &&
        !fontControlsRef.current.contains(event.target as Node)
      ) {
        setFontControlsOpen(false);
      }
    };

    const handleEscape = (event: KeyboardEvent) => {
      if (event.key === 'Escape') {
        setFontControlsOpen(false);
      }
    };

    document.addEventListener('pointerdown', handleOutsideClick);
    document.addEventListener('keydown', handleEscape);

    return () => {
      document.removeEventListener('pointerdown', handleOutsideClick);
      document.removeEventListener('keydown', handleEscape);
    };
  }, [fontControlsOpen]);

  // Count one view per browser session (real trending data).
  // Silently does nothing until the view_count migration runs.
  useEffect(() => {
    const key = `wv-viewed-${id}`;
    try {
      if (window.sessionStorage.getItem(key)) return;
      window.sessionStorage.setItem(key, '1');
    } catch {
      return;
    }
    const supabase = createClient();
    void supabase
      .rpc('increment_song_view', { song_id: id })
      .then(() => undefined, () => undefined);
  }, [id]);

  // Current page URL, for share links.
  useEffect(() => {
    setPageUrl(window.location.href);
  }, []);

  const increaseFontSize = () => {
    setFontSize((current) =>
      Math.min(MAX_FONT_SIZE, current + FONT_SIZE_STEP)
    );
  };

  const decreaseFontSize = () => {
    setFontSize((current) =>
      Math.max(MIN_FONT_SIZE, current - FONT_SIZE_STEP)
    );
  };

  const resetFontSize = () => {
    setFontSize(DEFAULT_FONT_SIZE);
  };

  const lyricsStyle = {
    fontSize: `${fontSize}px`,
    lineHeight: `${Math.round(fontSize * 1.9)}px`,
    fontWeight: lyricsBold ? 700 : 400,
  };

  // Load the song from offline storage first, then refresh from Supabase.
  useEffect(() => {
    let active = true;

    async function loadSong() {
      setLoading(true);
      setError('');

      let cachedSong: SongDetail | null = null;

      try {
        cachedSong = await getOfflineSong(id);

        if (active && cachedSong) {
          setSong(cachedSong);
          setOffline(!navigator.onLine);
          setLoading(false);
        }
      } catch (storageError) {
        console.warn('Unable to read offline song:', storageError);
      }

      if (!active) return;

      if (!navigator.onLine) {
        setOffline(true);

        if (!cachedSong) {
          setError('This song has not been downloaded for offline use.');
        }

        setLoading(false);
        return;
      }

      try {
        const supabase = createClient();

        // Published songs only, with category/chords/key. Before the
        // admin-features migration those columns do not exist, so retry
        // with the old column list — but only on a missing-column error,
        // never when the song simply is not published/found.
        const firstTry = await supabase
          .from('songs')
          .select(
            'id, title, artist, language, lyrics, lyrics_transliteration, youtube_url, created_at, category, chords, musical_key'
          )
          .eq('id', id)
          .eq('status', 'published')
          .single();

        let data: SongDetail | null = firstTry.data as SongDetail | null;
        let fetchError = firstTry.error;

        if (
          fetchError &&
          (fetchError.code === '42703' || fetchError.code === 'PGRST204')
        ) {
          const retry = await supabase
            .from('songs')
            .select(
              'id, title, artist, language, lyrics, lyrics_transliteration, youtube_url, created_at'
            )
            .eq('id', id)
            .single();
          data = retry.data as SongDetail | null;
          fetchError = retry.error;
        }

        if (fetchError) throw fetchError;
        if (!active || !data) return;

        const latestSong = data;

        try {
          await saveSong(latestSong);
        } catch (storageError) {
          console.warn(
            'Unable to save song for offline use:',
            storageError
          );
        }

        if (active) {
          setSong(latestSong);
          setOffline(false);
          setError('');
        }
      } catch (err) {
        if (!active) return;

        console.warn('Unable to refresh song:', err);

        if (cachedSong) {
          setSong(cachedSong);
          setOffline(true);
          setError('');
        } else {
          setError(
            err instanceof Error ? err.message : 'Unable to load this song.'
          );
        }
      } finally {
        if (active) {
          setLoading(false);
        }
      }
    }

    void loadSong();

    const handleOnline = () => {
      if (active) void loadSong();
    };

    const handleOffline = () => {
      if (active) {
        setOffline(true);
        void loadSong();
      }
    };

    window.addEventListener('online', handleOnline);
    window.addEventListener('offline', handleOffline);

    return () => {
      active = false;
      window.removeEventListener('online', handleOnline);
      window.removeEventListener('offline', handleOffline);
    };
  }, [id]);

  const labelClass =
    'text-[11px] font-semibold uppercase tracking-[0.22em] text-[#A87F35]';
  const focusClass =
    'focus-visible:outline-2 focus-visible:outline-offset-2 focus-visible:outline-[#A87F35]';

  if (loading) {
    return (
      <main className="flex min-h-screen items-center justify-center bg-[#FAF6EE] px-5 text-[#2E1537]">
        <div className="text-center">
          <div
            aria-hidden="true"
            className="mx-auto mb-4 h-8 w-8 animate-spin rounded-full border-2 border-[#DDD2BE] border-t-[#A87F35]"
          />
          <p className="font-serif text-lg text-[#5C4A63] italic">
            Loading song...
          </p>
        </div>
      </main>
    );
  }

  if (!song) {
    return (
      <main className="flex min-h-screen flex-col items-center justify-center bg-[#FAF6EE] px-5 py-12 text-center text-[#2E1537]">
        <p className={labelClass}>WorshipVerse</p>
        <h1 className="mt-3 font-serif text-4xl font-bold tracking-tight">
          Song unavailable
        </h1>
        <div aria-hidden="true" className="mt-5 h-px w-14 bg-[#A87F35]" />

        <p className="mt-5 max-w-md text-sm leading-7 text-[#5C4A63]">
          {error || 'This song could not be loaded.'}
        </p>

        <Link
          href="/offline"
          className={`mt-7 inline-flex min-h-[44px] items-center bg-[#2E1537] px-6 py-3 text-sm font-semibold text-[#FAF6EE] hover:bg-[#43204F] ${focusClass}`}
        >
          Open Offline Library
        </Link>

        <div>
          <Link
            href="/songs"
            className={`mt-4 inline-flex min-h-[44px] items-center border-b border-[#A87F35] pb-0.5 text-sm font-medium hover:text-[#6B2D4F] ${focusClass}`}
          >
            ← Back to Songs
          </Link>
        </div>
      </main>
    );
  }

  const isTelugu = song.language === 'te';
  const transliteration = song.lyrics_transliteration?.trim();

  const shareUrl = pageUrl || `/songs/${song.id}`;

  async function copyShareLink() {
    try {
      await navigator.clipboard.writeText(shareUrl);
    } catch {
      const textarea = document.createElement('textarea');
      textarea.value = shareUrl;
      document.body.appendChild(textarea);
      textarea.select();
      document.execCommand('copy');
      textarea.remove();
    }
    setLinkCopied(true);
    window.setTimeout(() => setLinkCopied(false), 2000);
  }

  async function handleShare() {
    if (navigator.share) {
      try {
        await navigator.share({
          title: song!.title,
          text: `${song!.title} — WorshipVerse`,
          url: shareUrl,
        });
        return;
      } catch (shareError) {
        if (
          shareError instanceof DOMException &&
          shareError.name === 'AbortError'
        ) {
          return;
        }
      }
    }
    await copyShareLink();
  }

  const youtubeVideoId = getYouTubeVideoId(song.youtube_url);
  const safeYouTubeUrl = getSafeYouTubeUrl(song.youtube_url);

  return (
    <main className="wv-song-page min-h-screen bg-[#FAF6EE] text-[#2E1537]">
      {/* Masthead */}
      <header className="wv-header wv-glass wv-no-print sticky top-0 z-30">
        <div className="mx-auto flex max-w-5xl items-center justify-between gap-4 px-5 py-3.5 sm:px-8">
          {onBack ? (
            <button
              type="button"
              onClick={onBack}
              className={`flex min-h-[44px] items-center gap-2 text-sm font-medium hover:text-[#6B2D4F] ${focusClass}`}
            >
              <span aria-hidden="true">←</span>
              <span>{isTelugu ? 'తిరిగి వెళ్లండి' : 'Back to Songs'}</span>
            </button>
          ) : (
            <Link
              href={`/songs?language=${song.language}`}
              className={`flex min-h-[44px] items-center gap-2 text-sm font-medium hover:text-[#6B2D4F] ${focusClass}`}
            >
              <span aria-hidden="true">←</span>
              <span>{isTelugu ? 'తిరిగి వెళ్లండి' : 'Back to Songs'}</span>
            </Link>
          )}

          <Link
            href="/"
            className={`shrink-0 text-right font-serif text-xl font-bold tracking-tight ${focusClass}`}
          >
            WorshipVerse
            <span className="mt-0.5 block font-sans text-[9px] font-medium tracking-[0.28em] text-[#8A6524] uppercase">
              Sharon A.G. Church
            </span>
          </Link>
        </div>
      </header>

      <section className="mx-auto flex min-h-[calc(100svh-73px)] max-w-5xl flex-col px-5 py-10 sm:px-8 sm:py-14">
        {/* Hymn heading */}
        <div className="text-center">
          <p className={labelClass}>
            {isTelugu ? 'తెలుగు ఆరాధన పాట' : 'WorshipVerse • Worship Song'}
          </p>

          <h1 className="mx-auto mt-4 max-w-3xl font-serif text-4xl leading-tight font-bold tracking-tight break-words sm:text-5xl">
            {song.title}
          </h1>

          <div
            aria-hidden="true"
            className="mx-auto mt-6 h-px w-14 bg-[#A87F35]"
          />

          <p className="mt-5 text-xs font-medium tracking-[0.18em] text-[#5C4A63] uppercase">
            {song.artist || 'WorshipVerse'}
            {'  ·  '}
            {isTelugu ? 'తెలుగు' : 'English'}
          </p>

          {(song.category?.trim() || song.musical_key?.trim()) && (
            <p className="mt-2 text-[11px] font-semibold tracking-[0.22em] text-[#A87F35] uppercase">
              {[
                song.category?.trim(),
                song.musical_key?.trim()
                  ? `Key ${transposeKeyLabel(song.musical_key, transpose)}`
                  : null,
              ]
                .filter(Boolean)
                .join('  ·  ')}
            </p>
          )}

          <div className="wv-no-print mt-5 flex flex-wrap items-center justify-center gap-3">
            <FavouriteButton
              songId={song.id}
              song={{
                id: song.id,
                title: song.title,
                artist: song.artist,
                language: song.language,
              }}
            />
            <AddToPlaylistButton
              song={{
                id: song.id,
                title: song.title,
                artist: song.artist,
                language: song.language,
              }}
            />
            <button
              type="button"
              onClick={handleShare}
              className={`wv-press inline-flex min-h-[44px] items-center rounded-full border border-[#2E1537] bg-[#FFFDF8] px-5 py-2.5 text-sm font-semibold shadow-sm hover:bg-[#F3ECDD] ${focusClass}`}
            >
              {linkCopied
                ? isTelugu
                  ? 'లింక్ కాపీ అయింది'
                  : 'Link copied'
                : isTelugu
                  ? 'పంచుకోండి'
                  : 'Share'}
            </button>
            <a
              href={`https://wa.me/?text=${encodeURIComponent(`${song.title} — WorshipVerse\n${shareUrl}`)}`}
              target="_blank"
              rel="noopener noreferrer"
              className={`wv-press inline-flex min-h-[44px] items-center rounded-full border border-[#C9B995] bg-[#FFFDF8] px-5 py-2.5 text-sm font-semibold shadow-sm hover:bg-[#F3ECDD] ${focusClass}`}
            >
              {isTelugu ? 'WhatsApp లో పంచుకోండి' : 'Share on WhatsApp'}
            </a>
          </div>
        </div>

        {/* Lyrics */}
        <div className="mx-auto mt-12 w-full max-w-3xl">
          <div className="flex items-center justify-between gap-3 border-b-2 border-[#2E1537] pb-4">
            <h2 className={labelClass}>
              {isTelugu ? 'పాట సాహిత్యం' : 'Song Lyrics'}
            </h2>

            {/* Lyrics Font Controls */}
            <div ref={fontControlsRef} className="wv-no-print relative">
              <button
                type="button"
                onClick={() => setFontControlsOpen((open) => !open)}
                aria-label="Lyrics text settings"
                aria-expanded={fontControlsOpen}
                className={`wv-press flex h-11 w-11 items-center justify-center rounded-full border border-[#C9B995] bg-[#FFFDF8] font-serif text-sm font-bold shadow-sm hover:bg-[#F3ECDD] ${focusClass}`}
              >
                Aa
              </button>

              {fontControlsOpen && (
                <div className="wv-animate-in absolute top-12 right-0 z-40 flex items-center gap-1 rounded-2xl border border-[#DDD2BE] bg-[#FFFDF8] p-2 shadow-xl sm:gap-2 sm:p-3">
                  <button
                    type="button"
                    onClick={decreaseFontSize}
                    disabled={fontSize <= MIN_FONT_SIZE}
                    aria-label="Decrease lyrics font size"
                    className={`flex h-11 w-11 items-center justify-center border border-[#DDD2BE] font-serif text-base font-bold hover:bg-[#F3ECDD] disabled:cursor-not-allowed disabled:opacity-30 ${focusClass}`}
                  >
                    A−
                  </button>

                  <span className="min-w-9 text-center text-xs font-semibold text-[#8A7A68] tabular-nums">
                    {fontSize}px
                  </span>

                  <button
                    type="button"
                    onClick={increaseFontSize}
                    disabled={fontSize >= MAX_FONT_SIZE}
                    aria-label="Increase lyrics font size"
                    className={`flex h-11 w-11 items-center justify-center border border-[#DDD2BE] font-serif text-base font-bold hover:bg-[#F3ECDD] disabled:cursor-not-allowed disabled:opacity-30 ${focusClass}`}
                  >
                    A+
                  </button>

                  <button
                    type="button"
                    onClick={resetFontSize}
                    aria-label="Reset lyrics font size"
                    title="Reset font size"
                    className={`min-h-[44px] px-2 text-xs font-semibold text-[#6B2D4F] hover:underline hover:underline-offset-4 ${focusClass}`}
                  >
                    Reset
                  </button>

                  <button
                    type="button"
                    onClick={() => setLyricsBold((current) => !current)}
                    aria-pressed={lyricsBold}
                    aria-label="Toggle bold lyrics"
                    title="Bold lyrics"
                    className={`flex h-11 w-11 items-center justify-center border font-serif text-base font-bold hover:bg-[#F3ECDD] ${lyricsBold ? 'border-[#2E1537] bg-[#F3ECDD]' : 'border-[#DDD2BE]'} ${focusClass}`}
                  >
                    B
                  </button>

                  <button
                    type="button"
                    onClick={() => setFontControlsOpen(false)}
                    aria-label="Close font settings"
                    className={`flex h-11 w-11 items-center justify-center text-[#8A7A68] hover:bg-[#F3ECDD] hover:text-[#2E1537] ${focusClass}`}
                  >
                    <X aria-hidden="true" size={24} strokeWidth={1.5} />
                  </button>
                </div>
              )}
            </div>
          </div>

          {isTelugu && (
            <div className="mt-6 flex justify-center gap-8 border-b border-[#DDD2BE]">
              <button
                type="button"
                onClick={() => setLyricsView('te')}
                aria-pressed={lyricsView === 'te'}
                className={`-mb-px min-h-[44px] border-b-2 px-1 pb-2.5 text-base ${focusClass} ${
                  lyricsView === 'te'
                    ? 'border-[#A87F35] font-bold text-[#2E1537]'
                    : 'border-transparent text-[#8A7A68] hover:text-[#2E1537]'
                }`}
              >
                తెలుగు
              </button>

              <button
                type="button"
                onClick={() => setLyricsView('en')}
                aria-pressed={lyricsView === 'en'}
                className={`-mb-px min-h-[44px] border-b-2 px-1 pb-2.5 text-base ${focusClass} ${
                  lyricsView === 'en'
                    ? 'border-[#A87F35] font-bold text-[#2E1537]'
                    : 'border-transparent text-[#8A7A68] hover:text-[#2E1537]'
                }`}
              >
                English
              </button>
            </div>
          )}

          {/* Auto-scroll + print toolbar */}
          <div className="wv-no-print mt-5 flex flex-wrap items-center justify-center gap-2">
            <button
              type="button"
              onClick={() => setAutoScrolling((current) => !current)}
              aria-pressed={autoScrolling}
              className={`wv-press inline-flex min-h-[44px] items-center rounded-full border px-5 py-2.5 text-sm font-semibold shadow-sm ${autoScrolling ? 'border-[#2E1537] bg-[#2E1537] text-[#FAF6EE]' : 'border-[#C9B995] bg-[#FFFDF8] hover:bg-[#F3ECDD]'} ${focusClass}`}
            >
              {autoScrolling ? (
                <Pause aria-hidden="true" size={24} strokeWidth={1.5} />
              ) : (
                <Play aria-hidden="true" size={24} strokeWidth={1.5} />
              )}
              {autoScrolling
                ? isTelugu
                  ? 'ఆపండి'
                  : 'Stop scroll'
                : 'Auto-scroll'}
            </button>
            <span className="inline-flex items-center gap-1 rounded-full border border-[#C9B995] bg-[#FFFDF8] px-2 py-1 shadow-sm">
              <button
                type="button"
                aria-label="Slower auto-scroll"
                disabled={scrollSpeed <= 1}
                onClick={() => setScrollSpeed((v) => Math.max(1, v - 1))}
                className="flex h-11 w-11 items-center justify-center font-bold disabled:opacity-30"
              >
                −
              </button>
              <span className="min-w-14 text-center text-xs font-semibold text-[#8A7A68]">
                {isTelugu ? 'వేగం' : 'Speed'} {scrollSpeed}
              </span>
              <button
                type="button"
                aria-label="Faster auto-scroll"
                disabled={scrollSpeed >= 5}
                onClick={() => setScrollSpeed((v) => Math.min(5, v + 1))}
                className="flex h-11 w-11 items-center justify-center font-bold disabled:opacity-30"
              >
                +
              </button>
            </span>
            <button
              type="button"
              onClick={() => window.print()}
              className={`wv-press inline-flex min-h-[44px] items-center rounded-full border border-[#C9B995] bg-[#FFFDF8] px-5 py-2.5 text-sm font-semibold shadow-sm hover:bg-[#F3ECDD] ${focusClass}`}
            >
              {isTelugu ? 'Print / PDF' : 'Print / PDF'}
            </button>
          </div>

          <div className="wv-lyrics-card wv-animate-in mt-6 rounded-3xl border border-[#E7DCC8] bg-[#FFFDF8] px-4 py-8 sm:px-8 sm:py-10">
            {isTelugu ? (
              lyricsView === 'te' ? (
                <p
                  style={lyricsStyle}
                  className="font-serif break-words whitespace-pre-wrap text-[#2E1537]"
                >
                  {song.lyrics || 'సాహిత్యం అందుబాటులో లేదు.'}
                </p>
              ) : (
                <p
                  style={lyricsStyle}
                  className="font-serif break-words whitespace-pre-wrap text-[#2E1537]"
                >
                  {transliteration ||
                    'English lyrics are not available yet.'}
                </p>
              )
            ) : (
              <p
                style={lyricsStyle}
                className="font-serif break-words whitespace-pre-wrap text-[#2E1537]"
              >
                {song.lyrics || 'Lyrics are not available yet.'}
              </p>
            )}
          </div>
        </div>

        {youtubeVideoId && !offline && (
          <div className="wv-no-print mx-auto mt-10 flex w-full max-w-3xl justify-center">
            <button
              type="button"
              onClick={() => { setPlayerLoaded(true); playerRef.current?.scrollIntoView({ behavior: 'smooth', block: 'center' }); }}
              className={`wv-press inline-flex min-h-[44px] items-center gap-2 rounded-full border border-[#9B2C2C] bg-[#9B2C2C] px-6 py-2.5 text-sm font-bold text-white shadow-sm hover:bg-[#7E2323] ${focusClass}`}
            >
              <Play aria-hidden="true" size={24} strokeWidth={1.5} /> {isTelugu ? 'పాట వినండి' : 'Play Song'}
            </button>
          </div>
        )}
        {/* In-app audio/video player — after lyrics, tap to play */}
        {youtubeVideoId && !offline && (
          <section ref={playerRef} className="wv-no-print mx-auto mt-6 w-full max-w-3xl scroll-mt-24">
            <div className="flex items-center justify-between gap-3">
              <h2 className={labelClass}>
                {isTelugu ? 'పాట వినండి' : 'Play Audio / Video'}
              </h2>
              <span className="text-[11px] font-semibold tracking-[0.18em] text-[#8A7A68] uppercase">YouTube</span>
            </div>
            <div className="mt-4 aspect-video w-full overflow-hidden rounded-2xl border border-[#DDD2BE] bg-black shadow-lg">
              {playerLoaded ? (
                <iframe
                  key={youtubeVideoId}
                  src={`https://www.youtube-nocookie.com/embed/${youtubeVideoId}?rel=0&autoplay=1&playsinline=1`}
                  title={`YouTube video for ${song.title}`}
                  className="h-full w-full border-0"
                  allow="accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture; web-share"
                  referrerPolicy="strict-origin-when-cross-origin"
                  allowFullScreen
                />
              ) : (
                <button
                  type="button"
                  onClick={() => setPlayerLoaded(true)}
                  aria-label={isTelugu ? 'పాట play చేయండి' : 'Play this song'}
                  className="group relative block h-full w-full"
                >
                  {/* eslint-disable-next-line @next/next/no-img-element */}
                  <img
                    src={`https://i.ytimg.com/vi/${youtubeVideoId}/hqdefault.jpg`}
                    alt=""
                    className="h-full w-full object-cover opacity-90"
                    loading="lazy"
                  />
                  <span className="absolute inset-0 flex flex-col items-center justify-center gap-3 bg-black/35 text-white">
                    <span className="flex h-16 w-16 items-center justify-center rounded-full bg-[#9B2C2C] transition group-hover:scale-105"><Play aria-hidden="true" size={24} strokeWidth={1.5} /></span>
                    <span className="px-4 text-center text-sm font-semibold drop-shadow">
                      {isTelugu ? 'App లోనే పాట వినడానికి tap చేయండి' : 'Tap to listen in the app'}
                    </span>
                  </span>
                </button>
              )}
            </div>
            {safeYouTubeUrl && (
              <p className="mt-3 text-sm text-[#5C4A63]">
                {isTelugu ? 'ఇక్కడ play కాకపోతే, ' : 'If it cannot play here, '}
                <a href={safeYouTubeUrl} target="_blank" rel="noopener noreferrer" className={`font-semibold text-[#6B2D4F] underline underline-offset-4 hover:text-[#2E1537] ${focusClass}`}>
                  {isTelugu ? 'YouTube లో వినండి' : 'watch it on YouTube'}
                </a>.
              </p>
            )}
          </section>
        )}
        {!youtubeVideoId && safeYouTubeUrl && !offline && (
          <div className="wv-no-print mx-auto mt-10 w-full max-w-3xl border border-[#DDD2BE] bg-[#FFFDF8] px-6 py-8 text-center">
            <p className="font-serif text-lg text-[#5C4A63] italic">
              {isTelugu ? 'ఈ పాటను YouTube లో వినండి' : 'Listen to this song on YouTube'}
            </p>
            <a href={safeYouTubeUrl} target="_blank" rel="noopener noreferrer" className={`mt-5 inline-flex min-h-[44px] items-center justify-center border border-[#2E1537] px-6 py-3 text-sm font-semibold hover:bg-[#F3ECDD] ${focusClass}`}>
              <Play aria-hidden="true" size={24} strokeWidth={1.5} /> Watch on YouTube
            </a>
          </div>
        )}
        {offline && song.youtube_url && (
          <p className="wv-no-print mx-auto mt-10 w-full max-w-3xl rounded-2xl border border-[#DDD2BE] bg-[#F3ECDD] px-5 py-4 text-center text-sm leading-6 text-[#5C4A63]">
            Internet unte audio vastundi. Lyrics offline lo kuda unnayi.
          </p>
        )}

        {/* Chords */}
        {song.chords?.trim() && (
          <section className="mx-auto mt-2 w-full max-w-3xl pb-10">
            <div className="flex flex-wrap items-center justify-between gap-3">
              <h2 className={labelClass}>
                Chords
                {transpose !== 0
                  ? ` · ${transpose > 0 ? '+' : ''}${transpose}`
                  : ''}
              </h2>
              <span className="wv-no-print inline-flex items-center gap-1 rounded-full border border-[#C9B995] bg-[#FFFDF8] px-2 py-1 shadow-sm">
                <button
                  type="button"
                  aria-label="Transpose down one semitone"
                  onClick={() => setTranspose((v) => Math.max(-11, v - 1))}
                  className="flex h-11 w-11 items-center justify-center font-bold"
                >
                  −
                </button>
                <button
                  type="button"
                  onClick={() => setTranspose(0)}
                  className="min-w-16 px-1 text-center text-xs font-semibold text-[#8A7A68]"
                >
                  {transpose === 0
                    ? 'Transpose'
                    : `${transpose > 0 ? '+' : ''}${transpose} · Reset`}
                </button>
                <button
                  type="button"
                  aria-label="Transpose up one semitone"
                  onClick={() => setTranspose((v) => Math.min(11, v + 1))}
                  className="flex h-11 w-11 items-center justify-center font-bold"
                >
                  +
                </button>
              </span>
            </div>
            <pre className="mt-4 overflow-x-auto rounded-2xl border border-[#DDD2BE] bg-[#FFFDF8] px-5 py-5 shadow-sm font-mono text-sm leading-6 whitespace-pre-wrap text-[#2E1537]">
              {transposeChordsText(song.chords.trim(), transpose)}
            </pre>
          </section>
        )}

        {/* More songs */}
        {relatedSongs.length > 0 && (
          <section className="wv-no-print mx-auto mt-12 w-full max-w-3xl">
            <h2 className={labelClass}>
              {isTelugu ? 'ఇంకా పాటలు' : 'More songs'}
            </h2>
            <ol className="mt-3 border-t border-[#DDD2BE]">
              {relatedSongs.map((item, index) => (
                <li
                  key={item.id}
                  className="flex items-center gap-4 border-b border-[#E7DCC8] py-3.5"
                >
                  <span className="w-8 shrink-0 text-right font-serif text-sm text-[#A87F35] italic tabular-nums">
                    {String(index + 1).padStart(2, '0')}
                  </span>
                  {onOpenSong ? (
                    <button
                      type="button"
                      onClick={() => onOpenSong(item.id)}
                      className="group min-w-0 flex-1 text-left"
                    >
                      <span className="block font-serif text-lg leading-snug font-bold break-words group-hover:text-[#6B2D4F] group-hover:underline group-hover:underline-offset-4">
                        {item.title}
                      </span>
                      <span className="mt-0.5 block truncate text-xs tracking-[0.08em] text-[#8A7A68] uppercase">
                        {item.artist || 'WorshipVerse'}
                        {item.category?.trim()
                          ? `  ·  ${item.category.trim()}`
                          : ''}
                      </span>
                    </button>
                  ) : (
                  <Link href={`/songs/${item.id}`} className="group min-w-0 flex-1">
                    <span className="block font-serif text-lg leading-snug font-bold break-words group-hover:text-[#6B2D4F] group-hover:underline group-hover:underline-offset-4">
                      {item.title}
                    </span>
                    <span className="mt-0.5 block truncate text-xs tracking-[0.08em] text-[#8A7A68] uppercase">
                      {item.artist || 'WorshipVerse'}
                      {item.category?.trim()
                        ? `  ·  ${item.category.trim()}`
                        : ''}
                    </span>
                  </Link>
                  )}
                </li>
              ))}
            </ol>
          </section>
        )}

        {/* Footer */}
        <footer className="wv-no-print mt-auto pt-14 text-center">
          <div className="border-t border-[#DDD2BE] pt-8">
            <p className="font-serif text-lg font-bold">WorshipVerse</p>
            <p className="mt-1 font-serif text-sm text-[#5C4A63] italic">
              Every song, a prayer. Every lyric, an offering.
            </p>
          </div>
        </footer>
      </section>
    </main>
  );
}
