-- WorshipVerse: 20 public-domain English hymns (seed, 2026-12-25)
-- Idempotent: inserts only titles not already present for language 'en'.
-- Run in Supabase SQL Editor (project WorshipVerse). Safe to re-run.

with seed (title, artist, lyrics) as (
  values
    ($hymn$Amazing Grace$hymn$, $hymn$John Newton$hymn$, $hymn$Amazing grace! how sweet the sound
That saved a wretch like me!
I once was lost, but now am found;
Was blind, but now I see.

'Twas grace that taught my heart to fear,
And grace my fears relieved;
How precious did that grace appear
The hour I first believed!

Through many dangers, toils and snares,
I have already come;
'Tis grace hath brought me safe thus far,
And grace will lead me home.

When we've been there ten thousand years,
Bright shining as the sun,
We've no less days to sing God's praise
Than when we'd first begun.$hymn$),
    ($hymn$Holy, Holy, Holy$hymn$, $hymn$Reginald Heber$hymn$, $hymn$Holy, holy, holy! Lord God Almighty!
Early in the morning our song shall rise to Thee;
Holy, holy, holy, merciful and mighty!
God in three Persons, blessed Trinity!

Holy, holy, holy! All the saints adore Thee,
Casting down their golden crowns around the glassy sea;
Cherubim and seraphim falling down before Thee,
Which wert, and art, and evermore shalt be.

Holy, holy, holy! Though the darkness hide Thee,
Though the eye of sinful man Thy glory may not see,
Only Thou art holy; there is none beside Thee,
Perfect in power, in love, and purity.

Holy, holy, holy! Lord God Almighty!
All Thy works shall praise Thy name, in earth, and sky, and sea;
Holy, holy, holy, merciful and mighty!
God in three Persons, blessed Trinity!$hymn$),
    ($hymn$Be Thou My Vision$hymn$, $hymn$Eleanor Hull$hymn$, $hymn$Be Thou my Vision, O Lord of my heart;
Naught be all else to me, save that Thou art.
Thou my best Thought, by day or by night,
Waking or sleeping, Thy presence my light.

Be Thou my Wisdom, and Thou my true Word;
I ever with Thee and Thou with me, Lord;
Thou my great Father, I Thy true son;
Thou in me dwelling, and I with Thee one.

Riches I heed not, nor man's empty praise,
Thou mine Inheritance, now and always:
Thou and Thou only, first in my heart,
High King of heaven, my Treasure Thou art.

High King of heaven, my victory won,
May I reach heaven's joys, O bright heaven's Sun!
Heart of my own heart, whatever befall,
Still be my Vision, O Ruler of all.$hymn$),
    ($hymn$Come, Thou Fount of Every Blessing$hymn$, $hymn$Robert Robinson$hymn$, $hymn$Come, Thou Fount of every blessing,
Tune my heart to sing Thy grace;
Streams of mercy, never ceasing,
Call for songs of loudest praise.
Teach me some melodious sonnet,
Sung by flaming tongues above;
Praise the mount! I'm fixed upon it,
Mount of Thy redeeming love.

Here I raise mine Ebenezer;
Hither by Thy help I'm come;
And I hope, by Thy good pleasure,
Safely to arrive at home.
Jesus sought me when a stranger,
Wandering from the fold of God;
He, to rescue me from danger,
Interposed His precious blood.

O to grace how great a debtor
Daily I'm constrained to be!
Let Thy goodness, like a fetter,
Bind my wandering heart to Thee.
Prone to wander, Lord, I feel it,
Prone to leave the God I love;
Here's my heart, O take and seal it,
Seal it for Thy courts above.$hymn$),
    ($hymn$Rock of Ages$hymn$, $hymn$Augustus Toplady$hymn$, $hymn$Rock of Ages, cleft for me,
Let me hide myself in Thee;
Let the water and the blood,
From Thy wounded side which flowed,
Be of sin the double cure;
Save from wrath and make me pure.

Not the labors of my hands
Can fulfill Thy law's demands;
Could my zeal no respite know,
Could my tears forever flow,
All for sin could not atone;
Thou must save, and Thou alone.

Nothing in my hand I bring,
Simply to Thy cross I cling;
Naked, come to Thee for dress;
Helpless, look to Thee for grace;
Foul, I to the fountain fly;
Wash me, Savior, or I die.

While I draw this fleeting breath,
When mine eyes shall close in death,
When I soar to worlds unknown,
See Thee on Thy judgment throne,
Rock of Ages, cleft for me,
Let me hide myself in Thee.$hymn$),
    ($hymn$Abide With Me$hymn$, $hymn$Henry Francis Lyte$hymn$, $hymn$Abide with me; fast falls the eventide;
The darkness deepens; Lord, with me abide;
When other helpers fail and comforts flee,
Help of the helpless, O abide with me.

Swift to its close ebbs out life's little day;
Earth's joys grow dim; its glories pass away;
Change and decay in all around I see;
O Thou who changest not, abide with me.

I need Thy presence every passing hour;
What but Thy grace can foil the tempter's power?
Who like Thyself my guide and stay can be?
Through cloud and sunshine, Lord, abide with me.

Hold Thou Thy cross before my closing eyes;
Shine through the gloom and point me to the skies;
Heaven's morning breaks, and earth's vain shadows flee;
In life, in death, O Lord, abide with me.$hymn$),
    ($hymn$Just As I Am$hymn$, $hymn$Charlotte Elliott$hymn$, $hymn$Just as I am, without one plea,
But that Thy blood was shed for me,
And that Thou bidd'st me come to Thee,
O Lamb of God, I come! I come!

Just as I am, and waiting not
To rid my soul of one dark blot,
To Thee whose blood can cleanse each spot,
O Lamb of God, I come! I come!

Just as I am, though tossed about
With many a conflict, many a doubt,
Fightings and fears within, without,
O Lamb of God, I come! I come!

Just as I am, Thou wilt receive,
Wilt welcome, pardon, cleanse, relieve;
Because Thy promise I believe,
O Lamb of God, I come! I come!$hymn$),
    ($hymn$I Surrender All$hymn$, $hymn$Judson W. Van DeVenter$hymn$, $hymn$All to Jesus I surrender,
All to Him I freely give;
I will ever love and trust Him,
In His presence daily live.

Chorus:
I surrender all, I surrender all;
All to Thee, my blessed Savior,
I surrender all.

All to Jesus I surrender,
Humbly at His feet I bow;
Worldly pleasures all forsaken,
Take me, Jesus, take me now.

All to Jesus I surrender,
Make me, Savior, wholly Thine;
Let me feel the Holy Spirit,
Truly know that Thou art mine.

All to Jesus I surrender,
Lord, I give myself to Thee;
Fill me with Thy love and power,
Let Thy blessing fall on me.$hymn$),
    ($hymn$Blessed Assurance$hymn$, $hymn$Fanny Crosby$hymn$, $hymn$Blessed assurance, Jesus is mine!
O what a foretaste of glory divine!
Heir of salvation, purchase of God,
Born of His Spirit, washed in His blood.

Chorus:
This is my story, this is my song,
Praising my Savior all the day long;
This is my story, this is my song,
Praising my Savior all the day long.

Perfect submission, perfect delight,
Visions of rapture now burst on my sight;
Angels descending bring from above
Echoes of mercy, whispers of love.

Perfect submission, all is at rest,
I in my Savior am happy and blest;
Watching and waiting, looking above,
Filled with His goodness, lost in His love.$hymn$),
    ($hymn$It Is Well With My Soul$hymn$, $hymn$Horatio G. Spafford$hymn$, $hymn$When peace, like a river, attendeth my way,
When sorrows like sea billows roll;
Whatever my lot, Thou hast taught me to say,
It is well, it is well with my soul.

Chorus:
It is well with my soul,
It is well, it is well with my soul.

Though Satan should buffet, though trials should come,
Let this blest assurance control,
That Christ has regarded my helpless estate,
And hath shed His own blood for my soul.

My sin, oh, the bliss of this glorious thought!
My sin, not in part but the whole,
Is nailed to the cross, and I bear it no more,
Praise the Lord, praise the Lord, O my soul!

And Lord, haste the day when my faith shall be sight,
The clouds be rolled back as a scroll;
The trump shall resound, and the Lord shall descend,
Even so, it is well with my soul.$hymn$),
    ($hymn$What a Friend We Have in Jesus$hymn$, $hymn$Joseph M. Scriven$hymn$, $hymn$What a Friend we have in Jesus,
All our sins and griefs to bear!
What a privilege to carry
Everything to God in prayer!
O what peace we often forfeit,
O what needless pain we bear,
All because we do not carry
Everything to God in prayer!

Have we trials and temptations?
Is there trouble anywhere?
We should never be discouraged;
Take it to the Lord in prayer.
Can we find a friend so faithful
Who will all our sorrows share?
Jesus knows our every weakness;
Take it to the Lord in prayer.

Are we weak and heavy laden,
Cumbered with a load of care?
Precious Savior, still our refuge;
Take it to the Lord in prayer.
Do thy friends despise, forsake thee?
Take it to the Lord in prayer;
In His arms He'll take and shield thee,
Thou wilt find a solace there.$hymn$),
    ($hymn$Great Is Thy Faithfulness$hymn$, $hymn$Thomas O. Chisholm$hymn$, $hymn$Great is Thy faithfulness, O God my Father;
There is no shadow of turning with Thee;
Thou changest not, Thy compassions, they fail not;
As Thou hast been Thou forever wilt be.

Chorus:
Great is Thy faithfulness!
Great is Thy faithfulness!
Morning by morning new mercies I see;
All I have needed Thy hand hath provided;
Great is Thy faithfulness, Lord, unto me!

Summer and winter, and springtime and harvest,
Sun, moon and stars in their courses above,
Join with all nature in manifold witness
To Thy great faithfulness, mercy and love.

Pardon for sin and a peace that endureth,
Thine own dear presence to cheer and to guide;
Strength for today and bright hope for tomorrow,
Blessings all mine, with ten thousand beside!$hymn$),
    ($hymn$Joyful, Joyful, We Adore Thee$hymn$, $hymn$Henry van Dyke$hymn$, $hymn$Joyful, joyful, we adore Thee,
God of glory, Lord of love;
Hearts unfold like flowers before Thee,
Opening to the sun above.
Melt the clouds of sin and sadness;
Drive the dark of doubt away;
Giver of immortal gladness,
Fill us with the light of day!

All Thy works with joy surround Thee,
Earth and heaven reflect Thy rays,
Stars and angels sing around Thee,
Center of unbroken praise.
Field and forest, vale and mountain,
Flowery meadow, flashing sea,
Chanting bird and flowing fountain
Call us to rejoice in Thee.

Thou art giving and forgiving,
Ever blessing, ever blest,
Well-spring of the joy of living,
Ocean-depth of happy rest!
Thou our Father, Christ our Brother,
All who live in love are Thine;
Teach us how to love each other,
Lift us to the joy divine.$hymn$),
    ($hymn$Praise to the Lord, the Almighty$hymn$, $hymn$Joachim Neander$hymn$, $hymn$Praise to the Lord, the Almighty, the King of creation!
O my soul, praise Him, for He is thy health and salvation!
All ye who hear,
Now to His temple draw near;
Join me in glad adoration!

Praise to the Lord, who o'er all things so wondrously reigneth,
Shelters thee under His wings, yea, so gently sustaineth!
Hast thou not seen
How thy desires e'er have been
Granted in what He ordaineth?

Praise to the Lord, who doth prosper thy work and defend thee;
Surely His goodness and mercy here daily attend thee;
Ponder anew
What the Almighty can do,
If with His love He befriend thee.

Praise to the Lord! O let all that is in me adore Him!
All that hath life and breath, come now with praises before Him!
Let the Amen
Sound from His people again;
Gladly for aye we adore Him.$hymn$),
    ($hymn$A Mighty Fortress Is Our God$hymn$, $hymn$Martin Luther$hymn$, $hymn$A mighty fortress is our God,
A bulwark never failing;
Our helper He, amid the flood
Of mortal ills prevailing.
For still our ancient foe
Doth seek to work us woe;
His craft and power are great,
And armed with cruel hate,
On earth is not his equal.

Did we in our own strength confide,
Our striving would be losing;
Were not the right Man on our side,
The Man of God's own choosing:
Dost ask who that may be?
Christ Jesus, it is He;
Lord Sabaoth, His name,
From age to age the same,
And He must win the battle.

And though this world, with devils filled,
Should threaten to undo us,
We will not fear, for God hath willed
His truth to triumph through us.
The Prince of Darkness grim,
We tremble not for him;
His rage we can endure,
For lo! his doom is sure,
One little word shall fell him.

That word above all earthly powers,
No thanks to them, abideth;
The Spirit and the gifts are ours
Through Him who with us sideth.
Let goods and kindred go,
This mortal life also;
The body they may kill:
God's truth abideth still,
His kingdom is forever.$hymn$),
    ($hymn$Crown Him With Many Crowns$hymn$, $hymn$Matthew Bridges$hymn$, $hymn$Crown Him with many crowns,
The Lamb upon His throne;
Hark! how the heavenly anthem drowns
All music but its own:
Awake, my soul, and sing
Of Him who died for thee,
And hail Him as thy matchless King
Through all eternity.

Crown Him the Lord of love;
Behold His hands and side,
Rich wounds, yet visible above,
In beauty glorified:
No angel in the sky
Can fully bear that sight,
But downward bends his burning eye
At mysteries so bright.

Crown Him the Lord of peace;
His reign shall know no end;
And round His pierced feet
Fair flowers of paradise extend:
Their fragrance ever sweet
Shall be the saints' delight,
While Christ, the King, shall reign in peace
Through all the earth aright.

Crown Him the Lord of heaven,
One with the Father known,
One with the Spirit through Him given
From yonder glorious throne:
To Thee be endless praise,
For Thou for us hast died;
Be Thou, O Lord, through endless days
Adored and magnified.$hymn$),
    ($hymn$All Hail the Power of Jesus' Name$hymn$, $hymn$Edward Perronet$hymn$, $hymn$All hail the power of Jesus' name!
Let angels prostrate fall;
Bring forth the royal diadem,
And crown Him Lord of all;
Bring forth the royal diadem,
And crown Him Lord of all!

Ye chosen seed of Israel's race,
Ye ransomed from the fall,
Hail Him who saves you by His grace,
And crown Him Lord of all;
Hail Him who saves you by His grace,
And crown Him Lord of all!

Let every kindred, every tribe,
On this terrestrial ball,
To Him all majesty ascribe,
And crown Him Lord of all;
To Him all majesty ascribe,
And crown Him Lord of all!

O that with yonder sacred throng
We at His feet may fall!
We'll join the everlasting song,
And crown Him Lord of all;
We'll join the everlasting song,
And crown Him Lord of all!$hymn$),
    ($hymn$When I Survey the Wondrous Cross$hymn$, $hymn$Isaac Watts$hymn$, $hymn$When I survey the wondrous cross
On which the Prince of glory died,
My richest gain I count but loss,
And pour contempt on all my pride.

Forbid it, Lord, that I should boast,
Save in the death of Christ my God;
All the vain things that charm me most,
I sacrifice them to His blood.

See from His head, His hands, His feet,
Sorrow and love flow mingled down;
Did e'er such love and sorrow meet,
Or thorns compose so rich a crown?

Were the whole realm of nature mine,
That were a present far too small;
Love so amazing, so divine,
Demands my soul, my life, my all.$hymn$),
    ($hymn$Nearer, My God, to Thee$hymn$, $hymn$Sarah F. Adams$hymn$, $hymn$Nearer, my God, to Thee,
Nearer to Thee!
E'en though it be a cross
That raiseth me,
Still all my song shall be,
Nearer, my God, to Thee;
Nearer, my God, to Thee,
Nearer to Thee!

Though like the wanderer,
The sun gone down,
Darkness be over me,
My rest a stone;
Yet in my dreams I'd be
Nearer, my God, to Thee;
Nearer, my God, to Thee,
Nearer to Thee!

There let the way appear,
Steps unto heaven;
All that Thou sendest me,
In mercy given;
Angels to beckon me
Nearer, my God, to Thee;
Nearer, my God, to Thee,
Nearer to Thee!

Or if on joyful wing
Cleaving the sky,
Sun, moon, and stars forgot,
Upward I fly,
Still all my song shall be,
Nearer, my God, to Thee;
Nearer, my God, to Thee,
Nearer to Thee!$hymn$),
    ($hymn$Pass Me Not, O Gentle Saviour$hymn$, $hymn$Fanny Crosby$hymn$, $hymn$Pass me not, O gentle Saviour,
Hear my humble cry;
While on others Thou art calling,
Do not pass me by.

Chorus:
Saviour, Saviour,
Hear my humble cry;
While on others Thou art calling,
Do not pass me by.

Let me at Thy throne of mercy
Find a sweet relief;
Kneeling there in deep contrition,
Help my unbelief.

Trusting only in Thy merit,
Would I seek Thy face;
Heal my wounded, broken spirit,
Save me by Thy grace.

Thou the Spring of all my comfort,
More than life to me,
Whom have I on earth beside Thee?
Whom in heaven but Thee?$hymn$)
)
insert into public.songs
  (title, artist, language, lyrics, lyrics_transliteration, youtube_url, category, chords, musical_key, status)
select
  seed.title, seed.artist, 'en', seed.lyrics, null, null, 'Worship', null, null, 'published'
from seed
where not exists (
  select 1 from public.songs existing
  where lower(existing.title) = lower(seed.title)
    and existing.language = 'en'
);

select language, status, count(*) as songs
from public.songs
group by language, status
order by language, status;
