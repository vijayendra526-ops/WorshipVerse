
import { redirect } from 'next/navigation';
import Link from 'next/link';
import { connection } from 'next/server';
import { createClient } from '@/lib/supabase/server';
import SongManager from './SongManager';
import {
  Music2,
  CirclePlus,
  LayoutDashboard,
  ChevronRight,
  Library,
  ShieldCheck,
} from 'lucide-react';

export const instant = false;

export default async function ManageSongsPage() {
  await connection();

  const supabase = await createClient();

  const {
    data: { user },
    error: authError,
  } = await supabase.auth.getUser();

  if (authError || !user) redirect('/login');

  const role = user.app_metadata?.role;

  if (role !== 'admin' && role !== 'super_admin') {
    redirect('/');
  }

  // Include status/category once the migration adding them has run.
  // Before that, fall back to the old column list so this page keeps
  // working, defaulting every song to published with no category.
  const extended = await supabase
    .from('songs')
    .select('id, title, language, youtube_url, created_at, status, category')
    .order('created_at', { ascending: false });

  let songs = extended.data
    ? extended.data.map((song) => ({
        ...song,
        status: song.status ?? 'published',
        category: song.category ?? null,
      }))
    : null;
  let error = extended.error;

  if (error) {
    const fallback = await supabase
      .from('songs')
      .select('id, title, language, youtube_url, created_at')
      .order('created_at', { ascending: false });

    error = fallback.error;
    songs = fallback.data
      ? fallback.data.map((song) => ({
          ...song,
          status: 'published' as const,
          category: null,
        }))
      : null;
  }

  const total = songs?.length ?? 0;
  const telugu = songs?.filter((song) => song.language === 'te').length ?? 0;
  const english = songs?.filter((song) => song.language === 'en').length ?? 0;

  return (
    <main className="min-h-screen min-w-0 bg-[#FAF6EE] text-[#2E1537]">
      {/* Page header */}
      <header className="border-b border-[#DDD2BE] bg-[#FAF6EE] px-4 py-5 sm:px-7">
        <div className="flex flex-wrap items-center justify-between gap-4">
          <div className="min-w-0">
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

              <span className="font-semibold text-[#A87F35]">
                Manage Songs
              </span>
            </nav>

            <h1 className="mt-3 font-serif text-3xl font-bold tracking-tight text-[#2E1537] sm:text-4xl">
              Manage Songs
            </h1>

            <p className="mt-1 text-sm text-[#5C4A63]">
              Organize, search and manage your worship library.
            </p>
          </div>

          <Link
            href="/admin/songs/new"
            className="inline-flex min-h-[44px] items-center gap-2 bg-[#2E1537] px-4 py-3 text-sm font-semibold text-[#FAF6EE] transition-colors hover:bg-[#43204F] focus-visible:outline-2 focus-visible:outline-offset-2 focus-visible:outline-[#A87F35] shrink-0"
          >
            <CirclePlus size={17} />
            Publish Song
          </Link>
        </div>
      </header>

      <div className="mx-auto max-w-[1180px] space-y-6 px-4 py-6 sm:px-7 sm:py-8">
        {/* Introduction */}
        <section className="border border-[#DDD2BE] bg-[#FFFDF8] text-[#2E1537] border-t-2 border-t-[#A87F35] p-5 sm:p-6">
          <div className="flex items-start gap-4">
            <div className="shrink-0 pt-1 text-[#A87F35]">
              <Music2 size={23} />
            </div>

            <div>
              <p className="text-[11px] font-semibold uppercase tracking-[0.2em] text-[#A87F35]">
                WorshipVerse Library
              </p>

              <h2 className="mt-2 font-serif text-xl font-bold tracking-tight">
                Your Worship Collection
              </h2>

              <p className="mt-2 max-w-2xl text-sm leading-7 text-[#5C4A63]">
                Manage your Telugu and English songs from one place.
                Use the tools below to search and organize your collection.
              </p>
            </div>
          </div>
        </section>

        {/* Overview */}
        {!error && (
          <section className="grid gap-px border border-[#DDD2BE] bg-[#DDD2BE] sm:grid-cols-3">
            {[
              {
                label: 'Total Songs',
                value: total,
                icon: Library,
              },
              {
                label: 'Telugu Songs',
                value: telugu,
                icon: Music2,
              },
              {
                label: 'English Songs',
                value: english,
                icon: Music2,
              },
            ].map((stat) => {
              const Icon = stat.icon;

              return (
                <div
                  key={stat.label}
                  className="bg-[#FFFDF8] p-5 text-[#2E1537]"
                >

                  <div className="flex items-start justify-between gap-3">
                    <div>
                      <p className="text-[11px] font-semibold uppercase tracking-[0.2em] text-[#A87F35]">
                        {stat.label}
                      </p>

                      <p className="mt-3 font-serif text-4xl font-bold tracking-tight tabular-nums">
                        {stat.value}
                      </p>
                    </div>

                    <span className="shrink-0 text-[#A87F35]">
                      <Icon size={20} />
                    </span>
                  </div>
                </div>
              );
            })}
          </section>
        )}

        {/* Existing SongManager remains unchanged */}
        <section className="border border-[#DDD2BE] bg-[#FFFDF8] text-[#2E1537]">
          <div className="flex flex-wrap items-center justify-between gap-3 border-b border-[#DDD2BE] px-5 py-5 sm:px-6">
            <div>
              <h2 className="font-serif text-xl font-bold tracking-tight">
                Song Management
              </h2>

              <p className="mt-1 text-xs text-[#5C4A63]">
                Search, edit and organize your songs.
              </p>
            </div>

            <span className="inline-flex items-center gap-2 border border-[#DDD2BE] bg-[#F3ECDD] px-3 py-1.5 text-[10px] font-semibold tracking-[0.14em] text-[#6B2D4F] uppercase">
              <ShieldCheck size={13} />
              Admin Workspace
            </span>
          </div>

          <div className="min-w-0 p-4 sm:p-6">
            {error ? (
              <div
                role="alert"
                className="border border-[#D8A7A7] bg-[#F9EFEA] p-5 text-sm text-[#9B2C2C]"
              >
                Unable to load songs: {error.message}
              </div>
            ) : (
              <SongManager initialSongs={songs ?? []} />
            )}
          </div>
        </section>

        <footer className="pb-4 text-center font-serif text-xs text-[#8A7A68] italic">
          WorshipVerse · Every Song, A Prayer. Every Verse, A Praise.
        </footer>
      </div>
    </main>
  );
}
