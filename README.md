# Stillwater Library

A calm online library. Book data comes from [Open Library](https://openlibrary.org); free books open in the Internet Archive reader.

## Features
- Browse by genre, writer, era or search, with endless scrolling
- Short description of each book and writer (when Open Library has one)
- Light, dark and sepia themes, plus brightness and warmth
- Paper sounds while scrolling
- Accounts with shelves that sync across devices
- Multi-volume works grouped under one book
- Reading, Want to read and Read shelves

## 1. Set up accounts (Supabase, free plan)
1. Create a project at https://supabase.com.
2. Open **SQL Editor**, paste this and run it:

```sql
create table public.shelves (
  user_id uuid not null references auth.users on delete cascade,
  book_key text not null,
  shelf text not null check (shelf in ('reading','want','read')),
  book jsonb not null,
  primary key (user_id, book_key)
);
alter table public.shelves enable row level security;
grant select, insert, update, delete on public.shelves to authenticated;
create policy "own shelves" on public.shelves for all to authenticated
  using ((select auth.uid()) = user_id)
  with check ((select auth.uid()) = user_id);
```

3. Copy the **Project URL** and **publishable key** from the project's API settings into `SUPABASE_URL` and `SUPABASE_KEY` in `index.html`. Never use the secret or service_role key.

## 2. Put it on GitHub Pages
1. Sign in at https://github.com and create a new **public** repository, for example `library`.
2. Choose **Add file → Upload files**, add `index.html` and `README.md`, then **Commit changes**.
3. Open **Settings → Pages**. Under **Build and deployment**, choose **Deploy from a branch**, then `main` and `/ (root)`, and **Save**.
4. Wait a minute or two. Your site is at `https://YOUR-USERNAME.github.io/library/`.

## 3. Connect the two
In Supabase, open **Authentication → URL Configuration** and set your GitHub Pages address as the **Site URL** and as a **Redirect URL**. Then create a test account on your site.

Supabase's built-in email sender is heavily limited. Before inviting real users, add your own SMTP provider under Authentication settings.
