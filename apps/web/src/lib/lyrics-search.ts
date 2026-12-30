// Lyrics-line search with fuzzy spelling variants.
//
// People remember a pallavi line, not always the title, and Roman
// Telugu spelling varies (nee/ni, prema/premaa, yesayya/yesaya,
// devaa/deva...). Matching runs over the downloaded songs on the
// device (offline) and over online results, and returns the actual
// matching line so results can show it as a snippet.

export function normalizeSearchText(value: string): string {
  return value
    .normalize('NFC')
    .toLowerCase()
    .replace(/[^\p{L}\p{N}\s]/gu, ' ')
    .replace(/\s+/g, ' ')
    .trim();
}

// Collapse common Roman-Telugu spelling variants so "nee prema",
// "ni premaa" and "nee preema" all meet in the middle.
export function fuzzyRoman(value: string): string {
  let text = ` ${normalizeSearchText(value)} `;
  text = text
    .replace(/ph/g, 'f')
    .replace(/kh/g, 'k')
    .replace(/gh/g, 'g')
    .replace(/chh/g, 'ch')
    .replace(/jh/g, 'j')
    .replace(/th/g, 't')
    .replace(/dh/g, 'd')
    .replace(/bh/g, 'b')
    .replace(/sh/g, 's')
    .replace(/zh/g, 'j')
    .replace(/w/g, 'v')
    .replace(/z/g, 'j')
    .replace(/q/g, 'k')
    .replace(/x/g, 'ks')
    // Long vowels written many ways: aa/a, ee/i, oo/u, ai/e, au/o.
    .replace(/aa+/g, 'a')
    .replace(/ee+/g, 'i')
    .replace(/ii+/g, 'i')
    .replace(/oo+/g, 'u')
    .replace(/uu+/g, 'u')
    .replace(/ai/g, 'e')
    .replace(/au/g, 'o')
    .replace(/ou/g, 'o')
    // Doubled consonants: yesayya/yesaya, nannu/nanu.
    .replace(/([bcdfgjklmnpqrstvy])\1+/g, '$1')
    // Trailing h and silent e vary a lot.
    .replace(/h(?=\s)/g, '')
    .replace(/e(?=\s)/g, '');
  return text.replace(/\s+/g, ' ').trim();
}

export type LyricsMatch = {
  snippet: string;
  score: number;
};

type SearchableSong = {
  title: string;
  lyrics?: string | null;
  lyrics_transliteration?: string | null;
};

function cleanSnippet(line: string): string {
  const trimmed = line.trim().replace(/\s+/g, ' ');
  return trimmed.length > 110 ? `${trimmed.slice(0, 107)}…` : trimmed;
}

// Find the best matching lyrics line for any of the candidate
// queries (original + Telugu-converted). Null when nothing matches.
export function findLyricsMatch(
  song: SearchableSong,
  candidates: string[]
): LyricsMatch | null {
  const queries = candidates
    .map(normalizeSearchText)
    .filter((query) => query.length >= 3);
  if (queries.length === 0) return null;
  const fuzzyQueries = queries.map(fuzzyRoman).filter(Boolean);

  const lines = [
    ...(song.lyrics ?? '').split('\n'),
    ...(song.lyrics_transliteration ?? '').split('\n'),
  ]
    .map((line) => line.trim())
    .filter((line) => line.length >= 3);

  let best: LyricsMatch | null = null;

  for (const line of lines) {
    const normalizedLine = normalizeSearchText(line);
    if (!normalizedLine) continue;
    let score = 0;

    for (const query of queries) {
      if (normalizedLine.includes(query)) {
        score = Math.max(score, 30);
      } else {
        const words = query.split(' ').filter((w) => w.length >= 2);
        if (
          words.length > 1 &&
          words.every((word) => normalizedLine.includes(word))
        ) {
          score = Math.max(score, 22);
        }
      }
    }

    if (score === 0) {
      const fuzzyLine = fuzzyRoman(line);
      for (const query of fuzzyQueries) {
        if (query.length >= 3 && fuzzyLine.includes(query)) {
          score = Math.max(score, 16);
        } else {
          const words = query.split(' ').filter((w) => w.length >= 2);
          if (
            words.length > 1 &&
            words.every((word) => fuzzyLine.includes(word))
          ) {
            score = Math.max(score, 12);
          }
        }
      }
    }

    if (score > 0 && (!best || score > best.score)) {
      best = { snippet: cleanSnippet(line), score };
      if (score >= 30) break;
    }
  }

  return best;
}

// Fuzzy title match (spelling variants of the title itself).
export function fuzzyTitleMatches(
  title: string,
  romanTitle: string,
  candidates: string[]
): boolean {
  const haystacks = [fuzzyRoman(title), fuzzyRoman(romanTitle)].filter(
    Boolean
  );
  return candidates.some((candidate) => {
    const query = fuzzyRoman(candidate);
    return (
      query.length >= 3 &&
      haystacks.some((haystack) => haystack.includes(query))
    );
  });
}
