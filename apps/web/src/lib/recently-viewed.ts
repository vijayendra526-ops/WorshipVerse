// Recently viewed songs, kept on the device only (no account needed).
export type RecentlyViewedSong = {
  id: string;
  title: string;
  language: 'te' | 'en';
};

const STORAGE_KEY = 'worshipverse-recently-viewed';
const MAX_ITEMS = 8;

export function readRecentlyViewed(): RecentlyViewedSong[] {
  try {
    const raw = window.localStorage.getItem(STORAGE_KEY);
    if (!raw) return [];
    const parsed: unknown = JSON.parse(raw);
    if (!Array.isArray(parsed)) return [];
    return parsed
      .filter(
        (item): item is RecentlyViewedSong =>
          typeof item === 'object' &&
          item !== null &&
          typeof (item as RecentlyViewedSong).id === 'string' &&
          typeof (item as RecentlyViewedSong).title === 'string' &&
          ((item as RecentlyViewedSong).language === 'te' ||
            (item as RecentlyViewedSong).language === 'en')
      )
      .slice(0, MAX_ITEMS);
  } catch {
    return [];
  }
}

export function recordRecentlyViewed(song: RecentlyViewedSong) {
  try {
    const next = [
      song,
      ...readRecentlyViewed().filter((item) => item.id !== song.id),
    ].slice(0, MAX_ITEMS);
    window.localStorage.setItem(STORAGE_KEY, JSON.stringify(next));
  } catch {
    // Storage may be unavailable (private mode); recently viewed is optional.
  }
}

export function clearRecentlyViewed() {
  try {
    window.localStorage.removeItem(STORAGE_KEY);
  } catch {
    // Optional device-only history.
  }
}
