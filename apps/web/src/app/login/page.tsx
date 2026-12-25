'use client';

import Image from 'next/image';
import Link from 'next/link';
import { useEffect, useState } from 'react';
import type { FormEvent } from 'react';
import { useRouter } from 'next/navigation';
import { createClient } from '@/lib/supabase/client';

type Language = 'en' | 'te';

export default function LoginPage() {
  const [supabase] = useState(() => createClient());
  const router = useRouter();

  const [language, setLanguage] = useState<Language>('te');
  const [isSignup, setIsSignup] = useState(false);

  const [email, setEmail] = useState('');
  const [password, setPassword] = useState('');
  const [showPassword, setShowPassword] = useState(false);

  const [loading, setLoading] = useState(false);
  const [checkingSession, setCheckingSession] = useState(true);
  const [message, setMessage] = useState('');
  const [hasError, setHasError] = useState(false);

  const isTelugu = language === 'te';

  useEffect(() => {
    let active = true;

    async function checkSession() {
      try {
        const {
          data: { user },
        } = await supabase.auth.getUser();

        if (!active) return;

        if (user) {
          const role = user.app_metadata?.role;

          router.replace(
            role === 'admin' || role === 'super_admin'
              ? '/admin'
              : '/'
          );
          return;
        }
      } finally {
        if (active) setCheckingSession(false);
      }
    }

    checkSession();

    return () => {
      active = false;
    };
  }, [router, supabase]);

  async function handleSubmit(e: FormEvent<HTMLFormElement>) {
    e.preventDefault();

    if (loading) return;

    setLoading(true);
    setMessage('');
    setHasError(false);

    try {
      if (isSignup) {
        const { data, error } = await supabase.auth.signUp({
          email: email.trim(),
          password,
        });

        if (error) throw error;

        if (data.session) {
          window.location.assign('/');
        } else {
          setMessage(
            isTelugu
              ? 'నమోదు అభ్యర్థన అందింది. మీ ఇమెయిల్‌ను ధృవీకరించండి.'
              : 'Registration request received. Please check your email to confirm your account.'
          );
          setPassword('');
        }
      } else {
        const { data, error } =
          await supabase.auth.signInWithPassword({
            email: email.trim(),
            password,
          });

        if (error) throw error;

        const role = data.user.app_metadata?.role;

        window.location.assign(
          role === 'admin' || role === 'super_admin'
            ? '/admin'
            : '/'
        );
      }
    } catch (err) {
      setHasError(true);
      setMessage(
        err instanceof Error
          ? err.message
          : isTelugu
            ? 'ఏదో సమస్య ఏర్పడింది. మళ్లీ ప్రయత్నించండి.'
            : 'Something went wrong. Please try again.'
      );
    } finally {
      setLoading(false);
    }
  }

  async function handleGoogleSignIn() {
    if (loading) return;

    setLoading(true);
    setMessage('');
    setHasError(false);

    try {
      const { error } = await supabase.auth.signInWithOAuth({
        provider: 'google',
        options: {
          redirectTo: `${window.location.origin}/auth/callback`,
        },
      });

      if (error) throw error;
    } catch (err) {
      setHasError(true);
      setMessage(
        err instanceof Error
          ? err.message
          : 'Google Sign-In failed.'
      );
      setLoading(false);
    }
  }

  if (checkingSession) {
    return (
      <main className="flex min-h-screen items-center justify-center bg-[#FAF6EE] text-[#2E1537]">
        <p className="font-serif text-lg text-[#5C4A63] italic">
          {isTelugu ? 'దయచేసి వేచి ఉండండి...' : 'Please wait...'}
        </p>
      </main>
    );
  }

  return (
    <main className="min-h-screen bg-[#FAF6EE] text-[#2E1537]">
      {/* Masthead */}
      <header className="sticky top-0 z-50 border-b border-[#DDD2BE] bg-[#FAF6EE]">
        <div className="mx-auto flex max-w-6xl items-center justify-between gap-3 px-5 py-3 sm:px-8">
          <Link href="/" className="flex items-center gap-3">
            <Image
              src="/images/worshipverse-logo.png"
              alt="WorshipVerse logo"
              width={40}
              height={40}
              priority
              className="object-contain"
            />
            <span>
              <span className="block font-serif text-xl leading-none font-bold tracking-tight">
                WorshipVerse
              </span>
              <span className="mt-1 block text-[9px] tracking-[0.28em] text-[#A87F35] uppercase">
                Sharon A.G. Church
              </span>
            </span>
          </Link>

          <button
            type="button"
            onClick={() =>
              setLanguage(isTelugu ? 'en' : 'te')
            }
            className="min-h-[40px] shrink-0 border-b border-[#A87F35] px-1 pb-0.5 text-sm font-medium text-[#2E1537] focus-visible:outline-2 focus-visible:outline-offset-4 focus-visible:outline-[#A87F35]"
          >
            {isTelugu ? 'English' : 'తెలుగు'}
          </button>
        </div>
      </header>

      <section className="mx-auto w-full max-w-md px-5 py-12 sm:py-16">
        <p className="text-[11px] font-semibold tracking-[0.22em] text-[#A87F35] uppercase">
          {isTelugu
            ? 'ఆరాధన · స్తుతి · గీతాలు'
            : 'Worship · Praise · Songs'}
        </p>
        <div className="mt-4 h-px w-14 bg-[#A87F35]" />

        <h1 className="mt-5 font-serif text-4xl font-bold tracking-tight">
          {isSignup
            ? isTelugu
              ? 'ఖాతా సృష్టించండి'
              : 'Create Account'
            : isTelugu
              ? 'తిరిగి స్వాగతం'
              : 'Welcome Back'}
        </h1>

        <p className="mt-3 text-sm leading-7 text-[#5C4A63]">
          {isSignup
            ? isTelugu
              ? 'WorshipVerse లో మీ ప్రయాణాన్ని ప్రారంభించండి.'
              : 'Create your account and join WorshipVerse.'
            : isTelugu
              ? 'మీ ఆరాధన ప్రయాణాన్ని కొనసాగించండి.'
              : 'Sign in to continue your worship journey.'}
        </p>

        <div className="mt-8 border border-[#DDD2BE] bg-[#FFFDF8] p-6 sm:p-8">
          <form onSubmit={handleSubmit} className="space-y-5">
            <div>
              <label
                htmlFor="login-email"
                className="mb-2 block text-[11px] font-semibold tracking-[0.2em] text-[#5C4A63] uppercase"
              >
                {isTelugu ? 'ఇమెయిల్' : 'Email Address'}
              </label>

              <input
                id="login-email"
                type="email"
                required
                autoComplete="email"
                value={email}
                onChange={(e) => setEmail(e.target.value)}
                placeholder="you@example.com"
                className="min-h-[48px] w-full border border-[#C9B995] bg-[#FAF6EE] px-4 py-3 text-[15px] text-[#2E1537] outline-none placeholder:text-[#8A7A68] focus:border-[#2E1537] focus:ring-1 focus:ring-[#2E1537]"
              />
            </div>

            <div>
              <label
                htmlFor="login-password"
                className="mb-2 block text-[11px] font-semibold tracking-[0.2em] text-[#5C4A63] uppercase"
              >
                {isTelugu ? 'పాస్‌వర్డ్' : 'Password'}
              </label>

              <div className="relative">
                <input
                  id="login-password"
                  type={showPassword ? 'text' : 'password'}
                  required
                  minLength={6}
                  autoComplete={
                    isSignup
                      ? 'new-password'
                      : 'current-password'
                  }
                  value={password}
                  onChange={(e) => setPassword(e.target.value)}
                  placeholder={
                    isTelugu
                      ? 'మీ పాస్‌వర్డ్ నమోదు చేయండి'
                      : 'Enter your password'
                  }
                  className="min-h-[48px] w-full border border-[#C9B995] bg-[#FAF6EE] px-4 py-3 pr-20 text-[15px] text-[#2E1537] outline-none placeholder:text-[#8A7A68] focus:border-[#2E1537] focus:ring-1 focus:ring-[#2E1537]"
                />

                <button
                  type="button"
                  onClick={() => setShowPassword(!showPassword)}
                  aria-label={
                    showPassword
                      ? 'Hide password'
                      : 'Show password'
                  }
                  className="absolute inset-y-0 right-2 min-h-[40px] px-2 text-xs font-semibold text-[#6B2D4F] hover:underline hover:underline-offset-4 focus-visible:outline-2 focus-visible:outline-offset-2 focus-visible:outline-[#A87F35]"
                >
                  {showPassword
                    ? isTelugu
                      ? 'దాచు'
                      : 'Hide'
                    : isTelugu
                      ? 'చూపు'
                      : 'Show'}
                </button>
              </div>
            </div>

            {message && (
              <p
                role={hasError ? 'alert' : 'status'}
                className={`border p-3.5 text-sm leading-6 ${
                  hasError
                    ? 'border-[#D8A7A7] bg-[#F9EFEA] text-[#9B2C2C]'
                    : 'border-[#DDD2BE] bg-[#F3ECDD] text-[#5C4A63]'
                }`}
              >
                {message}
              </p>
            )}

            <button
              type="submit"
              disabled={loading}
              className="min-h-[48px] w-full bg-[#2E1537] px-5 py-3.5 text-sm font-semibold text-[#FAF6EE] hover:bg-[#43204F] focus-visible:outline-2 focus-visible:outline-offset-3 focus-visible:outline-[#A87F35] disabled:opacity-60"
            >
              {loading
                ? isTelugu
                  ? 'దయచేసి వేచి ఉండండి...'
                  : 'Please wait...'
                : isSignup
                  ? isTelugu
                    ? 'ఖాతా సృష్టించండి'
                    : 'Create Account'
                  : isTelugu
                    ? 'లాగిన్'
                    : 'Sign In'}
            </button>
          </form>

          <div className="my-6 flex items-center gap-4">
            <div className="h-px flex-1 bg-[#DDD2BE]" />
            <span className="text-[11px] font-semibold tracking-[0.2em] text-[#8A7A68] uppercase">
              {isTelugu ? 'లేదా' : 'OR'}
            </span>
            <div className="h-px flex-1 bg-[#DDD2BE]" />
          </div>

          <button
            type="button"
            onClick={handleGoogleSignIn}
            disabled={loading}
            className="flex min-h-[48px] w-full items-center justify-center gap-3 border border-[#2E1537] bg-[#FFFDF8] px-5 py-3 text-sm font-semibold text-[#2E1537] hover:bg-[#F3ECDD] focus-visible:outline-2 focus-visible:outline-offset-3 focus-visible:outline-[#A87F35] disabled:opacity-60"
          >
            <span
              aria-hidden="true"
              className="flex h-7 w-7 items-center justify-center border border-[#DDD2BE] bg-[#FAF6EE] text-base font-bold text-[#4285F4]"
            >
              G
            </span>
            {isTelugu
              ? 'Google తో కొనసాగించండి'
              : 'Continue with Google'}
          </button>

          <p className="mt-6 text-center text-sm text-[#5C4A63]">
            {isSignup
              ? isTelugu
                ? 'ఇప్పటికే ఖాతా ఉందా?'
                : 'Already have an account?'
              : isTelugu
                ? 'ఖాతా లేదా?'
                : "Don't have an account?"}{' '}

            <button
              type="button"
              onClick={() => {
                setIsSignup(!isSignup);
                setMessage('');
                setHasError(false);
                setPassword('');
                setShowPassword(false);
              }}
              className="inline-flex min-h-[40px] items-center font-semibold text-[#6B2D4F] hover:underline hover:underline-offset-4 focus-visible:outline-2 focus-visible:outline-offset-2 focus-visible:outline-[#A87F35]"
            >
              {isSignup
                ? isTelugu
                  ? 'లాగిన్ చేయండి'
                  : 'Sign In'
                : isTelugu
                  ? 'నమోదు చేసుకోండి'
                  : 'Create Account'}
            </button>
          </p>

          <div className="mt-2 text-center">
            <Link
              href="/"
              className="inline-flex min-h-[40px] items-center text-sm font-semibold text-[#6B2D4F] hover:underline hover:underline-offset-4 focus-visible:outline-2 focus-visible:outline-offset-2 focus-visible:outline-[#A87F35]"
            >
              {isTelugu
                ? 'లాగిన్ లేకుండా పాటలను చూడండి'
                : 'Browse songs without signing in'}
            </Link>
          </div>
        </div>

        <p className="mt-10 text-center font-serif text-sm text-[#5C4A63] italic">
          Every Song, A Prayer. Every Verse, A Praise.
        </p>

        <p className="mt-2 text-center text-xs text-[#8A7A68]">
          © 2026 WorshipVerse · Sharon A.G. Church
        </p>
      </section>
    </main>
  );
}
