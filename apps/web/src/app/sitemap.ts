import type { MetadataRoute } from 'next';
import { createClient } from '@supabase/supabase-js';

const baseUrl = 'https://teluguworshipverse.vercel.app';

export default async function sitemap(): Promise<MetadataRoute.Sitemap> {
  const staticRoutes: MetadataRoute.Sitemap = [
    { url: baseUrl, changeFrequency: 'daily', priority: 1 },
    { url: `${baseUrl}/songs`, changeFrequency: 'daily', priority: 0.9 },
    { url: `${baseUrl}/download`, changeFrequency: 'monthly', priority: 0.7 },
    { url: `${baseUrl}/login`, changeFrequency: 'monthly', priority: 0.5 },
    { url: `${baseUrl}/offline`, changeFrequency: 'monthly', priority: 0.5 },
    { url: `${baseUrl}/request`, changeFrequency: 'monthly', priority: 0.4 },
  ];

  const supabaseUrl = process.env.NEXT_PUBLIC_SUPABASE_URL;
  const supabaseAnonKey = process.env.NEXT_PUBLIC_SUPABASE_ANON_KEY;
  if (!supabaseUrl || !supabaseAnonKey) return staticRoutes;

  try {
    const supabase = createClient(supabaseUrl, supabaseAnonKey);
    // Published songs only; retry without the filter before the
    // admin-features migration adds the status column.
    let { data, error } = await supabase
      .from('songs')
      .select('id, created_at')
      .eq('status', 'published')
      .order('created_at', { ascending: false })
      .limit(5000);

    if (error) {
      ({ data, error } = await supabase
        .from('songs')
        .select('id, created_at')
        .order('created_at', { ascending: false })
        .limit(5000));
    }

    if (error || !data) return staticRoutes;

    const songRoutes: MetadataRoute.Sitemap = data.map((song) => ({
      url: `${baseUrl}/songs/${song.id}`,
      lastModified: song.created_at ? new Date(song.created_at) : undefined,
      changeFrequency: 'monthly',
      priority: 0.8,
    }));

    return [...staticRoutes, ...songRoutes];
  } catch {
    return staticRoutes;
  }
}
