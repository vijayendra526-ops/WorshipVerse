
import type { Metadata, Viewport } from "next";
import { Geist, Geist_Mono } from "next/font/google";
import "./globals.css";
import ServiceWorkerRegistration from "./ServiceWorkerRegistration";
import BottomNav from "@/components/BottomNav";

const geistSans = Geist({
  variable: "--font-geist-sans",
  subsets: ["latin"],
});

const geistMono = Geist_Mono({
  variable: "--font-geist-mono",
  subsets: ["latin"],
});

export const metadata: Metadata = {
  metadataBase: new URL("https://teluguworshipverse.vercel.app"),
  title: {
    default: "WorshipVerse - Telugu Christian Songs & Lyrics | Sharon A.G. Church",
    template: "%s | WorshipVerse",
  },
  description:
    "WorshipVerse by Sharon A.G. Church - Telugu Christian songs, Andhra Kraisthava Keerthanalu and English hymns with lyrics, transliteration and chords. Search and sing worship songs online, free.",
  keywords: [
    "WorshipVerse",
    "Telugu Christian songs",
    "Telugu worship songs lyrics",
    "Andhra Kraisthava Keerthanalu",
    "Telugu keerthanalu",
    "Christian songs Telugu",
    "English hymns lyrics chords",
    "Sharon A.G. Church",
  ],
  alternates: { canonical: "/" },
  robots: { index: true, follow: true },
  openGraph: {
    type: "website",
    siteName: "WorshipVerse",
    title: "WorshipVerse - Telugu Christian Songs & Lyrics",
    description:
      "Telugu Christian songs, keerthanalu and English hymns with lyrics and chords - Sharon A.G. Church.",
    url: "https://teluguworshipverse.vercel.app",
    images: [
      {
        url: "/images/worshipverse-hero-artwork.png",
        width: 924,
        height: 375,
        alt: "WorshipVerse - Telugu Christian Songs",
      },
    ],
  },
  twitter: {
    card: "summary_large_image",
    images: ["/images/worshipverse-hero-artwork.png"],
    title: "WorshipVerse - Telugu Christian Songs & Lyrics",
    description:
      "Telugu Christian songs, keerthanalu and English hymns with lyrics and chords.",
  },
  applicationName: "WorshipVerse",
  verification: { google: "qBfBZAcpPTUKjjX6U18Wm30ptkoSefv7okOlKFRhsLc" },
  manifest: "/manifest.webmanifest",
  appleWebApp: {
    capable: true,
    statusBarStyle: "black-translucent",
    title: "WorshipVerse",
  },
  icons: {
    apple: "/icons/apple-touch-icon.png",
  },
};

export const viewport: Viewport = {
  themeColor: "#2E1537",
};

export default function RootLayout({
  children,
}: Readonly<{
  children: React.ReactNode;
}>) {
  return (
    <html
      lang="en"
      suppressHydrationWarning
      className={`${geistSans.variable} ${geistMono.variable} h-full antialiased`}
    >
      <body className="min-h-full flex flex-col">
        {/* Set theme before paint: saved choice, else system. */}
        <script
          dangerouslySetInnerHTML={{
            __html:
              "try{var t=localStorage.getItem('wv-theme');if(t!=='dark'&&t!=='light'){t=window.matchMedia('(prefers-color-scheme: dark)').matches?'dark':'light';}document.documentElement.dataset.theme=t;}catch(e){}",
          }}
        />
        <script
          type="application/ld+json"
          dangerouslySetInnerHTML={{
            __html: JSON.stringify({
              "@context": "https://schema.org",
              "@type": "WebSite",
              name: "WorshipVerse",
              alternateName: "Telugu WorshipVerse",
              url: "https://teluguworshipverse.vercel.app",
              description:
                "Telugu Christian songs, Andhra Kraisthava Keerthanalu and English hymns with lyrics and chords, by Sharon A.G. Church.",
              inLanguage: ["te", "en"],
              potentialAction: {
                "@type": "SearchAction",
                target:
                  "https://teluguworshipverse.vercel.app/?q={search_term_string}",
                "query-input": "required name=search_term_string",
              },
            }),
          }}
        />
        <ServiceWorkerRegistration />
        {children}
        <BottomNav />
      </body>
    </html>
  );
}
