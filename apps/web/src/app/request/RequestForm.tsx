'use client';

import Link from 'next/link';
import { useState } from 'react';

import { createClient } from '@/lib/supabase/client';

export default function RequestForm() {
  const [name, setName] = useState('');
  const [songName, setSongName] = useState('');
  const [language, setLanguage] = useState('Telugu');
  const [message, setMessage] = useState('');
  const [copied, setCopied] = useState(false);
  const [copyFailed, setCopyFailed] = useState(false);
  const [sending, setSending] = useState(false);
  const [sent, setSent] = useState(false);
  const [sendFailed, setSendFailed] = useState(false);

  function requestText() {
    const lines = ['Song request — WorshipVerse', ''];
    if (name.trim()) lines.push(`Name: ${name.trim()}`);
    lines.push(`Song: ${songName.trim()}`);
    lines.push(`Language: ${language}`);
    if (message.trim()) {
      lines.push('');
      lines.push(message.trim());
    }
    return lines.join('\n');
  }

  async function sendRequest() {
    if (!songName.trim() || sending) return;
    setSending(true);
    setSent(false);
    setSendFailed(false);
    setCopied(false);
    setCopyFailed(false);
    try {
      const supabase = createClient();
      const { error } = await supabase.from('song_requests').insert({
        name: name.trim() || null,
        song_name: songName.trim(),
        language,
        message: message.trim() || null,
      });
      if (error) throw error;
      setSent(true);
      setSongName('');
      setMessage('');
    } catch {
      // e.g. song_requests table not created yet — copy fallback below.
      setSendFailed(true);
    } finally {
      setSending(false);
    }
  }

  async function copyRequest() {
    setCopied(false);
    setCopyFailed(false);
    try {
      await navigator.clipboard.writeText(requestText());
      setCopied(true);
    } catch {
      setCopyFailed(true);
    }
  }

  const inputClass =
    'mt-2 w-full border border-[#C9B995] bg-[#FFFDF8] px-4 py-3 font-serif text-base text-[#2E1537] outline-none placeholder:text-[#B4A68E] focus:border-[#2E1537]';
  const labelClass =
    'block text-[11px] font-semibold tracking-[0.22em] text-[#A87F35] uppercase';

  return (
    <main className="min-h-screen bg-[#FAF6EE] text-[#2E1537]">
      <header className="border-b border-[#DDD2BE]">
        <div className="mx-auto max-w-5xl px-5 py-3.5 sm:px-8">
          <Link href="/" className="font-serif text-xl font-bold tracking-tight">
            WorshipVerse
            <span className="mt-0.5 block text-[9px] font-sans font-medium tracking-[0.28em] text-[#A87F35] uppercase">
              Sharon A.G. Church
            </span>
          </Link>
        </div>
      </header>

      <section className="mx-auto max-w-2xl px-5 pt-8 pb-14 sm:px-8">
        <p className="text-[11px] font-semibold tracking-[0.22em] text-[#A87F35] uppercase">
          పాట కోరండి
        </p>
        <h1 className="mt-3 font-serif text-4xl font-bold tracking-tight">
          Request a Song
        </h1>
        <p className="mt-3 text-sm leading-6 text-[#5C4A63]">
          WorshipVerse లో లేని పాట కావాలంటే ఇక్కడ రాయండి. / Tell us which
          song you would like added.
        </p>

        <div className="mt-8 space-y-6">
          <div>
            <label htmlFor="request-name" className={labelClass}>
              Your name{' '}
              <span className="text-[#8A7A68] normal-case">(optional)</span>
            </label>
            <input
              id="request-name"
              type="text"
              value={name}
              onChange={(event) => setName(event.target.value)}
              placeholder="Name"
              autoComplete="name"
              className={inputClass}
            />
          </div>

          <div>
            <label htmlFor="request-song" className={labelClass}>
              Song name
            </label>
            <input
              id="request-song"
              type="text"
              value={songName}
              onChange={(event) => setSongName(event.target.value)}
              placeholder="పాట పేరు / Song title"
              className={inputClass}
            />
          </div>

          <div>
            <label htmlFor="request-language" className={labelClass}>
              Language
            </label>
            <select
              id="request-language"
              value={language}
              onChange={(event) => setLanguage(event.target.value)}
              className={inputClass}
            >
              <option>Telugu</option>
              <option>English</option>
              <option>Hindi</option>
              <option>Other</option>
            </select>
          </div>

          <div>
            <label htmlFor="request-message" className={labelClass}>
              Anything else{' '}
              <span className="text-[#8A7A68] normal-case">(optional)</span>
            </label>
            <textarea
              id="request-message"
              value={message}
              onChange={(event) => setMessage(event.target.value)}
              placeholder="Singer, album, or where you heard it..."
              rows={5}
              className={inputClass}
            />
          </div>

          <div className="border border-[#C9B995] bg-[#FFFDF8] px-5 py-5">
            {sent ? (
              <>
                <p className="font-serif text-lg font-bold">
                  Thank you — request received.
                </p>
                <p className="mt-1.5 text-sm leading-6 text-[#5C4A63]">
                  ధన్యవాదాలు! The church team will look at adding this song.
                  You can request another song above.
                </p>
              </>
            ) : (
              <p className="text-sm leading-6 text-[#5C4A63]">
                Send your request to the church team, or copy it and share it
                with them directly.
              </p>
            )}
            {sendFailed && (
              <p className="mt-3 text-sm leading-6 text-[#9B2C2C]">
                Your request could not be sent right now. Please copy it
                below and share it with the church team directly.
              </p>
            )}
            <div className="mt-4 flex flex-wrap gap-3">
              <button
                type="button"
                onClick={sendRequest}
                disabled={!songName.trim() || sending}
                className="min-h-[48px] bg-[#2E1537] px-6 text-sm font-semibold tracking-[0.08em] text-[#FAF6EE] uppercase hover:bg-[#43204F] disabled:cursor-not-allowed disabled:opacity-50"
              >
                {sending ? 'Sending...' : 'Send Request'}
              </button>
              <button
                type="button"
                onClick={copyRequest}
                disabled={!songName.trim()}
                className="min-h-[48px] border border-[#2E1537] px-6 text-sm font-semibold tracking-[0.08em] text-[#2E1537] uppercase hover:bg-[#F3ECDD] disabled:cursor-not-allowed disabled:opacity-50"
              >
                {copied ? 'Copied ✓' : 'Copy My Request'}
              </button>
            </div>
            {copyFailed && (
              <p className="mt-3 text-sm text-[#9B2C2C]">
                Copy did not work on this device. Please take a screenshot of
                your text instead.
              </p>
            )}
          </div>
        </div>

        <p className="mt-10 border-t border-[#DDD2BE] pt-5">
          <Link
            href="/"
            className="font-serif text-base font-bold hover:text-[#6B2D4F] hover:underline hover:underline-offset-4"
          >
            ← Back to songs
          </Link>
        </p>
      </section>
    </main>
  );
}
