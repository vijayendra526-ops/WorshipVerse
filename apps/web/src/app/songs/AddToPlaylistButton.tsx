'use client';

import { useEffect, useRef, useState } from 'react';
import {
  DEVICE_LIBRARY_EVENT,
  addSongToDevicePlaylist,
  createDevicePlaylist,
  ensureSundaySetlist,
  readDevicePlaylists,
  type DevicePlaylist,
  type DeviceSongRef,
} from '@/lib/device-library';

// "Add to Setlist" — device playlists, no login needed.
// Sunday Setlist is one tap; other playlists are listed below it.
export default function AddToPlaylistButton({
  song,
}: {
  song: DeviceSongRef;
}) {
  const [open, setOpen] = useState(false);
  const [playlists, setPlaylists] = useState<DevicePlaylist[]>([]);
  const [message, setMessage] = useState('');
  const [newName, setNewName] = useState('');
  const rootRef = useRef<HTMLDivElement>(null);

  useEffect(() => {
    if (!open) return;
    setPlaylists(readDevicePlaylists());
    const refresh = () => setPlaylists(readDevicePlaylists());
    window.addEventListener(DEVICE_LIBRARY_EVENT, refresh);
    const onPointerDown = (event: PointerEvent) => {
      if (
        rootRef.current &&
        !rootRef.current.contains(event.target as Node)
      ) {
        setOpen(false);
      }
    };
    const onEscape = (event: KeyboardEvent) => {
      if (event.key === 'Escape') setOpen(false);
    };
    document.addEventListener('pointerdown', onPointerDown);
    document.addEventListener('keydown', onEscape);
    return () => {
      window.removeEventListener(DEVICE_LIBRARY_EVENT, refresh);
      document.removeEventListener('pointerdown', onPointerDown);
      document.removeEventListener('keydown', onEscape);
    };
  }, [open]);

  function addTo(playlist: DevicePlaylist) {
    const added = addSongToDevicePlaylist(playlist.id, song);
    setMessage(
      added
        ? `Added to ${playlist.name} ✓`
        : `Already in ${playlist.name}`
    );
    window.setTimeout(() => {
      setOpen(false);
      setMessage('');
    }, 1200);
  }

  function createAndAdd() {
    const name = newName.trim();
    if (!name) return;
    const playlist = createDevicePlaylist(name);
    setNewName('');
    addTo(playlist);
  }

  const others = playlists.filter(
    (item) => item.name.trim().toLowerCase() !== 'sunday setlist'
  );

  return (
    <div ref={rootRef} className="relative">
      <button
        type="button"
        onClick={() => setOpen((current) => !current)}
        aria-haspopup="menu"
        aria-expanded={open}
        className="wv-press inline-flex min-h-[44px] items-center rounded-full border border-[#C9B995] bg-[#FFFDF8] px-5 py-2.5 text-sm font-semibold shadow-sm hover:bg-[#F3ECDD] focus-visible:outline-2 focus-visible:outline-offset-2 focus-visible:outline-[#A87F35]"
      >
        + Setlist
      </button>

      {open && (
        <div
          role="menu"
          aria-label="Add to playlist"
          className="wv-animate-in absolute top-full left-1/2 z-40 mt-2 w-64 max-w-[calc(100vw-2.5rem)] -translate-x-1/2 overflow-hidden rounded-2xl border border-[#C9B995] bg-[#FFFDF8] py-1.5 shadow-xl"
        >
          {message ? (
            <p role="status" className="px-4 py-3 text-sm font-semibold">
              {message}
            </p>
          ) : (
            <>
              <button
                type="button"
                role="menuitem"
                onClick={() => addTo(ensureSundaySetlist())}
                className="flex min-h-[44px] w-full items-center px-4 text-left font-serif text-base font-bold hover:bg-[#F3ECDD]"
              >
                Sunday Setlist
              </button>
              {others.map((playlist) => (
                <button
                  key={playlist.id}
                  type="button"
                  role="menuitem"
                  onClick={() => addTo(playlist)}
                  className="flex min-h-[44px] w-full items-center justify-between gap-2 px-4 text-left font-serif text-base hover:bg-[#F3ECDD]"
                >
                  <span className="truncate">{playlist.name}</span>
                  <span className="shrink-0 text-xs text-[#8A7A68]">
                    {playlist.songs.length}
                  </span>
                </button>
              ))}
              <div className="flex gap-2 border-t border-[#DDD2BE] px-3 py-2.5">
                <input
                  value={newName}
                  onChange={(event) => setNewName(event.target.value)}
                  onKeyDown={(event) => {
                    if (event.key === 'Enter') createAndAdd();
                  }}
                  placeholder="New playlist name"
                  aria-label="New playlist name"
                  maxLength={60}
                  className="min-w-0 flex-1 border border-[#C9B995] bg-[#FAF6EE] px-3 py-2 text-sm outline-none placeholder:text-[#B4A68E] focus:border-[#2E1537]"
                />
                <button
                  type="button"
                  onClick={createAndAdd}
                  disabled={!newName.trim()}
                  className="min-h-[44px] shrink-0 bg-[#2E1537] px-3 text-sm font-semibold text-[#FAF6EE] disabled:opacity-50"
                >
                  Add
                </button>
              </div>
              <p className="px-4 pb-2 text-[11px] leading-4 text-[#8A7A68]">
                Saved on this device — no login needed, works offline.
              </p>
            </>
          )}
        </div>
      )}
    </div>
  );
}
