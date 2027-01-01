'use client';

import { useEffect, useState } from 'react';
import { VERSES_OF_THE_DAY } from '@/lib/verses';

// Compact Verse of the Day strip for the top of the song library.
// Rotates daily by day of year; set after mount to avoid a
// server/client hydration mismatch.
export default function VerseOfDay() {
  const [verseIndex, setVerseIndex] = useState(0);

  useEffect(() => {
    const now = new Date();
    const startOfYear = new Date(now.getFullYear(), 0, 0);
    const dayOfYear = Math.floor(
      (now.getTime() - startOfYear.getTime()) / 86400000
    );
    setVerseIndex(dayOfYear % VERSES_OF_THE_DAY.length);
  }, []);

  const verse = VERSES_OF_THE_DAY[verseIndex];

  return (
    <figure className="wv-verse rounded-3xl px-4 py-4 sm:px-8 sm:py-6">
      <figcaption className="wv-caption font-semibold tracking-[0.18em] uppercase">
        Verse of the Day
      </figcaption>
      <blockquote className="wv-headline mt-2 font-serif">
        “{verse.telugu}”
      </blockquote>
      <p className="wv-body mt-2 font-serif italic">
        “{verse.text}”
      </p>
      <div className="mt-3 flex flex-wrap items-center justify-between gap-3">
        <p className="wv-caption font-semibold tracking-[0.14em] uppercase">
          {verse.reference} · Telugu BSI · World English Bible
        </p>
        <a
          href={`https://wa.me/?text=${encodeURIComponent(
            `“${verse.telugu}”\n“${verse.text}”\n— ${verse.reference}\nWorshipVerse · Sharon A.G. Church\nhttps://teluguworshipverse.vercel.app`
          )}`}
          target="_blank"
          rel="noopener noreferrer"
          className="wv-press inline-flex min-h-[44px] items-center rounded-full border border-[#D8B66C]/60 px-4 py-2 text-xs font-semibold text-[#F7EFE0] hover:bg-white/10"
        >
          Share on WhatsApp
        </a>
      </div>
    </figure>
  );
}
