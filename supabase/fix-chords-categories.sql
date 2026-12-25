-- WorshipVerse lag fix batch B (2026-12-25): chords + categories
-- 1. Standard chord charts (first verse + chorus) for the 20 English hymns,
--    only where chords is still null. Safe to re-run.
-- 2. Categories for old Telugu songs with no category:
--    Christmas-looking titles -> 'Christmas', the rest -> 'Worship'.
--    Category values match the admin list: Worship, Praise, Christmas,
--    Easter, Good Friday, Wedding, Funeral, Other.

-- Amazing Grace (G)
update public.songs set musical_key = 'G', chords = $chords$Key: G

        G                 C         G
Amazing grace! how sweet the sound
                    D
That saved a wretch like me!
      G                 C       G
I once was lost, but now am found;
          D          G
Was blind, but now I see.$chords$
where lower(title) = lower('Amazing Grace') and language = 'en' and chords is null;

-- Holy, Holy, Holy (D)
update public.songs set musical_key = 'D', chords = $chords$Key: D

D            A        D         G      D
Holy, holy, holy! Lord God Almighty!
D             A            D      E       A
Early in the morning our song shall rise to Thee;
D            A        D         G      D
Holy, holy, holy, merciful and mighty!
G          D        A          D
God in three Persons, blessed Trinity!$chords$
where lower(title) = lower('Holy, Holy, Holy') and language = 'en' and chords is null;

-- Be Thou My Vision (D)
update public.songs set musical_key = 'D', chords = $chords$Key: D

D                  G           D
Be Thou my Vision, O Lord of my heart;
D                       A
Naught be all else to me, save that Thou art.
D                  G           D
Thou my best Thought, by day or by night,
Bm              D        A         D
Waking or sleeping, Thy presence my light.$chords$
where lower(title) = lower('Be Thou My Vision') and language = 'en' and chords is null;

-- Come, Thou Fount of Every Blessing (D)
update public.songs set musical_key = 'D', chords = $chords$Key: D

D                         G        D
Come, Thou Fount of every blessing,
D                     A
Tune my heart to sing Thy grace;
D                          G      D
Streams of mercy, never ceasing,
Bm        D          A        D
Call for songs of loudest praise.
D                         G        D
Teach me some melodious sonnet,
D                      A
Sung by flaming tongues above;
D                        G       D
Praise the mount! I'm fixed upon it,
Bm      D          A        D
Mount of Thy redeeming love.$chords$
where lower(title) = lower('Come, Thou Fount of Every Blessing') and language = 'en' and chords is null;

-- Rock of Ages (G)
update public.songs set musical_key = 'G', chords = $chords$Key: G

G              C      G
Rock of Ages, cleft for me,
G                  D
Let me hide myself in Thee;
G              C       G
Let the water and the blood,
G                   D
From Thy wounded side which flowed,
G              C        G
Be of sin the double cure;
G          D           G
Save from wrath and make me pure.$chords$
where lower(title) = lower('Rock of Ages') and language = 'en' and chords is null;

-- Abide With Me (G)
update public.songs set musical_key = 'G', chords = $chords$Key: G

G            C        G
Abide with me; fast falls the eventide;
G                       D
The darkness deepens; Lord, with me abide;
G              C          G
When other helpers fail and comforts flee,
G          D              G
Help of the helpless, O abide with me.$chords$
where lower(title) = lower('Abide With Me') and language = 'en' and chords is null;

-- Just As I Am (G)
update public.songs set musical_key = 'G', chords = $chords$Key: G

G                  C        G
Just as I am, without one plea,
G                        D
But that Thy blood was shed for me,
G                  C         G
And that Thou bidd'st me come to Thee,
G       D          G
O Lamb of God, I come! I come!$chords$
where lower(title) = lower('Just As I Am') and language = 'en' and chords is null;

-- I Surrender All (D)
update public.songs set musical_key = 'D', chords = $chords$Key: D

D                  G       D
All to Jesus I surrender,
D                     A
All to Him I freely give;
D                    G       D
I will ever love and trust Him,
D          A          D
In His presence daily live.

Chorus:
D             G       D
I surrender all, I surrender all;
D                G        D
All to Thee, my blessed Savior,
D      A       D
I surrender all.$chords$
where lower(title) = lower('I Surrender All') and language = 'en' and chords is null;

