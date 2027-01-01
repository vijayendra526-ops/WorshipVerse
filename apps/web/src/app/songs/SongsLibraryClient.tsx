
'use client';

import Link from 'next/link';
import { useEffect, useMemo, useRef, useState } from 'react';

import { createClient } from '@/lib/supabase/client';
import {
  getAllOfflineSongs,
  type OfflineSong,
} from '@/lib/offline/song-storage';
import {
  toTeluguSearchQuery,
  toRomanSearchQuery,
} from '@/lib/indic-transliteration';

import VerseOfDay from '@/components/VerseOfDay';
import {
  clearRecentlyViewed,
  readRecentlyViewed,
  type RecentlyViewedSong,
} from '@/lib/recently-viewed';

import VoiceSearchForm from './VoiceSearchForm';
import {
  findLyricsMatch,
  fuzzyTitleMatches,
  type LyricsMatch,
} from '@/lib/lyrics-search';
import { Check, ChevronDown, ChevronUp, Search, X } from 'lucide-react';
import ThemeToggle from '@/components/ThemeToggle';
import FavouriteButton from './FavouriteButton';

type Props = {
  language: 'te' | 'en';
  search: string;
};

function normalizeSearchText(value: string) {
  return value
    .normalize('NFC')
    .toLowerCase()
    .replace(
      /\b(christmas|kristmas|krismas|krisamas|khrismas|khristmas)\b/g,
      'christmas'
    )
    .replace(/[^\p{L}\p{N}\s]/gu, ' ')
    .replace(/\s+/g, ' ')
    .trim();
}

function normalizeRomanText(value: string) {
  return normalizeSearchText(value);
}

// First letter of a title, for alphabet browsing. Uses the first
// code point so Telugu titles group under their base letter.
function firstLetter(title: string) {
  const trimmed = title.trim().normalize('NFC');
  if (!trimmed) return '';
  return [...trimmed][0].toUpperCase();
}

