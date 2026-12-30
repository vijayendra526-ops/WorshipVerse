// Chord transposition for the song page (+/- semitones).
// Only whole tokens that look like chords are shifted, so lyric
// words in a mixed chords sheet stay untouched.

const SHARP_NOTES = [
  'C', 'C#', 'D', 'D#', 'E', 'F', 'F#', 'G', 'G#', 'A', 'A#', 'B',
];
const FLAT_NOTES = [
  'C', 'Db', 'D', 'Eb', 'E', 'F', 'Gb', 'G', 'Ab', 'A', 'Bb', 'B',
];

const NOTE_INDEX: Record<string, number> = {
  C: 0, 'B#': 0, 'C#': 1, Db: 1, D: 2, 'D#': 3, Eb: 3, E: 4, Fb: 4,
  'E#': 5, F: 5, 'F#': 6, Gb: 6, G: 7, 'G#': 8, Ab: 8, A: 9,
  'A#': 10, Bb: 10, B: 11, Cb: 11,
};

// Root, optional accidental, chord suffix (m, maj7, sus4, 7, dim...),
// optional slash bass. Anchored to a whole token.
const CHORD_TOKEN =
  /^([A-G](?:#|b)?)((?:maj|min|m|dim|aug|sus|add)?\d*(?:sus\d|add\d)?(?:#\d|b\d)?)(?:\/([A-G](?:#|b)?))?$/;

function transposeNote(note: string, semitones: number, preferFlats: boolean) {
  const index = NOTE_INDEX[note];
  if (index === undefined) return note;
  const shifted = ((index + semitones) % 12 + 12) % 12;
  return (preferFlats ? FLAT_NOTES : SHARP_NOTES)[shifted];
}

export function transposeChordToken(
  token: string,
  semitones: number
): string | null {
  const match = token.match(CHORD_TOKEN);
  if (!match) return null;
  const [, root, suffix, bass] = match;
  if (NOTE_INDEX[root] === undefined) return null;
  // A bare letter like "A" or "E" in lyrics text is ambiguous, but in
  // a chords sheet it is a chord; callers only pass chords text.
  const preferFlats = root.includes('b') || (bass?.includes('b') ?? false);
  const shiftedRoot = transposeNote(root, semitones, preferFlats);
  const shiftedBass = bass
    ? `/${transposeNote(bass, semitones, preferFlats)}`
    : '';
  return `${shiftedRoot}${suffix ?? ''}${shiftedBass}`;
}

export function transposeChordsText(
  text: string,
  semitones: number
): string {
  if (semitones === 0) return text;
  // Split keeping whitespace/punctuation separators so layout holds.
  return text.replace(/[A-G][#b]?(?:maj|min|m|dim|aug|sus|add)?\d*(?:sus\d|add\d)?(?:#\d|b\d)?(?:\/[A-G][#b]?)?/g, (token, offset: number, whole: string) => {
    const before = offset > 0 ? whole[offset - 1] : ' ';
    const after = whole[offset + token.length] ?? ' ';
    // Must stand alone as a token (not part of a word like "Amazing").
    if (/[\p{L}\p{N}]/u.test(before) || /[\p{L}]/u.test(after)) {
      return token;
    }
    return transposeChordToken(token, semitones) ?? token;
  });
}

export function transposeKeyLabel(
  key: string | null | undefined,
  semitones: number
): string | null {
  if (!key?.trim() || semitones === 0) return key?.trim() || null;
  const trimmed = key.trim();
  const match = trimmed.match(/^([A-G](?:#|b)?)(m(?:in)?)?$/);
  if (!match) return trimmed;
  const preferFlats = match[1].includes('b');
  return `${transposeNote(match[1], semitones, preferFlats)}${match[2] ?? ''}`;
}
