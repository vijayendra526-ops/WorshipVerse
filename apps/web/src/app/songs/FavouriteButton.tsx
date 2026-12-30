
'use client';

import { useEffect, useState } from 'react';
import { createClient } from '@/lib/supabase/client';

type Props = {
  songId: string;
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
        .select('song_id')
        .eq('user_id', user.id);
      return {
        userId: user.id,
        favouriteIds: new Set(
          (data ?? []).map((row) => row.song_id as string)
        ),
      };
     } catch {
      // Offline: heart still shows (same look), just disabled.
      return { userId: null, favouriteIds: new Set<string>() };
     }
    })();
  }
  return sharedState;
}

export default function FavouriteButton({ songId }: Props) {
  const [supabase] = useState(() => createClient());
  const [userId, setUserId] = useState<string | null>(null);
  const [favourite, setFavourite] = useState(false);
  const [loading, setLoading] = useState(true);
  const [saving, setSaving] = useState(false);

  useEffect(() => {
    let active = true;
    loadSharedState(supabase).then((state) => {
      if (!active) return;
      setUserId(state.userId);
      setFavourite(state.favouriteIds.has(songId));
      setLoading(false);
    });
    return () => {
      active = false;
    };
  }, [songId, supabase]);

  async function toggleFavourite() {
    if (!userId || saving) return;

    setSaving(true);

    if (favourite) {
      const { error } = await supabase
        .from('favourites')
        .delete()
        .eq('user_id', userId)
        .eq('song_id', songId);

      if (!error) {
        setFavourite(false);
        void loadSharedState(supabase).then((state) =>
          state.favouriteIds.delete(songId)
        );
      }
    } else {
      const { error } = await supabase
        .from('favourites')
        .insert({
          user_id: userId,
          song_id: songId,
        });

      if (!error) {
        setFavourite(true);
        void loadSharedState(supabase).then((state) =>
          state.favouriteIds.add(songId)
        );
      }
    }

    setSaving(false);
  }

  return (
    <button
      type="button"
      onClick={toggleFavourite}
      disabled={loading || saving || !userId}
      aria-label={favourite ? 'Remove from favourites' : 'Add to favourites'}
      aria-pressed={favourite}
      title={favourite ? 'Remove from favourites' : 'Add to favourites'}
      className={`wv-press flex min-h-[40px] min-w-[40px] items-center justify-center rounded-full border px-3 py-1.5 text-lg shadow-sm transition ${
        favourite
          ? 'border-red-200 bg-red-50 text-red-600'
          : 'border-[#E9E1D3] bg-white text-gray-500 hover:border-red-200 hover:text-red-500'
      } disabled:cursor-not-allowed disabled:opacity-50`}
    >
      {favourite ? '♥' : '♡'}
    </button>
  );
}
