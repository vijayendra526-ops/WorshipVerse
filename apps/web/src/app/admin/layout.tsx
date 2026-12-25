
import type { ReactNode } from 'react';
import { Suspense } from 'react';
import Image from 'next/image';
import Link from 'next/link';
import { redirect } from 'next/navigation';
import { connection } from 'next/server';
import { House, ShieldCheck } from 'lucide-react';
import { createClient } from '@/lib/supabase/server';
import AdminNav from './AdminNav';
import AdminSignOut from './AdminSignOut';

export default async function AdminLayout({
  children,
}: {
  children: ReactNode;
}) {
  // Required for request-specific Supabase authentication.
  await connection();

  const supabase = await createClient();

  const {
    data: { user },
    error,
  } = await supabase.auth.getUser();

  if (error || !user) {
    redirect('/login');
  }

  const role = user.app_metadata?.role;

  if (role !== 'admin' && role !== 'super_admin') {
    redirect('/');
  }

  return (
    <div className="min-h-screen bg-[#FAF6EE] text-[#2E1537]">
      <div
        className="mx-auto min-h-screen max-w-[1600px]"
        style={{
          display: 'grid',
          gridTemplateColumns:
            'clamp(76px, 19vw, 250px) minmax(0, 1fr)',
        }}
      >
        {/* Permanent sidebar */}
        <aside
          className="min-w-0 border-r border-[#A87F35] bg-[#2E1537] text-[#FAF6EE]"
          style={{
            position: 'sticky',
            top: 0,
            height: '100vh',
            overflowY: 'auto',
            display: 'flex',
            flexDirection: 'column',
          }}
        >
          {/* Branding */}
          <Link
            href="/admin"
            className="flex min-h-[44px] items-center justify-center gap-3 px-2 py-3 md:justify-start md:px-5 md:py-7 focus-visible:outline-2 focus-visible:outline-offset-2 focus-visible:outline-[#A87F35]"
          >
            <Image
              src="/images/worshipverse-logo.png"
              alt="WorshipVerse"
              width={44}
              height={44}
              className="rounded-none"
            />

            <div className="hidden md:block">
              <p className="font-serif text-lg leading-none font-bold tracking-tight">
                <span className="text-[#D8B66C]">
                  Worship
                </span>
                Verse
              </p>

              <p className="mt-1 text-[9px] tracking-[0.28em] text-[#D9CBDD] uppercase">
                Administration
              </p>
            </div>
          </Link>

          <div className="mx-4 border-t border-[#A87F35]" />

          {/* Active navigation */}
          <Suspense
            fallback={
              <div className="mt-3 px-4 text-xs text-[#D9CBDD] md:mt-7">
                Loading navigation...
              </div>
            }
          >
            <AdminNav />
          </Suspense>

          {/* Footer */}
          <div className="mt-auto px-1 pt-3 pb-3 md:px-4 md:pb-6">
            <div className="hidden border border-[#5C4A63] p-4 md:block">
              <div className="flex items-center gap-2 text-[#D8B66C]">
                <ShieldCheck size={17} />

                <span className="text-[11px] font-semibold tracking-[0.14em] text-[#FAF6EE] uppercase">
                  {role === 'super_admin'
                    ? 'Super Administrator'
                    : 'Administrator'}
                </span>
              </div>

              <p className="mt-3 break-all text-xs text-[#D9CBDD]">
                {user.email}
              </p>
            </div>

            <Link
              href="/"
              title="View Website"
              className="mt-1 flex min-h-[44px] items-center justify-center gap-3 px-2 py-2.5 text-[#D9CBDD] transition-colors hover:bg-[#43204F] hover:text-[#FAF6EE] md:mt-4 md:justify-start md:px-4 md:py-3 focus-visible:outline-2 focus-visible:outline-offset-2 focus-visible:outline-[#A87F35]"
            >
              <House size={18} className="shrink-0" />

              <span className="hidden text-[12px] font-medium tracking-[0.14em] uppercase md:inline">
                View Website
              </span>
            </Link>

            <AdminSignOut />
          </div>
        </aside>

        {/* Admin page content */}
        <div className="min-w-0">
          {children}
        </div>
      </div>
    </div>
  );
}

export const instant = false;
