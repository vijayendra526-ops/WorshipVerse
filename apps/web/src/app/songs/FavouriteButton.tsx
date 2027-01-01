'use client';

import { useCallback, useEffect, useState } from 'react';
import { Heart } from 'lucide-react';
import { createClient } from '@/lib/supabase/client';
import {
  DEVICE_LIBRARY_EVENT,
  isDeviceFavourite,
  mergeDeviceFavourites,
  toggleDeviceFavourite,
  type DeviceSongRef,
} from '@/lib/device-library';

type Props = {
  songId: string;
  // Snapshot saved on the device so favourites work offline.
  song?: DeviceSongRef;
};

// Shared across every row: one auth check and one favourites query
// for the whole list, instead of one per song.
let sharedState: Promise<{
  userId: string | null;
  favouriteIds: Set<string>;
}> | null = null;

function loadSharedState(
  supabase: ReturnType<typeof createClient>
) {
  if (!sharedState) {
    sharedState = (async () => {
     try {
      const {
        data: { user },
      } = await supabase.auth.getUser();
      if (!user) return { userId: null, favouriteIds: new Set<string>() };
      const { data } = await supabase
        .from('favourites')
        .select('song_id, songs ( id, title, artist, language )')
        .eq('user_id', user.id);
      const rows = (data ?? []) as unknown as {
        song_id: string;
        songs: DeviceSongRef | DeviceSongRef[] | null;
      }[];
      // Account favourites join the device list, so they keep
      // working offline and without signing in again.
      mergeDeviceFavourites(
        rows.flatMap((row) => {
          const joined = Array.isArray(row.songs)
            ? row.songs[0]
            : row.songs;
          return joined ? [joined] : [];
        })
      );
      return {
        userId: user.id,
        favouriteIds: new Set(rows.map((row) => row.song_id)),
      };
     } catch {
      // Offline: device favourites still work.
      return { userId: null, favouriteIds: new Set<string>() };
     }
    })();
  }
  return sharedState;
}

export default function FavouriteButton({ songId, song }: Props) {
  // Lazy: creating the client during render breaks prerendering
  // when env vars are absent; device favourites need no client.
  const [supabase] = useState<ReturnType<typeof createClient> | null>(() => {
    try {
      return typeof window === 'undefined' ? null : createClient();
    } catch {
      return null;
    }
  });
  const [userId, setUserId] = useState<string | null>(null);
  const [favourite, setFavourite] = useState(false);

  const refresh = useCallback(() => {
    setFavourite(isDeviceFavourite(songId));
  }, [songId]);

  useEffect(() => {
    refresh();
    let active = true;
    window.addEventListener(DEVICE_LIBRARY_EVENT, refresh);
    if (!supabase) {
      return () => {
        active = false;
        window.removeEventListener(DEVICE_LIBRARY_EVENT, refresh);
      };
    }
    loadSharedState(supabase).then((state) => {
      if (!active) return;
      setUserId(state.userId);
      // Device list now includes any account favourites (merged).
      refresh();
    });
    return () => {
      active = false;
      window.removeEventListener(DEVICE_LIBRARY_EVENT, refresh);
    };
  }, [refresh, supabase]);

  async function toggleFavourite() {
    // Device first: works without login and offline.
    const ref: DeviceSongRef = song ?? {
      id: songId,
      title: '',
      artist: null,
      language: 'te',
    };
    const nowFavourite = toggleDeviceFavourite(ref);
    setFavourite(nowFavourite);

    // Signed in? Keep the account copy in sync, best effort.
    if (!userId || !supabase) return;
    try {
      if (nowFavourite) {
        await supabase
          .from('favourites')
          .insert({ user_id: userId, song_id: songId });
      } else {
        await supabase
          .from('favourites')
          .delete()
          .eq('user_id', userId)
          .eq('song_id', songId);
      }
      void loadSharedState(supabase).then((state) => {
        if (nowFavourite) state.favouriteIds.add(songId);
        else state.favouriteIds.delete(songId);
      });
    } catch {
      // Device copy already saved; account sync retries next visit.
    }
  }

  return (
    <button
      type="button"
      onClick={toggleFavourite}
      aria-label={favourite ? 'Remove from favourites' : 'Add to favourites'}
      aria-pressed={favourite}
      title={favourite ? 'Remove from favourites' : 'Add to favourites'}
      className={`wv-press flex min-h-[44px] min-w-[44px] items-center justify-center rounded-full border px-3 py-2 transition ${
        favourite
          ? 'border-red-200 bg-red-50 text-red-600'
          : 'border-[#E9E1D3] bg-white text-gray-500 hover:border-red-200 hover:text-red-500'
      }`}
    >
      <Heart aria-hidden="true" size={24} strokeWidth={1.5} fill={favourite ? 'currentColor' : 'none'} />
    </button>
  );
}
