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
    <figure className="wv-verse rounded-3xl px-5 py-5 sm:px-7 sm:py-6">
      <figcaption className="text-[10px] font-semibold tracking-[0.22em] text-[#A87F35] uppercase">
        Verse of the Day
      </figcaption>
      <blockquote className="mt-1.5 font-serif text-lg leading-relaxed text-[#2E1537] sm:text-xl">
        “{verse.telugu}”
      </blockquote>
      <p className="mt-2 font-serif text-sm leading-relaxed text-[#6B2D4F] italic sm:text-base">
        “{verse.text}”
      </p>
      <div className="mt-3 flex flex-wrap items-center justify-between gap-3">
        <p className="text-[10px] font-semibold tracking-[0.18em] text-[#8A7A68] uppercase">
          {verse.reference} · Telugu BSI · World English Bible
        </p>
        <a
          href={`https://wa.me/?text=${encodeURIComponent(
            `“${verse.telugu}”\n“${verse.text}”\n— ${verse.reference}\nWorshipVerse · Sharon A.G. Church\nhttps://teluguworshipverse.vercel.app`
          )}`}
          target="_blank"
          rel="noopener noreferrer"
          className="wv-press inline-flex min-h-[40px] items-center rounded-full border border-[#D8B66C]/60 px-4 py-2 text-xs font-semibold text-[#F7EFE0] hover:bg-white/10"
        >
          Share on WhatsApp
        </a>
      </div>
    </figure>
  );
}
