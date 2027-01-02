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

## Bulk batch 002 (ready 2026-12-25 night, NOT run)
- Live before batch: Telugu 245, English 20 (bulk-001 100 added).
- `supabase/seed-bulk-002-1.sql` .. `-5.sql` — 20 each, 100 new Telugu songs total.
  Hymns 517–631: remaining 15 from bulk-extracted-001 (517–532) + UECF chapters
  23 (533–557), 24 (558–583), 25 (584–608), 26 (609–633).
- Extracted 112 candidates in `scripts/bulk-extracted-002.json` (chapter files
  bulk-002-ch23..26.json kept); 102 unique vs live titles, 0 already live,
  10 duplicate-title variants dropped by title dedupe (538, 585, 587, 591, 592,
  594, 595, 603, 613, 620). Leftover unique for next batch: 632, 633.
- Skipped garbled/incomplete: 546, 581, 607, 617.
- Categories in seed: Worship 73, Praise 25, Christmas 2.
- After running all 5: expected Telugu 345, total 365.
- Next chapters: 27–31 (hymns ~634–755), then 2–13, 15, 18–20.

## Bulk batch 003 (2026-12-26, daily-100 run)
- Live before batch: Telugu 345, English 20 (365 total), verified via Supabase REST.
- `supabase/seed-bulk-003-1.sql` .. `-5.sql` — 20 each, 100 new Telugu songs total.
  Hymns 632–743: leftover 632–633 from batch 002 + UECF chapters 27 (634–661),
  28 (662–686), 29 (687–715), 30 (716–734), 31 (743 in this batch; 744–767 leftover).
- Extracted 123 candidates in `scripts/bulk-extracted-003.json` (chapter files
  bulk-003-ch27..31.json kept); 123 unique vs live titles, 0 duplicates.
  Leftover unique for next batch: 23 songs, hymns 744–767
  (`scripts/bulk-003-leftover-next.json`).
- Skipped garbled/incomplete: 674, 690, 709, 754; 723 absent on page;
  735–742 skipped (Banjara/Lambadi dialect, not Telugu).
- Categories in seed: Worship 69, Praise 28, Christmas 3.
- After running all 5: expected Telugu 445, total 465.
- Next chapters: 2–13, 15, 18–20 (hymns 1–305, 331–355, 407–482), avoiding
  ranges already added via Olive Lyrics batches; AKK English-script edition
  ends at hymn 767 (chapter 31), so remaining AKK is the early chapters.
- RUN 2026-12-26: all 5 files ran in Supabase SQL Editor (clipboard paste was
  unavailable in the browser, so the same raw GitHub files were fetched and
  executed from within Postgres via pg_net, which was created and remains
  installed). Counts after each file: Telugu 365, 385, 405, 425, 445.
  Final verified via Supabase REST: Telugu 445, English 20, total 465.
  All 100 new titles present live, 0 missing.

## Bulk batch 004 (2026-12-27, daily-100 run)
- Live before batch: Telugu 445, English 20 (465 total), verified via Supabase REST.
- `supabase/seed-bulk-004-1.sql` .. `-5.sql` — 20 each, 100 new Telugu songs total.
  Hymns: leftover 744–767 (23, excl. 754) + chapter 4 new (62, 63, 65–76; 14) +
  chapter 5 (77–101; 25) + chapter 6 (102–127 excl. 109, 121; 24) +
  chapter 15 (331–344; 14).
- Extracted chapters 2–6, 15, 18–20 (chapter files bulk-004-ch*.json kept;
  228 hymns) plus the 23 leftover = 251 examined. Deduped against live titles
  AND live first lines (early chapters are largely already in the library):
  66 duplicates (chapter 2: all 25; chapter 3: all 26; chapter 4: 52–61, 64;
  chapter 6: 109, 121; chapter 18: 423; chapter 20: 465), 185 genuinely new.
  Hymn 82 retitled from its first line (title clashed with hymn 81).
- Selected 100 in `scripts/bulk-extracted-004.json`; leftover 85 new songs for
  the next batch in `scripts/bulk-004-leftover-next.json`
  (hymns 345–355, 407–482 excl. 423, 465).
- Categories in seed: Worship 49, Praise 29, Christmas 22.
- After running all 5: expected Telugu 545, total 565.
- Next: leftover 85 first, then chapters 7–13 (hymns ~128–305) — the only AKK
  English-script chapters not yet extracted; many will already be live, so
  expect a lower yield. After that AKK is exhausted and 3000+ needs other
  hymnals/permissions/submissions as noted above.
