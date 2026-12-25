
'use client';

import { useEffect, useState, type FormEvent } from 'react';
import Link from 'next/link';
import { useParams, useRouter } from 'next/navigation';
import { createClient } from '@/lib/supabase/client';
import {
  LayoutDashboard,
  ChevronRight,
  Music2,
  Pencil,
  FileText,
  Languages,
  Video,
  Sparkles,
  CheckCircle2,
  AlertCircle,
  LoaderCircle,
  ArrowLeft,
  BookOpen,
  ShieldCheck,
  Save,
  CalendarCheck,
} from 'lucide-react';

type SongLanguage = 'te' | 'en';

type SongStatus = 'published' | 'draft';

const CATEGORIES = [
  'Worship',
  'Praise',
  'Christmas',
  'Easter',
  'Good Friday',
  'Wedding',
  'Funeral',
  'Other',
];

type LoadedSong = {
  title: string | null;
  language: string | null;
  lyrics: string | null;
  lyrics_transliteration: string | null;
  youtube_url: string | null;
  artist?: string | null;
  category?: string | null;
  chords?: string | null;
  musical_key?: string | null;
  status?: string | null;
};

/**
 * True when an update failed only because the category / chords /
 * musical_key / status columns do not exist yet (migration pending),
 * so the caller can retry once without those fields.
 */
function isMissingNewColumnError(error: {
  message?: string;
  code?: string;
}): boolean {
  const message = (error.message ?? '').toLowerCase();
  const mentionsNewColumn = [
    'category',
    'chords',
    'musical_key',
    'status',
  ].some((column) => message.includes(column));

  return (
    mentionsNewColumn &&
    (error.code === '42703' ||
      error.code === 'PGRST204' ||
      message.includes('does not exist') ||
      message.includes('schema cache') ||
      message.includes('could not find'))
  );
}

const inputClass =
  'min-h-[48px] w-full border border-[#C9B995] bg-[#FFFDF8] px-4 py-3.5 text-sm text-[#2E1537] transition-colors outline-none placeholder:text-[#8A7A68] focus:border-[#2E1537] focus:ring-2 focus:ring-[#A87F35]/40';

const textareaClass =
  'w-full resize-y border border-[#C9B995] bg-[#FFFDF8] px-4 py-3.5 text-sm leading-7 text-[#2E1537] transition-colors outline-none placeholder:text-[#8A7A68] focus:border-[#2E1537] focus:ring-2 focus:ring-[#A87F35]/40';

