-- Daily verse web-push subscriptions (no login required).
create table if not exists public.push_subscriptions (
  id uuid primary key default gen_random_uuid(),
  endpoint text not null unique,
  p256dh text not null,
  auth text not null,
  user_agent text,
  created_at timestamptz not null default now()
);

alter table public.push_subscriptions enable row level security;

-- Anyone may register their own device subscription (endpoint is a
-- long unguessable push-service URL) and remove it again. No select
-- policy: endpoints/keys are never readable with the anon key.
-- The daily cron reads/cleans rows with the service role key.
drop policy if exists "anon can insert push subscription" on public.push_subscriptions;
create policy "anon can insert push subscription"
  on public.push_subscriptions for insert
  to anon, authenticated
  with check (true);

drop policy if exists "anon can delete push subscription" on public.push_subscriptions;
create policy "anon can delete push subscription"
  on public.push_subscriptions for delete
  to anon, authenticated
  using (true);

drop policy if exists "anon can update push subscription" on public.push_subscriptions;
create policy "anon can update push subscription"
  on public.push_subscriptions for update
  to anon, authenticated
  using (true)
  with check (true);
