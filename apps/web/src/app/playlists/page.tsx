
'use client';

import { useEffect, useState } from 'react';
import type { FormEvent } from 'react';
import Link from 'next/link';
import { useRouter } from 'next/navigation';
import { createClient } from '@/lib/supabase/client';

type Playlist = {
  id: string;
  name: string;
  created_at: string;
};

type Song = {
  id: string;
  title: string;
  artist: string | null;
  language: string;
};

export default function PlaylistsPage() {
  const [supabase] = useState(() => createClient());
  const router = useRouter();

  const [userId, setUserId] = useState('');
  const [playlists, setPlaylists] = useState<Playlist[]>([]);
  const [songs, setSongs] = useState<Song[]>([]);
  const [selectedPlaylist, setSelectedPlaylist] =
    useState<Playlist | null>(null);
  const [playlistSongs, setPlaylistSongs] = useState<Song[]>([]);
  const [playlistName, setPlaylistName] = useState('');
  const [songSearch, setSongSearch] = useState('');
  const [loading, setLoading] = useState(true);
  const [loadingSongs, setLoadingSongs] = useState(false);
  const [saving, setSaving] = useState(false);
  const [message, setMessage] = useState('');
  const [error, setError] = useState(false);

  useEffect(() => {
    let active = true;

    async function loadData() {
      const {
        data: { user },
        error: authError,
      } = await supabase.auth.getUser();

      if (!active) return;

      if (authError || !user) {
        router.replace('/login');
        return;
      }

      setUserId(user.id);

      const [playlistResult, songResult] = await Promise.all([
        supabase
          .from('playlists')
          .select('id, name, created_at')
          .eq('user_id', user.id)
          .order('created_at', { ascending: false }),
        supabase
          .from('songs')
          .select('id, title, artist, language')
          .order('title'),
      ]);

      if (!active) return;

      if (playlistResult.error || songResult.error) {
        setMessage(
          playlistResult.error?.message ||
            songResult.error?.message ||
            'Unable to load data.'
        );
        setError(true);
      } else {
        setPlaylists(playlistResult.data ?? []);
        setSongs(songResult.data ?? []);
      }

      setLoading(false);
    }

    loadData();

    return () => {
      active = false;
    };
  }, [router, supabase]);

  async function createPlaylist(e: FormEvent<HTMLFormElement>) {
    e.preventDefault();

    const name = playlistName.trim();
    if (!name || !userId || saving) return;

    setSaving(true);
    setMessage('');
    setError(false);

    try {
      const { data, error: insertError } = await supabase
        .from('playlists')
        .insert({ name, user_id: userId })
        .select('id, name, created_at')
        .single();

      if (insertError) {
        setMessage(insertError.message);
        setError(true);
      } else if (data) {
        setPlaylists((current) => [data, ...current]);
        setPlaylistName('');
        setSelectedPlaylist(data);
        setPlaylistSongs([]);
        setSongSearch('');
        setMessage('Playlist created successfully!');
      }
    } catch {
      setMessage('Unable to create playlist.');
      setError(true);
    } finally {
      setSaving(false);
    }
  }

  async function openPlaylist(playlist: Playlist) {
    setSelectedPlaylist(playlist);
    setPlaylistSongs([]);
    setLoadingSongs(true);
    setMessage('');
    setError(false);

    const { data, error: fetchError } = await supabase
      .from('playlist_songs')
      .select(`
        song_id,
        songs (
          id,
          title,
          artist,
          language
        )
      `)
      .eq('playlist_id', playlist.id)
      .order('added_at', { ascending: false });

    if (fetchError) {
      setMessage(fetchError.message);
      setError(true);
    } else {
      const result = (data ?? [])
        .map((item) => item.songs)
        .filter(Boolean) as unknown as Song[];

      setPlaylistSongs(result);
    }

    setLoadingSongs(false);
  }

  async function addSong(songId: string) {
    if (!selectedPlaylist || saving || loadingSongs) return;

    if (playlistSongs.some((song) => song.id === songId)) {
      setMessage('This song is already in the playlist.');
      return;
    }

    setSaving(true);
    setMessage('');
    setError(false);

    const { error: insertError } = await supabase
      .from('playlist_songs')
      .insert({
        playlist_id: selectedPlaylist.id,
        song_id: songId,
      });

    if (insertError) {
      setMessage(insertError.message);
      setError(true);
    } else {
      const addedSong = songs.find((song) => song.id === songId);

      if (addedSong) {
        setPlaylistSongs((current) => [addedSong, ...current]);
      }

      setMessage('Song added to playlist!');
    }

    setSaving(false);
  }

  async function removeSong(songId: string) {
    if (!selectedPlaylist || saving || loadingSongs) return;

    setSaving(true);
    setMessage('');
    setError(false);

    const { error: removeError } = await supabase
      .from('playlist_songs')
      .delete()
      .eq('playlist_id', selectedPlaylist.id)
      .eq('song_id', songId);

    if (removeError) {
      setMessage(removeError.message);
      setError(true);
    } else {
      setPlaylistSongs((current) =>
        current.filter((song) => song.id !== songId)
      );
      setMessage('Song removed from playlist.');
    }

    setSaving(false);
  }

  async function renamePlaylist(playlist: Playlist) {
    const newName = window.prompt(
      'Enter the new playlist name:',
      playlist.name
    );

    if (newName === null) return;

    const name = newName.trim();
    if (!name || name === playlist.name || saving) return;

    setSaving(true);
    setMessage('');
    setError(false);

    const { error: updateError } = await supabase
      .from('playlists')
      .update({
        name,
        updated_at: new Date().toISOString(),
      })
      .eq('id', playlist.id)
      .eq('user_id', userId);

    if (updateError) {
      setMessage(updateError.message);
      setError(true);
    } else {
      setPlaylists((current) =>
        current.map((item) =>
          item.id === playlist.id ? { ...item, name } : item
        )
      );

      setSelectedPlaylist((current) =>
        current?.id === playlist.id
          ? { ...current, name }
          : current
      );

      setMessage('Playlist renamed successfully!');
    }

    setSaving(false);
  }

  async function deletePlaylist(playlist: Playlist) {
    if (!window.confirm(`Delete "${playlist.name}"?`)) return;
    if (saving) return;

    setSaving(true);
    setMessage('');
    setError(false);

    const { error: deleteError } = await supabase
      .from('playlists')
      .delete()
      .eq('id', playlist.id)
      .eq('user_id', userId);

    if (deleteError) {
      setMessage(deleteError.message);
      setError(true);
    } else {
      setPlaylists((current) =>
        current.filter((item) => item.id !== playlist.id)
      );

      if (selectedPlaylist?.id === playlist.id) {
        setSelectedPlaylist(null);
        setPlaylistSongs([]);
      }

      setMessage('Playlist deleted.');
    }

    setSaving(false);
  }

  const filteredSongs = songs.filter((song) =>
    song.title.toLocaleLowerCase().includes(
      songSearch.trim().toLocaleLowerCase()
    )
  );

  const labelClass =
    'text-[11px] font-semibold uppercase tracking-[0.22em] text-[#A87F35]';
  const focusClass =
    'focus-visible:outline-2 focus-visible:outline-offset-2 focus-visible:outline-[#A87F35]';
  const inputClass =
    'w-full border border-[#C9B995] bg-[#FFFDF8] px-4 py-3 text-sm text-[#2E1537] outline-none placeholder:text-[#B4A68E] focus:border-[#2E1537] focus:ring-1 focus:ring-[#2E1537]';

  if (loading) {
    return (
      <main className="flex min-h-screen items-center justify-center bg-[#FAF6EE] px-5 text-[#2E1537]">
        <p className="font-serif text-lg text-[#5C4A63] italic">
          Loading playlists...
        </p>
      </main>
    );
  }

  return (
    <main className="min-h-screen bg-[#FAF6EE] text-[#2E1537]">
      {/* Masthead */}
      <header className="sticky top-0 z-30 border-b border-[#DDD2BE] bg-[#FAF6EE]">
        <div className="mx-auto flex max-w-5xl items-center justify-between gap-4 px-5 py-3.5 sm:px-8">
          <Link
            href="/"
            className={`font-serif text-xl font-bold tracking-tight ${focusClass}`}
          >
            WorshipVerse
            <span className="mt-0.5 block font-sans text-[9px] font-medium tracking-[0.28em] text-[#A87F35] uppercase">
              Sharon A.G. Church
            </span>
          </Link>

          <Link
            href="/songs"
            className={`border-b border-[#A87F35] pb-0.5 text-sm font-medium hover:text-[#6B2D4F] ${focusClass}`}
          >
            Browse Songs
          </Link>
        </div>
      </header>

      <section className="mx-auto min-h-[75vh] max-w-5xl px-5 py-10 sm:px-8 sm:py-14">
        <p className={labelClass}>Your Personal Music Collection</p>
        <div className="mt-3 border-b-2 border-[#2E1537] pb-5">
          <h1 className="font-serif text-4xl font-bold tracking-tight sm:text-5xl">
            My Playlists
          </h1>
          <p className="mt-2 text-sm text-[#5C4A63]">
            Create and organise your favourite worship collections.
          </p>
        </div>

        <form onSubmit={createPlaylist} className="mt-8">
          <label htmlFor="playlist-name" className={`block ${labelClass}`}>
            New Playlist
          </label>
          <div className="mt-2.5 flex flex-col gap-3 sm:flex-row">
            <input
              id="playlist-name"
              value={playlistName}
              onChange={(e) => setPlaylistName(e.target.value)}
              maxLength={60}
              required
              placeholder="Enter playlist name"
              aria-label="Playlist name"
              className={`${inputClass} min-w-0 flex-1`}
            />

            <button
              type="submit"
              disabled={saving || !userId}
              className={`min-h-[44px] shrink-0 bg-[#2E1537] px-6 py-3 text-sm font-semibold text-[#FAF6EE] hover:bg-[#43204F] disabled:opacity-50 ${focusClass}`}
            >
              Create Playlist
            </button>
          </div>
        </form>

        {message && (
          <p
            role={error ? 'alert' : 'status'}
            className={`mt-6 border p-4 text-sm ${
              error
                ? 'border-[#D8A7A7] bg-[#F9EFEA] text-[#9B2C2C]'
                : 'border-[#DDD2BE] bg-[#F3ECDD] text-[#2E1537]'
            }`}
          >
            {message}
          </p>
        )}

        <div className="mt-10 grid items-start gap-10 lg:grid-cols-[0.85fr_1.15fr]">
          <section>
            <div className="flex items-baseline justify-between gap-4">
              <h2 className="font-serif text-2xl font-bold">
                Your Playlists
              </h2>
              <p className="font-serif text-lg text-[#6B2D4F] italic">
                {playlists.length}
              </p>
            </div>

            {playlists.length === 0 ? (
              <div className="mt-5 border border-dashed border-[#C9B995] bg-[#FFFDF8] px-6 py-10 text-center text-sm text-[#5C4A63]">
                No playlists yet. Create your first playlist!
              </div>
            ) : (
              <ol className="mt-5 border-t border-[#DDD2BE]">
                {playlists.map((playlist, index) => {
                  const isSelected =
                    selectedPlaylist?.id === playlist.id;

                  return (
                    <li
                      key={playlist.id}
                      className={`border-b border-[#E7DCC8] px-3 py-4 ${
                        isSelected ? 'bg-[#F3ECDD]' : ''
                      }`}
                    >
                      <div className="flex items-start gap-4">
                        <span className="w-8 shrink-0 pt-1 text-right font-serif text-sm text-[#A87F35] italic tabular-nums">
                          {String(index + 1).padStart(2, '0')}
                        </span>

                        <button
                          type="button"
                          onClick={() => openPlaylist(playlist)}
                          aria-current={isSelected ? 'true' : undefined}
                          className={`group min-w-0 flex-1 text-left ${focusClass}`}
                        >
                          <span
                            className={`block font-serif text-lg leading-snug font-bold break-words group-hover:text-[#6B2D4F] group-hover:underline group-hover:underline-offset-4 ${
                              isSelected ? 'text-[#6B2D4F]' : ''
                            }`}
                          >
                            {playlist.name}
                          </span>

                          <span className="mt-1 block text-xs tracking-[0.08em] text-[#8A7A68] uppercase">
                            Created{' '}
                            {new Date(
                              playlist.created_at
                            ).toLocaleDateString()}
                          </span>

                          <span className="mt-2 block text-sm font-semibold text-[#6B2D4F]">
                            View songs →
                          </span>
                        </button>
                      </div>

                      <div className="mt-2 flex gap-2 pl-12">
                        <button
                          type="button"
                          onClick={() => renamePlaylist(playlist)}
                          disabled={saving}
                          className={`min-h-[40px] px-2 text-xs font-semibold text-[#6B2D4F] hover:underline hover:underline-offset-4 disabled:opacity-50 ${focusClass}`}
                        >
                          Rename
                        </button>

                        <button
                          type="button"
                          onClick={() => deletePlaylist(playlist)}
                          disabled={saving}
                          className={`min-h-[40px] px-2 text-xs font-semibold text-[#9B2C2C] hover:underline hover:underline-offset-4 disabled:opacity-50 ${focusClass}`}
                        >
                          Delete
                        </button>
                      </div>
                    </li>
                  );
                })}
              </ol>
            )}
          </section>

          <section className="min-w-0 border border-[#DDD2BE] bg-[#FFFDF8] p-5 sm:p-7">
            {selectedPlaylist ? (
              <>
                <p className={labelClass}>Playlist</p>
                <h2 className="mt-2 font-serif text-3xl font-bold break-words">
                  {selectedPlaylist.name}
                </h2>
                <p className="mt-1 font-serif text-base text-[#6B2D4F] italic">
                  {playlistSongs.length}{' '}
                  {playlistSongs.length === 1 ? 'song' : 'songs'}
                </p>

                {loadingSongs ? (
                  <p className="mt-6 border-t border-[#DDD2BE] py-8 font-serif text-base text-[#5C4A63] italic">
                    Loading playlist songs...
                  </p>
                ) : (
                  <>
                    {playlistSongs.length > 0 ? (
                      <ol className="mt-6 border-t border-[#DDD2BE]">
                        {playlistSongs.map((song, index) => (
                          <li
                            key={song.id}
                            className="flex items-center gap-4 border-b border-[#E7DCC8] py-4"
                          >
                            <span className="w-8 shrink-0 text-right font-serif text-sm text-[#A87F35] italic tabular-nums">
                              {String(index + 1).padStart(2, '0')}
                            </span>

                            <div className="min-w-0 flex-1">
                              <Link
                                href={`/songs/${song.id}`}
                                className={`group ${focusClass}`}
                              >
                                <span className="block font-serif text-lg leading-snug font-bold break-words group-hover:text-[#6B2D4F] group-hover:underline group-hover:underline-offset-4">
                                  {song.title}
                                </span>
                              </Link>

                              <p className="mt-0.5 truncate text-xs tracking-[0.08em] text-[#8A7A68] uppercase">
                                {song.artist || 'WorshipVerse'} ·{' '}
                                {song.language === 'te'
                                  ? 'Telugu'
                                  : 'English'}
                              </p>
                            </div>

                            <button
                              type="button"
                              onClick={() => removeSong(song.id)}
                              disabled={saving}
                              aria-label={`Remove ${song.title} from playlist`}
                              className={`min-h-[40px] shrink-0 border border-[#D8A7A7] px-3 py-2 text-xs font-semibold text-[#9B2C2C] hover:bg-[#F9EFEA] disabled:opacity-50 ${focusClass}`}
                            >
                              Remove
                            </button>
                          </li>
                        ))}
                      </ol>
                    ) : (
                      <div className="mt-6 border border-dashed border-[#C9B995] bg-[#FAF6EE] px-6 py-10 text-center text-sm text-[#5C4A63]">
                        This playlist is empty. Add some songs below.
                      </div>
                    )}

                    <div className="mt-8 border-t border-[#DDD2BE] pt-6">
                      <h3 className="font-serif text-xl font-bold">
                        Add Songs
                      </h3>

                      <label
                        htmlFor="playlist-song-search"
                        className={`mt-4 block ${labelClass}`}
                      >
                        Search Songs
                      </label>
                      <input
                        id="playlist-song-search"
                        value={songSearch}
                        onChange={(e) => setSongSearch(e.target.value)}
                        placeholder="Search songs by title..."
                        aria-label="Search songs to add"
                        className={`${inputClass} mt-2.5`}
                      />

                      <div className="mt-4 max-h-80 overflow-y-auto pr-1">
                        {filteredSongs.length > 0 ? (
                          <ol className="border-t border-[#DDD2BE]">
                            {filteredSongs.map((song, index) => {
                              const alreadyAdded = playlistSongs.some(
                                (item) => item.id === song.id
                              );

                              return (
                                <li
                                  key={song.id}
                                  className="flex items-center gap-4 border-b border-[#E7DCC8] py-3.5"
                                >
                                  <span className="w-8 shrink-0 text-right font-serif text-sm text-[#A87F35] italic tabular-nums">
                                    {String(index + 1).padStart(2, '0')}
                                  </span>

                                  <div className="min-w-0 flex-1">
                                    <p className="font-serif text-base leading-snug font-bold break-words">
                                      {song.title}
                                    </p>
                                    <p className="mt-0.5 text-xs tracking-[0.08em] text-[#8A7A68] uppercase">
                                      {song.language === 'te'
                                        ? 'Telugu'
                                        : 'English'}
                                    </p>
                                  </div>

                                  <button
                                    type="button"
                                    disabled={alreadyAdded || saving}
                                    onClick={() => addSong(song.id)}
                                    aria-label={
                                      alreadyAdded
                                        ? `${song.title} already added`
                                        : `Add ${song.title} to playlist`
                                    }
                                    className={`min-h-[40px] shrink-0 px-4 py-2 text-xs font-semibold ${
                                      alreadyAdded
                                        ? 'border border-[#DDD2BE] bg-[#F3ECDD] text-[#8A7A68]'
                                        : 'bg-[#2E1537] text-[#FAF6EE] hover:bg-[#43204F]'
                                    } disabled:opacity-60 ${focusClass}`}
                                  >
                                    {alreadyAdded ? 'Added' : 'Add'}
                                  </button>
                                </li>
                              );
                            })}
                          </ol>
                        ) : (
                          <p className="py-8 text-center text-sm text-[#5C4A63]">
                            No matching songs found.
                          </p>
                        )}
                      </div>
                    </div>
                  </>
                )}
              </>
            ) : (
              <div className="flex min-h-64 flex-col items-center justify-center px-4 text-center">
                <p className={labelClass}>Your Collection</p>
                <h2 className="mt-3 font-serif text-2xl font-bold">
                  Select a Playlist
                </h2>
                <p className="mt-2 max-w-sm text-sm leading-6 text-[#5C4A63]">
                  Choose a playlist or create a new one to get started.
                </p>
              </div>
            )}
          </section>
        </div>
      </section>

      <footer className="border-t border-[#DDD2BE]">
        <div className="mx-auto flex max-w-5xl flex-col gap-2 px-5 py-8 sm:flex-row sm:items-baseline sm:justify-between sm:px-8">
          <p className="font-serif text-lg font-bold">WorshipVerse</p>
          <p className="text-xs text-[#8A7A68]">
            © 2026 WorshipVerse · Sharon A.G. Church
          </p>
        </div>
      </footer>
    </main>
  );
}