export default function EditSongClient() {
  const params = useParams<{ id: string }>();
  const router = useRouter();

  const [title, setTitle] = useState('');
  const [language, setLanguage] =
    useState<SongLanguage>('te');
  const [lyrics, setLyrics] = useState('');
  const [lyricsTransliteration, setLyricsTransliteration] =
    useState('');
  const [youtubeUrl, setYoutubeUrl] = useState('');
  const [artist, setArtist] = useState('');
  const [category, setCategory] = useState('');
  const [musicalKey, setMusicalKey] = useState('');
  const [chords, setChords] = useState('');
  const [status, setStatus] =
    useState<SongStatus>('published');

  const [loading, setLoading] = useState(true);
  const [loadError, setLoadError] = useState('');
  const [saving, setSaving] = useState(false);
  const [message, setMessage] = useState('');
  const [success, setSuccess] = useState(false);

  const songId = params.id;

  // Load existing song details from Supabase.
  useEffect(() => {
    let cancelled = false;

    async function loadSong() {
      setLoading(true);
      setLoadError('');

      try {
        if (!songId) {
          throw new Error('Invalid song ID.');
        }

        const supabase = createClient();

        const {
          data: { user },
          error: authError,
        } = await supabase.auth.getUser();

        if (authError || !user) {
          router.replace('/login');
          return;
        }

        const role = user.app_metadata?.role;

        if (
          role !== 'admin' &&
          role !== 'super_admin'
        ) {
          router.replace('/');
          return;
        }

        // Include the new columns once the migration adding them
        // has run; before that, fall back to the old column list
        // (plus artist, which already exists) so editing still works.
        let { data: song, error } = await supabase
          .from('songs')
          .select(
            'title, language, lyrics, lyrics_transliteration, youtube_url, artist, category, chords, musical_key, status'
          )
          .eq('id', songId)
          .single();

        if (error) {
          ({ data: song, error } = await supabase
            .from('songs')
            .select(
              'title, language, lyrics, lyrics_transliteration, youtube_url, artist'
            )
            .eq('id', songId)
            .single());
        }

        if (error) throw error;

        if (!song) {
          throw new Error('Song not found.');
        }

        if (cancelled) return;

        setTitle(song.title ?? '');
        setLanguage(
          song.language === 'en' ? 'en' : 'te'
        );
        setLyrics(song.lyrics ?? '');
        setLyricsTransliteration(
          song.lyrics_transliteration ?? ''
        );
        setYoutubeUrl(song.youtube_url ?? '');

        const loaded = song as LoadedSong;
        setArtist(loaded.artist ?? '');
        setCategory(loaded.category ?? '');
        setChords(loaded.chords ?? '');
        setMusicalKey(loaded.musical_key ?? '');
        setStatus(
          loaded.status === 'draft' ? 'draft' : 'published'
        );
      } catch (error) {
        if (!cancelled) {
          setLoadError(
            error instanceof Error
              ? error.message
              : 'Unable to load song.'
          );
        }
      } finally {
        if (!cancelled) {
          setLoading(false);
        }
      }
    }

    void loadSong();

    return () => {
      cancelled = true;
    };
  }, [songId, router]);

  function markEdited() {
    if (success || message) {
      setSuccess(false);
      setMessage('');
    }
  }

  const titleReady = title.trim().length > 0;
  const lyricsReady = lyrics.trim().length > 0;
  // Transliteration is optional: it only completes its checklist
  // item when filled, and never blocks saving.
  const transliterationReady =
    language === 'en' ||
    lyricsTransliteration.trim().length > 0;

  const readyToSave = titleReady && lyricsReady;

  async function handleSubmit(
    event: FormEvent<HTMLFormElement>
  ) {
    event.preventDefault();

    if (saving) return;

    setSaving(true);
    setMessage('');
    setSuccess(false);

    try {
      if (!songId) {
        throw new Error('Invalid song ID.');
      }

      if (!title.trim()) {
        throw new Error('Please enter the song title.');
      }

      if (!lyrics.trim()) {
        throw new Error('Please enter the song lyrics.');
      }

      // Validate the optional YouTube URL.
      const cleanYoutubeUrl = youtubeUrl.trim();

      if (cleanYoutubeUrl) {
        let parsedUrl: URL;

        try {
          parsedUrl = new URL(cleanYoutubeUrl);
        } catch {
          throw new Error(
            'Please enter a valid YouTube link.'
          );
        }

        const allowedHosts = [
          'youtube.com',
          'www.youtube.com',
          'm.youtube.com',
          'youtu.be',
        ];

        if (
          !['http:', 'https:'].includes(
            parsedUrl.protocol
          ) ||
          !allowedHosts.includes(
            parsedUrl.hostname.toLowerCase()
          )
        ) {
          throw new Error(
            'Please enter a valid YouTube link.'
          );
        }
      }

      const supabase = createClient();

      // Verify admin access before saving.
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
          'You are not authorized to edit songs.'
        );
      }

      const basePayload = {
        title: title.trim(),
        artist: artist.trim() || null,
        language,
        lyrics: lyrics.trim(),
        lyrics_transliteration:
          language === 'te'
            ? lyricsTransliteration.trim() || null
            : null,
        youtube_url: cleanYoutubeUrl || null,
        updated_at: new Date().toISOString(),
      };

      // Update the existing song only.
      let { data: updatedSong, error } = await supabase
        .from('songs')
        .update({
          ...basePayload,
          category: category || null,
          chords: chords.trim() || null,
          musical_key: musicalKey.trim() || null,
          status,
        })
        .eq('id', songId)
        .select('id')
        .maybeSingle();

      // Before the migration adding the new columns has run,
      // retry once without them so saving still works.
      let extraFieldsSkipped = false;

      if (error && isMissingNewColumnError(error)) {
        extraFieldsSkipped = true;
        ({ data: updatedSong, error } = await supabase
          .from('songs')
          .update(basePayload)
          .eq('id', songId)
          .select('id')
          .maybeSingle());
      }

      if (error) throw error;

      if (!updatedSong) {
        throw new Error(
          'Song could not be updated. Check your permissions.'
        );
      }

      setSuccess(true);
      setMessage(
        'Song updated successfully!' +
          (extraFieldsSkipped
            ? ' Note: category, chords, musical key and status need the database update, so those extra fields were not saved.'
            : '')
      );

      router.refresh();
    } catch (error) {
      setSuccess(false);
      setMessage(
        error instanceof Error
          ? error.message
          : 'Unable to update song.'
      );
    } finally {
      setSaving(false);
    }
  }

  // Loading screen inside the shared admin layout.
  if (loading) {
    return (
      <main className="flex min-h-[75vh] items-center justify-center bg-[#FAF6EE] px-5 text-[#2E1537]">
        <div
          role="status"
          className="w-full max-w-md border border-[#DDD2BE] bg-[#FFFDF8] text-[#2E1537] border-t-2 border-t-[#A87F35] p-8 text-center"
        >
          <div className="mx-auto flex justify-center text-[#A87F35]">
            <Music2 size={28} />
          </div>

          <h1 className="mt-5 font-serif text-2xl font-bold">
            Loading Song
          </h1>

          <p className="mt-2 text-sm text-[#5C4A63]">
            Fetching your worship song details...
          </p>

          <LoaderCircle
            size={23}
            className="mx-auto mt-6 animate-spin text-[#A87F35]"
          />
        </div>
      </main>
    );
  }

  // Loading errors.
  if (loadError) {
    return (
      <main className="flex min-h-[75vh] items-center justify-center bg-[#FAF6EE] px-5 text-[#2E1537]">
        <div className="w-full max-w-md border border-[#D8A7A7] bg-[#FFFDF8] p-8 text-center">
          <AlertCircle
            size={32}
            className="mx-auto text-[#9B2C2C]"
          />

          <h1 className="mt-4 font-serif text-2xl font-bold">
            Unable to Load Song
          </h1>

          <p
            role="alert"
            className="mt-3 text-sm text-[#5C4A63]"
          >
            {loadError}
          </p>

          <Link
            href="/admin/songs"
            className="mt-6 inline-flex min-h-[44px] items-center gap-2 bg-[#2E1537] px-4 py-3 text-sm font-semibold text-[#FAF6EE] transition-colors hover:bg-[#43204F] focus-visible:outline-2 focus-visible:outline-offset-2 focus-visible:outline-[#A87F35] px-5"
          >
            <ArrowLeft size={16} />
            Back to Manage Songs
          </Link>
        </div>
      </main>
    );
  }

  return (
    <main className="min-h-screen min-w-0 bg-[#FAF6EE] text-[#2E1537]">
      {/* Header */}
      <header className="border-b border-[#DDD2BE] bg-[#FAF6EE] px-4 py-5 sm:px-7">
        <div className="flex flex-wrap items-center justify-between gap-4">
          <div>
            <nav
              aria-label="Breadcrumb"
              className="flex flex-wrap items-center gap-2 text-[11px] font-medium uppercase tracking-[0.14em] text-[#8A7A68]"
            >
              <Link
                href="/admin"
                className="inline-flex min-h-[40px] items-center gap-1.5 transition-colors hover:text-[#6B2D4F] focus-visible:outline-2 focus-visible:outline-offset-2 focus-visible:outline-[#A87F35]"
              >
                <LayoutDashboard size={13} />
                Dashboard
              </Link>

              <ChevronRight size={13} />

              <Link
                href="/admin/songs"
                className="inline-flex min-h-[40px] items-center gap-1.5 transition-colors hover:text-[#6B2D4F] focus-visible:outline-2 focus-visible:outline-offset-2 focus-visible:outline-[#A87F35]"
              >
                Manage Songs
              </Link>

              <ChevronRight size={13} />

              <span className="font-semibold text-[#A87F35]">
                Edit Song
              </span>
            </nav>

            <h1 className="mt-3 font-serif text-3xl font-bold tracking-tight text-[#2E1537] sm:text-4xl">
              Edit Song
            </h1>

            <p className="mt-1 text-sm text-[#5C4A63]">
              Update your song details and worship lyrics.
            </p>
          </div>

          <Link
            href="/admin/songs"
            className="inline-flex min-h-[44px] items-center gap-2 border border-[#2E1537] px-4 py-3 text-sm font-semibold text-[#2E1537] transition-colors hover:bg-[#F3ECDD] focus-visible:outline-2 focus-visible:outline-offset-2 focus-visible:outline-[#A87F35]"
          >
            <ArrowLeft size={16} />
            Manage Songs
          </Link>
        </div>
      </header>

      <div className="mx-auto max-w-[1180px] space-y-6 px-4 py-6 sm:px-7 sm:py-8">
        {/* Introduction */}
        <section className="border border-[#DDD2BE] bg-[#FFFDF8] text-[#2E1537] border-t-2 border-t-[#A87F35] p-5 sm:p-6">
          <div className="flex items-center gap-4">
            <div className="shrink-0 text-[#A87F35]">
              <Sparkles size={22} />
            </div>

            <div className="min-w-0">
              <p className="text-[11px] font-semibold uppercase tracking-[0.2em] text-[#A87F35]">
                WorshipVerse Song Editor
              </p>

              <h2 className="mt-1.5 font-serif text-xl font-bold tracking-tight sm:text-2xl">
                Every Verse, A Praise.
              </h2>

              <p className="mt-1 text-sm leading-6 text-[#5C4A63]">
                Refine your published worship song while
                keeping its meaning and lyrics intact.
              </p>
            </div>
          </div>
        </section>

        <div className="grid items-start gap-6 xl:grid-cols-[minmax(0,1fr)_280px]">
          {/* Edit form */}
          <form
            onSubmit={handleSubmit}
            className="min-w-0 border border-[#DDD2BE] bg-[#FFFDF8] text-[#2E1537]"
          >
            {/* Song details */}
            <section className="border-b border-[#DDD2BE] p-5 sm:p-7">
              <div className="mb-6 flex items-center gap-3">
                <div className="shrink-0 text-[#A87F35]">
                  <Pencil size={19} />
                </div>

                <div>
                  <h3 className="font-serif text-lg font-bold tracking-tight">
                    Song Details
                  </h3>

                  <p className="mt-1 text-xs text-[#5C4A63]">
                    Edit the song title and language.
                  </p>
                </div>
              </div>

              <div className="space-y-6">
                <div>
                  <label
                    htmlFor="edit-song-title"
                    className="mb-2 block text-[11px] font-semibold uppercase tracking-[0.2em] text-[#5C4A63]"
                  >
                    Song Title
                    <span className="ml-1 text-[#9B2C2C]">*</span>
                  </label>

                  <input
                    id="edit-song-title"
                    type="text"
                    required
                    value={title}
                    onChange={(event) => {
                      markEdited();
                      setTitle(event.target.value);
                    }}
                    placeholder="Enter the worship song title"
                    className={inputClass}
                  />
                </div>

                <div>
                  <p
                    id="edit-language-label"
                    className="mb-3 text-[11px] font-semibold uppercase tracking-[0.2em] text-[#5C4A63]"
                  >
                    Song Language
                    <span className="ml-1 text-[#9B2C2C]">*</span>
                  </p>

                  <div
                    role="group"
                    aria-labelledby="edit-language-label"
                    className="grid grid-cols-2 gap-3"
                  >
                    <button
                      type="button"
                      onClick={() => {
                        markEdited();
                        setLanguage('te');
                      }}
                      aria-pressed={language === 'te'}
                      className={`min-h-[44px] border p-4 text-left transition-colors focus-visible:outline-2 focus-visible:outline-offset-2 focus-visible:outline-[#A87F35] ${
                        language === 'te'
                          ? 'border-[#2E1537] bg-[#2E1537] text-[#FAF6EE]'
                          : 'border-[#DDD2BE] bg-[#FFFDF8] text-[#2E1537] hover:border-[#A87F35] hover:bg-[#F3ECDD]'
                      }`}
                    >
                      <Languages
                        size={19}
                        className={
                          language === 'te'
                            ? 'text-[#D8B66C]'
                            : 'text-[#A87F35]'
                        }
                      />

                      <span className="mt-3 block text-sm font-bold">
                        తెలుగు
                      </span>

                      <span className="mt-1 block text-xs opacity-70">
                        Telugu
                      </span>
                    </button>

                    <button
                      type="button"
                      onClick={() => {
                        markEdited();
                        setLanguage('en');
                      }}
                      aria-pressed={language === 'en'}
                      className={`min-h-[44px] border p-4 text-left transition-colors focus-visible:outline-2 focus-visible:outline-offset-2 focus-visible:outline-[#A87F35] ${
                        language === 'en'
                          ? 'border-[#2E1537] bg-[#2E1537] text-[#FAF6EE]'
                          : 'border-[#DDD2BE] bg-[#FFFDF8] text-[#2E1537] hover:border-[#A87F35] hover:bg-[#F3ECDD]'
                      }`}
                    >
                      <Languages
                        size={19}
                        className={
                          language === 'en'
                            ? 'text-[#D8B66C]'
                            : 'text-[#A87F35]'
                        }
                      />

                      <span className="mt-3 block text-sm font-bold">
                        English
                      </span>

                      <span className="mt-1 block text-xs opacity-70">
                        English Songs
                      </span>
                    </button>
                  </div>
                </div>

                <div className="grid gap-6 sm:grid-cols-2">
                  <div>
                    <label
                      htmlFor="edit-song-artist"
                      className="mb-2 block text-[11px] font-semibold uppercase tracking-[0.2em] text-[#5C4A63]"
                    >
                      Artist
                      <span className="ml-2 text-[10px] font-normal tracking-[0.14em] text-[#8A7A68] normal-case">
                        Optional
                      </span>
                    </label>

                    <input
                      id="edit-song-artist"
                      type="text"
                      value={artist}
                      onChange={(event) => {
                        markEdited();
                        setArtist(event.target.value);
                      }}
                      placeholder="Singer or writer name"
                      className={inputClass}
                    />
                  </div>

                  <div>
                    <label
                      htmlFor="edit-song-category"
                      className="mb-2 block text-[11px] font-semibold uppercase tracking-[0.2em] text-[#5C4A63]"
                    >
                      Category
                      <span className="ml-2 text-[10px] font-normal tracking-[0.14em] text-[#8A7A68] normal-case">
                        Optional
                      </span>
                    </label>

                    <select
                      id="edit-song-category"
                      value={category}
                      onChange={(event) => {
                        markEdited();
                        setCategory(event.target.value);
                      }}
                      className={inputClass}
                    >
                      <option value="">No category</option>
                      {category &&
                        !CATEGORIES.includes(category) && (
                          <option value={category}>
                            {category}
                          </option>
                        )}
                      {CATEGORIES.map((option) => (
                        <option key={option} value={option}>
                          {option}
                        </option>
                      ))}
                    </select>
                  </div>

                  <div>
                    <label
                      htmlFor="edit-song-musical-key"
                      className="mb-2 block text-[11px] font-semibold uppercase tracking-[0.2em] text-[#5C4A63]"
                    >
                      Musical Key
                      <span className="ml-2 text-[10px] font-normal tracking-[0.14em] text-[#8A7A68] normal-case">
                        Optional
                      </span>
                    </label>

                    <input
                      id="edit-song-musical-key"
                      type="text"
                      value={musicalKey}
                      onChange={(event) => {
                        markEdited();
                        setMusicalKey(event.target.value);
                      }}
                      placeholder="e.g. G, D, Am"
                      className={inputClass}
                    />
                  </div>

                  <div>
                    <label
                      htmlFor="edit-song-status"
                      className="mb-2 block text-[11px] font-semibold uppercase tracking-[0.2em] text-[#5C4A63]"
                    >
                      Status
                    </label>

                    <select
                      id="edit-song-status"
                      value={status}
                      onChange={(event) => {
                        markEdited();
                        setStatus(
                          event.target.value as SongStatus
                        );
                      }}
                      className={inputClass}
                    >
                      <option value="published">
                        Published
                      </option>
                      <option value="draft">Draft</option>
                    </select>
                  </div>
                </div>
              </div>
            </section>

            {/* Lyrics section */}
            <section className="border-b border-[#DDD2BE] p-5 sm:p-7">
              <div className="mb-6 flex items-center gap-3">
                <div className="shrink-0 text-[#A87F35]">
                  <FileText size={19} />
                </div>

                <div>
                  <h3 className="font-serif text-lg font-bold tracking-tight">
                    Song Lyrics
                  </h3>

                  <p className="mt-1 text-xs text-[#5C4A63]">
                    Update lyrics while preserving verse formatting.
                  </p>
                </div>
              </div>

              <div className="space-y-6">
                <div>
                  <label
                    htmlFor="edit-song-lyrics"
                    className="mb-2 block text-[11px] font-semibold uppercase tracking-[0.2em] text-[#5C4A63]"
                  >
                    {language === 'te'
                      ? 'Telugu Lyrics'
                      : 'English Lyrics'}

                    <span className="ml-1 text-[#9B2C2C]">*</span>
                  </label>

                  <textarea
                    id="edit-song-lyrics"
                    required
                    rows={12}
                    value={lyrics}
                    onChange={(event) => {
                      markEdited();
                      setLyrics(event.target.value);
                    }}
                    placeholder={
                      language === 'te'
                        ? 'ఇక్కడ పాట సాహిత్యాన్ని నమోదు చేయండి...'
                        : 'Enter the original song lyrics...'
                    }
                    className={textareaClass}
                  />

                  <div className="mt-2 flex flex-wrap items-center justify-between gap-2 text-xs text-[#8A7A68]">
                    <span>
                      Preserve the original line breaks.
                    </span>

                    <span>
                      {lyrics.length} characters
                    </span>
                  </div>
                </div>

                {language === 'te' && (
                  <div>
                    <label
                      htmlFor="edit-song-transliteration"
                      className="mb-2 block text-[11px] font-semibold uppercase tracking-[0.2em] text-[#5C4A63]"
                    >
                      English Transliteration
                      <span className="ml-2 text-[10px] font-normal tracking-[0.14em] text-[#8A7A68] normal-case">
                        Optional
                      </span>
                    </label>

                    <p className="mb-3 text-xs leading-5 text-[#5C4A63]">
                      Enter the same Telugu lyrics using
                      English letters. Do not translate
                      them into English.
                    </p>

                    <textarea
                      id="edit-song-transliteration"
                      rows={12}
                      value={lyricsTransliteration}
                      onChange={(event) => {
                        markEdited();
                        setLyricsTransliteration(
                          event.target.value
                        );
                      }}
                      placeholder={
                        'Example:\nYesu Naa Rakshakudu\nNannu Preminchina Devudu'
                      }
                      className={textareaClass}
                    />

                    <p className="mt-2 text-xs text-[#8A7A68]">
                      Keep the same line breaks as the
                      Telugu lyrics.
                    </p>
                  </div>
                )}

                <div>
                  <label
                    htmlFor="edit-song-chords"
                    className="mb-2 block text-[11px] font-semibold uppercase tracking-[0.2em] text-[#5C4A63]"
                  >
                    Chords
                    <span className="ml-2 text-[10px] font-normal tracking-[0.14em] text-[#8A7A68] normal-case">
                      Optional
                    </span>
                  </label>

                  <textarea
                    id="edit-song-chords"
                    rows={8}
                    value={chords}
                    onChange={(event) => {
                      markEdited();
                      setChords(event.target.value);
                    }}
                    placeholder={
                      '[G] Amazing grace, how [C] sweet the [G] sound'
                    }
                    className={`${textareaClass} font-mono`}
                  />

                  <p className="mt-2 text-xs text-[#8A7A68]">
                    Write chords in brackets above or within
                    the lyric lines.
                  </p>
                </div>
              </div>
            </section>

            {/* YouTube section */}
            <section className="border-b border-[#DDD2BE] p-5 sm:p-7">
              <div className="mb-5 flex items-center gap-3">
                <div className="shrink-0 text-[#A87F35]">
                  <Video size={20} />
                </div>

                <div>
                  <h3 className="font-serif text-lg font-bold tracking-tight">
                    YouTube Video
                  </h3>

                  <p className="mt-1 text-xs text-[#5C4A63]">
                    Update the associated video link.
                  </p>
                </div>
              </div>

              <label
                htmlFor="edit-song-youtube"
                className="mb-2 block text-[11px] font-semibold uppercase tracking-[0.2em] text-[#5C4A63]"
              >
                YouTube Link

                <span className="ml-2 text-[10px] font-normal tracking-[0.14em] text-[#8A7A68] normal-case">
                  Optional
                </span>
              </label>

              <input
                id="edit-song-youtube"
                type="url"
                value={youtubeUrl}
                onChange={(event) => {
                  markEdited();
                  setYoutubeUrl(event.target.value);
                }}
                placeholder="https://www.youtube.com/watch?v=..."
                className={inputClass}
              />

              <p className="mt-2 text-xs text-[#8A7A68]">
                Leave this empty to remove an existing video link.
              </p>
            </section>

            {/* Save section */}
            <section className="space-y-5 p-5 sm:p-7">
              {message && (
                <div
                  role={success ? 'status' : 'alert'}
                  className={`flex items-start gap-3 border p-4 text-sm ${
                    success
                      ? 'border-[#A87F35] bg-[#F3ECDD] text-[#2E1537]'
                      : 'border-[#D8A7A7] bg-[#F9EFEA] text-[#9B2C2C]'
                  }`}
                >
                  {success ? (
                    <CheckCircle2
                      size={19}
                      className="shrink-0"
                    />
                  ) : (
                    <AlertCircle
                      size={19}
                      className="shrink-0"
                    />
                  )}

                  <div>
                    <p className="font-semibold">
                      {success
                        ? 'Changes saved'
                        : 'Unable to save'}
                    </p>

                    <p className="mt-1">
                      {message}
                    </p>

                    {success && (
                      <Link
                        href="/admin/songs"
                        className="mt-1 inline-flex min-h-[40px] items-center font-semibold text-[#6B2D4F] underline underline-offset-4 focus-visible:outline-2 focus-visible:outline-offset-2 focus-visible:outline-[#A87F35]"
                      >
                        Return to Manage Songs
                      </Link>
                    )}
                  </div>
                </div>
              )}

              <div className="flex flex-wrap items-center gap-3">
                <button
                  type="submit"
                  disabled={saving}
                  className="inline-flex min-h-[48px] flex-1 items-center justify-center gap-2 bg-[#2E1537] px-5 py-3.5 text-sm font-semibold text-[#FAF6EE] transition-colors hover:bg-[#43204F] disabled:cursor-not-allowed disabled:opacity-60 focus-visible:outline-2 focus-visible:outline-offset-2 focus-visible:outline-[#A87F35]"
                >
                  {saving ? (
                    <>
                      <LoaderCircle
                        size={18}
                        className="animate-spin"
                      />
                      Saving Changes...
                    </>
                  ) : (
                    <>
                      <Save size={18} />
                      Save Changes
                    </>
                  )}
                </button>

                <Link
                  href="/admin/songs"
                  className="inline-flex min-h-[48px] items-center justify-center border border-[#2E1537] px-5 py-3.5 text-center text-sm font-semibold text-[#2E1537] transition-colors hover:bg-[#F3ECDD] focus-visible:outline-2 focus-visible:outline-offset-2 focus-visible:outline-[#A87F35]"
                >
                  Cancel
                </Link>
              </div>

              <p className="text-center text-xs text-[#8A7A68]">
                Changes are saved only when you click Save Changes.
              </p>
            </section>
          </form>

          {/* Sidebar preview */}
          <aside className="min-w-0 space-y-4">
            <div className="border border-[#DDD2BE] bg-[#FFFDF8] text-[#2E1537] border-t-2 border-t-[#A87F35] p-5">
              <div className="flex items-center gap-2 text-[#A87F35]">
                <BookOpen size={17} />

                <h3 className="font-serif text-base font-bold text-[#2E1537]">
                  Song Preview
                </h3>
              </div>

              <p className="mt-2 text-xs text-[#5C4A63]">
                Preview your changes before saving.
              </p>

              <div className="mt-5 border border-[#DDD2BE] bg-[#FAF6EE] p-4">
                <div className="text-[#A87F35]">
                  <Music2 size={22} />
                </div>

                <h4 className="mt-3 font-serif text-base leading-snug font-bold break-words">
                  {title.trim() || 'Your song title'}
                </h4>

                <span className="mt-2 inline-block border border-[#DDD2BE] bg-[#F3ECDD] px-2.5 py-1 text-[10px] font-semibold uppercase tracking-[0.14em] text-[#6B2D4F]">
                  {language === 'te'
                    ? 'తెలుగు · Telugu'
                    : 'English'}
                </span>

                {status === 'draft' && (
                  <span className="mt-2 ml-2 inline-block border border-[#6B2D4F] bg-[#6B2D4F] px-2.5 py-1 text-[10px] font-semibold uppercase tracking-[0.14em] text-[#FAF6EE]">
                    Draft
                  </span>
                )}

                {(artist.trim() || category) && (
                  <p className="mt-2 text-xs text-[#5C4A63]">
                    {[artist.trim(), category]
                      .filter(Boolean)
                      .join(' · ')}
                  </p>
                )}

                <p className="mt-4 line-clamp-6 text-xs leading-6 break-words whitespace-pre-line text-[#5C4A63]">
                  {lyrics.trim() ||
                    'Your song lyrics will appear here.'}
                </p>
              </div>
            </div>

            {/* Checklist */}
            <div className="border border-[#DDD2BE] bg-[#FFFDF8] text-[#2E1537] p-5">
              <div className="flex items-center gap-2 text-[#A87F35]">
                <ShieldCheck size={17} />

                <h3 className="font-serif text-base font-bold text-[#2E1537]">
                  Editing Checklist
                </h3>
              </div>

              <div className="mt-5 space-y-4">
                {[
                  {
                    label: 'Song title',
                    complete: titleReady,
                  },
                  {
                    label: 'Original lyrics',
                    complete: lyricsReady,
                  },
                  {
                    label:
                      language === 'te'
                        ? 'English transliteration (optional)'
                        : 'Language selected',
                    complete: transliterationReady,
                  },
                ].map((item) => (
                  <div
                    key={item.label}
                    className="flex items-center gap-3"
                  >
                    <CheckCircle2
                      size={17}
                      className={
                        item.complete
                          ? 'text-[#A87F35]'
                          : 'text-[#DDD2BE]'
                      }
                    />

                    <span
                      className={`text-xs ${
                        item.complete
                          ? 'text-[#2E1537]'
                          : 'text-[#8A7A68]'
                      }`}
                    >
                      {item.label}
                    </span>
                  </div>
                ))}
              </div>

              <div className="mt-5 border-t border-[#DDD2BE] pt-4">
                <p className="text-xs font-semibold text-[#6B2D4F]">
                  {readyToSave
                    ? 'Required fields complete'
                    : 'Complete required fields'}
                </p>

                <p className="mt-1 text-xs leading-5 text-[#5C4A63]">
                  Review your changes before saving.
                </p>
              </div>
            </div>

            {/* Security information */}
            <div className="border border-[#DDD2BE] bg-[#FFFDF8] text-[#2E1537] p-5">
              <div className="flex items-center gap-2 text-[#A87F35]">
                <CalendarCheck size={17} />

                <h3 className="font-serif text-base font-bold text-[#2E1537]">
                  Song Management
                </h3>
              </div>

              <p className="mt-3 text-xs leading-6 text-[#5C4A63]">
                Saving updates the existing song in
                WorshipVerse. It does not create a
                duplicate entry.
              </p>
            </div>
          </aside>
        </div>
      </div>
    </main>
  );
}
