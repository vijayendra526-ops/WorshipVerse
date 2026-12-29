'use client';

import { createClient } from '@/lib/supabase/client';
import {
  deleteOfflineSongs,
  getAllOfflineSongs,
  saveSongs,
  type OfflineSong,
} from './song-storage';

export type AutoDownloadProgress = {
  downloaded: number;
  total: number;
  done: boolean;
  error?: string;
};

const FULL_COLUMNS =
  'id, title, artist, language, lyrics, lyrics_transliteration, youtube_url, category, chords, musical_key, created_at, updated_at';
const FALLBACK_COLUMNS =
  'id, title, artist, language, lyrics, lyrics_transliteration, youtube_url, created_at, updated_at';
const BATCH = 100;

let running: Promise<AutoDownloadProgress> | null = null;

function isQuotaError(error: unknown) {
  return (
    error instanceof DOMException &&
    (error.name === 'QuotaExceededError' ||
      error.name === 'NS_ERROR_DOM_QUOTA_REACHED')
  );
}

/**
 * Download every published song into IndexedDB, in background batches.
 * Later opens fetch only a light id/updated_at manifest and download
 * just new or changed songs. Safe to call repeatedly: concurrent
 * calls share one run.
 */
export function autoDownloadAllSongs(
  onProgress?: (progress: AutoDownloadProgress) => void
): Promise<AutoDownloadProgress> {
  if (running) return running;
  running = run(onProgress).finally(() => {
    running = null;
  });
  return running;
}

async function run(
  onProgress?: (progress: AutoDownloadProgress) => void
): Promise<AutoDownloadProgress> {
  const emit = (downloaded: number, total: number, done = false, error?: string) =>
    onProgress?.({ downloaded, total, done, error });

  if (typeof navigator !== 'undefined' && !navigator.onLine) {
    const local = await getAllOfflineSongs().catch(() => []);
    emit(local.length, local.length, true);
    return { downloaded: local.length, total: local.length, done: true };
  }

  const supabase = createClient();

  // 1) Light manifest: id + updated_at for every published song.
  const manifest = new Map<string, string | null>();
  const pageSize = 1000;
  for (let offset = 0; ; offset += pageSize) {
    const { data, error } = await supabase
      .from('songs')
      .select('id, updated_at')
      .in('language', ['te', 'en'])
      .eq('status', 'published')
      .order('created_at', { ascending: false })
      .range(offset, offset + pageSize - 1);
    if (error) throw error;
    const rows = data ?? [];
    for (const row of rows) manifest.set(row.id as string, (row.updated_at as string) ?? null);
    if (rows.length < pageSize) break;
  }

  const total = manifest.size;
  const local = await getAllOfflineSongs().catch(() => [] as OfflineSong[]);
  const localById = new Map(local.map((song) => [song.id, song]));

  // Songs unpublished/removed on the server leave the offline library.
  const staleIds = local.filter((song) => !manifest.has(song.id)).map((song) => song.id);
  if (staleIds.length > 0) await deleteOfflineSongs(staleIds).catch(() => {});

  const neededIds = [...manifest.entries()]
    .filter(([id, updatedAt]) => {
      const cached = localById.get(id);
      return !cached || !cached.lyrics || cached.updated_at !== updatedAt;
    })
    .map(([id]) => id);

  let downloaded = total - neededIds.length;
  emit(downloaded, total, neededIds.length === 0);

  // 2) Fetch full songs (lyrics etc.) for new/changed ids, batch by batch.
  let columns = FULL_COLUMNS;
  try {
    for (let i = 0; i < neededIds.length; i += BATCH) {
      const ids = neededIds.slice(i, i + BATCH);
      let { data, error } = await supabase
        .from('songs')
        .select(columns)
        .in('id', ids)
        .eq('status', 'published');
      if (error && columns === FULL_COLUMNS) {
        columns = FALLBACK_COLUMNS;
        ({ data, error } = await supabase
          .from('songs')
          .select(columns)
          .in('id', ids)
          .eq('status', 'published'));
      }
      if (error) throw error;
      const batch = (data ?? []) as unknown as OfflineSong[];
      await saveSongs(batch);
      downloaded += batch.length;
      emit(Math.min(downloaded, total), total);
      // Yield so first paint / scrolling stays smooth.
      await new Promise((resolve) => setTimeout(resolve, 30));
    }
  } catch (error) {
    const message = isQuotaError(error)
      ? 'Phone storage full ayindi — konni songs download avvaledu. Space free chesi malli open cheyyandi. (Device storage is full; free some space and reopen.)'
      : 'Songs download madhyalo aagindi. Internet check chesi malli open cheyyandi. (Download paused; check internet and reopen.)';
    emit(downloaded, total, true, message);
    return { downloaded, total, done: true, error: message };
  }

  try {
    localStorage.setItem('wv-offline-synced-at', new Date().toISOString());
    localStorage.setItem('wv-offline-count', String(total));
  } catch {
    // Storage metadata is best-effort only.
  }
  window.dispatchEvent(new CustomEvent('wv-offline-updated'));
  emit(total, total, true);
  return { downloaded: total, total, done: true };
}
