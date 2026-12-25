-- WorshipVerse: admin features (draft songs, category/chords/key, song requests)
--
-- HOW TO RUN: paste this whole file into the Supabase SQL editor and run it
-- once. It is idempotent, so running it again is safe.
-- Existing songs become 'published' (the default), so nothing disappears
-- from the public site when this runs.

-- ---------------------------------------------------------------------------
-- songs: new columns
-- ---------------------------------------------------------------------------

alter table public.songs
  add column if not exists status text not null default 'published',
  add column if not exists category text,
  add column if not exists chords text,
  add column if not exists musical_key text;

-- In case status already existed without the default / not-null.
update public.songs set status = 'published' where status is null;
alter table public.songs alter column status set default 'published';
alter table public.songs alter column status set not null;

-- ADD COLUMN IF NOT EXISTS skips its CHECK if the column already exists,
-- so add the constraint separately, guarded by name.
do $$
begin
  if not exists (
    select 1 from pg_constraint
    where conname = 'songs_status_check'
      and conrelid = 'public.songs'::regclass
  ) then
    alter table public.songs
      add constraint songs_status_check
      check (status in ('published', 'draft'));
  end if;
end $$;

create index if not exists songs_status_idx
  on public.songs(status);

-- ---------------------------------------------------------------------------
-- songs: read policies (published for everyone, drafts for admins only)
-- ---------------------------------------------------------------------------

alter table public.songs enable row level security;

-- IMPORTANT: the original migration created
--   "Authenticated users can read songs" ... using (true)
-- Permissive policies are OR-ed together, so if that policy stays, every
-- signed-in user could still read draft songs. It must be dropped; admins
-- keep full read access through "Admins can read all songs" below.
drop policy if exists "Authenticated users can read songs" on public.songs;

-- NOTE / RISK: anonymous visitors can already read songs on the live site,
-- so some anon SELECT policy exists there that is not in the repo migrations
-- and whose name is unknown here. If that policy uses (true), drafts would
-- still be readable by anonymous visitors even after this migration, because
-- permissive policies OR together. After running this, check
-- Authentication > Policies (or pg_policies) for any other SELECT policy on
-- public.songs and drop/replace any that is not status = 'published' or
-- admin-only.

drop policy if exists "Public can read published songs" on public.songs;
create policy "Public can read published songs"
on public.songs
for select
to anon, authenticated
using (status = 'published');

drop policy if exists "Admins can read all songs" on public.songs;
create policy "Admins can read all songs"
on public.songs
for select
to authenticated
using (
  (auth.jwt() -> 'app_metadata' ->> 'role') in ('admin', 'super_admin')
);

-- (Admin insert/update/delete policies from the original migration are
-- unchanged.)

-- ---------------------------------------------------------------------------
-- song_requests: visitors ask for songs; admins review them
-- ---------------------------------------------------------------------------

create table if not exists public.song_requests (
  id uuid primary key default gen_random_uuid(),
  name text,
  song_name text not null,
  language text,
  message text,
  status text not null default 'new' check (status in ('new', 'done')),
  created_at timestamptz not null default now()
);

alter table public.song_requests enable row level security;

drop policy if exists "Anyone can submit song requests" on public.song_requests;
create policy "Anyone can submit song requests"
on public.song_requests
for insert
to anon, authenticated
with check (true);

drop policy if exists "Admins can read song requests" on public.song_requests;
create policy "Admins can read song requests"
on public.song_requests
for select
to authenticated
using (
  (auth.jwt() -> 'app_metadata' ->> 'role') in ('admin', 'super_admin')
);

drop policy if exists "Admins can update song requests" on public.song_requests;
create policy "Admins can update song requests"
on public.song_requests
for update
to authenticated
using (
  (auth.jwt() -> 'app_metadata' ->> 'role') in ('admin', 'super_admin')
)
with check (
  (auth.jwt() -> 'app_metadata' ->> 'role') in ('admin', 'super_admin')
);

drop policy if exists "Admins can delete song requests" on public.song_requests;
create policy "Admins can delete song requests"
on public.song_requests
for delete
to authenticated
using (
  (auth.jwt() -> 'app_metadata' ->> 'role') in ('admin', 'super_admin')
);
