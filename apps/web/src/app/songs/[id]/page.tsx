import type { Metadata } from 'next';

import { createClient } from '@/lib/supabase/server';
import SongDetailClient from '../SongDetailClient';

export const instant = false;

type SongDetailProps = {
  params: Promise<{ id: string }>;
};

export async function generateMetadata({
  params,
}: SongDetailProps): Promise<Metadata> {
  const fallback: Metadata = {
    title: 'WorshipVerse | Sharon A.G. Church',
    description: 'Telugu and English Christian worship songs and lyrics.',
  };

  try {
    const { id } = await params;
    const supabase = await createClient();
    // Published songs only; retry without the filter before the
    // admin-features migration adds the status column.
    let { data, error } = await supabase
      .from('songs')
      .select('title, artist, language')
      .eq('id', id)
      .eq('status', 'published')
      .maybeSingle();

    if (error) {
      ({ data, error } = await supabase
        .from('songs')
        .select('title, artist, language')
        .eq('id', id)
        .maybeSingle());
    }

    if (error || !data?.title) return fallback;

    const description =
      data.language === 'te'
        ? `${data.title} — తెలుగు ఆరాధన పాట సాహిత్యం, WorshipVerse.`
        : `${data.title} — worship song lyrics on WorshipVerse.`;

    return {
      title: `${data.title} | WorshipVerse`,
      description,
      openGraph: {
        title: `${data.title} | WorshipVerse`,
        description,
        type: 'article',
        images: [
          {
            url: '/images/worshipverse-hero-artwork.png',
            width: 924,
            height: 375,
            alt: 'WorshipVerse - Telugu Christian Songs',
          },
        ],
      },
      twitter: {
        card: 'summary_large_image',
        title: `${data.title} | WorshipVerse`,
        description,
        images: ['/images/worshipverse-hero-artwork.png'],
      },
    };
  } catch {
    return fallback;
  }
}

export default async function SongDetailPage({
  params,
}: SongDetailProps) {
  const { id } = await params;

  return <SongDetailClient id={id} />;
}
