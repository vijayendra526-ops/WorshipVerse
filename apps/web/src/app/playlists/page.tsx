'use client';

import { useEffect, useMemo, useState } from 'react';
import type { FormEvent } from 'react';
import Link from 'next/link';
import { createClient } from '@/lib/supabase/client';
import {
  DEVICE_LIBRARY_EVENT,
  addSongToDevicePlaylist,
  createDevicePlaylist,
  deleteDevicePlaylist,
  ensureSundaySetlist,
  moveSongInDevicePlaylist,
  readDevicePlaylists,
  removeSongFromDevicePlaylist,
  renameDevicePlaylist,
  type DevicePlaylist,
  type DeviceSongRef,
} from '@/lib/device-library';
import { getAllOfflineSongs } from '@/lib/offline/song-storage';

// Playlists & Sunday setlist live on this device (no login needed,
// work offline with downloaded songs). Signed-in account playlists
// are imported into the device list so nothing is lost.
export default function PlaylistsPage() {
  const [supabase] = useState<ReturnType<typeof createClient> | null>(() => {
    try {
      return typeof window === 'undefined' ? null : createClient();
    } catch {
      return null;
    }
  });
  const [playlists, setPlaylists] = useState<DevicePlaylist[]>([]);
  const [allSongs, setAllSongs] = useState<DeviceSongRef[]>([]);
  const [selectedId, setSelectedId] = useState<string | null>(null);
  const [playlistName, setPlaylistName] = useState('');
  const [songSearch, setSongSearch] = useState('');
  const [loading, setLoading] = useState(true);
  const [message, setMessage] = useState('');

  const selected =
    playlists.find((item) => item.id === selectedId) ?? null;

  useEffect(() => {
    let active = true;

    async function load() {
      // Device playlists + downloaded songs first (offline-safe).
      if (active) {
        setPlaylists(readDevicePlaylists());
        setLoading(false);
      }
      try {
        const downloaded = await getAllOfflineSongs();
        if (active && downloaded.length > 0) {
          setAllSongs(
            downloaded
              .map((song) => ({
                id: song.id,
                title: song.title,
                artist: song.artist,
                language: song.language,
              }))
              .sort((a, b) => a.title.localeCompare(b.title))
          );
        }
      } catch {
        // Online list below still fills the picker.
      }

      if (!navigator.onLine || !supabase) return;
      try {
        const { data } = await supabase
          .from('songs')
          .select('id, title, artist, language')
          .eq('status', 'published')
          .order('title');
        if (active && data && data.length > 0) {
          setAllSongs(data as DeviceSongRef[]);
        }
      } catch {
        // Downloaded list already shown.
      }

      // Import account playlists (once per visit, merged by name).
      try {
        const {
          data: { user },
        } = await supabase.auth.getUser();
        if (!active || !user) return;
        const { data: accountPlaylists } = await supabase
          .from('playlists')
          .select('id, name')
          .eq('user_id', user.id);
        if (!accountPlaylists?.length) return;
        const device = readDevicePlaylists();
        for (const account of accountPlaylists) {
          if (
            device.some(
              (item) =>
                item.name.trim().toLowerCase() ===
                String(account.name).trim().toLowerCase()
            )
          ) {
            continue;
          }
          const { data: rows } = await supabase
            .from('playlist_songs')
            .select('song_id, songs ( id, title, artist, language )')
            .eq('playlist_id', account.id)
            .order('added_at', { ascending: true });
          const created = createDevicePlaylist(String(account.name));
          const songs = ((rows ?? []) as unknown as {
            songs: DeviceSongRef | DeviceSongRef[] | null;
          }[]).flatMap((row) => {
            const joined = Array.isArray(row.songs)
              ? row.songs[0]
              : row.songs;
            return joined ? [joined] : [];
          });
          for (const song of songs) {
            addSongToDevicePlaylist(created.id, song);
          }
        }
        if (active) setPlaylists(readDevicePlaylists());
      } catch {
        // Device playlists already shown.
      }
    }

    void load();
    const refresh = () => setPlaylists(readDevicePlaylists());
    window.addEventListener(DEVICE_LIBRARY_EVENT, refresh);
    return () => {
      active = false;
      window.removeEventListener(DEVICE_LIBRARY_EVENT, refresh);
    };
  }, [supabase]);

  function createPlaylist(e: FormEvent<HTMLFormElement>) {
    e.preventDefault();
    const name = playlistName.trim();
    if (!name) return;
    const playlist = createDevicePlaylist(name);
    setPlaylistName('');
    setSelectedId(playlist.id);
    setMessage('Playlist created — saved on this device.');
  }

  function openSundaySetlist() {
    const setlist = ensureSundaySetlist();
    setSelectedId(setlist.id);
    setMessage('');
  }

  const filteredSongs = useMemo(() => {
    const term = songSearch.trim().toLowerCase();
    if (!term) return allSongs.slice(0, 40);
    return allSongs
      .filter(
        (song) =>
          song.title.toLowerCase().includes(term) ||
          (song.artist ?? '').toLowerCase().includes(term)
      )
      .slice(0, 40);
  }, [allSongs, songSearch]);

  const labelClass =
    'text-[11px] font-semibold uppercase tracking-[0.22em] text-[#A87F35]';
  const focusClass =
    'focus-visible:outline-2 focus-visible:outline-offset-2 focus-visible:outline-[#A87F35]';
  const inputClass =
    'w-full border border-[#C9B995] bg-[#FFFDF8] px-4 py-3 text-sm text-[#2E1537] outline-none placeholder:text-[#B4A68E] focus:border-[#2E1537] focus:ring-1 focus:ring-[#2E1537]';

  return (
    <main className="min-h-screen bg-[#FAF6EE] text-[#2E1537]">
      <header className="wv-header sticky top-0 z-30 backdrop-blur-md">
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
            Playlists &amp; Setlist
          </h1>
          <p className="mt-2 text-sm text-[#5C4A63]">
            Saved on this device — no login needed, works offline.
            Prepare Sunday&apos;s songs in service order.
          </p>
        </div>

        <div className="mt-8 flex flex-col gap-3 sm:flex-row sm:items-end">
          <button
            type="button"
            onClick={openSundaySetlist}
            className={`wv-press min-h-[48px] shrink-0 rounded-full bg-[#2E1537] px-6 py-3 text-sm font-semibold text-[#FAF6EE] shadow-lg hover:bg-[#43204F] ${focusClass}`}
          >
            Sunday Setlist
          </button>
          <form onSubmit={createPlaylist} className="flex min-w-0 flex-1 gap-3">
            <input
              value={playlistName}
              onChange={(e) => setPlaylistName(e.target.value)}
              maxLength={60}
              placeholder="New playlist name"
              aria-label="Playlist name"
              className={`${inputClass} min-w-0 flex-1`}
            />
            <button
              type="submit"
              disabled={!playlistName.trim()}
              className={`min-h-[44px] shrink-0 border border-[#2E1537] px-5 py-3 text-sm font-semibold hover:bg-[#F3ECDD] disabled:opacity-50 ${focusClass}`}
            >
              Create
            </button>
          </form>
        </div>

        {message && (
          <p
            role="status"
            className="mt-6 border border-[#DDD2BE] bg-[#F3ECDD] p-4 text-sm"
          >
            {message}
          </p>
        )}

        <div className="mt-10 grid items-start gap-10 lg:grid-cols-[0.85fr_1.15fr]">
          <section>
            <div className="flex items-baseline justify-between gap-4">
              <h2 className="font-serif text-2xl font-bold">Your Playlists</h2>
              <p className="font-serif text-lg text-[#6B2D4F] italic">
                {playlists.length}
              </p>
            </div>

            {loading ? (
              <div aria-hidden="true" className="mt-5 space-y-3">
                {[0, 1].map((index) => (
                  <div
                    key={index}
                    className="animate-pulse rounded-2xl border border-[#E7DCC8] bg-[#FFFDF8] p-4"
                  >
                    <div className="h-5 w-1/2 bg-[#E7DCC8]" />
                  </div>
                ))}
              </div>
            ) : playlists.length === 0 ? (
              <div className="mt-5 border border-dashed border-[#C9B995] bg-[#FFFDF8] px-6 py-10 text-center text-sm text-[#5C4A63]">
                No playlists yet. Tap Sunday Setlist or create one above.
              </div>
            ) : (
              <ol className="mt-5 border-t border-[#DDD2BE]">
                {playlists.map((playlist, index) => {
                  const isSelected = selectedId === playlist.id;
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
                          onClick={() => setSelectedId(playlist.id)}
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
                            {playlist.songs.length}{' '}
                            {playlist.songs.length === 1 ? 'song' : 'songs'} ·
                            on this device
                          </span>
                        </button>
                      </div>
                      <div className="mt-2 flex gap-2 pl-12">
                        <button
                          type="button"
                          onClick={() => {
                            const name = window.prompt(
                              'Enter the new playlist name:',
                              playlist.name
                            );
                            if (name?.trim()) {
                              renameDevicePlaylist(playlist.id, name);
                            }
                          }}
                          className={`min-h-[40px] px-2 text-xs font-semibold text-[#6B2D4F] hover:underline hover:underline-offset-4 ${focusClass}`}
                        >
                          Rename
                        </button>
                        <button
                          type="button"
                          onClick={() => {
                            if (
                              window.confirm(`Delete "${playlist.name}"?`)
                            ) {
                              deleteDevicePlaylist(playlist.id);
                              if (selectedId === playlist.id) {
                                setSelectedId(null);
                              }
                            }
                          }}
                          className={`min-h-[40px] px-2 text-xs font-semibold text-[#9B2C2C] hover:underline hover:underline-offset-4 ${focusClass}`}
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
            {selected ? (
              <>
                <p className={labelClass}>Playlist</p>
                <h2 className="mt-2 font-serif text-3xl font-bold break-words">
                  {selected.name}
                </h2>
                <p className="mt-1 font-serif text-base text-[#6B2D4F] italic">
                  {selected.songs.length}{' '}
                  {selected.songs.length === 1 ? 'song' : 'songs'} · tap ↑
                  ↓ to set the order
                </p>

                {selected.songs.length > 0 ? (
                  <ol className="mt-6 border-t border-[#DDD2BE]">
                    {selected.songs.map((song, index) => (
                      <li
                        key={song.id}
                        className="flex items-center gap-3 border-b border-[#E7DCC8] py-3.5"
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
                            {song.language === 'te' ? 'Telugu' : 'English'}
                          </p>
                        </div>
                        <span className="flex shrink-0 flex-col">
                          <button
                            type="button"
                            aria-label={`Move ${song.title} up`}
                            disabled={index === 0}
                            onClick={() =>
                              moveSongInDevicePlaylist(selected.id, song.id, -1)
                            }
                            className="flex h-8 w-9 items-center justify-center text-sm hover:bg-[#F3ECDD] disabled:opacity-30"
                          >
                            ↑
                          </button>
                          <button
                            type="button"
                            aria-label={`Move ${song.title} down`}
                            disabled={index === selected.songs.length - 1}
                            onClick={() =>
                              moveSongInDevicePlaylist(selected.id, song.id, 1)
                            }
                            className="flex h-8 w-9 items-center justify-center text-sm hover:bg-[#F3ECDD] disabled:opacity-30"
                          >
                            ↓
                          </button>
                        </span>
                        <button
                          type="button"
                          onClick={() =>
                            removeSongFromDevicePlaylist(selected.id, song.id)
                          }
                          aria-label={`Remove ${song.title} from playlist`}
                          className={`min-h-[40px] shrink-0 border border-[#D8A7A7] px-3 py-2 text-xs font-semibold text-[#9B2C2C] hover:bg-[#F9EFEA] ${focusClass}`}
                        >
                          Remove
                        </button>
                      </li>
                    ))}
                  </ol>
                ) : (
                  <div className="mt-6 border border-dashed border-[#C9B995] bg-[#FAF6EE] px-6 py-10 text-center text-sm text-[#5C4A63]">
                    This playlist is empty. Add songs below, or tap
                    “+ Setlist” on any song page.
                  </div>
                )}

                <div className="mt-8 border-t border-[#DDD2BE] pt-6">
                  <h3 className="font-serif text-xl font-bold">Add Songs</h3>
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
                          const alreadyAdded = selected.songs.some(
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
                                disabled={alreadyAdded}
                                onClick={() => {
                                  addSongToDevicePlaylist(selected.id, song);
                                  setMessage(
                                    `Added to ${selected.name} ✓`
                                  );
                                }}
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
                        {allSongs.length === 0
                          ? 'Songs are downloading for offline use — open the library once with internet.'
                          : 'No matching songs found.'}
                      </p>
                    )}
                  </div>
                </div>
              </>
            ) : (
              <div className="flex min-h-64 flex-col items-center justify-center px-4 text-center">
                <p className={labelClass}>Your Collection</p>
                <h2 className="mt-3 font-serif text-2xl font-bold">
                  Select a Playlist
                </h2>
                <p className="mt-2 max-w-sm text-sm leading-6 text-[#5C4A63]">
                  Choose a playlist, or tap Sunday Setlist to prepare
                  this week&apos;s songs in order.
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
