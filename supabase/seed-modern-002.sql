-- WorshipVerse modern song seed: 1 song (2026-12-29)
-- Song supplied by Vijay; Vijay states church father has taken permission.
-- Credit: Hosanna Ministries. Idempotent: inserts only if title not present for 'te'.

with seed (title, artist, category, lyrics, lyrics_transliteration) as (
  values
    ($keerthana$ఊహకు అందని ప్రేమ$keerthana$, $keerthana$Hosanna Ministries$keerthana$, $keerthana$Worship$keerthana$, $keerthana$ఊహకు అందని ప్రేమ నా యేసు ప్రేమ
వెలకు అందని ప్రేమ నా యేసు ప్రేమ
తరాలెన్ని మారినా యుగాలెన్ని గడిచినా
జగాన మారనిది యేసు ప్రేమ (2)
ప్రేమ ప్రేమ నా యేసు ప్రేమ
ప్రేమ ప్రేమ నా తండ్రి ప్రేమ (2) ||ఊహకు||

1. మనిషిని మనిషి ప్రేమించుటకు స్వార్ధం మూల కారణం
దేవ నీవు ప్రేమించుటకు నీ కృపే కారణం (2)
మనుషులు మారినా మమతలు మారినా
బంధాలు వీగినా యేసు ప్రేమ మారదు (2) ||ప్రేమ||

2. జీవితమంతా పోరాటం ఏదో తెలియని ఆరాటం
నిత్యం ప్రేమకై వెతకటం దొరకకపోతే సంకటం (2)
మనుషుల ప్రేమ కొంచెం ప్రేమకు కూడా లంచం
యేసు ప్రేమ శాశ్వతం జీవితానికి సార్ధకం (2) ||ప్రేమ||$keerthana$, $keerthana$Oohaku Andani Prema Naa Yesu Prema
Velaku Andani Prema Naa Yesu Prema
Tharaalenni Maarinaa Yugaalenni Gadichinaa
Jagaana Maaranidi Yesu Prema (2)
Prema Prema Naa Yesu Prema
Prema Prema Naa Thandri Prema (2) ||Oohaku||

1. Manishini Manishi Preminchutaku Swaartham Moola Kaaranam
Deva Neevu Preminchutaku Nee Krupe Kaaranam (2)
Manushulu Maarinaa Mamathalu Maarinaa
Bandhaalu Veeginaa Yesu Prema Maaradu (2) ||Prema||

2. Jeevithamanthaa Poraatam Edo Theliyani Aaraatam
Nithyam Premakai Vethakatam Dorakapothe Sankatam (2)
Manushula Prema Konchem Premaku Koodaa Lancham
Yesu Prema Shaashwatham Jeevithaaniki Saarthakam (2) ||Prema||$keerthana$)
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
