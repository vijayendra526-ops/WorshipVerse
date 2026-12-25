<div align="center">

<img src="apps/web/public/images/worshipverse-logo.png" alt="WorshipVerse logo" width="96" />

# WorshipVerse

**Bilingual church songs, on web and mobile.**

Search, read and save Telugu and English worship songs — with favourites,
playlists and offline access.

![Next.js](https://img.shields.io/badge/Next.js-000000?style=flat-square&logo=nextdotjs&logoColor=white)
![React Native](https://img.shields.io/badge/React_Native-20232a?style=flat-square&logo=react&logoColor=61dafb)
![Expo](https://img.shields.io/badge/Expo-000020?style=flat-square&logo=expo&logoColor=white)
![TypeScript](https://img.shields.io/badge/TypeScript-3178c6?style=flat-square&logo=typescript&logoColor=white)
![Supabase](https://img.shields.io/badge/Supabase-3fcf8e?style=flat-square&logo=supabase&logoColor=white)

</div>

---

## Features

- **Bilingual song library** — Telugu and English worship songs with lyrics
- **Smart search** — search by title or lyrics, including voice search and
  Telugu transliteration support
- **Favourites & playlists** — save songs and organise them into playlists
- **Offline access** — downloaded songs stay available without internet
  (PWA on web, SQLite on mobile)
- **Accounts** — sign in to sync favourites and playlists
- **Admin panel** — add, edit and manage songs from the web admin
- **Android app** — Expo / React Native app with the same library

## Tech stack

| Area | Technology |
|---|---|
| Web | Next.js, React, TypeScript, Tailwind CSS |
| Mobile | React Native, Expo, TypeScript |
| Backend | Supabase (Postgres, Auth, Row Level Security) |
| Offline | Service worker + IndexedDB (web), SQLite (mobile) |
| Shared | `@worshipverse/shared` — types, theme and translations |

## Project structure

```text
worshipverse/
  apps/
    web/        Next.js website, PWA and admin panel
    mobile/     Expo React Native Android/iOS app
  packages/
    shared/     Shared types, theme and translations
  supabase/
    migrations/ Database schema
```

## Getting started

Install dependencies from the repository root:

```bash
npm install
```

Create the environment files from the examples and add your Supabase
project URL and anon key:

```bash
cp apps/web/.env.example apps/web/.env.local
cp apps/mobile/.env.example apps/mobile/.env
```

Run the web app:

```bash
npm run web
```

Run the mobile app:

```bash
npm run mobile
```

Then scan the QR code with Expo Go, or press `a` for Android.

## Scripts

| Command | What it does |
|---|---|
| `npm run web` | Start the Next.js web app |
| `npm run mobile` | Start the Expo mobile app |
| `npm run build:web` | Production build of the web app |
| `npm run lint:web` | Lint the web app |

## Database

The schema lives in `supabase/migrations/`. Apply it to a Supabase project
with the Supabase CLI or the SQL editor, then use that project's URL and
anon key in the environment files above. Never commit real keys — `.env`
files are git-ignored.

## Author

Built by [Vijayendra Varma](https://github.com/vijayendra526-ops).
