-- WorshipVerse: real song view counts for Trending.
-- Run once in Supabase SQL Editor. Idempotent; safe to re-run.
-- Until this runs, the website falls back to newest-additions trending.

alter table public.songs
  add column if not exists view_count bigint not null default 0;

create index if not exists songs_view_count_idx
  on public.songs (view_count desc)
  where status = 'published';

-- Increment only published songs. Security definer so anonymous
-- visitors can count a view without any UPDATE policy on songs.
create or replace function public.increment_song_view(song_id uuid)
returns void
language sql
security definer
set search_path = public
as $$
  update public.songs
  set view_count = view_count + 1
  where id = song_id and status = 'published';
$$;

revoke all on function public.increment_song_view(uuid) from public;
grant execute on function public.increment_song_view(uuid)
  to anon, authenticated;
