
'use client';

import Image from 'next/image';
import Link from 'next/link';
import { useEffect, useState } from 'react';
import { createClient } from '@/lib/supabase/client';

type LatestSong = {
  id: string;
  title: string;
  artist: string | null;
  language: 'te' | 'en';
  created_at: string;
};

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

function isNewSong(createdAt?: string | null) {
  if (!createdAt) return false;
  const created = new Date(createdAt).getTime();
  if (!Number.isFinite(created)) return false;
  const ageMs = Date.now() - created;
  return ageMs >= 0 && ageMs <= 30 * 24 * 60 * 60 * 1000;
}

export default function HomePage() {
  const [language, setLanguage] = useState<'en' | 'te'>('te');
  const [userEmail, setUserEmail] = useState('');
  const [profileOpen, setProfileOpen] = useState(false);
  const [latestSongs, setLatestSongs] = useState<LatestSong[]>([]);
  const [verseIndex, setVerseIndex] = useState<number | null>(null);

  const isTelugu = language === 'te';

  // Load authentication state only after the component mounts.
  useEffect(() => {
    const supabase = createClient();
    let active = true;

    supabase.auth.getUser().then(({ data }) => {
      if (active) {
        setUserEmail(data.user?.email ?? '');
      }
    });

    const { data: listener } = supabase.auth.onAuthStateChange(
      (_event, session) => {
        if (active) {
          setUserEmail(session?.user?.email ?? '');
        }
      }
    );

    return () => {
      active = false;
      listener.subscription.unsubscribe();
    };
  }, []);

  // Latest additions and verse of the day, loaded after mount.
  useEffect(() => {
    const now = new Date();
    const startOfYear = new Date(now.getFullYear(), 0, 0);
    const dayOfYear = Math.floor(
      (now.getTime() - startOfYear.getTime()) / 86400000
    );
    setVerseIndex(dayOfYear % VERSES_OF_THE_DAY.length);

    let active = true;
    const supabase = createClient();
    supabase
      .from('songs')
      .select('id, title, artist, language, created_at')
      .order('created_at', { ascending: false })
      .limit(6)
      .then(({ data, error }) => {
        if (active && !error && data) {
          setLatestSongs((data as LatestSong[]).slice(0, 6));
        }
      });

    return () => {
      active = false;
    };
  }, []);

  async function handleSignOut() {
    const supabase = createClient();
    const { error } = await supabase.auth.signOut();

    if (error) {
      alert(error.message);
      return;
    }

    window.location.href = '/login';
  }

  const features = [
    {
      title: isTelugu ? 'ఆరాధన గీతాలు' : 'Worship Library',
      description: isTelugu
        ? 'తెలుగు మరియు ఆంగ్ల ఆరాధన పాటలను కనుగొనండి.'
        : 'Discover Christian worship songs in Telugu and English.',
    },
    {
      title: isTelugu ? 'ఆఫ్‌లైన్ వినియోగం' : 'Offline Listening',
      description: isTelugu
        ? 'పాటలను డౌన్‌లోడ్ చేసి ఎప్పుడైనా వినండి.'
        : 'Download songs and access them even without internet.',
    },
    {
      title: isTelugu ? 'ఇష్టమైన పాటలు' : 'Your Favourites',
      description: isTelugu
        ? 'మీకు ఇష్టమైన పాటలను భద్రపరచుకోండి.'
        : 'Save your favourite songs for quick access.',
    },
    {
      title: isTelugu ? 'వ్యక్తిగత ప్లేలిస్టులు' : 'Personal Playlists',
      description: isTelugu
        ? 'మీ పాటలతో ప్రత్యేకమైన ప్లేలిస్టులు సృష్టించండి.'
        : 'Create playlists and organise the songs you love.',
    },
  ];

  const labelClass =
    'text-[11px] font-semibold uppercase tracking-[0.22em] text-[#A87F35]';

  return (
    <main className="min-h-screen bg-[#FAF6EE] text-[#2E1537]">
      {/* Masthead */}
      <header className="sticky top-0 z-50 border-b border-[#DDD2BE] bg-[#FAF6EE]">
        <div className="mx-auto flex max-w-6xl items-center justify-between gap-2 px-3.5 py-3 sm:gap-3 sm:px-8">
          <Link href="/" className="flex min-w-0 items-center gap-2.5 sm:gap-3">
            <Image
              src="/images/worshipverse-logo.png"
              alt="WorshipVerse logo"
              width={40}
              height={40}
              priority
              className="h-8 w-8 object-contain sm:h-10 sm:w-10"
            />
            <span>
              <span className="block font-serif text-base leading-none font-bold tracking-tight whitespace-nowrap sm:text-xl">
                WorshipVerse
              </span>
              <span className="mt-1 hidden text-[9px] tracking-[0.16em] whitespace-nowrap text-[#A87F35] min-[420px]:block sm:tracking-[0.28em]">
                SHARON A.G. CHURCH
              </span>
            </span>
          </Link>

          <nav className="hidden items-center gap-8 text-[12px] font-medium tracking-[0.14em] text-[#5C4A63] uppercase lg:flex">
            <Link href="#home" className="hover:text-[#2E1537] hover:underline hover:underline-offset-4">
              Home
            </Link>
            <Link href="#languages" className="hover:text-[#2E1537] hover:underline hover:underline-offset-4">
              Languages
            </Link>
            <Link href="#features" className="hover:text-[#2E1537] hover:underline hover:underline-offset-4">
              Features
            </Link>
            <Link href="/download" className="hover:text-[#2E1537] hover:underline hover:underline-offset-4">
              Download
            </Link>
          </nav>

          <div className="flex shrink-0 items-center gap-2.5 sm:gap-4">
            <button
              type="button"
              onClick={() => setLanguage(isTelugu ? 'en' : 'te')}
              className="border-b border-[#A87F35] pb-0.5 text-[13px] font-medium whitespace-nowrap text-[#2E1537] sm:text-sm"
            >
              {isTelugu ? (
                <>
                  <span className="sm:hidden">EN</span>
                  <span className="hidden sm:inline">English</span>
                </>
              ) : (
                'తెలుగు'
              )}
            </button>

            {userEmail ? (
              <div className="relative">
                <button
                  type="button"
                  onClick={() => setProfileOpen(!profileOpen)}
                  aria-expanded={profileOpen}
                  className="flex items-center gap-2 border border-[#2E1537] px-3 py-2 text-sm font-medium"
                >
                  <span className="flex h-6 w-6 items-center justify-center bg-[#2E1537] text-xs font-bold text-[#FAF6EE]">
                    {userEmail[0].toUpperCase()}
                  </span>
                  <span className="hidden sm:inline">My Account</span>
                  <span aria-hidden="true">⌄</span>
                </button>

                {profileOpen && (
                  <>
                    <button
                      type="button"
                      aria-label="Close account menu"
                      className="fixed inset-0 z-40 cursor-default"
                      onClick={() => setProfileOpen(false)}
                    />
                    <div className="absolute top-full right-0 z-50 mt-2 w-64 border border-[#DDD2BE] bg-[#FFFDF8]">
                      <div className="border-b border-[#DDD2BE] px-4 py-3">
                        <p className="text-[11px] tracking-[0.18em] text-[#8A7A68] uppercase">
                          Signed in as
                        </p>
                        <p className="mt-1 truncate text-sm font-semibold">
                          {userEmail}
                        </p>
                      </div>
                      <div className="py-1">
                        {[
                          ['My Profile', '/profile'],
                          ['My Favourites', '/favourites'],
                          ['My Playlists', '/playlists'],
                          ['Account Settings', '/settings'],
                        ].map(([label, href]) => (
                          <Link
                            key={href}
                            href={href}
                            onClick={() => setProfileOpen(false)}
                            className="block px-4 py-2.5 text-sm hover:bg-[#F3ECDD]"
                          >
                            {label}
                          </Link>
                        ))}
                      </div>
                      <button
                        type="button"
                        onClick={handleSignOut}
                        className="w-full border-t border-[#DDD2BE] px-4 py-3 text-left text-sm font-semibold text-[#9B2C2C] hover:bg-[#F9EFEA]"
                      >
                        Sign Out
                      </button>
                    </div>
                  </>
                )}
              </div>
            ) : (
              <Link
                href="/login"
                className="bg-[#2E1537] px-2.5 py-2.5 text-[13px] font-semibold whitespace-nowrap sm:px-4 sm:text-sm text-[#FAF6EE] hover:bg-[#43204F]"
              >
                Sign In
              </Link>
            )}
          </div>
        </div>

        <nav className="flex items-center gap-7 border-t border-[#E7DCC8] px-5 py-2.5 text-[11px] font-medium tracking-[0.14em] text-[#5C4A63] uppercase lg:hidden">
          <Link href="#languages">Languages</Link>
          <Link href="#features">Features</Link>
          <Link href="/download">Download</Link>
        </nav>
      </header>

      {/* Hero — editorial split */}
      <section id="home" className="border-b border-[#DDD2BE]">
        <div className="mx-auto grid max-w-6xl lg:grid-cols-2">
          <div className="px-5 py-14 sm:px-8 sm:py-20 lg:py-24 lg:pr-14">
            <p className={labelClass}>
              {isTelugu ? 'ఆరాధన · స్తుతి · గీతాలు' : 'Worship · Praise · Songs'}
            </p>
            <div className="mt-5 h-px w-14 bg-[#A87F35]" />
            <h2 className="mt-6 font-serif text-[42px] leading-[1.12] font-bold tracking-tight text-[#2E1537] sm:text-6xl">
              {isTelugu ? 'ప్రతి పాట ఒక ప్రార్థన.' : 'Songs of Worship'}
              <span className="mt-1 block font-normal text-[#6B2D4F] italic">
                {isTelugu ? 'ప్రతి వాక్యం ఒక స్తుతి.' : 'for Every Heart.'}
              </span>
            </h2>
            <p className="mt-6 max-w-md text-base leading-8 text-[#5C4A63]">
              {isTelugu
                ? 'తెలుగు మరియు ఆంగ్ల క్రైస్తవ ఆరాధన గీతాలను ఒకే చోట కనుగొనండి. మీ హృదయాన్ని ఆరాధనతో నింపుకోండి.'
                : 'Discover Telugu and English Christian worship songs, lyrics and praise in one beautiful place.'}
            </p>

            <div className="mt-9 flex flex-wrap items-center gap-3">
              <Link
                href="/songs?language=te"
                className="bg-[#2E1537] px-6 py-3.5 text-sm font-semibold text-[#FAF6EE] hover:bg-[#43204F]"
              >
                {isTelugu ? 'పాటలను అన్వేషించండి' : 'Explore Songs'}
              </Link>
              <Link
                href="/download"
                className="border border-[#2E1537] px-6 py-3.5 text-sm font-semibold text-[#2E1537] hover:bg-[#F3ECDD]"
              >
                {isTelugu ? 'యాప్ డౌన్‌లోడ్' : 'Get the App'}
              </Link>
            </div>

            <p className="mt-10 text-[12px] tracking-[0.14em] text-[#8A7A68] uppercase">
              Telugu Worship&nbsp;&nbsp;·&nbsp;&nbsp;English Worship&nbsp;&nbsp;·&nbsp;&nbsp;Praise Together
            </p>
          </div>

          <figure className="relative min-h-[300px] border-t border-[#DDD2BE] lg:min-h-full lg:border-t-0 lg:border-l">
            <Image
              src="/images/worshipverse-hero-artwork.png"
              alt="A cross illuminated by a beautiful sunrise"
              fill
              priority
              sizes="(max-width: 1024px) 100vw, 50vw"
              className="object-cover object-center"
            />
            <figcaption className="absolute right-0 bottom-0 bg-[#2E1537] px-4 py-2 text-[10px] tracking-[0.22em] text-[#E8D5A5] uppercase">
              Sharon A.G. Church
            </figcaption>
          </figure>
        </div>
      </section>

      {/* Index strip */}
      <section className="border-b border-[#DDD2BE] bg-[#FFFDF8]">
        <dl className="mx-auto grid max-w-6xl grid-cols-2 lg:grid-cols-4">
          {[
            ['Worship Library', 'Telugu & English'],
            ['Offline Listening', 'Anytime, Anywhere'],
            ['Your Favourites', 'Save for Later'],
            ['Personal Playlists', 'Organise Easily'],
          ].map(([title, subtitle], index) => (
            <div
              key={title}
              className="border-[#E7DCC8] px-5 py-5 odd:border-r sm:px-8 lg:border-r lg:last:border-r-0"
            >
              <dt className="text-[11px] tracking-[0.18em] text-[#A87F35]">
                {String(index + 1).padStart(2, '0')}
              </dt>
              <dd className="mt-1.5 font-serif text-base font-bold">{title}</dd>
              <dd className="mt-0.5 text-xs text-[#8A7A68]">{subtitle}</dd>
            </div>
          ))}
        </dl>
      </section>

      {/* Verse of the day */}
      {verseIndex !== null && (
        <section className="border-b border-[#DDD2BE]">
          <div className="mx-auto max-w-6xl px-5 py-12 sm:px-8 sm:py-14">
            <p className={labelClass}>Verse of the Day</p>
            <blockquote className="mt-5 border-l-2 border-[#A87F35] pl-5 sm:pl-7">
              <p className="max-w-2xl font-serif text-2xl leading-snug text-[#2E1537] italic sm:text-3xl">
                “{VERSES_OF_THE_DAY[verseIndex].text}”
              </p>
              <footer className="mt-4 text-[11px] font-semibold tracking-[0.22em] text-[#8A7A68] uppercase">
                {VERSES_OF_THE_DAY[verseIndex].reference} · World English Bible
              </footer>
            </blockquote>
          </div>
        </section>
      )}

      {/* Language collections */}
      <section id="languages" className="mx-auto max-w-6xl px-5 py-14 sm:px-8 sm:py-20">
        <div className="flex items-baseline justify-between gap-4 border-b-2 border-[#2E1537] pb-4">
          <div>
            <p className={labelClass}>Explore the collection</p>
            <h2 className="mt-2 font-serif text-3xl font-bold tracking-tight sm:text-4xl">
              Songs in your language
            </h2>
          </div>
          <p className="hidden font-serif text-lg text-[#A87F35] italic sm:block">01</p>
        </div>

        <div className="mt-8 grid gap-px border border-[#DDD2BE] bg-[#DDD2BE] sm:grid-cols-2">
          <Link href="/songs?language=te" className="group bg-[#FFFDF8]">
            <span className="relative block h-44 overflow-hidden sm:h-52">
              <Image
                src="/images/telugu-worship.jpg"
                alt="Telugu Christian worship"
                fill
                sizes="(max-width: 640px) 100vw, 50vw"
                className="object-cover"
              />
            </span>
            <span className="block px-6 py-6 sm:px-8">
              <span className={labelClass}>Telugu collection</span>
              <span className="mt-2 block font-serif text-3xl font-bold group-hover:underline group-hover:underline-offset-4">
                తెలుగు పాటలు
              </span>
              <span className="mt-2 block text-sm text-[#5C4A63]">
                Explore Telugu worship songs
              </span>
              <span className="mt-4 block text-sm font-semibold text-[#6B2D4F]">
                Open the collection →
              </span>
            </span>
          </Link>

          <Link href="/songs?language=en" className="group bg-[#FFFDF8]">
            <span className="relative block h-44 overflow-hidden sm:h-52">
              <Image
                src="/images/english-worship.jpg"
                alt="English Christian worship"
                fill
                sizes="(max-width: 640px) 100vw, 50vw"
                className="object-cover"
              />
            </span>
            <span className="block px-6 py-6 sm:px-8">
              <span className={labelClass}>English collection</span>
              <span className="mt-2 block font-serif text-3xl font-bold group-hover:underline group-hover:underline-offset-4">
                English Songs
              </span>
              <span className="mt-2 block text-sm text-[#5C4A63]">
                Explore English worship songs
              </span>
              <span className="mt-4 block text-sm font-semibold text-[#6B2D4F]">
                Open the collection →
              </span>
            </span>
          </Link>
        </div>
      </section>

      {/* Latest additions */}
      {latestSongs.length > 0 && (
        <section className="mx-auto max-w-6xl px-5 pb-14 sm:px-8 sm:pb-20">
          <div className="flex items-baseline justify-between gap-4 border-b-2 border-[#2E1537] pb-4">
            <div>
              <p className={labelClass}>
                {isTelugu ? 'Latest additions' : 'New in the library'}
              </p>
              <h2 className="mt-2 font-serif text-3xl font-bold tracking-tight sm:text-4xl">
                {isTelugu ? 'కొత్త పాటలు' : 'Latest additions'}
              </h2>
            </div>
            <p className="hidden font-serif text-lg text-[#A87F35] italic sm:block">02</p>
          </div>

          <ol className="border-b border-[#DDD2BE]">
            {latestSongs.map((song, index) => (
              <li
                key={song.id}
                className="flex items-baseline gap-4 border-b border-[#E7DCC8] py-4 last:border-b-0 sm:gap-6"
              >
                <span className="w-10 shrink-0 text-right font-serif text-sm text-[#A87F35] italic tabular-nums">
                  {String(index + 1).padStart(2, '0')}
                </span>
                <Link href={`/songs/${song.id}`} className="group min-w-0 flex-1">
                  <span className="block font-serif text-lg leading-snug font-bold break-words group-hover:text-[#6B2D4F] group-hover:underline group-hover:underline-offset-4 sm:text-xl">
                    {song.title}
                    {isNewSong(song.created_at) && (
                      <span className="ml-2.5 align-middle font-sans text-[10px] font-semibold tracking-[0.22em] text-[#A87F35] uppercase">
                        New
                      </span>
                    )}
                  </span>
                  <span className="mt-0.5 block text-xs tracking-[0.08em] text-[#8A7A68] uppercase">
                    {song.artist || 'WorshipVerse'}
                    {'  ·  '}
                    {song.language === 'te' ? 'తెలుగు' : 'English'}
                  </span>
                </Link>
                <span className="hidden shrink-0 text-xs text-[#8A7A68] tabular-nums sm:block">
                  {new Date(song.created_at).toLocaleDateString('en-GB', {
                    day: 'numeric',
                    month: 'short',
                    year: 'numeric',
                  })}
                </span>
              </li>
            ))}
          </ol>

          <Link
            href="/songs?language=te"
            className="mt-6 inline-block border-b border-[#A87F35] pb-0.5 text-sm font-semibold text-[#6B2D4F] hover:text-[#2E1537]"
          >
            {isTelugu ? 'అన్ని పాటలు చూడండి' : 'View all songs'} →
          </Link>
        </section>
      )}

      {/* Features — numbered index */}
      <section id="features" className="border-y border-[#DDD2BE] bg-[#FFFDF8]">
        <div className="mx-auto max-w-6xl px-5 py-14 sm:px-8 sm:py-20">
          <div className="flex items-baseline justify-between gap-4">
            <div className="max-w-xl">
              <p className={labelClass}>
                {isTelugu ? 'WORSHIPVERSE ప్రత్యేకతలు' : 'Made for your worship'}
              </p>
              <h2 className="mt-2 font-serif text-3xl font-bold tracking-tight sm:text-4xl">
                {isTelugu ? 'ఆరాధనకు మరింత దగ్గరగా' : 'A Better Way to Worship'}
              </h2>
              <p className="mt-3 text-sm leading-7 text-[#5C4A63]">
                {isTelugu
                  ? 'మీ ఆరాధన అనుభవాన్ని సులభంగా మరియు ప్రత్యేకంగా మార్చే సదుపాయాలు.'
                  : 'Thoughtful features to make your worship experience simple and meaningful.'}
              </p>
            </div>
            <p className="hidden font-serif text-lg text-[#A87F35] italic sm:block">03</p>
          </div>

          <ol className="mt-10 border-t border-[#DDD2BE]">
            {features.map((feature, index) => (
              <li
                key={feature.title}
                className="grid grid-cols-[3rem_1fr] gap-x-4 border-b border-[#DDD2BE] py-6 sm:grid-cols-[5rem_1fr_1.2fr] sm:items-baseline"
              >
                <span className="font-serif text-lg text-[#A87F35] italic">
                  {String(index + 1).padStart(2, '0')}
                </span>
                <h3 className="font-serif text-xl font-bold">{feature.title}</h3>
                <p className="col-start-2 mt-1 text-sm leading-7 text-[#5C4A63] sm:col-start-3 sm:mt-0">
                  {feature.description}
                </p>
              </li>
            ))}
          </ol>
        </div>
      </section>

      {/* Call to action */}
      <section className="bg-[#2E1537] text-[#FAF6EE]">
        <div className="mx-auto max-w-6xl px-5 py-16 sm:px-8 sm:py-20">
          <p className="text-[11px] font-semibold tracking-[0.28em] text-[#D8B66C] uppercase">
            Sharon A.G. Church
          </p>
          <div className="mt-5 h-px w-14 bg-[#D8B66C]" />
          <h2 className="mt-6 max-w-2xl font-serif text-4xl leading-tight font-bold tracking-tight sm:text-5xl">
            {isTelugu ? 'ఆరాధనలో మాతో చేరండి' : 'Let’s Worship Together'}
          </h2>
          <p className="mt-4 max-w-xl text-sm leading-8 text-[#D9CBDD] sm:text-base">
            {isTelugu
              ? 'మీ ఆరాధన ప్రయాణాన్ని WorshipVerse తో ప్రారంభించండి.'
              : 'Discover songs, lift your voice and make every moment an offering of praise.'}
          </p>
          <Link
            href="/songs?language=te"
            className="mt-8 inline-block bg-[#FAF6EE] px-6 py-3.5 text-sm font-semibold text-[#2E1537] hover:bg-[#EFE3CC]"
          >
            {isTelugu ? 'ఇప్పుడే ప్రారంభించండి' : 'Start Exploring'} →
          </Link>
        </div>
      </section>

      {/* Footer */}
      <footer className="bg-[#FAF6EE]">
        <div className="mx-auto max-w-6xl px-5 py-12 sm:px-8">
          <div className="flex flex-col gap-8 border-b border-[#DDD2BE] pb-10 md:flex-row md:items-start md:justify-between">
            <div>
              <Link href="/" className="flex items-center gap-3">
                <Image
                  src="/images/worshipverse-logo.png"
                  alt="WorshipVerse logo"
                  width={36}
                  height={36}
                  className="object-contain"
                />
                <span className="font-serif text-xl font-bold">WorshipVerse</span>
              </Link>
              <p className="mt-3 font-serif text-sm text-[#5C4A63] italic">
                Every song, a prayer. Every lyric, an offering.
              </p>
              <p className="mt-2 text-[10px] tracking-[0.28em] text-[#A87F35] uppercase">
                Sharon A.G. Church
              </p>
            </div>

            <nav className="flex flex-wrap gap-x-7 gap-y-3 text-sm text-[#5C4A63]">
              <Link href="/" className="hover:text-[#2E1537] hover:underline hover:underline-offset-4">Home</Link>
              <Link href="/songs?language=te" className="hover:text-[#2E1537] hover:underline hover:underline-offset-4">Songs</Link>
              <Link href="#features" className="hover:text-[#2E1537] hover:underline hover:underline-offset-4">Features</Link>
              <Link href="/download" className="hover:text-[#2E1537] hover:underline hover:underline-offset-4">Download</Link>
              <Link href="/login" className="hover:text-[#2E1537] hover:underline hover:underline-offset-4">Sign In</Link>
            </nav>

            <Link
              href="/download"
              className="self-start border border-[#2E1537] px-5 py-3 text-sm font-semibold hover:bg-[#F3ECDD] md:self-auto"
            >
              {isTelugu ? 'Android కోసం డౌన్‌లోడ్' : 'Download for Android'}
            </Link>
          </div>

          <p className="pt-6 text-xs text-[#8A7A68]">
            © 2026 WorshipVerse · Sharon A.G. Church. All rights reserved.
          </p>
        </div>
      </footer>
    </main>
  );
}
