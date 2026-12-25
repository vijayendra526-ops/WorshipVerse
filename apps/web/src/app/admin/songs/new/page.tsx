
'use client';

import { useState, type FormEvent } from 'react';
import Link from 'next/link';
import { createClient } from '@/lib/supabase/client';
import {
  LayoutDashboard,
  ChevronRight,
  Music2,
  CirclePlus,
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

/**
 * True when an insert failed only because the category / chords /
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

const textAreaClass =
  'w-full resize-y border border-[#C9B995] bg-[#FFFDF8] px-4 py-3.5 text-sm leading-7 text-[#2E1537] transition-colors outline-none placeholder:text-[#8A7A68] focus:border-[#2E1537] focus:ring-2 focus:ring-[#A87F35]/40';

export default function NewSongPage() {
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

  const [loading, setLoading] = useState(false);
  const [message, setMessage] = useState('');
  const [success, setSuccess] = useState(false);

  const titleReady = title.trim().length > 0;
  const lyricsReady = lyrics.trim().length > 0;
  // Transliteration is optional: it only completes its checklist
  // item when filled, and never blocks publishing.
  const transliterationReady =
    language === 'en' ||
    lyricsTransliteration.trim().length > 0;

  const readyToPublish = titleReady && lyricsReady;

  function handleSubmit(
    event: FormEvent<HTMLFormElement>
  ) {
    event.preventDefault();
    void saveSong(status);
  }

  async function saveSong(statusToSave: SongStatus) {
    if (loading) return;

    setMessage('');
    setSuccess(false);

    if (!readyToPublish) {
      setMessage(
        'Please complete all required fields before saving.'
      );
      return;
    }

    setLoading(true);

    try {
      const supabase = createClient();

      const {
        data: { user },
        error: userError,
      } = await supabase.auth.getUser();

      if (userError || !user) {
        throw new Error('Please sign in again.');
      }

      const role = user.app_metadata?.role;

      if (
        role !== 'admin' &&
        role !== 'super_admin'
      ) {
        throw new Error(
          'You are not authorized to publish songs.'
        );
      }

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
        created_by: user.id,
      };

      let { error } = await supabase.from('songs').insert({
        ...basePayload,
        category: category || null,
        chords: chords.trim() || null,
        musical_key: musicalKey.trim() || null,
        status: statusToSave,
      });

      // Before the migration adding the new columns has run,
      // retry once without them so publishing still works.
      let extraFieldsSkipped = false;

      if (error && isMissingNewColumnError(error)) {
        extraFieldsSkipped = true;
        ({ error } = await supabase
          .from('songs')
          .insert(basePayload));
      }

      if (error) {
        throw error;
      }

      setSuccess(true);
      setMessage(
        (statusToSave === 'draft' && !extraFieldsSkipped
          ? 'Your song has been saved as a draft.'
          : 'Your worship song has been published successfully!') +
          (extraFieldsSkipped
            ? ' Note: category, chords, musical key and status need the database update, so those extra fields were not saved.'
            : '')
      );

      setTitle('');
      setLanguage('te');
      setLyrics('');
      setLyricsTransliteration('');
      setYoutubeUrl('');
      setArtist('');
      setCategory('');
      setMusicalKey('');
      setChords('');
      setStatus('published');
    } catch (error) {
      setSuccess(false);
      setMessage(
        error instanceof Error
          ? error.message
          : 'Unable to save song.'
      );
    } finally {
      setLoading(false);
    }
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
                Publish Song
              </span>
            </nav>

            <h1 className="mt-3 font-serif text-3xl font-bold tracking-tight text-[#2E1537] sm:text-4xl">
              Publish New Song
            </h1>

            <p className="mt-1 text-sm text-[#5C4A63]">
              Add another song of praise to your worship library.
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
                WorshipVerse Studio
              </p>

              <h2 className="mt-1.5 font-serif text-xl font-bold tracking-tight sm:text-2xl">
                Every Song, A Prayer.
              </h2>

              <p className="mt-1 text-sm leading-6 text-[#5C4A63]">
                Share meaningful worship lyrics with your community.
              </p>
            </div>
          </div>
        </section>

        <div className="grid items-start gap-6 xl:grid-cols-[minmax(0,1fr)_280px]">
          {/* Main publishing form */}
          <form
            onSubmit={handleSubmit}
            className="min-w-0 border border-[#DDD2BE] bg-[#FFFDF8] text-[#2E1537]"
          >
            {/* Song details */}
            <section className="border-b border-[#DDD2BE] p-5 sm:p-7">
              <div className="mb-6 flex items-center gap-3">
                <div className="shrink-0 text-[#A87F35]">
                  <Music2 size={19} />
                </div>

                <div>
                  <h3 className="font-serif text-lg font-bold tracking-tight">
                    Song Details
                  </h3>

                  <p className="mt-1 text-xs text-[#5C4A63]">
                    Enter the basic information for your song.
                  </p>
                </div>
              </div>

              <div className="space-y-6">
                <div>
                  <label
                    htmlFor="song-title"
                    className="mb-2 block text-[11px] font-semibold uppercase tracking-[0.2em] text-[#5C4A63]"
                  >
                    Song Title
                    <span className="ml-1 text-[#9B2C2C]">
                      *
                    </span>
                  </label>

                  <input
                    id="song-title"
                    type="text"
                    required
                    value={title}
                    onChange={(event) =>
                      setTitle(event.target.value)
                    }
                    placeholder="Enter worship song title"
                    className={inputClass}
                  />

                  <p className="mt-2 text-xs text-[#8A7A68]">
                    Use the original title of the song.
                  </p>
                </div>

                <div>
                  <p
                    id="song-language-label"
                    className="mb-3 text-[11px] font-semibold uppercase tracking-[0.2em] text-[#5C4A63]"
                  >
                    Song Language
                    <span className="ml-1 text-[#9B2C2C]">
                      *
                    </span>
                  </p>

                  <div
                    role="group"
                    aria-labelledby="song-language-label"
                    className="grid grid-cols-2 gap-3"
                  >
                    <button
                      type="button"
                      onClick={() => setLanguage('te')}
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
                      onClick={() => setLanguage('en')}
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
                        English songs
                      </span>
                    </button>
                  </div>
                </div>

                <div className="grid gap-6 sm:grid-cols-2">
                  <div>
                    <label
                      htmlFor="song-artist"
                      className="mb-2 block text-[11px] font-semibold uppercase tracking-[0.2em] text-[#5C4A63]"
                    >
                      Artist
                      <span className="ml-2 text-[10px] font-normal tracking-[0.14em] text-[#8A7A68] normal-case">
                        Optional
                      </span>
                    </label>

                    <input
                      id="song-artist"
                      type="text"
                      value={artist}
                      onChange={(event) =>
                        setArtist(event.target.value)
                      }
                      placeholder="Singer or writer name"
                      className={inputClass}
                    />
                  </div>

                  <div>
                    <label
                      htmlFor="song-category"
                      className="mb-2 block text-[11px] font-semibold uppercase tracking-[0.2em] text-[#5C4A63]"
                    >
                      Category
                      <span className="ml-2 text-[10px] font-normal tracking-[0.14em] text-[#8A7A68] normal-case">
                        Optional
                      </span>
                    </label>

                    <select
                      id="song-category"
                      value={category}
                      onChange={(event) =>
                        setCategory(event.target.value)
                      }
                      className={inputClass}
                    >
                      <option value="">No category</option>
                      {CATEGORIES.map((option) => (
                        <option key={option} value={option}>
                          {option}
                        </option>
                      ))}
                    </select>
                  </div>

                  <div>
                    <label
                      htmlFor="song-musical-key"
                      className="mb-2 block text-[11px] font-semibold uppercase tracking-[0.2em] text-[#5C4A63]"
                    >
                      Musical Key
                      <span className="ml-2 text-[10px] font-normal tracking-[0.14em] text-[#8A7A68] normal-case">
                        Optional
                      </span>
                    </label>

                    <input
                      id="song-musical-key"
                      type="text"
                      value={musicalKey}
                      onChange={(event) =>
                        setMusicalKey(event.target.value)
                      }
                      placeholder="e.g. G, D, Am"
                      className={inputClass}
                    />
                  </div>

                  <div>
                    <label
                      htmlFor="song-status"
                      className="mb-2 block text-[11px] font-semibold uppercase tracking-[0.2em] text-[#5C4A63]"
                    >
                      Status
                    </label>

                    <select
                      id="song-status"
                      value={status}
                      onChange={(event) =>
                        setStatus(
                          event.target.value as SongStatus
                        )
                      }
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

            {/* Lyrics */}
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
                    Keep the original verses and line breaks.
                  </p>
                </div>
              </div>

              <div className="space-y-6">
                <div>
                  <label
                    htmlFor="song-lyrics"
                    className="mb-2 block text-[11px] font-semibold uppercase tracking-[0.2em] text-[#5C4A63]"
                  >
                    {language === 'te'
                      ? 'Telugu Lyrics'
                      : 'English Lyrics'}

                    <span className="ml-1 text-[#9B2C2C]">
                      *
                    </span>
                  </label>

                  <textarea
                    id="song-lyrics"
                    required
                    rows={12}
                    value={lyrics}
                    onChange={(event) =>
                      setLyrics(event.target.value)
                    }
                    placeholder={
                      language === 'te'
                        ? 'ఇక్కడ పూర్తి పాట సాహిత్యాన్ని నమోదు చేయండి...'
                        : 'Enter the complete song lyrics here...'
                    }
                    className={textAreaClass}
                  />

                  <div className="mt-2 flex justify-between gap-3 text-xs text-[#8A7A68]">
                    <span>
                      Preserve verses and line breaks.
                    </span>

                    <span>
                      {lyrics.length} characters
                    </span>
                  </div>
                </div>

                {language === 'te' && (
                  <div>
                    <label
                      htmlFor="song-transliteration"
                      className="mb-2 block text-[11px] font-semibold uppercase tracking-[0.2em] text-[#5C4A63]"
                    >
                      English Transliteration
                      <span className="ml-2 text-[10px] font-normal tracking-[0.14em] text-[#8A7A68] normal-case">
                        Optional
                      </span>
                    </label>

                    <p className="mb-3 text-xs leading-5 text-[#5C4A63]">
                      Write the same Telugu lyrics using
                      English letters. This is transliteration,
                      not translation.
                    </p>

                    <textarea
                      id="song-transliteration"
                      rows={12}
                      value={lyricsTransliteration}
                      onChange={(event) =>
                        setLyricsTransliteration(
                          event.target.value
                        )
                      }
                      placeholder={
                        'Enter Telugu lyrics in English letters...\n\nExample:\nNee prema chaalunu\nNee krupa chaalunu'
                      }
                      className={textAreaClass}
                    />

                    <p className="mt-2 text-xs text-[#8A7A68]">
                      Keep the same verse structure as the
                      original Telugu lyrics.
                    </p>
                  </div>
                )}

                <div>
                  <label
                    htmlFor="song-chords"
                    className="mb-2 block text-[11px] font-semibold uppercase tracking-[0.2em] text-[#5C4A63]"
                  >
                    Chords
                    <span className="ml-2 text-[10px] font-normal tracking-[0.14em] text-[#8A7A68] normal-case">
                      Optional
                    </span>
                  </label>

                  <textarea
                    id="song-chords"
                    rows={8}
                    value={chords}
                    onChange={(event) =>
                      setChords(event.target.value)
                    }
                    placeholder={
                      '[G] Amazing grace, how [C] sweet the [G] sound'
                    }
                    className={`${textAreaClass} font-mono`}
                  />

                  <p className="mt-2 text-xs text-[#8A7A68]">
                    Write chords in brackets above or within
                    the lyric lines.
                  </p>
                </div>
              </div>
            </section>

            {/* YouTube link */}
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
                    Optional song video reference.
                  </p>
                </div>
              </div>

              <label
                htmlFor="song-youtube"
                className="mb-2 block text-[11px] font-semibold uppercase tracking-[0.2em] text-[#5C4A63]"
              >
                Video URL
                <span className="ml-2 text-[10px] font-normal tracking-[0.14em] text-[#8A7A68] normal-case">
                  Optional
                </span>
              </label>

              <input
                id="song-youtube"
                type="url"
                value={youtubeUrl}
                onChange={(event) =>
                  setYoutubeUrl(event.target.value)
                }
                placeholder="https://www.youtube.com/watch?v=..."
                className={inputClass}
              />

              <p className="mt-2 text-xs text-[#8A7A68]">
                You can leave this blank and add a video
                later.
              </p>
            </section>

            {/* Publishing feedback */}
            <div className="space-y-5 p-5 sm:p-7">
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
                        ? 'Song saved'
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
                        View Song Library
                      </Link>
                    )}
                  </div>
                </div>
              )}

              <div className="flex flex-wrap items-center gap-3">
                <button
                  type="submit"
                  disabled={loading}
                  className="inline-flex min-h-[48px] flex-1 items-center justify-center gap-2 bg-[#2E1537] px-5 py-3.5 text-sm font-semibold text-[#FAF6EE] transition-colors hover:bg-[#43204F] disabled:cursor-not-allowed disabled:opacity-60 focus-visible:outline-2 focus-visible:outline-offset-2 focus-visible:outline-[#A87F35]"
                >
                  {loading ? (
                    <>
                      <LoaderCircle
                        size={18}
                        className="animate-spin"
                      />
                      Saving...
                    </>
                  ) : (
                    <>
                      <CirclePlus size={18} />
                      {status === 'published'
                        ? 'Publish Song'
                        : 'Save Draft'}
                    </>
                  )}
                </button>

                <button
                  type="button"
                  disabled={loading}
                  onClick={() => void saveSong('draft')}
                  className="inline-flex min-h-[48px] items-center justify-center border border-[#A87F35] px-5 py-3.5 text-center text-sm font-semibold text-[#6B2D4F] transition-colors hover:bg-[#F3ECDD] disabled:cursor-not-allowed disabled:opacity-60 focus-visible:outline-2 focus-visible:outline-offset-2 focus-visible:outline-[#A87F35]"
                >
                  Save as Draft
                </button>

                <Link
                  href="/admin/songs"
                  className="inline-flex min-h-[48px] items-center justify-center border border-[#2E1537] px-5 py-3.5 text-center text-sm font-semibold text-[#2E1537] transition-colors hover:bg-[#F3ECDD] focus-visible:outline-2 focus-visible:outline-offset-2 focus-visible:outline-[#A87F35]"
                >
                  Cancel
                </Link>
              </div>

              <p className="text-center text-xs text-[#8A7A68]">
                Required fields are marked with *.
              </p>
            </div>
          </form>

          {/* Preview and publishing guidance */}
          <aside className="min-w-0 space-y-4">
            <div className="border border-[#DDD2BE] bg-[#FFFDF8] text-[#2E1537] border-t-2 border-t-[#A87F35] p-5">
              <div className="flex items-center gap-2 text-[#A87F35]">
                <BookOpen size={17} />

                <h3 className="font-serif text-base font-bold text-[#2E1537]">
                  Song Preview
                </h3>
              </div>

              <p className="mt-2 text-xs text-[#5C4A63]">
                A quick overview of your song details.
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

                <p className="mt-4 line-clamp-5 text-xs leading-6 break-words whitespace-pre-line text-[#5C4A63]">
                  {lyrics.trim() ||
                    'Your worship song lyrics will appear here as you type.'}
                </p>
              </div>
            </div>

            <div className="border border-[#DDD2BE] bg-[#FFFDF8] text-[#2E1537] p-5">
              <div className="flex items-center gap-2 text-[#A87F35]">
                <ShieldCheck size={17} />

                <h3 className="font-serif text-base font-bold text-[#2E1537]">
                  Publishing Checklist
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
                  {readyToPublish
                    ? status === 'draft'
                      ? 'Ready to save as draft'
                      : 'Ready to publish'
                    : 'Complete the required fields'}
                </p>

                <p className="mt-1 text-xs leading-5 text-[#5C4A63]">
                  {readyToPublish
                    ? 'Your song details are ready for submission.'
                    : 'Your song will be ready once all required information is entered.'}
                </p>
              </div>
            </div>

            <p className="px-2 text-center font-serif text-[11px] leading-5 text-[#8A7A68] italic">
              WorshipVerse · Every Song, A Prayer.
            </p>
          </aside>
        </div>
      </div>
    </main>
  );
}
