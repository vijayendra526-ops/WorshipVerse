'use client';

import { useEffect, useState } from 'react';

// World English Bible (public domain), rotated by day of year.
const VERSES_OF_THE_DAY = [
  {
    text: 'This is the day that Yahweh has made. We will rejoice and be glad in it!',
    reference: 'Psalm 118:24',
  },
  {
    text: 'God is our refuge and strength, a very present help in trouble.',
    reference: 'Psalm 46:1',
  },
  {
    text: 'I can do all things through Christ, who strengthens me.',
    reference: 'Philippians 4:13',
  },
  {
    text: 'They are new every morning. Great is your faithfulness.',
    reference: 'Lamentations 3:23',
  },
  {
    text: 'Let the words of my mouth and the meditation of my heart be acceptable in your sight, Yahweh, my rock, and my redeemer.',
    reference: 'Psalm 19:14',
  },
  {
    text: 'Sing to Yahweh a new song! Sing to Yahweh, all the earth.',
    reference: 'Psalm 96:1',
  },
  {
    text: 'Rejoice in the Lord always! Again I will say, “Rejoice!”',
    reference: 'Philippians 4:4',
  },
  {
    text: 'Yahweh is my shepherd; I shall lack nothing.',
    reference: 'Psalm 23:1',
  },
  {
    text: 'Yahweh is my light and my salvation. Whom shall I fear? Yahweh is the strength of my life. Of whom shall I be afraid?',
    reference: 'Psalm 27:1',
  },
  {
    text: 'Oh taste and see that Yahweh is good. Blessed is the man who takes refuge in him.',
    reference: 'Psalm 34:8',
  },
  {
    text: 'Delight yourself also in Yahweh, and he will give you the desires of your heart.',
    reference: 'Psalm 37:4',
  },
  {
    text: 'Hope in God! For I shall still praise him, my Savior, my God.',
    reference: 'Psalm 42:11',
  },
  {
    text: 'Create in me a clean heart, O God. Renew a right spirit within me.',
    reference: 'Psalm 51:10',
  },
  {
    text: 'Cast your burden on Yahweh and he will sustain you. He will never allow the righteous to be moved.',
    reference: 'Psalm 55:22',
  },
  {
    text: 'My flesh and my heart fails, but God is the strength of my heart and my portion forever.',
    reference: 'Psalm 73:26',
  },
  {
    text: 'So teach us to number our days, that we may gain a heart of wisdom.',
    reference: 'Psalm 90:12',
  },
  {
    text: 'Enter into his gates with thanksgiving, and into his courts with praise. Give thanks to him, and bless his name.',
    reference: 'Psalm 100:4',
  },
  {
    text: 'Praise Yahweh, my soul, and don’t forget all his benefits.',
    reference: 'Psalm 103:2',
  },
  {
    text: 'I will lift up my eyes to the hills. Where does my help come from? My help comes from Yahweh, who made heaven and earth.',
    reference: 'Psalm 121:1-2',
  },
  {
    text: 'Give thanks to Yahweh, for he is good; for his loving kindness endures forever.',
    reference: 'Psalm 136:1',
  },
  {
    text: 'Yahweh is near to all those who call on him, to all who call on him in truth.',
    reference: 'Psalm 145:18',
  },
  {
    text: 'Trust in Yahweh with all your heart, and don’t lean on your own understanding.',
    reference: 'Proverbs 3:5',
  },
  {
    text: 'Those who wait for Yahweh will renew their strength. They will mount up with wings like eagles. They will run, and not be weary. They will walk, and not faint.',
    reference: 'Isaiah 40:31',
  },
  {
    text: 'Don’t you be afraid, for I am with you. Don’t be dismayed, for I am your God. I will strengthen you. Yes, I will help you.',
    reference: 'Isaiah 41:10',
  },
  {
    text: 'For I know the thoughts that I think toward you, says Yahweh, thoughts of peace, and not of evil, to give you hope and a future.',
    reference: 'Jeremiah 29:11',
  },
  {
    text: 'Come to me, all you who labor and are heavily burdened, and I will give you rest.',
    reference: 'Matthew 11:28',
  },
  {
    text: 'Peace I leave with you. My peace I give to you. Don’t let your heart be troubled, neither let it be fearful.',
    reference: 'John 14:27',
  },
  {
    text: 'We know that all things work together for good for those who love God, to those who are called according to his purpose.',
    reference: 'Romans 8:28',
  },
  {
    text: 'Now may the God of hope fill you with all joy and peace in believing, that you may abound in hope, in the power of the Holy Spirit.',
    reference: 'Romans 15:13',
  },
  {
    text: 'The fruit of the Spirit is love, joy, peace, patience, kindness, goodness, faith, gentleness, and self-control.',
    reference: 'Galatians 5:22-23',
  },
];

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
    <figure className="border-y border-[#DDD2BE] py-4">
      <figcaption className="text-[10px] font-semibold tracking-[0.22em] text-[#A87F35] uppercase">
        Verse of the Day
      </figcaption>
      <blockquote className="mt-1.5 font-serif text-base leading-relaxed text-[#2E1537] italic sm:text-lg">
        “{verse.text}”
      </blockquote>
      <p className="mt-1 text-[10px] font-semibold tracking-[0.18em] text-[#8A7A68] uppercase">
        {verse.reference} · World English Bible
      </p>
    </figure>
  );
}
