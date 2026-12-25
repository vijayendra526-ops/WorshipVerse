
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
  for (const column of ['category', 'chords', 'musical_key', 'status', 'created_at']) {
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

// Download all songs from Supabase and save them locally
export async function syncOfflineSongs(): Promise<OfflineSong[]> {
  const { data, error } = await supabase
    .from('songs')
    .select(
      'id, title, artist, language, lyrics, lyrics_transliteration, youtube_url, category, chords, musical_key, status, created_at'
    )
    .eq('status', 'published')
    .order('created_at', { ascending: false });

  if (error) {
    throw error;
  }

  const songs = (data ?? []) as OfflineSong[];
  const db = await getDatabase();

  // Replace the local library only after Supabase returns successfully.
  await db.withTransactionAsync(async () => {
    await db.runAsync('DELETE FROM offline_songs');

    for (const song of songs) {
      await db.runAsync(
        `INSERT INTO offline_songs (
          id,
          title,
          artist,
          language,
          lyrics,
          lyrics_transliteration,
          youtube_url
        ) VALUES (?, ?, ?, ?, ?, ?, ?)`,
        song.id,
        song.title,
        song.artist,
        song.language,
        song.lyrics,
        song.lyrics_transliteration,
        song.youtube_url,
        song.category,
        song.chords,
        song.musical_key,
        song.status,
        song.created_at
      );
    }
  });

  return songs;
}
