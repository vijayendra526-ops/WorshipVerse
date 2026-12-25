-- WorshipVerse bulk seed: 20 traditional Telugu keerthanalu (2026-12-25)
-- Source: UECF Andhra Kraisthava Keerthanalu (English-script edition, Rev. Dr. Samuel Thiparala),
-- Telugu script + Roman transliteration prepared from those pages. NOT christianlyricz.com.
-- Idempotent: inserts only titles not already present for language 'te'. Safe to re-run.
-- Do not run without review. Copyright: traditional hymns; seek UECF/BSI permission before commercial use.

with seed (title, artist, category, lyrics, lyrics_transliteration) as (
  values
    ($keerthana$జాతీయ గీతం$keerthana$, $keerthana$Andhra Kraisthava Keerthanalu$keerthana$, $keerthana$Worship$keerthana$, $keerthana$జనగణ మన అధినాయక జయహే
భారత భాగ్య విధాతా
పంజాబ సింధు గుజరాత మరాఠా
ద్రావిడ ఉత్కల వంగా
వింధ్య హిమాచల యమునా గంగా
ఉచ్ఛల జలధిత రంగా
తవ శుభ నామే జాగే
తవ శుభ ఆశిష మాగే
గాహే తవ జయ గాథా
జనగణ మంగళ దాయక జయహే
భారత భాగ్య విధాతా
జయహే జయహే జయహే
జయ జయ జయ జయహే$keerthana$, $keerthana$Janagana mana adhinaayaka jayahae
Bhaaratha bhaaghya vidhaathaa
Panjaaba sindhu gujaraatha maraataa
Dhraavida uthkala vangaa
Vindhya himaachala yamunaa gangaa
Uchchala jaladhitha rangaa
Thava subha naamae jaagae
Thava subha aasisha maagae
Gaahae thava jaya gaadhaa
Janagana mangala dhaayaka jayahae
Bhaaratha bhaaghya vidhaathaa
Jayahae jayahae jayahae
Jaya jaya jaya jayahae$keerthana$),
    ($keerthana$ఆశీర్వాదము మరియు ఆరాధన ముగింపు$keerthana$, $keerthana$Molathaati Vidhyanandham$keerthana$, $keerthana$Worship$keerthana$, $keerthana$ప్రభువా మమ్మును దీవించి – పంపుము నీ కృప నందించి
అభినందనముల జేకొనుమా – విభవము మహిమోన్నతి కీర్తి యుగయుగములకు నీకగుథన్
ప్రభువా మమ్మును

పాగతుర ప్రేమించెడు శక్తిన్ – తగ పొరుగును చూచెడి రక్తిన్
మిగులన్ దయ చేయుము దైవా – జగదేక కుమారా కీర్తి – యుగయుగములకు నీకగుథన్
ప్రభువా మమ్మును

గుడిలో వినిన నీ వాక్యము మా గుండెల పదిలము చేయగను
గుడి బయటను ఆచారములో – నడువగ తోడ్పడుమో కీర్తి యుగయుగములకు నీకగుథన్
ప్రభువా మమ్మును

క్రైస్తవ మైత్రిని సంఘములో – విస్తరణము చేయగ నిమ్ము
నేస్తవ భావము లోకములో – నెరపగ దయ గనుమో కీర్తి యుగయుగములకున్ నీకగుథన్
ప్రభువా మమ్మును$keerthana$, $keerthana$Prabhuvaa mammunu dhiivinchi – pampumu nii krupa nandhinchi
Abhinandhanamula jaekonumaa – vibhavamu mahimonnathi kiirthi yuga yugamulaku nii kaguthan
Prabhuvaa mammunu

Paagathura praeminchedu sakthin – thaga porugunu chuuchedi rakthin
Migulan dhaya chaeyumu dhaivaa – jaga dhaeka kumaaraa kiirthi – yuga yugamulaku nii kaguthan
Prabhuvaa mammunu

Gudiloa vinina nii vaakhyamu maa gundela padhilamu chaeyaganu
Gudi bayatanu aachaaramuloa – naduvaga thoadpadumoa kiirthi yuga yugamulaku nii kaguthan
Prabhuvaa mammunu

Kraisthava maithrini sanghamuloa – vistharanamu chaeyaga nimmu
Naesthava bhaavamu loakamuloa – nerapaga dhaya ganumoa kiirthi yuga yugamulakun nii kaguthan
Prabhuvaa mammunu$keerthana$),
    ($keerthana$త్రియేక దేవుని మహిమ$keerthana$, $keerthana$Yeshayaa Veera Martin$keerthana$, $keerthana$Praise$keerthana$, $keerthana$మహిమ నొప్పు జనక నీకు – మహిత సుతునకు
మహిమ కలుగు శుద్ధాత్మకును – మహా యుగములు
మహిమ నొప్పు

1. లోక సృష్టి మునుపు నిన్ను – నాక సేనలు
ప్రాకటంబుగా నుతించె ప్రజ్ఞ మీరగా
మహిమ నొప్పు

2. సకల సృష్టి వలన దేవా – సకల యుగముల
సకల మహిమ కలుగు నీకు – సకల కాలము
మహిమ నొప్పు$keerthana$, $keerthana$Mahima noppu janaka niiku – mahitha suthunaku
Mahima kalugu sudhdhaathmakunu – mahaa yugamulu
Mahima noppu

1. Loaka srushti munupu ninnu – naaka saenalu
Praakatambugaa nuthinche prajna miiragaa
Mahima noppu

2. Sakala srushti valana dhaevaa – sakala yugamula
Sakala mahima kalugu niiku – sakala kaalamu
Mahima noppu$keerthana$),
    ($keerthana$దేవుని ఆశీర్వాదములు$keerthana$, $keerthana$Pulipaaka Jagannadham$keerthana$, $keerthana$Worship$keerthana$, $keerthana$కలుగు గాక – దేవా – కలుగు గాక – కలుగు గాక మా – కులలో నిప్పుడు –
విలువ లేని దయ – గల నీ దీవెన
కలుగు గాక – దేవా – కలుగు గాక

1. తనయుని కరుణయు – తండ్రి దేవు దయ – తనరు నాత్మ కృప తప్పక మాకు
కలుగు గాక – దేవా – కలుగు గాక

2. మనమున భక్తులు – మరువక ఐక్యము – ఘనముగ బెంపగ – ఘన సహాయము
కలుగు గాక – దేవా – కలుగు గాక

3. ఏటి ఐక్యమును – యేసునితో మరి – గట్టిగ పెంచిన – ఘన సౌఖ్యంబు
కలుగు గాక – దేవా – కలుగు గాక$keerthana$, $keerthana$Kalugu gaaka – dhaevaa – kalugu gaaka – kalugu gaaka maa – kulaloa nippudu –
Viluva laeni dhaya – gala nii dhiivena
Kalugu gaaka – dhaevaa – kalugu gaaka

1. Thanayuni karunayu – thandri dhaevu dhaya – thanaru naathma krupa thappaka maaku
Kalugu gaaka – dhaevaa – kalugu gaaka

2. Manamuna bhakthulu – maruvaka aikhyamu – ghanamuga bempaga – ghana sahaayamu
Kalugu gaaka – dhaevaa – kalugu gaaka

3. Eitti aikhyamunu – yaesunithoa mari – gattiga penchina – ghana sowkhyambu
Kalugu gaaka – dhaevaa – kalugu gaaka$keerthana$),
    ($keerthana$ముగింపు గీతం$keerthana$, $keerthana$Pulipaaka Jagannadham$keerthana$, $keerthana$Worship$keerthana$, $keerthana$పంపుము దేవా దీవెనలతో – పంపుము దేవా
పంపుము దయ చేత పతిత పావన నామా
పెంపుగ నీ సేవ – ప్రియమొప్ప నొనరింప
పంపుము దేవా

1. మా సేవ నందిన – మా వెల్తులన్నియు
యేసుని కొరకు నీ – వేసగ క్షమియించు
పంపుము దేవా

2. వినిన సత్యంబును విమలాత్మ మది నిల్పి
దినదినము ఫలములు దివ్యముగ ఫలియింప
పంపుము దేవా

3. ఆసక్తితో నిన్ననిశము సేవింప
భాసురంబగు నాత్మ – వాసి కెక్కగ నిచ్చి
పంపుము దేవా$keerthana$, $keerthana$Pampumu dhaevaa dhiivenalathoa – pampumu dhaevaa
Pampumu dhaya chaetha pathitha paavana naamaa
Pempuga nii saeva – priyamoppa nonarimpa
Pampumu dhaevaa

1. Maa saeva nundina – maa velthulanniyu
Yaesuni koraku nii – vesaga kshamiyinchchu
Pampumu dhaevaa

2. Vinina sathyambunu vimalaathma madhi nilpi
Dhina dhinamu phalamulu dhivyamuga phaliyimpa
Pampumu dhaevaa

3. Aasakthithoa ninnanisamu saevimpa
Bhaasurambagu naathma – vaasi kekkaga nichchi
Pampumu dhaevaa$keerthana$),
    ($keerthana$ముగింపు స్తుతి$keerthana$, $keerthana$Molathati Vidhyaandham$keerthana$, $keerthana$Praise$keerthana$, $keerthana$మా దేవునకు స్తోత్రములు – మహిమయు జ్ఞానం నా మీదన్
మాదు కృతజ్ఞత గల స్తుతియు – మరి ఘనతా శక్తియు బలమున్ యుగయుగములకును కలుగును గాక
ఆమేన్$keerthana$, $keerthana$Maa dhaevunaku sthoathramulu – mahimayu jnaanam naa miidhan
Maadhu kruthajnatha gala sthuthiyu – mari ghanathaa sakthiyu balamun yuga yugamulakunu kalugunu gaaka
Aamen$keerthana$),
    ($keerthana$ఆశీర్వాదముతో మమ్ము పంపుము ప్రభువా$keerthana$, $keerthana$John Faaset$keerthana$, $keerthana$Worship$keerthana$, $keerthana$1. కర్తా మమ్మును దీవించి క్షేమ మిచ్చి పంపుము
జీవాహార వార్త నిచ్చి మమ్మును పోషించుము

2. ఏహ నిన్ను వేడుకొని బహుగా స్తుతింతుము
పరమందు చేరి యింక స్తోత్రము చెల్లింతుము

మేలన్నీ యిచ్చు దేవునిన్ స్తుతించు సర్వ సృష్టియున్
స్తుతించు మోక్ష సైన్యముల్ పితృ పుత్ర శుద్ధాత్మలన్
ఆమేన్$keerthana$, $keerthana$1. Karthaa mammunu dhiivinchi kshema michchi pampumu
Jiivaahaara vaartha nichchi mammunu poashinchumu

2. Eiha ninnu vaedukoni bahugaa sthuthinthumu
Paramandhu chaeri yinka sthoathramu chellinthumu

Maellanni yichchu dhaevunin sthuthinchu sarva srushtiyun
Sthuthinchu moaksha sainyamul pithru puthra sudhdhaathmalan
Aamen$keerthana$),
    ($keerthana$డాక్సాలజీ$keerthana$, $keerthana$Andhra Kraisthava Keerthanalu$keerthana$, $keerthana$Praise$keerthana$, $keerthana$పిత్ర పుత్ర శుద్ధాత్మలై – మేలన్నీ యిచ్చు దేవుని
స్తుతించు సర్వలోకమా – స్తుతించు దివ్య సైన్యమా$keerthana$, $keerthana$Pithra puthra sudhdhaathmalai – maellanni yichchu dhaevuni
Sthuthinchu sarvaloakamaa – sthuthinchu dhivya sainyamaa$keerthana$),
    ($keerthana$స్తోత్రము$keerthana$, $keerthana$Andhra Kraisthava Keerthanalu$keerthana$, $keerthana$Praise$keerthana$, $keerthana$పితా, సుతా, వరాత్మకా! – త్రియేక దేవ నామకా!
నిరంతరంబు స్తోత్రము – ఘనంబు నీకే స్తోత్రము$keerthana$, $keerthana$Pithaa, suthaa, varaathmakaa! – thriyaeka dheava naamakaa!
Nirantharambu sthoathramu – ghanambu niikae sthoathramu$keerthana$),
    ($keerthana$ఆశీర్వాదము$keerthana$, $keerthana$Y. Vandhanam Wilson$keerthana$, $keerthana$Worship$keerthana$, $keerthana$యెహోవా నిన్ను ఆశీర్వదించి కాపాడుగాక
యెహోవా తన సన్నిధి ప్రకాశింపజేసి – నిన్ను కరుణించును గాక
యెహోవా – నీ మీద తన సన్నిధి కాంతి నుదయింపజేసి – నీకు సమాధానము కలుగజేయును గాక
ఆమేన్ ….. ఆమేన్….. ఆమేన్….. ఆమేన్…$keerthana$, $keerthana$Yohoavaa ninnu aasiirvadhinchi kaapaadugaaka
Yohoavaa thana sannidhi prakaasimpa jaesi – ninnu karuninchunu gaaka
Yohoavaa – nii miidha thana sannidhi kaanthi nudhayimpa jaesi – niiku samaadhaanamu kaluga jaeyunu gaaka
Aamen ….. Aamen….. Aamen….. Aamen…$keerthana$),
    ($keerthana$సర్వశక్తుడైన ప్రభువును స్తుతించుడి$keerthana$, $keerthana$J. Niyaandr$keerthana$, $keerthana$Praise$keerthana$, $keerthana$1. ప్రియమైనట్టి నా యాత్మ – స్తోత్రంబు చెల్లింపు
మహిమ సతులు గల నా రాణి మన్నింపు కూడదిట
వీణల గానమున – సన్నుతు లొసంగ రండి

2. సర్వము వింతగ పాలన చేయుచు – నిన్ను
గరుడ విహగ పక్షములందిడి నిన్ను నొరయగా
నడిపి సుఖముగా గాచిన ప్రభు నుతింపు

3. అంతో చమత్కృతిగా నా యాత్మ నిన్ సృజించి
క్షేమ మారోగ్య నెసగగా నడిపించి కష్టములో
బోధివి రెక్కలతో బ్రోచిన ప్రభు నుతింపు

4. అందరు గాంచెడు బాగు నీ స్థితి దీవించి
ఆకాశమందునుండి కృపన్ కురిపించి ప్రేమతో చూచు
నతండెవ్వడో శక్తు నా ప్రభు నుతింపు

5. సకలాంతఃకరణంబుల తోడ నుతింపు ఆయన నామ
ప్రసిద్ధి నిత్యంబు కీర్తింపు వెలుగులో నా బ్రహ్మం
సంతతితో ప్రభు నుతింపుమి – ఆమేన్$keerthana$, $keerthana$1. Priyamainatti naa yaathma – sthoathrambu chellimpu
Mahima sathulu gala naa raani mannimpu kuududhita
Viinla gaanamuna – sannuthu losanga randi

2. Sarvamu vinthaga paalana chaeyuchu – ninnu
Garuda vihaga pakshamu landhidi ninnu norayagaa
Nadipi sukhamugaa gaachina prabhu nuthimpu

3. Anthoa chamathkruthigaa naa yaathma nin srujinchi
Kshaema maaroaghya nesagagaa nadipinchi kashtamuloa
Bodhivi rekkalathoa broachina prabhu nuthimpu

4. Andharu gaanchedu baagu nii sthithi dhiivinchi
Aakaasa mandhunundi krupan kuripinchi praemathoa chuuchu
Nathandevvadoa sakthu naa prabhu nuthimpu

5. Sakalaanthakaranambula thoadha nuthimpu aayana naama
Prasidhdhi nithyambu kiirthimpu veluguloa naa brahmam
Santhathithoa prabhu nuthimpumi – aamen$keerthana$),
    ($keerthana$క్రీస్తు సిలువయే నా మహిమ$keerthana$, $keerthana$Andhra Kraisthava Keerthanalu$keerthana$, $keerthana$Worship$keerthana$, $keerthana$1. క్రీస్తు సిల్వ నౌ గొప్ప యౌన్ – నే నుతించుచు
సచ్చరిత్రు కాంతి యొప్ప – దాని జుట్టి యుండును

2. నౌ న విచార మైన – భీతి యైన కల్గినన్
సిల్వ రూప మెందునైన – సంతసింప చేయునన్

3. మోక్ష సూర్య దైవ కాంతి – నాదు త్రోవ బుట్టగా
సిల్వ నుండి కల్గు శాంతి – దాని నింపు చేయగా

4. లాభ లోభ మోహం బాగు – శుద్ధి యౌను సిల్వచే
సంతసాంబు శాంతి జాగు – లేక కల్గు నప్పుడే$keerthana$, $keerthana$1. Kriisthu silva nau goppa youn – nae nuthinchuchu
Sachcharithru kaanthi yoppa – dhaani jutti yundunu

2. Nau na vichaara maina – bhiithi yaina kalginan
Silva ruupa mendhunaina – santhasimpa chaeyunan

3. Moaksha suurya dhaiva kaanthi – naadhu throava buttagaa
Silva nundi kalgu saanthi – dhaani nimpu chayagaa

4. Laabha loabha moagam baagu – sudhdhi younu silvachae
Santhasaambu saanthi jaagu – laeka kalgu nappudae$keerthana$),
    ($keerthana$రమ్ము పరిశుద్ధాత్మా దేవా ప్రభువా$keerthana$, $keerthana$Andhra Kraisthava Keerthanalu$keerthana$, $keerthana$Worship$keerthana$, $keerthana$1. దేవుండ నైన యాత్మా! రా – నీ వారి నీ ప్రీతిగా
నీ సత్ కృపా వరంబు నీ – నీ ప్రేమ గ్రుమ్మరింపుమా

2. సమస్త భూ జనంబుల – సద్దేవు విశ్వసింపను
నీ దివ్య వాక్య కాంతిలో నిత్యంబు వారి పిల్తువు

3. దేవా విశుద్ధ తేజమా జీవంపు వాక్య మిమ్మయా
మా తండ్రి యంచు పిల్వను మా దేవు దెల్పి నేర్పుము

4. దుర్బోధ చేయు వారిని దూరంబు నందు నుంచుమీ
మా యేసు క్రీస్తు తోడే వోదార్చు బోధకుండిలన్

5. ఓ దివ్య ప్రేమ యాబారతా మోదంబు తోడ మమ్ముల
నీ దైవ సేవ చేయనీ నాధుండా! హింస లోర్వనీ

6. జీవించియున్న చచ్చినన్ – జీవాక్త ముక్తి పొందగన్
మా కిమ్ము నీ బలంబును – నమ్మియ గట్టి బర్చుము ఆమేన్$keerthana$, $keerthana$1. Dhaevunda naina yaathmaa! raa – nii vaari nii priithigaa
Nee sath krupaa varambu nii – nii praema grummarimpumaa

2. Samastha bhuu janambula – sadhdhaevu visvasimpanu
Nii dhivya vaakya kaanthiloa nithyambu vaari pilthuvu

3. Dhavaa visudhdha thaejamaa jiivampu vaakya mimmayaa
Maa thandri yanchu pilvanu maa dhavu dhelpi naerpumu

4. Dhurbhoadha chayu vaarini dhuurabu nandhu nunchumii
Maa yaesu kriisthu thoadhae voadhaarchu boadhakundilan

5. O dhivya praema yaabaarataa moadhambu thoadha mammula
Nii dhaiva saeva chaeyanii naadhundaa! himsa loarvanii

6. Jiivichyunna chachchinan – jiivaaktha mukthi pondhagan
Maa kimmu nii balambunu – nammia gatti barchumu aamaen$keerthana$),
    ($keerthana$నా ఆత్మా సంతోషముతో అలంకరించుకొనుము$keerthana$, $keerthana$Andhra Kraisthava Keerthanalu$keerthana$, $keerthana$Worship$keerthana$, $keerthana$1. ఆత్మ శృంగారించుకొనుము – పాప గుహ వీడి సొమ్ము
వెల్గులోని కినారమ్ము తేజరిల్లు మీ దినం
రక్షణాధికార విందు నీవు చేయ బోవు ముందు
భూ దినంబు లేలు రాదు నిన్ను జేర వచ్చు నేడు

2. పెండ్లి కూతురట్లు భర్త నట్లు ప్రేమ జూప అర్థ
నాయ ఎంతో జాలి గుండె తోడ దెల్పు తట్టుచుండె
నా ప్రియుండా! వేగ రమ్ము – ముద్దు పెట్ట నిమ్ము నన్ను
అందు హృదయంబు తోడ యేసు నాదు నాహ్వానించు

3. శ్రేష్ఠ వస్తువుల క్రయంబు చేయ గొంద్రు బల్ధనంబు
సర్వ శ్రేష్ఠమౌ వరంబు లిచ్చు చుంటి యుచితంబు
కాక యున్న నీ శరీర రథముల్ కొనంగ నీరా
రాసులైన గనులైన చాలునా మరి ఏవి యైనా$keerthana$, $keerthana$1. Aathma srungaakarinchukonumu – paapa guha viidi sommu
Velguloani kinaarammu thaejarillu mii dhinam
Rakshanaadhikaara vindhu niivu chaeya boavu mundhu
Bhuu dhinambu laelu raadhu ninnu jaera vachchu naedu

2. Pendli kuuthuretlu bhartha natlu praema juupa artha
Naaya enthoa jaali gunde thoadha dhelpu thattuchunde
Naa priyundaa! vaega rammu – mudhdhu petta nimmu nannu
Andhu hrudhayambu thoadha yaesu naadhu naahvaaninchu

3. Sraeshta vasthuvula krayambu chaeya gondru baldhanambu
Sarva sraeshtamou varambu lichchu chunti yuchithambu
Kaaka yunna nii sariira rathamul konanga niiraa
Raasulaina ganulaina chaalunaa mari yaevi yainaa$keerthana$),
    ($keerthana$దేవుడు ప్రేమ$keerthana$, $keerthana$A. Rissee$keerthana$, $keerthana$Worship$keerthana$, $keerthana$1. దేవుండు ప్రేమ – రక్షించె నన్ను = దేవుండు ప్రేమ – ప్రేమించె నన్
రెట్టించి పాడుదున్ దేవుండు ప్రేమ = ప్రేమించె నన్ను అతండును

2. నన్నెందే జావు – సైతాను భీతి = నన్నెందే జావు – నా జీతము

3. నాకై సు యేసు – నా యప్పు తీర్ప = నాకై సు యేసు – చావొందెను

4. నన్ పిలిచినాడు – వాక్యంబు చేత = నన్ పిలిచినాడు శుద్ధాత్మచే

5. ఈ ప్రీతి వాక్కు – నా యాత్మ భుక్తి = ఈ ప్రీతి వాక్కు – నా పానమున్

6. ఓ దివ్య ప్రేమ! నా ముక్తి దారా! = ఓ దివ్య ప్రేమ – ఓదార్పునన్

7. నిన్నే స్తుతింతు – నో నిత్య ప్రేమ! = నిన్నే స్తుతింతు నెల్లప్పుడున్$keerthana$, $keerthana$1. Dhaevundu praema – rakshinche nannu = Dhaevundu praema – praeminche nan
Rettinchi paadudhun dhaevundu praema = Praeminche nannu athandunu

2. Nannendhae jaavu – saithaanu bhiithi = Nannendhae jaavu – naa jiithamu

3. Naakai su yaesu – naa yappu thiirpa = Naakai su yaesu – chaavondhenu

4. Nan pilichinaadu – vaakhyambu chaetha = Nan pilichinaadu sudhdhaathmachae

5. Eii priithi vaakku – naayaathma bhukthi = Eii priithi vaakku – naa paanamun

6. Oa dhivya praema! Naa mukthi dhaaraa! = Oa dhivya praema – oadhaarpunan

7. Ninnae sthuthinthu – noa nithya praema! = Ninnae sthuthinthu nellappudun$keerthana$),
    ($keerthana$అందుదా రావా$keerthana$, $keerthana$Andhra Kraisthava Keerthanalu$keerthana$, $keerthana$Worship$keerthana$, $keerthana$అందుదా రావా అరమర యేల అడుగో యేసయ్యా! అయ్యో అడుగో యేసయ్యా..
అందుదా రావా

1. నీతి సూర్యుడు నిర్మల జ్యోతి – నిను వెలుగింపను అరుదెంచె
ఖ్యాతిగ సిలువలో కరములు చాచి – కన్నీరొలుకుచు నిను పిలిచె
అందుదా రావా

2. మరణపు శక్తిని మార్కొని యేసు – మరణము నుండి జయ మొందే
పరమందలి తండ్రియు దూతలు గని – కరములెత్తి జయధ్వను లిడిరే
అందుదా రావా

3. ధైర్యము చెడెను సృష్టికిని ఆ – దైవ మరణమును తిలకించా
ధైర్యము చెడెను – అధికారులకును దాతను చేరను కఠినంబా
అందుదా రావా

4. లోకపు జ్ఞానము వ్యర్థమని – యిక శోక మొందెడి దినములని
జాగిన యేల యేసుని జేరి జయమని పాడుము అభయమని
అందుదా రావా

5. హల్లెలూయా పాటలు పాడుదము – ఆనందముతో ప్రభు చాటుదము
అల రాకడకై తల లెత్తుదము – ఆ ప్రభు రాగా వెళ్లుదము
అందుదా రావా$keerthana$, $keerthana$Andhudaa raavaa aramara yaela adugoa yaesayyaa! Ayyoa adugoa yaesayyaa..
Andhudaa raavaa

1. Niithi suuryudu nirmala jyoathi – ninu velugimpanu arudenche
Khyaathiga siluvalo karamulu chaachi – kannirolukuchu ninu piliche
Andhudaa raavaa

2. Maranapu sakthini maarkoni yaesu – maranamu nundi jaya mondhae
Paramandhali thandriyu dhuuthalu gani – karamu leththi jaya dhvanu lidire
Andhudaa raavaa

3. Dhairyamu chedenu srushtikini aa – dhaiva maranamunu thilakinchaa
Dhairyamu chedenu – adhikaarulakunu dhaathanu chaeranu katinambaa
Andhudaa raavaa

4. Loakapu jnaanamu vyardhamani – yika soaka mondhedi dhinamulani
Jaagina yaela yaesuni jaeri jayamani paadumu abhayamani
Andhudaa raavaa

5. Halleluuya paatalu paadudhamu – aanandhamuthoa prabhu chaatudhamu
Ala raakadakai thala leththudhamu – aa prabhu raagaa velludhamu
Andhudaa raavaa$keerthana$),
    ($keerthana$ఆనంద మానంద మాయెను$keerthana$, $keerthana$Andhra Kraisthava Keerthanalu$keerthana$, $keerthana$Praise$keerthana$, $keerthana$ఆనంద మానంద మాయెను – నాదు ప్రియ కుమారుని యందు
మహదానంద మాయెను
నా తనయుని మాట వినండి – శబ్ద మొక్కటి ఆ మేఘములలో ఉద్భవించెను అద్భుతముగ
మహదానంద మాయెను

1. ప్రేమించుచున్నావు నీతిని – దుర్నీతిని ద్వేషించినావు – నీవు – అందుచే
నీ తోటి వారి కంటె – ఆనంద తైలముతో తండ్రి నిన్ను అధికంబుగా అభిషేకించెను
మహదానంద మాయెను

2. అంత్య దినముల యందున – ఆ వింత కుమారుని ద్వారా ఈ మానవుల తోడ మాట్లాడెను –
సర్వమునకు తండ్రి తనయుని వారసునిగా నియమించెను
మహదానంద మాయెను

3. తనయుండే ఆ తండ్రి మహిమ – ఆ తత్వంబు రూపంబు తానే ఆ –
మహాత్మ్యమైనట్టి – మాటల చేత సమస్తమును నిర్వహించు అందరిలో అతి శ్రేష్ఠుండాయె
మహదానంద మాయెను

4. నీవు నాదు కుమారుడవు – నిన్ను ప్రేమించి కన్నాను – నేను – నేడు దండి
తనయుని ముద్దాడుడి నిండుగ వాని నాశ్రయించుడి రండి రండి ధన్యులు కండి
మహదానంద మాయెను

5. విజ్ఞాన సంపద లెల్లను – ఆ సుజ్ఞానిలో గుప్త మాయెను – ఆ సంతోషమును
పరిశుద్ధత – సమాధానము నీతి శక్తియు విమోచనమాయెను
మహదానంద మాయెను

7. దివ్య రాజైన కుమారుడు – ఒక వేయి వర్షాలు పాలించును మహా –
అంతము లేని రాజ్య మేలును – ఎందరు జయంబు నొందురో అందరును పాలించెదరు
మహదానంద మాయెను$keerthana$, $keerthana$Aanandha maanandha maayenu – naadhu priya kumaaruni yandhu
Mahadhaanandha maayenu
Naa thanayuni maata vinandi – sabdha mokkati aa maeghamulaloa udhbhavinchenu adhbhuthamuga
Mahadhaanandha maayenu

1. Praeminchuchunnaavu niithini – dhurniithini dhvaeshinchinaavu – niivu – andhuchae
Nii thoati vaari kante – aanandha thailamuthoa thandri ninnu adhikambugaa abhishaekinchenu
Mahadhaanandha maayenu

2. Anthya dhinamula yandhuna – aa vintha kumaaruni dhvaaraa eii maanavula thoadha maatlaadenu –
Sarvamunaku thandri thanayuni vaarasunigaa niyaminchenu
Mahadhaanandha maayenu

3. Thanayunde aa thandri mahima – aa thathvambu ruupambu thaane aa –
Mahaathyamainatti – maatala chaetha samasthamunu nirvahinchu andhariloa athi sraeshtundaayae
Mahadhaanandha maayenu

4. Niivu naadhu kumaarudavu – ninnu praeminchi kannaanu – naenu – naedu dhandiga
Thanayuni mudhdhaadudi ninduga vaani naasrayinchudi randi randi dhanyulu kandi
Mahadhaanandha maayenu

5. Vijnaana sampadha lellanu – aa sujnaaniloa guptha maayenu – aa santhoashamunu
Parisudhdhatha – samaadhaanamu niithi sakthiyu vimoachanamaayenu
Mahadhaanandha maayenu

7. Dhivya raajaiana kumaarudu – oka veyyi varshaalu paalinchunu mahaa –
anthamu laeni raajya maelunu – yendharu jayambu nondhdhuroa andharunu paalinchedharu
Mahadhaanandha maayenu$keerthana$),
    ($keerthana$ఆనంద యాత్ర$keerthana$, $keerthana$Andhra Kraisthava Keerthanalu$keerthana$, $keerthana$Praise$keerthana$, $keerthana$ఆనంద యాత్ర – ఇది ఆత్మీయ యాత్ర యేసుతో – నూతన యెరూషలేము యాత్ర
ఆనంద యాత్ర

1. యేసుని రక్తము – పాపములనుండి విడిపించును
వేయి నోళ్లతో – స్తుతించినను – తీర్చలేము ఆ రుణమున్
ఆనంద యాత్రా

2. రాత్రియు పగలును – పాదములకు రాయి తగులకుండా
మనకు పరిచర్య చేయుట కొరకు – దేవదూతలు మన కుండగా
ఆనంద యాత్ర

3. కృతజ్ఞత లేని వారు – వేల కొలదిగ కూలినను
కృపా వాక్యమునకు – సాక్షులమై కృప వెంబడి కృప పొందెదము
ఆనంద యాత్ర$keerthana$, $keerthana$Aanandha yaathra – eidhi aathmiiya yaathra Yaesuthoa – nuuthana yerushalaemu yaathra
Aanandha yaathra

1. Yaesuni rakthamu – paapamulanundi vidipinchunu
Vaeyi noallathoa – sthuthinchinanu – thiirchalaemu aa runamun
Aanandha yaathraa

2. Raathriyu pagalunu – paadhamulaku raayi thagulakunda
Manaku paricharya chaeyuta koraku – dhaevadhuuthalu mana kundaga
Aanandha yaathra

3. Kruthajnatha laeni vaaru – vaela koladhiga kuulinanu
Krupaa vaakhyamunaku – saakshulamai krupa vemabdi krupa pondhedhamu
Aanandha yaathra$keerthana$),
    ($keerthana$దినం దినం ఆనందం$keerthana$, $keerthana$Andhra Kraisthava Keerthanalu$keerthana$, $keerthana$Praise$keerthana$, $keerthana$ఆనందం – ఆనందం – దినదినం ఆనందం
రాజు నా స్వంతమాయెనే – ఈ లోకమందు
స్వంత వాడాయెనే నా మదిలో స్వంత మాయెను (2)
ఆ….ఆనందమే – పరమానందమే – ఇది నా గొప్ప భాగ్యమే ఈ లోకము నందు

1. తొలి బాల్య వయసులో – నన్ను గుర్తించినాడు
దూరం పోయిన కనుగొన్నాడు (2) – తన ప్రాణము నాకర్పించి – జీవం పొందుకొనుమని చెప్పెను
ఆ…ఆనందమే

2. ఏ స్థితిలోనైనా ప్రభు ప్రేమతో – నన్ను విడువక కాపాడును
నన్ను నమ్మి యిచ్చిన బాధ్యతను ప్రభువు వచ్చు వరకు కాచుకొందును
ఆ ఆనందమే

3. ప్రభువు వచ్చు దినమున – తన చేయి చాపి ప్రేమతో
పిలిచి చేర్చుకొనును – ప్రభువు సమూహ మందు
అచ్చటాయనతో ఆడి పాడి సంతోషించెదన్
ఆ….ఆనందమే$keerthana$, $keerthana$Aanandham – aanandham – dhinadhinam aanandham
Raaju naa svanthamaayenae – yii loakamandhu
Svantha vaadaayenae naa madhiloa svantha maayenu (2)
Aa….aanandhamae – paramaanandhamae – edhi naa goppa bhaaghyamae Yii loakamu nandhu

1. Tholi baalya vayasuloa – nannu gurthinchinaadu
Dhuuram poayina kanugonnaadu (2) – thana praanamu naa karpinchi – jiivam pondhukonumani cheppenu
Aa…aanndhamae

2. Eaesthithiloanainaa prabhu praemathoa – nannu viduvaka kaapaadunu
Nannu nammi yichchina bhaadhyathanu prabhuvu vachchu varaku kaachukondhunu
Aa aanndhamae

3. Prabhuvu vachchu dhinamuna – thana chaeyi chaapi praemathoa
Pilichi chaerchukonunu – prabhuvu samuuha mandhu
Achchataayanathoa aadi paadi santhoashinchedhan
Aa….aanndhamae$keerthana$),
    ($keerthana$నీ రాజు వచ్చుచున్నాడు$keerthana$, $keerthana$Andhra Kraisthava Keerthanalu$keerthana$, $keerthana$Praise$keerthana$, $keerthana$ఇదిగో నీ రాజు వచ్చుచుండే – సీయోను కుమారీ
సంతోషించు – యెరూషలేము కుమారీ ఉల్లసించు
ఇదిగో నీ రాజు

1. నీదు రాజు నీతితో దోష మేమియు లేకయే
పాపరహితుడు ప్రభు – వచ్చుచుండే
ఇదిగో నీ రాజు

2. రక్షణ గల వాడుగా – అక్షయుండగు యేసుడు
ఇచ్చతోడ యెరూషలేం – వచ్చుచుండే
ఇదిగో నీ రాజు

3. సాత్వికుండు ఈ భువిన్ – అత్యంతమగు ప్రేమతో
నిత్య రాజు నరులకై – వచ్చుచుండే
ఇదిగో నీ రాజు

4. దీన వరుడు నీ ప్రభు – ఘనత కలిగిన దేవుడు
ప్రాణమీయ పాపులకై – వచ్చుచుండే
ఇదిగో నీ రాజు

5. ఏలను గాడిద నెక్కియే – బాలుర స్తోత్రములతో
బలుడగు నీ ప్రభు వచ్చుచుండే
ఇదిగో నీ రాజు

6. దావీదు కుమారుడు – దేవుడు పాపులకు
జయ గీతములతో వచ్చుచుండే
ఇదిగో నీ రాజు

7. యేసుని ప్రేమించుచు హోసన్నా పాడెదము
యేసు దిల వచ్చుచుండే – హల్లెలూయా
ఇదిగో నీ రాజు$keerthana$, $keerthana$Edhigoa nii raaju vachchu chunde – siiyoanu kumaari
Santhoashinchu – yerushalaemu kumaari ullasinchu
Edhigoa nii raaju

1. Niidhu raaju niithithoa dhoasha maemiyu laekayae
Paaparahithudu prabhu – vachchu chunde
Edhigoa nii raaju

2. Rakshana gala vaaduga – akshayundagu yaesudu
Yichchthoada yerushalaem – vachchu chunde
Edhigoa nii raaju

3. Saathvikundu eii bhuvin – athyanthamagu praemathoa
Nithya raaju narulakai – vachchu chunde
Edhigoa nii raaju

4. Dhiina varudu nii prabhu – ghanatha kaligina dhaevudu
Praanamiiya paapulakai – vachchu chunde
Edhigoa nii raaju

5. Elanu gaadidha nekkiyae – baalura sthoathramulathoa
Baludagu nii prabhu vachchu chunde
Edhigoa nii raaju

6. Dhaaviidhu kumaarudu – dhaevudu paapulaku
Jaya giithamulathoa vachchu chunde
Edhigoa nii raaju

7. Yaesuni praeminchchuchu hoasannaa paadedhamu
Yaesu dhila vachchu chunde – Halleluuya
Edhigoa nii raaju$keerthana$)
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
