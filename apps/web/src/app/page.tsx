import SongsLibraryClient from './songs/SongsLibraryClient';

export const instant = false;

type HomePageProps = {
  searchParams: Promise<{
    language?: string;
    q?: string;
  }>;
};

// Songs-first: the root route is the song library itself
// (Telugu by default), not a marketing homepage.
export default async function HomePage({
  searchParams,
}: HomePageProps) {
  const { language, q } = await searchParams;

  const selectedLanguage = language === 'en' ? 'en' : 'te';

  return (
    <SongsLibraryClient
      language={selectedLanguage}
      search={q?.trim() ?? ''}
    />
  );
}