-- Blessed Assurance (D)
update public.songs set musical_key = 'D', chords = $chords$Key: D

D                       A
Blessed assurance, Jesus is mine!
A                          D
O what a foretaste of glory divine!
D                        G
Heir of salvation, purchase of God,
D           A             D
Born of His Spirit, washed in His blood.

Chorus:
D                       A
This is my story, this is my song,
A                          D
Praising my Savior all the day long;
D                       G
This is my story, this is my song,
D           A             D
Praising my Savior all the day long.$chords$
where lower(title) = lower('Blessed Assurance') and language = 'en' and chords is null;

-- It Is Well With My Soul (C)
update public.songs set musical_key = 'C', chords = $chords$Key: C

C                     F          C
When peace, like a river, attendeth my way,
C                        G
When sorrows like sea billows roll;
C                       F           C
Whatever my lot, Thou hast taught me to say,
Am        C        G         C
It is well, it is well with my soul.

Chorus:
C             F       C
It is well with my soul,
Am       C        G         C
It is well, it is well with my soul.$chords$
where lower(title) = lower('It Is Well With My Soul') and language = 'en' and chords is null;

-- What a Friend We Have in Jesus (G)
update public.songs set musical_key = 'G', chords = $chords$Key: G

G                    C       G
What a Friend we have in Jesus,
G                       D
All our sins and griefs to bear!
G                    C       G
What a privilege to carry
G          D          G
Everything to God in prayer!
G                    C        G
O what peace we often forfeit,
G                      D
O what needless pain we bear,
G                     C        G
All because we do not carry
G          D          G
Everything to God in prayer!$chords$
where lower(title) = lower('What a Friend We Have in Jesus') and language = 'en' and chords is null;

-- Great Is Thy Faithfulness (G)
update public.songs set musical_key = 'G', chords = $chords$Key: G

G                          C         G
Great is Thy faithfulness, O God my Father;
G                            D
There is no shadow of turning with Thee;
G                           C          G
Thou changest not, Thy compassions, they fail not;
G              D              G
As Thou hast been Thou forever wilt be.

Chorus:
G                C       G
Great is Thy faithfulness!
G                D
Great is Thy faithfulness!
G                          C          G
Morning by morning new mercies I see;
G                            C          G
All I have needed Thy hand hath provided;
G                D              G
Great is Thy faithfulness, Lord, unto me!$chords$
where lower(title) = lower('Great Is Thy Faithfulness') and language = 'en' and chords is null;

-- Joyful, Joyful, We Adore Thee (D)
update public.songs set musical_key = 'D', chords = $chords$Key: D

D                   G       D
Joyful, joyful, we adore Thee,
D                     A
God of glory, Lord of love;
D                      G       D
Hearts unfold like flowers before Thee,
D            A          D
Opening to the sun above.
D                   G        D
Melt the clouds of sin and sadness;
D                     A
Drive the dark of doubt away;
D                    G       D
Giver of immortal gladness,
D           A          D
Fill us with the light of day!$chords$
where lower(title) = lower('Joyful, Joyful, We Adore Thee') and language = 'en' and chords is null;

-- Praise to the Lord, the Almighty (G)
update public.songs set musical_key = 'G', chords = $chords$Key: G

G                               C            G
Praise to the Lord, the Almighty, the King of creation!
G                              C             G
O my soul, praise Him, for He is thy health and salvation!
G            C
All ye who hear,
G               D
Now to His temple draw near;
G           D          G
Join me in glad adoration!$chords$
where lower(title) = lower('Praise to the Lord, the Almighty') and language = 'en' and chords is null;

-- A Mighty Fortress Is Our God (C)
update public.songs set musical_key = 'C', chords = $chords$Key: C

C                     F       C
A mighty fortress is our God,
C                G
A bulwark never failing;
C                     F        C
Our helper He, amid the flood
C                 G
Of mortal ills prevailing.
C              F       C
For still our ancient foe
C                G
Doth seek to work us woe;
C                   F       C
His craft and power are great,
C                G
And armed with cruel hate,
C          G           C
On earth is not his equal.$chords$
where lower(title) = lower('A Mighty Fortress Is Our God') and language = 'en' and chords is null;