// Monogram for song-card icon blocks: first letter (or digit) of the
// title, skipping leading spaces, quotes and brackets. Telugu titles
// show their Telugu letter; falls back to a music note.
function monogramLetter(title: string) {
  const cleaned = title
    .normalize('NFC')
    .replace(/^[\s"'“”‘’«»()[\]{}<>|/\\\-–—:;,.!?]+/u, '');
  const match = cleaned.match(/[\p{L}\p{N}]/u);
  return match ? match[0].toUpperCase() : '♪';
}

// Roman (transliterated) title for display, e.g. చుక్క పుట్టింది ->
// "Chukka Puttindi". Empty for titles already in Roman script.
function romanTitle(title: string) {
  if (!/[\u0C00-\u0C7F]/.test(title)) return '';
  return toRomanSearchQuery(title)
    .split(/\s+/)
    .filter(Boolean)
    .map((word) => word.charAt(0).toUpperCase() + word.slice(1))
    .join(' ');
}

// Generic artist values carry no information; the Roman title is
// shown in their place in the song index.
function isGenericArtist(artist?: string | null) {
  const value = artist?.trim() ?? '';
  return !value || /^(worship\s?verse|sharon a\.?g\.? church)$/i.test(value);
}

function isNewSong(createdAt?: string | null) {
  if (!createdAt) return false;
  const created = new Date(createdAt).getTime();
  if (!Number.isFinite(created)) return false;
  const ageMs = Date.now() - created;
  return ageMs >= 0 && ageMs <= 30 * 24 * 60 * 60 * 1000;
}

type SortMode = 'az' | 'latest' | 'oldest';

// Songs shown at first, and added each time the reader scrolls
// near the end of the list.
const PAGE_SIZE = 10;

// Chrome's install prompt event (not in the standard DOM types).
type BeforeInstallPromptEvent = Event & {
  prompt: () => Promise<void>;
  userChoice: Promise<{ outcome: 'accepted' | 'dismissed' }>;
};

function songTime(createdAt?: string | null) {
  if (!createdAt) return null;
  const time = new Date(createdAt).getTime();
  return Number.isFinite(time) ? time : null;
}

// Lightweight list row: no lyrics/transliteration/chords text.
// Full text loads only on the song page or via offline Download.
type LibrarySong = {
  id: string;
  title: string;
  artist: string | null;
  language: 'te' | 'en';
  created_at: string;
  category?: string | null;
  has_chords: boolean;
  is_christmas: boolean;
  view_count?: number | null;
};

function titleMentionsChristmas(title: string) {
  const haystack = [
    normalizeSearchText(title),
    normalizeSearchText(toRomanSearchQuery(title)),
  ].join(' ');
  return haystack.includes('christmas') || haystack.includes('క్రిస్మస్');
}

function isChristmasSong(song: LibrarySong) {
  return song.is_christmas || titleMentionsChristmas(song.title);
}

function toLibrarySong(song: OfflineSong): LibrarySong {
  const lyricsHaystack = normalizeSearchText(
    `${song.lyrics ?? ''} ${song.lyrics_transliteration ?? ''}`
  );
  return {
    id: song.id,
    title: song.title,
    artist: song.artist,
    language: song.language,
    created_at: song.created_at,
    category: song.category ?? null,
    view_count: 0,
    has_chords: Boolean(song.chords?.trim()),
    is_christmas:
      lyricsHaystack.includes('christmas') ||
      lyricsHaystack.includes('క్రిస్మస్'),
  };
}

export default function SongsLibraryClient({
  language,
  search,
}: Props) {
  const [songs, setSongs] = useState<LibrarySong[]>([]);
  const [loading, setLoading] = useState(true);
  const [error, setError] = useState('');
  const [online, setOnline] = useState(true);
  const [manualSearch, setManualSearch] = useState(search);
  const [selectedLetter, setSelectedLetter] = useState('');
  const [sortMode, setSortMode] = useState<SortMode>('latest');
  const [christmasOnly, setChristmasOnly] = useState(false);
  const [selectedCategory, setSelectedCategory] = useState('');
  const [selectedArtist, setSelectedArtist] = useState('');
  const [chordsOnly, setChordsOnly] = useState(false);
  const [installPrompt, setInstallPrompt] =
    useState<BeforeInstallPromptEvent | null>(null);
  const [recentlyViewed, setRecentlyViewed] = useState<
    RecentlyViewedSong[]
  >([]);
  const [userEmail, setUserEmail] = useState('');
  const [signingOut, setSigningOut] = useState(false);
  const [moreOpen, setMoreOpen] = useState(false);
  const moreRef = useRef<HTMLDivElement>(null);
  const [suggestOpen, setSuggestOpen] = useState(false);
  const [visibleCount, setVisibleCount] = useState(PAGE_SIZE);
  const [reloadKey, setReloadKey] = useState(0);
  // Full downloaded songs (with lyrics) for lyrics-line search.
  const [offlineFullSongs, setOfflineFullSongs] = useState<OfflineSong[]>([]);
  // Lyrics matches fetched online (before download finishes).
  const [onlineLyricsMatches, setOnlineLyricsMatches] = useState<
    Map<string, LyricsMatch>
  >(new Map());
  const loadMoreRef = useRef<HTMLDivElement>(null);
  const songListRef = useRef<HTMLDivElement>(null);
  // Set when a category/artist card is tapped; the effect below
  // scrolls only after the re-render settles (trending/artist rows
  // unmount on filter, which used to make the scroll land wrong).
  const pendingListScrollRef = useRef(false);
  const searchRef = useRef<HTMLDivElement>(null);

  const isTelugu = language === 'te';

  // "More" dropdown closes on outside click and Escape.
  useEffect(() => {
    if (!moreOpen) return;

    function handlePointerDown(event: MouseEvent) {
      if (
        moreRef.current &&
        !moreRef.current.contains(event.target as Node)
      ) {
        setMoreOpen(false);
      }
    }

    function handleKeyDown(event: KeyboardEvent) {
      if (event.key === 'Escape') setMoreOpen(false);
    }

    document.addEventListener('mousedown', handlePointerDown);
    document.addEventListener('keydown', handleKeyDown);
    return () => {
      document.removeEventListener('mousedown', handlePointerDown);
      document.removeEventListener('keydown', handleKeyDown);
    };
  }, [moreOpen]);

  // Search suggestions close on outside click and Escape.
  useEffect(() => {
    if (!suggestOpen) return;

    function handlePointerDown(event: MouseEvent) {
      if (
        searchRef.current &&
        !searchRef.current.contains(event.target as Node)
      ) {
        setSuggestOpen(false);
      }
    }

    function handleKeyDown(event: KeyboardEvent) {
      if (event.key === 'Escape') setSuggestOpen(false);
    }

    document.addEventListener('mousedown', handlePointerDown);
    document.addEventListener('keydown', handleKeyDown);
    return () => {
      document.removeEventListener('mousedown', handlePointerDown);
      document.removeEventListener('keydown', handleKeyDown);
    };
  }, [suggestOpen]);

  // PWA install: keep Chrome's prompt so the More menu can offer
  // "Install App" only when the browser says the app is installable.
  useEffect(() => {
    function handleBeforeInstallPrompt(event: Event) {
      event.preventDefault();
      setInstallPrompt(event as BeforeInstallPromptEvent);
    }
    function handleAppInstalled() {
      setInstallPrompt(null);
    }
    window.addEventListener('beforeinstallprompt', handleBeforeInstallPrompt);
    window.addEventListener('appinstalled', handleAppInstalled);
    return () => {
      window.removeEventListener(
        'beforeinstallprompt',
        handleBeforeInstallPrompt
      );
      window.removeEventListener('appinstalled', handleAppInstalled);
    };
  }, []);

  async function handleInstallApp() {
    if (!installPrompt) return;
    const promptEvent = installPrompt;
    setInstallPrompt(null);
    setMoreOpen(false);
    await promptEvent.prompt();
    await promptEvent.userChoice;
  }

  // Track sign-in state so the menu can show My Account / Sign Out
  // instead of Sign In once the user is signed in.
  useEffect(() => {
    const supabase = createClient();
    let active = true;

    supabase.auth.getUser().then(({ data }) => {
      if (active) {
        setUserEmail(data.user?.email ?? '');
      }
    });

    const { data: listener } = supabase.auth.onAuthStateChange(
      (_event, session) => {
        if (active) {
          setUserEmail(session?.user?.email ?? '');
        }
      }
    );

    return () => {
      active = false;
      listener.subscription.unsubscribe();
    };
  }, []);

  async function handleSignOut() {
    if (signingOut) return;
    setSigningOut(true);

    const supabase = createClient();
    const { error } = await supabase.auth.signOut();

    if (error) {
      alert(error.message);
      setSigningOut(false);
      return;
    }

    window.location.href = '/';
  }

  // Bottom-nav Search lands here with ?focus=search.
  useEffect(() => {
    if (new URLSearchParams(window.location.search).get('focus') === 'search') {
      document.getElementById('manual-song-search')?.focus();
    }
  }, []);

  // Keep search synchronized with URL updates.
  useEffect(() => {
    setManualSearch(search);
  }, [search]);

  // Clear the letter filter when the language changes.
  useEffect(() => {
    setSelectedLetter('');
    setChristmasOnly(false);
    setSelectedCategory('');
    setSelectedArtist('');
    setChordsOnly(false);
  }, [language]);

  // Device-local recently viewed songs for this language.
  useEffect(() => {
    setRecentlyViewed(
      readRecentlyViewed().filter((item) => item.language === language)
    );
  }, [language]);

  // Prepare original and Telugu-converted search terms.
  const searchCandidates = useMemo(() => {
    const original = manualSearch.trim();

    if (!original) return [];

    const converted =
      language === 'te'
        ? toTeluguSearchQuery(original)
        : original;

    return [...new Set([original, converted])]
      .map(normalizeSearchText)
      .filter(Boolean);
  }, [manualSearch, language]);

  // Lyrics-line matches (pallavi search) over downloaded songs,
  // merged with online matches. Snippet shown in results.
  const lyricsMatches = useMemo(() => {
    const matches = new Map<string, LyricsMatch>(onlineLyricsMatches);
    if (searchCandidates.length === 0) return matches;
    for (const song of offlineFullSongs) {
      const match = findLyricsMatch(song, searchCandidates);
      if (!match) continue;
      const existing = matches.get(song.id);
      if (!existing || match.score > existing.score) {
        matches.set(song.id, match);
      }
    }
    return matches;
  }, [offlineFullSongs, onlineLyricsMatches, searchCandidates]);

  // Search titles (incl. fuzzy spelling), then lyrics lines.
  const searchFilteredSongs = useMemo(() => {
    if (searchCandidates.length === 0) {
      return songs;
    }

    const normalizedCandidates = searchCandidates.map(
      normalizeRomanText
    );

    return songs
      .map((song) => {
        const title = normalizeSearchText(song.title);

        const romanTitle = normalizeRomanText(
          toRomanSearchQuery(song.title)
        );

        const exactMatch = normalizedCandidates.some(
          (candidate) =>
            title === candidate || romanTitle === candidate
        );

        const partialMatch = normalizedCandidates.some(
          (candidate) =>
            title.includes(candidate) ||
            romanTitle.includes(candidate)
        );

        const fuzzyMatch =
          !exactMatch &&
          !partialMatch &&
          fuzzyTitleMatches(song.title, romanTitle, normalizedCandidates);

        const lyricsMatch = lyricsMatches.get(song.id);

        return {
          song,
          score: exactMatch
            ? 100
            : partialMatch
              ? 80
              : fuzzyMatch
                ? 60
                : lyricsMatch
                  ? lyricsMatch.score
                  : 0,
        };
      })
      .filter((item) => item.score > 0)
      .sort((a, b) => b.score - a.score)
      .map((item) => item.song);
  }, [songs, searchCandidates, lyricsMatches]);

  // Distinct first letters present in the loaded titles.
  const letters = useMemo(() => {
    const distinct = new Set<string>();
    for (const song of songs) {
      const letter = firstLetter(song.title);
      if (letter) distinct.add(letter);
    }
    return [...distinct].sort((a, b) =>
      a.localeCompare(b, isTelugu ? 'te' : 'en')
    );
  }, [songs, isTelugu]);

  const hasChristmasSongs = useMemo(
    () => songs.some(isChristmasSong),
    [songs]
  );

  // Distinct categories present in the loaded songs (admin-set).
  const categories = useMemo(() => {
    const distinct = new Set<string>();
    for (const song of songs) {
      const category = song.category?.trim();
      if (category) distinct.add(category);
    }
    return [...distinct].sort((a, b) => a.localeCompare(b, 'en'));
  }, [songs]);

  const hasChordsSongs = useMemo(
    () => songs.some((song) => song.has_chords),
    [songs]
  );

  // Trending: real view counts once the view_count migration has
  // run; until then (all zero/absent) honestly newest additions.
  const hasViewCounts = useMemo(
    () => songs.some((song) => (song.view_count ?? 0) > 0),
    [songs]
  );
  const trendingSongs = useMemo(() => {
    if (hasViewCounts) {
      return [...songs]
        .sort((a, b) => (b.view_count ?? 0) - (a.view_count ?? 0))
        .slice(0, 12);
    }
    const recent = songs
      .filter((song) => isNewSong(song.created_at))
      .sort(
        (a, b) =>
          (songTime(b.created_at) ?? 0) - (songTime(a.created_at) ?? 0)
      );
    const pool = recent.length >= 6 ? recent : [...songs].sort(
      (a, b) =>
        (songTime(b.created_at) ?? 0) - (songTime(a.created_at) ?? 0)
    );
    return pool.slice(0, 12);
  }, [songs, hasViewCounts]);

  // Artists with song counts, most songs first. Generic/empty
  // artist values are skipped.
  const artists = useMemo(() => {
    const counts = new Map<string, number>();
    for (const song of songs) {
      const artist = song.artist?.trim();
      if (!artist || isGenericArtist(artist)) continue;
      counts.set(artist, (counts.get(artist) ?? 0) + 1);
    }
    return [...counts.entries()]
      .map(([name, count]) => ({ name, count }))
      .sort((a, b) => b.count - a.count || a.name.localeCompare(b.name))
      .slice(0, 12);
  }, [songs]);

  const filteredSongs = useMemo(() => {
    let result = searchFilteredSongs;
    if (selectedLetter) {
      result = result.filter(
        (song) => firstLetter(song.title) === selectedLetter
      );
    }
    if (christmasOnly) {
      result = result.filter(isChristmasSong);
    }
    if (selectedCategory) {
      result = result.filter(
        (song) => song.category?.trim() === selectedCategory
      );
    }
    if (selectedArtist) {
      result = result.filter(
        (song) => song.artist?.trim() === selectedArtist
      );
    }
    if (chordsOnly) {
      result = result.filter((song) => song.has_chords);
    }
    const sorted = [...result];
    if (sortMode === 'az') {
      sorted.sort((a, b) =>
        a.title.localeCompare(b.title, isTelugu ? 'te' : 'en')
      );
    } else {
      const direction = sortMode === 'latest' ? -1 : 1;
      sorted.sort((a, b) => {
        const timeA = songTime(a.created_at);
        const timeB = songTime(b.created_at);
        if (timeA === null && timeB === null) return 0;
        if (timeA === null) return 1; // undated songs last
        if (timeB === null) return -1;
        return (timeA - timeB) * direction;
      });
    }
    return sorted;
  }, [searchFilteredSongs, selectedLetter, christmasOnly, selectedCategory, selectedArtist, chordsOnly, sortMode, isTelugu]);

  // Any search/filter/sort change starts again from the first page.
  useEffect(() => {
    setVisibleCount(PAGE_SIZE);
  }, [manualSearch, selectedLetter, christmasOnly, selectedCategory, selectedArtist, chordsOnly, sortMode, language]);

  // The untouched default view is the "new songs" (కొత్తవి) view:
  // only the 10 newest songs, and scrolling never loads more there.
  // Search, category, letter and other filters — and the A–Z /
  // oldest sorts — page through all matching songs as before.
  const isDefaultView =
    !manualSearch.trim() &&
    !selectedLetter &&
    !christmasOnly &&
    !selectedCategory &&
    !selectedArtist &&
    !chordsOnly &&
    sortMode === 'latest';
  const newSongsOnly = isDefaultView;

  const visibleSongs = newSongsOnly
    ? filteredSongs.slice(0, PAGE_SIZE)
    : filteredSongs.slice(0, visibleCount);
  const hasMoreSongs = !newSongsOnly && visibleCount < filteredSongs.length;

  // Load the next page as the end of the list scrolls into view.
  // In the new-songs view there is no sentinel, so no endless list.
  useEffect(() => {
    const sentinel = loadMoreRef.current;
    if (!sentinel || !hasMoreSongs) return;
    const observer = new IntersectionObserver(
      (entries) => {
        if (entries.some((entry) => entry.isIntersecting)) {
          setVisibleCount((count) => count + PAGE_SIZE);
        }
      },
      { rootMargin: '600px' }
    );
    observer.observe(sentinel);
    return () => observer.disconnect();
  }, [hasMoreSongs, visibleCount]);

  // After a category/artist tap, bring the filtered list into view
  // once the new layout has painted.
  useEffect(() => {
    if (!pendingListScrollRef.current) return;
    pendingListScrollRef.current = false;
    const frame = requestAnimationFrame(() =>
      songListRef.current?.scrollIntoView({
        behavior: 'smooth',
        block: 'start',
      })
    );
    return () => cancelAnimationFrame(frame);
  }, [selectedCategory, selectedArtist]);

  // Keep the lyrics-search corpus fresh as auto-download runs.
  useEffect(() => {
    let active = true;
    const refresh = () => {
      void getAllOfflineSongs()
        .then((cached) => {
          if (active) {
            setOfflineFullSongs(
              cached.filter((song) => song.language === language)
            );
          }
        })
        .catch(() => undefined);
    };
    window.addEventListener('wv-offline-updated', refresh);
    return () => {
      active = false;
      window.removeEventListener('wv-offline-updated', refresh);
    };
  }, [language]);

  // Online lyrics search (exact lines from Supabase) so pallavi
  // search works even before the offline download has finished.
  // Offline, the downloaded corpus below covers it.
  useEffect(() => {
    const query = manualSearch.trim();
    if (query.length < 3 || !navigator.onLine) {
      setOnlineLyricsMatches(new Map());
      return;
    }
    let active = true;
    const timer = window.setTimeout(() => {
      void (async () => {
        try {
          const supabase = createClient();
          const terms = [
            ...new Set(
              [query, language === 'te' ? toTeluguSearchQuery(query) : query]
                .map((term) => term.replace(/[%_,()]/g, ' ').trim())
                .filter((term) => term.length >= 3)
            ),
          ];
          if (terms.length === 0) return;
          const filters = terms
            .flatMap((term) => [
              `lyrics.ilike.%${term}%`,
              `lyrics_transliteration.ilike.%${term}%`,
            ])
            .join(',');
          const { data } = await supabase
            .from('songs')
            .select('id, title, lyrics, lyrics_transliteration')
            .eq('language', language)
            .eq('status', 'published')
            .or(filters)
            .limit(60);
          if (!active || !data) return;
          const matches = new Map<string, LyricsMatch>();
          for (const row of data) {
            const match = findLyricsMatch(row, terms);
            if (match) matches.set(row.id as string, match);
          }
          setOnlineLyricsMatches(matches);
        } catch {
          // Offline corpus search still applies.
        }
      })();
    }, 350);
    return () => {
      active = false;
      window.clearTimeout(timer);
    };
  }, [manualSearch, language]);

  // Load cached songs first, then refresh from Supabase.
  useEffect(() => {
    let active = true;

    async function loadSongs() {
      if (active) {
        setError('');
        setOnline(navigator.onLine);
      }

      let cachedSongs: OfflineSong[] = [];

      // STEP 1: Load offline songs first.
      try {
        cachedSongs = await getAllOfflineSongs();

        if (active) {
          setOfflineFullSongs(
            cachedSongs.filter((song) => song.language === language)
          );
          setSongs(
            cachedSongs
              .filter((song) => song.language === language)
              .map(toLibrarySong)
          );

          if (cachedSongs.length > 0) {
            setLoading(false);
          }
        }
      } catch {
        if (active && !navigator.onLine) {
          setError(
            'Unable to access offline songs on this device.'
          );
        }
      }

      if (!active) return;

      // STEP 2: Use cached songs when offline.
      if (!navigator.onLine) {
        setOnline(false);
        setLoading(false);

        if (
          !cachedSongs.some(
            (song) => song.language === language
          )
        ) {
          setError(
            'Internet tho okasari open cheyyandi, anni songs automatic ga download avutayi. (Open once with internet — all songs download automatically.)'
          );
        }

        return;
      }

      // STEP 3: Fetch the lightweight song list from Supabase.
      // Lyrics/transliteration/chords text is NOT downloaded here;
      // it loads on the song page and via offline Download. Two
      // extra id-only queries keep the chords and Christmas
      // filters exact without pulling full text for every song.
      try {
        const supabase = createClient();

        type ListRow = Omit<LibrarySong, 'has_chords' | 'is_christmas'>;
        let { data, error: fetchError }: {
          data: ListRow[] | null;
          error: { message: string } | null;
        } = await supabase
          .from('songs')
          .select('id, title, artist, language, created_at, category, view_count')
          .eq('language', language)
          .eq('status', 'published')
          .order('created_at', { ascending: false });

        if (fetchError) {
          // view_count/category may not exist before migrations run.
          ({ data, error: fetchError } = await supabase
            .from('songs')
            .select('id, title, artist, language, created_at, category')
            .eq('language', language)
            .eq('status', 'published')
            .order('created_at', { ascending: false }));
        }

        if (fetchError) {
          ({ data, error: fetchError } = await supabase
            .from('songs')
            .select('id, title, artist, language, created_at')
            .eq('language', language)
            .eq('status', 'published')
            .order('created_at', { ascending: false }));
        }

        if (fetchError) {
          ({ data, error: fetchError } = await supabase
            .from('songs')
            .select('id, title, artist, language, created_at')
            .eq('language', language)
            .order('created_at', { ascending: false }));
        }

        if (fetchError) throw fetchError;

        const rows = data ?? [];

        const [chordsResult, christmasResult] = await Promise.all([
          supabase
            .from('songs')
            .select('id')
            .eq('language', language)
            .eq('status', 'published')
            .not('chords', 'is', null)
            .neq('chords', ''),
          supabase
            .from('songs')
            .select('id')
            .eq('language', language)
            .eq('status', 'published')
            .or(
              'lyrics.ilike.%christmas%,lyrics.ilike.%క్రిస్మస్%,lyrics_transliteration.ilike.%christmas%'
            ),
        ]);

        const chordsIds = new Set(
          (chordsResult.data ?? []).map((row) => row.id as string)
        );
        const christmasIds = new Set(
          (christmasResult.data ?? []).map((row) => row.id as string)
        );

        if (!active) return;

        const latestSongs: LibrarySong[] = rows.map((row) => ({
          ...row,
          category: row.category ?? null,
          has_chords: chordsIds.has(row.id),
          is_christmas: christmasIds.has(row.id),
        }));

        if (active) {
          setSongs(latestSongs);
          setOnline(true);
          setError('');
        }
      } catch (err) {
        if (!active) return;

        console.warn('Unable to refresh songs:', err);

        setOnline(false);

        if (
          !cachedSongs.some(
            (song) => song.language === language
          )
        ) {
          setError(
            err instanceof Error
              ? err.message
              : 'Unable to load songs. Please try again.'
          );
        }
      } finally {
        if (active) {
          setLoading(false);
        }
      }
    }

    setLoading(true);
    void loadSongs();

    const handleOnline = () => {
      if (active) {
        setOnline(true);
        void loadSongs();
      }
    };

    const handleOffline = () => {
      if (active) {
        setOnline(false);
        void loadSongs();
      }
    };

    window.addEventListener('online', handleOnline);
    window.addEventListener('offline', handleOffline);

    return () => {
      active = false;
      window.removeEventListener('online', handleOnline);
      window.removeEventListener('offline', handleOffline);
    };
  }, [language, reloadKey]);

  return (
    <main className="min-h-screen bg-[#FAF6EE] text-[#2E1537]">
      {/* Masthead */}
      <header className="wv-header wv-glass sticky top-0 z-30">
        <div className="mx-auto flex max-w-5xl items-center justify-between gap-4 px-4 py-2 sm:px-8">
          <Link href="/" className="wv-title flex min-h-[44px] flex-col justify-center font-serif tracking-tight">
            WorshipVerse
            <span className="wv-caption block font-sans font-medium whitespace-nowrap tracking-[0.16em] text-[#8A6524] uppercase">
              Sharon A.G. Church
            </span>
          </Link>

          <div className="flex shrink-0 items-start gap-2">
            <ThemeToggle />
          {/* More menu */}
          <div ref={moreRef} className="relative shrink-0">
            <button
              type="button"
              onClick={() => setMoreOpen((current) => !current)}
              aria-haspopup="menu"
              aria-expanded={moreOpen}
              className="wv-press inline-flex min-h-[44px] items-center gap-2 rounded-full border border-[#C9B995] bg-[#FFFDF8] px-4 shadow-sm text-[11px] font-semibold tracking-[0.14em] text-[#2E1537] uppercase hover:border-[#2E1537]"
            >
              More
              {moreOpen ? (
                <ChevronUp aria-hidden="true" size={24} strokeWidth={1.5} className="text-[#A87F35]" />
              ) : (
                <ChevronDown aria-hidden="true" size={24} strokeWidth={1.5} className="text-[#A87F35]" />
              )}
            </button>

            {moreOpen && (
              <nav
                aria-label="More"
                role="menu"
                className="wv-glass wv-animate-in absolute right-0 top-full z-40 mt-2 w-56 max-w-[calc(100vw-2rem)] overflow-hidden rounded-2xl border py-2"
              >
                {[
                  { label: 'Favourites', href: '/favourites' },
                  { label: 'Playlists & Setlist', href: '/playlists' },
                  { label: 'Download App', href: '/download' },
                  userEmail
                    ? { label: 'My Account', href: '/profile' }
                    : { label: 'Sign In', href: '/login' },
                  { label: 'Request a Song', href: '/request' },
                ].map((item) => (
                  <Link
                    key={item.href}
                    href={item.href}
                    role="menuitem"
                    onClick={() => setMoreOpen(false)}
                    className="flex min-h-[44px] items-center px-4 font-serif text-base text-[#2E1537] hover:bg-[#F3ECDD] hover:text-[#6B2D4F]"
                  >
                    {item.label}
                  </Link>
                ))}
                {installPrompt && (
                  <button
                    type="button"
                    role="menuitem"
                    onClick={() => void handleInstallApp()}
                    className="flex min-h-[44px] w-full items-center px-4 text-left font-serif text-base text-[#2E1537] hover:bg-[#F3ECDD] hover:text-[#6B2D4F]"
                  >
                    Install App
                  </button>
                )}
                {userEmail && (
                  <button
                    type="button"
                    role="menuitem"
                    onClick={() => {
                      setMoreOpen(false);
                      void handleSignOut();
                    }}
                    disabled={signingOut}
                    className="flex min-h-[44px] w-full items-center border-t border-[#DDD2BE] px-4 text-left font-serif text-base text-[#2E1537] hover:bg-[#F3ECDD] hover:text-[#6B2D4F] disabled:opacity-60"
                  >
                    {signingOut ? 'Signing Out...' : 'Sign Out'}
                  </button>
                )}
              </nav>
            )}
          </div>
          </div>
        </div>
      </header>

      <section className="mx-auto min-h-[75vh] max-w-5xl px-4 pt-4 pb-8 sm:px-8 sm:pt-8 sm:pb-12">
        {/* Search */}
        <div ref={searchRef} className="relative">
          <label
            htmlFor="manual-song-search"
            className="wv-caption block font-semibold tracking-[0.18em] text-[#6E5518] uppercase"
          >
            {isTelugu ? 'పాట పేరు లేదా సాహిత్యం వెతకండి' : 'Search title or lyrics'}
          </label>

          <div className="relative mt-2 flex items-center gap-2 rounded-2xl border border-[#C9B995] bg-[#FFFDF8] px-4 py-2 transition focus-within:border-[#2E1537]">
            <Search aria-hidden="true" size={24} strokeWidth={1.5} className="shrink-0 text-[#6E5518]" />
            <input
              id="manual-song-search"
              type="search"
              value={manualSearch}
              onChange={(event) => {
                setManualSearch(event.target.value);
                setSuggestOpen(true);
              }}
              onFocus={() => {
                if (manualSearch.trim()) setSuggestOpen(true);
              }}
              placeholder={
                isTelugu ? 'పాట పేరు లేదా పల్లవి లైన్...' : 'Song title or a lyrics line...'
              }
              className="min-w-0 flex-1 bg-transparent py-1.5 font-serif text-lg text-[#2E1537] outline-none placeholder:text-[#6E5A45] [&::-webkit-search-cancel-button]:hidden"
              autoComplete="off"
            />

            {manualSearch && (
              <button
                type="button"
                onClick={() => {
                  setManualSearch('');
                  setSuggestOpen(false);
                }}
                aria-label="Clear search"
                className="flex min-h-[44px] min-w-[44px] shrink-0 items-center justify-center text-[#6B2D4F]"
              >
                <X aria-hidden="true" size={24} strokeWidth={1.5} />
              </button>
            )}

            <VoiceSearchForm
              language={language}
              onTranscript={(transcript) => {
                setManualSearch(transcript);
                setSuggestOpen(true);
              }}
            />
            {/* Instant search suggestions */}
            {suggestOpen &&
              manualSearch.trim() &&
              !loading &&
              songs.length > 0 && (
                <div className="wv-glass wv-animate-in absolute -inset-x-px top-full z-40 mt-2 overflow-hidden rounded-2xl border">
                  <p className="border-b border-[#E7DCC8] px-4 py-2 text-[11px] font-semibold tracking-[0.22em] text-[#A87F35] uppercase">
                    {searchFilteredSongs.length}{' '}
                    {isTelugu ? 'ఫలితాలు' : 'results'}
                  </p>
                  {searchFilteredSongs.length > 0 ? (
                    <ol className="max-h-[50vh] overflow-y-auto">
                      {searchFilteredSongs.slice(0, 8).map((song) => {
                        const roman = romanTitle(song.title);
                        return (
                          <li
                            key={song.id}
                            className="border-b border-[#E7DCC8] last:border-b-0"
                          >
                            <Link
                              href={`/songs/${song.id}`}
                              onClick={() => setSuggestOpen(false)}
                              className="block min-h-[44px] px-4 py-2.5 hover:bg-[#F3ECDD]"
                            >
                              <span className="block font-serif text-base leading-snug font-bold break-words text-[#2E1537]">
                                {song.title}
                              </span>
                              {roman && (
                                <span className="mt-0.5 block truncate text-xs tracking-[0.08em] text-[#A87F35] uppercase">
                                  {roman}
                                </span>
                              )}
                              {lyricsMatches.get(song.id) && (
                                <span className="mt-1 block truncate font-serif text-sm text-[#5C4A63] italic">
                                  “{lyricsMatches.get(song.id)?.snippet}”
                                </span>
                              )}
                            </Link>
                          </li>
                        );
                      })}
                    </ol>
                  ) : (
                    <p className="px-4 py-3 font-serif text-sm text-[#5C4A63] italic">
                      {isTelugu
                        ? 'పాటలు కనుగొనబడలేదు'
                        : 'No songs found'}
                    </p>
                  )}
                </div>
              )}
          </div>

          <p className="mt-2 text-xs leading-5 text-[#8A7A68]">
            {isTelugu
              ? 'పాట పేరు లేదా గుర్తున్న పల్లవి లైన్ టైప్ చేయండి — తెలుగు లేదా English అక్షరాలతో. మైక్రోఫోన్ ద్వారా కూడా వెతకవచ్చు.'
              : 'Type a song title or a lyrics line you remember — or use the microphone.'}
          </p>
        </div>

        {/* Language tabs */}
        <div className="mt-5 flex gap-8 border-b border-[#DDD2BE]">
          <Link
            href="/?language=te"
            aria-current={isTelugu ? 'page' : undefined}
            className={`-mb-px border-b-2 pb-2.5 text-base ${
              isTelugu
                ? 'border-[#A87F35] font-bold text-[#2E1537]'
                : 'border-transparent text-[#8A7A68] hover:text-[#2E1537]'
            }`}
          >
            తెలుగు
          </Link>
          <Link
            href="/?language=en"
            aria-current={!isTelugu ? 'page' : undefined}
            className={`-mb-px border-b-2 pb-2.5 text-base ${
              !isTelugu
                ? 'border-[#A87F35] font-bold text-[#2E1537]'
                : 'border-transparent text-[#8A7A68] hover:text-[#2E1537]'
            }`}
          >
            English
          </Link>
        </div>

        {/* Verse of the Day */}
        <div className="wv-animate-in mt-6">
        <VerseOfDay />
        </div>

        {/* Trending: newest additions (no view counts in schema) */}
        {!loading && isDefaultView && trendingSongs.length > 0 && (
          <section aria-label="Trending songs" className="wv-animate-in mt-10">
            <div className="flex flex-wrap items-baseline justify-between gap-x-4">
              <p className="text-[11px] font-semibold tracking-[0.22em] text-[#A87F35] uppercase">
                {isTelugu ? 'ట్రెండింగ్ పాటలు' : 'Trending songs'}
              </p>
              <p className="font-serif text-sm text-[#8A7A68] italic">
                {hasViewCounts ? (isTelugu ? 'ఎక్కువగా చూసిన పాటలు' : 'Most viewed') : isTelugu ? 'కొత్తగా చేరిన పాటలు' : 'Newest additions'}
              </p>
            </div>
            <ol className="wv-no-scrollbar -mx-4 mt-4 flex snap-x gap-2 overflow-x-auto px-4 pb-1 sm:-mx-8 sm:gap-4 sm:px-8">
              {trendingSongs.map((song, index) => (
                <li
                  key={song.id}
                  className="wv-card w-40 shrink-0 snap-start rounded-2xl border border-[#DDD2BE] bg-[#FFFDF8] p-3 hover:border-[#C9B995] sm:w-52 sm:p-4"
                  style={{ animationDelay: `${Math.min(index, 9) * 40}ms` }}
                >
                  <span
                    aria-hidden="true"
                    className="wv-monogram flex h-9 w-9 items-center justify-center rounded-xl font-serif text-lg font-bold text-[#D4AF37]"
                  >
                    {monogramLetter(song.title)}
                  </span>
                  <Link
                    href={`/songs/${song.id}`}
                    className="group mt-3 block focus-visible:outline-2 focus-visible:outline-offset-4 focus-visible:outline-[#A87F35]"
                  >
                    <span className="line-clamp-2 min-h-[2.6em] font-serif text-[15px] leading-snug font-bold break-words group-hover:text-[#6B2D4F] group-hover:underline group-hover:underline-offset-4 sm:text-base">
                      {song.title}
                    </span>
                    <span className="mt-1 block truncate text-[11px] tracking-[0.06em] text-[#8A7A68] uppercase">
                      {isGenericArtist(song.artist)
                        ? romanTitle(song.title) || 'WorshipVerse'
                        : song.artist}
                    </span>
                    <span className="mt-3 inline-block rounded-full bg-[#A87F35] px-2 py-0.5 text-[9px] font-semibold tracking-[0.14em] text-[#FFFDF8] uppercase">
                      {hasViewCounts && (song.view_count ?? 0) > 0
                        ? `${song.view_count} ${isTelugu ? 'వీక్షణలు' : 'views'}`
                        : 'New'}
                    </span>
                  </Link>
                </li>
              ))}
            </ol>
          </section>
        )}

        {/* Artists */}
        {!loading && isDefaultView && artists.length > 0 && (
          <section aria-label="Artists" className="wv-animate-in mt-8">
            <p className="text-[11px] font-semibold tracking-[0.22em] text-[#A87F35] uppercase">
              {isTelugu ? 'గాయకులు' : 'Artists'}
            </p>
            <div className="wv-no-scrollbar -mx-4 mt-4 flex snap-x gap-2 overflow-x-auto px-4 pb-1 sm:-mx-8 sm:gap-4 sm:px-8">
              {artists.map((artist, index) => (
                <button
                  key={artist.name}
                  type="button"
                  onClick={() => {
                    pendingListScrollRef.current = true;
                    setSelectedArtist(artist.name);
                  }}
                  className="wv-card w-36 shrink-0 snap-start rounded-2xl border border-[#C9B995] bg-[#FFFDF8] p-3 text-left hover:border-[#2E1537] sm:w-44 sm:p-4"
                  style={{ animationDelay: `${Math.min(index, 9) * 40}ms` }}
                >
                  <span
                    aria-hidden="true"
                    className="wv-monogram flex h-10 w-10 items-center justify-center rounded-full font-serif text-base font-bold text-[#D4AF37]"
                  >
                    {artist.name.trim().charAt(0).toUpperCase()}
                  </span>
                  <span className="mt-2.5 block truncate font-serif text-base font-bold">
                    {artist.name}
                  </span>
                  <span className="mt-0.5 block text-[11px] font-semibold tracking-[0.14em] text-[#A87F35] uppercase">
                    {artist.count} {isTelugu ? 'పాటలు' : artist.count === 1 ? 'song' : 'songs'}
                  </span>
                </button>
              ))}
            </div>
          </section>
        )}

        {/* Active artist filter */}
        {selectedArtist && (
          <div className="mt-8 flex flex-wrap items-center gap-3">
            <p className="font-serif text-base">
              {isTelugu ? 'గాయకుడు: ' : 'Artist: '}
              <strong>{selectedArtist}</strong>
              <span className="text-[#8A7A68]"> · {filteredSongs.length}</span>
            </p>
            <button
              type="button"
              onClick={() => setSelectedArtist('')}
              className="min-h-[44px] border border-[#C9B995] bg-[#FFFDF8] px-3 text-sm font-semibold hover:border-[#2E1537]"
            >
              {isTelugu ? 'తొలగించండి' : 'Clear'} ×
            </button>
          </div>
        )}


        {/* Recently viewed (this device) */}
        {!loading && recentlyViewed.length > 0 && (
          <div className="mt-10">
            <div className="flex items-baseline justify-between gap-4">
              <p className="text-[11px] font-semibold tracking-[0.22em] text-[#A87F35] uppercase">
                {isTelugu ? 'ఇటీవల చూసినవి' : 'Recently viewed'}
              </p>
              <button
                type="button"
                onClick={() => {
                  clearRecentlyViewed();
                  setRecentlyViewed([]);
                }}
                className="min-h-[44px] text-[11px] font-semibold tracking-[0.14em] text-[#8A7A68] uppercase hover:text-[#2E1537]"
              >
                {isTelugu ? 'తొలగించండి' : 'Clear'}
              </button>
            </div>
            <ol className="mt-2 flex flex-wrap gap-x-5 gap-y-1 border-y border-[#DDD2BE] py-2">
              {recentlyViewed.map((item, index) => (
                <li key={item.id}>
                  <Link
                    href={`/songs/${item.id}`}
                    className="inline-flex min-h-[44px] items-baseline gap-2 font-serif text-base font-bold hover:text-[#6B2D4F] hover:underline hover:underline-offset-4"
                  >
                    <span className="text-sm text-[#A87F35] italic tabular-nums">
                      {String(index + 1).padStart(2, '0')}
                    </span>
                    {item.title}
                  </Link>
                </li>
              ))}
            </ol>
          </div>
        )}

        {/* Sort + Christmas filter */}
        {!loading && songs.length > 1 && (
          <div className="mt-10 flex flex-wrap items-baseline justify-between gap-x-6 gap-y-2">
            <div className="flex flex-wrap items-baseline gap-x-2">
              <span className="text-[11px] font-semibold tracking-[0.22em] text-[#A87F35] uppercase">
                {isTelugu ? 'క్రమం' : 'Sort'}
              </span>
              {(
                [
                  { mode: 'az', label: isTelugu ? 'అక్షర క్రమం' : 'A–Z' },
                  { mode: 'latest', label: isTelugu ? 'కొత్తవి' : 'Latest' },
                  { mode: 'oldest', label: isTelugu ? 'పాతవి' : 'Oldest' },
                ] as { mode: SortMode; label: string }[]
              ).map((option, index) => (
                <span key={option.mode} className="flex items-baseline gap-2">
                  {index > 0 && <span className="text-[#C9B995]">·</span>}
                  <button
                    type="button"
                    onClick={() => setSortMode(option.mode)}
                    aria-pressed={sortMode === option.mode}
                    className={`min-h-[44px] min-w-[44px] px-1.5 font-serif text-base ${
                      sortMode === option.mode
                        ? 'font-bold text-[#2E1537] underline decoration-[#A87F35] decoration-2 underline-offset-6'
                        : 'text-[#8A7A68] hover:text-[#2E1537]'
                    }`}
                  >
                    {option.label}
                  </button>
                </span>
              ))}
            </div>
            <span className="flex flex-wrap items-baseline gap-x-5">
            {hasChordsSongs && (
              <button
                type="button"
                aria-pressed={chordsOnly}
                onClick={() => setChordsOnly((current) => !current)}
                className={`min-h-[44px] font-serif text-base ${
                  chordsOnly
                    ? 'font-bold text-[#2E1537] underline decoration-[#A87F35] decoration-2 underline-offset-6'
                    : 'text-[#8A7A68] hover:text-[#2E1537]'
                }`}
              >
                {isTelugu ? 'Chords ఉన్నవి' : 'With chords'}
              </button>
            )}
            {hasChristmasSongs && (
              <button
                type="button"
                aria-pressed={christmasOnly}
                onClick={() => {
                  // Turning Christmas on clears search/letter so the
                  // full Christmas list shows.
                  if (!christmasOnly) {
                    setManualSearch('');
                    setSelectedLetter('');
                  }
                  setChristmasOnly((current) => !current);
                }}
                className={`min-h-[44px] font-serif text-base ${
                  christmasOnly
                    ? 'font-bold text-[#2E1537] underline decoration-[#A87F35] decoration-2 underline-offset-6'
                    : 'text-[#8A7A68] hover:text-[#2E1537]'
                }`}
              >
                {isTelugu ? 'క్రిస్మస్ పాటలు' : 'Christmas songs'}
              </button>
            )}
            </span>
          </div>
        )}

        {/* Category filter */}
        {!loading && categories.length > 0 && (
          <div className="mt-4">
            <p className="text-[11px] font-semibold tracking-[0.22em] text-[#A87F35] uppercase">
              {isTelugu ? 'వర్గం' : 'Category'}
            </p>
            <div className="mt-3 grid grid-cols-2 gap-2.5 sm:grid-cols-4">
              {[isTelugu ? 'అన్నీ' : 'All', ...categories].map(
                (category, index) => {
                  const value = index === 0 ? '' : category;
                  const active = selectedCategory === value;
                  const categoryImages = [
                    '/images/telugu-worship.jpg',
                    '/images/worship-instruments.jpg',
                    '/images/english-worship.jpg',
                    '/images/worship-background.jpg',
                  ];
                  return (
                    <button
                      key={category}
                      type="button"
                      style={{
                        backgroundImage: `linear-gradient(180deg, rgba(24,10,40,0.45), rgba(24,10,40,0.82) 55%, rgba(18,7,32,0.95)), url(${categoryImages[index % categoryImages.length]})`,
                        backgroundSize: 'cover',
                        backgroundPosition: 'center',
                        animationDelay: `${index * 60}ms`,
                      }}
                      onClick={() => {
                        // Scroll after the filtered list re-renders.
                        if (value !== '' || selectedCategory !== '') {
                          pendingListScrollRef.current = true;
                        }
                        setSelectedCategory((current) =>
                          current === value ? '' : value
                        );
                      }}
                      aria-pressed={active}
                      className={`wv-card wv-category flex min-h-[88px] flex-col justify-end rounded-2xl border-2 px-4 py-3.5 text-left font-serif text-lg font-bold text-[#FAF6EE] sm:min-h-[96px] ${
                        active
                          ? 'border-[#D4AF37] ring-2 ring-[#D4AF37]/80'
                          : 'border-transparent'
                      }`}
                    >
                      <span
                        aria-hidden="true"
                        className={`mb-1.5 block h-0.5 w-6 ${active ? 'bg-[#D4AF37]' : 'bg-[#D8B66C]'}`}
                      />
                      <span className="wv-category-label flex items-center gap-1.5 leading-snug">
                        {category}
                        {active && value !== '' && (
                          <Check aria-hidden="true" size={24} strokeWidth={1.5} className="text-[#D4AF37]" />
                        )}
                      </span>
                    </button>
                  );
                }
              )}
            </div>
          </div>
        )}

        {/* Alphabet browse */}
        {!loading && letters.length > 1 && (
          <div className="mt-4">
            <p className="text-[11px] font-semibold tracking-[0.22em] text-[#A87F35] uppercase">
              {isTelugu ? 'అక్షరం ద్వారా' : 'Browse by letter'}
            </p>
            <div className="mt-2 flex flex-wrap gap-x-1 gap-y-1 border-y border-[#DDD2BE] py-2">
              <button
                type="button"
                onClick={() => setSelectedLetter('')}
                aria-pressed={!selectedLetter}
                className={`min-h-[44px] px-2.5 font-serif text-base ${
                  !selectedLetter
                    ? 'font-bold text-[#2E1537] underline decoration-[#A87F35] decoration-2 underline-offset-6'
                    : 'text-[#8A7A68] hover:text-[#2E1537]'
                }`}
              >
                {isTelugu ? 'అన్నీ' : 'All'}
              </button>
              {letters.map((letter) => (
                <button
                  key={letter}
                  type="button"
                  onClick={() =>
                    setSelectedLetter((current) =>
                      current === letter ? '' : letter
                    )
                  }
                  aria-pressed={selectedLetter === letter}
                  className={`min-h-[44px] min-w-[44px] px-1.5 font-serif text-lg ${
                    selectedLetter === letter
                      ? 'font-bold text-[#2E1537] underline decoration-[#A87F35] decoration-2 underline-offset-6'
                      : 'text-[#5C4A63] hover:text-[#2E1537]'
                  }`}
                >
                  {letter}
                </button>
              ))}
            </div>
          </div>
        )}

        {/* Song index */}
        <div ref={songListRef} className="mt-6 scroll-mt-28">
          {loading ? (
            <div role="status" aria-label="Loading songs">
              <span className="sr-only">Loading songs...</span>
              <div
                aria-hidden="true"
                className="grid grid-cols-1 gap-2.5 sm:grid-cols-2 sm:gap-4 lg:grid-cols-3"
              >
                {Array.from({ length: 10 }).map((_, index) => (
                  <div
                    key={index}
                    className="animate-pulse rounded-2xl border border-[#E7DCC8] bg-[#FFFDF8] p-3 sm:p-4"
                  >
                    <div className="h-9 w-9 bg-[#E7DCC8]" />
                    <div className="mt-3 h-4 w-11/12 bg-[#E7DCC8]" />
                    <div className="mt-2 h-4 w-2/3 bg-[#EFE6D2]" />
                    <div className="mt-3 h-3 w-1/2 bg-[#EFE6D2]" />
                    <div className="mt-4 h-5 w-16 border border-[#E7DCC8]" />
                  </div>
                ))}
              </div>
            </div>
          ) : error && songs.length === 0 ? (
            <div role="alert" className="border border-[#D8A7A7] bg-[#F9EFEA] p-5 text-sm text-[#9B2C2C]">
              <p>{error}</p>
              <button
                type="button"
                onClick={() => setReloadKey((key) => key + 1)}
                className="mt-4 min-h-[44px] border border-[#9B2C2C] px-5 py-2 font-semibold hover:bg-[#FFFDF8] focus-visible:outline-2 focus-visible:outline-offset-4 focus-visible:outline-[#A87F35]"
              >
                {isTelugu ? 'మళ్లీ ప్రయత్నించండి' : 'Try again'}
              </button>
            </div>
          ) : filteredSongs.length > 0 ? (
            <>
            <ol className="grid grid-cols-1 gap-2.5 sm:grid-cols-2 sm:gap-4 lg:grid-cols-3">
              {visibleSongs.map((song, index) => {
                const artistLine = isGenericArtist(song.artist)
                  ? romanTitle(song.title) || song.artist || 'WorshipVerse'
                  : song.artist;
                return (
                <li
                  key={song.id}
                  className="wv-card flex min-w-0 gap-3 rounded-2xl border border-[#E7DCC8] bg-[#FFFDF8] p-3 [contain-intrinsic-size:auto_96px] [content-visibility:auto] hover:border-[#C9B995] sm:flex-col sm:gap-0 sm:p-4 sm:[contain-intrinsic-size:auto_168px]"
                  style={{ animationDelay: `${(index % PAGE_SIZE) * 40}ms` }}
                >
                  <div className="flex shrink-0 flex-col items-center gap-1.5 sm:flex-row sm:items-start sm:justify-between sm:gap-2">
                    <span
                      aria-hidden="true"
                      className="wv-monogram flex h-10 w-10 shrink-0 items-center justify-center rounded-xl font-serif text-lg font-bold text-[#D4AF37] sm:h-11 sm:w-11"
                    >
                      {monogramLetter(song.title)}
                    </span>
                    <span className="flex shrink-0 items-center gap-1.5">
                      <span className="hidden font-serif text-xs text-[#A87F35] italic tabular-nums sm:inline">
                        {String(index + 1).padStart(2, '0')}
                      </span>
                      <FavouriteButton
                        songId={song.id}
                        song={{
                          id: song.id,
                          title: song.title,
                          artist: song.artist,
                          language: song.language,
                        }}
                      />
                    </span>
                  </div>
                  <Link
                    href={`/songs/${song.id}`}
                    className="group flex min-w-0 flex-1 flex-col focus-visible:outline-2 focus-visible:outline-offset-4 focus-visible:outline-[#A87F35] sm:mt-3"
                  >
                    <span className="line-clamp-2 font-serif text-base leading-snug font-bold break-words group-hover:text-[#6B2D4F] group-hover:underline group-hover:underline-offset-4 sm:min-h-[2.6em] sm:text-lg">
                      {song.title}
                    </span>
                    <span className="mt-1 block truncate text-[11px] tracking-[0.06em] text-[#8A7A68] uppercase sm:text-xs">
                      {artistLine}
                    </span>
                    {manualSearch.trim() && lyricsMatches.get(song.id) && (
                      <span className="mt-1.5 line-clamp-2 font-serif text-sm leading-snug text-[#5C4A63] italic">
                        “{lyricsMatches.get(song.id)?.snippet}”
                      </span>
                    )}
                    <span className="mt-auto flex flex-wrap items-center gap-1.5 pt-3">
                      <span className="rounded-full border border-[#C9B995] px-2 py-0.5 text-[9px] font-semibold tracking-[0.14em] text-[#6B2D4F] uppercase">
                        {song.language === 'te' ? 'Telugu' : 'English'}
                      </span>
                      {isNewSong(song.created_at) && (
                        <span className="rounded-full bg-[#A87F35] px-2 py-0.5 text-[9px] font-semibold tracking-[0.14em] text-[#FFFDF8] uppercase">
                          New
                        </span>
                      )}
                      {song.category?.trim() && (
                        <span className="max-w-full truncate text-[9px] font-semibold tracking-[0.14em] text-[#A87F35] uppercase">
                          {song.category.trim()}
                        </span>
                      )}
                    </span>
                  </Link>
                </li>
                );
              })}
            </ol>
            {newSongsOnly && filteredSongs.length > PAGE_SIZE && (
              <p className="py-8 text-center font-serif text-sm text-[#8A7A68] italic">
                {isTelugu
                  ? 'అన్ని పాటల కోసం అక్షర క్రమం ఎంచుకోండి, లేదా పైన వెతకండి.'
                  : 'For all songs, choose A–Z above or search.'}
              </p>
            )}
            {hasMoreSongs && (
              <div ref={loadMoreRef} className="py-8 text-center">
                <p className="font-serif text-sm text-[#8A7A68] italic">
                  {isTelugu ? 'మరిన్ని పాటలు లోడ్ అవుతున్నాయి...' : 'Loading more songs...'}
                </p>
              </div>
            )}
            </>
          ) : (
            <div className="border border-dashed border-[#C9B995] bg-[#FFFDF8] px-6 py-12 text-center">
              <h2 className="font-serif text-2xl font-bold">
                {isTelugu ? 'పాటలు కనుగొనబడలేదు' : 'No Songs Found'}
              </h2>
              <p className="mx-auto mt-2 max-w-sm text-sm leading-6 text-[#5C4A63]">
                {online
                  ? 'No songs found. Try another search.'
                  : 'No downloaded songs are available in this language.'}
              </p>
              {(manualSearch || selectedLetter || christmasOnly || selectedCategory || selectedArtist || chordsOnly) && (
                <button
                  type="button"
                  onClick={() => {
                    setManualSearch('');
                    setSelectedLetter('');
                    setChristmasOnly(false);
                    setSelectedCategory('');
                    setSelectedArtist('');
                    setChordsOnly(false);
                  }}
                  className="mt-6 border border-[#2E1537] px-5 py-2.5 text-sm font-semibold hover:bg-[#F3ECDD]"
                >
                  {isTelugu ? 'వెతుకులాట తొలగించండి' : 'Clear Search'}
                </button>
              )}
            </div>
          )}
        </div>
      </section>

      {/* Footer */}
      <footer className="border-t border-[#DDD2BE]">
        <div className="mx-auto flex max-w-5xl flex-col gap-2 px-5 py-8 sm:flex-row sm:items-baseline sm:justify-between sm:px-8">
          <p className="font-serif text-lg font-bold">WorshipVerse</p>
          <p className="font-serif text-sm text-[#5C4A63] italic">
            Every song, a prayer. Every lyric, an offering.
          </p>
        </div>
        <nav
          aria-label="Footer"
          className="mx-auto flex max-w-5xl flex-wrap gap-x-5 gap-y-1 px-5 pb-8 sm:px-8"
        >
          {[
            { label: 'Songs', href: '/' },
            { label: 'Favourites', href: '/favourites' },
            { label: 'Playlists & Setlist', href: '/playlists' },
            { label: 'Download', href: '/download' },
            userEmail
              ? { label: 'My Account', href: '/profile' }
              : { label: 'Sign In', href: '/login' },
            { label: 'Request a Song', href: '/request' },
          ].map((item) => (
            <Link
              key={item.href}
              href={item.href}
              className="inline-flex min-h-[44px] items-center text-[11px] font-semibold tracking-[0.14em] text-[#8A7A68] uppercase hover:text-[#2E1537]"
            >
              {item.label}
            </Link>
          ))}
          {userEmail && (
            <button
              type="button"
              onClick={handleSignOut}
              disabled={signingOut}
              className="inline-flex min-h-[44px] items-center text-[11px] font-semibold tracking-[0.14em] text-[#8A7A68] uppercase hover:text-[#2E1537] disabled:opacity-60"
            >
              {signingOut ? 'Signing Out...' : 'Sign Out'}
            </button>
          )}
        </nav>
      </footer>
    </main>
  );
}
