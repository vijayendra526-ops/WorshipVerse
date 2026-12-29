
import * as SQLite from 'expo-sqlite';
import { supabase } from './supabase';

export type OfflineSong = {
  id: string;
  title: string;
  artist: string | null;
  language: string;
  lyrics: string;
  lyrics_transliteration: string | null;
  youtube_url: string | null;
  category: string | null;
  chords: string | null;
  musical_key: string | null;
  status: string | null;
  created_at: string | null;
  updated_at?: string | null;
};

let databasePromise: Promise<SQLite.SQLiteDatabase> | null = null;

async function getDatabase() {
  if (!databasePromise) {
    databasePromise = SQLite.openDatabaseAsync('worshipverse.db');
  }

  const db = await databasePromise;

  await db.execAsync(`
    CREATE TABLE IF NOT EXISTS offline_songs (
      id TEXT PRIMARY KEY NOT NULL,
      title TEXT NOT NULL,
      artist TEXT,
      language TEXT NOT NULL,
      lyrics TEXT NOT NULL,
      lyrics_transliteration TEXT,
      youtube_url TEXT,
      category TEXT,
      chords TEXT,
      musical_key TEXT,
      status TEXT,
      created_at TEXT
    );
  `);

  // Add columns to libraries created before categories/chords existed.
  for (const column of ['category', 'chords', 'musical_key', 'status', 'created_at', 'updated_at']) {
    try {
      await db.execAsync(`ALTER TABLE offline_songs ADD COLUMN ${column} TEXT`);
    } catch {
      // Column already exists.
    }
  }

  return db;
}

// Get songs saved on this device
export async function getOfflineSongs(
  language?: 'te' | 'en'
): Promise<OfflineSong[]> {
  const db = await getDatabase();

  if (language) {
    return db.getAllAsync<OfflineSong>(
      `SELECT * FROM offline_songs
       WHERE language = ? AND (status IS NULL OR status = 'published')
       ORDER BY title COLLATE NOCASE ASC`,
      language
    );
  }

  return db.getAllAsync<OfflineSong>(
    `SELECT * FROM offline_songs
     ORDER BY title COLLATE NOCASE ASC`
  );
}

export type SyncProgress = { downloaded: number; total: number; done: boolean };

let syncRunning: Promise<OfflineSong[]> | null = null;

/**
 * Auto-download every published song on open, in batches.
 * Later opens fetch only an id/updated_at manifest and download
 * just new or changed songs. Progress is reported for the UI pill.
 */
export function syncOfflineSongs(
  onProgress?: (progress: SyncProgress) => void
): Promise<OfflineSong[]> {
  if (syncRunning) return syncRunning;
  syncRunning = runSync(onProgress).finally(() => { syncRunning = null; });
  return syncRunning;
}

async function runSync(
  onProgress?: (progress: SyncProgress) => void
): Promise<OfflineSong[]> {
  const db = await getDatabase();

  // 1) Light manifest of published songs.
  const manifest = new Map<string, string | null>();
  const pageSize = 1000;
  for (let offset = 0; ; offset += pageSize) {
    const { data, error } = await supabase
      .from('songs')
      .select('id, updated_at')
      .eq('status', 'published')
      .order('created_at', { ascending: false })
      .range(offset, offset + pageSize - 1);
    if (error) throw error;
    const rows = data ?? [];
    for (const row of rows) manifest.set(row.id as string, (row.updated_at as string) ?? null);
    if (rows.length < pageSize) break;
  }

  const local = await db.getAllAsync<OfflineSong>('SELECT * FROM offline_songs');
  const localById = new Map(local.map((song) => [song.id, song]));
  const total = manifest.size;
  const neededIds = [...manifest.entries()]
    .filter(([id, updatedAt]) => {
      const cached = localById.get(id);
      return !cached || !cached.lyrics || cached.updated_at !== updatedAt;
    })
    .map(([id]) => id);

  let downloaded = total - neededIds.length;
  onProgress?.({ downloaded, total, done: neededIds.length === 0 });

  // 2) Fetch full songs for new/changed ids in batches and upsert.
  const batchSize = 100;
  for (let i = 0; i < neededIds.length; i += batchSize) {
    const ids = neededIds.slice(i, i + batchSize);
    const { data, error } = await supabase
      .from('songs')
      .select(
        'id, title, artist, language, lyrics, lyrics_transliteration, youtube_url, category, chords, musical_key, status, created_at, updated_at'
      )
      .in('id', ids)
      .eq('status', 'published');
    if (error) throw error;
    const batch = (data ?? []) as OfflineSong[];
    await db.withTransactionAsync(async () => {
      for (const song of batch) {
        await db.runAsync(
          `INSERT OR REPLACE INTO offline_songs (
            id, title, artist, language, lyrics, lyrics_transliteration,
            youtube_url, category, chords, musical_key, status, created_at, updated_at
          ) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)`,
          song.id, song.title, song.artist, song.language, song.lyrics,
          song.lyrics_transliteration, song.youtube_url, song.category,
          song.chords, song.musical_key, song.status, song.created_at,
          song.updated_at ?? null
        );
      }
    });
    downloaded += batch.length;
    onProgress?.({ downloaded: Math.min(downloaded, total), total, done: false });
  }

  // 3) Remove songs unpublished/removed on the server.
  const staleIds = local.filter((song) => !manifest.has(song.id)).map((song) => song.id);
  if (staleIds.length > 0) {
    await db.withTransactionAsync(async () => {
      for (const id of staleIds) {
        await db.runAsync('DELETE FROM offline_songs WHERE id = ?', id);
      }
    });
  }

  onProgress?.({ downloaded: total, total, done: true });
  return db.getAllAsync<OfflineSong>(
    `SELECT * FROM offline_songs
     WHERE status IS NULL OR status = 'published'
     ORDER BY created_at DESC`
  );
}