-- Crown Him With Many Crowns (D)
update public.songs set musical_key = 'D', chords = $chords$Key: D

D                    G       D
Crown Him with many crowns,
D                     A
The Lamb upon His throne;
D                       G        D
Hark! how the heavenly anthem drowns
D                A
All music but its own:
D                  G      D
Awake, my soul, and sing
D                     A
Of Him who died for thee,
D                       G        D
And hail Him as thy matchless King
D          A          D
Through all eternity.$chords$
where lower(title) = lower('Crown Him With Many Crowns') and language = 'en' and chords is null;

-- All Hail the Power of Jesus' Name (G)
update public.songs set musical_key = 'G', chords = $chords$Key: G

G                      C        G
All hail the power of Jesus' name!
G                    D
Let angels prostrate fall;
G                      C       G
Bring forth the royal diadem,
G         D          G
And crown Him Lord of all;
G                      C       G
Bring forth the royal diadem,
G         D          G
And crown Him Lord of all!$chords$
where lower(title) = lower('All Hail the Power of Jesus'' Name') and language = 'en' and chords is null;

-- When I Survey the Wondrous Cross (D)
update public.songs set musical_key = 'D', chords = $chords$Key: D

D                      G        D
When I survey the wondrous cross
D                        A
On which the Prince of glory died,
D                      G       D
My richest gain I count but loss,
Bm          D          A       D
And pour contempt on all my pride.$chords$
where lower(title) = lower('When I Survey the Wondrous Cross') and language = 'en' and chords is null;

-- Nearer, My God, to Thee (G)
update public.songs set musical_key = 'G', chords = $chords$Key: G

G               C      G
Nearer, my God, to Thee,
G          D
Nearer to Thee!
G                C       G
E'en though it be a cross
G           D
That raiseth me,
G                C        G
Still all my song shall be,
G               D       G
Nearer, my God, to Thee;
G               C       G
Nearer, my God, to Thee,
G          D   G
Nearer to Thee!$chords$
where lower(title) = lower('Nearer, My God, to Thee') and language = 'en' and chords is null;

-- Pass Me Not, O Gentle Saviour (G)
update public.songs set musical_key = 'G', chords = $chords$Key: G

G                     C        G
Pass me not, O gentle Saviour,
G                  D
Hear my humble cry;
G                      C        G
While on others Thou art calling,
G        D        G
Do not pass me by.

Chorus:
G        C       G
Saviour, Saviour,
G                  D
Hear my humble cry;
G                      C        G
While on others Thou art calling,
G        D        G
Do not pass me by.$chords$
where lower(title) = lower('Pass Me Not, O Gentle Saviour') and language = 'en' and chords is null;

-- Categories: Christmas-looking Telugu titles -> Christmas (only where null)
update public.songs
set category = 'Christmas'
where language = 'te'
  and category is null
  and (
    title like '%క్రిస్మస్%'
    or title like '%క్రిస్ట్మస్%'
    or title like '%చుక్క%'
    or title like '%బెత్లెహేము%'
    or title like '%పశువుల%'
    or title like '%తార%'
    or title like '%రారాజు పుట్టా%'
    or title like '%రాజులకే రారాజు%'
    or title like '%యేసు పుట్టెను%'
    or title like '%జనియించినాడు%'
    or title like '%జన్మించె%'
    or title like '%ఇమ్మానుయేలు%'
    or title like '%దావీదు పట్టణమందు%'
    or title like '%జ్ఞానులు%'
    or title like '%బాలుడు కాదమ్మో%'
    or title like '%చింత లేదిక%'
    or title like '%జగమంతా సంబరమే%'
    or title like '%సంతోష సంబరమే%'
    or title like '%శీతాకాలంలో%'
    or title like '%నింగిలోన ఒక తారే%'
    or title like '%వింతైన తారక%'
    or title like '%వెలసెనులే%'
    or title like '%రారే చూతము%'
    or title like '%ఆహా ఆనందమే%'
  );

-- Categories: every remaining Telugu song with no category -> Worship
update public.songs
set category = 'Worship'
where language = 'te'
  and category is null;

select language, coalesce(category, '(none)') as category, count(*) as songs,
       count(chords) as with_chords
from public.songs
group by language, category
order by language, category;
