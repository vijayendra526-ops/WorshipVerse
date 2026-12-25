
import Image from 'next/image';
import Link from 'next/link';
import { redirect } from 'next/navigation';
import { createClient } from '@/lib/supabase/server';
import {
  CirclePlus,
  Music2,
  ArrowUpRight,
  ChevronRight,
  Library,
  Sparkles,
  CalendarDays,
  ArrowRight,
  FilePen,
  Inbox,
} from 'lucide-react';

export default async function AdminPage() {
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

  const [
    { count: totalSongs },
    { count: teluguSongs },
    { count: englishSongs },
    { count: draftSongs },
    { count: newRequests },
    { data: recentSongs, error: songsError },
  ] = await Promise.all([
    supabase.from('songs').select('*', {
      count: 'exact',
      head: true,
    }),
    supabase
      .from('songs')
      .select('*', { count: 'exact', head: true })
      .eq('language', 'te'),
    supabase
      .from('songs')
      .select('*', { count: 'exact', head: true })
      .eq('language', 'en'),
    // Degrades to a null count (shown as 0) until the status column exists.
    supabase
      .from('songs')
      .select('*', { count: 'exact', head: true })
      .eq('status', 'draft'),
    // Degrades to a null count (shown as 0) until song_requests exists.
    supabase
      .from('song_requests')
      .select('*', { count: 'exact', head: true })
      .eq('status', 'new'),
    supabase
      .from('songs')
      .select('id, title, language, created_at')
      .order('created_at', { ascending: false })
      .limit(5),
  ]);

  const stats: {
    label: string;
    value: number;
    subtitle: string;
    icon: typeof Library;
    href?: string;
  }[] = [
    {
      label: 'Total Songs',
      value: totalSongs ?? 0,
      subtitle: 'Songs in your collection',
      icon: Library,
    },
    {
      label: 'Telugu Songs',
      value: teluguSongs ?? 0,
      subtitle: 'Telugu worship lyrics',
      icon: Music2,
    },
    {
      label: 'English Songs',
      value: englishSongs ?? 0,
      subtitle: 'English worship lyrics',
      icon: Music2,
    },
    {
      label: 'Draft Songs',
      value: draftSongs ?? 0,
      subtitle: 'Drafts awaiting publish',
      icon: FilePen,
      href: '/admin/songs',
    },
    {
      label: 'New Requests',
      value: newRequests ?? 0,
      subtitle: 'Song requests to review',
      icon: Inbox,
      href: '/admin/requests',
    },
  ];

  return (
    <div className="min-w-0 bg-[#FAF6EE] text-[#2E1537]">
      {/* Dashboard toolbar */}
      <header className="border-b border-[#DDD2BE] bg-[#FAF6EE] px-4 py-5 sm:px-7">
        <div className="flex flex-wrap items-center justify-between gap-4">
          <div>
            <p className="text-[11px] font-semibold uppercase tracking-[0.2em] text-[#A87F35]">
              WorshipVerse / Administration
            </p>

            <h1 className="mt-2 font-serif text-3xl font-bold tracking-tight text-[#2E1537] sm:text-4xl">
              Dashboard
            </h1>

            <p className="mt-1 text-sm text-[#5C4A63]">
              Manage your worship library in one place.
            </p>
          </div>

          <Link
            href="/admin/songs/new"
            className="inline-flex min-h-[44px] items-center gap-2 bg-[#2E1537] px-4 py-3 text-sm font-semibold text-[#FAF6EE] transition-colors hover:bg-[#43204F] focus-visible:outline-2 focus-visible:outline-offset-2 focus-visible:outline-[#A87F35]"
          >
            <CirclePlus size={17} />
            Publish Song
          </Link>
        </div>
      </header>

      <div className="mx-auto max-w-[1180px] space-y-7 px-4 py-6 sm:px-7 sm:py-8">
        {/* Welcome */}
        <section className="border border-[#DDD2BE] bg-[#FFFDF8] text-[#2E1537] border-t-2 border-t-[#A87F35] p-5 sm:p-6 sm:p-7">
          <div className="flex items-center justify-between gap-5">
            <div className="min-w-0">
              <div className="flex items-center gap-2 text-[#A87F35]">
                <Sparkles size={15} />
                <span className="text-[11px] font-semibold uppercase tracking-[0.2em] text-[#A87F35]">
                  WorshipVerse Studio
                </span>
              </div>

              <h2 className="mt-3 font-serif text-2xl font-bold tracking-tight sm:text-3xl">
                Welcome back!
              </h2>

              <p className="mt-2 max-w-lg text-sm leading-7 text-[#5C4A63]">
                Your space to publish worship lyrics,
                organize songs and inspire your community.
              </p>

              <Link
                href="/admin/songs"
                className="mt-2 inline-flex min-h-[40px] items-center gap-2 text-sm font-semibold text-[#6B2D4F] hover:underline hover:underline-offset-4 focus-visible:outline-2 focus-visible:outline-offset-2 focus-visible:outline-[#A87F35]"
              >
                Explore Library
                <ArrowRight size={15} />
              </Link>
            </div>

            <div className="relative hidden h-24 w-24 shrink-0 overflow-hidden border border-[#DDD2BE] lg:block">
              <Image
                src="/images/worship-instruments.jpg"
                alt="Worship instruments"
                fill
                sizes="96px"
                className="object-cover"
              />
            </div>
          </div>
        </section>

        {/* Statistics */}
        <section>
          <div className="mb-4 flex flex-wrap items-end justify-between gap-2">
            <div>
              <h2 className="font-serif text-xl font-bold tracking-tight">
                Library Overview
              </h2>
              <p className="mt-1 text-xs text-[#5C4A63]">
                Live statistics from your song collection.
              </p>
            </div>

            <span className="inline-flex items-center gap-2 text-[11px] font-semibold uppercase tracking-[0.2em] text-[#A87F35]">
              <Library size={14} />
              Song Library
            </span>
          </div>

          <div className="grid gap-px border border-[#DDD2BE] bg-[#DDD2BE] sm:grid-cols-2 lg:grid-cols-5">
            {stats.map((stat) => {
              const Icon = stat.icon;

              const card = (
                <>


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
                      <Icon size={20} strokeWidth={1.8} />
                    </span>
                  </div>

                  <p className="mt-3 text-xs text-[#5C4A63]">
                    {stat.subtitle}
                  </p>
                </>
              );

              return stat.href ? (
                <Link
                  key={stat.label}
                  href={stat.href}
                  className="block bg-[#FFFDF8] p-5 text-[#2E1537] transition-colors hover:bg-[#F3ECDD] focus-visible:outline-2 focus-visible:-outline-offset-2 focus-visible:outline-[#A87F35]"
                >
                  {card}
                </Link>
              ) : (
                <div
                  key={stat.label}
                  className="bg-[#FFFDF8] p-5 text-[#2E1537]"
                >
                  {card}
                </div>
              );
            })}
          </div>
        </section>

        {/* Quick actions */}
        <section>
          <h2 className="mb-4 font-serif text-xl font-bold tracking-tight">
            Quick Actions
          </h2>

          <div className="grid gap-px border border-[#DDD2BE] bg-[#DDD2BE] xl:grid-cols-3">
            <Link
              href="/admin/songs"
              className="group flex min-h-[44px] items-center gap-4 bg-[#FFFDF8] p-4 transition-colors hover:bg-[#F3ECDD] focus-visible:outline-2 focus-visible:outline-offset-2 focus-visible:outline-[#A87F35]"
            >
              <span className="shrink-0 text-[#A87F35]">
                <Music2 size={21} />
              </span>

              <div className="min-w-0 flex-1">
                <h3 className="font-serif text-base font-bold">
                  Manage Songs
                </h3>
                <p className="mt-1 text-xs text-[#5C4A63]">
                  Browse and organize your library.
                </p>
              </div>

              <ChevronRight
                size={17}
                className="shrink-0 text-[#8A7A68]"
              />
            </Link>

            <Link
              href="/admin/songs/new"
              className="group flex min-h-[44px] items-center gap-4 bg-[#FFFDF8] p-4 transition-colors hover:bg-[#F3ECDD] focus-visible:outline-2 focus-visible:outline-offset-2 focus-visible:outline-[#A87F35]"
            >
              <span className="shrink-0 text-[#A87F35]">
                <CirclePlus size={21} />
              </span>

              <div className="min-w-0 flex-1">
                <h3 className="font-serif text-base font-bold">
                  Publish Song
                </h3>
                <p className="mt-1 text-xs text-[#5C4A63]">
                  Add new worship lyrics.
                </p>
              </div>

              <ChevronRight
                size={17}
                className="shrink-0 text-[#8A7A68]"
              />
            </Link>

            <Link
              href="/admin/requests"
              className="group flex min-h-[44px] items-center gap-4 bg-[#FFFDF8] p-4 transition-colors hover:bg-[#F3ECDD] focus-visible:outline-2 focus-visible:outline-offset-2 focus-visible:outline-[#A87F35]"
            >
              <span className="shrink-0 text-[#A87F35]">
                <Inbox size={21} />
              </span>

              <div className="min-w-0 flex-1">
                <h3 className="font-serif text-base font-bold">
                  Song Requests
                </h3>
                <p className="mt-1 text-xs text-[#5C4A63]">
                  Review songs visitors asked for.
                </p>
              </div>

              <ChevronRight
                size={17}
                className="shrink-0 text-[#8A7A68]"
              />
            </Link>
          </div>
        </section>

        {/* Recent songs */}
        <section className="border border-[#DDD2BE] bg-[#FFFDF8] text-[#2E1537]">
          <div className="flex flex-wrap items-center justify-between gap-3 border-b border-[#DDD2BE] px-5 py-5 sm:px-6">
            <div>
              <h2 className="font-serif text-xl font-bold tracking-tight">
                Recently Published
              </h2>
              <p className="mt-1 text-xs text-[#5C4A63]">
                Your five latest worship songs.
              </p>
            </div>

            <Link
              href="/admin/songs"
              className="inline-flex min-h-[40px] items-center gap-1.5 border border-[#2E1537] px-3 py-2 text-xs font-semibold text-[#2E1537] transition-colors hover:bg-[#F3ECDD] focus-visible:outline-2 focus-visible:outline-offset-2 focus-visible:outline-[#A87F35]"
            >
              View All
              <ArrowUpRight size={14} />
            </Link>
          </div>

          {songsError ? (
            <p role="alert" className="p-6 text-sm text-[#9B2C2C]">
              Unable to load songs. Please refresh the page.
            </p>
          ) : recentSongs?.length ? (
            <div className="divide-y divide-[#DDD2BE]">
              {recentSongs.map((song) => (
                <div
                  key={song.id}
                  className="flex flex-wrap items-center justify-between gap-3 px-5 py-3.5 transition-colors hover:bg-[#F3ECDD] sm:px-6"
                >
                  <div className="flex min-w-0 items-center gap-3">
                    <div className="relative h-11 w-11 shrink-0 overflow-hidden border border-[#DDD2BE]">
                      <Image
                        src="/images/worship-instruments.jpg"
                        alt="Worship song artwork"
                        fill
                        sizes="44px"
                        className="object-cover"
                      />
                    </div>

                    <div className="min-w-0">
                      <p className="font-serif text-base font-bold break-words">
                        {song.title}
                      </p>

                      <span className="mt-1.5 inline-block border border-[#DDD2BE] bg-[#F3ECDD] px-2.5 py-1 text-[10px] font-semibold uppercase tracking-[0.14em] text-[#6B2D4F]">
                        {song.language === 'te'
                          ? 'తెలుగు'
                          : 'English'}
                      </span>
                    </div>
                  </div>

                  <div className="flex items-center gap-1.5 text-[11px] text-[#8A7A68]">
                    <CalendarDays size={13} />

                    {song.created_at
                      ? new Date(
                          song.created_at
                        ).toLocaleDateString('en-IN', {
                          day: '2-digit',
                          month: 'short',
                          year: 'numeric',
                          timeZone: 'UTC',
                        })
                      : '—'}
                  </div>
                </div>
              ))}
            </div>
          ) : (
            <div className="p-9 text-center">
              <Music2
                size={30}
                className="mx-auto text-[#A87F35]"
              />

              <h3 className="mt-3 font-serif text-xl font-bold">
                Your Library Is Ready
              </h3>

              <p className="mt-2 text-sm text-[#5C4A63]">
                Publish your first Telugu or English worship song.
              </p>

              <Link
                href="/admin/songs/new"
                className="mt-5 inline-flex min-h-[44px] items-center gap-2 bg-[#2E1537] px-4 py-3 text-sm font-semibold text-[#FAF6EE] transition-colors hover:bg-[#43204F] focus-visible:outline-2 focus-visible:outline-offset-2 focus-visible:outline-[#A87F35] px-5"
              >
                Publish Your First Song
              </Link>
            </div>
          )}
        </section>

        <footer className="pb-4 text-center font-serif text-xs text-[#8A7A68] italic">
          WorshipVerse · Every Song, A Prayer. Every Verse, A Praise.
        </footer>
      </div>
    </div>
  );
}