- RUN 2026-12-27: all 5 files ran in Supabase SQL Editor (raw GitHub files
  fetched and executed from within Postgres via pg_net, as in batch 003).
  Counts after each file: Telugu 465, 485, 505, 525, 545.
  Final verified via Supabase REST: Telugu 545, English 20, total 565.
  All 100 new titles present live, 0 missing. Website loads (200); song list
  reads published songs from Supabase.

## Bulk batch 005 (2026-12-28, daily-100 run)
- Live before batch: Telugu 545, English 20 (565 total), verified via Supabase REST.
- `supabase/seed-bulk-005-1.sql` .. `-5.sql` — 20 each, 100 new Telugu songs total.
  Hymns: leftover 345–355, 407–482 excl. 423, 465 (85) + chapter 7 new
  (128–137, 139–143; 15).
- Extracted chapters 7–9 (chapter files bulk-005-ch7..9.json kept; 75 hymns,
  none skipped; ch7 Christmas 128–134) plus the 85 leftover = 160 examined.
  Deduped against live titles AND live first lines (Telugu + transliteration):
  1 duplicate (138, already live), 159 genuinely new.
- Selected 100 in `scripts/bulk-extracted-005.json`; leftover 59 new songs for
  the next batch in `scripts/bulk-005-leftover-next.json` (hymns 144–202).
- Categories in seed: Worship 73, Praise 20, Christmas 7.
- After running all 5: expected Telugu 645, total 665.
- Next: leftover 59 first, then chapters 10–13 (hymns ~203–305) — the only AKK
  English-script chapters not yet extracted. After that AKK is exhausted
  (~700 Telugu reachable) and 3000+ needs other hymnals/permissions/submissions.
- NOT RUN 2026-12-28: GitHub push approval was declined that day, so the seed
  files were not run in Supabase then; live count stayed Telugu 545,
  English 20, total 565. (The seed files later reached GitHub main in the
  full-live-tree sync commit, identical to the local copies.)
- RUN 2026-12-29: all 5 files ran in Supabase SQL Editor (raw GitHub files
  fetched and executed from within Postgres via pg_net, as in batches
  003–004; HTTP 200 for each). Counts after each file: Telugu 565, 585, 605,
  625, 645. Final verified via Supabase REST: Telugu 645, English 20,
  total 665. All 100 new titles present live, 0 missing.

## Bulk batch 006 (2026-12-30, daily-100 run)
- Live before batch: Telugu 647, English 20 (667 total), verified via Supabase REST
  (645 Telugu after batch 005 + 2 modern songs added 2026-12-29).
- `supabase/seed-bulk-006-1.sql` .. `-5.sql` — 20 each, 100 new Telugu songs total.
  Hymns: leftover 144–202 (59) + chapter 10 (203–227; 25) + chapter 11 part
  (229–244; 16). Hymn 228 not in chapters 10–11 extraction.
- Extracted chapters 10–13 (chapter files bulk-006-ch10..13.json kept; 102 hymns,
  none skipped) plus the 59 leftover = 161 examined. Deduped against live titles
  AND live first lines (Telugu + transliteration): 0 duplicates, 161 genuinely new.
  Near-title matches (e.g. 245, 298) checked by first line — distinct songs.
- Selected 100 in `scripts/bulk-extracted-006.json`; leftover 61 new songs for
  the next batch in `scripts/bulk-006-leftover-next.json` (hymns 245–305).
- Categories in seed: Worship 74, Praise 26, Christmas 0.
- After running all 5: expected Telugu 747, total 767.
- Next: leftover 61 first. Chapters 10–13 were the last unextracted AKK
  English-script chapters, so after the leftover AKK is exhausted
  (~747+61 = ~808 Telugu reachable) and 3000+ needs other lawful
  hymnals/permissions/submissions as noted above.
- RUN 2026-12-30: all 5 files ran in Supabase SQL Editor (raw GitHub files
  fetched via pg_net as separate queries — http_get inside a DO block times
  out because pg_net sends only after commit — then executed by request id;
  HTTP 200 for each, rids 21–25). Counts after each file: Telugu 678, 699,
  719, 740, 761 (a concurrent modern-songs task added 14 Telugu songs during
  the run, so the rise is 647 -> 761 = 100 bulk + 14 modern).
  Final verified via Supabase REST: Telugu 761, English 20, total 781.
  All 100 new titles present live, 0 missing.

