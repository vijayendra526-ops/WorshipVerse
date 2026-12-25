
'use client';

import { useEffect, useMemo, useState } from 'react';
import Link from 'next/link';
import { useRouter } from 'next/navigation';
import { createClient } from '@/lib/supabase/client';
import {
  Search,
  X,
  Music2,
  Pencil,
  Trash2,
  ExternalLink,
  CirclePlus,
  CalendarDays,
  LoaderCircle,
  RotateCcw,
  Library,
} from 'lucide-react';

type Song = {
  id: string;
  title: string;
  language: 'te' | 'en';
  youtube_url: string | null;
  created_at: string;
  status?: 'published' | 'draft' | null;
  category?: string | null;
};

type Props = {
  initialSongs: Song[];
};

type LanguageFilter = 'all' | 'te' | 'en';

type StatusFilter = 'all' | 'published' | 'draft';

type SortOption = 'newest' | 'oldest' | 'title';

const PAGE_SIZE = 25;

// Telugu vowels written independently.
const VOWELS: Record<string, string> = {
  'అ': 'a',
  'ఆ': 'aa',
  'ఇ': 'i',
  'ఈ': 'ee',
  'ఉ': 'u',
  'ఊ': 'oo',
  'ఋ': 'ru',
  'ౠ': 'roo',
  'ఌ': 'lu',
  'ఎ': 'e',
  'ఏ': 'e',
  'ఐ': 'ai',
  'ఒ': 'o',
  'ఓ': 'o',
  'ఔ': 'au',
};

// Telugu vowel signs attached to consonants.
const VOWEL_SIGNS: Record<string, string> = {
  'ా': 'aa',
  'ి': 'i',
  'ీ': 'ee',
  'ు': 'u',
  'ూ': 'oo',
  'ృ': 'ru',
  'ౄ': 'roo',
  'ె': 'e',
  'ే': 'e',
  'ై': 'ai',
  'ొ': 'o',
  'ో': 'o',
  'ౌ': 'au',
};

// Telugu consonants.
const CONSONANTS: Record<string, string> = {
  'క': 'k',
  'ఖ': 'kh',
  'గ': 'g',
  'ఘ': 'gh',
  'ఙ': 'ng',

  'చ': 'ch',
  'ఛ': 'chh',
  'జ': 'j',
  'ఝ': 'jh',
  'ఞ': 'ny',

  'ట': 't',
  'ఠ': 'th',
  'డ': 'd',
  'ఢ': 'dh',
  'ణ': 'n',

  'త': 't',
  'థ': 'th',
  'ద': 'd',
  'ధ': 'dh',
  'న': 'n',

  'ప': 'p',
  'ఫ': 'ph',
  'బ': 'b',
  'భ': 'bh',
  'మ': 'm',

  'య': 'y',
  'ర': 'r',
  'ఱ': 'r',
  'ల': 'l',
  'ళ': 'l',
  'వ': 'v',

  'శ': 'sh',
  'ష': 'sh',
  'స': 's',
  'హ': 'h',
};

/**
 * Convert a Telugu title into an approximate
 * English-letter spelling.
 *
 * Example:
 * యేసయ్య -> yesayya
 * కృప    -> krupa
 * ప్రేమ  -> prema
 */
function teluguToEnglish(value: string): string {
  const characters = Array.from(value.normalize('NFKC'));
  let result = '';

  for (let i = 0; i < characters.length; i++) {
    const character = characters[i];
    const nextCharacter = characters[i + 1];

    const consonant = CONSONANTS[character];

    if (consonant !== undefined) {
      result += consonant;

      // Virama removes the inherent 'a'.
      // Example: ప్ = p, not pa.
      if (nextCharacter === '్') {
        i++;
        continue;
      }

      // Consonant with an attached vowel sign.
      if (
        nextCharacter !== undefined &&
        VOWEL_SIGNS[nextCharacter] !== undefined
      ) {
        result += VOWEL_SIGNS[nextCharacter];
        i++;
        continue;
      }

      // Telugu consonants have an inherent 'a'.
      result += 'a';
      continue;
    }

    if (VOWELS[character] !== undefined) {
      result += VOWELS[character];
      continue;
    }

    if (character === 'ం' || character === 'ఁ') {
      result += 'm';
      continue;
    }

    if (character === 'ః') {
      result += 'h';
      continue;
    }

    if (character === '్') {
      continue;
    }

    // Preserve English letters, spaces and punctuation.
    if (VOWEL_SIGNS[character] === undefined) {
      result += character;
    }
  }

  return result;
}

