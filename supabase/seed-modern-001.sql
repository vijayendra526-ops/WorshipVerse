-- WorshipVerse modern song seed: 1 song (2026-12-29)
-- Song supplied by Vijay; Vijay states church father has taken permission.
-- Credit: Hosanna Ministries. Idempotent: inserts only if title not present for 'te'.

with seed (title, artist, category, lyrics, lyrics_transliteration) as (
  values
    ($keerthana$నా నీతి సూర్యుడా$keerthana$, $keerthana$Hosanna Ministries$keerthana$, $keerthana$Worship$keerthana$, $keerthana$నా నీతి సూర్యుడా – భువినేలు యేసయ్యా
సరిపోల్చలేను నీతో – ఘనులైన వారిని (2)
రాజులకే మహా రాజువు – కృపచూపే దేవుడవు
నడిపించే నజరేయుడా – కాపాడే కాపరివి ||నా నీతి||

1. శ్రమలలో బహు శ్రమలలో – ఆదరణ కలిగించెను
వాక్యమే కృపా వాక్యమే – నను వీడని అనుబంధమై (2)
నీ మాటలే జల ధారలై సంతృప్తి నిచ్చెను
నీ మాటలే ఔషధమై గాయములు కట్టెను
నీ మాటే మధురం ||రాజులకే||

2. మేలుకై సమస్తమును జరిగించుచున్నావు నీవు
ఏదియు కొదువ చేయవు నిన్నాశ్రయించిన వారిని (2)
భీకరమైన కార్యములు చేయుచున్నవాడా
సజీవుడవై అధికస్తోత్రము పొందుచున్నవాడా
ఘనపరతును నిన్నే
ప్రేమించే యేసయ్యా – నీవుంటే చాలునయ్యా
నడిపించే నజరేయుడా – కాపాడే కాపరివి ||నా నీతి||

3. సంఘమై నీ స్వాస్థ్యమై నను నీ యెదుట నిలపాలని
ఆత్మతో మహిమాత్మతో నను ముద్రించియున్నావు నీవు (2)
వరములతో ఫలములతో నీకై బ్రతకాలని
తుది శ్వాశ నీ సన్నిధిలో విజయం చూడాలని
ఆశతో ఉన్నానయ్యా
కరుణించే యేసయ్యా – నీ కోసమే నా జీవితం
నిను చేరే ఆశయం తీరాలని – నిను చూసే ఆ క్షణం రావాలయ్యా ||నా నీతి||$keerthana$, $keerthana$Naa Neethi Sooryudaa – Bhuvinelu Yesayyaa
Saripolchalenu Neetho – Ghanulaina Vaarini (2)
Raajulake Mahaa Raajuvu – Krupachoope Devudavu
Nadipinche Najareyudaa – Kaapaade Kaaparivi ||Naa Neethi||

1. Shramalalo Bahu Shramalalo – Aadarana Kaliginchenu
Vaakyame Krupaa Vaakyame – Nanu Veedani Anubandhamai (2)
Nee Maatale Jala Dhaaralai Santhrupthi Nichchenu
Nee Maatale Oushadhamai Gaayamulu Kattenu
Nee Maate Madhuram ||Raajulake||

2. Melukai Samasthamunu Jariginchuchunnaavu Neevu
Yediyu Koduva Cheyavu Ninnaashrayinchina Vaarini (2)
Bheekaramaina Kaaryamulu Cheyuchunnavaadaa
Sajeevudavai Adhikasthothramu Ponduchunnavaadaa
Ghanaparathunu Ninne
Preminche Yesayyaa – Neevunte Chaalunayyaa
Nadipinche Najareyudaa – Kaapaade Kaaparivi ||Naa Neethi||

3. Sanghamai Nee Swaasthyamai Nanu Nee Yeduta Nilapaalani
Aathmatho Mahimaathmatho Nanu Mudrinchiyunnaavu Neevu (2)
Varamulatho Phalamulatho Neekai Brathakaalani
Thudi Shwaasha Nee Sannidhilo Vijayam Choodaalani
Aashatho Unnaanayyaa
Karuninche Yesayyaa – Nee Kosame Naa Jeevitham
Ninu Chere Aashayam Theeraalani – Ninu Choose Aa Kshanam Raavaalayyaa ||Naa Neethi||$keerthana$)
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
