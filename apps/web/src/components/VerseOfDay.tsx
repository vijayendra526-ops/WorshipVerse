'use client';

import { useEffect, useState } from 'react';

// Telugu text: పరిశుద్ధ గ్రంథము (BSI) wording, verified against
// public Telugu Bible pages (thuthi.in, bible.com TELUBSI,
// Sajeeva Vahini). English: World English Bible (public domain).
// Rotated by day of year.
const VERSES_OF_THE_DAY = [
  {
    text: 'This is the day that Yahweh has made. We will rejoice and be glad in it!',
    telugu: 'ఇది యెహోవా ఏర్పాటు చేసిన దినము దీనియందు మనము ఉత్సహించి సంతోషించెదము.',
    reference: 'Psalm 118:24',
  },
  {
    text: 'God is our refuge and strength, a very present help in trouble.',
    telugu: 'దేవుడు మనకు ఆశ్రయమును దుర్గమునై యున్నాడు ఆపత్కాలములో ఆయన నమ్ముకొనదగిన సహాయకుడు.',
    reference: 'Psalm 46:1',
  },
  {
    text: 'I can do all things through Christ, who strengthens me.',
    telugu: 'నన్ను బలపరచువానియందే నేను సమస్తమును చేయగలను.',
    reference: 'Philippians 4:13',
  },
  {
    text: 'They are new every morning. Great is your faithfulness.',
    telugu: 'అనుదినము నూతనముగా ఆయనకు వాత్సల్యత పుట్టుచున్నది నీవు ఎంతైన నమ్మదగినవాడవు.',
    reference: 'Lamentations 3:23',
  },
  {
    text: 'Let the words of my mouth and the meditation of my heart be acceptable in your sight, Yahweh, my rock, and my redeemer.',
    telugu: 'యెహోవా, నా ఆశ్రయదుర్గమా, నా విమోచకుడా, నా నోటి మాటలును నా హృదయ ధ్యానమును నీ దృష్టికి అంగీకారములగును గాక.',
    reference: 'Psalm 19:14',
  },
  {
    text: 'Sing to Yahweh a new song! Sing to Yahweh, all the earth.',
    telugu: 'యెహోవామీద క్రొత్త కీర్తన పాడుడి సర్వభూజనులారా, యెహోవామీద పాడుడి.',
    reference: 'Psalm 96:1',
  },
  {
    text: 'Rejoice in the Lord always! Again I will say, “Rejoice!”',
    telugu: 'ఎల్లప్పుడును ప్రభువునందు ఆనందించుడి, మరల చెప్పుదును ఆనందించుడి.',
    reference: 'Philippians 4:4',
  },
  {
    text: 'Yahweh is my shepherd; I shall lack nothing.',
    telugu: 'యెహోవా నా కాపరి నాకు లేమి కలుగదు.',
    reference: 'Psalm 23:1',
  },
  {
    text: 'Yahweh is my light and my salvation. Whom shall I fear? Yahweh is the strength of my life. Of whom shall I be afraid?',
    telugu: 'యెహోవా నాకు వెలుగును రక్షణయునైయున్నాడు, నేను ఎవరికి భయపడుదును? యెహోవా నా ప్రాణదుర్గము, ఎవరికి వెరతును?',
    reference: 'Psalm 27:1',
  },
  {
    text: 'Oh taste and see that Yahweh is good. Blessed is the man who takes refuge in him.',
    telugu: 'యెహోవా ఉత్తముడని రుచి చూచి తెలిసికొనుడి ఆయనను ఆశ్రయించు నరుడు ధన్యుడు.',
    reference: 'Psalm 34:8',
  },
  {
    text: 'Delight yourself also in Yahweh, and he will give you the desires of your heart.',
    telugu: 'యెహోవానుబట్టి సంతోషించుము ఆయన నీ హృదయవాంఛలను తీర్చును.',
    reference: 'Psalm 37:4',
  },
  {
    text: 'Hope in God! For I shall still praise him, my Savior, my God.',
    telugu: 'నా ప్రాణమా, నీవేల క్రుంగియున్నావు? నాలో నీవేల తొందరపడుచున్నావు? దేవునియందు నిరీక్షణ యుంచుము, ఆయనే నా రక్షణకర్త నా దేవుడు ఇంకను నేనాయనను స్తుతించెదను.',
    reference: 'Psalm 42:11',
  },
  {
    text: 'Create in me a clean heart, O God. Renew a right spirit within me.',
    telugu: 'దేవా, నాయందు శుద్ధహృదయము కలుగజేయుము నా అంతరంగములో స్థిరమైన మనస్సును నూతనముగా పుట్టించుము.',
    reference: 'Psalm 51:10',
  },
  {
    text: 'Cast your burden on Yahweh and he will sustain you. He will never allow the righteous to be moved.',
    telugu: 'నీ భారము యెహోవామీద మోపుము ఆయనే నిన్ను ఆదుకొనును నీతిమంతులను ఆయన ఎన్నడును కదలనీయడు.',
    reference: 'Psalm 55:22',
  },
  {
    text: 'My flesh and my heart fails, but God is the strength of my heart and my portion forever.',
    telugu: 'నా శరీరము నా హృదయము క్షీణించిపోయినను దేవుడు నిత్యము నా హృదయమునకు ఆశ్రయ దుర్గమును స్వాస్థ్యమునై యున్నాడు.',
    reference: 'Psalm 73:26',
  },
  {
    text: 'So teach us to number our days, that we may gain a heart of wisdom.',
    telugu: 'మాకు జ్ఞానహృదయము కలుగునట్లుగా చేయుము మా దినములు లెక్కించుటకు మాకు నేర్పుము.',
    reference: 'Psalm 90:12',
  },
  {
    text: 'Enter into his gates with thanksgiving, and into his courts with praise. Give thanks to him, and bless his name.',
    telugu: 'కృతజ్ఞతార్పణలు చెల్లించుచు ఆయన గుమ్మములలో ప్రవేశించుడి కీర్తనలు పాడుచు ఆయన ఆవరణములలో ప్రవేశించుడి ఆయనను స్తుతించుడి ఆయన నామమును ఘనపరచుడి.',
    reference: 'Psalm 100:4',
  },
  {
    text: 'Praise Yahweh, my soul, and don’t forget all his benefits.',
    telugu: 'నా ప్రాణమా, యెహోవాను సన్నుతించుము ఆయన చేసిన ఉపకారములలో దేనిని మరువకుము.',
    reference: 'Psalm 103:2',
  },
  {
    text: 'I will lift up my eyes to the hills. Where does my help come from? My help comes from Yahweh, who made heaven and earth.',
    telugu: 'కొండలతట్టు నా కన్ను లెత్తుచున్నాను నాకు సహాయము ఎక్కడ నుండి వచ్చును? యెహోవావలననే నాకు సహాయము కలుగును ఆయన భూమ్యాకాశములను సృజించినవాడు.',
    reference: 'Psalm 121:1-2',
  },
  {
    text: 'Give thanks to Yahweh, for he is good; for his loving kindness endures forever.',
    telugu: 'యెహోవా దయాళుడు ఆయనకు కృతజ్ఞతా స్తుతులు చెల్లించుడి ఆయన కృప నిరంతరముండును.',
    reference: 'Psalm 136:1',
  },
  {
    text: 'Yahweh is near to all those who call on him, to all who call on him in truth.',
    telugu: 'తనకు మొఱ్ఱపెట్టువారి కందరికి తనకు నిజముగా మొఱ్ఱపెట్టువారి కందరికి యెహోవా సమీపముగా ఉన్నాడు.',
    reference: 'Psalm 145:18',
  },
  {
    text: 'Trust in Yahweh with all your heart, and don’t lean on your own understanding.',
    telugu: 'నీ స్వబుద్ధిని ఆధారము చేసికొనక నీ పూర్ణహృదయముతో యెహోవాయందు నమ్మక ముంచుము.',
    reference: 'Proverbs 3:5',
  },
  {
    text: 'Those who wait for Yahweh will renew their strength. They will mount up with wings like eagles. They will run, and not be weary. They will walk, and not faint.',
    telugu: 'యెహోవాకొరకు ఎదురు చూచువారు నూతన బలము పొందుదురు వారు పక్షిరాజులవలె రెక్కలు చాపి పైకి ఎగురుదురు అలయక పరుగెత్తుదురు సొమ్మసిల్లక నడిచిపోవుదురు.',
    reference: 'Isaiah 40:31',
  },
  {
    text: 'Don’t you be afraid, for I am with you. Don’t be dismayed, for I am your God. I will strengthen you. Yes, I will help you.',
    telugu: 'నీవు నా దాసుడవనియు నేను నిన్ను ఉపేక్షింపక యేర్పరచుకొంటిననియు నేను నీతో చెప్పియున్నాను నీకు తోడైయున్నాను భయపడకుము నేను నీ దేవుడనై యున్నాను దిగులుపడకుము నేను నిన్ను బలపరతును నీకు సహాయము చేయువాడను నేనే నీతియను నా దక్షిణహస్తముతో నిన్ను ఆదుకొందును.',
    reference: 'Isaiah 41:10',
  },
  {
    text: 'For I know the thoughts that I think toward you, says Yahweh, thoughts of peace, and not of evil, to give you hope and a future.',
    telugu: 'నేను మిమ్మునుగూర్చి ఉద్దేశించిన సంగతులను నేనెరుగుదును, రాబోవు కాలమందు మీకు నిరీక్షణకలుగునట్లుగా అవి సమాధానకరమైన ఉద్దేశములేగాని హానికరమైనవి కావు; ఇదే యెహోవా వాక్కు.',
    reference: 'Jeremiah 29:11',
  },
  {
    text: 'Come to me, all you who labor and are heavily burdened, and I will give you rest.',
    telugu: 'ప్రయాసపడి భారము మోసికొనుచున్న సమస్త జనులారా, నా యొద్దకు రండి; నేను మీకు విశ్రాంతి కలుగ జేతును.',
    reference: 'Matthew 11:28',
  },
  {
    text: 'Peace I leave with you. My peace I give to you. Don’t let your heart be troubled, neither let it be fearful.',
    telugu: 'శాంతి మీ కనుగ్రహించి వెళ్లుచున్నాను; నా శాంతినే మీ కనుగ్రహించుచున్నాను; లోకమిచ్చు నట్టుగా నేను మీ కనుగ్రహించుటలేదు; మీ హృదయమును కలవరపడనియ్యకుడి, వెరవనియ్యకుడి.',
    reference: 'John 14:27',
  },
  {
    text: 'We know that all things work together for good for those who love God, to those who are called according to his purpose.',
    telugu: 'దేవుని ప్రేమించువారికి, అనగా ఆయన సంకల్పముచొప్పున పిలువబడినవారికి, మేలుకలుగుటకై సమస్తమును సమకూడి జరుగుచున్నవని యెరుగుదుము.',
    reference: 'Romans 8:28',
  },
  {
    text: 'Now may the God of hope fill you with all joy and peace in believing, that you may abound in hope, in the power of the Holy Spirit.',
    telugu: 'కాగా మీరు పరిశుద్ధాత్మశక్తి పొంది, విస్తారముగా నిరీక్షణ గలవారగుటకు నిరీక్షణకర్తయగు దేవుడు విశ్వాసము ద్వారా సమస్తానందముతోను సమాధానముతోను మిమ్మును నింపునుగాక.',
    reference: 'Romans 15:13',
  },
  {
    text: 'The fruit of the Spirit is love, joy, peace, patience, kindness, goodness, faith, gentleness, and self-control.',
    telugu: 'అయితే ఆత్మ ఫలమేమనగా, ప్రేమ, సంతోషము, సమాధానము, దీర్ఘశాంతము, దయాళుత్వము, మంచితనము, విశ్వాసము, సాత్వికము, ఆశానిగ్రహము. ఇట్టివాటికి విరోధమైన నియమమేదియులేదు.',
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