// Normalize Telugu text for direct Telugu searches.
function normalizeText(value: string): string {
  return value
    .normalize('NFKC')
    .toLocaleLowerCase()
    .replace(/[^\p{L}\p{M}\p{N}]+/gu, ' ')
    .replace(/\s+/g, ' ')
    .trim();
}

// Normalize common English spellings for flexible matching.
// For example, "thodu" and "todu" become comparable.
function normalizePhonetic(value: string): string {
  return value
    .normalize('NFKC')
    .toLowerCase()
    .replace(/aa/g, 'a')
    .replace(/ee/g, 'e')
    .replace(/ii/g, 'i')
    .replace(/oo/g, 'u')
    .replace(/uu/g, 'u')
    .replace(/sh/g, 's')
    .replace(/ch/g, 'c')
    .replace(/th/g, 't')
    .replace(/dh/g, 'd')
    .replace(/bh/g, 'b')
    .replace(/ph/g, 'p')
    .replace(/kh/g, 'k')
    .replace(/gh/g, 'g')
    .replace(/jh/g, 'j')
    .replace(/w/g, 'v')
    .replace(/[^a-z0-9]+/g, ' ')
    .replace(/\s+/g, ' ')
    .trim();
}

const FILTER_OPTIONS: {
  value: LanguageFilter;
  label: string;
}[] = [
  { value: 'all', label: 'All Songs' },
  { value: 'te', label: 'Telugu' },
  { value: 'en', label: 'English' },
];

const STATUS_OPTIONS: {
  value: StatusFilter;
  label: string;
}[] = [
  { value: 'all', label: 'All' },
  { value: 'published', label: 'Published' },
  { value: 'draft', label: 'Drafts' },
];

