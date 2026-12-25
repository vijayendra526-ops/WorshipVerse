-- WorshipVerse: 20 more traditional Telugu keerthanalu (seed batch 3, 2026-12-25)
-- Idempotent: inserts only titles not already present for language 'te'.
-- Run in Supabase SQL Editor (project WorshipVerse). Safe to re-run.
-- Lyrics verified from olivelyrics.com Andhra Kraisthava Keerthanalu pages.

with seed (title, artist, category, lyrics, lyrics_transliteration) as (
  values
    ($keerthana$దేవా - దివ్యానంత ప్ర - భావ$keerthana$, $keerthana$Andhra Kraisthava Keerthanalu$keerthana$, $keerthana$Worship$keerthana$, $keerthana$దేవా - దివ్యానంత ప్ర - భావ - కృపాంబోధీ భువన యే - హోవా =
స్థావర జంగమ - సహిత నిఖిల జగ - దావన పావన - భావ నిరంతర ||దేవా||

1. సార - కారుణ్యపారా - వారా - సర్వజ్ఞ నిర్ధీ - కారా - యేసు
నామావ - తారా - దీన జనోప - కారా = ఘోరమైన సం - సారటవిన
బడి - దారి గనని నను - జేరబిలిచితివి ||దేవా||

2. అక్షీణ విభవానంద - మోక్ష - రాజ్య మహిమా - ధ్యక్ష - సంతత
సుజన రక్షా - కపట దుర్జన - శిక్షా = పక్ష విపక్ష వి - లక్షణ రహిత
క - టాక్షము నాదస - దీక్షను నిలుపవే ||దేవా||

3. సుంద - రాశ్చర్య గుణ - బృందా - బంధుర నిత్యా - నందా - సాధు
సజ్జన వంద్యా - ఖండిత కలుష బృందా = మంద మతిని నా -
డెందము కడున్ దెలి - వొంద జేసి నీ - యందు నిలుప గదే ||దేవా||$keerthana$, $keerthana$Devaa - Divyaananta Pra - Bhaava - Krupaambodhee Bhuvana Ye - Hovaa =
Sthaavara Jangama - Sahitha Nikhila Jaga - Daavana Paavana - Bhaava Niranthara ||Devaa||

1. Saara - Kaarunyapaaraa - Vaaraa - Sarvajna Nirdhee - Kaaraa - Yesu
Naamaava - Thaaraa - Deena Janopa - Kaaraa = Ghoramaina Sam - Saaratavina
Badi - Daari Ganani Nanu - Jerabilichithivi ||Devaa||

2. Aksheena Vibhavaananda - Moksha - Raajya Mahimaa - Dhyaksha - Santhatha
Sujana Rakshaa - Kapata Durjana - Shikshaa = Paksha Vipaksha Vi - Lakshana Rahitha
Ka - Taakshamu Naadasa - Deekshanu Nilupave ||Devaa||

3. Sunda - Raascharya Guna - Brundaa - Bandhura Nithyaa - Nandaa - Saadhu
Sajjana Vandyaa - Khanditha Kalusha Brundaa = Manda Mathini Naa -
Dendhamu Kadun Deli - Vonda Jesi Nee - Yandu Nilupa Gade ||Devaa||$keerthana$),
    ($keerthana$సర్వశక్తుని స్తోత్రగానము$keerthana$, $keerthana$Andhra Kraisthava Keerthanalu$keerthana$, $keerthana$Praise$keerthana$, $keerthana$సర్వశక్తుని స్తోత్రగానము
సల్పరే జగమెల్లను
నిర్వహించును దాస భారము
నిత్యమెద రాజిల్లను (2) ||సర్వ||

1. ముదముతో నిర్మానకుండగు
మూల కర్తను బాడరే
వదన మీక్ష్మాన్వంచి దేవుని
వందనముతో వేడరే (2) ||సర్వ||

2. వేదపారాయణము సేయుచు
విశ్వమంత జయింపరే
సాదరముగా దేవు నిక మీ
స్వాంతమున బూజింపరే (2) ||సర్వ||

3. ఎదను విశ్రాంతిన్ పరేశుని
హెచ్చుఁగా నుతి జేయరే
సదమలంబగు భక్తితో మీ
సర్వ మాయన కీయరే (2) ||సర్వ||$keerthana$, $keerthana$Sarvashakthuni Sthothragaanamu
Salpare Jagamellanu
Nirvahinchunu Daasa Bhaaramu
Nithyameda Raajillanu (2) ||Sarva||

1. Mudamutho Nirmaanakundagu
Moola Karthanu Baadare
Vadana Meekshmaanvanchi Devuni
Vandanamutho Vedare (2) ||Sarva||

2. Vedapaaraayanamu Seyuchu
Vishwamantha Jayimpare
Saadaramugaa Devu Nika Mee
Swaanthamuna Boojimpare (2) ||Sarva||

3. Yedanu Vishraanthin Pareshuni
Hechchugaa Nuthi Jeyare
Sadamalambagu Bhakthitho Mee
Sarva Maayana Keeyare (2) ||Sarva||$keerthana$),
    ($keerthana$ప్రబలముగనే$keerthana$, $keerthana$Andhra Kraisthava Keerthanalu$keerthana$, $keerthana$Praise$keerthana$, $keerthana$ప్రబలముగనే - ప్రస్తుతించెద - ప్రభుని కృపలన్ని - ప్రతి దినము
నిను - ప్రచురపరచెద - ప్రభుడ నా విభుడా ||ప్ర||

1. పొందగోరి నా - యందు నిలిచిన - బంధుమిత్రుడవు = మందమతి
కా - నందమొసగిన - మహిమతేజుడవు ||ప్ర||

2. చింతదీర్చి నా - భ్రాంతి మార్చితి - ఎంత వింతదియో = స్వాంతమున
కడు - శాంతిగూర్చితి - ఎంత కరుణదియో ||ప్ర||

3. నీతి కరపిన - జాతి మరపిన - ఖ్యాతి యేసునిదే = నీరసుడ నను -
గారవించిన నీతిరాజితడే ||ప్ర||$keerthana$, $keerthana$Prabalamugane - Prasthuthincheda - Prabhuni Krupalanni - Prathi Dinamu
Ninu - Prachuraparacheda - Prabhuda Naa Vibhudaa ||Pra||

1. Pondagori Naa - Yandu Nilichina - Bandhumithrudavu = Mandamathi
Kaa - Nandamosagina - Mahima Thejudavu ||Pra||

2. Chinthadeerchi Naa - Bhranthimarchithi - Entha Vinthadiyo = Swaanthamuna
Kadu - Shaanthigoorchithi - Entha Karunadiyo ||Pra||

3. Neethi Karapina - Jaathi Marapina - Kyaathi Yesunide = Neerasuda Nanu -
Gaaravinchina Neethiraajithade ||Pra||$keerthana$),
    ($keerthana$చూచుచున్నాము నీ వైపు$keerthana$, $keerthana$Andhra Kraisthava Keerthanalu$keerthana$, $keerthana$Worship$keerthana$, $keerthana$చూచుచున్నాము నీ వైపు
మా ప్రియ జనక – చూచుచున్నాము నీ వైపు
చూచుచు నీ ప్రేమ – సొంపు సువార్తను
జాచుచు గరములు – చక్కగా నీవైపు ||చూచు||

1. మేమరులమై యుంటిమి
మార్గము వీడి – మేమందరము పోతిమి
ప్రేమచే నప్పుడు – ప్రియ తనయు నంపించి
క్షేమ మార్గము మాకు – బ్రేమను జూపితివి ||చూచు||

2. నిను నమ్ము పాపులకు
వారెవరైనా – నీ శరము జొచ్చువారలకు
ఇనుడవు కేడెంబు – నీ జగతిలో నగుచు
గనుపరచుచుందువు – ఘనమైన నీ కృప ||చూచు||

3. నీ భయము మాయెదలను
నిలుపుము నీదు – ప్రాభవ మొనరంగను
నీ భయముచే మేము – వైభవ మొందుచు
నే భయము లేకుండ – నీ భువిని గొన్నాళ్ళు ||చూచు||$keerthana$, $keerthana$Choochuchunnaamu Nee Vaipu
Maa Priya Janaka – Choochuchunnaamu Nee Vaipu
Choochuchu Nee Prema – Sompu Suvaarthanu
Jaachuchu Garamulu – Chakkagaa Neevaipu ||Choochu||

1. Memarulamai Yuntimi
Maargamu Veedi – Memandaramu Pothimi
Premache Nappudu – Priya Thanayu Nampinchi
Kshema Maargamu Maaku – Bremanu Joopithivi ||Choochu||

2. Ninu Nammu Paapulaku
Vaar evarainaa – Nee Sharamu Jochchu Vaaralaku
Inudavu Kedembu – Nee Jagathilo Naguchu
Ganuparachuchunduvu – Ghanamaina Nee Krupa ||Choochu||

3. Nee Bhayamu Maayedalanu
Nilupumu Needu – Praabhava Monaranganu
Nee BhayamuchE Memu – Vaibhava Mondhuchu
Ne Bhayamu Lekunda – Nee Bhuvini Gonnaallu ||Choochu||$keerthana$),
    ($keerthana$నా కాల్గతు లెవ్వి$keerthana$, $keerthana$Andhra Kraisthava Keerthanalu$keerthana$, $keerthana$Worship$keerthana$, $keerthana$నా కాల్గతు లెవ్వి - నా చేతులను లేవు - నాదు దేవ = యెప్పుడు - నీకే
వాని మీద - నిత్యాధికారంబు - నిల్చియుండు ||నా||

1. తల్లిగర్భంబున - దసర సృజించితివి - ధరణి నన్ను = నీవు - తల్లికన్నను
మిగుల - దయచేత జూచితివి - తండ్రి నన్ను ||నా||

2. పాప కూపమునందు - బడియుండగా నన్ను - బారజూచి =
చేయి - చాపి యేసునిద్వార - చక్కగాదెచ్చితివి - చాలు దేవ ||నా||

3. సుఖదుఃఖ కాలములు - శోధింప - బంపుదువు - శోభాయుక్త = నాకు
- సుఖము గల్గజేయు - సొంపుగ వానిచే - స్థూల శక్తి ||నా||$keerthana$, $keerthana$Naa Kaalgathulevvi - Naa Chethulanu Levu - Naadu Deva = Yeppudu - Neeke
Vaani Meeda - Nithyaadhikaarambu - Nilchiyundu ||Naa||

1. Thalligarbhambuna - Dasara Srujinchithivi - Dharani Nannu = Neevu - Thallikannanu
Migula - Dayachetha Joochithivi - Thandri Nannu ||Naa||

2. Paapa Koopamunandu - Badiyundagaa Nannu - Baarajoochi =
Cheyi - Chaapi Yesunidwaara - Chakkaga Dechithivi - Chaalu Deva ||Naa||

3. Sukhaduhkha Kaalamulu - Shodhimpa - Bampuduvu - Shobhaayuktha = Naaku
- Sukhamu Galgajeyu - Sompuga Vaaniche - Sthoola Shakthi ||Naa||$keerthana$),
    ($keerthana$యెహోవా భజన చేయండి$keerthana$, $keerthana$Andhra Kraisthava Keerthanalu$keerthana$, $keerthana$Praise$keerthana$, $keerthana$యెహోవా భజన చేయండి - పాప - నరులారా యా రీతి మరచి
పోకండి ||యెహోవా||

1. యేసు పేరిట ప్రార్థనంబు - మన దోషములను బోగొట్టును వెరువు =
భాసుర పరలోక సుఖము - కోటి - బాధలు మనకున్న - సంతోషకరము ||యెహోవా||

2. యేసు క్రీస్తును గొలువండి - యేసు - దాసులతో వాదము లాడ
కండి = మోసపు దారి విడువండి - దోష - రాసుల నుర్విలో - జేసికొన
కండి ||యెహోవా||

3. జీవ రక్షకుని నమ్మండి - నిత్య - సేవలో మెలగక చెడిపోకండి =
భావించి యాత్మన్ వేడండి - దేవ - దేవుని నెడబాసి తెరువు విడకండి ||యెహోవా||$keerthana$, $keerthana$Yehovaa Bhajana Cheyandi - Paapa - Narulaaraa Yaa Reethi Marachi
Pokandi ||Yehovaa||

1. Yesu Perita Praarthanambu - Mana Doshamulanu Bogottunu Veruvu =
Bhaasura Paraloka Sukhamu - Koti - Baadhalu Manakunna - Santhoshakaramu ||Yehovaa||

2. Yesu Kreesthunu Goluvandi - Yesu - Daasulatho Vaadamu Laada
Kandi = Mosapu Daari Viduvandi - Dosha - Raasula Nurvilo - Jesikona
Kandi ||Yehovaa||

3. Jeeva Rakshakuni Nammadi - Nithya - Sevalo Melagaka Chedipokandi =
Bhaavinchi Yaathman Vedandi - Deva - Devuni Nedabaasi Theruvu Vidakandi ||Yehovaa||$keerthana$),
    ($keerthana$కూడికొని యున్నాము$keerthana$, $keerthana$Andhra Kraisthava Keerthanalu$keerthana$, $keerthana$Worship$keerthana$, $keerthana$కూడికొని యున్నాము - సంఘ ప్రభో - కూడికొని యున్నాము = తోడ
నుండెద ననుచు నమ్ముచు - దొడ్డ దగు నీ పాద సన్నిధి ||కూడికొని||

1. ఎచట నా ప్రియ భక్తు - లెలమి గూడియున్న నచటికి నేనెంతు -
నని పల్కితి = విచట నుండు మమ్ము - వీక్షించి కృపచేత - నిపుడు దీవించు
మా - యేసు క్రీస్తునాధా ||కూడికొని||

2. గత కాలమందున - గాని చేతలచే దు - ర్గతి నొంది యుండగా -
గనుగొంటివి = శత సంఖ్య గల పాప - చయ మీవు క్షమియించి - యతి
శాంతి నిడితివి - యాత్మస్వరూపా ||కూడికొని||

3. నిరతము నీ ప్రేమ - నెనరున ధ్యానించి - పరమ ధర్మములందు - బరత
గల్గి = యరులకు శుభములు - నిరతంబు చేయగ - దిరత మా కొసగు
ము - దేవుని ప్రియ తనయా ||కూడికొని||$keerthana$, $keerthana$Koodikoni Unnaamu - Sangha Prabho - Koodikoni Unnaamu = Thoda
Nundedananuchu Nammuchu - Doddadagu Nee Paada Sannidhi ||Koodikoni||

1. Echata Naa Priya Bhakthu - Lelami Goodiyunna Nachatiki Nenenthu -
Nani Palkithi = Vichata Nundu Mammu - Veekshinchi Krupachetha - Nipudu Deevinchu
Maa - Yesu Kreesthunadhaa ||Koodikoni||

2. Gatha Kaalamanduna - Gaani Chethalache Du - Rgathi Nondi Yundagaa -
Ganugontivi = Shatha Sankhya Gala Paapa - Chaya Meevu Kshamiyinchi - Yathi
Shaanthi Nidithivi - Yaathmaswaroopaa ||Koodikoni||

3. Nirathamu Nee Prema - Nen aruna Dhyaaninchi - Parama Dharmamulandu - Baratha
Galgi = Yarulaku Shubhamulu - Nirathambu Cheyaga - Dhiratha Maa Kosagu
Mu - Devuni Priya Thanayaa ||Koodikoni||$keerthana$),
    ($keerthana$చూడ గోరెద$keerthana$, $keerthana$Andhra Kraisthava Keerthanalu$keerthana$, $keerthana$Worship$keerthana$, $keerthana$చూడ గోరెద - దేవ - మందిరావరణములను - చూడ గోరెద = చూడ
నాకు నాశ గలదు - సుందరావరణము లవి = చూడ నాదు ప్రాణమెంతో -
సొమ్మసిల్లుచున్నదహా ||చూడ||

1. నీదు నివాసములు జూడ - నెంతో రమ్యమై తనర = నాదు హృదయమునకు
నా - నంద మిచ్చు నిపుడు నెపుడు ||చూడ||

2. జీవము గల ప్రభుని జూడ - జీవి నాలో కేక వేసె = కోవెలలకు దొరికె
గూటి - తావు నీ మందిరమున ||చూడ||

3. పిచ్చుకలకు దొరికె స్థలము - ముచ్చట బలిపీఠ మెదుట = పెట్టు
కుతూహలముతోను - పిల్లల నవి మందిరమున ||చూడ||$keerthana$, $keerthana$Chooda Goredha - Deva - Mandiraavaranamulanu - Chooda Goredha = Chooda
Naaku Naasha Galadu - Sundaraavaranamu Lavi = Chooda Naadu Praanamentho -
Sommasilluchunnadha ||Chooda||

1. Needu Nivaasamulu Jooda - Nentho Ramyamai Thanara = Naadu Hrudayamunaku
Naa - Nanda Michchu Nipudu Nepudu ||Chooda||

2. Jeevamu Gala Prabhuni Jooda - Jeevi Naalo Keka Vese = Kovelalaku Dorike
Gooti - Thaavu Nee Mandiramuna ||Chooda||

3. Picchukalaku Dorike Sthalamu - Muchchata Balipeetha Meduta = Pettu
Kuthoohalamuthonu - Pillala Navi Mandiramuna ||Chooda||$keerthana$),
    ($keerthana$త్రిత్వమై నిత్యత్వమున$keerthana$, $keerthana$Andhra Kraisthava Keerthanalu$keerthana$, $keerthana$Worship$keerthana$, $keerthana$త్రిత్వమై నిత్యత్వమున నే - కత్వమగు దేవా - నీ = సత్యసామర్థ్యత్వముల
నిజ - తత్వము గణించి నిను నిత్యము స్తుతించెదను ||త్రిత్వమై||

1. ఎల్లలోకంబుల సృజించిన - చల్లని తండ్రి - నా = యుల్లమున నీ గొప్ప వింత
- లెల్ల సంతసిల్ల శో - భిల్ల దలంచెదను ||త్రిత్వమై||

2. వాసి కెక్కిన పరమరాజ్యని - వాసమును విడిన - శ్రీ = యేసునాధుండ
దను కుమారా దోషుల దోషంబులెల్ల - గాచి రక్షించినావు ||త్రిత్వమై||

3. ఆదరణాకారుండ మగు శు - ద్ధాత్ముడా దేవా - యా = మోద నామము
నంపబడి యేసు - నాధుని సుబోధ లెల్ల - బోధపరచి పాదుకొల్పు
||త్రిత్వమై||$keerthana$, $keerthana$Thritvamai Nithyathvamuna Ne - Kathvamagu Devaa - Nee = Sathyasaamarthyathvamula
Nija - Thathvamu Ganinchi Ninu Nithyamu Sthuthinchedanu ||Thritvamai||

1. Ellalokambula Srujinchina - Challani Thandri - Naa = Ullamuna Nee Goppa Vintha
- Lella Santhasilla Sho - Bhilla Dalanchedanu ||Thritvamai||

2. Vaasi Kekkina Parama Raajyani - Vaasamunu Vidina - Shree = Yesunaadhunda
Danu Kumaaraa Doshula Doshambul ella - Gaachi Rakshinchinaavu ||Thritvamai||

3. Aadaranaakaarunda Magu Shu - Dhaathmuda Devaa - Yaa = Moda Naamamu
Nampabadi Yesu - Naadhuni Subodha Lella - Bodhaparachi Paadukolpu
||Thritvamai||$keerthana$),
    ($keerthana$వ్యోమ సింహాసనస్థుండ$keerthana$, $keerthana$Andhra Kraisthava Keerthanalu$keerthana$, $keerthana$Worship$keerthana$, $keerthana$వ్యోమ సింహాసనస్థుండ - ఉర్వి పాదపీఠస్థుండ మామకీన దయా
మయుండ - మమ్ముగావుమో దేవుడ ||వ్యోమ||

1. అంతరిక్ష లోకదీప - యద్భుతాదృశ్య స్వరూపా = యింత నీ మహిమనోప
- నెంతది నా నాల్క చూప ||వ్యోమ||

2. గాలి రెక్కల పైనెక్కి - గాఢాంధకారమునందు = నేలికవై సంచరించు -
నట్టి నిన్ను మ్రొక్కుచుందు ||వ్యోమ||

3. నీతి న్యాయ దీర్ఘశాంతా - నిర్మల దయా నితాంతా = ప్రీతినుంచవే
శ్రీమంతా - పెద్దగా నా కాలమంతా ||వ్యోమ||$keerthana$, $keerthana$Vyoma Simhaasanasthunda - Urvi Paadapeethasthunda Maamakeena Dayaa
Mayunda - Mammugaavumo Devuda ||Vyoma||

1. Anthariksha Lokadeepa - Yadhbhuthaadrushya Swaroopaa = Yintha Nee Mahimanopa
- Nenthadi Naa Naalka Choopa ||Vyoma||

2. Gaali Rekkala Painekki - Gaadhaandhakaaramunandu = Nelikavai Sancharinchu -
Natti Ninnu Mrokkuchundu ||Vyoma||

3. Neethi Nyaaya Deerghashaanthaa - Nirmala Dayaa Nithaanthaa = Preethinunchave
Shreemaanthaa - Peddagaa Naa Kaalamanthaa ||Vyoma||$keerthana$),
    ($keerthana$భూమండలము దాని$keerthana$, $keerthana$Andhra Kraisthava Keerthanalu$keerthana$, $keerthana$Praise$keerthana$, $keerthana$భూమండలము దాని సం - పూర్ణత యును లోకమును = భూమండల
వాసులను - బోల్పార యెహోవావే ||భూ||

1. యెహోవ సముద్రము మీద - భూమి పునాది వేసె = మహాజలముల మీద
- మనదేవుడది స్థిరపర్చె ||భూ||

2. యెహోవ పర్వతమునకు - నెక్కంగ పాత్రు డెవడు = మహాలయంబునందు
- మరి నిల్వ యోగ్యుండు డెవడు ||భూ||

3. అపవిత్ర మనసులేక - కపట ప్రమాణము లేక = సుపవిత్రమౌ చేతులను -
శుద్ధాత్మ గల్గినవాడే ||భూ||$keerthana$, $keerthana$Bhoomandalam Daanni Sam - Poornathayunu Lokamunu = Bhoomandala
Vaasulanu - Bolpaara Yehovaave ||Bhoo||

1. Yehovaa Samudramu Meeda - Bhoomi Punaadi Vese = Mahaajalamula Meeda
- Mana Devudadi Sthiraparche ||Bhoo||

2. Yehovaa Parvathamunaku - Nekkanga Paatru Devadu = Mahaalayamunandu
- Mari Nilva Yogyundu Devadu ||Bhoo||

3. Apavithra Manasuleka - Kapata Pramaanamu Leka = Supavithramou Chethulanu -
Shuddhaathma Galginavaade ||Bhoo||$keerthana$),
    ($keerthana$పరలోకమున నుండి దేవ$keerthana$, $keerthana$Andhra Kraisthava Keerthanalu$keerthana$, $keerthana$Worship$keerthana$, $keerthana$పరలోకమున నుండి దేవ - నీ పదముల కొనరింతు సేవ = దురితంబులకు
నేను - వెరచి యున్నానని - కరుణించి నీ సుతుని - ధర కంపితివి
గాదా = అరయగా నీ ప్రేమ యింతన - దరము గాదో పరమ జనక -
మరణ పర్యంతంబు నిను నే - మరువ జాలను - వరకృపా నిధి ||పరలోక||

1. యేసుక్రీస్తుని దయసేయ - కున్న - మోస మొందెద నెందుకన్న =
దోసంబులకు నేను - దాసుండనై ప్రతి - వాసరంబును నీదు - భాసు
రాజ్ఞలు విడిచి = వేసటలు గల నరకమున బడ - ద్రోసిన నది న్యాయమో
గద - నా సునాధా పేరిమిచేతను - నీ సుతుని నంపించినావు ||పరలోక||

2. ఎన్నరాని మహిమ నుండి - యేసు - నన్ను బాలింప నేటెంచి =
యెన్న శక్యము గాక - యున్న పాపము లన్ని - చిన్నాభిన్నము జేసి =
నన్ను సమ్మతిపరప - నన్ను యగు నా రక్షకుండు - తన్ను తానర్పించి
వెండియు - నున్నతుండై లేచి యిపుడు - సన్నిధానం బొసగె నాకు
||పరలోక||$keerthana$, $keerthana$Paralokamuna Nundi Deva - Nee Padamula Konarinthu Seva = Durithambulaku
Nenu - Verachi Yunnaanani - Karuninchi Nee Suthuni - Dhara Kampithivi
Gaadaa = Arayagaa Nee Prema Yinthana - Dharamu Gaado Parama Janaka -
Marana Paryanthambu Ninu Nene - Maruva Jaalanu - Varakrupaa Nidhi ||Paraloka||

1. Yesukreesthuni Dayaseya - Kunna - Mosa Mondeda Nendukanna =
Dosambulaku Nenu - Daasundani Prathi - Vaasarambunu Needu - Bhaasu
Raajnalu Vidichi = Vesatalu Gala Narakamuna Bada - Drosina Nadi Nyaayamo
Gada - Naa Sunaadhaa Perimichethanu - Nee Suthuni Nampinchinaavu ||Paraloka||

2. Ennaraani Mahima Nundi - Yesu - Nannu Baalimpa Netenchi =
Yenna Shakyamu Gaaka - Yunna Paapamu Lanni - Chinnaabhinnamu Jesi =
Nannu Sammathiparapa - Nannuyagu Naa Rakshakundu - Thannu Thaanarpinchi
Vendiyu - Nunnathundai Lechi Yipudu - Sannidhaanam Bosage Naaku
||Paraloka||$keerthana$),
    ($keerthana$కలుగును గాక$keerthana$, $keerthana$Andhra Kraisthava Keerthanalu$keerthana$, $keerthana$Praise$keerthana$, $keerthana$కలుగును గాక – దేవునికి మహిమ – కలుగును గాక
కలుగు నున్నతమైన – ఘన స్థలములందున
నిలకు సమాధానం – నరుల కాయన దయ ||కలుగును||

1. ప్రభువైన దేవా – పరమరాజా – సర్వపరిపాలా
పరిపూర్ణ శక్తిగల– పరమ జనక నిన్ను
మహిమ స్తుతించుచు – మరి పొగడుచున్నాము ||కలుగును||

2. మహిమపర్చుచు – ఆరాధించు – చున్నాము నిన్ను
మహిమాతిశయమును – మది దలంచియు నీకు
మహిని మా స్తుతి కృత – జ్ఞత నిచ్చు చున్నాము ||కలుగును||

3. ఏక కుమారా – యేసు ప్రభువా – యెహోవా తనయా
లోక పాపము మోయు – ఏక దేవుని గొఱ్రె
పిల్ల మమ్మును కనిన – రించుము చల్లగ ||కలుగును||$keerthana$, $keerthana$Kalugunu gaaka – Devuniki mahima – kalugunu gaaka
Kalugu nunnatamaina – ghana sthalamulanduna
Nilaku samaadhaanam – narula kaayana daya ||Kalugunu||

1. Prabhuvaina Devaa – Paramaraajaa – Sarvaparipaalaa
Paripoorna shaktigala – Parama janaka ninnu
Mahima stutinchuchu – mari pogaduchunnaamu ||Kalugunu||

2. Mahimaparchuchu – aaraadhinchu – chunnaamu ninnu
Mahimaatisayamu – madi dalanchiyu neeku
Mahini maa stuti krita – jnyata nichchuchunnaamu ||Kalugunu||

3. Eka Kumaaraa – Yesu Prabhuvaa – Yehovaa tanayaa
Loka paapamu moyu – Eka Devuni gorre
Pilla mammunu kanin – rinchumu challaga ||Kalugunu||$keerthana$),
    ($keerthana$పాహిలోక ప్రభో$keerthana$, $keerthana$Andhra Kraisthava Keerthanalu$keerthana$, $keerthana$Worship$keerthana$, $keerthana$పాహిలోక ప్రభో - పాహి లోక ప్రభో
పాహి యని వేడు మాం - పాహిలోక ప్రభో

1. నిన్ను స్తుతియించుచు - నీవు ప్రభుండవని
చెన్నుమీరంగ నమ్మియున్నాము సత్ప్రభో

2. నిత్య మా తండ్రి భూలోకంబంతయు నిన్ను
భక్తితో నారాధించుచున్నది మా ప్రభో

3. దేవ లోకాధిపతులు - దూతల సమూహము
దేవా యని కొల్చుచున్నారు నిన్ను ప్రభో

4. పరిశుద్ధ పరిశుద్ధ - పరిశుద్ధ ప్రభువా
పరలోక సేనాధిపతి వైన మా ప్రభో$keerthana$, $keerthana$Paahi Loka Prabho - Paahi Loka Prabho
Paahi yani vedu maam - Paahi Loka Prabho

1. Ninnu stutiyinchuchu - neevu prabhundavani
Chennumeeranga nammi yunnaamu satprabho

2. Nitya maa tandri bhoolokambantayu ninnu
Bhaktito naaraadhinchuchunnadi maa prabho

3. Deva lokaadhipatulu - dootala samoohamu
Devaa yani kolchuchunnaaru ninnu prabho

4. Parishuddha parishuddha - parishuddha prabhuvaa
Paraloka senaadhipati vaina maa prabho$keerthana$),
    ($keerthana$మా యేసు క్రీస్తు నీవే$keerthana$, $keerthana$Andhra Kraisthava Keerthanalu$keerthana$, $keerthana$Worship$keerthana$, $keerthana$మా యేసు క్రీస్తు నీవే - మహిమగల రాజవు
నీవు నీవే తండ్రికి - నిత్యకుమారుడవు - ఓ క్రీస్తూ

1. భూనరులన్ రక్షింపం - బూనుకొనినప్పుడు
దీన కన్యాగర్భముం దిరస్మరింపలేదుగా - ఓ క్రీస్తూ

2. విజయము మరణపు - వేదనపై నొందంగా
విశ్వాసులందరికిన్ విప్పితివి మోక్షమున్ - ఓ క్రీస్తూ

3. నీవు తండ్రిదైనట్టి - నిత్య మహిమయందు
దేవుని కుడివైపు దిరముగా గూర్చున్నావు - ఓ క్రీస్తూ$keerthana$, $keerthana$Maa Yesu Kreesthu neeve - mahimagala raajavu
Neevu neeve tandriki - nitya kumaarudavu - O Kreestoo

1. Bhoonarulan rakshimpam - boonukoninappudu
Deena kanyaagarbhamun dirasmarimpaledugaa - O Kreestoo

2. Vijayamu maranapu - vedanapai nondangaa
Vishvaasulandarikin vippitivi mokshamun - O Kreestoo

3. Neevu tandridainatti - nitya mahimayandu
Devuni kudivaipu diramugaa goorchunnaavu - O Kreestoo$keerthana$),
    ($keerthana$దహన బలి నీకు$keerthana$, $keerthana$Andhra Kraisthava Keerthanalu$keerthana$, $keerthana$Worship$keerthana$, $keerthana$దహన బలి నీకు ననిష్టము - మరియు
దైవ బలులు విరిగిన యాత్మయే
యెహోవ దేవ విరిగి నలిగిన యట్టి హృదయం
బలక్ష్యంబు సేయవు ||దహన||

1. నీ కటాక్షముతో నీయోనున కిపుడే నెనరుతోడను మేలు చేయుమి
ప్రాకటంబుగను యెరూషలేమునకు ప్రాకారములను గట్టించుమి ||దహన||

2. అంతట నీతియుక్తంబు లౌ బలుల యాగముల సర్వాంగ హోమముల్
ఎంతో యిష్టంబౌ బలిపీఠము మంద నెన్నో కోడెల జనులర్పించుతురు ||దహన||$keerthana$, $keerthana$Dahana bali neeku nanishtamu - mariyu
Daiva balulu virigina aatmaye
Yehovaa Deva virigi naligina yatti hrudayam
Balakshyambu seyavu ||Dahana||

1. Nee kataakshamuto neeyonuna kipude nenarutodanu melu cheyumi
Praakatambuganu Yerushalemunaku praakaaramulanu gattinchumi ||Dahana||

2. Antata neetiyuktambu lau balula yaagamula sarvaanga homamul
Ento ishtambau balipeethamu manda nenno kodela janularpinchuturu ||Dahana||$keerthana$),
    ($keerthana$యెహోవా గద్దె ముందట$keerthana$, $keerthana$Andhra Kraisthava Keerthanalu$keerthana$, $keerthana$Praise$keerthana$, $keerthana$1. యెహోవా గద్దె ముందట
జనంబులార మొక్కుండి
యెహోవా దేవుండే సుమి
సృజింపం జంపం గర్తయే.

2. స్వశక్తిచేత నాయనే
మనలన్ సృజించె మట్టిచే
భ్రమించు గొఱ్ఱె రీతిగా
దప్పంగ మళ్ళి చేర్చెను.

3. సుకీర్తి పాడి గుంపులై
ప్రసిద్ధిచేతు మాయనన్
జగత్తు వేయి నోళ్ళతో
స్తుతించు దివ్యమౌ ధ్వనిన్.$keerthana$, $keerthana$1. Yehovaa gadde mundata
Janambulaara mokkundi
Yehovaa Devunde sumi
Srujinpam jampam gartaye.

2. Swa-shakticheta naayane
Manalan srujinche mattiche
Bhraminchu gorre reetigaa
Dappanga malli cherchenu.

3. Sukeerti paadi gumpulai
Prasiddhi chetu maayanan
Jagattu veyi nollato
Stutinchu divyamau dhwanin.$keerthana$),
    ($keerthana$సర్వేశా! రమ్ము నీ$keerthana$, $keerthana$Andhra Kraisthava Keerthanalu$keerthana$, $keerthana$Worship$keerthana$, $keerthana$1. సర్వేశా! రమ్ము నీ, సన్నిధి కాంతి నొ, సంగు మాకు, సత్య సనాతన, సర్వాధికారుండా, సదా మమ్మేలుము, సర్వోన్నతా!

2. నిత్యంపు వాక్యమా!, నిరత బిడ్డము, నిమ్ము మాకు, నీ నిజ భక్తులన్, నీ వాక్య ప్రియులన్, నింపు నీ యాత్మతో, నింపు మోర.

3. రమ్ము మహాత్మ! మా, కిమ్ము నీ యాత్మను, రమ్ము వేగ, రక్తితో నిప్పుడు, రమ్ము మా మధ్యకు, రక్షించు మమ్మును, రంజిల్లంగన్.$keerthana$, $keerthana$1. Sarveshaa! Rammu nee, Sannidhi kaanti no, Sangu maaku, Satya sanaatana, Sarvaadhikaarundaa, Sadaa mammelumu, Sarvonnataa!

2. Nityampu vaakyamaa!, Nirata biddamu, Nimmu maaku, Nee nija bhaktulan, Nee vaakya priyulan, Nimpu nee aatmato, Nimpu mora.

3. Rammu mahaatma! Maa, Kimmu nee aatmanu, Rammu vega, Raktito nippudu, Rammu maa madhyaku, Rakshinchu mammunu, Ranjillangan.$keerthana$),
    ($keerthana$సర్వాద్భుతంబులక$keerthana$, $keerthana$Andhra Kraisthava Keerthanalu$keerthana$, $keerthana$Praise$keerthana$, $keerthana$1. సర్వాద్భుతంబులక, సర్వత్రం జేయుకర్తన్, సర్వాత్మ లింతటక, శ్లాఘింపం జేరరండి!, మా రాకపోకలన్, మమ్ వీడకుండను, మా రక్షకుండిట్లే, మమ్మాదరించును.

2. మహా దయాళుండే, మా జీవకాలమంత, సహాయమూరటక, సంతోషమిచ్చుగాక!, మహత్తు ప్రేమను, మాయందు నుంచును, ఇహంబునన్ మమ్ము, ఎన్నండుం ట్రోచును.

3. ప్రపంచపాలకా!, ప్రసిద్ధుండైన తండ్రీ!, సుపుత్ర దేవుడా!, సుజీవమిచ్చు నాత్మ!, సంపూర్ణ దేవా!, ప్రభ్యాతికల్గగా, అపారసన్నుతి, నర్చింతు సర్వదా.$keerthana$, $keerthana$1. Sarvaadbhutambulaku, Sarvatram jeyukartan, Sarvaatma lintataku, Shlaagimpam jerarandi!, Maa raakapokalan, Mam veedakundanu, Maa rakshakunditle, Mammaadarinchunu.

2. Maha dayaalunde, Maa jeevakaalamanta, Sahaayamoorataka, Santoshamichchugaaka!, Mahattu premanu, Maayandu nunchunu, Ihambunan mammu, Ennandum trochunu.

3. Prapancha paalakaa!, Prasiddhundaina tandree!, Suputra devudaa!, Sujeevamichchu naatma!, Sampoorna devaa!, Prabhyaatikalgagaa, Apara sannuti, Narchintu sarvadaa.$keerthana$),
    ($keerthana$మాకర్త గట్టి దుర్గము$keerthana$, $keerthana$Andhra Kraisthava Keerthanalu$keerthana$, $keerthana$Worship$keerthana$, $keerthana$1. మాకర్త గట్టి దుర్గము, నే నమ్ము ఆయుధంబు, సంప్రాప్తమైన కష్టము, లన్నిటిని నణంచు, ఆ పాత శత్రు, వెంతో క్రూరుండు, తదాయుధము, లుపాయ శక్తులు, అతం డసమానుండు.

2. మేమో నశించిపోదుము, మా శక్తి నిష్ఫలంబు, మాకై ప్రభుని శూరుండు, యుద్ధంబు చేసిపెట్టు, అతం డెవ్వండు?, యేసు క్రీస్తు, మా రక్షకుండు, మరొక్క డెవ్వడు?, అతండే గెల్పుపొందు.

3. ప్రపంచ మంతటన్ గ్రమ్ము, పిశాచు లేమి చేయు?, మమ్మెల్ల మింగనున్నను, మాకేల భీతివేయు?, ఈ లోకాధిపుం, దుగ్రుండైనను, దానేమి చేయు?, దీర్ఘుండె నతండు, నశించు మాటలతోనే.$keerthana$, $keerthana$1. Maakarta gatti durgamu, Ne nammu aayudhambu, Sampraaptamaina kashtamu, Lannitini nananchu, Aa paata shatru, Vento kroorundu, Tadaayudhamu, Lupaaya shaktulu, Atam dasamaanundu.

2. Memo nashinchipodumu, Maa shakti nishphalambu, Maakai prabhuni shoorundu, Yuddhambu chesipettu, Atam devvandu?, Yesu Kreestu, Maa rakshakundu, Marokka devvadu?, Atande gelpupondu.

3. Prapancha mantatan grammu, Pishaachu lemi cheyu?, Mammella minganunnanu, Maakela bheetiveyu?, Ee lokaadhipum, Dugrundainanu, Daanemi cheyu?, Deerghunde natandu, Nashinchu maatalatone.$keerthana$)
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