## Bulk batch 007 (2026-12-31, daily-100 run) — AKK exhausted
- Live before batch: Telugu 767, English 20 (787 total), verified via Supabase REST
  (761 Telugu after batch 006 + 6 modern songs added 2026-12-30).
- `supabase/seed-bulk-007-1.sql` .. `-4.sql` — 20+20+20+1 = 61 new Telugu songs,
  the final AKK leftover hymns 245–305 (`scripts/bulk-extracted-007.json`).
  Deduped against live titles: 0 duplicates. Categories: Worship 51, Praise 10.
- Only 61 added, not 100: this was the last of the AKK English-script hymnal.
  A check for another lawful bulk Telugu hymnal source on 2026-12-31 found only
  the same AKK hymnal (Telugu-script and English-script editions) on UECF;
  no other lawful bulk source was available, and modern songs need
  songwriter/publisher permission or lyrics supplied by Vijay/church/Tony.
  AKK is now exhausted; 3000+ needs other hymnals/permissions/submissions.
- Pushed to GitHub main via GitHub connector (commit
  3c6358be5292c2c2816f4c1c89c23ba70d5def76; direct git push had no credentials).
- RUN 2026-12-31: all 4 files ran in Supabase SQL Editor (raw GitHub files
  fetched via pg_net as separate queries, rids 31–34, HTTP 200 each, then
  executed by request id). Counts after each file: Telugu 787, 807, 827, 828.
  Final verified via Supabase REST: Telugu 828, English 20, total 848.
  All 61 new titles present live, 0 missing. Website loads (200).
- Next: no AKK hymns remain. Further daily batches need a new lawful source:
  Hosanna/other ministry written permission, church songbooks, songwriter
  submissions via Request a Song, or lyrics Vijay/church/Tony supply
  (21 modern-list songs still await lyrics).

## Daily run 2027-01-01 — no lawful source left, 0 added
- Live count verified via Supabase REST: Telugu 828, English 20, total 848 (unchanged).
- AKK English-script hymnal was exhausted in batch 007 (2026-12-31); no AKK hymns remain.
- Fresh source check 2027-01-01: UECF Telugu lyrics index lists only the same AKK
  hymnal (Telugu-script and English-script editions) as a full hymnal; its other
  Telugu lyrics pages ("Telugu Songs in English Script", "More Telugu Lyrics") now
  state the full lyrics were removed to respect songwriters' copyright. No other
  lawful bulk Telugu hymnal source found. christianlyricz.com not used.
- 0 songs added today. Further growth needs Hosanna/other ministry written
  permission, church songbooks, songwriter submissions, or lyrics supplied by
  Vijay/church/Tony (21 modern-list songs still await lyrics). Permission plan
  ready, nobody contacted yet — Vijay's choice pending.

## Bulk batch 008 (2027-01-02, daily-100 run) — final AKK chapter found
- Live before batch: Telugu 828, English 20 (848 total), verified via Supabase REST.
- Correction to batches 003–007 / 2027-01-01 notes: the AKK English-script
  edition has a chapter 32 with hymns 768–769, missed earlier (report said it
  ended at 767). Both were extracted today; no other lawful bulk Telugu
  hymnal source was found in a fresh check (UECF lists only the same AKK
  hymnal in Telugu-script and English-script editions; christianlyricz.com
  not used). A few earlier hymns were skipped as garbled/incomplete in their
  batches (e.g. 546, 581, 607, 617, 674, 690, 754) and 735–742 are
  Banjara/Lambadi, not Telugu; recovering the garbled ones needs the
  Telugu-script edition checked hymn by hymn and would yield only a handful.
- `supabase/seed-bulk-008-1.sql` — 2 new Telugu songs (768 Praise, 769
  Christmas), `scripts/bulk-extracted-008.json`, deduped vs live titles,
  0 duplicates. Pushed to GitHub main (commit
  281746e572f915ec1e736b1b147573bc885674fb).
- RUN 2027-01-02: seed ran in Supabase SQL Editor (raw GitHub file fetched
  via pg_net, rid 37, HTTP 200, then executed by request id).
  Final verified via Supabase REST and SQL counts: Telugu 830, English 20,
  total 850. Both new titles present live, published.
- Only 2 added, not 100: no lawful bulk source remains. Further growth needs
  Hosanna/other ministry written permission, church songbooks, songwriter
  submissions, or lyrics supplied by Vijay/church/Tony (21 modern-list songs
  still await lyrics). Permission plan ready, nobody contacted yet.
