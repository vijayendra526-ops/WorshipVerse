#!/usr/bin/env python3
"""WorshipVerse bulk song pipeline.

Sources (lawful/traditional only; NEVER christianlyricz.com):
  - UECF Andhra Kraisthava Keerthanalu, English-script edition
    (Rev. Dr. Samuel Thiparala): 32 chapters, hymns ~1-755.
    Chapter pages: .../andhra-kraisthava-keerthanalu-rev-dr-samuel-thiparala/chapterN.html
    (chapter 2 = songs 1-25, each chapter ~25 songs)
  - UECF Telugu-script hymnal: 772 hymns, 27 chapters (same hymnal).
  - Olive Lyrics Andhra Kraisthava Keerthanalu artist index: 70 songs.

Copyright note: hymns are traditional; many authors long deceased, but the
hymnal compilation/edition and some translations may still be in copyright.
UECF publishes free to read/download. Before commercial use, seek UECF/BSI
permission and keep author credits. Modern worship songs need songwriter
permission - do not bulk-copy them.

Usage:
  python3 bulk_songs.py index [--chapters 2-31]     # fetch chapter index (titles/numbers), slow pace
  python3 bulk_songs.py existing                    # refresh existing-titles.json from Supabase REST
  python3 bulk_songs.py build-seed in1.json [in2.json ...] --out seed-bulk-001.sql [--limit 100]
      # JSON items: title (Telugu), artist, category, lyrics (Telugu),
      # lyrics_transliteration (Roman), hymn_number, source_url
      # Dedupes vs existing-titles.json and within batch; idempotent SQL.
"""
import argparse, datetime, json, pathlib, re, sys, time, urllib.request

BASE = "https://www.uecf.net/books/andhra-kraisthava-keerthanalu-rev-dr-samuel-thiparala/chapter{n}.html"
HERE = pathlib.Path(__file__).resolve().parent
ROOT = HERE.parent
UA = {"User-Agent": "WorshipVerse-bulk-pipeline/1.0 (church song library; contact vijayendra526@gmail.com)"}
DELAY_S = 2.0  # ordinary pace, respect the site


def fetch(url: str) -> str:
    req = urllib.request.Request(url, headers=UA)
    with urllib.request.urlopen(req, timeout=30) as r:
        return r.read().decode("utf-8", "replace")


def cmd_index(args):
    lo, hi = (int(x) for x in args.chapters.split("-"))
    out = []
    for n in range(lo, hi + 1):
        html = fetch(BASE.format(n=n))
        heads = re.findall(r"<h3[^>]*>(.*?)</h3>", html, re.S | re.I)
        titles = [re.sub(r"<[^>]+>", "", h).strip() for h in heads]
        titles = [t for t in titles if re.match(r"\d", t)]
        print(f"chapter{n}: {len(titles)} songs")
        out.append({"chapter": n, "url": BASE.format(n=n), "titles": titles})
        time.sleep(DELAY_S)
    (HERE / "uecf-index.json").write_text(json.dumps(out, ensure_ascii=False, indent=1))
    print("total indexed:", sum(len(c["titles"]) for c in out))


def cmd_existing(_args):
    src = (ROOT / "apps/mobile/src/lib/supabase.ts").read_text()
    key = re.search(r"sb_publishable_[A-Za-z0-9_-]+", src).group(0)
    req = urllib.request.Request(
        "https://hlxuuietpeqepfwlkihd.supabase.co/rest/v1/songs?select=title,language&limit=5000",
        headers={"apikey": key, "Authorization": "Bearer " + key})
    rows = json.load(urllib.request.urlopen(req, timeout=30))
    (HERE / "existing-titles.json").write_text(json.dumps(rows, ensure_ascii=False, indent=1))
    from collections import Counter
    print(Counter(r["language"] for r in rows))


def norm(t: str) -> str:
    return re.sub(r"[\s\-–—.,!?'\"()]+", "", t.lower())


def cmd_build_seed(args):
    existing = {norm(r["title"]) for r in json.loads((HERE / "existing-titles.json").read_text())
                if r["language"] == "te"}
    songs, seen, skipped = [], set(), []
    for f in args.inputs:
        for s in json.loads(pathlib.Path(f).read_text()):
            k = norm(s["title"])
            if k in existing or k in seen:
                skipped.append(s["title"]); continue
            if "$keerthana$" in s["lyrics"] or "$keerthana$" in s["title"]:
                skipped.append(s["title"] + " (bad delimiter)"); continue
            if not re.search(r"[\u0C00-\u0C7F]", s["lyrics"]):
                skipped.append(s["title"] + " (no Telugu script)"); continue
            if re.search(r"[\u0C00-\u0C7F]", s.get("lyrics_transliteration", "")):
                s["lyrics_transliteration"] = re.sub(r"[\u0C00-\u0C7F]+", "", s["lyrics_transliteration"]).strip()
            seen.add(k); songs.append(s)
    songs = songs[: args.limit]
    q = lambda x: "$keerthana$" + x.strip() + "$keerthana$"
    vals = ",\n".join(
        "    (%s, %s, %s, %s, %s)" % (q(s["title"]), q(s.get("artist") or "Andhra Kraisthava Keerthanalu"),
                                       q(s.get("category") or "Worship"), q(s["lyrics"]),
                                       q(s.get("lyrics_transliteration", "")))
        for s in songs)
    sql = f"""-- WorshipVerse bulk seed: {len(songs)} traditional Telugu keerthanalu ({datetime.date.today().isoformat()})
-- Source: UECF Andhra Kraisthava Keerthanalu (English-script edition, Rev. Dr. Samuel Thiparala),
-- Telugu script + Roman transliteration prepared from those pages. NOT christianlyricz.com.
-- Idempotent: inserts only titles not already present for language 'te'. Safe to re-run.
-- Do not run without review. Copyright: traditional hymns; seek UECF/BSI permission before commercial use.

with seed (title, artist, category, lyrics, lyrics_transliteration) as (
  values
{vals}
)
insert into public.songs
  (title, artist, language, lyrics, lyrics_transliteration, youtube_url, category, chords, musical_key, status)
select
  seed.title, seed.artist, 'te', seed.lyrics, seed.lyrics_transliteration, null, seed.category, null, null, 'published'
from seed
where not exists (
  select 1 from public.songs existing
  where lower(existing.title) = lower(seed.title)
    and existing.language = 'te'
);

select language, status, count(*) as songs
from public.songs
group by language, status
order by language, status;
"""
    out = ROOT / "supabase" / args.out
    out.write_text(sql)
    print(f"wrote {out} songs={len(songs)} skipped={len(skipped)}")
    for t in skipped:
        print("  skip:", t)


if __name__ == "__main__":
    p = argparse.ArgumentParser()
    sub = p.add_subparsers(dest="cmd", required=True)
    pi = sub.add_parser("index"); pi.add_argument("--chapters", default="2-31")
    sub.add_parser("existing")
    pb = sub.add_parser("build-seed"); pb.add_argument("inputs", nargs="+")
    pb.add_argument("--out", default="seed-bulk-001.sql"); pb.add_argument("--limit", type=int, default=100)
    a = p.parse_args()
    {"index": cmd_index, "existing": cmd_existing, "build-seed": cmd_build_seed}[a.cmd](a)
