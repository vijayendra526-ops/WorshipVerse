// Device-local favourites + playlists/setlists (no login needed).
// Saved in localStorage on this phone/browser, so they work offline
// with the downloaded songs. Logged-in account favourites are merged
// into this list when seen, so nothing saved earlier is lost.

export type DeviceSongRef = {
  id: string;
  title: string;
  artist: string | null;
  language: 'te' | 'en';
};

export type DevicePlaylist = {
  id: string;
  name: string;
  songs: DeviceSongRef[];
  created_at: string;
};

const FAVOURITES_KEY = 'worshipverse-device-favourites';
const PLAYLISTS_KEY = 'worshipverse-device-playlists';
export const DEVICE_LIBRARY_EVENT = 'wv-device-library';

function isSongRef(value: unknown): value is DeviceSongRef {
  if (typeof value !== 'object' || value === null) return false;
  const item = value as DeviceSongRef;
  return (
    typeof item.id === 'string' &&
    typeof item.title === 'string' &&
    (item.language === 'te' || item.language === 'en')
  );
}

function readJson<T>(key: string, fallback: T): T {
  try {
    const raw = window.localStorage.getItem(key);
    if (!raw) return fallback;
    return JSON.parse(raw) as T;
  } catch {
    return fallback;
  }
}

function writeJson(key: string, value: unknown) {
  try {
    window.localStorage.setItem(key, JSON.stringify(value));
  } catch {
    // Private mode / storage full: favourites simply won't persist.
  }
  try {
    window.dispatchEvent(new Event(DEVICE_LIBRARY_EVENT));
  } catch {
    // Non-browser context.
  }
}

// ---- Favourites ----

export function readDeviceFavourites(): DeviceSongRef[] {
  const parsed = readJson<unknown>(FAVOURITES_KEY, []);
  if (!Array.isArray(parsed)) return [];
  const seen = new Set<string>();
  return parsed.filter((item): item is DeviceSongRef => {
    if (!isSongRef(item) || seen.has(item.id)) return false;
    seen.add(item.id);
    return true;
  });
}

export function isDeviceFavourite(songId: string): boolean {
  return readDeviceFavourites().some((item) => item.id === songId);
}

// Returns true when the song is now a favourite.
export function toggleDeviceFavourite(song: DeviceSongRef): boolean {
  const current = readDeviceFavourites();
  if (current.some((item) => item.id === song.id)) {
    writeJson(
      FAVOURITES_KEY,
      current.filter((item) => item.id !== song.id)
    );
    return false;
  }
  writeJson(FAVOURITES_KEY, [song, ...current]);
  return true;
}

export function removeDeviceFavourite(songId: string) {
  writeJson(
    FAVOURITES_KEY,
    readDeviceFavourites().filter((item) => item.id !== songId)
  );
}

// Merge account favourites into the device list (keeps device order,
// appends account-only songs). Returns the merged list.
export function mergeDeviceFavourites(
  accountSongs: DeviceSongRef[]
): DeviceSongRef[] {
  const current = readDeviceFavourites();
  const known = new Set(current.map((item) => item.id));
  const extra = accountSongs.filter((item) => !known.has(item.id));
  if (extra.length === 0) return current;
  const merged = [...current, ...extra];
  writeJson(FAVOURITES_KEY, merged);
  return merged;
}

// ---- Playlists / setlists ----

export function readDevicePlaylists(): DevicePlaylist[] {
  const parsed = readJson<unknown>(PLAYLISTS_KEY, []);
  if (!Array.isArray(parsed)) return [];
  return parsed.filter((item): item is DevicePlaylist => {
    if (typeof item !== 'object' || item === null) return false;
    const playlist = item as DevicePlaylist;
    return (
      typeof playlist.id === 'string' &&
      typeof playlist.name === 'string' &&
      Array.isArray(playlist.songs) &&
      playlist.songs.every(isSongRef)
    );
  });
}

function savePlaylists(playlists: DevicePlaylist[]) {
  writeJson(PLAYLISTS_KEY, playlists);
  return playlists;
}

export function createDevicePlaylist(name: string): DevicePlaylist {
  const playlist: DevicePlaylist = {
    id: `pl-${Date.now().toString(36)}-${Math.random().toString(36).slice(2, 8)}`,
    name: name.trim(),
    songs: [],
    created_at: new Date().toISOString(),
  };
  savePlaylists([playlist, ...readDevicePlaylists()]);
  return playlist;
}

// The one-tap Sunday setlist: created on first use, reused after.
export function ensureSundaySetlist(): DevicePlaylist {
  const existing = readDevicePlaylists().find(
    (item) => item.name.trim().toLowerCase() === 'sunday setlist'
  );
  return existing ?? createDevicePlaylist('Sunday Setlist');
}

export function renameDevicePlaylist(id: string, name: string) {
  return savePlaylists(
    readDevicePlaylists().map((item) =>
      item.id === id ? { ...item, name: name.trim() } : item
    )
  );
}

export function deleteDevicePlaylist(id: string) {
  return savePlaylists(
    readDevicePlaylists().filter((item) => item.id !== id)
  );
}

// Returns true when the song was added, false if already present.
export function addSongToDevicePlaylist(
  playlistId: string,
  song: DeviceSongRef
): boolean {
  let added = false;
  savePlaylists(
    readDevicePlaylists().map((item) => {
      if (item.id !== playlistId) return item;
      if (item.songs.some((entry) => entry.id === song.id)) return item;
      added = true;
      // Setlist order = the order songs are added (service order).
      return { ...item, songs: [...item.songs, song] };
    })
  );
  return added;
}

export function removeSongFromDevicePlaylist(
  playlistId: string,
  songId: string
) {
  return savePlaylists(
    readDevicePlaylists().map((item) =>
      item.id === playlistId
        ? { ...item, songs: item.songs.filter((s) => s.id !== songId) }
        : item
    )
  );
}

export function moveSongInDevicePlaylist(
  playlistId: string,
  songId: string,
  direction: -1 | 1
) {
  return savePlaylists(
    readDevicePlaylists().map((item) => {
      if (item.id !== playlistId) return item;
      const index = item.songs.findIndex((s) => s.id === songId);
      const target = index + direction;
      if (index < 0 || target < 0 || target >= item.songs.length) {
        return item;
      }
      const songs = [...item.songs];
      [songs[index], songs[target]] = [songs[target], songs[index]];
      return { ...item, songs };
    })
  );
}
