import Image from 'next/image';
import Link from 'next/link';

const features = [
  {
    title: 'Worship Songs',
    description: 'Explore Telugu and English Christian worship songs.',
  },
  {
    title: 'Voice Search',
    description: 'Find your favourite worship songs using your voice.',
  },
  {
    title: 'Your Favourites',
    description:
      'Keep the songs you love together in one place — no login needed on the website.',
  },
  {
    title: 'Offline Access',
    description: 'Read songs you have downloaded without internet.',
  },
];

const installationSteps = [
  {
    number: '01',
    title: 'Download the APK',
    description: 'Tap the Download for Android button.',
  },
  {
    number: '02',
    title: 'Open the downloaded file',
    description: "Find WorshipVerse.apk in your phone's Downloads folder.",
  },
  {
    number: '03',
    title: 'Allow installation',
    description:
      'If Android asks, allow your browser or file manager to install this app.',
  },
  {
    number: '04',
    title: 'Open WorshipVerse',
    description:
      'If updating from v1.0.0, install without uninstalling the existing app. Open WorshipVerse and enjoy your songs.',
  },
];

const labelClass =
  'text-[11px] font-semibold uppercase tracking-[0.22em] text-[#A87F35]';

export default function DownloadPage() {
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

          <Link
            href="/"
            className="inline-flex min-h-[40px] items-center border-b border-[#A87F35] px-1 pb-0.5 text-sm font-medium hover:text-[#6B2D4F] focus-visible:outline-2 focus-visible:outline-offset-4 focus-visible:outline-[#A87F35]"
          >
            Songs
          </Link>
        </div>
      </header>

      {/* Hero — editorial split */}
      <section className="border-b border-[#DDD2BE]">
        <div className="mx-auto grid max-w-6xl lg:grid-cols-2">
          <div className="px-5 py-14 sm:px-8 sm:py-20 lg:py-24 lg:pr-14">
            <p className={labelClass}>Worship · Praise · Songs</p>
            <div className="mt-5 h-px w-14 bg-[#A87F35]" />

            <h1 className="mt-6 font-serif text-[42px] leading-[1.12] font-bold tracking-tight sm:text-6xl">
              WorshipVerse
              <span className="mt-1 block font-normal text-[#6B2D4F] italic">
                For Android
              </span>
            </h1>

            <p className="mt-6 max-w-md text-base leading-8 text-[#5C4A63]">
              Take your worship journey wherever you go.
              Discover Telugu and English Christian songs,
              search using your voice and enjoy downloaded
              lyrics offline.
            </p>

            <a
              href="/downloads/worshipverse.apk"
              download="WorshipVerse.apk"
              className="wv-press mt-9 inline-flex min-h-[48px] w-full items-center justify-center rounded-full bg-[#2E1537] px-6 py-3.5 shadow-lg text-sm font-semibold text-[#FAF6EE] hover:bg-[#43204F] focus-visible:outline-2 focus-visible:outline-offset-3 focus-visible:outline-[#A87F35] sm:w-auto"
            >
              Download for Android
              <span aria-hidden="true" className="ml-2">
                →
              </span>
            </a>

            <p className="mt-5 text-[11px] font-semibold tracking-[0.18em] text-[#5C4A63] uppercase">
              Android APK · Version 1.1.0 (current download)
            </p>

            <p className="mt-2 max-w-md text-xs leading-5 text-[#8A7A68]">
              A newer version is coming soon on the PhonePe Appstore.
              Until then, the website has every latest feature —
              offline songs, favourites and setlists without login —
              and works like an app from your home screen.
            </p>
          </div>

          <figure className="flex flex-col border-t border-[#DDD2BE] bg-[#F3ECDD] lg:border-t-0 lg:border-l">
            <div className="flex flex-1 items-center justify-center px-10 py-14 sm:py-16">
              <Image
                src="/images/worshipverse-logo.png"
                alt="WorshipVerse Android application"
                width={220}
                height={220}
                className="h-auto w-44 object-contain sm:w-56"
                priority
              />
            </div>
            <figcaption className="bg-[#2E1537] px-4 py-2 text-center text-[10px] tracking-[0.22em] text-[#E8D5A5] uppercase">
              Sharon A.G. Church
            </figcaption>
          </figure>
        </div>
      </section>

      {/* Features — numbered index */}
      <section className="mx-auto max-w-6xl px-5 py-14 sm:px-8 sm:py-20">
        <div className="flex items-baseline justify-between gap-4 border-b-2 border-[#2E1537] pb-4">
          <div>
            <p className={labelClass}>Your Worship Companion</p>
            <h2 className="mt-2 font-serif text-3xl font-bold tracking-tight sm:text-4xl">
              Everything in One Place
            </h2>
            <p className="mt-2 text-sm text-[#5C4A63]">
              WorshipVerse features designed for your daily worship.
            </p>
          </div>
          <p className="hidden font-serif text-lg text-[#A87F35] italic sm:block">
            01
          </p>
        </div>

        <ol className="mt-2">
          {features.map((feature, index) => (
            <li
              key={feature.title}
              className="grid grid-cols-[3rem_1fr] gap-x-4 border-b border-[#DDD2BE] py-6 sm:grid-cols-[5rem_1fr_1.2fr] sm:items-baseline"
            >
              <span className="font-serif text-lg text-[#A87F35] italic">
                {String(index + 1).padStart(2, '0')}
              </span>
              <h3 className="font-serif text-xl font-bold">
                {feature.title}
              </h3>
              <p className="col-start-2 mt-1 text-sm leading-7 text-[#5C4A63] sm:col-start-3 sm:mt-0">
                {feature.description}
              </p>
            </li>
          ))}
        </ol>
      </section>

      {/* Installation — numbered steps */}
      <section className="border-y border-[#DDD2BE] bg-[#FFFDF8]">
        <div className="mx-auto max-w-6xl px-5 py-14 sm:px-8 sm:py-20">
          <div className="flex items-baseline justify-between gap-4">
            <div>
              <p className={labelClass}>Installation Guide</p>
              <h2 className="mt-2 font-serif text-3xl font-bold tracking-tight sm:text-4xl">
                How to Install WorshipVerse
              </h2>
              <p className="mt-2 text-sm text-[#5C4A63]">
                Follow these steps on your Android phone.
              </p>
            </div>
            <p className="hidden font-serif text-lg text-[#A87F35] italic sm:block">
              02
            </p>
          </div>

          <ol className="mt-10 border-t border-[#DDD2BE]">
            {installationSteps.map((step) => (
              <li
                key={step.number}
                className="grid grid-cols-[3rem_1fr] gap-x-4 border-b border-[#DDD2BE] py-6 sm:grid-cols-[5rem_1fr_1.2fr] sm:items-baseline"
              >
                <span className="font-serif text-lg text-[#A87F35] italic">
                  {step.number}
                </span>
                <h3 className="font-serif text-xl font-bold">
                  {step.title}
                </h3>
                <p className="col-start-2 mt-1 text-sm leading-7 text-[#5C4A63] sm:col-start-3 sm:mt-0">
                  {step.description}
                </p>
              </li>
            ))}
          </ol>

          <div className="mt-8 border border-[#DDD2BE] bg-[#F3ECDD] p-5 sm:p-6">
            <p className={labelClass}>
              Important installation note
            </p>

            <p className="mt-3 max-w-3xl text-sm leading-7 text-[#5C4A63]">
              WorshipVerse is currently distributed directly
              through this website rather than Google Play.
              Android may ask you to approve installation from
              your browser or file manager. Only install the APK
              from the official WorshipVerse website, and disable
              that installation permission again afterwards.
            </p>
          </div>

          <div className="mt-8">
            <a
              href="/downloads/worshipverse.apk"
              download="WorshipVerse.apk"
              className="inline-flex min-h-[48px] w-full items-center justify-center bg-[#2E1537] px-6 py-3.5 text-sm font-semibold text-[#FAF6EE] hover:bg-[#43204F] focus-visible:outline-2 focus-visible:outline-offset-3 focus-visible:outline-[#A87F35] sm:w-auto"
            >
              Download WorshipVerse APK
              <span aria-hidden="true" className="ml-2">
                →
              </span>
            </a>
          </div>
        </div>
      </section>

      <div className="mx-auto max-w-6xl px-5 py-10 text-center sm:px-8">
        <Link
          href="/songs"
          className="inline-flex min-h-[40px] items-center text-sm font-semibold text-[#6B2D4F] hover:underline hover:underline-offset-4 focus-visible:outline-2 focus-visible:outline-offset-4 focus-visible:outline-[#A87F35]"
        >
          Browse Worship Songs Online
        </Link>
      </div>

      {/* Footer */}
      <footer className="border-t border-[#DDD2BE]">
        <div className="mx-auto flex max-w-6xl flex-col gap-2 px-5 py-8 sm:flex-row sm:items-baseline sm:justify-between sm:px-8">
          <p className="font-serif text-lg font-bold">WorshipVerse</p>
          <p className="font-serif text-sm text-[#5C4A63] italic">
            Every Song, A Prayer. Every Verse, A Praise.
          </p>
          <p className="text-xs text-[#8A7A68]">
            © 2026 WorshipVerse · Sharon A.G. Church
          </p>
        </div>
      </footer>
    </main>
  );
}
