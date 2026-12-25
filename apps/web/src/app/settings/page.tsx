
"use client";

import { useEffect, useState } from "react";
import type { FormEvent } from "react";
import Link from "next/link";
import { useRouter } from "next/navigation";
import { createClient } from "@/lib/supabase/client";

export default function SettingsPage() {
  const router = useRouter();
  const [supabase] = useState(() => createClient());

  const [email, setEmail] = useState("");
  const [newEmail, setNewEmail] = useState("");
  const [password, setPassword] = useState("");
  const [confirmPassword, setConfirmPassword] = useState("");

  const [loading, setLoading] = useState(true);
  const [savingEmail, setSavingEmail] = useState(false);
  const [savingPassword, setSavingPassword] = useState(false);

  const [showPassword, setShowPassword] = useState(false);
  const [showConfirmPassword, setShowConfirmPassword] =
    useState(false);

  const [message, setMessage] = useState("");
  const [error, setError] = useState("");

  useEffect(() => {
    let active = true;

    async function loadAccount() {
      const {
        data,
        error: authError,
      } = await supabase.auth.getUser();

      if (!active) return;

      if (authError || !data.user) {
        router.replace("/login");
        return;
      }

      setEmail(data.user.email ?? "");
      setLoading(false);
    }

    loadAccount();

    return () => {
      active = false;
    };
  }, [router, supabase]);

  async function updateEmail(e: FormEvent<HTMLFormElement>) {
    e.preventDefault();

    if (savingEmail) return;

    setMessage("");
    setError("");

    const requestedEmail = newEmail.trim();

    if (!requestedEmail) {
      setError("Please enter your new email address.");
      return;
    }

    if (requestedEmail.toLowerCase() === email.toLowerCase()) {
      setError("Please enter a different email address.");
      return;
    }

    setSavingEmail(true);

    try {
      const { error: updateError } =
        await supabase.auth.updateUser({
          email: requestedEmail,
        });

      if (updateError) {
        setError(updateError.message);
      } else {
        setMessage(
          "Email change requested. Please check your inbox for the confirmation link and follow the instructions."
        );
        setNewEmail("");
      }
    } catch {
      setError("Unable to update email. Please try again.");
    } finally {
      setSavingEmail(false);
    }
  }

  async function updatePassword(e: FormEvent<HTMLFormElement>) {
    e.preventDefault();

    if (savingPassword) return;

    setMessage("");
    setError("");

    if (password.length < 8) {
      setError("Password must be at least 8 characters.");
      return;
    }

    if (password !== confirmPassword) {
      setError("Passwords do not match.");
      return;
    }

    setSavingPassword(true);

    try {
      const { error: updateError } =
        await supabase.auth.updateUser({
          password,
        });

      if (updateError) {
        setError(updateError.message);
      } else {
        setMessage("Password updated successfully.");
        setPassword("");
        setConfirmPassword("");
        setShowPassword(false);
        setShowConfirmPassword(false);
      }
    } catch {
      setError("Unable to update password. Please try again.");
    } finally {
      setSavingPassword(false);
    }
  }

  const labelClass =
    "text-[11px] font-semibold uppercase tracking-[0.22em] text-[#A87F35]";
  const focusClass =
    "focus-visible:outline-2 focus-visible:outline-offset-2 focus-visible:outline-[#A87F35]";
  const inputClass =
    "w-full border border-[#C9B995] bg-[#FFFDF8] px-4 py-3 text-sm text-[#2E1537] outline-none placeholder:text-[#B4A68E] focus:border-[#2E1537] focus:ring-1 focus:ring-[#2E1537]";
  const sectionClass =
    "border border-[#DDD2BE] bg-[#FFFDF8] p-5 text-[#2E1537] sm:p-8";
  const primaryButtonClass = `min-h-[44px] bg-[#2E1537] px-6 py-3 text-sm font-semibold text-[#FAF6EE] hover:bg-[#43204F] disabled:opacity-50 ${focusClass}`;

  if (loading) {
    return (
      <main className="flex min-h-screen items-center justify-center bg-[#FAF6EE] px-5 text-[#2E1537]">
        <p className="font-serif text-lg text-[#5C4A63] italic">
          Loading account settings...
        </p>
      </main>
    );
  }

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
            href="/profile"
            className={`border-b border-[#A87F35] pb-0.5 text-sm font-medium hover:text-[#6B2D4F] ${focusClass}`}
          >
            My Profile
          </Link>
        </div>
      </header>

      <section className="mx-auto min-h-[75vh] max-w-3xl px-5 py-10 sm:px-8 sm:py-14">
        <p className={labelClass}>WorshipVerse Account</p>
        <div className="mt-3 border-b-2 border-[#2E1537] pb-5">
          <h1 className="font-serif text-4xl font-bold tracking-tight sm:text-5xl">
            Account Settings
          </h1>
          <p className="mt-2 text-sm text-[#5C4A63]">
            Manage your account information and security.
          </p>
        </div>

        {message && (
          <div
            role="status"
            className="mt-8 border border-[#DDD2BE] bg-[#F3ECDD] p-4 text-sm text-[#2E1537]"
          >
            {message}
          </div>
        )}

        {error && (
          <div
            role="alert"
            className="mt-8 border border-[#D8A7A7] bg-[#F9EFEA] p-4 text-sm text-[#9B2C2C]"
          >
            {error}
          </div>
        )}

        <div className="mt-10 space-y-6">
          <section className={sectionClass}>
            <div className="mb-5 flex items-baseline gap-4">
              <span
                aria-hidden="true"
                className="font-serif text-lg text-[#A87F35] italic"
              >
                01
              </span>
              <div>
                <h2 className="font-serif text-xl font-bold">
                  Account Information
                </h2>
                <p className="mt-0.5 text-xs text-[#8A7A68]">
                  Your registered email address
                </p>
              </div>
            </div>

            <label
              htmlFor="current-email"
              className={`mb-2 block ${labelClass}`}
            >
              Current Email
            </label>

            <input
              id="current-email"
              type="email"
              value={email}
              readOnly
              className="w-full border border-[#DDD2BE] bg-[#F3ECDD] px-4 py-3 text-sm text-[#5C4A63]"
            />
          </section>

          <section className={sectionClass}>
            <div className="mb-5 flex items-baseline gap-4">
              <span
                aria-hidden="true"
                className="font-serif text-lg text-[#A87F35] italic"
              >
                02
              </span>
              <div>
                <h2 className="font-serif text-xl font-bold">
                  Change Email Address
                </h2>
                <p className="mt-0.5 text-xs text-[#8A7A68]">
                  Update the email linked to your account
                </p>
              </div>
            </div>

            <form onSubmit={updateEmail} className="space-y-4">
              <div>
                <label
                  htmlFor="new-email"
                  className={`mb-2 block ${labelClass}`}
                >
                  New Email Address
                </label>

                <input
                  id="new-email"
                  type="email"
                  value={newEmail}
                  onChange={(e) => setNewEmail(e.target.value)}
                  placeholder="Enter your new email"
                  autoComplete="email"
                  required
                  className={inputClass}
                />
              </div>

              <button
                type="submit"
                disabled={savingEmail || savingPassword}
                className={primaryButtonClass}
              >
                {savingEmail ? "Sending..." : "Update Email"}
              </button>
            </form>

            <p className="mt-4 text-xs leading-5 text-[#8A7A68]">
              Supabase may require confirmation through your
              current and new email addresses, depending on
              your project's authentication settings.
            </p>
          </section>

          <section className={sectionClass}>
            <div className="mb-5 flex items-baseline gap-4">
              <span
                aria-hidden="true"
                className="font-serif text-lg text-[#A87F35] italic"
              >
                03
              </span>
              <div>
                <h2 className="font-serif text-xl font-bold">
                  Change Password
                </h2>
                <p className="mt-0.5 text-xs text-[#8A7A68]">
                  Keep your account secure
                </p>
              </div>
            </div>

            <form onSubmit={updatePassword} className="space-y-4">
              <div>
                <label
                  htmlFor="new-password"
                  className={`mb-2 block ${labelClass}`}
                >
                  New Password
                </label>

                <div className="relative">
                  <input
                    id="new-password"
                    type={showPassword ? "text" : "password"}
                    value={password}
                    onChange={(e) => setPassword(e.target.value)}
                    placeholder="Minimum 8 characters"
                    minLength={8}
                    autoComplete="new-password"
                    required
                    className={`${inputClass} pr-20`}
                  />

                  <button
                    type="button"
                    onClick={() => setShowPassword(!showPassword)}
                    aria-label={
                      showPassword
                        ? "Hide new password"
                        : "Show new password"
                    }
                    className={`absolute inset-y-0 right-0 min-w-[56px] px-3 text-xs font-semibold text-[#6B2D4F] hover:underline hover:underline-offset-4 ${focusClass}`}
                  >
                    {showPassword ? "Hide" : "Show"}
                  </button>
                </div>
              </div>

              <div>
                <label
                  htmlFor="confirm-password"
                  className={`mb-2 block ${labelClass}`}
                >
                  Confirm New Password
                </label>

                <div className="relative">
                  <input
                    id="confirm-password"
                    type={
                      showConfirmPassword ? "text" : "password"
                    }
                    value={confirmPassword}
                    onChange={(e) =>
                      setConfirmPassword(e.target.value)
                    }
                    placeholder="Re-enter your new password"
                    minLength={8}
                    autoComplete="new-password"
                    required
                    className={`${inputClass} pr-20`}
                  />

                  <button
                    type="button"
                    onClick={() =>
                      setShowConfirmPassword(!showConfirmPassword)
                    }
                    aria-label={
                      showConfirmPassword
                        ? "Hide confirmation password"
                        : "Show confirmation password"
                    }
                    className={`absolute inset-y-0 right-0 min-w-[56px] px-3 text-xs font-semibold text-[#6B2D4F] hover:underline hover:underline-offset-4 ${focusClass}`}
                  >
                    {showConfirmPassword ? "Hide" : "Show"}
                  </button>
                </div>
              </div>

              <button
                type="submit"
                disabled={savingPassword || savingEmail}
                className={primaryButtonClass}
              >
                {savingPassword
                  ? "Updating..."
                  : "Update Password"}
              </button>
            </form>

            <p className="mt-4 text-xs leading-5 text-[#8A7A68]">
              Choose a strong, unique password with at least
              8 characters. Supabase may require additional
              verification for sensitive account changes.
            </p>
          </section>
        </div>

        <div className="mt-8">
          <button
            type="button"
            onClick={() => router.back()}
            className={`min-h-[40px] border-b border-[#A87F35] pb-0.5 text-sm font-medium hover:text-[#6B2D4F] ${focusClass}`}
          >
            ← Back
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
