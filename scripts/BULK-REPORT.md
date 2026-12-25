# WorshipVerse bulk songs — report (2026-12-25)

Current library: Telugu 145, English 20 (165). Target 3000+.

## First bulk seed (ready, NOT run)
- `supabase/seed-bulk-001.sql` — 100 new Telugu songs, idempotent, same format as seed batch 4.
- Categories: Worship 92, Praise 8, Christmas 0. Hymn numbers 306–516 (chapters 14, 16, 17, 21, part 22).
- Extracted 115 total; remaining 15 (hymns 517–532) are in `scripts/bulk-extracted-001.json`
  for the next batch. Skipped 11 garbled/incomplete hymns rather than inventing lyrics.
- Deduped against live titles (`scripts/existing-titles.json`, from Supabase REST) — 0 duplicates.
- After running: expected Telugu 245, total 265.

## Sources checked (christianlyricz.com NOT used)
| Source | Count | Notes |
|---|---|---|
| UECF Andhra Kraisthava Keerthanalu, Telugu-script hymnal | 772 hymns, 27 chapters, 568 pages | Complete hymnal, free to read online |
| UECF same hymnal, English-script edition (Rev. Dr. Samuel Thiparala) | ~755 songs, 32 chapters (~25/chapter) | Used for this seed; Telugu script + clean Roman prepared from these pages |
| Olive Lyrics, Andhra Kraisthava Keerthanalu artist index | 70 songs | Already largely added in batches 1–4 |
| UECF Telugu song albums/recordings | 392 recordings / 183 album songs | Audio; titles only, lyrics not bulk-available |
| archive.org | Telugu Christmas audio collection, 78 files | Audio only, no lyrics text; rights unclear |
| Hymnary.org | No Telugu AKK collection found | English hymns only for our purposes |
| BSI Telugu Hymnal Bible | 773 hymns in print | Same hymnal; print copy is a good verification source |

## How far this gets us
- AKK hymnal alone: ~772 Telugu hymns. Minus 145 already in library (many are AKK),
  roughly 600+ more reachable in ~6 batches of 100.
- 3000+ needs more than AKK: other Telugu hymnals (e.g. KSK, VG collections),
  church songbooks with permission, songwriter submissions via Request a Song,
  and modern songs only with songwriter/publisher permission. A competitor
  claiming 7,329 Telugu lyrics exists, but copying any such site is not lawful.
- Realistic lawful path: 772 AKK → ~900-1000 with other traditional collections →
  growth via permissions + submissions. Do not promise 3000 quickly.

## Copyright notes
- Hymns are traditional; many authors (Purushottam Chowdhary, Bethala John, etc.)
  are long deceased, and several are translations of public-domain English hymns.
- BUT: the hymnal compilation/edition (BSI/UECF) and some translations may still
  be in copyright. UECF publishes free to read/download; that is not a republication licence.
- Before commercial use (ads/premium): write to UECF and BSI for permission,
  keep author credits (artist field carries them), add a takedown/contact note.
- Modern worship songs: never bulk-copy; permission per songwriter/publisher.

## Pipeline usage (`scripts/bulk_songs.py`)
```
python3 scripts/bulk_songs.py existing                 # refresh live titles from Supabase REST
python3 scripts/bulk_songs.py index --chapters 2-31    # fetch UECF chapter index (2s delay/page)
python3 scripts/bulk_songs.py build-seed <extracted.json...> --out seed-bulk-002.sql --limit 100
```
Extraction step (chapter page → JSON with Telugu script + Roman + category) is
done per chapter from the opened UECF page; garbled hymns are skipped, not guessed.
Next chapters to extract: 2–13, 15, 18–20, 23–31 (hymns 1–305, 331–355, 407–482, 533–755),
avoiding ranges already added via Olive Lyrics batches.
