-- WorshipVerse bulk seed: 1 traditional Telugu keerthanalu (2026-12-31)
-- Source: UECF Andhra Kraisthava Keerthanalu (English-script edition, Rev. Dr. Samuel Thiparala),
-- Telugu script + Roman transliteration prepared from those pages. NOT christianlyricz.com.
-- Idempotent: inserts only titles not already present for language 'te'. Safe to re-run.
-- Do not run without review. Copyright: traditional hymns; seek UECF/BSI permission before commercial use.

with seed (title, artist, category, lyrics, lyrics_transliteration) as (
  values
    ($keerthana$రండి మానవులారా$keerthana$, $keerthana$G.John Thathayya$keerthana$, $keerthana$Worship$keerthana$, $keerthana$రండి మానవులార – రక్షకుని నమ్మండి వేగము ప్రియులార – రండి పాపుల బ్రోచుటకు పర – మండలంబు ను విడచి యీ భువి మండలంబున కరుగు దెంచిన – మహాత్మున్ కనుగొని సుఖింపను రండి మానవులార

1. ఇలలో మానవు లందరు – పలు విద పాపాసలలో మునిగి యుండిరి – తులువ యగు సాతాను చెడ్డర్ – వలను చిక్కిన వారలన్ తన – బలముతో విడి పింప ప్రానము – బలిగ పెట్టిన ప్రభుని యొద్దకు రండి మానవులార

2. పరముండు నరులందరికై – మరణంబయ్యె – కరున తోడను కొరతపై – మరలి మూడవ దిన మందున – మహిమతో నా ప్రభువు లేచి – తెరవ జేసెను మోక్ష మార్గము – సరను జొచ్చిన వారలకును రండి మానవులార

3. పాప భారంబు నుండి – విడుదల నొంద – ప్రాపు గో రిన వారలు ప్రాప కుండగు క్రీస్తు నాధుని దాపు జేరి తపంబు చేసిన – పాప భారము తీసి సాంతిని గూర్చు – యా ప్రభు నొద్ద కిపుడే రండి మానవులార

4. భావ మందున తెలియుడి – మీరలు నిత్య – జీవ మార్గ్ అము గనుడీ – పావనుండగు క్రీస్తు మిమ్మును – పావను లుగా జేసి నూతన – జీవము నొసగి పరమున – జేర్చు మిమ్మును నిస్చయముగా రండి మానవులార$keerthana$, $keerthana$Randi maanavulaara – rakshakuni nammandi vaegamu priyulaara – randi paapula broachutaku para – mandalambu nu vidachi yii bhuvi mandalambuna karugu dhenchina – mahaathmun kanugoni sukhimpanu Randi maanavulaara

1. eilaloa maanavu landharu – palu vidha paapaasalaloa munigi yundiri – thuluva yagu saathaanu cheddar – valanu chikkina vaaralan thana – balamuthoa vidi pimpa praanamu – baliga pettina prabhuni yodhdhaku Randi maanavulaara

2. paramundu narulandharikai – maranambayye – karuna thoadanu korathapai – marali muudava dhina mandhuna – mahimathoa naa prabhuvu laechi – therava jaesenu moaksha maargamu – saranu jochchina vaaralakunu Randi maanavulaara

3. paapa bhaarambu nundi – vidudhala nondha – praapu goa rina vaaralu praapa kundagu kriisthu naadhuni dhaapu jaeri thapambu chaesina – paapa bhaaramu thiisi saanthini guurchu – yaa prabhu nodhdha kipudae Randi maanavulaara

4. bhaava mandhuna theliyudi – miiralu nithya – jiiva maarg amu ganudii – paavanundagu kriisthu mimmunu – paavanu lugaa jaesi nuuthana – jiivamu nosagi paramuna – jaerchu mimmunu nischayamugaa Randi maanavulaara$keerthana$)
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
