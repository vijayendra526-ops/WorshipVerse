import { redirect } from 'next/navigation';
import Link from 'next/link';
import { connection } from 'next/server';
import { createClient } from '@/lib/supabase/server';
import RequestsManager, { type SongRequest } from './RequestsManager';
import {
  Inbox,
  CirclePlus,
  LayoutDashboard,
  ChevronRight,
  ShieldCheck,
} from 'lucide-react';

export const instant = false;

export default async function SongRequestsPage() {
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

  // Degrades to a "not ready yet" note until the song_requests table exists.
  const { data: requests, error } = await supabase
    .from('song_requests')
    .select('id, name, song_name, language, message, status, created_at')
    .order('created_at', { ascending: false });

  const total = requests?.length ?? 0;
  const newCount =
    requests?.filter((request) => request.status !== 'done').length ?? 0;
  const doneCount =
    requests?.filter((request) => request.status === 'done').length ?? 0;

  return (
    <main className="min-h-screen min-w-0 bg-[#FAF6EE] text-[#2E1537]">
      {/* Page header */}
      <header className="border-b border-[#DDD2BE] bg-[#FAF6EE] px-4 py-5 sm:px-7">
        <div className="flex flex-wrap items-center justify-between gap-4">
          <div className="min-w-0">
            <nav
              aria-label="Breadcrumb"
              className="flex flex-wrap items-center gap-2 text-[11px] font-medium tracking-[0.14em] text-[#8A7A68] uppercase"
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
                Song Requests
              </span>
            </nav>

            <h1 className="mt-3 font-serif text-3xl font-bold tracking-tight text-[#2E1537] sm:text-4xl">
              Song Requests
            </h1>

            <p className="mt-1 text-sm text-[#5C4A63]">
              Songs visitors have asked you to publish.
            </p>
          </div>

          <Link
            href="/admin/songs/new"
            className="inline-flex min-h-[44px] shrink-0 items-center gap-2 bg-[#2E1537] px-4 py-3 text-sm font-semibold text-[#FAF6EE] transition-colors hover:bg-[#43204F] focus-visible:outline-2 focus-visible:outline-offset-2 focus-visible:outline-[#A87F35]"
          >
            <CirclePlus size={17} />
            Publish Song
          </Link>
        </div>
      </header>

      <div className="mx-auto max-w-[1180px] space-y-6 px-4 py-6 sm:px-7 sm:py-8">
        {/* Overview */}
        {!error && (
          <section className="grid gap-px border border-[#DDD2BE] bg-[#DDD2BE] sm:grid-cols-3">
            {[
              { label: 'Total Requests', value: total },
              { label: 'New', value: newCount },
              { label: 'Done', value: doneCount },
            ].map((stat) => (
              <div key={stat.label} className="bg-[#FFFDF8] p-5 text-[#2E1537]">
                <div className="flex items-start justify-between gap-3">
                  <div>
                    <p className="text-[11px] font-semibold tracking-[0.2em] text-[#A87F35] uppercase">
                      {stat.label}
                    </p>

                    <p className="mt-3 font-serif text-4xl font-bold tracking-tight tabular-nums">
                      {stat.value}
                    </p>
                  </div>

                  <span className="shrink-0 text-[#A87F35]">
                    <Inbox size={20} strokeWidth={1.8} />
                  </span>
                </div>
              </div>
            ))}
          </section>
        )}

        {/* Requests */}
        <section className="border border-t-2 border-[#DDD2BE] border-t-[#A87F35] bg-[#FFFDF8] text-[#2E1537]">
          <div className="flex flex-wrap items-center justify-between gap-3 border-b border-[#DDD2BE] px-5 py-5 sm:px-6">
            <div>
              <h2 className="font-serif text-xl font-bold tracking-tight">
                Visitor Requests
              </h2>

              <p className="mt-1 text-xs text-[#5C4A63]">
                Mark a request done once the song is published.
              </p>
            </div>

            <span className="inline-flex items-center gap-2 border border-[#DDD2BE] bg-[#F3ECDD] px-3 py-1.5 text-[10px] font-semibold tracking-[0.14em] text-[#6B2D4F] uppercase">
              <ShieldCheck size={13} />
              Admin Workspace
            </span>
          </div>

          <div className="min-w-0 p-4 sm:p-6">
            {error ? (
              <p
                role="alert"
                className="border border-[#DDD2BE] bg-[#FAF6EE] p-5 text-sm text-[#5C4A63]"
              >
                Song requests table not ready yet — run the database update.
              </p>
            ) : (
              <RequestsManager
                initialRequests={(requests ?? []) as SongRequest[]}
              />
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
