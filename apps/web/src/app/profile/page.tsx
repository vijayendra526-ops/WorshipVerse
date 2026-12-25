
'use client';

import { useEffect, useState } from 'react';
import type { FormEvent } from 'react';
import Link from 'next/link';
import { useRouter } from 'next/navigation';
import { createClient } from '@/lib/supabase/client';

export default function ProfilePage() {
  const [supabase] = useState(() => createClient());
  const router = useRouter();

  const [loading, setLoading] = useState(true);
  const [saving, setSaving] = useState(false);
  const [signingOut, setSigningOut] = useState(false);
  const [email, setEmail] = useState('');
  const [name, setName] = useState('');
  const [message, setMessage] = useState('');
  const [hasError, setHasError] = useState(false);

  useEffect(() => {
    let active = true;

    async function loadProfile() {
      const {
        data: { user },
        error,
      } = await supabase.auth.getUser();

      if (!active) return;

      if (error || !user) {
        router.replace('/login');
        return;
      }

      setEmail(user.email ?? '');
      setName(
        user.user_metadata?.full_name ||
          user.user_metadata?.name ||
          ''
      );
      setLoading(false);
    }

    loadProfile();

    return () => {
      active = false;
    };
  }, [router, supabase]);

  async function saveProfile(e: FormEvent<HTMLFormElement>) {
    e.preventDefault();

    if (saving) return;

    setSaving(true);
    setMessage('');
    setHasError(false);

    try {
      const { error } = await supabase.auth.updateUser({
        data: { full_name: name.trim() },
      });

      if (error) {
        setMessage(error.message);
        setHasError(true);
      } else {
        setMessage('Profile updated successfully!');
      }
    } catch {
      setMessage('Unable to update your profile. Please try again.');
      setHasError(true);
    } finally {
      setSaving(false);
    }
  }

  async function signOut() {
    if (signingOut) return;

    setSigningOut(true);
    setMessage('');
    setHasError(false);

    try {
      const { error } = await supabase.auth.signOut();

      if (error) {
        setMessage(error.message);
        setHasError(true);
        return;
      }

      router.replace('/login');
      router.refresh();
    } catch {
      setMessage('Unable to sign out. Please try again.');
      setHasError(true);
    } finally {
      setSigningOut(false);
    }
  }

  const labelClass =
    'text-[11px] font-semibold uppercase tracking-[0.22em] text-[#A87F35]';
  const focusClass =
    'focus-visible:outline-2 focus-visible:outline-offset-2 focus-visible:outline-[#A87F35]';
  const inputClass =
    'w-full border border-[#C9B995] bg-[#FFFDF8] px-4 py-3 text-sm text-[#2E1537] outline-none placeholder:text-[#B4A68E] focus:border-[#2E1537] focus:ring-1 focus:ring-[#2E1537]';

  if (loading) {
    return (
      <main className="flex min-h-screen items-center justify-center bg-[#FAF6EE] px-5 text-[#2E1537]">
        <p className="font-serif text-lg text-[#5C4A63] italic">
          Loading profile...
        </p>
      </main>
    );
  }

  const initial = name.trim()
    ? Array.from(name.trim())[0].toLocaleUpperCase()
    : 'W';

  return (
    <main className="min-h-screen bg-[#FAF6EE] text-[#2E1537]">
      {/* Masthead */}
      <header className="sticky top-0 z-30 border-b border-[#DDD2BE] bg-[#FAF6EE]">
        <div className="mx-auto flex max-w-5xl items-center justify-between gap-4 px-5 py-3.5 sm:px-8">
          <Link
            href="/"
            className={`font-serif text-xl font-bold tracking-tight ${focusClass}`}
          >
            WorshipVerse
            <span className="mt-0.5 block font-sans text-[9px] font-medium tracking-[0.28em] text-[#A87F35] uppercase">
              Sharon A.G. Church
            </span>
          </Link>

          <Link
            href="/"
            className={`border-b border-[#A87F35] pb-0.5 text-sm font-medium hover:text-[#6B2D4F] ${focusClass}`}
          >
            Home
          </Link>
        </div>
      </header>

      <section className="mx-auto min-h-[75vh] max-w-3xl px-5 py-10 sm:px-8 sm:py-14">
        <p className={labelClass}>Your WorshipVerse Account</p>
        <div className="mt-3 border-b-2 border-[#2E1537] pb-5">
          <h1 className="font-serif text-4xl font-bold tracking-tight sm:text-5xl">
            My Profile
          </h1>
          <p className="mt-2 text-sm text-[#5C4A63]">
            Manage your personal details and account.
          </p>
        </div>

        {/* Member */}
        <div className="mt-10 flex flex-col items-center border border-[#DDD2BE] bg-[#FFFDF8] px-6 py-8 text-center sm:px-8">
          <div
            aria-hidden="true"
            className="flex h-20 w-20 items-center justify-center bg-[#2E1537] font-serif text-3xl font-bold text-[#FAF6EE]"
          >
            {initial}
          </div>

          <h2 className="mt-4 font-serif text-2xl font-bold break-words">
            {name.trim() || 'WorshipVerse Member'}
          </h2>

          <p className="mt-1 text-sm break-all text-[#5C4A63]">{email}</p>

          <p className={`mt-4 ${labelClass}`}>WorshipVerse Member</p>
        </div>

        {/* Personal information */}
        <section className="mt-6 border border-[#DDD2BE] bg-[#FFFDF8] p-5 sm:p-8">
          <h3 className="font-serif text-xl font-bold">
            Personal Information
          </h3>

          <p className="mt-1 text-sm text-[#5C4A63]">
            Update how your name appears on WorshipVerse.
          </p>

          <form onSubmit={saveProfile} className="mt-6 space-y-5">
            <div>
              <label
                htmlFor="profile-name"
                className={`mb-2 block ${labelClass}`}
              >
                Display Name
              </label>

              <input
                id="profile-name"
                value={name}
                onChange={(e) => setName(e.target.value)}
                maxLength={80}
                placeholder="Enter your name"
                autoComplete="name"
                className={inputClass}
              />
            </div>

            <div>
              <label
                htmlFor="profile-email"
                className={`mb-2 block ${labelClass}`}
              >
                Email Address
              </label>

              <input
                id="profile-email"
                type="email"
                value={email}
                readOnly
                className="w-full border border-[#DDD2BE] bg-[#F3ECDD] px-4 py-3 text-sm text-[#5C4A63]"
              />

              <p className="mt-2 text-xs text-[#8A7A68]">
                Your registered email address cannot be edited here.
              </p>
            </div>

            {message && (
              <p
                role={hasError ? 'alert' : 'status'}
                className={`border p-4 text-sm ${
                  hasError
                    ? 'border-[#D8A7A7] bg-[#F9EFEA] text-[#9B2C2C]'
                    : 'border-[#DDD2BE] bg-[#F3ECDD] text-[#2E1537]'
                }`}
              >
                {message}
              </p>
            )}

            <button
              type="submit"
              disabled={saving || signingOut}
              className={`min-h-[44px] w-full bg-[#2E1537] px-5 py-3 text-sm font-semibold text-[#FAF6EE] hover:bg-[#43204F] disabled:cursor-wait disabled:opacity-60 ${focusClass}`}
            >
              {saving ? 'Saving Changes...' : 'Save Changes'}
            </button>
          </form>
        </section>

        {/* Quick access */}
        <section className="mt-6 border border-[#DDD2BE] bg-[#FFFDF8] p-5 sm:p-8">
          <h3 className="font-serif text-xl font-bold">Quick Access</h3>

          <ol className="mt-4 border-t border-[#DDD2BE]">
            {[
              ['My Favourites', '/favourites'],
              ['My Playlists', '/playlists'],
              ['Settings', '/settings'],
            ].map(([label, href], index) => (
              <li key={href} className="border-b border-[#E7DCC8]">
                <Link
                  href={href}
                  className={`group flex min-h-[52px] items-center gap-4 py-3 ${focusClass}`}
                >
                  <span className="w-8 shrink-0 text-right font-serif text-sm text-[#A87F35] italic tabular-nums">
                    {String(index + 1).padStart(2, '0')}
                  </span>
                  <span className="flex-1 font-serif text-lg font-bold group-hover:text-[#6B2D4F] group-hover:underline group-hover:underline-offset-4">
                    {label}
                  </span>
                  <span aria-hidden="true" className="text-[#6B2D4F]">
                    →
                  </span>
                </Link>
              </li>
            ))}
          </ol>
        </section>

        <div className="mt-6 border border-[#DDD2BE] bg-[#FFFDF8] p-5 sm:p-8">
          <button
            type="button"
            onClick={signOut}
            disabled={signingOut || saving}
            className={`min-h-[44px] w-full border border-[#D8A7A7] px-5 py-3 text-sm font-semibold text-[#9B2C2C] hover:bg-[#F9EFEA] disabled:opacity-50 ${focusClass}`}
          >
            {signingOut ? 'Signing Out...' : 'Sign Out'}
          </button>
        </div>
      </section>

      <footer className="border-t border-[#DDD2BE]">
        <div className="mx-auto flex max-w-5xl flex-col gap-2 px-5 py-8 sm:flex-row sm:items-baseline sm:justify-between sm:px-8">
          <p className="font-serif text-lg font-bold">WorshipVerse</p>
          <p className="text-xs text-[#8A7A68]">
            © 2026 WorshipVerse · Sharon A.G. Church
          </p>
        </div>
      </footer>
    </main>
  );
}
