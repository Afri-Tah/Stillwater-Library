-- Run in Supabase > SQL Editor. Each user can only reach their own shelves.
create table if not exists public.shelves (
  user_id uuid not null references auth.users on delete cascade,
  book_key text not null,
  shelf text not null,
  book jsonb not null,
  primary key (user_id, book_key)
);
alter table public.shelves enable row level security;
drop policy if exists "own shelves" on public.shelves;
create policy "own shelves" on public.shelves for all to authenticated
  using ((select auth.uid()) = user_id) with check ((select auth.uid()) = user_id);