export default function SongManager({
  initialSongs,
}: Props) {
  const router = useRouter();

  const [songs, setSongs] = useState(initialSongs);
  const [search, setSearch] = useState('');
  const [filter, setFilter] =
    useState<LanguageFilter>('all');
  const [statusFilter, setStatusFilter] =
    useState<StatusFilter>('all');
  const [sort, setSort] = useState<SortOption>('newest');
  const [visibleCount, setVisibleCount] =
    useState(PAGE_SIZE);
  const [deletingId, setDeletingId] =
    useState<string | null>(null);
  const [togglingId, setTogglingId] =
    useState<string | null>(null);

  const [message, setMessage] = useState<{
    type: 'success' | 'error';
    text: string;
  } | null>(null);

  useEffect(() => {
    setSongs(initialSongs);
  }, [initialSongs]);

  // Start again from the first page whenever the
  // search, filters or sort order change.
  useEffect(() => {
    setVisibleCount(PAGE_SIZE);
  }, [search, filter, statusFilter, sort]);

  /**
   * Build the searchable titles once whenever
   * the song list changes.
   *
   * We search:
   * 1. Original title
   * 2. English-letter version of Telugu title
   *
   * Lyrics are never searched.
   */
  const searchableSongs = useMemo(() => {
    return songs.map((song) => ({
      song,
      originalTitle: normalizeText(song.title),
      phoneticTitle: normalizePhonetic(
        teluguToEnglish(song.title)
      ),
    }));
  }, [songs]);

  const filteredSongs = useMemo(() => {
    const searchTerms = normalizeText(search)
      .split(' ')
      .filter(Boolean);

    return searchableSongs
      .filter(
        ({ song, originalTitle, phoneticTitle }) => {
          if (
            filter !== 'all' &&
            song.language !== filter
          ) {
            return false;
          }

          if (
            statusFilter !== 'all' &&
            (song.status ?? 'published') !== statusFilter
          ) {
            return false;
          }

          if (searchTerms.length === 0) {
            return true;
          }

          return searchTerms.every((term) => {
            // Direct Telugu or English title match.
            if (originalTitle.includes(term)) {
              return true;
            }

            // English-letter search against Telugu titles.
            const phoneticTerm = normalizePhonetic(term);

            return (
              phoneticTerm.length > 0 &&
              phoneticTitle.includes(phoneticTerm)
            );
          });
        }
      )
      .map(({ song }) => song)
      .sort((a, b) => {
        if (sort === 'title') {
          return a.title.localeCompare(b.title);
        }

        const difference =
          new Date(a.created_at).getTime() -
          new Date(b.created_at).getTime();

        return sort === 'oldest' ? difference : -difference;
      });
  }, [searchableSongs, search, filter, statusFilter, sort]);

  const visibleSongs = filteredSongs.slice(0, visibleCount);

  const hasFilters =
    search.trim().length > 0 ||
    filter !== 'all' ||
    statusFilter !== 'all';

  function clearFilters() {
    setSearch('');
    setFilter('all');
    setStatusFilter('all');
    setVisibleCount(PAGE_SIZE);
  }

  async function handleToggleStatus(song: Song) {
    if (togglingId !== null) return;

    const previousStatus = song.status ?? 'published';
    const nextStatus =
      previousStatus === 'draft' ? 'published' : 'draft';

    // Optimistic update; reverted below if the save fails
    // (for example before the status column exists).
    setTogglingId(song.id);
    setMessage(null);
    setSongs((current) =>
      current.map((item) =>
        item.id === song.id
          ? { ...item, status: nextStatus }
          : item
      )
    );

    try {
      const supabase = createClient();

      const { data, error } = await supabase
        .from('songs')
        .update({ status: nextStatus })
        .eq('id', song.id)
        .select('id')
        .maybeSingle();

      if (error) throw error;

      if (!data) {
        throw new Error(
          'Song status could not be updated. Check your Supabase permissions.'
        );
      }

      setMessage({
        type: 'success',
        text:
          nextStatus === 'published'
            ? 'Song published successfully.'
            : 'Song moved to drafts.',
      });

      router.refresh();
    } catch (error) {
      setSongs((current) =>
        current.map((item) =>
          item.id === song.id
            ? { ...item, status: previousStatus }
            : item
        )
      );

      setMessage({
        type: 'error',
        text:
          error instanceof Error
            ? error.message
            : 'Unable to update song status.',
      });
    } finally {
      setTogglingId(null);
    }
  }

  async function handleDelete(song: Song) {
    if (deletingId !== null) return;

    const confirmed = window.confirm(
      `Are you sure you want to delete "${song.title}"?\n\nThis action cannot be undone.`
    );

    if (!confirmed) return;

    setDeletingId(song.id);
    setMessage(null);

    try {
      const supabase = createClient();

      const {
        data: { user },
        error: authError,
      } = await supabase.auth.getUser();

      if (authError || !user) {
        throw new Error('Please sign in again.');
      }

      const role = user.app_metadata?.role;

      if (
        role !== 'admin' &&
        role !== 'super_admin'
      ) {
        throw new Error(
          'You are not authorized to delete songs.'
        );
      }

      const { data, error } = await supabase
        .from('songs')
        .delete()
        .eq('id', song.id)
        .select('id');

      if (error) throw error;

      if (!data?.length) {
        throw new Error(
          'Song deletion was not permitted. Check your Supabase permissions.'
        );
      }

      setSongs((current) =>
        current.filter(
          (item) => item.id !== song.id
        )
      );

      setMessage({
        type: 'success',
        text: 'Song deleted successfully.',
      });

      router.refresh();
    } catch (error) {
      setMessage({
        type: 'error',
        text:
          error instanceof Error
            ? error.message
            : 'Unable to delete song.',
      });
    } finally {
      setDeletingId(null);
    }
  }

  return (
    <div className="min-w-0 space-y-6">
      {/* Search and language filters */}
      <section className="border border-[#DDD2BE] bg-[#FFFDF8] text-[#2E1537] p-4 sm:p-5">
        <div className="mb-4 flex flex-wrap items-center justify-between gap-3">
          <div>
            <h3 className="flex items-center gap-2 font-serif text-lg font-bold">
              <Search
                size={17}
                className="text-[#A87F35]"
              />
              Search Your Library
            </h3>

            <p className="mt-1 text-xs text-[#5C4A63]">
              Search Telugu titles using English or Telugu letters.
            </p>
          </div>

          {hasFilters && (
            <button
              type="button"
              onClick={clearFilters}
              className="inline-flex min-h-[40px] items-center gap-1.5 px-1 text-xs font-semibold text-[#6B2D4F] hover:underline hover:underline-offset-4 focus-visible:outline-2 focus-visible:outline-offset-2 focus-visible:outline-[#A87F35]"
            >
              <RotateCcw size={14} />
              Reset Filters
            </button>
          )}
        </div>

        <div className="relative">
          <Search
            size={19}
            className="pointer-events-none absolute top-1/2 left-4 -translate-y-1/2 text-[#A87F35]"
          />

          <input
            id="admin-song-search"
            type="search"
            value={search}
            onChange={(event) =>
              setSearch(event.target.value)
            }
            placeholder="Try Yesayya, Krupa, యేసు..."
            aria-label="Search song titles"
            autoComplete="off"
            className="min-h-[48px] w-full border border-[#C9B995] bg-[#FFFDF8] py-3.5 pr-14 pl-12 text-sm text-[#2E1537] transition-colors outline-none placeholder:text-[#8A7A68] focus:border-[#2E1537] focus:ring-2 focus:ring-[#A87F35]/40"
          />

          {search && (
            <button
              type="button"
              onClick={() => setSearch('')}
              aria-label="Clear search"
              className="absolute top-1/2 right-2 flex h-10 w-10 -translate-y-1/2 items-center justify-center text-[#8A7A68] transition-colors hover:bg-[#F3ECDD] hover:text-[#2E1537] focus-visible:outline-2 focus-visible:outline-offset-2 focus-visible:outline-[#A87F35]"
            >
              <X size={17} />
            </button>
          )}
        </div>

        <div
          className="mt-4 flex flex-wrap gap-2"
          role="group"
          aria-label="Song language filter"
        >
          {FILTER_OPTIONS.map((option) => {
            const selected =
              filter === option.value;

            return (
              <button
                key={option.value}
                type="button"
                aria-pressed={selected}
                onClick={() =>
                  setFilter(option.value)
                }
                className={`min-h-[44px] border px-4 py-2.5 text-xs font-semibold transition-colors sm:text-sm focus-visible:outline-2 focus-visible:outline-offset-2 focus-visible:outline-[#A87F35] ${
                  selected
                    ? 'border-[#2E1537] bg-[#2E1537] text-[#FAF6EE]'
                    : 'border-[#DDD2BE] bg-[#FFFDF8] text-[#5C4A63] hover:border-[#A87F35] hover:bg-[#F3ECDD] hover:text-[#2E1537]'
                }`}
              >
                {option.label}
              </button>
            );
          })}
        </div>

        <div className="mt-4 flex flex-wrap items-end justify-between gap-3">
          <div
            className="flex flex-wrap gap-2"
            role="group"
            aria-label="Song status filter"
          >
            {STATUS_OPTIONS.map((option) => {
              const selected =
                statusFilter === option.value;

              return (
                <button
                  key={option.value}
                  type="button"
                  aria-pressed={selected}
                  onClick={() =>
                    setStatusFilter(option.value)
                  }
                  className={`min-h-[44px] border px-4 py-2.5 text-xs font-semibold transition-colors sm:text-sm focus-visible:outline-2 focus-visible:outline-offset-2 focus-visible:outline-[#A87F35] ${
                    selected
                      ? 'border-[#2E1537] bg-[#2E1537] text-[#FAF6EE]'
                      : 'border-[#DDD2BE] bg-[#FFFDF8] text-[#5C4A63] hover:border-[#A87F35] hover:bg-[#F3ECDD] hover:text-[#2E1537]'
                  }`}
                >
                  {option.label}
                </button>
              );
            })}
          </div>

          <div>
            <label
              htmlFor="admin-song-sort"
              className="mb-2 block text-[11px] font-semibold uppercase tracking-[0.2em] text-[#5C4A63]"
            >
              Sort By
            </label>

            <select
              id="admin-song-sort"
              value={sort}
              onChange={(event) =>
                setSort(event.target.value as SortOption)
              }
              className="min-h-[44px] border border-[#C9B995] bg-[#FFFDF8] px-3 py-2.5 text-xs font-semibold text-[#2E1537] transition-colors outline-none focus:border-[#2E1537] focus:ring-2 focus:ring-[#A87F35]/40 sm:text-sm"
            >
              <option value="newest">Newest</option>
              <option value="oldest">Oldest</option>
              <option value="title">Title A–Z</option>
            </select>
          </div>
        </div>

        <div
          className="mt-4 border-t border-[#DDD2BE] pt-4 text-xs text-[#5C4A63]"
          aria-live="polite"
        >
          Showing{' '}
          <span className="font-serif text-sm font-bold text-[#6B2D4F] tabular-nums">
            {visibleSongs.length}
          </span>{' '}
          of{' '}
          <span className="font-serif text-sm font-bold text-[#6B2D4F] tabular-nums">
            {filteredSongs.length}
          </span>{' '}
          songs
        </div>
      </section>

      {message && (
        <div
          role={
            message.type === 'error'
              ? 'alert'
              : 'status'
          }
          className={`flex items-center justify-between gap-3 border p-4 text-sm ${
            message.type === 'error'
              ? 'border-[#D8A7A7] bg-[#F9EFEA] text-[#9B2C2C]'
              : 'border-[#A87F35] bg-[#F3ECDD] text-[#2E1537]'
          }`}
        >
          {message.text}

          <button
            type="button"
            onClick={() => setMessage(null)}
            aria-label="Dismiss message"
            className="flex h-10 w-10 shrink-0 items-center justify-center transition-colors hover:bg-[#FAF6EE] focus-visible:outline-2 focus-visible:outline-offset-2 focus-visible:outline-[#A87F35]"
          >
            <X size={17} />
          </button>
        </div>
      )}

      {/* Results header */}
      <div className="flex flex-wrap items-center justify-between gap-3">
        <div>
          <h3 className="flex items-center gap-2 font-serif text-xl font-bold tracking-tight">
            <Library
              size={19}
              className="text-[#A87F35]"
            />
            Your Song Library
          </h3>

          <p className="mt-1 text-xs text-[#5C4A63]">
            Manage your published songs and drafts.
          </p>
        </div>

        <Link
          href="/admin/songs/new"
          className="inline-flex min-h-[44px] items-center gap-2 bg-[#2E1537] px-4 py-3 text-sm font-semibold text-[#FAF6EE] transition-colors hover:bg-[#43204F] focus-visible:outline-2 focus-visible:outline-offset-2 focus-visible:outline-[#A87F35]"
        >
          <CirclePlus size={16} />
          Add Song
        </Link>
      </div>

      {/* Songs */}
      {filteredSongs.length > 0 ? (
        <div className="border border-[#DDD2BE] bg-[#FFFDF8] text-[#2E1537]">
          <div className="divide-y divide-[#DDD2BE]">
            {visibleSongs.map((song) => (
              <article
                key={song.id}
                className="p-4 transition-colors hover:bg-[#F3ECDD] sm:px-5 sm:py-5"
              >
                <div className="flex flex-wrap items-start justify-between gap-4">
                  <div className="flex min-w-0 flex-1 items-start gap-3">
                    <div className="shrink-0 pt-1 text-[#A87F35]">
                      <Music2 size={20} />
                    </div>

                    <div className="min-w-0 flex-1">
                      <h4 className="font-serif text-base leading-snug font-bold break-words sm:text-lg">
                        {song.title}
                      </h4>

                      <div className="mt-2 flex flex-wrap items-center gap-2">
                        <span className="inline-block border border-[#DDD2BE] bg-[#F3ECDD] px-2.5 py-1 text-[10px] font-semibold uppercase tracking-[0.14em] text-[#6B2D4F]">
                          {song.language === 'te'
                            ? 'తెలుగు · Telugu'
                            : 'English'}
                        </span>

                        {song.category && (
                          <span className="inline-block border border-[#A87F35] bg-[#FFFDF8] px-2.5 py-1 text-[10px] font-semibold uppercase tracking-[0.14em] text-[#6B2D4F]">
                            {song.category}
                          </span>
                        )}

                        {song.status === 'draft' && (
                          <span className="inline-block border border-[#6B2D4F] bg-[#6B2D4F] px-2.5 py-1 text-[10px] font-semibold uppercase tracking-[0.14em] text-[#FAF6EE]">
                            Draft
                          </span>
                        )}

                        {song.created_at && (
                          <span className="inline-flex items-center gap-1.5 text-[11px] text-[#8A7A68]">
                            <CalendarDays size={12} />

                            {new Date(
                              song.created_at
                            ).toLocaleDateString('en-IN', {
                              day: '2-digit',
                              month: 'short',
                              year: 'numeric',
                              timeZone: 'UTC',
                            })}
                          </span>
                        )}
                      </div>

                      {song.youtube_url && (
                        <a
                          href={song.youtube_url}
                          target="_blank"
                          rel="noopener noreferrer"
                          className="mt-1 inline-flex min-h-[40px] items-center gap-1.5 text-xs font-semibold text-[#6B2D4F] hover:underline hover:underline-offset-4 focus-visible:outline-2 focus-visible:outline-offset-2 focus-visible:outline-[#A87F35]"
                        >
                          <ExternalLink size={16} />
                          Watch on YouTube
                        </a>
                      )}
                    </div>
                  </div>

                  <div className="flex w-full shrink-0 flex-wrap items-center gap-2 sm:w-auto">
                    <button
                      type="button"
                      disabled={togglingId !== null}
                      onClick={() =>
                        handleToggleStatus(song)
                      }
                      className="inline-flex min-h-[44px] flex-1 items-center justify-center gap-2 border border-[#A87F35] bg-[#FFFDF8] px-3.5 py-2.5 text-xs font-semibold text-[#6B2D4F] transition-colors hover:bg-[#F3ECDD] disabled:opacity-50 sm:flex-none focus-visible:outline-2 focus-visible:outline-offset-2 focus-visible:outline-[#A87F35]"
                    >
                      {togglingId === song.id ? (
                        <>
                          <LoaderCircle
                            size={14}
                            className="animate-spin"
                          />
                          Saving
                        </>
                      ) : song.status === 'draft' ? (
                        'Publish'
                      ) : (
                        'Unpublish'
                      )}
                    </button>

                    <Link
                      href={`/admin/songs/${song.id}/edit`}
                      className="inline-flex min-h-[44px] flex-1 items-center justify-center gap-2 border border-[#2E1537] px-3.5 py-2.5 text-xs font-semibold text-[#2E1537] transition-colors hover:bg-[#F3ECDD] sm:flex-none focus-visible:outline-2 focus-visible:outline-offset-2 focus-visible:outline-[#A87F35]"
                    >
                      <Pencil size={14} />
                      Edit
                    </Link>

                    <button
                      type="button"
                      disabled={deletingId !== null}
                      onClick={() =>
                        handleDelete(song)
                      }
                      className="inline-flex min-h-[44px] flex-1 items-center justify-center gap-2 border border-[#D8A7A7] bg-[#FFFDF8] px-3.5 py-2.5 text-xs font-semibold text-[#9B2C2C] transition-colors hover:bg-[#F9EFEA] disabled:opacity-50 sm:flex-none focus-visible:outline-2 focus-visible:outline-offset-2 focus-visible:outline-[#A87F35]"
                    >
                      {deletingId === song.id ? (
                        <>
                          <LoaderCircle
                            size={14}
                            className="animate-spin"
                          />
                          Deleting
                        </>
                      ) : (
                        <>
                          <Trash2 size={14} />
                          Delete
                        </>
                      )}
                    </button>
                  </div>
                </div>
              </article>
            ))}
          </div>

          {visibleCount < filteredSongs.length && (
            <div className="border-t border-[#DDD2BE] p-4 text-center">
              <button
                type="button"
                onClick={() =>
                  setVisibleCount(
                    (current) => current + PAGE_SIZE
                  )
                }
                className="inline-flex min-h-[44px] items-center justify-center border border-[#2E1537] px-5 py-2.5 text-xs font-semibold text-[#2E1537] transition-colors hover:bg-[#F3ECDD] focus-visible:outline-2 focus-visible:outline-offset-2 focus-visible:outline-[#A87F35]"
              >
                Show more
              </button>
            </div>
          )}
        </div>
      ) : (
        <div className="border border-dashed border-[#C9B995] bg-[#FFFDF8] px-5 py-12 text-center text-[#2E1537]">
          <Search
            size={30}
            className="mx-auto text-[#A87F35]"
          />

          <h3 className="mt-5 font-serif text-2xl font-bold">
            {songs.length === 0
              ? 'Your library is empty'
              : 'No matching songs found'}
          </h3>

          <p className="mt-2 text-sm text-[#5C4A63]">
            {songs.length === 0
              ? 'Publish your first song to get started.'
              : 'Try a different spelling or filter.'}
          </p>

          {songs.length === 0 ? (
            <Link
              href="/admin/songs/new"
              className="mt-5 inline-flex min-h-[44px] items-center gap-2 bg-[#2E1537] px-4 py-3 text-sm font-semibold text-[#FAF6EE] transition-colors hover:bg-[#43204F] focus-visible:outline-2 focus-visible:outline-offset-2 focus-visible:outline-[#A87F35] px-5"
            >
              <CirclePlus size={16} />
              Publish First Song
            </Link>
          ) : (
            <button
              type="button"
              onClick={clearFilters}
              className="mt-5 inline-flex min-h-[44px] items-center gap-2 bg-[#2E1537] px-4 py-3 text-sm font-semibold text-[#FAF6EE] transition-colors hover:bg-[#43204F] focus-visible:outline-2 focus-visible:outline-offset-2 focus-visible:outline-[#A87F35] px-5"
            >
              <RotateCcw size={16} />
              Clear Filters
            </button>
          )}
        </div>
      )}
    </div>
  );
}
