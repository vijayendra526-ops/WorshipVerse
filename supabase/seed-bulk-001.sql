-- WorshipVerse bulk seed: 100 traditional Telugu keerthanalu (2026-12-25)
-- Source: UECF Andhra Kraisthava Keerthanalu (English-script edition, Rev. Dr. Samuel Thiparala),
-- Telugu script + Roman transliteration prepared from those pages. NOT christianlyricz.com.
-- Idempotent: inserts only titles not already present for language 'te'. Safe to re-run.
-- Do not run without review. Copyright: traditional hymns; seek UECF/BSI permission before commercial use.

with seed (title, artist, category, lyrics, lyrics_transliteration) as (
  values
    ($keerthana$పాపిని నేనని$keerthana$, $keerthana$S J Moses$keerthana$, $keerthana$Worship$keerthana$, $keerthana$పాపిని నేనని ప్రభు పాదముల కడ ప్రార్థన చేయుము ఓ మనసా
పాపుల మిత్రుడు ప్రభు యేసుని కడ పాప క్షమాపణ కలదో మనసా
1. నరుని స్వనీతిచే దొరుకదు మోక్షము నరులను చూడకు ఓ మనసా
ధరనొక పుణ్యుడు తరచిన లేడని పరమ వేదములో గలదో మనసా
2. జపతపములు మరి ఉపవాసములును ఉపయోగింపవు ఓ మనసా
నేపముల చెప్పెడు అపవాదిని విడి కృప వాదిని గని బ్రతుకో మనసా
3. మానని ప్రేమచే మనుజుల బ్రోవగ మానవుడయ్యెను ఓ మనసా
మానుగ కల్వరి మ్రానిపై యేసుడు ప్రాణము నొసగెను ఓ మనసా
4. మరణము నొందియు మరల సజీవుడై మనుజుల కగుపడెనో మనసా
మరణ బంధముల పరిమార్చిన ప్రభు సరి రక్షకు లిక లేరిల మనసా
5. మార్పును బొందక మలిన తరుణము మరల లభింపదు ఓ మనసా
తీర్పు కాలమున తీర్పరి క్రీస్తుని తిరముగ నమ్ముము యేసుని మనసా$keerthana$, $keerthana$Paapini nenani prabhu paadamula kada praardhana cheyumu o manasaa
Paapula mithrudu prabhu Yesuni kada paapa kshamaapana kalado manasaa
1. Naruni svaneethiche dorukadu mokshamu narulanu choodaku o manasaa
Dharanoka punyudu tharachina ledani parama vedhamulo galado manasaa
2. Japathapamulu mari upavaasamulunu upayogimpavu o manasaa
Nepamula cheppedu apavaadhini vidi krupa vaadhini gani brathuko manasaa
3. Maanani premache manujula brovaga maanavudayyenu o manasaa
Maanuga Kalvari mraanipai Yesudu praanamu nosagenu o manasaa
4. Maranamu nondiyu marala sajeevudai manujula kagu padeno manasaa
Marana bandhamula parimaarchina prabhu sari rakshaku lika lerila manasaa
5. Maarpunu bondaka malina tharunamu marala labhimpadu o manasaa
Theerpu kaalamuna theerpari Kreesthuni thiramuga nammumu Yesuni manasaa$keerthana$),
    ($keerthana$యేసు సమాధాన కర్త$keerthana$, $keerthana$A.B.Maslamani$keerthana$, $keerthana$Worship$keerthana$, $keerthana$హే ప్రభు యేసు హే ప్రభు యేసు హే ప్రభు దేవ సుతా
సిల్వధరా పాపహరా శాంతికరా హే ప్రభు యేసు
1. శాంతి సమాధానాధిపతీ స్వాంతములో ప్రశాంత నిధీ
శాంతి స్వరూపా జీవన దీపా శాంతి సువార్తా నిధీ
2. తపములు తరచిన నిన్నే గదా జపములు గొలిచిన నిన్నే కదా
విఫలులు చేసిన విజ్ఞాపనలకు సఫలత నీవే గదా
3. మతములు వెదకిన నిన్నే గదా వ్రతములు కోరిన నిన్నే గదా
పతితులు దేవుని సుతులని నేర్పిన హితమతి వీవే గదా
4. పలుకులలో నీ శాంతి కథ తొలకరి వానగ కురిసే గదా
మలమల మాడిన మానవ హృదయము కళకళలాడే కదా
5. కానన తుల్య సమాజములో హీనత చెందెను మానవత
మానవ మైత్రిని సిల్వ పతాకము దానము చేసే గదా
6. కలువరిలో నీ శాంతి సుధా సెలయేరుగ ప్రవహించే గదా
కలుష ఎడారిలో కలువలు పూయుట సిలువ విజయము గదా$keerthana$, $keerthana$He prabhu Yesu he prabhu Yesu he prabhu Deva suthaa
Silvadharaa paapaharaa saanthikaraa he prabhu Yesu
1. Saanthi samaadhaanaadhipathee svaanthamulo prasaaantha nidhee
Saanthi svaroopaa jeevana deepaa saanthi suvaartha nidhee
2. Thapamulu tharachina ninne gadaa japamulu golichina ninne kadaa
Viphalulu chesina vijnaapanalaku saphalatha neeve gadaa
3. Mathamulu vedhakina ninne gadaa vrathamulu korina ninne gadaa
Pathithulu Devuni suthulani nerpina hithamathi veeve gadaa
4. Palukulalo nee saanthi katha tholakari vaanaga kurise gadaa
Malamala maadina maanava hrudhayamu kalakala laade kadaa
5. Kaanana thulya samaajamulo heenatha chendhenu maanavatha
Maanava maithrini silva pathaakamu dhaanamu chese gadaa
6. Kaluvarilo nee saanthi sudhaa selayeruga pravahinche gadaa
Kalusha edaarilo kaluvalu pooyuta siluva vijayamu gadaa$keerthana$),
    ($keerthana$పాపము$keerthana$, $keerthana$Panthagaani Paradesi$keerthana$, $keerthana$Worship$keerthana$, $keerthana$పాప కూపము నందు పడి మునిగి యున్నావు పాటింప వది యెందుకు
పాప జన్మము పాప కర్మము పాప పూరితమైన హృదయము
ఓపరాని భయంకరోగ్రత శాపములు సమకట్టి యుండగ
1. పరమాత్మ మీదనే గురి నిల్పుమని తెలుపు వర బోధ మది నెంచవు
నిరతమును రాత్రియును పవలును నీరవు ధనమును ఘనము సౌఖ్యము లరయుచుందువు క్షణము నీవా పరమ ధర్మము సరకు చేయవు
2. కని వినంగ నుధ గని పనికి మాలిన క్రియల దనిసి భ్రమయుచు నుందువు
ఘనుల పెద్దల జననీ జనకుల ననిశమును నిరసించి మెలగెడు వినయ రహితంబైన జీవితమునకు నేమి ఘటిల్లునో కను
5. పాప భారము క్రింద పడి కుందు మీకునే పరగ నిత్తును శాంతిని
దాపునకు రండంచు పతితుల దయను పిలచెడు యేసు క్రీస్తును పాపికాశ్రయుడంచు నమ్మి భక్తితో ప్రార్థించి వేడవే
6. శరణీయ వరమోక్ష పురమందు ఘన సౌఖ్య పరమానందము లొందుచు
వరుల దూతల భక్త గణముల సరస దేవు స్మరించు భాగ్యము గురుడు నీకిద కోరి పిలుచుచు కరము జూపెను కౌగలింపవే$keerthana$, $keerthana$Paapa koopamu nandu padi munigi yunnaavu paatimpa vadhi yendhuku
Paapa janmamu paapa karmamu paapa pooritamaina hrudhayamu
Oparaani bhayankarogratha saapamulu samakatti yundaga
1. Paramaathma meedane guri nilpumani thelupu vara bodha madhi nenchavu
Nirathamunu raathriyunu pavalunu neeravu dhanamunu ghanamu sowkhyamu larayuchundhuvu kshanamu neevaa parama dharmamu saraku cheyavu
2. Kani vinanga nudha gani paniki maalina kriyala dhanisi bhramayuchu nundhuvu
Ghanula peddhala jananee janakula nanisamunu nirasinchi melagedu vinaya rahithambaina jeevithamunaku nemi ghatilluno kanu
5. Paapa bhaaramu krindha padi kundhu meekune paraga niththunu saanthini
Dhaapunaku randanchu pathithula dhayanu pilachedu Yesu Kreesthunu paapikaasrayudanchu nammi bhakthitho praardhinchi vedave
6. Saraneeya varamoksha puramandhu ghana soukhya paramaanandhamu londhuchu
Varula dhoothala bhaktha ganamula sarasa Devu smarinchu bhaaghyamu gurudu neekidha kori piluchuchu karamu joopenu kowgalimpave$keerthana$),
    ($keerthana$దారుణమగు మరణ వారిధి$keerthana$, $keerthana$Ravuri David$keerthana$, $keerthana$Worship$keerthana$, $keerthana$దారుణమగు మరణ వారిధి దాట నేవ్వారి సఖ్యము సోదరా
ఘోరమగు కెరటములవలె విస్తారముగ నేరములు పైగొని పారుచుండ నప్పుడద్దరి జేరుటెట్లు దారి గనరే
1. ఒక్క పెట్టున నెగసి చక్క వెల్లుద మన నీ రెక్కలక్కరకు రావు
ఎక్కడైనను ఓడ కనుగొని యెక్కి పోదమని తలంచిన చెక్క నిర్మితమైన యోడలు అక్కరకు రావేమి సేతుము
2. మంగళ ధ్వనులతో శృంగార పురము వెల్లుగుచున్నది ముందట
పొంగి పారుచు మరణ నది తరంగముల చెలంగుచున్నది భంగపడకుడి మనకు క్రీస్తు సువార్తయను పెను నావ యిదిగో
3. వాద రహితుండైన ఆది దేవుడు దాని నాధుండనంబరగును
బాధ నొందిన నరుల నందరి చేరదీసిన క్రీస్తు యేసు నాధుడే నావికుడు క్రైస్తవ వేదమే చుక్కాని దీనికి
7. కరుణామయుని సభయో జోరక పోయిన నిత్య నరక మంత మందున మరియును
అంత్య దినపు బాధలు విరివిగ వినగోరు వారలు మరణ మొందక మును ప్రత్యక్షీకరణమను గ్రంథమును వినరే$keerthana$, $keerthana$Dhaarunamagu marana vaaridhi dhaata nevvaari sakhyamu sodharaa
Ghoramagu keratamulavale visthaaramuga neramulu paigoni paaruchunda nappudaddhari jerutetlu dhaari ganare
1. Okka pettuna negasi chakka velludha mana nee rekkalakkaraku raavu
Ekkadainanu oda kanugoni yekki podhamani thalanchina chekka nirmithamaina yodalu akkaraku raavemi sethumu
2. Mangala dhvanulatho srungaara puramu vellunguchunnadhi mundhata
Pongi paaruchu marana nadhi tharangamula chelanguchunnadhi bhangapadakudi manaku Kreesthu suvaarthayanu penu naava yidhigo
3. Vaadha rahithundaina aadhi Devudu dhaani naadhundhanambaragunu
Baadha nondhina narula nandhari cheradeesina Kreesthu Yesu naadhude naavikudu Kraisthava vedhame chukkaani dheeniki
7. Karunaamayuni sabhayo joraka poyina nithya naraka mantha mandhuna mariyunu
Anthya dhinapu baadhalu viriviga vinagoru vaaralu marana mondhaka munu prathyakshikaranamanu grandhamunu vinare$keerthana$),
    ($keerthana$యేసు హృదయ ద్వారము తట్టుట$keerthana$, $keerthana$Andhra Kraisthava Keerthanalu$keerthana$, $keerthana$Worship$keerthana$, $keerthana$హృదయమనెడి తలుపు నొద్ద యేసు నాధుండు నిలచి సదయుడగుచు తట్టుచుండు సకల విధములను
1. పరుని బోలి నిలుచున్నాడు పరికించి చూడ అతడు పరుడు కాడు రక్షకుండు ప్రాణ స్నేహితుడు
2. కరుణాశీలుండతడు గాన కాచి యున్నాడు యేసు కరుణ నెరిగి గౌరవింప గరము న్యాయంబు
3. ఎంత సేపు నిలువబెట్టి ఏడ్పింతు రతని ఆతడెంతో దయచే పిలుచుచున్నాడిప్పుడు మిమ్ములను
4. అతడు మిత్రుడతడు మిత్రుడఖిల పాపులకు మీరలతని పిలుపు వింటిరేని అతడు ప్రియుడగును
5. జాలి చేత తన హస్తముల చాపి యున్నాడు మిమ్ము నాలింగనము చేయగోరి అనిశము కనిపెట్టు
6. సాటిలేని దయ గలవాడు సర్వేశు సుతుడు తన మాట వినెడు వారల నెల్ల సూటిగ రక్షించు
7. చేర్చుకొనుడి మీ హృదయమున శ్రీ యేసు నాధున్ అతడు చేర్చుకొనుచు మీకిచ్చును చిర జీవము కృపను
8. అతడు తప్పక కలుగజేయునఖిల భాగ్యములు మీరలతని హత్తుకొందురప్పుడు ఆనందముతోడ
9. బ్రతుకు శాశ్వతంబు గాదు పరికించి చూడ కాన బ్రతికి యుండు కాలముననే ప్రభుని కొలువండి$keerthana$, $keerthana$Hrudhayamanedi thalupu noddha Yesu naadhundu nilachi sadayudaguchu thattuchundu sakala vidhamulanu
1. Paruni boli niluchunnaadu parikinchi chooda athadu parudu kaadu rakshakundu praana snehithudu
2. Karunaaseelundathadu gaana kaachi yunnaadu Yesu karuna nerigi gauravimpa garamu nyaayambu
3. Entha sepu niluvabetti edpinthu rathani aathadentho dhayache piluchuchunnaadippudu mimmulanu
4. Athadu mithrudathadu mithrudakhila paapulaku meerala thani pilupu vintireni athadu priyudagunu
5. Jaali chetha thana hasthamula chaapi yunnaadu mimmun aalinganamu cheyagori anisamu kanipettu
6. Saatilaeni dhaya galavaadu Sarvesu suthudu thana maata vinedu vaarala nella sootiga rakshinchu
7. Cherchukonudi mee hrudhayamuna Sree Yesu naadhun athadu cherchukonuchu meekicchunu chira jeevamu krupanu
8. Athadu thappaka kalugajeyunakhila bhaagyamulu meerala thani hatthukondhurappudu aanandhamuthoda
9. Brathuku saasvathambu gaadhu parikinchi chooda kaana brathiki yundu kaalamunane prabhuni koluvandi$keerthana$),
    ($keerthana$జనులందరు వినండి దివ్య సంగతి$keerthana$, $keerthana$Jacob Chamberlane$keerthana$, $keerthana$Worship$keerthana$, $keerthana$1. జనులందరు వినండి దివ్య సంగతి తండ్రియైన దేవుడెంతో ప్రేమ చూపెను
యేసు క్రీస్తు నాకు గాను ప్రాణమిచ్చెను తన్ను జేర నన్ను పిలిచెను క్రీస్తు వత్తును
2. నరకోటి పాపమందు మునిగి యుండగా తండ్రి వారలన్ రక్షింప త్రోవ చేసెను
3. మాకు గాను ప్రాణమిచ్చి మృత్యువొందను తన యేక పుత్రు నిచ్చి పంపెరీలకున్
4. ఆయనను నమ్ము వారు నాశనమొందక నిత్య జీవమొంది సదా సంతసింతురు
5. పాప భారము భరించు పాపులెల్లరు యేసు మాట విన గాను బాధ తీరును
6. చేర రండి సువిశ్రాంతి నిత్య సంతుష్టి మీకు నిత్తునంచు యేసు మిమ్ము బిల్చును$keerthana$, $keerthana$1. Janulandharu vinandi dhivya sangathi Thandriyaina Devudentho prema choopenu
Yesu Kreesthu naaku gaanu praanamichchenu thannu jera nannu pilichenu Kreesthu vatthunu
2. Narakoti paapamandhu munigi yundagaa Thandri vaaralan rakshimpa throava chesenu
3. Maaku gaanu praanamichchi mruthyuvondhanu thana yeka puthru nichchi pamperilakun
4. Aayananu nammu vaaru naasanamondhaka nithya jeevamondhi sadhaa santhasinthuru
5. Paapa bhaaramu bharinchu paapulellaru Yesu maata vina gaanu baadha theerunu
6. Chera randi suvisraanthi nithya santhushti meeku niththunanchu Yesu mimmu bilchunu$keerthana$),
    ($keerthana$మహా వైద్యుడు వచ్చెను$keerthana$, $keerthana$William Hunter, trans. Alfred Thyagaraju Palmer$keerthana$, $keerthana$Worship$keerthana$, $keerthana$1. మహా వైద్యుడు వచ్చెను ప్రజాలి బ్రోచు యేసు సహాయమియ్య వచ్చెను సంధింప రండి యేసుని
మాధుర్యంపు నామము మోదమిచ్చు గానము వేద వాహ్య సారము యేసు దివ్య యేసు
2. మీ పాపమెల్ల పోయెను మేలొందుడేసు పేరను కృపా సంపూర్ణమొందుడి అపార శాంతుడేసు
3. వినుండి గొర్రె పిల్లను విశ్వాసముంచి యేసున్ ఘనంబుగన్ స్తుతించుడి మనంబుప్పొంగ యేసున్
4. ఆ రమ్యమైన నామము అణంచు నెల్ల భీతిన్ శరణ్యులైన వారినా దరించు నెంతో ప్రీతిని
5. ఓ అన్నలార పాడుడీ ఔదార్యతన్ సర్వేశున్ ఓ అమ్మలార మ్రొక్కుడీ ప్రియాతి ప్రియుండేసున్
6. శ్రీ యేసుకై అర్పించుడీ మీ యావజ్జీవమున్ ప్రియంపు దాసులౌచును రయంబు గొల్వుడేసును$keerthana$, $keerthana$1. Mahaa vaidyudu vachchenu prajaali brochu Yesu sahaayamiyya vachchenu sandhimpa randi Yesuni
Maadhuryampu naamamu modhamichchu gaanamu vedha vaahya saaramu Yesu dhivya Yesu
2. Mee paapamella poyenu melondhudesu peranu krupaa sampoornamondhudi apaara saanthudesu
3. Vinundi gorre pillanu visvaasamunchi Yesun ghanambugan sthuthinchudi manambupponga Yesun
4. Aa ramyamaina naamamu ananchu nella bheethin saranyulaina vaarinaa dharinchu nentho preethini
5. O annalaara paadudee audhaaryathan Sarvesun o ammalaara mrokkudee priyaathi priyundesun
6. Sree Yesukai arpinchudee mee yaavajjeevamun priyampu dhaasulowchunu rayambu golvudesunu$keerthana$),
    ($keerthana$పశ్చాత్తాప ప్రార్థన$keerthana$, $keerthana$Purushoatham Cowdhary$keerthana$, $keerthana$Worship$keerthana$, $keerthana$త్రాహి మాం క్రీస్తు నాధా దయ జూడ రావే నేను దేహి అనుచు నీ పాదములే దిక్కుగా చేరితి నిపుడు
1. గవ్వ చేయరాని చెడ్డ కర్మేంద్రియాధీనుడనై రవ్వపాలై నేనెంతో నెవ్వ పొందితి
త్రవ్వుచున్న కొలది పెరుగు తరగదు నా పాప రాశి ఏవిధమున చెడిపోతిని నేనేమి సేతునో హో హో హో
2. నీ యందు భయభక్తులు లేని నిర్లజ్జా చిత్తము బూని చేయరాని దుష్కర్మములు చేసినాడను
దయ్యాల రాజు చేతిలో చేయి వేసి వాని పనుల చేయసాగి నేనిబ్భంగి చెడిపోయితి నేనయ్యయ్యో
3. నిబ్బరమొక్కిన్చుకైన నిజము రవ్వంతైనా లేక దబ్బరలాడుటకు ముత్తానైతిని
అబ్బురమైన ఘోర పాపాంధకార కూపమందు దబ్బున పడిపోతి నయ్యో దారి చెడి నేనబ్బబ్బబ్బా
4. నిన్ను చేరి సాటిలేని నిత్యానందమందబోవుచున్నప్పుడు నిందలు నాకెన్ని చేరినా
విన్న ధనము లేకుండా నీవే నా మదికి ధైర్యమిచ్చి అన్నిట రక్షించితివి నా అన్న నీకు స్తోత్ర మహహహా$keerthana$, $keerthana$Thraahi maam Kreesthu naadhaa dhaya jooda raave nenu dhehi anuchu nee paadhamule dhikkugaa cherithi nipudu
1. Gavva cheyaraani chedda karmendriyaadheenudanai ravvapaalai nenentho nevva pondhithi
Thravvuchunna koladhi perugu tharagadhu naa paapa raasi evidhamuna chedipothini nenemi sethuno ho ho ho
2. Nee yandhu bhayabhakthulu leni nirlajjaa chitthamu booni cheyaraani dushkarmamulu chesinaadanu
Dayyaala raaju chethilo cheyi vesi vaani panula cheyasaagi nenibbhangi chedipoyithi nenayyayyo
3. Nibbaramokkinchukaina nijamu ravvanthainaa leka dabbaralaadutaku muththanaithini
Abburamaina ghora paapaandhakaara koopamandhu dabbuna padipothi nayyo dhaari chedi nenabbabbabbaa
4. Ninnu cheri saatilaeni nithyaanandhamandhabovuchunnappudu nindhalu naakenni cherinaa
Vinna dhanamu lekundaa neeve naa madhiki dhairyamichchi annita rakshinchithivi naa anna neeku sthothra mahahahaa$keerthana$),
    ($keerthana$దేవా దీన పాపిని$keerthana$, $keerthana$Andhra Kraisthava Keerthanalu$keerthana$, $keerthana$Worship$keerthana$, $keerthana$దేవా దీన పాపిని ఓ పావనా గావు కృపా బాహుల్యము చేత దేవా దీన పాపిని
1. ఖలుడనో దేవా నా నిలువెల పాపంబే మలినత్వమును బాపి మాన్యు జేయవే తండ్రి
2. నీకు ఏవలంబు నీకే విరోధముగా ప్రాకొని నే ఘోర పాపంబొనర్చితిని
3. నా అతిక్రమమెప్పుడు నా యెదుట నున్నది నా యెదను భారంబై నను త్రుంచుచున్నది
4. పాపంబు లోనే యుద్భవించిన వాడను పాపంబు లోనే గర్భంబు దాల్చినది తల్లి
5. ఏద యందు సత్యంబే యెడగోరుచుందువు హృదయమందున జ్ఞానముదవ జేతువు నాకు
6. కలిగించు నాలో నిర్మల శుద్ధ హృదయంబు నిలకడన మనసు నిలుపు మాంతర్యమున
7. త్రోసి వేయకు నన్ను నీ సన్నిధి నుండి తీసి వేయక నించు నీ శుద్ధాత్మను నాలో
8. నీ రక్షణానందమో రక్షకా మరల చేరదీసి యిచ్చి స్థిరపరచు నా మనసు
9. కావవే కర్తారా క్తాపరాధము నుండి కావునే ను త్సాహ గానంబు జేసెద$keerthana$, $keerthana$Devaa dheena paapini o paavanaa gaavu krupaa baahulyamu chetha Devaa dheena paapini
1. Khaludano Devaa naa niluvela paapambe malinathvamunu baapi maanyu jeyave Thandri
2. Neeku evalambu neeke virodhamugaa praakoni ne ghora paapambonarchithini
3. Naa athikramameppudu naa yedhuta nunnadhi naa yedhanu bhaarambai nanu thrunchuchunnadhi
4. Paapambu lone yudbhavinchina vaadanu paapambu lone garbhambu dhaalchinadhi thalli
5. Edha yandhu sathyambe yedagoruchundhuvu hrudhayamandhuna jnaanamu dhavajethuvu naaku
6. Kaliginchu naalo nirmala suddha hrudhayambu nilakadana manasu nilupu maantharyamuna
7. Throsi veyaku nannu nee sannidhi nundi theesi veyaka ninchu nee suddhaathmanu naalo
8. Nee rakshanaa nandhamo Rakshakaa marala cheradeesi yichchi sthiraparachu naa manasu
9. Kaavave Karthaaraa kthaaparaadhamu nundi kaavune nuthsaaha gaanambu jesedha$keerthana$),
    ($keerthana$ఉన్నపాటున వచ్చుచున్నాను$keerthana$, $keerthana$Purushoatham Chowdhary$keerthana$, $keerthana$Worship$keerthana$, $keerthana$ఉన్నపాటున వచ్చుచున్నాను నీ పాద సన్నిధికో రక్షకా
ఎన్న శక్యము కాని పాపములన్ని మోపుగ వీపుపై పడి ఉన్న విధే నడలేక తొట్రిలుచున్న వాడను నన్ను దయగను
1. కారుణ్య నిధి యేసు నా రక్షకా నీ శరీర రక్తము చిందుట భూరి దయతో నన్ను నీ దరి చేర రమ్మని పిలుచుటయు నిష్కారణపు నీ ప్రేమ యిది మరి వేరే హేతువు లేదు నా యెడ
2. మసి బొగ్గు వలె నా మానసమెల్ల గప్పె దోష సమూహములు మచ్చలై అసితమగు ప్రతి దాగు తుదువను గసుటు కడిగి పవిత్రపరపను అసువు లిడు నీ రక్తమే యని మసలకిప్పుడు సిలువ నిదే గాని
3. వెలపట బహు యుద్ధములు లోపటను భయము కలిగె నెమ్మది తొలగెను పలు విధములగు సందియంబుల వలన పోరాటములచే నేనలసి యేటునటు కొట్టబడి దుర్బలుడనై గాయములతో నిదే
4. కడు బీద వాడ నందుడను దౌర్భాగుడను చెడిపోయి పడి యున్నాను సుడివడిన నా మదికి స్వస్థత చెడిన కనులకు దృష్టి భాగ్యము బడయవలసినవన్ని నీ చే బడయుటకు నా యొడయడా యిదే
5. నీ వాగ్దత్తము నమ్మి నీ పై భారము పెట్టి జీవ మార్గము గంటిని కేవలంబగు ప్రేమ చేతను నీవు నన్ను క్షమించి చేకొని భావ శుద్ధి నొనర్చి సంతోషావసరముల నిడుదువని యిదే
6. దరిలేని ఆనందకరమైన నీ ప్రేమ తరమే వర్ణన చేయను తెరవు కద్దంబైన యన్నిటి విరుగగొట్టెను గాన నేనిపుడరుదుగా నీ వాడనవుటకు మరి నిజము నీ వాడనవుటకే$keerthana$, $keerthana$Unna paatuna vachchuchunnaanu nee paadha sannidhiko Rakshakaa
Enna sakyamu kaani paapamulanni mopuga veepupai padi unna vidhe nadalaeka thotriluchunna vaadanu nannu dhayaganu
1. Kaarunya nidhi Yesu naa Rakshakaa nee sareera rakthamu chindhuta bhoori dhayatho nannu nee dhari chera rammani piluchutayu nishkaaranapu nee prema yidhi mari vere hethuvu ledhu naa yeda
2. Masi boggu vale naa maanasamella gappe dosha samuhamulu machchalai asithamagu prathi dhaagu thuduvanu gasutu kadigi pavithraparapanu asuvu lidu nee rakthame yani masalakiippudu siluva nidhe gaani
3. Velapata bahu yuddhamulu lopatanu bhayamu kalige nemmadhi tholagenu palu vidhamulagu sandhiyambula valana poraatamulache nenalasi etunatu kottabadi dhurbaludanai gaayamulatho nidhe
4. Kadu beedha vaada nandhudanu dourbhaagudanu chedipoyi padi yunnaanu sudivadina naa madhiki svasthatha chedina kanulaku drushti bhaagyamu badayavalasinavanni nee che badayutaku naa yodayadaa yidhe
5. Nee vaagdhatthamu nammi nee pai bhaaramu petti jeeva maargamu gantini kevalambagu prema chethanu neevu nannu kshaminchi chekoni bhaava suddhi nonarchi santhoshaavasaramula nidudhuvani yidhe
6. Dharilaeni aanandhakaramaina nee prema tharame varnana cheyanu theravu kaddambaina yanniti virugagottenu gaana nenipudarudhugaa nee vaadanavutaku mari nijamu nee vaadanavutake$keerthana$),
    ($keerthana$దిక్కులేని వాడనో ప్రభో$keerthana$, $keerthana$Chikkala Paulas$keerthana$, $keerthana$Worship$keerthana$, $keerthana$దిక్కులేని వాడనో ప్రభో నీ అండ జేరి మ్రొక్కి సేవ చేతునో ప్రభో
మ్రొక్కి విన్నవించు వారి అక్కరలను తీర్చు సత్యము గ్రక్కున నిది ఆదరించు మక్కువైన దేవతనయ
1. ఘోర పాప భరము నెల్లను మోయుచు నలయు వారలార రండటంచును భూరి దయను పిలిచి యున్న సార వాక్కు లెరుగ కధిక భారమొంది తుదిని నీదరి జేరితి నన్నాదరించుము
2. బలములేని వాడనో ప్రభో కేవలము పాపములను జేసి అలసితిని ప్రభో ఏలను నేనొనర్చునట్టి కలుష జాలములను నీవు తొలగజేసి యాత్మ కధిక బలము నొసగి మనుపు మయ్య
3. పామరుండనౌట వల్లను నే నెరుగనైతి క్షేమమిచ్చు పదవులెల్లను కామ క్రోధ లోభములను దీమసమున విడిచి యేసు నామమందు విశ్వసించి ప్రేమను వర్తింపజేయు
4. వందనం బొనర్తునో ప్రభో నా దెందమందలి సందియములనంచుమో ప్రభో సందియమెడ బాపి శాస్త్రమందు నుండు సార వాఖ్యానంద పదవులను భవింప దెందము వెలిగింప వయ్య$keerthana$, $keerthana$Dhikkulaeni vaadano prabho nee anda jeri mrokki seva chethuno prabho
Mrokki vinnavinchu vaari akkaralanu theerchu sathyamu grakkuna nidhi aadharinchu makkuvaina Devathanaya
1. Ghora paapa bharamu nellanu moyuchu nalayu vaaralaara randatanchunu bhoori dhayanu pilichi yunna saara vaakku leruga kadhika bhaaramondhi thudhini needhari jerithi nannaadharinchumu
2. Balamulaeni vaadano prabho kevalamu paapamulanu jesi alasithini prabho elanu nenonarchunatti kalusha jaalamulanu neevu tholagajesi yaathma kadhika balamu nosagi manupu mayya
3. Paamarundanauta vallanu ne neruganaithi kshemamichchu padhavulellanu kaama krodha lobhamulanu dheemasamuna vidichi Yesu naamamandhu visvasinchi premanu varthimpajeyu
4. Vandhanam bonarthuno prabho naa dendhamandhali sandhiyamulananchumo prabho sandhiyameda baapi saasthramandhu nundu saara vaakyaanandha padhavulanu bhavimpa dendhamu veligimpa vayya$keerthana$),
    ($keerthana$పశ్చాత్తాప ప్రేరేపణ$keerthana$, $keerthana$Yeshayaa Viira Martin$keerthana$, $keerthana$Worship$keerthana$, $keerthana$పాపము తలచు సుమీ పశ్చాత్తాపము తలచు సుమీ పశ్చాత్తాపము బొందు సుమీ
దాపని యేసుని పాదంబుల పడి పాపము వీడు సుమీ
1. పాపము చేయకు మీ యేసుని గాయము రేపకు మీ పాయక పాపము చేసిన మనసా కాయదు యేసు సుమీ
2. గంతులు వేయకు మీ యేసుని చెంతకు జేరు సుమీ వింతగ క్రీస్తుని రక్షణ్యామృత బిందువు గోరు సుమీ
3. ఏ దిన్నమ్మకు మీ ఆత్మకు సోధన లుండు సుమీ సోధన మాన్పెడు క్రీస్తును నమ్మి శ్రద్ధగ నుండు సుమీ
4. తెగువ పోరాడు సుమీ రిపునకు బెగ్గిల వద్దు సుమీ తెగువగు ప్రార్థన ఖడ్గమును బట్టి పగతుని గెల్వ సుమీ
5. అంతము వచ్చి సుమీ రక్షణ అంతలో వెదకు సుమీ అంతరంగుడగు క్రీస్తు రక్షకుని చెంతను జేరు సుమీ$keerthana$, $keerthana$Paapamu thalachu sumee paschaaththaapamu thalachu sumee paschaaththaapamu bondhu sumee
Dhaapani Yesuni paadhambula padi paapamu veedu sumee
1. Paapamu cheyaku mee Yesuni gaayamu repaku mee paayaka paapamu chesina manasaa kaayadhu Yesu sumee
2. Ganthulu veyaku mee Yesuni chenthaku jeru sumee vinthaga Kreesthuni rakshanyaamrutha bindhuvu goru sumee
3. E dhinnammaku mee aathmaku sodhana lundu sumee sodhana maanpedu Kreesthunu nammi sraddhaga nundu sumee
4. Theguva poraadu sumee ripunaku beggila vadhdhu sumee theguvagu praardhana khadgamunu batti pagathuni gelva sumee
5. Anthamu vachchi sumee rakshana anthalo vedhaku sumee antharangudagu Kreesthu rakshakuni chenthanu jeru sumee$keerthana$),
    ($keerthana$పాపినయ్యా నే పాపినయ్యా$keerthana$, $keerthana$Bethala John$keerthana$, $keerthana$Worship$keerthana$, $keerthana$పాపినయ్యా నే పాపినయ్యా కాపాడవయ్యా పాప భారము నుండి పాపుమయ్యా నన్ను పాప భారము నుండి పాపుమయ్యా
1. కావుమయ్యా నను గావుమయ్యా నా పావనయ్యా జీవమైన యేసు నీవేనయ్యా నా జీవమైన యేసు నీవేనయ్యా
2. ప్రాపు నీవు నా ప్రాపు నీవు నన్నోపినావు నా పాలి దైవమా నన్ను గావు
3. ఏలవయ్యా నన్నేలవయ్యా మేలియ్యవయ్యా చాల నమ్మితి కరుణాశాలివయ్యా
4. మంటివాడ నే మంటివాడ నన్నొంటి వీడకేన్నటికైన నిన్నంటువాడ నే నెన్నటికైన నిన్నంటువాడ
5. శాంతిపరచు నను శాంతిపరచు నీ శాంతమిడుచు నా సొంతమగుదనుక చెంతనుంచు$keerthana$, $keerthana$Paapinayyaa ne paapinayyaa kaapaadavayyaa paapa bhaaramu nundi paapumayyaa nannu paapa bhaaramu nundi paapumayyaa
1. Kaavumayyaa nanu gaavumayyaa naa paavanayyaa jeevamaina Yesu neevenayyaa naa jeevamaina Yesu neevenayyaa
2. Praapu neevu naa praapu neevu nannopinaavu naa paali dhaivamaa nannu gaavu
3. Elavayyaa nannelavayyaa meliyyavayyaa chaala nammithi karunaasaalivayyaa
4. Mantivaada ne mantivaada nannonti veedakennatikaina ninnantuvaada ne nennatikaina ninnantuvaada
5. Saanthiparachu nanu saanthiparachu nee saanthamiduchu naa sonthamagudhanuka chenthanunchu$keerthana$),
    ($keerthana$ఆత్మ వంచన$keerthana$, $keerthana$Purushotham Chowdhary$keerthana$, $keerthana$Worship$keerthana$, $keerthana$ఎరిగి ఎరిగి చెడిపోతివి మనసా ఇక నీ దిక్కెవ్వరు చెప్పుమా
దురితంబిది సచ్చరితంబిది యని ఎరుక సరకుగొనకేమియు నీ
1. ఇది దేవుని దయ ఇది క్రీస్తుని ప్రియమిది విమలాత్ముని గుణమనుచు ఏదలో ననుభవమెరిగి మరల దుర్మదమున దుష్కృత పదమున బడితివి
2. సకలము చూచెడు దేవుని కంటికి చాటుగ జరిగెడు పని ఏది ఇక చెవు గుసగుసలెల్లను దిక్కుల పర్కటము జేసెడు ప్రభువున్నాడని
3. ఎన్ని మార్లు సిలువను వేయుచు ప్రభు యేసుని వెతబడ జేసెదవు తిన్నని మార్గము తెలిసియుండి నీ కన్నుల గంతలు గట్టితి వయ్యో
4. గద్దించెడు మనసాక్షికి గడగడలాడక పోతివి నీవు హద్దు మీరి దైవాజ్ఞలు ద్రోయుచు నెద్దులాగు పరుగెత్తితి వయ్యో
5. పలు విధ సోధన బాధలలో ఘన ప్రభు క్రీస్తుదే నీ దిక్కనుచో తాలుచు పశ్చాత్తాపము పడి ఇక చాలించుము కలుషపు యత్నంబు
6. అపరిమిత దయా శాంతులు గల ప్రభువనిశము కోపింపడు నీపై కృపా వాగ్దత్తము లెపుడు తలచి నీ యపవిత్రత గని హా యని ఏడ్వుము$keerthana$, $keerthana$Erigi erigi chedipothivi manasaa ika nee dhikkevvaru cheppumaa
Dhurithambidhi sachcharithambidhi yani eruka sarakugonakemiyu nee
1. Idhi Devuni dhaya idhi Kreesthuni priyamidhi vimalaathmuni gunamanuchu edhalo nanubhavamerigi marala dhurmadhamuna dushkrutha padhamuna badithivi
2. Sakalamu choochedu Devuni kantiki chaatuga jarigedu pani edhi ika chevu gusagusalellanu dhikkula parkatamu jesedu prabhuvunnaadani
3. Enni maarlu siluvanu veyuchu prabhu Yesuni vethabada jesedhavu thinnani maargamu thelisiyundi nee kannula ganthalu gattithi vayyo
4. Gaddhinchedu manasaakshiki gadagadalaadaka pothivi neevu hadhdhu meeri dhaivaajnalu dhroyuchu neddhulaagu parugeththithi vayyo
5. Palu vidha sodhana baadhalalo ghana prabhu Kreesthudhe nee dhikkanucho thaaluchu paschaaththaapamu padi ika chaalinchumu kalushapu yathnambu
6. Aparimitha dhayaa saanthulu gala prabhuvanisamu kopimpadu neepai krupaa vaagdhatthamu lepudu thalachi nee yapavithratha gani haa yani edvumu$keerthana$),
    ($keerthana$యేసు విభుని తలచి మదిలో$keerthana$, $keerthana$David Lyton$keerthana$, $keerthana$Worship$keerthana$, $keerthana$యేసు విభుని తలచి మదిలో ద్వేషములణగింపరే మోస విశ్వ భ్రాంతులెల్ల రోసి పరిహర్షింపరే
1. కామ క్రోధ లోభ మోహ క్షమా గుణములు మానరే హేమ రీతిని దేవ కృపలో క్షేమమున్నది కానరే
2. సత్య వేద సారమెల్ల నిత్యము రుచి చూడరే సత్తలేని దురిత జాలి బొత్తిగా విడదీయరే
3. కర్త కర్తయనుచు వేడి వ్యర్థులై చెడిపోకరే స్వార్థ చర్యలెల్ల మాని కర్త యేసుని బోలరే
4. బంధు మిత్రు శత్రు నెనరు నిందు చూపబూనరే అందమైన మోక్ష విభవములందు గని హర్షింపరే
5. మోక్ష వైభవమెదలో తలచి మోసమున పడిపోదురే కక్షి సాతాను ముచ్చు వలలను హెచ్చుగా తెగగొట్టరే
6. సద్దు లేకను దేవ సేవ ముద్దుతో గొని యాడరే హద్దు మీరు విమత సాతాను శుద్ధులను త్యజియింపరే
7. బాధ చేసెడు గురుల వీడుచు బోధకుల దరి జేరరే నాధు క్రీస్తును నమ్మి మీరలు సాధులై వర్తింపరే$keerthana$, $keerthana$Yesu vibhuni thalachi madhilo dhveshamulanagimpare mosa visva bhraanthulella rosi pariharshimpare
1. Kaama krodha lobha moha kshamaa gunamulu maanare hema reethini Deva krupalo kshemamunnadhi kaanare
2. Sathya vedha saaramella nithyamu ruchi choodare satthalaeni dhuritha jaali boththigaa vidadeeyare
3. Kartha karthayanuchu vedi vyardhulai chedipokare svaardha charyalella maani Kartha Yesuni bolare
4. Bandhu mithru sathru nenaru nindhu choopaboonare andhamaina moksha vibhavamulandhu gani harshimpare
5. Moksha vaibhavamedhalo thalachi mosamuna padipodhure kakshi Saathaanu muchchu valalanu hechchugaa thegagottare
6. Saddhu lekanu Deva seva muddhutho goni yaadare hadhdhu meeru vimatha Saathaanu suddhulanu thyajiyimpare
7. Baadha chesedu gurula veeduchu bodhakula dhari jerare naadhu Kreesthunu nammi meeralu saadhulai varthimpare$keerthana$),
    ($keerthana$పాపి విలాపము$keerthana$, $keerthana$V G John Sunder Rao$keerthana$, $keerthana$Worship$keerthana$, $keerthana$ఆదరింపుము యేసువా నిన్నాశ్రయించితి నాకికన్ లేదు వేరొక ఆశ్రయంబని లెస్సగా మది నమ్మితిన్
1. నిరతముండెడు పరమ ధనమను నీతి జీవిత రీతిలో పెరుగగోరుచు నిన్ను జేరితి ప్రేమ చూపుము యేసువా
2. సత్యసంధుడ లోక బాంధవ సర్వ శాంతి సుధాకర నిత్య జీవ జలంబు లొసగుము నీతి నిధుల సజీవుడా
3. ముందు వెనుకను దుష్ట శక్తుల మూక నన్నరికట్టగన్ బంధితుండనైతి నా పద్బాంధవ విడిపించుమా
4. పరమ పురమున కరుగనేరని పాల సుదనో రక్షకా కరుణతో నా మొరను గైకొని కలుషముల నెడబాపవే
5. పరమ ధాముడవని ఎరిగి నీ శరణు వేడితి నో ప్రభో తనువు విడిచిన వేళలో నీ తలుపు నాకై తెరువుమా$keerthana$, $keerthana$Aadharimpumu Yesuvaa ninnaasrayinchithi naakikan ledhu veroka aasrayambani lessagaa madhi nammithin
1. Nirathamundedu parama dhanamanu neethi jeevitha reethilo perugagoruchu ninnu jerithi prema choopumu Yesuvaa
2. Sathyasandhuda loka baandhava sarva saanthi sudhaakara nithya jeeva jalambhu losagumu neethi nidhula sajeevudaa
3. Mundhu venukanu dushta sakthula mooka nannarikattagan bandhithundanaithi naa padbhaandhava vidipinchumaa
4. Parama puramuna karuganerani paala sudhano Rakshakaa karunatho naa moranu gaikoni kalushamula nedabaapave
5. Parama dhaamudavani erigi nee saranu vedithi no prabho thanuvu vidichina velalo nee thalupu naakai theruvumaa$keerthana$),
    ($keerthana$క్రీస్తు మోక్ష మార్గము$keerthana$, $keerthana$Mikkili Samuel$keerthana$, $keerthana$Worship$keerthana$, $keerthana$శరణు నా యేసు ప్రభువా నీవేగా పరలోకమునకు త్రోవ కరుణతో నన్ను గావ నీ కన్న కర్త యెవ్వడు యేసువా
1. పర సుఖము విడిచి నావు కన్యక మరియ గర్భమున నీవు ధరణి నుదయించి నావు నీ కన్న దాత యెవ్వడు యేసువా
2. పాప భారము క్రిందను పడి యున్న పాపాత్ముల నెల్లను చేపట్టి రక్షింపగా నీ కన్న శ్రేష్ఠుడెవ్వడు యేసువా
3. మరణమై లేచి నావు జీవింప మార్గంబు చూపినావు పరమహిమ చూపినావు నీ కన్న ప్రభుడెవ్వడు యేసువా$keerthana$, $keerthana$Saranu naa Yesu prabhuvaa neevegaa paralokamunaku throava karunatho nannu gaava nee kanna kartha yevvadu Yesuvaa
1. Para sukhamu vidichi naavu kanyaka Mariya garbhamuna neevu dharani nudhayinchi naavu nee kanna dhaatha yevvadu Yesuvaa
2. Paapa bhaaramu krindhanu padi yunna paapaathmula nellanu chepatti rakshimpagaa nee kanna sreshtudevvadu Yesuvaa
3. Maranamai lechi naavu jeevimpa maargambu choopinaavu paramahima choopinaavu nee kanna prabhudevvadu Yesuvaa$keerthana$),
    ($keerthana$క్రైస్తవ పశ్చాత్తాపము$keerthana$, $keerthana$Andhra Kraisthava Keerthanalu$keerthana$, $keerthana$Worship$keerthana$, $keerthana$రావయ్య యేసునాధా మా రక్షణ మార్గము నీ సేవ చేయ మమ్ము చేయి పట్టుటకు
హద్దు లేక మేము ఇల మొద్దులమై యుంటిమి మా కొద్ది బుద్ధులన్ని దిద్ది రక్షింపను
నిండు వేడుకతోను మమ్ము బెండు వడక చేసి మా గండంబులన్నియు ఖండించుటకు
మేరలేని పాపము మాకు భారమైన మోపు నీవు దూరంబుగా జేసి దారి చూపుటకు
పాపులమయ్య మేము పరమ తండ్రిని గానాను మా పాపంబులన్నియు పారదోలుటకు
అందమైన నీదు పరమానంద పురమందు మేమందరము చేరి ఆనందించుటకు$keerthana$, $keerthana$Raavayya Yesunaadhaa maa rakshana maargamu nee seva cheya mammu cheyi pattutaku
Haddhu leka memu ila moddhulamai yuntimi maa koddhi buddhulanni dhiddhi rakshimpanu
Nindu vedukathonu mammu bendu vadaka chesi maa gandambulanniyu khandinchutaku
Meralaeni paapamu maaku bhaaramaina mopu neevu dhoorambugaa jesi dhaari chooputaku
Paapulamayya memu parama Thandrini gaanaanu maa paapambulanniyu paaradholutaku
Andhamaina needhu paramaanandha puramandhu memandharamu cheri aanandhinchutaku$keerthana$),
    ($keerthana$ఏ ముఖంబుతోడ వత్తు$keerthana$, $keerthana$Jonnakuti Dhevadhanam$keerthana$, $keerthana$Worship$keerthana$, $keerthana$ఏ ముఖంబుతోడ వత్తు యేసు నాధ నీదు మ్రోల కావరించి నిన్ను మరిచి ఏకమైతి పామరులతో నేది దారి నిన్ను జేర నేమో తెలియదాయెను
1. నీచ పాప వర్తనంబు పేచు మెల్ల బాపి ముందు కాచి పెంచి నియమ నిష్ఠలాచరణము నిలుపు కొరకు దోష భారమెల్ల బాప బూచి నీదే నిజముగా
2. తుట్ట తుదకు నిన్ను జేర గట్టి నాడన్ గంకణమును వట్టి మాట కాదు నిజము పట్టి నడుపు పరమ పురికి పట్టుకొనుము నాదు చేయి మట్టి పాలు కాక మునుపే$keerthana$, $keerthana$E mukhambuthoda vatthu Yesu naadha needhu mrola kaavarinchi ninnu marichi ekamaithi paamarulatho nedhi dhaari ninnu jera nemo theliyadhaayenu
1. Neecha paapa varthanambu pechu mella baapi mundhu kaachi penchi niyama nishtalaacharanamu nilupu koraku dosha bhaaramella baapa boochi needhe nijamugaa
2. Thutta thudhaku ninnu jera gatti naadan gankanamunu vatti maata kaadhu nijamu patti nadupu parama puriki pattukonumu naadhu cheyi matti paalu kaaka munupe$keerthana$),
    ($keerthana$పాపి మరలుట$keerthana$, $keerthana$Mangamuri Devadasu$keerthana$, $keerthana$Worship$keerthana$, $keerthana$నన్ను దిద్దుము చిన్న ప్రాయము సన్నుతుండగు నాయనా నీవు కన్న తండ్రివనుచు నేను నిన్ను చేరితి నాయనా
1. దూరమునకు పోయి నీ దరి చేరనైతిని నాయనా నేను కారు మూర్ఖపు పిల్లనై కారడవి తిరిగితి నాయనా
2. మంచి మార్గము లేదు నాలో మరణపాత్రుండ నాయనా నేను వంచితుండనైతిని ప్రపంచమందున నాయనా
3. చాల మారులు తప్పిపోతిని మేలు గానక నాయనా నా చాల మొరల నాలకించుము జాలి గల నా నాయనా
4. జ్ఞానమంతయు పాడు చేసి కాననైతిని నాయనా నీవు జ్ఞానము గల తండ్రివంచు జ్ఞప్తి వచ్చెను నాయనా
5. కొద్ది నరుడను దిద్ది నను నీ యొద్ద చేర్చుము నాయనా నీ యొద్ద చేర్చి బుద్ధి చెప్పుము మొద్దునైతిని నాయనా
6. ఎక్కడను నీ వంటి మార్గము నెరుగనైతిని నాయనా నీ రెక్క చాటున నన్ను చేర్చి చక్కపరచుము నాయనా
7. శత్రువగు సాతాను నన్ను మిత్రు చేయను నాయనా ఎన్నో సూత్రములు కల్పించెను నా నేత్రములకో నాయనా
8. వాసిగా నే పాప లోకపు వాసుడనో నాయనా నీ దాసులలో నొకనిగా నను చేసి కావుము నాయనా$keerthana$, $keerthana$Nannu dhiddhumu chinna praayamu sannuthundagu naayanaa neevu kanna thandrivanuchu nenu ninnu cherithi naayanaa
1. Dhooramunaku poyi nee dhari cheranaithini naayanaa nenu kaaru moorkhapu pillanai kaaradavi thirigithi naayanaa
2. Manchi maargamu ledhu naalo maranapaathrunda naayanaa nenu vanchithundanaithini prapanchamandhuna naayanaa
3. Chaala maarulu thappipothini melu gaanaka naayanaa naa chaala morala naalakinchumu jaali gala naa naayanaa
4. Jnaanamantayu paadu chesi kaananaithini naayanaa neevu jnaanamugala thandrivanchu jnapthi vachchenu naayanaa
5. Koddhi narudanu dhiddhi nanu nee yoddha cherchumu naayanaa nee yoddha cherchi buddhi cheppumu moddhunaithini naayanaa
6. Ekkadanu nee vanti maargamu neruganaithini naayanaa nee rekka chaatuna nannu cherchi chakkaparachumu naayanaa
7. Sathruvagu Saathaanu nannu mithru cheyanu naayanaa enno soothramulu kalpinchenu naa nethramulako naayanaa
8. Vaasigaa ne paapa lokapu vaasudano naayanaa nee dhaasulalo nokanigaa nanu chesi kaavumu naayanaa$keerthana$),
    ($keerthana$క్రీస్తును నమ్ముట$keerthana$, $keerthana$Burra Reddy$keerthana$, $keerthana$Worship$keerthana$, $keerthana$నమ్మితి నయ్యా యేసయ్యా నీ పాదములే నమ్మితి నయ్యా యేసయ్యా నమ్మితి నయ్యా నా నెమ్మదిలో నిన్ను నిమ్ముగ కృప నాపై కుమ్మరించుము వేగ
1. పాప భారమనెడు మోపు మోయగ లేక కావు నీవే యని నీ దాపు జేరిన నేను
2. ఆపత్కాలము నందు ప్రాపు నీవని వేడ కాపాడి రక్షించు కరుణా సముద్రుడా
3. ఎన్ని తప్పులు నాలో నున్న నీ దయ చేత మన్నించు రక్షించు మహిత దేవ కుమార
4. దాసుని మొర నీవు వేసారక విని వాసిగా రక్షించు పరమ జనక నన్ను$keerthana$, $keerthana$Nammithi nayyaa Yesayyaa nee paadhamule nammithi nayyaa Yesayyaa nammithi nayyaa naa nemmadhilo ninnu nimmuga krupa naapai kummarinchumu vega
1. Paapa bhaaramanedu mopu moyaga leka kaavu neeve yani nee dhaapu jerina nenu
2. Aapathkaalamu nandhu praapu neevani veda kaapaadi rakshinchu karunaa samudhrudaa
3. Enni thappulu naalo nunna nee dhaya chetha manninchu rakshinchu mahitha Deva kumaara
4. Dhaasuni mora neevu vesaaraka vini vaasigaa rakshinchu parama janaka nannu$keerthana$),
    ($keerthana$పశ్చాత్తాప గీతి$keerthana$, $keerthana$Mallela David$keerthana$, $keerthana$Worship$keerthana$, $keerthana$దేవా నీవు నన్ను పరిశోధించి బాగుగ తెలిసికొంటివి నీవెరుగుదువు నేను కూర్చుండుటయును నే లేచుటయును
1. నాకు తలపులు పుట్టినప్పుడే నా మనస్సు గ్రహించినాడవు ప్రాకటంబుగ నా నడక నా పడకను పరిశీలించితివి
2. నీకు నా సమస్త చర్యల నిజము తెలియును మాట నాల్కకు రాక పూర్వము దేవా స్వరము పూర్తిగా నీకే తెలియును
3. నా వెనుకను ముందు నుండి నన్ను నావరించి నీ చెయ్యి నీవు నాపై నుంచితివి నా మది కది కేవలమందదు
5. ఏను వేకువ తెక్కలను ధరియించి కడలిలో నున్న నీ చేయి మానక నడిపించు నీ కుడి చేయియు మరి నను గైకొను
8. నిక్కముగ దేవా నీ తలపులెక్కువ ప్రియమగును నాకును లెక్కకు నెక్కువౌ$keerthana$, $keerthana$Devaa neevu nannu parisodhinchi baaguga thelisikontivi neeverugudhuvu nenu koorchundutayunu ne lechutayunu
1. Naaku thalapulu puttinappude naa manassu grahinchinaadavu praakatambuga naa nadaka naa padakanu pariseelinchithivi
2. Neeku naa samastha charyala nijamu theliyunu maata naalkaku raaka poorvamu Devaa svaramu poorthigaa neeke theliyunu
3. Naa venukanu mundhu nundi nannu naavarinchi nee cheyyi neevu naapai nunchithivi naa madhi kadhi kevalamandhadhu
5. Enu vekuva tekkalanu dhariyinchi kadalilo nunna nee cheyi maanaka nadipinchu nee kudi cheyiyu mari nanu gaikonu
8. Nikkamuga Devaa nee thalapulekkuva priyamagunu naakunu lekkaku nekkuvow$keerthana$),
    ($keerthana$పశ్చాత్తాపముతోనే పరమ భాగ్యము$keerthana$, $keerthana$V.Venkataswamy$keerthana$, $keerthana$Worship$keerthana$, $keerthana$పాప పశ్చాత్తాపమొందని వారికి పరమ భాగ్యమేద నబ్బునే మనసా పాపాత్ములకు యేసు పరమండలము నుండి భూమధ్యమునకు దా వచ్చెను పాపిష్ఠుల రమ్మని పిలిచెను నా ప్రాపు గోరుమని చెప్పెను మనసా
1. ధైర్యమొంది నన్ను తలచిన వారికి పూర్వ జ్ఞానమొన గూర్తును దుర్భావమెల్లను విడదీతును యేసు వారి యాజ్ఞ యని అనియెను మనసా
2. బలపాడి నాదు నామము గొన్న వారికి ఇల బాంధవుల వైరమందును సర్వ కుల జన్ముల క్రోధమందును స్నేహితుల యెడబాటులు గల్గును మనసా
3. అడిగిన వారికి నొసగెదననుచును కడు మోదమున నాజ్ఞాపించెను తట్టు తట్టుడని బోధించెను విప్పి విడబడునని ప్రేమించెను మనసా
4. దోషములన్నియు యేసు నాధుడు తా మోసికొని సమ్మతించెను సిలువ వేసిన వారిని దీవించెను మోక్ష వాస సాధనమని తెల్పెను మనసా$keerthana$, $keerthana$Paapa paschaaththaapamondhani vaariki parama bhaagyamedha nabbune manasaa paapaathmulaku Yesu paramandalamu nundi bhoomadhyamunaku dhaa vachchenu paapishtula rammani pilichenu naa praapu gorumani cheppenu manasaa
1. Dhairyamondhi nannu thalachina vaariki poorva jnaanamona goorthunu dhurbhaavamellanu vidadeethunu Yesu vaari yaajna yani aniyenu manasaa
2. Balapaadi naadhu naamamu gonna vaariki ila baandhavula vairamandhunu sarva kula janmula krodhamandhunu snehithula yedabaatulu galgunu manasaa
3. Adigina vaariki nosagedhananuchunu kadu modhamuna naajnaapinchenu thattu thattudani bodhinchenu vippi vidabadunani preminchenu manasaa
4. Doshamulanniyu Yesu naadhudu thaa mosikoni sammathinchenu siluva vesina vaarini dheevinchenu moksha vaasa saadhanamani thelpenu manasaa$keerthana$),
    ($keerthana$క్షమాపణ వేడుట$keerthana$, $keerthana$Siripurapu Krupanandhamu$keerthana$, $keerthana$Worship$keerthana$, $keerthana$పాపిని కృప జూపవయ్యా దాపు జేరితిని యేసయ్యా పాప భారము క్రింద శ్రమపడి క్రుంగి యున్నాను యేసయ్యా
1. వేష భాషలతోడ నిండి మోసపోయితిని యేసయ్యా దోసి లొగ్గి నిను చేరితి దాసునిగ బ్రోవు యేసయ్యా
2. నీతిలేని నాదు జీవిత మేలనికనయ్యా యేసయ్యా నీతి గరపి బ్రోవుమయ్యా నీతి నిధవయ్యా యేసయ్యా
3. నీదు సిలువ లోని ప్రేమ నెంచ తరమౌనా యేసయ్యా నాదు కలుషమంత బాపి కనికరింపుమా యేసయ్యా
4. నీదు రక్త ధారలే ఇల పాపికాశ్రయము యేసయ్యా నీతిమంతుల జేయుమయ్యా నీతి సూర్యుండా యేసయ్యా
7. పరమ రక్షక నీదు ప్రేమ నెరుగ తరమౌనా యేసయ్యా పరులమైన మమ్ము బ్రోవ వేచి యున్నావా యేసయ్యా
8. నాదు హృదయము నీదే సుమ్మా నీవే గైకొనుమా యేసయ్యా శుద్ధ హృదయము జేసి నను నీ సుతునిగా జేయు యేసయ్యా$keerthana$, $keerthana$Paapini krupa joopavayyaa dhaapu jerithini Yesayyaa paapa bhaaramu krindha sramapadi krungi yunnaanu Yesayyaa
1. Vesha bhaashalathoda nindi mosapoyithini Yesayyaa dhosi loggi ninu cherithi dhaasuniga brovu Yesayyaa
2. Neethilaeni naadhu jeevitha melani kanayyaa Yesayyaa neethi garapi brovumayyaa neethi nidhavayyaa Yesayyaa
3. Needhu siluva loni prema nencha tharamounaa Yesayyaa naadhu kalushamantha baapi kanikarimpumaa Yesayyaa
4. Needhu raktha dhaarale ila paapikaasrayamu Yesayyaa neethimanthula jeyumayyaa neethi sooryundaa Yesayyaa
7. Parama rakshaka needhu prema neruga tharamounaa Yesayyaa parulamaina mammu brova vechi yunnaavaa Yesayyaa
8. Naadhu hrudhayamu needhe summaa neeve gaikonumaa Yesayyaa suddha hrudhayamu jesi nanu nee suthunigaa jeyu Yesayyaa$keerthana$),
    ($keerthana$పాపమును విసర్జించుట$keerthana$, $keerthana$Andhra Kraisthava Keerthanalu$keerthana$, $keerthana$Worship$keerthana$, $keerthana$ఖండించవలెను దుర్గుణములు ఖండించవలెను ఖండించవలె పాపముండ జూచి యేసు నంద జేరి మన గుండె పదిలము చేసి
1. అంధత్వమునను రక్షణ మార్గమందు జేరకయు ఎందెందు జూచిన సందులేక పాపమందు మునిగి నరులా నందమొందక చెదిరి
2. ఎందుకీ భ్రమలు నీ యందుండు సందేహము వీడు పొందుగ యేసు సంబంధుడవై యున్న నందమైన మోక్షమందు జేరుట కొరకు
3. బెదరక నీవు సాతానుని నెదిరించవలెను కుదురుగ నీ యేసు చదరున జేరిన వదరు బోతులెల్ల నెదురాడలేరింక
4. ఆశింపబోకు లోక భోగములు మోసమై యుండు వాసిగ యేసుని దాసుడవై యున్న గాసి జెందక మోక్ష దాసుడవౌదువు$keerthana$, $keerthana$Khandinchavalenu dhurgunamulu khandinchavalenu khandinchavale paapamunda joochi Yesu nandha jeri mana gunde padhilamu chesi
1. Andhathvamunanu rakshana maargamandhu jerakayu endhendhu joochina sandhulaeka paapamandhu munigi narulaa nandhamondhaka chedhiri
2. Endhukee bhramalu nee yandhundhu sandhehamu veedu pondhuga Yesu sambandhudavai yunna nandhamaina mokshamandhu jeruta koraku
3. Bedharaka neevu Saathaanuni nedhirinchavalenu kudhuruga nee Yesu chadharuna jerina vadharu bothulella nedhuraadalerinka
4. Aasimpaboku loka bhogamulu mosamai yundu vaasiga Yesuni dhaasudavai yunna gaasi jendhaka moksha dhaasudavowdhuvu$keerthana$),
    ($keerthana$సాక్ష్యమిచ్చెద$keerthana$, $keerthana$Mallela David$keerthana$, $keerthana$Worship$keerthana$, $keerthana$సాక్ష్యమిచ్చెద – మన స్వామి యేసు దేవుడంచు
సాక్ష్యమనగా కనిన వినిన సంగతులను తెలుపుటయే
సాక్ష్యమిచ్చు కొరకు నన్ను స్వామి రక్షించెనంచు
సాక్ష్యమిచ్చెద

దిక్కు దెసయు లేని నన్ను దేవుడెంతో కనికరించి
మక్కువతో నాకు నెట్లు మనశ్శాంతి నిచ్చి నాడో
సాక్ష్యమిచ్చెద

పల్లెటూళ్ల జనుల రక్షణ భారము నా పైన గలదు
పిల్లలకును పెద్దలకును ప్రేమతో నా స్వానుభవము
సాక్ష్యమిచ్చెద

బోధ చేయలేను వాదములకు పోను నా కదేల
నాదు దేశు ప్రభుని గూర్చి నాకు తెలిసినంత వరకు
సాక్ష్యమిచ్చెద

పాపులకును మిత్రుడంచు ప్రాణమొసగి లేచెనంచు
పాపముల క్షమించునంచు ప్రభుని విశ్వసించుడంచు
సాక్ష్యమిచ్చెద

చోరులైన జారుల నాచారులైన నెవ్వరైన
ఘోర పాపులైన క్రీస్తు కూర్మితో రక్షించునంచు
సాక్ష్యమిచ్చెద

పరమత దూషణములేల పరిహసించి పలుకుటేల
ఇరుగు పొరుగు వారి కెల్ల యేసు క్రీస్తు దేవుడంచు
సాక్ష్యమిచ్చెద

ఎల్లకాలమూరకుండ నేల ఆత్మశాంతి లేక
తల్లడిల్లు వారలకును తండ్రి కుమారాత్మ పేర
సాక్ష్యమిచ్చెద$keerthana$, $keerthana$Saakshyamichcheda – mana Swaami Yesu Devudanchu
Saakshyamanaga kanina vinina sangathulanu theluputaye
Saakshyamichchu koraku nannu Swaami rakshinchenanchu
Saakshyamichcheda

Dhikku dhesayu leni nannu Devudentho kanikarinchi
Makkuvatho naaku netlu manassaanthi nichchi naado
Saakshyamichcheda

Palletulla janula rakshana bhaaramu naa paina galadhu
Pillalakunu peddhalakunu premitho naa svaanubhavamu
Saakshyamichcheda

Bodha cheyalaenu vaadhamulaku poanu naa kadhela
Naadhu Desu Prabhuni goorchi naaku thelisinantha varaku
Saakshyamichcheda

Paapulakunu mithrudanchu praanamosagi lechenanchu
Paapamula kshaminchunanchu Prabhuni visvasinchudanchu
Saakshyamichcheda

Chorulaina jaarula naachaarulaina nevvaraina
Ghora paapulaina Kreesthu koormitho rakshinchunanchu
Saakshyamichcheda

Paramatha dooshanamulela parihasinchi palukutela
Irugu porugu vaari kella Yesu Kreesthu Devudanchu
Saakshyamichcheda

Ella kaalamoorakunda nela aathma saanthi leka
Thalladillu vaaralakunu Thandri Kumaaraathma pera
Saakshyamichcheda$keerthana$),
    ($keerthana$ఇతరుల సాక్ష్యము$keerthana$, $keerthana$Purushoatham Chowdhary$keerthana$, $keerthana$Worship$keerthana$, $keerthana$ఇతరుల సాక్ష్యము ఎంతో గలిగియున్న
మరి సాక్ష్యమే మంచిది
మృతి బొంది లేచియు నతి మోక్షరాజ్యాధి
పతియై యున్న యేసు ప్రభువే మా విభుడైన
ఇతరుల సాక్ష్యము

1. గురి సిలువ దేశ మాకు స్థిరమై నిలిచియున్న
దురితము తల యెత్తునే
మరి యేసు ప్రక్కలో చోర బారి యందున్న
కరుణారసము గ్రోలు తెరిగియుండిన చాలు
ఇతరుల సాక్ష్యము

2. బెదరించి సాతాను కదలింప లేనట్టి
కుదురైన విశ్వాసము
బొదలుచు మాలో నింపొదవు చుండిన చాలు
మదిలో నెమ్మది యిచ్చు మా యేసు కృప కల్గ
ఇతరుల సాక్ష్యము$keerthana$, $keerthana$Itharula saakshyamu entho galigiyunna
Mari saakshyame manchidhi
Mruthi bondhi lechiyu nathi moksha raajyaadhi
Pathiyai yunna Yesu Prabhuve maa vibhudaina
Itharula saakshyamu

1. Guri siluva dhesa maaku sthiramai nilichiyunna
Dhurithamu thala yeththune
Mari Yesu prakkalo chora baari yandhunna
Karunaarasamu grolu therigiyundina chaalu
Itharula saakshyamu

2. Bedharinchi Saathaanu kadhalimpa lenatti
Kudhuraina visvaasamu
Bodhaluchu maalo nimpodhavu chundina chaalu
Madhilo nemmadhi yichchu maa Yesu krupa kalga
Itharula saakshyamu$keerthana$),
    ($keerthana$సిలువ సైనికులారా$keerthana$, $keerthana$G. Muniswami$keerthana$, $keerthana$Worship$keerthana$, $keerthana$సిలువ సైనికులారా నిలువండి వడి లేచి
బలుడు యేసు క్రీస్తు ప్రభు దయ జయమౌను
సిలువ సైనికులారా

1. రారాజు పంపున రణము చేయగ బూని
ధీరులై నిలువుడి దినము శత్రుల గెల్వ
సిలువ సైనికులారా

2. అతడు నిజ ధ్వజమత్యున్నతి నొంద
ప్రతి వీరుని గెల్చు వరకు సేనల నడుపు
సిలువ సైనికులారా

3. మీ స్వీయ బలమున మీ రానుకొనకయే
మీ స్వామి బలమును మీరు నమ్మి గెలువ
సిలువ సైనికులారా

4. శత సహస్రములైన శత్రుల నెదిరించి
సతతము ప్రభు సేవ సల్పి ధైర్యము నొంది
సిలువ సైనికులారా

5. దేవుడు ఒసగునట్టి దివ్య కవచము దాల్చి
భావ ప్రార్థనాసి బట్టి యుద్ధము చేయ
సిలువ సైనికులారా

6. జయశీలురగు వారు చారు కిరీటమంది
జయశాలి క్రీస్తు దయ జనెదరు సద్గతికి
సిలువ సైనికులారా$keerthana$, $keerthana$Siluva sainikulaaraa niluvandi vadi lechi
Baludu Yesu Kreesthu Prabhu dhaya jayamaunu
Siluva sainikulaaraa

1. Raaraaju pampuna ranamu cheyaga booni
Dheerulai niluvudi dhinamu sathrula gelva
Siluva sainikulaaraa

2. Athadu nija dhvajamathyunnathi nondha
Prathi veeruni gelchu varaku senala nadupu
Siluva sainikulaaraa

3. Mee sveeya balamuna mee raanukonakaye
Mee Swaami balamunu meeru nammi geluva
Siluva sainikulaaraa

4. Satha sahasramulaina sathrula nedhirinchi
Sathathamu Prabhu seva salpi dhairyamu nondhi
Siluva sainikulaaraa

5. Devudu osagunatti dhivya kavachamu dhaalchi
Bhaava praardhanaasi batti yudhdhamu cheya
Siluva sainikulaaraa

6. Jayaseeluragu vaaru chaaru kireetamandhi
Jayasaali Kreesthu dhaya janedharu sadhgathiki
Siluva sainikulaaraa$keerthana$),
    ($keerthana$వీరులమయ్యా$keerthana$, $keerthana$A. Jakharyaa$keerthana$, $keerthana$Worship$keerthana$, $keerthana$వీరులమయ్యా జయ వీరులమయ్యా మా
వైరి జంప యుద్ధమాడు శూరులమయ్యా
వీరులమయ్యా

1. మాంస లోక పిశాచి హింస పరచిన మము
ధ్వంసము చేయ పైబడిన ధ్వజము విడమయ్యా
వీరులమయ్యా

2. పరమ గురువగు యేసు ప్రభువు నాజ్ఞను బహు
త్వరగా ప్రజకు బయలు పరచు భటులమేమయ్యా
వీరులమయ్యా

3. అతి దుష్ట ద్రోహులు మము వెతల బెట్టిన నీ
క్షితి సువార్త కొకింత సిగ్గు పడమయ్యా
వీరులమయ్యా

4. భూలోక నాథులు చాలా పోరు సల్పిన మా
వేలుపునకు ప్రాణమైన బెట్టు వారము
వీరులమయ్యా$keerthana$, $keerthana$Veerulamaayaa jaya veerulamaayaa maa
Vairi jampa yudhdhamaadu soorulamaayaa
Veerulamaayaa

1. Maamsa loka pisaachi himsa parachina mamu
Dhvamsamu cheya paibadina dhvajamu vidamaayaa
Veerulamaayaa

2. Parama guruvagu Yesu Prabhuvu naajnanu bahu
Thvaragaa prajaku bayalu parachu bhatulameemayaa
Veerulamaayaa

3. Athi dhushta dhrohulu mamu vethala bettina nee
Kshithi suvaartha kokintha siggu padamaayaa
Veerulamaayaa

4. Bhooloka naadhulu chaalaa poru salpina maa
Velupunaku praanamaina bettu vaaramu
Veerulamaayaa$keerthana$),
    ($keerthana$యేసు క్రీస్తు మతస్థుడనగా$keerthana$, $keerthana$Medikayala Sadhuvu$keerthana$, $keerthana$Worship$keerthana$, $keerthana$యేసు క్రీస్తు మతస్థుడనగా నెరిగి మనుడీ జగము లోపల
వాసిగా ప్రభు యేసు దాసులే పరము నందు నివాసులగుదురు
యేసు క్రీస్తు మతస్థు

1. యేసు క్రీస్తుని నమ్మి యాయన దాసుడై వర్తించు నాతడే
భాసురంబుగ క్రైస్తవుండని ప్రాకటంబుగ పరగుచుండును
యేసు క్రీస్తు మతస్థు

2. ఎల్ల సమయములందు ధాత్రిని యేసు నడతల జూచి నడచుచు
ఉల్లమున రక్షకుని దాల్చిన నోర్పరియే క్రైస్తవుడు సుమ్ము
యేసు క్రీస్తు మతస్థు

3. క్రీస్తు నన్ను గొనెను గావున క్రీస్తు వాడను నేనటంచును
క్రైస్తవుండు గొల్చు నాతని వాస్తవమ్ముగ నాత్మ తనువుల
యేసు క్రీస్తు మతస్థు

5. క్షయము లేనిది శుద్ధమైనది వ్యయము లేనిది నిత్యమైనది
దయను యేసు ఒసంగు భాగ్యము తప్పకుండ క్రైస్తవులకును
యేసు క్రీస్తు మతస్థు$keerthana$, $keerthana$Yesu Kreesthu mathasthudanagaa nerigi manudee jagamu lopala
Vaasigaa Prabhu Yesu dhaasule paramu nandhu nivaasulagudhuru
Yesu Kreesthu mathasthu

1. Yesu Kreesthuni nammi yaayana dhaasudai varthinchu naathade
Bhaasurambuga Kraisthavundani praakatambuga paraguchundunu
Yesu Kreesthu mathasthu

2. Ella samayamulandhu dhaathrini Yesu nadathala joochi nadachuchu
Ullamuna Rakshakuni dhaalchina norpariye Kraisthavudu summu
Yesu Kreesthu mathasthu

3. Kreesthu nannu gonenu gaavuna Kreesthu vaadanu nenatanchunu
Kraisthavundu golchu naathani vaasthavammuga naathma thanuvula
Yesu Kreesthu mathasthu

5. Kshayamu lenidhi sudhdhamainadhi vyayamu lenidhi nithyamainadhi
Dhayanu Yesu osangu bhaagyamu thappakunda Kraisthavulakunu
Yesu Kreesthu mathasthu$keerthana$),
    ($keerthana$యేసు ప్రభుకై సాక్షులు$keerthana$, $keerthana$Chetty Bhaanu Murthy$keerthana$, $keerthana$Worship$keerthana$, $keerthana$యేసు ప్రభుకై సాక్షులెవరెవరో ఎవ్వరెవ్వరో యని ఆశతో ప్రభు వడుగుచున్నాడు
యేసు కొరకై నిల్చి క్రైస్తవ యువకులెల్లరు సాక్ష్యమిచ్చుచు
భాసురంబుగ క్రీస్తు నెంతో భారతీయులు ప్రస్తుతించరో
యేసు ప్రభుకై సాక్షులెవరెవరో

1. దేవ దర్శనమొంది లేలెండి ధన జనులకెల్లను దైవ ప్రేమను గూర్చి తెలుపండీ
పావనుండగు ప్రభుని బోధలు పాడి రక్షణ మార్గమెల్లను
సావధానము తోడ దెల్పరే సౌలు మారి పౌలెటాయెనో
యేసు ప్రభుకై సాక్షులెవరెవరో

2. రాయబారుల మంచు నమ్మండి రారాజు వార్తలు రేయింబవలును తెలుప లేలెండీ
పాయకుండగ యేసు తన విమలాత్మ నెప్పుడు తోడ నుంచును
పాపులెల్లరు యేసు ప్రభుని పాదములు సేవించి బ్రతుకగ
యేసు ప్రభుకై సాక్షులెవరెవరో

3. ధీరులై శుభవార్త చాటండీ దినదినము వాక్య ప్రచారమెల్లను చేయ లేలెండీ
చేయవలసినదెల్ల ప్రభువే చేయు మీహో నాత్మ రూపున
జయము మీదను జయము నిచ్చి జగతిని ధగ వెలుగ జేయగ
యేసు ప్రభుకై సాక్షులెవరెవరో$keerthana$, $keerthana$Yesu Prabhukai saakshulevarevaro evvarevvaro yani aasatho Prabhu vaduguchunnaadu
Yesu korakai nilchi Kraisthava yuvakulellaru saakshyamichchuchu
Bhaasurambuga Kreesthu nentho Bhaaratheeyulu prasthuthinchoro
Yesu Prabhukai saakshulevarevaro

1. Dheva dharsanamondhi lelendi dhana janulakellanu dhaiva premanu goorchi thelupandee
Paavanundagu Prabhuni bodhalu paadi rakshana maargamellanu
Saavadhaanamu thoda dhelpare Saulu maari Pauletaayeno
Yesu Prabhukai saakshulevarevaro

2. Raayabaarula manchu nammandi Raaraaju vaarthalu reyimbavalunu thelupa lelende
Paayakundaga Yesu thana vimalaathma neppudu thoda nunchunu
Paapulellaru Yesu Prabhuni paadhamulu sevinchi brathukaga
Yesu Prabhukai saakshulevarevaro

3. Dheerulai subhavaartha chaatandee dhinadhinamu vaakya prachaaramellanu cheya lelende
Cheyavalasinadhella Prabhuve cheyu meeho naathma roopuna
Jayamu meedhanu jayamu nichchi jagathini dhaga veluga jeyaga
Yesu Prabhukai saakshulevarevaro$keerthana$),
    ($keerthana$క్రీస్తు యోధులారా$keerthana$, $keerthana$Sabine Baring-Gould$keerthana$, $keerthana$Praise$keerthana$, $keerthana$1. క్రీస్తు యోధులారా యుద్ధమాడుడీ
క్రీస్తు సిల్వ మీరు పట్టి గెలువుడీ
మన రాజు క్రీస్తు దండు నడుపును
చూడు మాకు ముందు క్రీస్తు ధ్వజము

క్రీస్తు వీరులారా యుద్ధమాడుడీ
క్రీస్తు ధ్వజమెత్తి జయమొందుడీ

2. లోక రాజ్య కీర్తి వాడి పోవును
క్రీస్తు రాజ్యమైన నిత్యముండును
సాతానాధిపత్యము ఆగి పోవును
క్రీస్తు దివ్య సభ జయమొందును

3. ఓ జనంబులారా వచ్చి జేరుడీ
జయ కీర్తనంబు లెత్తి పాడుడీ
కీర్తి స్తుతి ఘనము ఎన్నడుండును
మన క్రీస్తు రాజు నిత్యమేలును$keerthana$, $keerthana$1. Kreesthu yodhulaaraa yudhdhamaadudee
Kreesthu silva meeru patti geluvudee
Mana Raaju Kreesthu dhandu nadupunu
Choodu maaku mundhu Kreesthu dhvajamu

Kreesthu veerulaaraa yudhdhamaadudee
Kreesthu dhvajametthi jayamondhudee

2. Loka raajya keerthi vaadi povunu
Kreesthu raajyamaina nithyamundunu
Saathaanaadhipathyamu aagi povunu
Kreesthu dhivya sabha jayamondhunu

3. O janambulaaraa vachchi jerudee
Jaya keerthanambu letthi paadudee
Keerthi sthuthi ghanamu ennadhundunu
Mana Kreesthu Raaju nithyamelunu$keerthana$),
    ($keerthana$ఓ యేసు భక్తులారా$keerthana$, $keerthana$George Duffield Jr.$keerthana$, $keerthana$Worship$keerthana$, $keerthana$1. ఓ యేసు భక్తులారా మీ రాజు ధ్వజము
గ్రహించి సాహసించి పోరాడి గెల్వుడీ
విశ్వాసులారా రండి మీ రక్షణార్థమై
ప్రయాసపడ్డ యేసు విజయమిచ్చును

2. మీ యందు అసూయ బట్టి మీ యాత్మ నాశమున్
ఎన్నండు గోరునట్టి అనేకులుందురు
మీరెల్లరు యేసు పేరు వచించి ఆయనే
సర్వాధికారి యంచు సేవింప వలెను

3. ప్రచండమైన దండు పోరాడ లేచినన్
విరోధి సతి కొద్ది మరీ తెగించుడీ
స్వకీయ శక్తి గాక శ్రీ యేసు నామమున్
స్మరించి వాని యందు విశ్వాసముంచుడీ$keerthana$, $keerthana$1. O Yesu bhakthulaaraa mee Raaju dhvajamu
Grahinchi saahasinchi poraadi gelvudee
Visvaasulaaraa randi mee rakshanaardhamai
Prayaasapadda Yesu vijayamichchunu

2. Mee yandhu asooya batti mee yaathma naasamun
Ennandu gorunatti anekulundhuru
Meerellaru Yesu peru vachinchi Aayane
Sarvaadhikaari yanchu sevimpavalenu

3. Prachandamaina dhandu poraada lechinan
Virodhi sathi kodhdhi maree theginchudee
Svakiiya sakthi gaaka Sree Yesu naamamun
Smarinchi vaani yandhu visvaasamunchudee$keerthana$),
    ($keerthana$నా ఆత్మా లెమ్ము$keerthana$, $keerthana$Panthagani Paradesi$keerthana$, $keerthana$Worship$keerthana$, $keerthana$నా ఆత్మా! లెమ్ము! సిద్ధము కమ్ము నా రాజీ బూని పాయక పోర వలెను నిజమ్ము
వేయి శరంబుల నేయుచు శత్రువ మేయత నిను పడద్రోయ తెగించెను
నా ఆత్మా! లెమ్ము!

1. వేచి ప్రార్థించి యుద్ధము సలుపు వీరాకృతి బోరుము వే జయము కలుగునని యెంచకము
ఎంచుచు ప్రతి దినమే సత బోరుచు యాచించి గురు సహాయము బొందుము
నా ఆత్మా! లెమ్ము!

2. జయము నొందితినని తలపకము సౌఖ్యమునకై సమయమపేక్షించి కూర్చుండకము
నియమిత మకుటము నీ ఒందు వరకు నిర్భర యుద్ధము నిలువదు నమ్ముము
నా ఆత్మా! లెమ్ము!

3. పోరు పోరాడు నిను మరణము దేవుని యొద్ద జేరు దనుక వీడకు రణము
శ్రీ రమ్యుని దివ్యారామంబున జేరి సుఖింపగ జేకొని నిను విను
నా ఆత్మా! లెమ్ము!$keerthana$, $keerthana$Naa aathmaa! Lemmu! Sidhdhamu kammu naa raajee booni paayaka poravalenu nijammu
Veyi sarambula neyuchu sathruva meyatha ninu padadhroya theginchenu
Naa aathmaa! Lemmu!

1. Vechi praardhinchi yudhdhamu salupu veeraakruthi borumu ve jayamu kalugunani yenchakamu
Enchuchu prathi dhiname satha boruchu yaachinchi Guru sahaayamu bondhumu
Naa aathmaa! Lemmu!

2. Jayamu nondhithinani thalapakamu soukhyamunakai samayamapekshinchi koorchundakamu
Niyamitha makutamu nee ondhu varaku nirbhara yudhdhamu niluvadhu nammumu
Naa aathmaa! Lemmu!

3. Poru poraadu ninu maranamu Devuni yoddha jeru dhanuka veedaku ranamu
Sree Ramyuni dhivyaaraamambuna jeri sukhimpaga jekoni ninu vinu
Naa aathmaa! Lemmu!$keerthana$),
    ($keerthana$లేలెమ్ము క్రైస్తవుడా$keerthana$, $keerthana$Purushoatham Chowdhary$keerthana$, $keerthana$Worship$keerthana$, $keerthana$లేలెమ్ము క్రైస్తవుడా నీలో మేల్కొని
లేలెమ్ము క్రైస్తవుడా నీలో మేల్కొని

1. విడువకు యుద్ధము నుడువక బద్ధము
యోదయుండు నీ కడ నుండును బాయడు
లేలెమ్ము క్రైస్తవుడా

2. విడువకు ధైర్యము వదలకు కవచము
సదయుడు క్రీస్తుడు సత్ఫలమిచ్చును
లేలెమ్ము క్రైస్తవుడా

3. బెదరకు మేరికి వదలకు దారిని
నది ఇది కానిది ఆత్మను పెటక
లేలెమ్ము క్రైస్తవుడా

4. ప్రార్థన సారము వర్ధిల గోరుము
సార్థక కాలము వ్యర్థము చేయక
లేలెమ్ము క్రైస్తవుడా

5. భావము లోనను దేవుని ప్రేమను
నీవది వేడుచు నెమ్మది గూడుచు
లేలెమ్ము క్రైస్తవుడా

6. యేసుని సిలువ నెదుట బెట్టుకో
మోసము నొందవు యేసుని కాపున
లేలెమ్ము క్రైస్తవుడా$keerthana$, $keerthana$Lelemmu Kraisthavudaa neelo melkoni
Lelemmu Kraisthavudaa neelo melkoni

1. Viduvaku yudhdhamu nuduvaka badhdhamu
Yodayundu nee kada nundunu baayadu
Lelemmu Kraisthavudaa

2. Viduvaku dhairyamu vadhalaku kavachamu
Sadhayudu Kreesthhudu sathphalamichchunu
Lelemmu Kraisthavudaa

3. Bedharaku meriki vadhalaku dhaarini
Nadhi idhi kaanidhi aathmanu petaka
Lelemmu Kraisthavudaa

4. Praardhana saaramu vardhila gorumu
Saardhaka kaalamu vyardhamu cheyaka
Lelemmu Kraisthavudaa

5. Bhaavamu lonanu Devuni premanu
Neevadhi veduchu nemmadhi gooduchu
Lelemmu Kraisthavudaa

6. Yesuni siluva nedhuta bettuko
Mosamu nondhavu Yesuni kaapuna
Lelemmu Kraisthavudaa$keerthana$),
    ($keerthana$ఏల చింత ఏల వంత$keerthana$, $keerthana$Maedikayala Sadhuvu$keerthana$, $keerthana$Worship$keerthana$, $keerthana$ఏల చింత ఏల వంత ఇచట నీకు క్రైస్తవా
యేసు నీదు వంతలెల్ల నెరుగుగా
ఏల చింత ఏల వంత

1. తొల్లి నీవొనర్చినట్టి దోషమెంతో జూడుమా
కల్ల గాదు యేసు క్రీస్తు చెల్ల చెదర జేసెగా
ఏల చింత ఏల వంత

2. నీకు కాలు జారినపుడు నిన్ను లేవనెత్తెగా
నీ కలుషము కడిగి వైచి నిన్ను విమలు జేసెగా
ఏల చింత ఏల వంత

3. నీకు గలుగు వ్యాధులన్నా నెవరు మీర దీర్చెగా
ప్రాకటముగ నీకు సకల పదవులిచ్చి ప్రోచెగా
ఏల చింత ఏల వంత

4. యేసు నిన్ను బాగు చేయ నిచట శ్రమలు బెట్టుగా
వాసిగాను శ్రమల యందు యేసు పజ్జ చేరుమా
ఏల చింత ఏల వంత

5. నిన్ను తల్లడిల్ల జేయు నీ విరోధులందరిన్
మున్ను తండ్రి పగిది దరిని పన్నుగాను బ్రోచెగా
ఏల చింత ఏల వంత

6. సందియంబులేల నీకు స్వర్గ నాథుడుండగా
అందమైన ఈవులిచ్చి అతడు నిన్ను బ్రోవగా
ఏల చింత ఏల వంత$keerthana$, $keerthana$Ela chintha ela vantha ichata neeku Kraisthavaa
Yesu needhu vanthalella nerugugaa
Ela chintha ela vantha

1. Tholli neevonarchinatti doshamentho joodumaa
Kalla gaadhu Yesu Kreesthu chella chedhara jesegaa
Ela chintha ela vantha

2. Neeku kaalu jaarinapudu ninnu levaneththegaa
Nee kalushamu kadigi vaichi ninnu vimalu jesegaa
Ela chintha ela vantha

3. Neeku galugu vyaadhulannaa nevaru meera dheerchegaa
Praakatamuga neeku sakala padhavulichchi prochegaa
Ela chintha ela vantha

4. Yesu ninnu baagu cheya nichata sramalu bettugaa
Vaasigaanu sramala yandhu Yesu pajja cherumaa
Ela chintha ela vantha

5. Ninnu thalladilla jeyu nee virodhulandharin
Munnu Thandri pagidhi dharini pannugaanu brochegaa
Ela chintha ela vantha

6. Sandhiyambulela neeku Svarga Naadhudundagaa
Andhamaina eevulichchi athadu ninnu brovagaa
Ela chintha ela vantha$keerthana$),
    ($keerthana$దేవా వెంబడించితి$keerthana$, $keerthana$A. B. Maasilamani$keerthana$, $keerthana$Worship$keerthana$, $keerthana$దేవా! వెంబడించితి నీ నామమున్
జీవితేశ్వర నా జీవితాశ నీవే రావే నా భాగ్యమా యేసువా
దేవా! వెంబడించితి

యేసూ! నీదు ప్రేమను నే వింటిని
భాసురంబగు నీ సిలువ నే గంటిని
యేసు వాడను నేనంటిని
దేవా! వెంబడించితి

ప్రభో! ప్రారంభించితి ప్రయాణమున్
పరలోక యెరూషలేము పురికిన్
పావనా చూపుము మార్గము
దేవా! వెంబడించితి

నాథా! ఈదలేను ఈ ప్రవాహమున్
నీ దరిన్ గాన నీ కెరటాల దాటి చే
నావికా రమ్ము నన్ బ్రోవుమా
దేవా! వెంబడించితి

స్వామీ! నీదు ప్రేమకు నే సాక్షిని
సంఘ మధున నా పొరుగు వారికి నీ
సత్య సువార్త నే చాటుదున్
దేవా! వెంబడించితి

రాజా! నీదు రాజ్యములో చేరితి
రమ్యమౌ రాజ్యమందున నన్ వాడుము
రక్షణానందము గూర్చుము
దేవా! వెంబడించితి$keerthana$, $keerthana$Dhevaa! Vembadinchithi nee naamamun
Jeevithesvara naa jeevithaasa neeve raave naa bhaagyamaa Yesuvaa
Dhevaa! Vembadinchithi

Yesoo! Needhu premanu ne vintini
Bhaasurambagu nee siluva ne gantini
Yesu vaadanu nenantini
Dhevaa! Vembadinchithi

Prabho! Praarambhinchithi prayaanamun
Paraloka Yerooshalemu purikin
Paavanaa choopumu maargamu
Dhevaa! Vembadinchithi

Naadhaa! Eedhalaenu ee pravaahamun
Nee dharin gaana nee kerataala dhaati che
Naavikaa rammu nan brovumaa
Dhevaa! Vembadinchithi

Swaamee! Needhu premaku ne saakshini
Sangha madhuna naa porugu vaariki nee
Sathya suvaartha ne chaatudhun
Dhevaa! Vembadinchithi

Raajaa! Needhu raajyamulo cherithi
Ramyamou raajyamandhuna nan vaadumu
Rakshanaanandhamu goorchumu
Dhevaa! Vembadinchithi$keerthana$),
    ($keerthana$భయమేల క్రైస్తవుండా$keerthana$, $keerthana$G. John Thaathayya$keerthana$, $keerthana$Worship$keerthana$, $keerthana$భయమేల క్రైస్తవుండా నీవిక నపజయమున బ్రతుక నేల
జయశూరుడగు ప్రభువు ఇల నీకు జయము నిచ్చుచు నుండగా
భయమేల క్రైస్తవుండా

1. భూత పీడితుల నెల్ల విడిపించు దాత మన రక్షకుండు
సాతాను వల నుండియు విడిపించి పనీతితో మనుప లేదా
భయమేల క్రైస్తవుండా

2. మరణ పాశముల నుండి లాజరును కరుణతో లేప లేదా
ధరణి మిమ్ముల నూతన బలముతో గురికి నడిపించ లేదా
భయమేల క్రైస్తవుండా

3. ద్రాక్ష రసముగ నీళ్లను మార్చిన మహిమ గల రక్షకుండు
అక్షయ సంతోషంబు ఇల మీకు దీక్షతో నివ్వ లేదా
భయమేల క్రైస్తవుండా

4. ఐదు చిన్న రొట్టెలు మరి రెండు చిన్న చేపలతోడను
ఐదు వేల మందిని బలపర్చినట్టి రక్షకుడుండగా
భయమేల క్రైస్తవుండా

5. విజయకరముగ బ్రతుకను ప్రభువుండు నిజ వాగ్దత్తములివ్వ నీ
వృజినము గెలువంగను ముదముతో నిజముగ నెరవేర్చడా
భయమేల క్రైస్తవుండా$keerthana$, $keerthana$Bhayamela Kraisthavundaa neevika napajayamuna brathuka nela
Jayasoorudagu Prabhuvu ila neeku jayamu nichchuchu nundagaa
Bhayamela Kraisthavundaa

1. Bhootha peedithula nella vidipinchu dhaatha mana Rakshakundu
Saathaanu vala nundiyu vidipinchi paneethitho manupa ledhaa
Bhayamela Kraisthavundaa

2. Marana paasamula nundi Laajarunu karunatho lepa ledhaa
Dharani mimmula noothana balamutho guriki nadipincha ledhaa
Bhayamela Kraisthavundaa

3. Dhraaksha rasamuga neellanu maarchina mahima gala Rakshakundu
Akshaya santhoshambu ila meeku dheekshatho nivva ledhaa
Bhayamela Kraisthavundaa

4. Aidhu chinna rottelu mari rendu chinna chepalathodanu
Aidhu vela mandhini balaparchinatti Rakshakudundagaa
Bhayamela Kraisthavundaa

5. Vijayakaramuga brathukanu Prabhuvundu nija vaagdhaththamulivva nee
Vrujinamu geluvanganu mudhamutho nijamuga neraverchadaa
Bhayamela Kraisthavundaa$keerthana$),
    ($keerthana$శోధనలు మీరు చోటీయవద్దు$keerthana$, $keerthana$Horatio R. Palmer$keerthana$, $keerthana$Worship$keerthana$, $keerthana$1. శోధనలు మీరు చోటీయవద్దు
ధైర్యమును వహించి పోరాటమును
సాధించెడు వారు జయించెదరు
సాతాను లొంగ పాపంబగును

యేసు శక్తిని ఓరి యెల్ల కాలము వేడు
యేసుడు ఆశతో మిమ్ము దాసి నడుపును

2. దుర్బుద్ధి కుభాష మానుండు సదా
పాపాత్ముల పొందు తప్పించుకొని
శ్రీ దేవుని పేరున్ దూషింపాయు
శ్లాఘించుచు మీరు వర్ధిల్లుడిలన్

3. జయించెడి వారు సౌందర్య ప్రభన్
చారు మకుటంబు ధరించెదరు
ప్రభుండగు యేసు నిక్కంబు నమ్ముడు
ఆయనే నిత్యంబు సాయమిచ్చును$keerthana$, $keerthana$1. Sodhanalu meeru choteeyavadhdhu
Dhairyamunu vahinchi poraatamunu
Saadhinchedu vaaru jayinchedharu
Saathaanu longa paapambagunu

Yesu sakthini ori yella kaalamu vedu
Yesudu aasatho mimmu dhaasi nadupunu

2. Dhurbudhdhi kubhaasha maanundu sadhaa
Paapaathmula pondhu thappinchukoni
Sree Devuni perun dhooshimpaayu
Slaaghinchuchu meeru vardhilludilan

3. Jayinchedi vaaru soundharya prabhan
Chaaru makutambu dharinchedharu
Prabhundagu Yesu nikkambu nammudu
Aayane nithyambu saayamichchunu$keerthana$),
    ($keerthana$నా దేవా ప్రభువా నీ చెంతను$keerthana$, $keerthana$Sarah F. Adams$keerthana$, $keerthana$Worship$keerthana$, $keerthana$1. నా దేవా ప్రభువా నీ చెంతను
సదా వసింపను నా కిష్టము
ఏవైన శ్రమలు తటస్థమైనను
నీ చెంత నుందును నా ప్రభువా

2. ప్రయాణీ ఉందను నడవిలో
నా త్రోవ చీకటి క్రమ్మినను
నిద్రించు చుండగా స్వప్నంబు నందున
నీ చెంత నుందును నా ప్రభువా

3. యాకోబు రీతిగా ఆ మెట్లను
స్వర్గంబు చేరను చూడనిమ్ము
నీ దివ్య రూపము ప్రోత్సాహ పర్చగా
నీ చెంత నుందును నా ప్రభువా

4. నే నిద్ర లేవగా నా తండ్రి నే
నీకున్ కృతజ్ఞతా చెల్లింతును
నే చావు నొందగా ఇదే నా కోరికా
నీ చెంత నుందును నా ప్రభువా$keerthana$, $keerthana$1. Naa Dhevaa Prabhuvaa nee chenthanu
Sadhaa vasimpanu naa kishtamu
Evaina sramalu thatasthamainanu
Nee chentha nundhunu naa Prabhuvaa

2. Prayaanii undanu nadavilo
Naa throva cheekati kramminanu
Nidhrinchu chundagaa svapnambu nandhuna
Nee chentha nundhunu naa Prabhuvaa

3. Yaakobu reethigaa aa metlanu
Svargambu cheranu choodanimmu
Nee dhivya roopamu prothsaaha parchagaa
Nee chentha nundhunu naa Prabhuvaa

4. Ne nidra levagaa naa Thandri ne
Neekun kruthajnathaa chellinthunu
Ne chaavu nondhagaa idhe naa korikaa
Nee chentha nundhunu naa Prabhuvaa$keerthana$),
    ($keerthana$జీవితంబు ఘోర అష్ట నష్టంబులు$keerthana$, $keerthana$Johnson Oatman Jr.$keerthana$, $keerthana$Praise$keerthana$, $keerthana$1. జీవితంబు ఘోర అష్ట నష్టంబులవరించి నిన్ను దుఃఖ పరచిన
దేవుడిచ్చినట్టి ఈవు లెంచుము నీవాశ్చర్యమొందెదవు వానికై

ఎంచుము లెక్కించుము ఈవులన్
ఎంచి చూడుము యేసు దీవెనలన్
ఎంచుము ఎంచుము ఎంచుము ఈవులన్
వింత నొందెదవు నీవు వానికై

2. చింత మానసంబు నీకు అలిగినన్
వంతచే భారంబు కలగ నీ యెదన్
సంతోషంబు తోడన్ ఎంచుము ఈవులన్
వింత నొందెదవు నీవు వానికై

3. నాశనంబు చెందు నాస్తి జూడగా
వాసిగా శ్రీ యేసు నీ కొసంగిన
భాసురంపు భాగ్యమున్ తలంపుమా
ఈ శుభభాగ్యమే గదా సదా యుండు

4. జీవితాది యందు ధైర్యమొందుము
దేవుడుండు నెల్లవారికి తోడుగా
జీవ యాత్ర యందు సాయమియ్యగన్
దేవ దూత నీకు తోడుగా నుండు$keerthana$, $keerthana$1. Jeevithambu ghora ashta nashtambulavarinchi ninnu dhukkha parachina
Devudichchinatti eevu lenchumu neevaascharyamondhedhavu vaanikai

Enchumu lekkinchumu eevulan
Enchi choodumu Yesu dheevenalan
Enchumu enchumu enchumu eevulan
Vintha nondhedhavu neevu vaanikai

2. Chintha maanasambu neeku aliginan
Vanthache bhaarambu kalaga nee yedhan
Santhoshambu thodan enchumu eevulan
Vintha nondhedhavu neevu vaanikai

3. Naasanambu chendhu naasthi joodagaa
Vaasigaa Sree Yesu nee kosangina
Bhaasurampu bhaagyamun thalampumaa
Ee subhabhaagyame gadhaa sadhaa yundu

4. Jeevithaadhi yandhu dhairyamondhumu
Devudundu nellavaariki thodugaa
Jeeva yaathra yandhu saayamiyyagan
Dheva dhootha neeku thodugaa nundu$keerthana$),
    ($keerthana$ఓ మా తండ్రి నీదు నామము$keerthana$, $keerthana$William Dason$keerthana$, $keerthana$Worship$keerthana$, $keerthana$ఓ మా తండ్రి నీదు నామము నిత్యమెంచుచుండు గాక సకల లోకము
క్షేమముగను విపులముగను జెన్ను మీరగ పరలోక ధాముడవై వెలయునట్టి
ధన్య సౌజన్య మాన్య
ఓ మా తండ్రి నీదు

1. నీ రాజ్యంబు రానిమ్ము నీదు చిత్తము నేటుగ పరలోకమందున
నే రీతిగను జేయబడునో ఈ భూలోకమందు నట్టి దారి బొంద జేయ వలెను
ధర్మ మూర్తి సత్య వర్తి
ఓ మా తండ్రి నీదు

2. నేటి యాహారంబు మాకు కరుణ జేసి నేటికిచ్చి సూటి పరచుమీ
మేటి మా విరోధి జనుల మేమెటుల క్షమింతుమటుల మాటికిని క్షమింప నీవే
మాకు వేరె లేరు సుమ్ము
ఓ మా తండ్రి నీదు

3. మమ్ము శోధనమునకు తేకుము కీడు నుండి మరల జేయు మమ్ము నేమనన్
ఇమ్మగు బల మహిమ రాజ్యమ్ములును సర్వకాలమ్ము నీవే మాదు ప్రార్థన
నమ్ము జేకొమ్ము ఆమెన్
ఓ మా తండ్రి నీదు$keerthana$, $keerthana$O maa Thandri needhu naamamu nithyamenchuchundu gaaka sakala lokamu
Kshemamuganu vipulamuganu jennu meeraga paraloka dhaamudavai velayunatti
Dhanya soujanya maanya
O maa Thandri needhu

1. Nee raajyambu raanimmu needhu chiththamu netuga paralokamandhuna
Ne reethiganu jeyabaduno ee bhoolokamandhu natti dhaari bondha jeya valenu
Dharma moorthi sathya varthi
O maa Thandri needhu

2. Neti yaahaarambu maaku karuna jesi netikichchi sooti parachumee
Meti maa virodhi janula memetula kshaminthumatula maatakini kshamimpa neeve
Maaku vere leru summu
O maa Thandri needhu

3. Mammu sodhanamunaku thekumu keedu nundi marala jeyu mammu nemanan
Immagu bala mahima raajyammulunu sarvakaalammu neeve maadhu praardhana
Nammu jekommu Aamen
O maa Thandri needhu$keerthana$),
    ($keerthana$దాసుల ప్రార్థన$keerthana$, $keerthana$Purushoatham Choudhary$keerthana$, $keerthana$Worship$keerthana$, $keerthana$దాసుల ప్రార్థన తప్పక యొసగెడు యేసు నాయకుడే మా వేల్పు
దోషములు చేయు దుర్జనుడైనను దోసిలోగ్గి పరవాసి చేయునట
దాసుల ప్రార్థన

జన రహిత స్థలమున చని వేడెడి మనుజుల ప్రార్థన వినుచుండున్
తన పాదము నమ్మిన సాధూత్తమ జనులను చూచిన సంతోసమిడునట
దాసుల ప్రార్థన

మది విశ్వాసము కూడిన ప్రార్థన సదయత వినుటకు చెవులోగ్గున్
హృదయము కనుగొని ఉచిత సమయమున కుదురుగ భక్తుల కోర్కెలిచ్చునట
దాసుల ప్రార్థన

ముదమున ఇద్దరు ముగ్గురు ఒకచో పదిలముగా తను ప్రార్థింపన్
వదలక తానట వచ్చియుందునని మృదువుగ పలికిన కృత రక్షణుడట
దాసుల ప్రార్థన$keerthana$, $keerthana$Dhaasula praardhana thappaka yosagedu Yesu Naayakude maa velpu
Doshamulu cheyu dhurjanudainanu dhosiloggi paravaasi cheyunata
Dhaasula praardhana

Jana rahitha sthalamuna chani vededi manujula praardhana vinuchundun
Thana paadhamu nammina saadhooththama janulanu choochina santhosamidunata
Dhaasula praardhana

Madhi visvaasamu koodina praardhana sadhayatha vinutaku chevuloggum
Hrudhayamu kanugoni uchitha samayamuna kudhuruga bhakthula korkelichchunata
Dhaasula praardhana

Mudhamuna iddharu mugguru okacho padhilamugaa thanu praardhimpan
Vadhalaka thaanata vachchiyundhunani mrudhuvuga palikina krutha Rakshanudata
Dhaasula praardhana$keerthana$),
    ($keerthana$పరమునందుండెడు మా పరమ జనక$keerthana$, $keerthana$Mallela David$keerthana$, $keerthana$Worship$keerthana$, $keerthana$పరమునందుండెడు మా పరమ జనక నీదు పేరు
పరిశుద్ధంబగును గాక హ్వరగను నీ రాజ్యంబు
ధరకు నరుగు దెంచు గాక పరము నందు నేలనో
ధరణి యందు నట్లు నీ చిత్తంబు నెరవేరు గాక
పరమునందుండెడు

1. మా అనుదినాహారము మాకు నేడు దయ చేయుము
మా యెడలను తప్పిదముల చేయు వారి నైచు నట్లు
మా అపరాధము క్షమించి మము శోధన లోనికి తేక
మహిని కీడు నుండి నీ సహాయమున తప్పించుము
రాజ్యమ్ము శక్తి మహిమ నెల్లప్పుడును నీవే ఆమెన్
పరమునందుండెడు$keerthana$, $keerthana$Paramunandhundedhu maa parama janaka needhu peru
Parisudhdhambagunu gaaka hvaraganu nee raajyambu
Dharaku narugu dhenchu gaaka paramu nandhu nelano
Dharani yandhu natlu nee chiththambu neraveru gaaka
Paramunandhundedhu

1. Maa anudhinaahaaramu maaku nedu dhaya cheyumu
Maa yedhalanu thappidhamula cheyu vaari naichu natlu
Maa aparaadhamu kshaminchi mamu sodhana loniki theka
Mahini keedu nundi nee sahaayamuna thappinchumu
Raajyammu sakthi mahima nellappudunu neeve Aamen
Paramunandhundedhu$keerthana$),
    ($keerthana$ఆలించు దేవా$keerthana$, $keerthana$Pulipaaka Jagannadham$keerthana$, $keerthana$Worship$keerthana$, $keerthana$ఆలించు దేవా నా మనవుల ఆలించు దేవా
ఆలించు నా దేవా అన్ని సమయంబుల
జాల గనపరచుచు చక్కని నీదయ
ఆలించు దేవా

1. సకల సత్య భాగ్య సంపద నీ యందు
వికలంబు కాకుండ వెలయు నెల్లప్పుడు
ఆలించు దేవా

2. పలుమారు నీవొసగు పరమ భాగ్యంబులు
పొలిసి పోదు నీదు కలిమి కాస్తంతైన
ఆలించు దేవా

3. నా యఘములన్నియు నా తండ్రి క్షమియించు
నీ అనుగ్రహముచే నీ సుతుని కృతమున
ఆలించు దేవా

4. నీ ఆజ్ఞలన్నియు నేను చక్కగ సల్ప
నీ యందు నమ్మిక నెగడించు మనసంబు
ఆలించు దేవా

5. నీ సేవనొనరింప నిండుగ నిల లోన
నీ సేవకుని కిమ్ము నీ శుద్ధాత్మను కృపచే
ఆలించు దేవా$keerthana$, $keerthana$Aalinchu Dhevaa naa manavula aalinchu Dhevaa
Aalinchu naa Dhevaa anni samayambula
Jaala ganaparachuchu chakkani needhaya
Aalinchu Dhevaa

1. Sakala sathya bhaagya sampadha nee yandhu
Vikalambu kaakunda velayu nellappudu
Aalinchu Dhevaa

2. Palumaaru neevosagu parama bhaagyambulu
Polisi podhu needhu kalimi kaasthanthaina
Aalinchu Dhevaa

3. Naa yaghamulanniyu naa Thandri kshamiyinchu
Nee anugrahamuche nee suthuni kruthamuna
Aalinchu Dhevaa

4. Nee aajnalanniyu nenu chakkaga salpa
Nee yandhu nammika negadhinchu manasambu
Aalinchu Dhevaa

5. Nee sevanonarimpa ninduga nila lona
Nee sevakuni kimmu nee sudhdhaathmanu krupache
Aalinchu Dhevaa$keerthana$),
    ($keerthana$దేవా సహాయము నిమ్మా$keerthana$, $keerthana$Andhra Kraisthava Keerthanalu$keerthana$, $keerthana$Worship$keerthana$, $keerthana$దేవా సహాయము నిమ్మా జీవపు టూటలు త్రావుట కిమ్మా
దేవా సహాయము నిమ్మా

1. గడియ గడియకు నెగసే నమ్ములెంతో వడిగా నాపై వచ్చే నరక బాణములు
ఎడతెగని శోధనములు నీవు పడగొట్టి వేగమే దృఢ భక్తి నిమ్మా
దేవా సహాయము నిమ్మా

2. కోటాన కోటి కష్టములు నాకు మాటి మాటికి వచ్చే మరి నీ కష్టములు
సాతాను సాధనములు నేను దాటి నీ రెక్కల చాటున నుండ
దేవా సహాయము నిమ్మా

3. దారా పుత్రులపైన భ్రమలు నన్ను సారె సారెకు నీడ్చు లోక భాగ్యములు
ఘోరమగు నాత్మకములు నన్నీ రీతి భ్రమ పెట్టు దారుని లోన
దేవా సహాయము నిమ్మా

4. మా యాయువు దినములు చెట్టు ఛాయ వలె తరుగుచు మంటి పాలౌను
చాలి నీ లోకంబు మేలు మేము పరలోక రాజ్యము చేరుట మేలు
దేవా సహాయము నిమ్మా

5. మంచి మరణంబివ్వు దేవా మమ్ము వంచించు సాతాను వల నుండి కావ
ఎంచి దూతల నంపి నావా మాకై పంచ గాయములొంద ప్రభు వచ్చి నావా
దేవా సహాయము నిమ్మా$keerthana$, $keerthana$Dhevaa sahaayamu nimmaa jeevapu toottalu thraavuta kimmaa
Dhevaa sahaayamu nimmaa

1. Gadiya gadiyaku negase nammulentho vadigaa naapai vachche naraka baanamulu
Edathegani sodhanamulu neevu padagotti vegame dhruda bhakthi nimmaa
Dhevaa sahaayamu nimmaa

2. Kotaana koti kashtamulu naaku maati maatiki vachche mari nee kashtamulu
Saathaanu saadhanamulu nenu dhaati nee rekkala chaatuna nunda
Dhevaa sahaayamu nimmaa

3. Dhaaraa puthrulapaina bhramalu nannu saare saareku needchu loka bhaagyamulu
Ghoramagu naathmakamulu nannii reethi bhrama pettu dhaaruni lona
Dhevaa sahaayamu nimmaa

4. Maa yaayuvu dhinamulu chettu chaaya vale tharuguchu manti paalaunu
Chaali nee lokambu melu memu paraloka raajyamu cheruta melu
Dhevaa sahaayamu nimmaa

5. Manchi maranambivvu Dhevaa mammu vanchinchu Saathaanu vala nundi kaava
Enchi dhoothala nampi naavaa maakai pancha gaayamulondha Prabhu vachchi naavaa
Dhevaa sahaayamu nimmaa$keerthana$),
    ($keerthana$నన్ను గన్నయ్య రావే నా యేసు$keerthana$, $keerthana$Purushoatham Choudhary$keerthana$, $keerthana$Worship$keerthana$, $keerthana$నన్ను గన్నయ్య రావే నా యేసు
నన్ను గన్నయ్య రావే నా ప్రభువా
నన్ను గన్నయ్య

ముందు నీ పాదారవిందములందు నిశ్చల భక్తి ప్రేమను
పొందికగా చేయ రావే నా డెందమానందమనంతమై ఉప్పొంగ
నన్ను గన్నయ్య

హద్దు లేనట్టి దురాశలన్ అవివేకినై కూడి ఆడితి
మొద్దులతో నింక కూటమి వద్దయ్యా వద్దయ్యా వద్దయ్యా తండ్రి
నన్ను గన్నయ్య

కాలము పెక్కు గతించెను గర్వాదులేడ తెగ వాయెను
ఈ లోక మాయ సుఖేచ్ఛలు చాలును చాలును చాలునో తండ్రి
నన్ను గన్నయ్య

దారుణ సంసార వారధి దరి చూపి ప్రోవ నీ కన్నను
కారణ గురువులింకెవ్వరు లేరయ్యా లేరయ్యా లేరయ్యా తండ్రి
నన్ను గన్నయ్య

నావంటి దుష్కర్మ జీవిని కేవలమగు నీదు పేర్మిని
దీవించి రక్షింప నిప్పుడే రావయ్యా రావయ్యా రావయ్యా తండ్రి
నన్ను గన్నయ్య$keerthana$, $keerthana$Nannu gannayya raave naa Yesu
Nannu gannayya raave naa Prabhuvaa
Nannu gannayya

Mundhu nee paadhaaravindhamulandhu nischala bhakthi premanu
Pondhikagaa cheya raave naa dendhamaanandhamananthamai upponga
Nannu gannayya

Haddhu lenatti dhuraasalan avivekinai koodi aadithi
Modhdhulatho ninka kootami vadhdhayyaa vadhdhayyaa vadhdhayyaa Thandri
Nannu gannayya

Kaalamu pekku gathinchenu garvaadhuleada thega vaayenu
Ee loka maaya sukhechchalu chaalunu chaalunu chaaluno Thandri
Nannu gannayya

Dhaaruna samsaara vaaradhi dhari choopi prova nee kannanu
Kaarana guruvulinkevvaru lerayyaa lerayyaa lerayyaa Thandri
Nannu gannayya

Naavanti dhushkarma jeevini kevalamagu needhu permini
Dheevinchi rakshimpa nippude raavayyaa raavayyaa raavayyaa Thandri
Nannu gannayya$keerthana$),
    ($keerthana$కరుణాపీఠము చేరరే$keerthana$, $keerthana$A. B. Masilamani$keerthana$, $keerthana$Worship$keerthana$, $keerthana$కరుణాపీఠము చేరరే దేవుని కృప చరణ స్థలిని చేరరే
పరలోక జనకుని వరములు లభియించు తరుణమౌ ప్రార్థనలో కరములు జోడించి
కరుణాపీఠము చేరరే

1. హృదయ వేదన నొందుచు యాకోబు తన మదిలో భయమున గుందుచు
వదలకుండగ ప్రభుని పదములు సంధించి సదయుని దీవెన ముదమున నొందిన
కరుణాపీఠము చేరరే

2. కన్న ప్రేమని యిమ్మని సోదరి హన్నా విన్నవించగ దేవుని
అన్ని యెరిగిన తండ్రి హన్నాను దీవింప వన్నెకెక్కిన కొడుకున్ చెన్నుగాం నొందిన
కరుణాపీఠము చేరరే

3. శాప భయమును నేడ్చుచు దావీదు తన పాప రూపము జూచుచు
తాపముతో పశ్చాత్తాపముతో ప్రభుని ప్రాపు కోరగనే క్షమాపణ నొందిన
కరుణాపీఠము చేరరే

4. కాయమున వెత నోర్చుచు యోధుడు పౌలు సాయ నీ దర గోరుచు
రోయుచు తన ముల్లు తీయుమని ప్రార్థించి వేయి రెట్లుగ కృపయు ప్యాయముగ నొందిన
కరుణాపీఠము చేరరే

5. దినమంత పని చేయుచు నాధుడా యేసు జనుల బాధల మోయుచు
ఏనుడు మార్గవు వేళ జనకుని కడ కేగి మనసార విశ్రాంతి అనుభవించిన స్థలము
కరుణాపీఠము చేరరే

6. ఇల బ్రతుకంతయు ప్రార్థన ప్రభు యేసునకు సిలువే తన తుది ప్రార్థన
చెలువుగ విజ్ఞాపనలు చేయుచును మనపై కలకాలమును దీవెనలు వర్షించెడి చోటు
కరుణాపీఠము చేరరే$keerthana$, $keerthana$Karunaapeetamu cherare Devuni krupa charana sthalini cherare
Paraloka janakuni varamulu labhiyinchu tharunamou praardhanalo karamulu jodinchi
Karunaapeetamu cherare

1. Hrudhaya vedhana nondhuchu Yaakobu thana madhilo bhayamuna gundhuchu
Vadhalakundaga Prabhuni padhamulu sandhinchi sadhayuni dheevena mudhamuna nondhina
Karunaapeetamu cherare

2. Kanna premani yimmani sodhari Hannaa vinnavinchaaga Devuni
Anni yerigina Thandri Hannaanu dheevimpa vannekekkina kodukun chennugaam nondhina
Karunaapeetamu cherare

3. Saapa bhayamunu nedchuchu Dhaaveedhu thana paapa roopamu joochuchu
Thaapamutho paschaaththaapamutho Prabhuni praapu koragane kshamaapana nondhina
Karunaapeetamu cherare

4. Kaayamuna vetha norchuchu yodhudu Poulu saaya nee dhara goruchu
Royuchu thana mullu theeyumani praardhinchi veyi retluga krupayu pyaayamuga nondhina
Karunaapeetamu cherare

5. Dhinamantha pani cheyuchu Naadhudaa Yesu janula baadhala moyuchu
Enudu maargavu vela janakuni kada kegi manasaara visraanthi anubhavinchina sthalamu
Karunaapeetamu cherare

6. Ila brathukanthayu praardhana Prabhu Yesunaku siluve thana thudhi praardhana
Cheluvuga vijnaapanalu cheyuchunu manapai kalakaalamunu dheevenalu varshinchedi chotu
Karunaapeetamu cherare$keerthana$),
    ($keerthana$యేసు పరలోక నాయక$keerthana$, $keerthana$Ravuri Laxmaiah$keerthana$, $keerthana$Worship$keerthana$, $keerthana$యేసు పరలోక నాయక సువిశేష సుఫల ప్రదాయక
దోష రహిత ప్రకాశ స్వయ చిద్విలాస పరమ నివాస బుధ దేవ
యేసు పరలోక

1. మంచి మనస్సాక్ష్యమియ్యవే శ్రమల నెంచి రూపాల నందియ్యవే
వంచనల నెదలించి మొర చిత్తగించి మిగుల రక్షించు మిక వేగ
యేసు పరలోక

2. నీరసునని పోనాడక యోధ్ధ జేరి నిర్దయ జూడక
సార సత్కృప లూర నను బ్రోచు వారలెవ్వరున్నారు నీవు గాక
యేసు పరలోక

3. కన్న తండ్రి నీ పాదముల్ పొడగన్న వారి హృదయ కేదముల్
అన్ని తొలంగునని యన్న శుభ రవంబెన్ని విన్నాడ నన్నవగు క్రీస్తు
యేసు పరలోక

4. శనలను వేడగొట్టనే లోకా టంకముల నెత్తి మొట్టనే
ఈ నా యఘ పంకమును కృప నింపగను నిష్కళంకునిగ చేయు యేసు
యేసు పరలోక

5. దిక్కు నీవని నమ్మితి నిన్నే మ్రొక్క పంతంబు జేసితి
చాగానల పిశాచి దుర్మోహ దృక్ నంచి నీ చక్కి జేర్చునో
యేసు పరలోక$keerthana$, $keerthana$Yesu paraloka naayaka suvisesha suphala pradhaayaka
Dosha rahitha prakaasa svaya chidhvilaasa parama nivaasa budha Dheva
Yesu paraloka

1. Manchi manassaakshyamiyyave sramala nenchi roopaala nandhiyyave
Vanchanala nedhalinchi mora chiththaginchi migula rakshinchu mika vega
Yesu paraloka

2. Neerasunani ponaadaka yodhdha jeri nirdhaya joodaka
Saara sathkrupa loora nanu brochu vaaralevvarunnaaru neevu gaaka
Yesu paraloka

3. Kanna Thandri nee paadhamul podaganna vaari hrudhaya kedhamul
Anni tholangunani yanna subha ravambenni vinnaada nannavagu Kreesthu
Yesu paraloka

4. Sanalanu vedagottane lokaa tankamula netthi mottane
Ee naa yagha pankamunu krupa nimpaganu nishkalankuniga cheyu Yesu
Yesu paraloka

5. Dhikku neevani nammithi ninne mrokka panthambu jesithi
Chaagaanala pisaachi dhurmoha dhruk nanchi nee chakki jerchuno
Yesu paraloka$keerthana$),
    ($keerthana$నా యేసునాథా నను చూడవే$keerthana$, $keerthana$Pulipaaka Jagannadham$keerthana$, $keerthana$Worship$keerthana$, $keerthana$నా యేసునాథా నను చూడవే నా జీవనాథా
నా యేసునాథా మానవ పాప మోచకా
ఈ అనుగ్రహముచే నిరతంబు భువిలోన
నా యేసు

1. వింటిని నేను నా హృదయంబు వింత బొందగను
మింట నుండి నీవు మేదిని కరుదెంచి ఒంటి నర్పించితి ఒనరగ నా కొరకు
నా యేసు

2. నీ ఆనతులను నిజముగ మీరి నే నుండి మున్ను
నా యెదను గుందుచు నా పాపముల కొరకు
నీ యొద్ద జేరెద జేరెద నిజ రక్షకుండవనుచు
నా యేసు

3. నేను నీ నెనరు రుచి జూచితిన్ ఇది యెంతో తనరు
దీనుడ నగు నేను దృఢ కృతజ్ఞతా ప్రేమల్
గానుపింపగ నీ కడకు వత్తును దేవ
నా యేసు

4. నే నశక్తుడను నిను సేవింప నిత్యంబు ధరణు
గాన ప్రార్థన బూని ఘనుండవని నమ్ముచు
ఆనందమున వత్తు అనిశంబు నీ దరికి
నా యేసు$keerthana$, $keerthana$Naa Yesunaadhaa nanu choodave naa jeevanaadhaa
Naa Yesunaadhaa maanava paapa moachakaa
Ee anugrahamuche nirathambu bhuvilona
Naa Yesu

1. Vintini nenu naa hrudhayambu vintha bondhaganu
Minta nundi neevu medhini karudhenchi onti narpinchithi onaraga naa koraku
Naa Yesu

2. Nee aanathulanu nijamuga meeri ne nundi munnu
Naa yedhanu gundhuchu naa paapamula koraku
Nee yoddha jereda jereda nija Rakshakundavanuchu
Naa Yesu

3. Nenu nee nenaru ruchi joochithin idhi yentho thanaru
Dheenuda nagu nenu dhruda kruthajnathaa premal
Gaanupimpaga nee kadaku vaththunu Dheva
Naa Yesu

4. Ne nasakthudanu ninu sevampa nithyambu dharanu
Gaana praardhana booni ghanundavani nammuchu
Aanandhamuna vaththu anisambu nee dhariki
Naa Yesu$keerthana$),
    ($keerthana$నిన్ను నేను విడువను$keerthana$, $keerthana$Pulipaaka Jagannadham$keerthana$, $keerthana$Worship$keerthana$, $keerthana$నిన్ను నేను విడువను దేవా నీవు నను దీవించు వరకు
నిన్ను నమ్మిన వారల నెల్ల నీవు చక్కగ దీవించెదవు
నిన్ను నేను విడువను

1. నేను శత్రువునై యుండంగ నీవు నాపై నెనరు చూపి
దానమిచ్చితివి నా కొరకు దారుడౌ నీ ప్రియ పుత్రుని
నిన్ను నేను విడువను

2. త్రోవ తప్పి తిరుగుచుండ దుడుకునైన నన్ను గాచి
ప్రోవ గోరి మదిని నీవు త్రోవను పెట్టితివి నన్ను
నిన్ను నేను విడువను

3. నాట నుండి నేటి వరకు నాకు కలిగిన శోధనములలో
నేటుగాను గాచిన వాడవు నీవు కావా ఓ నా తండ్రి
నిన్ను నేను విడువను

4. ఇంత కాలము నన్ను గాచి ఇకను నన్ను విడువవనుచు
సంతోషించి మదిని నేను చక్కగానీ దర చేరితిని
నిన్ను నేను విడువను

5. నీవు గాక యెవరున్నారు నేల పైనను నను గాపాడ
చేవ లేని నాకు నీవు చేవ కలుగ చేయ గలవు
నిన్ను నేను విడువను

6. అడుగు వారి కిచ్చెదనంచున్ ఆనతిచ్చి నావు గాన
అడిగెద నిను సాహాయ్యంబున్ ఆత్మయై యున్నట్టి తండ్రి
నిన్ను నేను విడువను

7. నాదు ప్రార్థనలన్నియు నీవు నీదు కృపచే ఆలకించి
నీదు శరణిని నిల్పి నన్ను నేర్పుదనరగ రక్షించితివి
నిన్ను నేను విడువను$keerthana$, $keerthana$Ninnu nenu viduvanu Dhevaa neevu nanu dheevinchu varaku
Ninnu nammina vaarala nella neevu chakkaga dheevinchedhavu
Ninnu nenu viduvanu

1. Nenu sathruvunai yundanga neevu naapai nenaru choopi
Dhaanamichchithivi naa koraku dhaarudou nee priya puthruni
Ninnu nenu viduvanu

2. Throva thappi thiruguchunda dhudukunaina nannu gaachi
Prova gori madhini neevu throvanu pettithivi nannu
Ninnu nenu viduvanu

3. Naata nundi neti varaku naaku kaligina sodhanamulalo
Netugaanu gaachina vaadavu neevu kaavaa O naa Thandri
Ninnu nenu viduvanu

4. Intha kaalamu nannu gaachi ikanu nannu viduvavanuchu
Santhoshinchi madhini nenu chakkagaanee dhara cherithini
Ninnu nenu viduvanu

5. Neevu gaaka yevarunnaaru nela painanu nanu gaapaada
Cheva leni naaku neevu cheva kaluga cheya galavu
Ninnu nenu viduvanu

6. Adugu vaari kicchedhananchun aanathichchi naavu gaana
Adigedha ninu saahaayyambun Aathmayai yunnatti Thandri
Ninnu nenu viduvanu

7. Naadhu praardhanalanniyu neevu needhu krupache aalakinchi
Needhu saranini nilpi nannu nerpudhanaraga rakshinchithivi
Ninnu nenu viduvanu$keerthana$),
    ($keerthana$వినరమ్ము యేసు నాధుడా$keerthana$, $keerthana$Joanayaa Burder$keerthana$, $keerthana$Worship$keerthana$, $keerthana$వినరమ్ము యేసు నాధుడా నా మనవి నిప్పుడు
ఘనమైన నీదు నెనరుచే నను గావుమెప్పుడు

1. ఎక్కడ ఇద్దరు ముగ్గురు నీ యొక్క పేరిట
చేరుదురెక్కడనో నేనక్కడకేతెంతునంటివి
వినరమ్ము యేసు నాధుడా

2. మరి యెవరు దిక్కు ధరణిలోన వేరులెరుగా
దుర్ణరులకెల్ల తెరువు దెల్పి నావు నీవేగా
వినరమ్ము యేసు నాధుడా

3. మరణమైతివాహహా నా కొరకు సిల్వపై
నీ కరుణ కలిగెనెంత ఈ దురాత్ముని నాపై
వినరమ్ము యేసు నాధుడా

4. సకలంబు నీదటంచు మదిని సంతోషించెద
వేరొకని కించుకంతయైన నుర్వి లేదుగా
వినరమ్ము యేసు నాధుడా

5. కోరితి నిను దారిగ నను దూరపర్చకు
నీ కూరిమి నాకొసగి నడుపు మరణావధికి
వినరమ్ము యేసు నాధుడా

6. వినయంబు సద్గుణంబు చిత్తమునను గూర్పవే
ఘనమైన నీతి యనుభవంబు కలుగ జేయవే
వినరమ్ము యేసు నాధుడా

7. దేవ దేవ రావే నిన్ను సేవ జేయుదు
నను పావనునిగ జేయవే నే పాప నరుడను
వినరమ్ము యేసు నాధుడా$keerthana$, $keerthana$Vinarammu Yesu naadhudaa naa manavi nippudu
Ghanamaina needu nenaruche nanu gaavumeppudu

1. Ekkada iddaru mugguru nee yokka perita
Cherudurekkadano nenakkadakethenthunantivi
Vinarammu Yesu naadhudaa

2. Mari yevaru dhikku dharanilona verulerugaa
Dhurnarulakella theravu dhelpi naavu neevegaa
Vinarammu Yesu naadhudaa

3. Maranamaithivaahahaa naa koraku silvapai
Nee karuna kaligenentha ee dhuraathmuni naapai
Vinarammu Yesu naadhudaa

4. Sakalambu needhathanchu madhinee santhoshinchedha
Verokani kinchukantayaina nurvi ledhugaa
Vinarammu Yesu naadhudaa

5. Korithi ninu dhaariga nanu dhooraparchaku
Nee koorimi naakosagi nadupu maranaavadhiki
Vinarammu Yesu naadhudaa

6. Vinayambu sadhgunambu chiththamunanu goorpave
Ghanamaina neethi yanubhavambu kaluga jeyave
Vinarammu Yesu naadhudaa

7. Deva deva raave ninnu seva jeyudhu
Nanu paavanuniga jeyave ne paapa narudanu
Vinarammu Yesu naadhudaa$keerthana$),
    ($keerthana$ఓ ప్రార్థనా సుప్రార్థనా$keerthana$, $keerthana$William Walford$keerthana$, $keerthana$Worship$keerthana$, $keerthana$1. ఓ ప్రార్థనా సుప్రార్థనా నీ ప్రాభవంబున్ మరతునా
నా ప్రభువున్ ముఖాముఖిన్ నే ప్రౌతింతు నీ ప్రభన్
నా ప్రణమౌ సుప్రార్థనా నీ ప్రేరణంబుచే గదా
నీ ప్రేమధార గ్రోలుదునో ప్రార్థనా సుప్రార్థనా

2. పిశాచి నన్ను యుక్తితో వశంబు చేయ జూచుచో
నీ శాంతమైన దీప్తియే నా శంకలెల్ల మానుపున్
నీ శక్తి నేను మరతునా నా శైలమైన ప్రార్థనా
నా శోకమెల్ల దీర్చెడు విశేషమైన ప్రార్థనా

3. నీ దివ్యమైన రేలే నా దుఃఖభారమెల్లను
నా దౌడెను చెంతకు మోదంబు గొంచు బోవును
సదా శుభంబు లొందను విధంబు జూప నీవేగా
నా ధైర్యమిచ్చు ప్రార్థనా సుధా సుధార ప్రార్థనా

4. అరణ్యమైన భూమిలో నా రమ్యమౌ పిస్గా నగంబు
రంగుగాను ఏ నా చిరగృహంబు చూతును
శరీరమున్ విడల్చి నేన్ పరంబు పోవు వేళలో
కరంబు నిన్ను మెచ్చెదన్ పరేశు ధ్యాన ప్రార్థనా$keerthana$, $keerthana$1. O praardhanaa supraardhanaa nee praabhavambun marathunaa
Naa prabhuvun mukhaamukhin ne prauthinthu nee prabhan
Naa pranamow supraardhanaa nee preranambuche gadhaa
Nee premadhaara groludhuno praardhanaa supraardhanaa

2. Pisaachi nannu yukthitho vasambu cheya joochucho
Nee saanthamaina dheepthiye naa sankalella maanupun
Nee sakthi nenu marathunaa naa sailamaina praardhanaa
Naa sokamella dheerchedu viseshamaina praardhanaa

3. Nee dhivyamaina rele naa dhukhkhabhaaramellanu
Naa dhavudenu chenthaku modhambu gonchu bovunu
Sadhaa subhambu londhanu vidhambu joopa neevegaa
Naa dhauryamichchu praardhanaa sudhaa sudhaara praardhanaa

4. Aranyamaina bhoomilo naa ramyamow Pisgaa nagambu
Rangugaanu ei naa chiragruhambu choothunu
Sareeramun vidhalchi nen parambu povu velalo
Karambu ninnu mechchedhan paresu dhyaana praardhanaa$keerthana$),
    ($keerthana$యేసూ నీ సదాత్మ వృష్టి$keerthana$, $keerthana$Elizabeth H. Codner$keerthana$, $keerthana$Worship$keerthana$, $keerthana$1. యేసూ నీ సదాత్మ వృష్టి భక్తులెల్ల వారిపై
నీవు కుమ్మరింపగా నాపై కుమ్మరించుమీ
నన్నును నన్నును నన్నాశీర్వదించుమీ

2. తండ్రి నన్ను దాటవద్దు పాపినంచు వేడెదన్
నీ మన్నింపు నీదు కృప నాకనుగ్రహించుమీ

3. రక్షా అని దాటిపోకు నేను నిన్ను నమ్మితి
నీదు దయ పూర్తిగాను నాపై క్రుమ్మరించుమీ

4. పావనాత్మ దాటిపోకు నేను గ్రుడ్డివాడను
జ్ఞానదృష్టి నాకు నిమ్ము నాకు దైవశక్తి నిమ్ము

5. మారనట్టి దైవప్రేమ క్రీస్తు రక్ష పుణ్యము
పావనాత్మ ప్రేరణంబు నిండుగాను పోయుమీ

6. నన్ను దాటిపోక యేసు నీకు సేవ చేయ నా
హృదయంబు బంధించి నన్నాశీర్వదించుమీ$keerthana$, $keerthana$1. Yesu nee sadhaathma vrushti bhakthulella vaaripai
Neevu kummarimpa gaanu naapai kummarinchumee
Nannunun nannunun nannaaseervadhinchumee

2. Thandri nannu dhaata vadhdu paapi nanchu vededhan
Nee mannimpu needhu krupa naakanugrahinchumee

3. Rakshaa ani dhaati poku nenu ninnu nammithi
Needhu dhaya poorthi gaanu naapai krummarinchumee

4. Paavanaathma dhaati poku nenu gruddi vaadanu
Jnaana dhrushti naaku nimmu naaku dhaiva sakthi nimmu

5. Maaranatti dhaiva prema Kreesthu raksha punyamu
Paavanaathma preranambu nindugaanu boyumee

6. Nannu dhaati poka Yesu neeku seva cheya naa
Hrudhayambu bandhinchi nannaaseervadhinchumee$keerthana$),
    ($keerthana$ఆశీర్వాదంబుల్ మామీద$keerthana$, $keerthana$Andhra Kraisthava Keerthanalu$keerthana$, $keerthana$Worship$keerthana$, $keerthana$1. ఆశీర్వాదంబుల్ మామీద వర్షింపజేయుమీశా
ఆశతో నమ్మియున్నాము నీ సత్య వాగ్దత్తము
ఈ మహిమీద క్రుమ్మరించు దేవా
క్రమ్మర ప్రేమ వర్షంబున్ క్రుమ్మరించుము దేవా

2. ఓ దేవా పంపింపవయ్య నీ దీవెన ధారలన్
మా దాహమెల్లను బాపు మాధుర్యమౌ వర్షమున్

3. మామీద కురియించుమీశా ప్రేమ ప్రవాహంబులన్
సమస్త దేశంబు మీద క్షామంబు పోనట్లుగన్

4. ఈ నాడే వర్షింపుమీశా నీ నిండు దీవెనలన్
నీ నామమందున వేడి సన్నుతి ప్రార్థింతుము$keerthana$, $keerthana$1. Aaseervaadhambul maameedha varshimpa jeyumeesaa
Aasatho nammi yunnaamu nee satya vaagdhattamu
Ee mahimeedha krummarinchu devaa
Krammara prema varshambun krummarinchumu devaa

2. O devaa pampimpa vayya nee dheevena dhaaralan
Maa dhaahamellanu baapu maadhuryamow varshamun

3. Maameedha kuriyinchumeesaa prema pravaahambulan
Samastha desambu meedha kshaamambu ponatlugan

4. Ee naade varshimpumeesaa nee nindu dheevenalan
Nee naamamandhuna vedi sannuthi praardhinthumu$keerthana$),
    ($keerthana$రక్షకా నన్ మరువబోకు$keerthana$, $keerthana$Fanny Crosby$keerthana$, $keerthana$Worship$keerthana$, $keerthana$1. రక్షకా నన్ మరువబోకు మొర నాలించు
అన్యులైన వారి బిల్వన్ మరువబోకు నన్
యేసు యేసు మొర నాలించు
అన్యులైన వారి బిల్వన్ మరువబోకు నన్

2. నీ కృపాసనంబు నొద్ద శాంతమియ్యుము
పశ్చాత్తాపపడు నన్ను ఆదరించుము

3. నీదు పుణ్యమేను నమ్మి ఆశ్రయించు నిన్
క్రుంగినట్టి నాదు ఆత్మ బ్రోవు ప్రేమతో

4. నాకు సుఖదాతవీవే జీవదాతవే
ఇహపరములయందు దిక్కు నీవేగా$keerthana$, $keerthana$1. Rakshakaa nan marvaboku morra naalinchu
Anyulaina vaari bilvan marvaboku nan
Yesu Yesu morra naalinchu
Anyulaina vaari bilvan marvaboku nan

2. Nee krupaasanambu nodhdha saanthamiyyumu
Paschaaththaapa padu nannu aadharinchumu

3. Needhu punyamenu nammi aasrayinchu nin
Krungi natti naadhu aathma brovu premadho

4. Naaku sukha dhaatha veeve jeeva dhaathave
Eiha paramula yandhu dhikku neevegaa$keerthana$),
    ($keerthana$విశ్వాసముతో వేడెడి వారికి$keerthana$, $keerthana$A. Jekaryaa$keerthana$, $keerthana$Worship$keerthana$, $keerthana$విశ్వాసముతో వేడెడి వారికి విశ్వమంతయును వీల్పడును
శాశ్వత రాజ్యాధీశ్వరుడాద్యుడు శాశ్వతమగు నీ శాసనమిచ్చెను

1. బిడ్డలు తండ్రుల వేడగ అన్నము బెడ్డలిచ్చు వెర్రులు గలరే
దొడ్డ తండ్రి నీల తోట్పాటడిగిన నడ్డులేక విమలాత్మ నొసంగును
విశ్వాసముతో వేడెడి వారికి

2. నమ్మకమున జెడు నరులను గానము నమ్మక చెదుదురు నరులయ్యో
ఈ మహి సకల శుభమ్ములు గలుగును సమ్మతి వెతకగ శాశ్వత రాజ్యము
విశ్వాసముతో వేడెడి వారికి

3. వెతకెడు వారికి వేష కృప జూపును గతి గని వేడంగాదెరచున్
సత్తము యేసుని చక్కని పేరట హితమతి వేడగ నెంతయు మేలగు
విశ్వాసముతో వేడెడి వారికి

4. బలమేమియు గనబడ దాహనే సలిపెడు భక్తిని శక్తి మనుచు
నలయకు నేలను నావగింజ మరి నిలిపిన చెట్టయి నింగికి నెదుగదే
విశ్వాసముతో వేడెడి వారికి

5. అవిశ్వాసమున నతిభీతులచే నవిసి క్రుంగనగు నే మనసా
భువి పాపాత్ముల బ్రోచెడు ప్రభు కృప చవి చూడుము నుతి సల్పుచు వేగమే
విశ్వాసముతో వేడెడి వారికి$keerthana$, $keerthana$Visvaasamudho vededi vaariki visvamanthayunu veelpadunu
Saasvatha raajyaadheesvarudaadyudu saasvatha magu nee saasana michchenu

1. Biddalu thandrula vedaga annamu beddalichchu verrulu galare
Dhodda thandri neela thotpaatadigina naddu leka vimalaathma nosangunu
Visvaasamudho vededi vaariki

2. Nammakamuna jedu narulanu gaanamu nammaka chedudhuru narulayyo
Ee mahi sakala subhammulu galugunu sammathi vethakaga saasvatha raajyamu
Visvaasamudho vededi vaariki

3. Vethakedu vaariki vesa krupa joopunu gathi gani vedam gaa dhera chun
Saththamu Yesuni chakkani perata hitha mathi vedaga nenthayu melagu
Visvaasamudho vededi vaariki

4. Bala memiyu gana bada dhaaha ne salipedu bhakthini sathi manuchu
Nalayaku nelanu naava ginja mari nilipina chettayi ningiki nedhugadhe
Visvaasamudho vededi vaariki

5. Avisvaasamuna nathi bheethulache navisi krunga nagu ne manasaa
Bhuvi paapaathmula brochedu prabhu krupa chavi choodumu nuthi salpuchu vegame
Visvaasamudho vededi vaariki$keerthana$),
    ($keerthana$విశ్వాస ఫలితములు$keerthana$, $keerthana$Muraari David$keerthana$, $keerthana$Worship$keerthana$, $keerthana$విశ్వాస ఫలితములు విశదమ్ముగా నీకు వివరింతు విను క్రైస్తవా
విశ్వాసవంతునికి విశ్వమ్ము లోపల మవశ్యమొదవు క్రైస్తవా

1. ఫలములన్నిటిలోన ప్రాముఖ్యమైనట్టి ఫలమిది పాపక్షమయే
విలువైన ఈ ఫలము కలుగు నరునికి ముక్తి తొలగదతనికి క్షేమమే
విశ్వాస

2. దానములలోను ప్రధానమనబడు సమాధానమును కల్గించును
మానితమ్ముగ సమాధానమును భువి దివుల మహితుతో కల్గించును
విశ్వాస

3. నరకపాత్రులైన నావంటి నీవంటి దురిత జీవులకెల్లను
కొరతలన్నియు దీర్చ నిరహ జీవమునియ్య నిశ్చయమ్మిది చెల్లును
విశ్వాస

4. ముత్తెమ్మునకు వలెనే మురికికప్పబడిన చిత్తమును చిత్రవిధిగా
రత్నము వలె మిగుల రంజిల్ల జేసెడి పవిత్రాత్మ మనకొదవుగా
విశ్వాస

6. సేగు క్రియలను జేసి పోగొట్టుకొన్నట్టి క్షేమ రాజ్యపు హక్కులన్
బాగుగ మనకిచ్చి బాంధవ్యమొనరించు భగవంతునికి మనకున్
విశ్వాస

7. విశ్వనాథుని గొప్ప విశ్రాంతిలోను ప్రవేశము నాకు నొసంగుగా
విశ్వాస ఫలములివి నీ శాశ్వత రక్షణాశ్రయంబిదియే విడకు
విశ్వాస$keerthana$, $keerthana$Visvaasa phalithamulu visadhammugaa neeku vivarinthu vinu Kraisthavaa
Visvaasa vanthuniki visvammu lopala mavasya mmodhavu Kraisthavaa

1. Phalamu lanniti lona praamukhya mainatti phalamidhi paapa khamame
Viluvaina ee phalamu kalugu naruniki mukthi tholaga dhathaniki kshemame
Visvaasa

2. Dhaanamula lonu pradhaana manabadu samaadhaanamunu kalginchunu
Maani thammuga samaadhaanamunu bhuvi dhivula mahithutho kalginchunu
Visvaasa

3. Naraka paathru la maina naavanti neevanti dhuritha jeevula kellanu
Koratha lanniyu theercha niraha jeevamu niyya nischayammidhi chellunu
Visvaasa

4. Muththemmunaku valene muriki kappabadina chiththa munu chithra vidhigaa
Rathnamu vale migula ranjilla jesedi pavithraathma mana kodhavugaa
Visvaasa

6. Segu kriyalanu jesi pogottu konnatti kshema raajyapu hakkulan
Baaguga manakichchi baandhavya monarinchu bhagavanthuniki manakun
Visvaasa

7. Visvanaadhuni goppa visraanthi lonu pravesamu naaku nosangugaa
Visvaasa phalamu livi nee saasvatha raksha naasrayambidhiye vidaku
Visvaasa$keerthana$),
    ($keerthana$సందియము వీడవే నా మనసా$keerthana$, $keerthana$Purushoatham Chowdhary$keerthana$, $keerthana$Worship$keerthana$, $keerthana$సందియము వీడవే నా మనసా యానందమున గూడవే
సందియములింకేల నిను శుచి మొంద జేసెడు క్రీస్తు రక్తపు బిందువులు
శుభవార్తా వాక్యములందు గని తెలివొంది బ్రతుకుచు
సందియము వీడవే

1. చింతలిక మానుము లోకులు తెలుపు భ్రాంతుల్ బడబోకుము
ఎంత వింత దురంత పాపములంతటను తన రక్తమున గోరంత లేకయే తుడుచునని
సిద్ధాంతమగు ప్రభు వాక్యమును విని
సందియము వీడవే

2. పాపములు వీడుము నీవిక పశ్చాత్తాపమున గూడుము
ఏపుమీరిన ఓర్పుతో నొక పాపికైన లయంబు కోరక పాపులందరు తిరిగి వచ్చెడు
కోపు గోరెడు కర్హ ధరి జని
సందియము వీడవే

3. నేరముల నెంచుకో యేసుని కరుణాసారము తలంచుకో
భారముల్ మోయుచు శ్రమన్ బడు వారలందరు నమ్మి నా దరి జేర విశ్రమమిత్తునను
ప్రభు సార వాక్కేలు చక్కగా విని
సందియము వీడవే

4. నిమ్మళము నొందుము రక్షకుని పలుకు నమ్ముకొనియుండుము
ఈ మహిని పాపులకునై పక్షమ్ము జేసి పరాత్పరుని సముఖమ్మునందు
చిత్తమ్ముగా కాయమ్ము బలియిడు నీ ప్రభుని గని
సందియము వీడవే

5. ప్రేమా దయా శాంతముల్ కర్తకు భూషాస్తోమములవంతముల్
నీ మొరల్విని యేసు నాధ స్వామి తన రక్తమున పాపము తోమి నిన్నకళంకు జేయును
నీ మదిన్ దగ నమ్ముకొనయిక
సందియము వీడవే$keerthana$, $keerthana$Sandhiyamu veedave naa manasaa yaanandhamuna goodave
Sandhiyamu linkela ninu suchi mondha jesedu Kreesthu rakthapu bindhuvulu
Subha vaarha vaakhyamu landhu gani thelivondhi brathukuchu
Sandhiyamu veedave

1. Chintha lika maanumu lokulu thelpu braanthul bada bokumu
Entha vintha dhurantha paapamu lanthatanu thana rakthamuna gorantha lekaye thuduchu nani
Siddhaantha magu prabhu vaakhyamunu vini
Sandhiyamu veedave

2. Paapamulu veedumu nee vika paschaaththaapamuna goodumu
Epumeerina orputho noka paapikaina layambu koraka paapu landharu hirigi vachchedu
Kopu goredu karha dhari jani
Sandhiyamu veedave

3. Neramula nenchuko Yesuni karunaa saaramu thalanchuko
Bhaaramul moyuchu sraman badu vaara landharu nammi naa dhari jera visrama miththunanu
Prabhu saara vaakkelu chakkagaa vini
Sandhiyamu veedave

4. Nimmalamu nondhumu rakshakuni paluku nammukoni yundumu
Ee mahini paapulaku nai pakshammu jesi paraathparuni samukhammu nandhu
Chiththammugaa kaayammu bali yidu nee prabhuni gani
Sandhiyamu veedave

5. Premaa dhayaa saanthamul karthaku bhooshaa sthoma mulavantha mul
Nee moralvini Yesu naadha swami thana rakthamuna paapamu thomi ni nnakalanku jeyunu
Nee madhin dhaga nammu kona yika
Sandhiyamu veedave$keerthana$),
    ($keerthana$విశ్వాసమే విజయము$keerthana$, $keerthana$Muraari David$keerthana$, $keerthana$Worship$keerthana$, $keerthana$విశ్వాసమే విజయము విను ప్రియుడా యవిశ్వాసమపజయము
విశ్వాసయుతమైన విసుకని సుకార్యములే విశ్వాసవంతునికి విజయమొసంగును నిజము
విశ్వాసమే విజయము

1. భక్తుడందు వలననే బ్రతుకును మరియు శక్తి నొంది నిల్చును
యుక్తముగ వర్తించి యుర్విని జయించి ముక్తి నొందునటంచు రక్తిగా పాడుదును
విశ్వాసమే విజయము

2. మంచి పేరు నొందును సాతాను నెదిరించి విజయమొందును
మించిన బాధల్ సహించి జయించును సంచిత మరణము నానందముగా గాంచు
విశ్వాసమే విజయము

3. ప్రవిమలమొందెదము పాపము నుండి పరిహరింపబడుదుము
అవిరతమును మనము ఆశ్చర్యముగా ఘనము భువియందున్ దివియందున్ బుధులతో నొందుదుము
విశ్వాసమే విజయము

4. నీతిమంతులమౌదుము నిశ్చయముగా ప్రఖ్యాతి బోధను నేర్తుము
ఆ తండ్రి దత్తముల నన్ని యార్జించు ఆతని సుభద్రములో ననయముందుము నిజము
విశ్వాసమే విజయము

5. పరిపూర్ణ విశ్వాసమే క్రియలతోనున్న మరి మంచి విశ్వాసమే
ధరయందున్ పరమందున్ ధన్యాత్మునిగ జేయున్ సరగునద్దానినే సంపాదించుము ప్రియుడా
విశ్వాసమే విజయము$keerthana$, $keerthana$Visvaasame vijayamu vinu priyudaa ya visvaasa mapa jayamu
Visvaasa yuthamaina visukani sukaaryamule visvaasa vanthuniki vijaya mosangunu nijamu
Visvaasame vijayamu

1. Bhakthu dandhu valanane brathukunu mariyu sakthi nondhi nilchunu
Yuktha muga varthinchi yurvini jayinchi mukthi nondhu natanchu rakthigaa paadudhunu
Visvaasame vijayamu

2. Manchi peru nondhunu saathaanu nedhi rinchi vijaya mondhunu
Minchina baadhal sahinchi jayinchunu sanchitha maranamu naanandhamugaa gaanchu
Visvaasame vijayamu

3. Pravimala mondhedhamu paapamu nundi pari harimpa badudhumu
Avi rathamu nu manamu aascharyamuga ghanamu bhuvi yandhun dhivi yandhun budhulatho nondhudhumu
Visvaasame vijayamu

4. Neethi manthula mowdhumu nischayamuga pra khyaathi bodhanu nerthumu
Aa thandri dhaththamula nanni yaaarjinchchu aathani subhadhramulo nanaya mundhumu nijamu
Visvaasame vijayamu

5. Pari poorna visvaasame kriyalatho nunna mari manchi visvaasame
Dhara yandhun paramandhun dhanyaathmuniga jeyun saragu nadhdhaanine sampaa dhinchumu priyudaa
Visvaasame vijayamu$keerthana$),
    ($keerthana$ఓ దేవ రక్షక$keerthana$, $keerthana$Ray Palmer$keerthana$, $keerthana$Worship$keerthana$, $keerthana$1. ఓ దేవ రక్షక నే విశ్వాసంబుతో నిన్ చూతును
నా మొర నాలించుము నా పాపమార్పుము నన్నింక నీ దరిన్ సదా యుంచు

2. మూర్ఛిల్లు నాత్మకు బలంబొసంగుము భవత్కృపన్
నాయై చావొందిన నిన్నెల్ల కాలము ఆసక్తి శుద్ధితో ప్రేమింప నీ

3. నే హాని నొందిన నన్ చిత క్రమ్మినన్ కాపాడుము
పోగొట్టు చీకటి కన్నీళ్ల తుడువుము తొలంగ నీకు నన్ నీ సన్నిధి

4. నా ఆయువంతమై మృత్యుగ్ర బాధలు నన్నందుచో
సంశయ భీతులు తొలగ ప్రేమతో నా దేవ యాత్మకు మోక్షంబిమ్ము$keerthana$, $keerthana$1. O deva rakshaka ne visvaasambutho nin choothunu
Naa morraalinchumu naa paapamaarpumu nanninka nee dharin sadhaa yunchu

2. Moorchillu naathmaku balambosaangumu bhavathkrupan
Naaai chaavondhina ninnella kaalamu aasakthi sudhdhitho premimpa nee

3. Ne haani nondhina nan chitha kramminan kaapadumu
Pogottu cheeati kannilla thuduvumu tholanga neeku nan nee sannidhi

4. Naa aayu vanthamai mruthyugra baadhalu nannandhucho
Samsaya bheethulu tholaga prematho naa deva yaathmaku mokshambimmu$keerthana$),
    ($keerthana$నీ చరణములే నమ్మితి$keerthana$, $keerthana$Purushoatham Choudhary$keerthana$, $keerthana$Worship$keerthana$, $keerthana$నీ చరణములే నమ్మితి నమ్మితి నీ పాదములే పట్టితి పట్టితి పట్టితి
నీ చరణములే నమ్మితి నమ్మితి

1. దిక్కిక నీవే చక్కగ రావే మిక్కిలి మ్రొక్కుదు
నీ చరణములే నమ్మితి నమ్మితి

2. ఐహిక సుఖమున్ అరసితి నిత్యము అహహ ద్రోహి ద్రోహిని ద్రోహిని
నీ చరణములే నమ్మితి నమ్మితి

3. నయాయము కాని నా క్రియలన్ని రోయుచు త్రోయకు త్రోయకు త్రోయకు
నీ చరణములే నమ్మితి నమ్మితి

4. భావము మార్చి నా వెత దీర్చి దేవర ప్రోవవే ప్రోవవే ప్రోవవే
నీ చరణములే నమ్మితి నమ్మితి

5. చంచల బుద్ధి వంచన యొద్ది యుంచక త్రుంచవే త్రుంచవే త్రుంచవే
నీ చరణములే నమ్మితి నమ్మితి

6. చుట్టుకొనియున్న సోధనలున్న పట్టువిడగొట్టవే కొట్టవే కొట్టవే
నీ చరణములే నమ్మితి నమ్మితి

7. నాచు పిశాచి నరుకుట గాచి కాచుకో దాచవే దాచవే దాచవే
నీ చరణములే నమ్మితి నమ్మితి

8. యేసుని తోడన్ ఎవ్వరు సాటి దోసము బాపును బాపును బాపును
నీ చరణములే నమ్మితి నమ్మితి$keerthana$, $keerthana$Nee charanamule nammithi nammithi nee paadhamule pattithi pattithi pattithi
Nee charanamule nammithi nammithi

1. Dhikkika neeve chakkaga raave mikkili mrokkudu
Nee charanamule nammithi nammithi

2. Aihika sukhamun arasithi nithyamu ahaha drohee drohini drohini
Nee charanamule nammithi nammithi

3. Nayaayamu kaani naa kriayalanni royuchu throyaku throyaku throku
Nee charanamule nammithi nammithi

4. Bhaavau maarchi naa vetha theerchi devara pro vave provave provave
Nee charanamule nammithi nammithi

5. Chanachal buddhi vanchana yoddhi unchaka thru nchave thrunchave thrunchave
Nee charanamule nammithi nammithi

6. Chuttukoni yunna sodhanalunna pattu vida gotta ve kottave kottave
Nee charanamule nammithi nammithi

7. Naachu pisaachi narukuta gaachi kaachuko dhaachave dhaachave dhaachave
Nee charanamule nammithi nammithi

8. Yesuni thodan evvaru saati dosamu baapunu baapunu baapunu
Nee charanamule nammithi nammithi$keerthana$),
    ($keerthana$ఎందుకే చింతించెదవు$keerthana$, $keerthana$Purushoatham Chowdhary$keerthana$, $keerthana$Worship$keerthana$, $keerthana$ఎందుకే చింతించెదవు నా డెందమా నీ కందమా
ఇందాక రక్షించిన వాడికను నిన్ను విడువబోడు
ఎందుకే చింతించెదవు నా

1. తొల్లి నీ వొనరించినట్టి దోషమెంతో అరిసి చూడు
చెల్లచెదరై పరచు తరిని చెయ్యి పట్టినాడు
అల్లుకొనిన నీ దుర్గుణములనగ ద్రొక్కి వేసినాడు
తల్లడిల్ల జేయు నీ శత్రువుల దరిమి ప్రోచినాడు
నల్లగాధన్నాడా నేడు వద్దు సందేహంబు వీడు
ఎందుకే చింతించెదవు నా

2. తలయెత్తరాని చోట గళ ఇచ్చి నిలిపినాడు
పలుమారు నీ అక్కరలు తెలిసి అందిచ్చినాడు
బలహీనమపుడు నీకు నీ నిర్భయమియ్య వచ్చెడువాడు
పలువిధంబులగు బాధల పారదోలి వేసినాడు
నెలవిప్పుడు లేదన్నాడా నీతోనిక సరియన్నాడా
ఎందుకే చింతించెదవు నా

3. ఒక్క నీ తల వెంట్రుకయైనా ఊడిపడదని చెప్పెడివాడు
దిక్కు నీకిక నేనేయని తన దివ్యవాక్కుల దెలిపెడువాడు
చిక్కులను పెట్టెడు పగవారి చేత నిను చిక్కింపని వాడు
ఎక్కట్టు మెట్టుల దాటించుట కిదిగోయని చెయ్యియిచ్చెడివాడు
హక్కు లేదన్నాడ నేడు అతడు నిను వెళివేయబోడు
ఎందుకే చింతించెదవు నా

4. యేసు తన రక్తముతో నిన్ను నెంచి ముందే కొనుచున్నాడు
దోసములు వెడలించు విమలాత్ముండు నీ సాక్షిగనున్నాడు
ఆసతో నీ గొలిచెడు తండ్రి అంతటా కాపైయున్నాడు
నీ సురక్షణ చేయువారు నిను చుట్టియున్నారెల్లప్పుడు
శేషరహితానందమల్లదే చేరువగుచున్నది చూడము
ఎందుకే చింతించెదవు నా$keerthana$, $keerthana$Endhuke chinthinchedhavu naa dendhamaa nee kandha maa
Yindhaaka rakshinchina vaa dikanu ninnu viduva bodu
Endhuke chinthinchedhavu naa

1. Tholli nee vona rinchi natti dhosha mentho arisi choodu
Chella chedharai parachu tharini cheyyi pattinaadu
Allu konina nee dhurgunamu lanaga dhrokki vesi naadu
Thalla dilla jeyu nee sa thruvula dharimi prochi naadu
Nalla gaadhannaadaa nedu vadhdhu sandhehambu veedu
Endhuke chinthinchedhavu naa

2. Thala yeththa raani chota gala lichchi nilipi naadu
Palu maaru nee akkaralu thelisi andhichchi naadu
Balaheena mapu du neeku nee nirbhaya miyya vachchedu vaadu
Palu vidhab mbulagu baadhala paara tholi vesi naadu
Nela vippudu ledhannaadaa neetho nika sari yannaadaa
Endhuke chinthinchedhavu naa

3. Okka nee thala ventruka yainaa oodi padadhani cheppedi vaadu
Dhikku neekika nene yani thana dhivya vaakkula thelipedu vaadu
Chikkulanu pettedu paga vaari chetha ninu chikkimpani vaadu
Eikkattu mettula dhaatinchuta kidhigo yani cheyyi yichchedi vaadu
Hakku ledhannaada nedu athadu ninu veli veya bodu
Endhuke chinthinchedhavu naa

4. Yesu thana rakthamutho ninnu nenchi mundhe konu chunnaadu
Dhosamulu vedalinchu vimalaa thmundu nee saakshiga nunnaadu
Aasatho nee golichedu thandri antha taa kaapai yunnaadu
Nee surakshana cheyu vaaru ninu chutti yunnaa rellappudu
Sesha rahithaanandha malladhe cheru vagu chunnadhi choodumu
Endhuke chinthinchedhavu naa$keerthana$),
    ($keerthana$మనుమీ మనుమీ మనస$keerthana$, $keerthana$C. James$keerthana$, $keerthana$Worship$keerthana$, $keerthana$మనుమీ మనుమీ మనస నీవనుదినము యేసుని సరస
ఘనధనముల నీవు రోసి దేవతనయుని కృప తలపోసి
మనుమీ మనుమీ మనస

1. మంకుతనములను విడిచి నీ భయంకర వేదనకు వెరచి
ఇంక వడి యేసు కడకేగి పాదపంకజముల యొద్ద దాగి
మనుమీ మనుమీ మనస

2. ప్రాకటంబుగ నొప్పునట్టి దైవవాక్యంబు మనమున బెట్టి
శ్రీకర నాథుని నమ్మి ధాత్రి నీ కలుషమ్ములను జమ్మి
మనుమీ మనుమీ మనస

3. సృష్టి ప్రభువు నీకు లేదా అతని ఇష్టగుణగణమ్ముల పాడ
ఇష్టముతోడను వేడి నీదు దుష్టగుణమ్ములు వీడి
మనుమీ మనుమీ మనస

4. చెంత జేరవలదన్నాడ కడు వింతైన జనకుండు గాడా
చింతలు నీకిక నేల బహు సంతోషమున యేసు పాల
మనుమీ మనుమీ మనస

6. నిరతమ్ము నాతని మీద నీదు దురితములనును పారాదా
త్వరితమ్ముగ నెమ్మి జూపి దుష్టచరితమ్మును వెళ్ళబాపి
మనుమీ మనుమీ మనస

8. అంచితముగ నుతి సేయు నిన్ రక్షించిన కృపాసంస్థాయు
నెంచుచు నాతని విభునిగ కీర్తించు పరమగురునిగ
మనుమీ మనుమీ మనస$keerthana$, $keerthana$Manumee manumee manasa nee vanudhinamu Yesuni sarasa
Ghana dhanamula neevu rosi deva thanayuni krupa thala posi
Manumee manumee manasa

1. Manku thanamulanu vidichi nee bha yankara vedh anaku verachi
Yinka vadi Yesu kada kegi paadha pankajamula yodhdha dhaagi
Manumee manumee manasa

2. Praakatambuga noppunatti dhaiva vaakhyambu manamuna betti
Sreekara naadhuni nammi dhaathri nee kalushammulanu jammi
Manumee manumee manasa

3. Srushti prabhuvu neeku ledaa athani yishta guna ganammula paada
Eistamu thodanu vedi needhu dhushta gunammulu veedi
Manumee manumee manasa

4. Chentha jera vala dhannaada kadu vinthaina janakundu gaadaa
Chinthalu neekika nela bahu santhoshamuna Yesu paala
Manumee manumee manasa

6. Nirathammu naathani meedha needhu dhurithamula nunu pa raadhaa
Thvarithammu ga nemmi joopi dhushta charithammunu vella baapi
Manumee manumee manasa

8. Anchithamuga nuthi seyu nin ra kshinchina krupaa sam sthyaayu
Nenchuchu naathani vibhuniga geerthinchchu parama guruniga
Manumee manumee manasa$keerthana$),
    ($keerthana$దేవదాసపాలక రాజా$keerthana$, $keerthana$Andhra Kraisthava Keerthanalu$keerthana$, $keerthana$Praise$keerthana$, $keerthana$దేవదాసపాలక రాజా రావే జీవముల ప్రదాతవై ప్రకాశమొందగా
దేవా దేవా దీనపోషకా దేవదాసపాలక రాజా

1. లోకబాధ ఇరుకు సోధన నుండి స్వీకరించి నావు త్ర్యేక దేవుడా
స్తోత్రం స్తోత్రం స్తోత్రమర్పణ దేవదాసపాలక రాజా

2. దిక్కులేని పాపి కొరకు నీ దేహం మిక్కుటంపు బాధ కొప్పితివి అక్కటా
జయం జయం జయము నొందగా దేవదాసపాలక రాజా

3. కఠినులంత కుటిలము జేసి నిన్ను గట్టి కొట్టి నెట్టి నీకు కోయ్య నెత్తిరా
ఇదే నా యెడ ప్రేమ జూపితి దేవదాసపాలక రాజా

4. ఎంత ఓర్పు ఎంత శాంతమా నాకై పంతముతో పాపి కొరకు ప్రాణమియ్యగా
పాపిన్ నీ దగు దాపు జేర్చవే దేవదాసపాలక రాజా$keerthana$, $keerthana$Deva dhaasa paalaka raajaa raave jeevamula pradhaa thavai prakaasha mondhagaa
Devaa devaa dheena poshakaa Deva dhaasa paalaka raajaa

1. Loka bhaadha yiruku sodhana nundi sveekarinchi naavu thryeka dhevudaa
Sthothram sthothram sthothra marpana Deva dhaasa paalaka raajaa

2. Dhikku leni paapi koraku nee dheham mikku tampu baadha koppithivi akkataa
Jayam jayam jayamu nondhagaa Deva dhaasa paalaka raajaa

3. Katinu lantha kutilamu jesi ninnu gatti kotti netti neeku koyya neththiraa
Yidhe naa yeda prema joopithi Deva dhaasa paalaka raajaa

4. Eintha yorpu eintha saanthamaa naakai panthamutho paapi koraku praana miyyagaa
Paapin nee dhagu dhaapu jerchave Deva dhaasa paalaka raajaa$keerthana$),
    ($keerthana$ఎన్నడు నెడబాయ$keerthana$, $keerthana$Pulipaaka Jaagannadham$keerthana$, $keerthana$Worship$keerthana$, $keerthana$ఎన్నడు నెడబాయ నే కొలది విడనాడనని తండ్రి
నిరతమన్ని బాధలయందు అన్ని దుఃఖములందు నన్ను బ్రోచు
ఎన్నడు నెడబాయ

1. పాపుల రక్షింప ప్రాణమిచ్చిన యేసు బ్రతికియుండు
తన ప్రాపు గోరిన వారిని భారము తా మోసి ప్రాపైయుండు
ఎన్నడు నెడబాయ

2. ఎల్ల కాలంబుల నేకరీతిగనుండు యేసు నాదు దాత
దెల్ల విశ్వాసుల నెల్ల వేళల దలచి ఏలుచుండు
ఎన్నడు నెడబాయ

3. తనవారి యక్కరలు తా నెరిగియున్నాడు
తప్పకుండ నాతడెనలేని దయబూని వినువారి మనవులు వేడ్కమీర
ఎన్నడు నెడబాయ$keerthana$, $keerthana$Ennadu nedabaaya ne koladhi vida naada nanina thandri
Niratha manni baadhala yandhu anni dhukka mulandhu nannu brochu
Ennadu nedabaaya

1. Paapula rakshimpa praana michchina Yesu brathiki yundu
Thana praapu gorina vaarini bhaaramu thaa mosi praapayi yundu
Ennadu nedabaaya

2. Ella kaalambula neka reethiga nundu Yesu naadhu daatha
Della visvaasula nella velala dhalachi yelu chundu
Ennadu nedabaaya

3. Thana vaari yakkaralu thaa nerigi yunnaadu
Thappakunda naatha dena leni dhaya bhooni vinu vaari manavulu vedka meera
Ennadu nedabaaya$keerthana$),
    ($keerthana$జీవమా చింతించకుండు$keerthana$, $keerthana$Mikkili Samuel$keerthana$, $keerthana$Worship$keerthana$, $keerthana$జీవమా చింతించకుండు నిన్ను గాన వచ్చిన యేసు కరుణామయుండు
జీవమా చింతించి క్షిత్ మూరెడైన నీ జీవము కున్నతి జేసెదవా
కావున నీ చింతాక్రాంతము వెడలించు దేవుడెహోవా నీ దిక్కని నమ్మి
జీవమా

1. గగనవీధిని బోవు ఖగములు దున్నునా తెగ గోసి కొట్లలో దాచునొకో
అగణిత పక్షుల కాహారమియ్యగ బెగడెదవెందుకు పెంచు నిన్నతడు
జీవమా

2. పక్షి వృక్షాదులపై నింత ప్రేమతో భక్షణలిచ్చుచు పాలంపగా
అక్షరముల కంటె హెచ్చుగ నన్నెంచి అక్షయముగ నేలు నల్ప విశ్వాసి
జీవమా

3. మిస్రాయీం బాధల మేరల తొలగించి ఇశ్రాయేలుకు మన్నా నియ్యలేదా
ఆశ్రయమై నీదు హస్తము విడువక నీ శ్రమలను బాపి నిన్నేలునతడు
జీవమా$keerthana$, $keerthana$Jeevamaa chinthincha kundu ninnu gaana vachchina Yesu karunaa mayundu
Jeevamaa chinthinchi kshith mooredaina nee jeevamu kunnathi jesedhavaa
Kaavuna nee chinthaa kraanthamu vedalinchu dhevu dehovaa nee dhikkani nammi
Jeevamaa

1. Gagana veedhini bovu khagamulu dhunnunaa thega gosi kotlalo dhaachu noko
Yaganitha pakshula kaahaara miyyaga begadedha vendhuku penchu ninnathadu
Jeevamaa

2. Pakshi vrukshaadhulu pai nintha prematho bhakshana lichchuchu paalimpagaa
Aksharamula kante hechchuga nannenchi akshyamuga nelu nalpa visvaasi
Jeevamaa

3. Misraayeem baadhala merala tholaginchi yisraayeluku mannaa niyya ledhaa
Aasrayamai needhu hasthamu viduvaka nee sramalanu baapi ninnelu nathadu
Jeevamaa$keerthana$),
    ($keerthana$భయము నొందకుము$keerthana$, $keerthana$William Dason$keerthana$, $keerthana$Worship$keerthana$, $keerthana$భయము నొందకుము క్రైస్తవ సహోదర ఇంక భయము నొందకుము
భయము నొందకుము హృదయవాసుడగు క్రీస్తు దయ నీ తలపులెల్ల రయముగ నెరవేర్చు
భయము నొందకుము

1. దీవింపబడెడు జగమున కిరుకౌ త్రోవ జనునపుడు
భావజ్ఞానమువీడ భయపు చీకటి గూడు గవున మది యేసు భావింప గతి జేర్చు
భయము నొందకుము

2. నీ యాత్మ జూచి కయ్యము జేయ దాయు పిశాచి
యా యుద్ధమున బ్రత్యయమ్మనెడు డాల్ బట్ట నా యెడ క్రీస్తు సహాయుడై గెలిపించు
భయము నొందకుము

3. జగం నింబట్టి వెంకకు నీడ్చి పగ తీర గట్టి
ఎగతాళి గావించు తెరిగి క్రీస్తుని సిల్వ దగబట్టునపుడు నీ పగ మాన్పి విడిపించు
భయము నొందకుము

4. కలుషజాలంబు మాయాకీటకముల జాలంబు
గల బావి నీ యాత్మ కలియకుండగ యేసు దలచునపుడు నిన్ జేతంబట్టి కాపాడు
భయము నొందకుము

5. శ్రమదండనముల శిశు శిక్షించు జనకు విధముల
సమకూర్చు ని దేవుడమిత ప్రేమను గాంచి అమలమౌ మతి నోర్చునపుడు మేలిది నీకు
భయము నొందకుము

6. కన నీదు చటుల దుఃఖాదులే ట్లను వీయునటుల
గొన దినమున న్యాయమును హీర్పగా క్రీస్తు చనుదెంచి నిత్యజీవన కిరీటమునిచ్చు
భయము నొందకుము$keerthana$, $keerthana$Bhayamu nondhakumu kraisthava sahodhara yinka bhaya mu nondha kumu
Bhayamu nondhakumu hru dhaya vaa sudagu Kreesthu dhay nee thalapu lella rayamuga neraverchu
Bhayamu nondhakumu

1. Dheevimpa badedu jagamuna kirukow throva janu napu du
Bhaava jnaanamu veeda bhayapu cheekati goodu gavuna madhi Yesu bhaavimpa gathi jerchu
Bhayamu nondhakumu

2. Nee yaathma joochi kayyamu jeya daayu pisaachi
Yaa yudhdhamuna brathya yammanedu daalbatta naa yeda Kreesthu sa hayudai gelipinchu
Bhayamu nondhakumu

3. Jagam ninbtti venkaku needchi pag theera gatti
Yega thaali gaavinchu terigi Kreesthuni silva dagabattu mapudu nee paga maanpi vidipinchu
Bhayamu nondhakumu

4. Kalusha jaalambu maayaa keeta kamula jaalambu
Gala baavi nee yaathma kaliya kundaga Yesu dhalachu mappu du nin je thambatti kaapaadu
Bhayamu nondhakumu

5. Srama dhandanamula sisu sikshinchu janaku vidhamu la
Sama koorchu ni dhevu damitha premanu gaanchi amala mou mathi norchu mapudu melid neeku
Bhayamu nondhakumu

6. Kana needhu chatula dhukkaadhule tlanu veeu natula
Gona dhinamuna nyaaya munu heerpagaa Kreesthu chanu dhenchi nithya jee vana kireetamu nichchu
Bhayamu nondhakumu$keerthana$),
    ($keerthana$యేసు నాథుని సేవ$keerthana$, $keerthana$Andhra Kraisthava Keerthanalu$keerthana$, $keerthana$Praise$keerthana$, $keerthana$యేసు నాథుని సేవ యిపుడు మాకబ్బెను వెరవము వెరవము
యేసు దాసులతో పొత్తు భక్తి మాకమరెను జడియము జడియము
యేసు నాథుని

1. లోకజ్ఞానములోని లోతు తెలిసి మేము లొంగము లొంగము
యేసు రాకడ కొరకు సంతోషించి యెల్లప్పుడుందెదము ఉండెదము
యేసు నాథుని

2. దైవజనులమని ధైర్యముతో మేము పల్కెదము పల్కెదము
పాపభారమంతయు యేసు ప్రభున కప్పగించి బ్రతుకుచు బ్రతుకుచు
యేసు నాథుని

3. శుభవర్తమానము సొంపుగా నరులకు చెప్పెదము చెప్పెదము
లోకవైభవములను వాంఛించక యేసుని పలికెదము పలికెదము
యేసు నాథుని

4. నీతికవచంబు నెనరుతో ధరియించి నిలిచెదము నిలిచెదము
లోకఘాతకుడైన పిశాచిని ఎదిరించి కట్టెదము కట్టెదము
యేసు నాథుని

5. శోకమొందక యేసు రాకడ కాసించి రంజిల్లుచుండెదము
దూతమూకలతో గూడి మోదమొప్ప యేసుని పొగడెదము పొగడెదము
యేసు నాథుని$keerthana$, $keerthana$Yesu naadhuni seva yipudu maa kabbenu veravamu veravamu
Yesu dhaasulatho poththu bhakthi maa kamarenu jadiyamu jadiyamu
Yesu naadhuni

1. Loka jnaanamu loni lothu thelisi memu longamu longamu
Yesu raakada koraku santha sinchi yellappu dundedhamu undedhamu
Yesu naadhuni

2. Dhaiva janula mani dhairyamutho memu palkedhamu palkedhamu
Paapa bhaara manthayu Yesu prabhuna kappa ginchi brathukuchu brathukuchu
Yesu naadhuni

3. Subha vartha maanamu sompugaa narulaku cheppedhamu cheppedhamu
Loka vaibhavamulanu vaanchinchaka Yesuni palikedhamu palikedhamu
Yesu naadhuni

4. Neethi kavachambu nenaru tho dhariyinchi nilichedh amu nilichedhamu
Loka ghaathakudaina pi saachi ni yedhirinchi kattedhamu kattedhamu
Yesu naadhuni

5. Soka mondhaka Yesu raakada kaasinchi ranjillu chunde dhamu
Dhootha mooka latho goodi modha moppa Yesuni pogadedhamu pogadedhamu
Yesu naadhuni$keerthana$),
    ($keerthana$వెరువనేల మనస$keerthana$, $keerthana$Andhra Kraisthava Keerthanalu$keerthana$, $keerthana$Worship$keerthana$, $keerthana$వెరువనేల మనస క్రీస్తుని వేడవే నా మనస
ఇరుకున పడియెడు వేళలో క్రీస్తుని చరణము చేరువ చేరిన సుఖమది
వెరువనేల మనస

1. సోధన కాలమున క్రీస్తుని బోధకు చెవినిమ్మ
సాధించెడు సాతానుని వల మరి ఛేదించెడు నిక బెదరకు
వెరువనేల మనస

2. పాపపు స్త్రీ వచ్చి పరిమళ తైలము తా తెచ్చి
పాపమెడలునని తనలో ననుకొని యేపున క్రీస్తుని నెలమి భజించెను
వెరువనేల మనస

3. గుడ్డివాడు నిలిచి మార్గము బడ్డ యేసుని పిలిచి
చెడ్డవాడనని చేయి విడవకు మన దొడ్డ క్రీస్తు కందోయి నొసంగెను
వెరువనేల మనస

4. గాసిబడుచు రోగియగు చెళి ఆసచేత వచ్చి
వాసిగా యేసుని వస్త్రమంటి సుఖవాసియయ్యె ప్రభు యేసుని కృపచే
వెరువనేల మనస

5. లాజరుండు మృతుడై పడువేళ సమాధికి వచ్చి
లాజరా యని బల్ కరుణను పిలువగా రాజిల బ్రతికెను ప్రాణాన్వితుడై
వెరువనేల మనస

6. పరిసయ్యుని లోని భావము ప్రభు తా గనుగొనుచు
తిరిగి పొమ్ము నీ దురితము వెడలెను వెరువకుమని ఆదరముగా పలికెను
వెరువనేల మనస$keerthana$, $keerthana$Veruvanela manasa Kreesthuni vedave naa manasa
Yiruku napadiyedu velalo Kreesthuni charanamu cheruva cherina sukhamadhi
Veruvanela manasa

1. Sodhana kaalamuna Kreesthuni bodhaku chevinimma
Saadhinchedu saa thaanuni vala mari chedhinchedu nika bedharaku
Veruvanela manasa

2. Paapapu sthree vachchi parimala thailamu thaa thechchi
Paapa medalu nani thanalo nanukoni yepuna Kreesthuni nelami bhajinchenu
Veruvanela manasa

3. Gruddi vaadu nilichi maargamu badda Yesuni pilichi
Cheddavaadanani cheyi vidavaku mana dhodda Kreesthu kandhoyi nosangenu
Veruvanela manasa

4. Gaasi baduchu rogi yagu cheli aasa chetha vachchi
Vaasigaa Yesuni vasthra manti sukha vaasi yayye prabhu Yesuni krupache
Veruvanela manasa

5. Laajarundu mruthudai padu ve la samaadhiki vachchi
Laazaraa yani balkarunanu piluvaga raajila brathikenu praanaanvithudai
Veruvanela manasa

6. Parisayyuni loni bhaavamu prabhu thaa ganugonuchu
Thirigi pommu nee dhurithamu vedalenu veruvaku mani aadharamuga palikenu
Veruvanela manasa$keerthana$),
    ($keerthana$దినదినమునకు దిక్కు నీవే$keerthana$, $keerthana$Gollapalli Nathaniel$keerthana$, $keerthana$Worship$keerthana$, $keerthana$దినదినమునకు దిక్కు నీవే మా దేవుడా మమ్ము
కనిపెట్టి కాపాడ నెపుడు కర్తవీవే కర్తవీవే
దినదినమునకు

1. పనికిమాలిన వారము పాపిష్టులము నీదు
కనికరమును జూచి కృపతో గావు మమ్ము గావు మమ్ము
దినదినమునకు

2. పాపమైన లోకమైన పిశాచకమైన మమ్ము
బట్టి రక్షింప వచ్చిన ప్రాపు నీవే ప్రాపు నీవే
దినదినమునకు

3. కష్టములు కాని సోధనలు మమ్ము చుట్టుకొనగ నీ కృప నెంతో
చూపుదువే చూపుదువే
దినదినమునకు

4. నిందలైన దెబ్బలైన నీదు నామమున మేము
పొందబోవు కాలమందు తండ్రి నీవే తండ్రి నీవే
దినదినమునకు

5. సత్యమైన వాఖ్యమిచ్చి సారమును తెలిపి నీదు
నిత్యజీవ మార్గమందు నిలిపితివే నిలిపితివే
దినదినమునకు

6. ఆస గొల్పి ఆత్మలో నాకనుభవమొందించి నీకు
దాసులమై బ్రతుకునట్లు ధైర్యమిమ్ము ధైర్యమిమ్ము
దినదినమునకు

7. విశ్వాస నిరీక్షణ ప్రేమ లింపుగా మాకు నీవు
శాశ్వతముగా పంపించుమీ శ్రేష్ఠముగా శ్రేష్ఠముగా
దినదినమునకు$keerthana$, $keerthana$Dhina dhinamunaku dhikku neeve maa dhevudaa mammu
Kanipetti kaapaada nepudu kartha veeve kartha veeve
Dhina dhinamunaku

1. Paniki maalina vaaramu paapishtulamu needhu
Kanikaramunu joochi krupatho gaavu mammu kaavu mammu
Dhina dhinamunaku

2. Paapamaina lokamaina pi saachaka maina mammu
Bhatti rakshimpa vachchina praapu neeve praapu neeve
Dhina dhinamunaku

3. Kashtamulu kaani sodhanalu mammu chuttu konaga nee krupa nentho
Choopudhuve choopudhuve
Dhina dhinamunaku

4. Nindhalaina dhebbalaina needhu naamamuna memu
Pondha bovu kaalamandhu thandri neeve thandri neeve
Dhina dhinamunaku

5. Sathyamaina vaakhya michchi saaramunu thelipi needhu
Nithya jeeva maarga mandhu nilipithive nilipithive
Dhina dhinamunaku

6. Aasa golpi aathmalo naa kyaanubhava mondhinchi neeku
Dhaasulamai brathuku natlu dhairya mimmu dhairya mimmu
Dhina dhinamunaku

7. Visvaasa nireekshana prema limpugaa maaku neevu
Saasva thamuga pampinchu mee sreshtamuga sreshtamuga
Dhina dhinamunaku$keerthana$),
    ($keerthana$పాడుదును క్రీస్తు పేర$keerthana$, $keerthana$Allaari Peda Viraswami$keerthana$, $keerthana$Praise$keerthana$, $keerthana$పాడుదును క్రీస్తు పేర పదము నెంతో వేడుదు నా దివ్యగురు నివ్విధము
చూడ చూడ మదిలో నెంతో వేడుకగా మీరే వింత రేడు బోలిన వాడిహ లేదు లేదండు నహహా
పాడుదును క్రీస్తు పేర పదము

1. పెక్కు పాపములలోన మనగి నాదు తక్కువ బుద్ధిచే నందనగి
దిక్కు గానకనుండువేళ దిక్కై చనుదెంచి మరల గ్రక్కున కరము చాచి చక్కికి చేర్చి ప్రోచె
పాడుదును క్రీస్తు పేర పదము

2. మోసపు లోక వాంఛలను వట్టి ఆశలతో కూడికొన్న కలలు
రోసితి గాన వాని యేసుతో కూడుకొంటి విషమైనను లేమి లేశము లేదను స్వామి
పాడుదును క్రీస్తు పేర పదము

3. పాయనెన్నటికి వాసిగా బాస త్రోయను త్రోయనని చేసెగా
రోయక నన్నా విభుడు సాయమై రక్షించునెపుడు నా అనీతి భయములు మాని ఆయనే జయం జయమని
పాడుదును క్రీస్తు పేర పదము

4. చాలు చాలు పాపమా నీ చెలిమి నిత్యకాలము కలిగించు మృత్యుకలిమి
ఏలికైన నా ఇమ్మానుయేలు నాయందు దయను మేలిమి నగపరచునట్టి జాలి నే కంటి గాన
పాడుదును క్రీస్తు పేర పదము

5. ధరలో దేనికి భయపడను ఎట్టి తరుణమైనను చేయి విడను
కరుణామయుండు నన్ను కరుణ నేర్పరచి మున్ను మరణమందును వాని శరణం నా శరణమని
పాడుదును క్రీస్తు పేర పదము$keerthana$, $keerthana$Paadudhunu Kreesthu pera padhamu nentho vedudhu naa dhivyaa guru nivvidhamu
Chooda chooda madhilo nentho vedukagaa meere vintha redu bolina vaadiha ledu ledandu nahahaa
Paadudhunu Kreesthu pera padhamu

1. Pekku paapamulalona managi naadhu thakkuva budhdhiche nandhanagi
Dhikku gaanaka nundu vela dhikkayi chanudhenchi marala grakkuna karamu chaachi chakkiki cherchi proche
Paadudhunu Kreesthu pera padhamu

2. Mosapu loka vaanchalanu vatti aasalatho koodikonna kalalu
Rosithi gaana vaani Yesutho koodukonti visa mainanu lemi lesamu ledhanu svaami
Paadudhunu Kreesthu pera padhamu

3. Paaya nennatiki vaasigaa baasa throyanu throyanu ani chesegaa
Royaka nannaa vibhudu saayamai rakshinchu nepudu naa aneethi bhayamulu maani aayane jayam jayamani
Paadudhunu Kreesthu pera padhamu

4. Chaalu chaalu paapamaa nee chelimi nithya kaalamu kaliginchu mruthyu kalimi
Yelikaiana naa yimmaanu yelu naayandhu dhayanu melimi nagaparachu natti jaali ne kanti gaana
Paadudhunu Kreesthu pera padhamu

5. Dharalo dheniki bhayapadanu etti tharunamainanu cheyi vidanu
Karunaa mayundu nannu karuna nerparachi munnu maranamandhunu vaani saaranam naa saranamani
Paadudhunu Kreesthu pera padhamu$keerthana$),
    ($keerthana$జడియకుము నేనే యున్నానని$keerthana$, $keerthana$Bethala John$keerthana$, $keerthana$Worship$keerthana$, $keerthana$జడియకుము నేనే యున్నానని కడు నెనరు వాక్కిచ్చిన యేసుని
అడుగుజాడలు వెంబడించి నడుచుకొనరాదా జీవా
ఇడుమలధికము కలిగిన ప్రభుని కడకు చేరరాదా
జడియకుము నేనే యున్నానని

1. ఇప్పుడు నిను బాధపరచెడి ముప్పులన్ తలపోసి తప్పక
గొప్ప ప్రేమార్ధంపు శిఖకు నొప్పియుండరాదా
నీ తప్పులన్ విడి ప్రభువునందు మెప్పు పొందరాదా
జడియకుము నేనే యున్నానని

2. ఘనము ధనము సౌఖ్యంబు పోయి వ్యసనము సోధనమున్న యోబు
మనసు దృఢము చేసి ప్రభుని మహిమపరపలేదా
నీ మనసు దృఢంబటుల జేసి మహిమపరపరాదా
జడియకుము నేనే యున్నానని

3. బీద లాజరుండు భువిని బాధ నొందిన సాదృశ్యంపు బోధన
నీ మానసమున పాదుకొనలేదా అతడాదరింపబడిన విధము మోదమియ్యలేదా
జడియకుము నేనే యున్నానని

4. మున్ను స్తెఫనును రాళ్లతో గొట్టుచున్న పగతుర కొరకు దేవుని
మిన్నువైపున జూచి యోర్చి మన్ననడుగలేదా
నీ కున్న శ్రమలటు లోర్చ ప్రభువు తెన్ను జూపలేదా
జడియకుము నేనే యున్నానని

5. భక్తజనులను ఖైదుకు నీడ్చి బాధలు గావించినప్పుడు
శక్తిహీనుల మంచు యేసుని శక్తి నమ్మలేదా
యా యుక్తసహాయము దొరకువరకా సకితియుండలేదా
జడియకుము నేనే యున్నానని$keerthana$, $keerthana$Jadiyakumu ne ne yunnaanani kadu nenaru vaakkichchina Yesuni
Adugu jaadalu vembadinchi naduchu kona raadhaa jeevaa
Yiduma ladhikamu kaligina prabhuni kadaku chera raadhaa
Jadiyakumu ne ne yunnaanani

1. Eippudu ninu baadha parachedi muppulan thalaposi thappaka
Goppa premaardhampu sikhaku noppi yunda raadhaa
Nee thappulan vidi prabhuvu nandhu meppu pondha raadhaa
Jadiyakumu ne ne yunnaanani

2. Ghanamu dhanamu sowkhyambu poyi vya sanamu sodhana munna yobu
Manasu dhrudamu chesi prabhuni mahima parapa ledhaa
Nee manasu dhrdambatula jesi mahima parapa raadhaa
Jadiyakumu ne ne yunnaanani

3. Beedha laazarundu bhuvini baadha nondhina saadhrusyam pu bodhana
Nee maanasamuna paadhukona ledhaa atha daadharimpa badina vidhamu modha miyya ledhaa
Jadiyakumu ne ne yunnaanani

4. Munnu sthephanunu raallatho gottu chunna pagathura koraku dhevuni
Minnu vaipuna joochi yorchi manna naduga ledhaa
Nee kunna srama latu lorcha prabhuvu thennu choopa ledaa
Jadiyakumu ne ne yunnaanani

5. Bhaktha janulanu khaidhuku needchi baadhalu gaavinchi nappudu
Sakthi heenula Manchu Yesuni sakthi namma ledhaa
Yaa yuktha sahaayamu dhoraku varakaa sakithi nunda ledhaa
Jadiyakumu ne ne yunnaanani$keerthana$),
    ($keerthana$దేవుడే నాకాశ్రయంబు$keerthana$, $keerthana$Panthagani Paradesi$keerthana$, $keerthana$Praise$keerthana$, $keerthana$దేవుడే నాకాశ్రయంబు దివ్యమైన దుర్గము
మహావినోదుడాపదల సహాయుడై నన్ బ్రోచును
అభయమభయమభయమెప్పుడానందమానందమానందమౌగా
దేవుడే నాకాశ్రయం

1. పర్వతములు క్షదిలిన నీ ఉర్వి మారుపడినను
సర్వమున్ ఘోషించుచు నీ సంద్రముప్పొంగినన్ అభయమభయమభయం
దేవుడే నాకాశ్రయం

2. దేవుడెప్డు తోడుగాక దేశము వర్ధిల్లును
ఆ తావునందు ప్రజలు మిగుల ధన్యులై వసింతురు అభయమభయమభయం
దేవుడే నాకాశ్రయం

3. రాజ్యముల్ కంపించిన భూరాష్ట్రముల్ ఘోషించినన్
పూజ్యుడౌ యెహోవా వైరిబూని సంహరించును అభయమభయమభయం
దేవుడే నాకాశ్రయం

4. విల్లు విరచు నాయన తెగ బల్లెము నరకు నాయన
చెల్లచెదర జేసి రిపుల నెల్ల త్రుంచు నాయనే అభయమభయమభయం
దేవుడే నాకాశ్రయం

5. పిశాచి పూర్ణబలము నాతో పెనుగులాడ జడియును
నశించి శత్రుగణము దేవునాజ్ఞ వలన మడియును అభయమభయమభయం
దేవుడే నాకాశ్రయం

6. కోటయు నాశ్రయమునై యాకోబు దేవుడుండగా
ఏటికింక వెరవవలయు నెపుడు నాకు పండుగ అభయమభయమభయం
దేవుడే నాకాశ్రయం$keerthana$, $keerthana$Dhevude naa kaasrayambu dhivyamaina dhurgamu
Mahaa vinodhu daapadhala sa haayudai nan brochunu
Abhaya mabhaya mabhaya meppu daanandh maanandha maanandha mowga
Dhevude naa kaasrayam

1. Parvathamulu ksdhilina nee yurvi maaru padinanu
Sarvamun ghoshinchuchu nee sandhra mupponginan abhaya mabhaya mabhaya
Dhevude naa kaasrayam

2. Dhevu depdu thodu gaaka dhesamu vardhillunu
Aa thaavu nandhu prajalu migula dhanyulai vasinthuru abhaya mabhaya mabhaya
Dhevude naa kaasrayam

3. Raajyamul kampinchina bhoo raashtramul ghoshinchinan
Poojyudow yohova vairi booni samharinchunu abhaya mabhaya mabhaya
Dhevude naa kaasrayam

4. Villu virachu naayana thega ballemu naraku naayana
Chella chedhara jesi ripula nella thrunchu naayane abhaya mabhaya mabhaya
Dhevude naa kaasrayam

5. Pisaachi poorna balamu naatho penugu laada jadiyunu
Nasinchi sathru ganamu dhevu naajna valana madiyunu abhaya mabhaya mabhaya
Dhevude naa kaasrayam

6. Kotayu naasrayamunai yaa kobu dhevu dundaga
Eti keenka verava valayu nepudu naaku panduga abhaya mabhaya mabhaya
Dhevude naa kaasrayam$keerthana$),
    ($keerthana$మనసునిచ్చి వినుమా$keerthana$, $keerthana$Chetty Bhanumurthy$keerthana$, $keerthana$Worship$keerthana$, $keerthana$మనసునిచ్చి వినుమా మది ననుసరించి చనుమా మనసునిచ్చి వినుమా

1. అరయ యేసు సిలువ అది అమరపురికి త్రోవ
ఆ రమ్యమైన త్రోవ అది అనుసరించినావా అది అరసి చూచినావా
మనసునిచ్చి వినుమా

2. అది నడచి నడచి పోవును ఆనందమిచ్చి చనును
అది యేసు సిలువ మ్రాను అది అనుసరింపదగును అది అందరు చనదగును
మనసునిచ్చి వినుమా

3. రక్తమయపు బాట నీ ముక్తికదియే యూట
భక్తులందరి యెదుట సద్భక్తి మెరయు పాటలను రక్తి పాడెదరచట
మనసునిచ్చి వినుమా

4. ఎంత పాపమైన మదికెంత భారమైన
ఎంత దయయో గాని అది ఎంత కృపయో గాని అది శాంతినిచ్చు లోన
మనసునిచ్చి వినుమా

5. సాటిలేని దారి మన స్వామి చూపు దారి
మేటి కల్వరి దారి జనకోటి దుర్గుణహారి మన కోటకు రహదారి
మనసునిచ్చి వినుమా

6. వలదు లోకమేల నీ వలపు నాకికేల
నిలువుమింక చాలు నను పిలుచు యేసు మ్రోల నే గొలుతు కాలమెల్ల
మనసునిచ్చి వినుమా$keerthana$, $keerthana$Manasu nichchi vinumaa madhi nanusarinchi chanumaa Manasu nichchi vinumaa

1. Araya Yesu siluva adhi amara puriki throva
Aa ramyamaina throva adhi anusarinchi naava adhi arasi chu uchinaavaa
Manasu nichchi vinumaa

2. Adhi nadachi nadaci ponu aanandha michchi chanunu
Adhi Yesu siluva mraanu adhi anusarimpa dhagunu adhi andharu chana dhagunu
Manasu nichchi vinumaa

3. Raktha mayapu baata nee mukthi kadhiye yoota
Bhakth ulandhari yedhuta sadhbhakthi merayu paata lanu rakthi paadedha rachata
Manasu nichchi vinumaa

4. Entha paapa maina madhi kentha bhaaramaina
Entha dhayayo gaani adhi yentha krupayo gaani adhi saanthi nichchu lona
Manasu nichchi vinumaa

5. Saati leni dhaari mana svaami choopu dhaari
Meti kalvari dhaari jana koti dhurguna haari mana kotaku raha dhaari
Manasu nichchi vinumaa

6. Valadhu lokamela nee valapu naa kikela
Niluvu minka chaalu nanu piluchu Yesu mrola ne goluthu kaalamella
Manasu nichchi vinumaa$keerthana$),
    ($keerthana$పయనమైయున్నానయ్యా నీ పాదాంబుజముల సన్నిధికి$keerthana$, $keerthana$Purushotham Chowdhary$keerthana$, $keerthana$Worship$keerthana$, $keerthana$పయనమైయున్నానయ్యా నీ పాదాంబుజముల సన్నిధికి
ప్రభు యేసు నాతో నుండవే నీవు
దీనుడ భవదాధీనుడ నను కృపతో నడిపించుమే
దూత నదే సింహధ్వానముతో మృతి వచ్చుచున్నది
దాన భయోత్పాతము తొలగింపవే

1. సరణిలోనే బోవునపుడు శ్రమలెన్నెన్నో చనుదెంచి
నా పరుగు కడ్డముగా నిలుచునేమో
మరణపు ముల్లను విరుచుటకును
దద్దుర వస్త్రాలు వేసి తొలగించుటకును
కరుణానిధి నా సరస నుండుమీ
శరణాగతునకు మరి దిక్కెవ్వరు

2. దేవా నీ దక్షిణ హస్తముతో దీనులను పట్టెదవెరవకుడను
నీ వాగ్దత్తమునకిది సమయంబు
ఆ వచనమునా జీవాధారము దైవము తల్లియు తండ్రియు దాతవు
నీవే సర్వము నిను నమ్మితి
నా త్రోవ ప్రయాణము తుద ముట్టించుము

3. పొందుగా నీ భక్తియందు దెందమానందిన్చునపుడు
సందియములెన్నెన్నో చనుదెంచి
తొందరనిడు నా త్రోవను తడగా
దాండత మిశ్రమ లణగించుటకై
సుందరమగు రవిచందంబున నా ముందట నడవవే ముదమున ప్రభువా

4. కాలంబయ్యెను రారమ్మనుచు నీల మేఘాకృతితో వచ్చి
కాలదండము జిరజిర త్రిప్పుచు
చాల భయానక లీలన్ మృత్యువు మ్రోల నిలచిన వేళను
దాళిమి ధూళి చనుంగాబోలు
భవత్కరుణాలింగన సుఖమత్తరి నొసగవే

5. నీ దివ్య రూప ధ్యానంబు నిర్మలాత్మాంతర సౌఖ్యంబు
నా దేవుని ప్రేమామృత సారం
నీ దాసుని కవి నిరత మొసంగుచు
నా దారిని గల సేదలు దీర్పను
ఆదియు మధ్యము అంతము లేని పునాదులు గల నీ సౌధము జేర్పవే$keerthana$, $keerthana$Payanamaiyunnaanayyaa nee paadaambujamula sannidhiki
Prabhu Yesu naatho nundave neevu
Deenuda bhavadhaadheenuda nanu krupatho nadipinchume
Dhootha nadhe simhadhvaanamutho mruthi vachchuchunnadhi
Dhaana bhayothpaathamu tholagimpave

1. Saranilone bovunapudu sramalennenno chanudhenchi
Naa parugu kaddamugaa niluchunemo
Maranapu mullanu viruchutakunu
Daddura vasthraalu vesi tholaginchutakunu
Karunaanidhi naa sarasa nundumee
Saranaagathunaku mari dhikkevvaru

2. Dhevaa nee dhakshina hasthamutho dheenulanu pattedhaveravakudanu
Nee vaagdhatthamunakidhi samayambu
Aa vachanamunaa jeevaadhaaramu dhaivamu thalliyu thandriyu dhaathavu
Neeve sarvamu ninu nammithi
Naa throva prayaanamu thudha muttinchumu

3. Pondhugaa nee bhakthiyandhu dhendhamaanandhinchunapudu
Sandhiyamulennenno chanudhenchi
Thondharanidu naa throvanu thadagaa
Dhaandatha misrama lanaginchutakai
Sundharamagu ravichandhambuna naa mundhata naduvave mudhamuna Prabhuvaa

4. Kaalambayyenu raarammnuchu neela meghaakruthitho vachchi
Kaaladhandamu jirajira thrippuchu
Chaala bhayaanaka leelan mruthyuvu mrola nilachina velanu
Dhaalimi dhooli chanungaabolu
Bhavathkarunaalingana sukhamaththari nosagave

5. Nee dhivya roopa dhyaanambu nirmalaathmaanthara sowkhyambu
Naa Dhevuni premaamrutha saarambu
Nee dhaasuni kavi niratha mosanguchu
Naa dhaarini gala sedhalu dheerpanu
Aadhiyu madhyamu anthamu leni punaadhulu gala nee sowdhamu jerpave$keerthana$),
    ($keerthana$పరదేశి పుణ్య క్షేత్ర యాత్ర పోవుచుందువా$keerthana$, $keerthana$Andhra Kraisthava Keerthanalu$keerthana$, $keerthana$Worship$keerthana$, $keerthana$పరదేశి పుణ్య క్షేత్ర యాత్ర పోవుచుందువా!
యేసు నాజ్ఞ తలపోసి మోక్షమొంద పొదును
కొండలెక్కి యేళ్లు దాటి మోక్ష రాజ్యము చేరుదాక
ముందు పోవుచుందును

2. ఒంటిగాను పోవుదువే నీకు భయముండదా?
లేదు నాకు భయమేల? స్వామి నన్ను గాచును
మోక్ష రాజ్యం చేరుదాక యేసు నాకు త్రోవ చూప
ముందు పోవుచుందును

3. పరదేశి మోక్షమందు నీకు లాభముండునా!
నిత్యానంద సువిశ్రాంతి యందు నుండు లాభము
జీవనది నీళ్లు త్రాగి యేసుతో సదా వసింప
ముందు పోవుచుందును

4. పరదేశి నీతో నేను యాత్ర చేయ వచ్చునా?
రమ్ము నాతో గూడ రమ్ము యేసు నిన్ను రమ్మనెన్
మార్గాయాసమైన నేమి మాకు మోక్షం చిక్కు వేళ
సువిశ్రాంతి కలుగును$keerthana$, $keerthana$Paradesi punya kshethra yaathra povuchundhuvaa!
Yesu naajna thalaposi mokshamondha podhunu
Kondalekki yellu dhaati moksha raajyamu cherudhaaka
Mundhu povuchundhunu

2. Ontigaanu povudhuve neeku bhayamundadhaa?
Ledhu naaku bhayamela? Swaami nannu gaachunu
Moksha raajyam cherudhaaka Yesu naaku throva choopa
Mundhu povuchundhunu

3. Paradesi mokshamandhu neeku laabhamundunaa!
Nithyaanandha suvisraanthi yandhu nundu laabhamu
Jeevanadhi neellu thraagi Yesutho sadhaa vasimpa
Mundhu povuchundhunu

4. Paradesi neetho nenu yaathra cheya vachchunaa?
Rammu naatho gooda rammu Yesu ninnu rammanen
Maargaayaasamaina nemi maaku moksham chikku vela
Suvisraanthi kalugunu$keerthana$),
    ($keerthana$మనసానందము పొందుట కన్నను$keerthana$, $keerthana$Purushotham Chowdhary$keerthana$, $keerthana$Worship$keerthana$, $keerthana$మనసానందము పొందుట కన్నను మరి ఏ భాగ్యము కలదన్న
అనుమానము లిక అఖిల సుఖంబులు దినమొక గడికొక తీరై యుండును
మనసానందము

1. ధితముగ ప్రార్థన యను ఖడ్గము గని తిరుగు పిశాచము వేరచన్న
పటు దీప్తులు గల ప్రభు శాస్త్రోక్తులు బహు సంశయ పంకము నింకించును
మనసానందము

2. సాధు జనోత్తమ క్రైస్తవ సంగతి సమకూడిన మేలౌనన్న
శోధనలన్నిటి స్థిరముగ నోర్చెడి శుభమతి కన్నను సుఖమేమున్నది
మనసానందము

3. ధ్యానువున దానను వానికి దురితము దగిలెడు విధి గనవలెనన్న
యొనరగ క్రీస్తుని వధ్యాస్తంభము గని విశ్వాసము గట్టిగ పెంచిన
మనసానందము

4. క్షమయును స్నేహము ప్రభు కడ నేర్పిన శత్రువు లిక భువి లేరన్న
సమదృష్టి జగజ్జనుల కనుంగొను సత్క్రైస్తవులకు సాధనమనదగు
మనసానందము

5. పరమ దయానిధి క్రీస్తుని బలమున పాప భారంబులు విడునన్న
పరిశుద్ధాత్ముని బంధుత్వంబున అరమర చీకటులన్నియు తొలగును
మనసానందము$keerthana$, $keerthana$Manasaanandhamu pondhuta kannanu mari ye bhaagyamu kaladhanna
Anumaanamu lika akhila sukambulu dhinamoka gadikoka theerai yundunu
Manasaanandhamu

1. Dhithamuga praardhana yanu khadgamu gani thirugu pisaachamu verachanna
Patu dheepthulu gala Prabhu saasthrokthulu bahu samsaya pankamu ninkinchunu
Manasaanandhamu

2. Saadhu janotthama Kraisthava sangathi samakoodina melounanna
Sodhanalanniti sthiramuga norchedi subhamathi kannanu sukhamemunnadhi
Manasaanandhamu

3. Dhyaanuvuna dhaananu vaaniki dhurithamu dhagiledu vidhi ganavalenanna
Yonaraga Kreesthuni vadhyaasthambhamu gani visvaasamu gattiga penchina
Manasaanandhamu

4. Kshamayunu snehamu Prabhu kada nerpina sathruvu lika bhuvi leranna
Samadhrushti jagajjanula kanungonu sathkraisthavulaku saadhnamanadhagu
Manasaanandhamu

5. Parama dhayaanidhi Kreesthuni balamuna paapa bhaaramulu vidunanna
Parisuddhaathmuni bandhuthvambuna aramara cheekatulanniyu tholagunu
Manasaanandhamu$keerthana$),
    ($keerthana$మా యేసు క్రీస్తుని మరుగు గల్గెను రా$keerthana$, $keerthana$Purushotham Chowdhary$keerthana$, $keerthana$Worship$keerthana$, $keerthana$మా యేసు క్రీస్తుని మరుగు గల్గెను రా
నా యాత్మ ఘన రక్షా నగమెక్కెను రా
మా యేసు క్రీస్తుని

1. ముందు నాలో పాపములు చూడబడెరా
దెందము తా నన్నిటిని నొప్పుకొనెరా
అందుకై పలు దుఃఖమాత్మ చెందెనురా
సందేహములు వీడు జాడ కంగొనెరా

2. సువిశేష బోధన చెవులాలించెనురా
నవివేక శాస్త్రోక్తులంటు వీడెనురా
నవ సత్క్రైస్తవ గోష్ఠి భువి నాకబ్బెనురా
వివిధములగు వేల్పులు విషమైరి గదా

3. బాధ గురువుల మోము బహు లజ్జంబడెరా
గాఢ మంత్రములన్ని కడగండ్లయి చెడెరా
శోధించి నా యాత్మ శుద్ధి గోరెనురా
సాధించి ప్రభు క్రీస్తు శరణు జొచ్చెనురా

4. మతిలోని లోతు మర్మము గానబడెరా
మితిలేని ఘన పాపమే నిండుకొనెరా
హితముగా తన జీవమిచ్చె క్రీస్తుడు రా
మృతిచేత మన పాప వితతి గొట్టెనురా

5. కులగోత్రముల బుద్ధి కుటిలంబు తెగెరా
బలవత్ పిశాచ శృంఖలము విరిగెనురా
సిలువ మోసిన వాని చిర సౌఖ్యోన్నతిరా
నెలవుగా నాలోన నిలచి యున్నదిరా$keerthana$, $keerthana$Maa Yesu Kreesthuni marugu galgenu raa
Naa yaathma ghana rakshaa nagamekkenu raa
Maa Yesu Kreesthuni

1. Mundhu naalo paapamulu choodabaderaa
Dhendhamu thaa nannitini noppukoneraa
Andhukai palu dhukkamaathma chendhenuraa
Sandhehamulu veedu jaada kangoneraa

2. Suvisesha bodhana chevulaalinchenuraa
Naviveka saasthrokthulantu veedenuraa
Nava sathkraisthava goshthi bhuvi naakabbenuraa
Vividhamulagu velpulu vishamairi gadhaa

3. Baadha guruvula momu bahu lajjaambaderaa
Gaadha manthramulanni kadagandlayi chederaa
Sodhinchi naa yaathma suddhi gorenuraa
Saadhinchi Prabhu Kreesthu saranu jochchenuraa

4. Mathiloni lothu marmamu gaanabaderaa
Mithileni ghana paapame nindukoneraa
Hithamugaa thana jeevamichche Kreesthudu raa
Mruthichetha mana paapa vithathi gottenuraa

5. Kulagothramula buddhi kutilambu thegeraa
Balavath pisaacha srunkhalamu virigenuraa
Siluva mosina vaani chira sowkhyonnathiraa
Nelavugaa naalona nilachi yunnadhiraa$keerthana$),
    ($keerthana$జీవము పోవగన్ దేవుని సన్నిధి$keerthana$, $keerthana$Burnard Lucas$keerthana$, $keerthana$Worship$keerthana$, $keerthana$జీవము పోవగన్ దేవుని సన్నిధి జీవుడు చేరున్
జీవము పోవగన్

1. పుష్పము రాలగన్ భాష్పము లేలన్
పుష్పము వాడిన పుష్కల ఫలమగున్

2. నిధనమొందగ నిద్దుర పోవుటే
రోదనముండదు బాధ ముగించెన్

3. నష్టము భావమై కష్టము దీరున్
ఇష్టముతో ప్రభు యింటను జేర్చును

4. పరమున జొరగన్ హర్షము నొందన్
మరణము గెలిచిన సర్వదా జీవించున్

5. యేసుడు లేచెన్ దాసుడు లేచున్
భాసుర గృహమున వాసము చేయున్$keerthana$, $keerthana$Jeevamu povagan Dhevuni sannidhi jeevudu cherun
Jeevamu povagan

1. Pushpamu raalagan bhaashpamu lelan
Pushpamu vaadina pushkala phalamagun

2. Nidhanamondhaga nidhura povute
Rodhanamundadhu baadha muginchen

3. Nashtamu bhaavamai kashtamu dheerun
Ishtamutho Prabhu yintanu jerchunu

4. Paramuna joragan harshamu nondhan
Maranamu gelichina sarvadhaa jeevinchun

5. Yesudu lechen dhaasudu lechun
Bhaasura gruhamuna vaasamu cheyun$keerthana$),
    ($keerthana$నిదుర పోయినట్టి నీ పాద సేవకుని$keerthana$, $keerthana$Pulipaka Jagannadhamu$keerthana$, $keerthana$Worship$keerthana$, $keerthana$నిదుర పోయినట్టి నీ పాద సేవకుని
సదయుడగు తండ్రి చక్కగా దాచు
సదమలంబగు లోకమున నీ సదనమందున జేర్చి
శుద్ధుల వదలకెప్పుడు వారితో
నీ పద యుగంబుల సేవ గోరుచు
నిదుర పోయినట్టి

1. ఇత్తడి లోకమందు నీవొసంగిన పని
హితమతి నొనరించె యేసుని కృపను
సతతమును పాపంబుతోడను చాల యుద్ధమొనర్చి బ్రతుకను
అతి ముదంబున నీకు నిరతము నుతులోనర్చెడు నాసన్ బూనుచు

2. సన్నిధి జేరిన సకల వర భక్తుల
కన్నీరు తుడుచుచు కరుణ మీరంగ
నిన్ను నమ్మిన వారి నడువడి నీవు తేటగ నెరిగి వారికి
చెన్నుగను తీర్చెదవు న్యాయము సన్నుతింపగ సజ్జనావన

3. మరణ కాలంబున ధరలో క్రీస్తుని సిలువ
తిరముగా చూచిన నరులందరు
వరదుడగు రక్షకుని దయచే చిరపురము నిక్కముగా జేరుచు
గరము నేర్చురు ప్రేమ నచ్చట తరతరంబులు గడుచుచుండగ

4. పరిశుద్ధుడగు దేవ పాద సన్నిధిలోన
పరిపూర్ణానందము పాదుకొని యుండు
నరక బలములు చేరుప నేరవు పరమ జనుని సుతుల నెమ్మది
చిర దయాళుడు గాచు వారల నిరతమును తన ఆత్మ బలమున

5. యేసు నాధుని నమ్మి యిలను విడిచిన వారు
భాసిల్ల లేతురు ప్రభు శక్తి నిలను
భాసురంబగు దేహముల తన దాసులందరి కిచ్చి
మోక్ష నివాసులముగా జేసి వారల ఆస తీర్చును మాట తప్పక$keerthana$, $keerthana$Nidhura poyinatti nee paadha sevakuni
Sadhayudagu thandri chakkagaa dhaachu
Sadhamalambagu lokamuna nee sadhanamandhuna jerchi
Suddhula vadhalakeppudu vaaritho
Nee padha yugambula seva goruchu
Nidhura poyinatti

1. Iththadi lokamandhu neevosangina pani
Hithamathi nonarinche Yesuni krupanu
Sathathamunu paapambuthodanu chaala yudhdhamonarchi brathukanu
Athi mudhambuna neeku nirathamu nuthulonarchedu naasan boonuchu

2. Sannidhi jerina sakala vara bhakthula
Kanneeru thuduchuchu karuna meeranga
Ninnu nammina vaari naduvadi neevu thetaga nerigi vaariki
Chennuganu theerchedhavu nyaayamu sannuthimpaga sajjanaavana

3. Marana kaalambuna dharalo Kreesthuni siluva
Thiramugaa choochina narulandharu
Varadhudagu rakshakuni dhayache chirapuramu nikkamugaa jeruchu
Garamu nerthuru prema nachchata tharatharambulu gaduchuchundaga

4. Parisuddhudagu Dheva paadha sannidhilona
Paripoornaanandhamu paadhukoni yundu
Naraka balamulu cherupa neravu parama januni suthula nemmadhi
Chira dhayaaludu gaachu vaarala nirathamunu thana aathma balamuna

5. Yesu naadhuni nammi yilanu vidichina vaaru
Bhaasilla lethuru Prabhu sakthi nilanu
Bhaasurambagu dhehamula thana dhaasulandhari kichchi
Moksha nivaasulamugaa jesi vaarala aasa theerchunu maata thappaka$keerthana$),
    ($keerthana$మరణమునకు విజయమేది$keerthana$, $keerthana$Thuluri Cornelius$keerthana$, $keerthana$Worship$keerthana$, $keerthana$మరణమునకు విజయమేది మరణమోడి పోయెరా
మరణమోడి యేసు ప్రభువు మరల బ్రతికి లేచెరా
మరణమునకు విజయమేది

1. క్షయమందు విత్తబడి అక్షయమునందు లేచురా
ప్రియుడు క్రీస్తునందు మృతులు పెంపొసంగు ధన్యులు

2. లౌకిక దేహము విడి పరలోక దేహి యగునురా
భీకర యోర్దాను యేసు ప్రేమతో దాటించురా

3. ధరణి దుఃఖ బాధలన్ని ధరణి యందే విడుతుము
పరమ దేవుడుండునట్టి పరదేశునకు పోదుము

4. గగన వీధి నుండి యేసు గ్రక్కున వేంచేయురా
జగతి సర్వ మృతుల నొక్క క్షణములో బ్రతికించురా

5. బూర రావమాలకించి భూమి యెల్ల వణకురా
వారధిలో మృతులు జీవధారులై లేచుదురు రా

6. భక్తులు విశ్వాసమునకు ఫలము నొందబోదురు
ముక్తి కిరీటము ధరించి రక్తితో జీవింతురు

7. కరుణ లేని మనమునకు వెరవకుండ నుండుడి
మరణ విజయుడైన ప్రభుని చరణములు నుతించుడి$keerthana$, $keerthana$Maranamunaku vijayamedhi maranamodi poyeraa
Maranamodi Yesu Prabhuvu marala brathiki lecheraa
Maranamunaku vijayamedhi

1. Kshayamandhu viththabadi akshayamunandhu lechuraa
Priyudu Kreesthunandhu mruthulu pemposangu dhanyulu

2. Lowkika dhehamu vidi paraloka dhehi yagunuraa
Bheekara Yordhaanu Yesu prematho dhaatinchuraa

3. Dharani dhukka baadhalanni dharani yandhe viduthumu
Parama Dhevudundunatti paradheshunaku podhumu

4. Gagana veedhi nundi Yesu grakkuna vencheyuraa
Jagathi sarva mruthula nokka kshanamulo brathikinchuraa

5. Boora raavamaalakinchi bhoomi yella vanakuraa
Vaaradhilo mruthulu jeevadhaarulai lechudhuru raa

6. Bhakthulu visvaasamunaku phalamu nondhabodhuru
Mukthi kireetamu dharinchi rakthitho jeevinthuru

7. Karuna leni manamunaku veravakunda nundudi
Marana vijayudaina Prabhuni charanamulu nuthinchudi$keerthana$),
    ($keerthana$లేచు దినము వచ్చును$keerthana$, $keerthana$Medikayala Saduvu$keerthana$, $keerthana$Worship$keerthana$, $keerthana$లేచు దినము వచ్చును మృతులెల్ల నిక లేచు దినము వచ్చును
వేచి యిల నున్నట్టి విమలులెల్ల నడుపు
లేచి ప్రభుని నెదురుకొందు రానందముతో
లేచు దినము వచ్చును

1. యేసు మేఘారూఢుడై యిలకు దిగ వాసిగా దూతలపుడు
భాసురంబుగా బాకాపై నినాదము చేయగ
సమాధుల నిద్ర గాంచు జనులెల్లరు

2. కడబూర ధ్వని చేయగ మడిసిన వారు తడవు చేయక లేతురు
ఎడతెగక ప్రభు నొద్ద కడు సంతోషంబుతో
విడువక యుందురా విమల లోకమునందు

3. ఘన మహిమన్ ప్రభువు రాగన్ కడలి యపుడు తన యందుండెడి శవములన్
ఘనముగా గగనము తన యందుండెడి మృతులన్
వినయంబుతో తెచ్చి విభుని కప్పగింప

4. అరయంగ నీతిపరులానందమున అక్షర దేహులై వెలయుచున్
చిర తరానందంబు పరలోకమున నెపుడు
స్ఫురిత జీవనులగుచు పరమ సుఖమొందుదురు

5. కరుణ లేని సమాధి నిరతము నన్ను చెరపట్టి యుంచగలవే
వరదుండు క్రీస్తుండు వర దూత సేనలతో
పరివేష్టితుడై అదిగో అరుదెంచుచున్నాడు

6. మరణమా నీ ముల్లేది నరులను నింక వెరపించుచుండగలవే
మరణ సంహారుండు మహిమతో అరుదేరన్
మరణంబడుగు పడి అమరత్వంబిక నుండున్$keerthana$, $keerthana$Lechu dhinamu vachchunu mruthulella nika lechu dhinamu vachchunu
Vechi yila nunnatti vimalulella nadupu
Lechi Prabhuni nedhurukondhu raanandhamutho
Lechu dhinamu vachchunu

1. Yesu meghaaroodudai yilaku dhiga vaasigaa dhoothalapudu
Bhaasurambugaa baakaapai ninaadhamu cheyaga
Samaadhula nidhra gaanchu janulellaru

2. Kadaboora dhvani cheyaga madisina vaaru thadavu cheyaka lethuru
Edathegaka Prabhu noddha kadu santhoshambhutho
Viduvaka yundhuraa vimala lokamunandhu

3. Ghana mahiman Prabhuvu raagan kadali yapudu thana yandhundedhi savamulan
Ghanamugaa gaganamu thana yandhundedhi mruthulan
Vinayambutho thechchi vibhuni kappagimpa

4. Arayanga neethiparulaanandhamuna akshara dhehulai velayuchun
Chira tharaanandhambu paralokamuna nepudu
Sphuritha jeevanulaguchu parama sukhamondhudhuru

5. Karuna leni samaadhi nirathamu nannu cherapatti yunchagalave
Varadhundu Kreesthundu vara dhootha senalatho
Pariveshtithudai adhigo arudhenchuchunnaadu

6. Maranamaa nee mulledhi narulanu ninka verapinchuchundagalave
Marana samhaarundu mahimatho arudheran
Maranambadugu padi amarathvambika nundun$keerthana$),
    ($keerthana$అంత్య దినమందు దూత బూర నూదుచుండగా$keerthana$, $keerthana$James M. Black$keerthana$, $keerthana$Worship$keerthana$, $keerthana$1. అంత్య దినమందు దూత బూర నూదుచుండగా
నిత్య వాసరంబు తెల్లవారగా రక్షణందు కొన్న వారి
పేర్లు పిలుచుచుండగా నేను కూడ చేరి యుందు నచ్చటన్
నేను కూడ చేరి యుందున్
నేను కూడ చేరి యుందున్
నేను కూడ చేరి యుందున్
నేను కూడ చేరి యుందు నచ్చటన్

2. క్రీస్తునందు మృతులైన వారు లేచి క్రీస్తుతో
పాలు పొందునట్టి యుదయంబున భక్తులారా కూడి రండి
అనుచు పిలుచుచుండగా నేను కూడ చేరి యుందు నచ్చటన్

3. ఆన యేసు సేవ ప్రత్యహంబు చేయుచుండి నే
క్రీస్తు నద్భుతంపు ప్రేమ చాటుచు కృప నొందువారి పేర్లు
యేసు పిలుచుచుండగా నేను కూడ చేరి యుందు నచ్చటన్$keerthana$, $keerthana$1. Anthya dhinamandhu dhootha boora noodhuchundagaa
Nithya vaasarambhu thellavaaragaa rakshanandhu konna vaari
Perlu piluchuchundagaa nenu kooda cheri yundhu nachchatan
Nenu kooda cheri yundhun
Nenu kooda cheri yundhun
Nenu kooda cheri yundhun
Nenu kooda cheri yundhu nachchatan

2. Kreesthunandhu mruthulaina vaaru lechi Kreesthu tho
Paalu pondhunatti yudhayambuna bhakthulaaraa koodi randi
Anuchu piluchuchundagaa nenu kooda cheri yundhu nachchatan

3. Aana Yesu seva prathyahambu cheyuchundi ne
Kreesthu nadhbuthampu prema chaatuchu krupa nondhuvaari perlu
Yesu piluchuchundagaa nenu kooda cheri yundhu nachchatan$keerthana$),
    ($keerthana$యేసుని చేతులందు యేసుని రొమ్మునన్$keerthana$, $keerthana$Fanny Crosby$keerthana$, $keerthana$Worship$keerthana$, $keerthana$1. యేసుని చేతులందు యేసుని రొమ్మునన్
నాకు నభయమందు అందే పరుండెదన్
దూతలు పాడుచుండు కీర్తన వింటివా?
నా మామందు నుండి పొందు సుహంబహా!
యేసుని చేతులందు యేసుని రొమ్మునన్
నాకు నభయమందు అందే పరుండెదన్

2. యేసుని చేతులందు మిక్కిలి క్షేమము
ఏ దుఃఖ బాధలైనను అచ్చోట జేరవు
పాపపు భీతి బాధ లంటవు నన్నటన్
కన్నీరు సందియంబులు కొన్ని దినాలిటన్

3. యేసే నా ఆశ్రయంబు నాకై చావొందగా
గొల్గొత యందు నుండు నా గురి సర్వదా
చీకటి దాటు దాక ఓర్పుతో నుండెదన్
జేరెద నింక నాక మంచును నమ్మెదన్$keerthana$, $keerthana$1. Yesuni chethulandhu Yesuni rommunan
Naaku nabhayamandhu andhe parundedhan
Dhoothalu paaduchundu keerthana vintivaa?
Naa maamandhu nundi pondhu suhambahaa!
Yesuni chethulandhu Yesuni rommunan
Naaku nabhayamandhu andhe parundedhan

2. Yesuni chethulandhu mikkili kshemamu
Ye dhukka baadhalainanu achchota jeravu
Paapapu bheethi baadha lantavu nannatan
Kanneeru sandhiyambulu konni dhinaalitan

3. Yese naa aasrayambu naakai chaavondhagaa
Golgotha yandhu nundu naa guri sarvadhaa
Cheekati dhaatu dhaaka orputho nundedhan
Jeredha ninka naaka manchunu nammedhan$keerthana$),
    ($keerthana$రవి కాంతిని మించినదౌ ఒక దేశము దూరమున$keerthana$, $keerthana$Sanford F. Bennett$keerthana$, $keerthana$Worship$keerthana$, $keerthana$1. రవి కాంతిని మించినదౌ ఒక దేశము దూరమున
వర భక్తులు చూచెదరు తండ్రాశ్రయమిచ్చు నటన్
ఆహా ఆహా త్వరలో మేము చేరుదు మా స్థలమున్
ఆహా ఆహా త్వరలో మేము చేరుదు మా స్థలమున్

2. దుఃఖ బాధలు లేక సదా పూర్ణ శాంతిని పొందుచును
పరిశుద్ధుల కీర్తనలు అందు నెప్పుడు పాడెదుము

3. ప్రేమ సాగరుడౌ జనకున్ మాకు నిచ్చిన మేలులకై
మా కృతజ్ఞత చూపుచును నిత్యమున్ స్తుతియించెదము$keerthana$, $keerthana$1. Ravi kaanthini minchinadhow oka dhesamu dhooramuna
Vara bhakthulu choochedharu thandraasrayamichchu natan
Aahaa aahaa thvaralo memu cherudhu maa sthalamun
Aahaa aahaa thvaralo memu cherudhu maa sthalamun

2. Dhukka baadhalu leka sadhaa poorna saanthini pondhuchunu
Parisuddhula keerthanalu andhu neppudu paadedhumu

3. Prema saagarudow janakun maaku nichchina melulakai
Maa kruthajnatha choopuchunu nithyamun sthuthiyinchedhamu$keerthana$),
    ($keerthana$శృంగార ద్వారంబు మా యేసు మోక్ష మార్గంబునకు$keerthana$, $keerthana$Thupili Yohanu$keerthana$, $keerthana$Worship$keerthana$, $keerthana$శృంగార ద్వారంబు మా యేసు మోక్ష మార్గంబునకు ఎంతో శృంగార ద్వారము
శృంగార ద్వారంబు

1. పాలును తేనెయు భారెడి కానాను ప్రదేశ భూములకు ప్రవేశ పెట్టు
శృంగార ద్వారంబు

2. యెరూషలేమాలయ పరిశుద్ధ స్థలమందు పరిశుద్ధ జనులుగా ప్రవేశ పెట్టు
శృంగార ద్వారంబు

3. అత్యంత పరిశుద్ధ స్థలమందు మమ్ము నిత్యంబు యాజకులుగాను జేర్చు
శృంగార ద్వారంబు

4. ఇరుకైన నెమది సరియైన ద్వారంబు సంకటంబైనను సౌఖ్యాన జేర్చు
శృంగార ద్వారంబు$keerthana$, $keerthana$Shrungaara dhwaarambhu maa Yesu moksha maargambhunaku entho shrungaara dhwaaramu
Shrungaara dhwaarambhu

1. Paalunu theneyu bhaaredi Kaanaanu pradhesha bhoomulaku pravesha pettu
Shrungaara dhwaarambhu

2. Yerooshlemaalaya parisuddha sthalamandhu parisuddha janulugaa pravesha pettu
Shrungaara dhwaarambhu

3. Athyantha parisuddha sthalamandhu mammu nithyambhu yaajakulugaanu jerchu
Shrungaara dhwaarambhu

4. Irukaina nemadhi sariyaina dhwaarambhu sankatambhainanu sowkhaana jerchu
Shrungaara dhwaarambhu$keerthana$),
    ($keerthana$పరములోన బరములోన పాపమేమి లేదుగా$keerthana$, $keerthana$Gollapalli Nathaniel$keerthana$, $keerthana$Worship$keerthana$, $keerthana$పరములోన బరములోన పాపమేమి లేదుగా
నరయ ధని గోరువారి కాశ యందు లేదుగా
పరములోన బరములోన

1. వృద్ధి శర్చ మనెడు వాని శుద్ధులందు లేవుగా
సదులేని చోట నెపుడు స్వామి సేవ గల్గగా

2. ఎల్ల రోగ శ్రమల్ మనకు నీ స్థలంబులోనెగు
కలగాదు క్రీస్తు మనకు గంటి నీళ్లు దుడుచుగా

3. అంధకారమైన కార్యములా స్థలమున లేవుగా
సందె వెలుగు వెలగునట్లు స్వామి సన్నిధి యుండగా

4. దొంగవాని వలన మనకు దోపులేమి లేవుగా
యగలార్పు దీర్చి మిగుల ఘనుని ప్రేమ గల్గుగా$keerthana$, $keerthana$Paramulona baramulona paapamemi ledhugaa
Naraya dhani goruvaari kaasha yandhu ledhugaa
Paramulona baramulona

1. Vruddhi sarcha manedu vaani suddhulandhu levugaa
Sadhuleni chota nepudu Swaami seva galgagaa

2. Yella roga sramal manaku nee sthalambhulonegu
Kalagaadhu Kreesthu manaku ganti neellu dhuduchugaa

3. Andhakaaramaina kaaryamulaa sthalamuna levugaa
Sandhe velugu velugunatlu Swaami sannidhi yundagaa

4. Dhongavaani valana manaku dhopulemi levugaa
Yagalaarpu dheerchi migula ghanuni prema galgugaa$keerthana$),
    ($keerthana$పరిశుద్ధి పరిశుద్ధి పరిశుద్ధి యని వినబడు పురమదిగో$keerthana$, $keerthana$Purushothamu Choudhary$keerthana$, $keerthana$Praise$keerthana$, $keerthana$పరిశుద్ధి పరిశుద్ధి పరిశుద్ధి యని వినబడు పురమదిగో
పద పదరే ప్రియులారా
పరమేశ్వరుని చేత పరిపాలనము కలిగి
చిరమై భాసురమై సుస్థితమై సుందరమైన
పరిశుద్ధి

1. రవితోను కుముదబాంధవుతోను మరి దీపచ్ఛవితోను దానికవసరమింత లేదు
అవిరతమున క్రీస్తు దండుండు ప్రభతో సమస్తవమై వైభవమై యుత్సవమై వెల్గుచు నుండు

2. గోధాయైన మరి ఏ యాపదయైన దగయైన మొదలే లేకుండు నప్పుర వాసులందు
మృదు జీవోదకముల ర్మిలి నిరంతరమిచ్చు
గుదురుగా నెదురుగా కూర్చుండి యువరాజు

3. ప్రభు కృపాసనములో పలినుండి ప్రవహించి శుభమైన నది యుండి సుఖమిచ్చు నచ్చటన్
ఉభయ తీరములందు నుండు వృక్షములు సౌరభ దీప్త శుభములై రక్షా ఫలములిచ్చు

4. జననంబు మరణంబు సంసార సుఖ బాధలనుభవించుట కలుగ దా పురమునందు
మును నీతి కొరకాపదను బొందు తనవారి కను నీళ్లన్నియు తుడుచు మన దేవుడందుండి

5. వెలకందరాని నిశ్చలమైన ఘన జీవ విల పత్కిరీటములు గలవు ఆపురమున
పిలిచినప్పుడే విభుని పెండ్లి విందున కేగు కుల బంధువులకు నిచ్చల నిచ్చుచు దేవుడు$keerthana$, $keerthana$Parisuddhi parisuddhi parisuddhi yani vinabadu puramadhigo
Padha padhare priyulaaraa
Paramesvaruni chetha paripaalnamu kaligi
Chiramai bhaasuramai susthithamai sundharamaina
Parisuddhi

1. Ravithonu kumudha baandhavuthonu mari dheepachchavithonu dhaaniki avasaram intha ledhu
Avirathamuna Kreesthu dhandundu prabhatho samasthavamai vaibhavamai yuthsavamai velguchu nundu

2. Godhaayaina mari ye yaapadhayaina dhaga yaina modhale lekundu nappura vaasulandhu
Mrudhu jeevodhakamu la rmili nirantharamichchu
Gudhurugaa nedhurugaa koorchundi yuvaraaju

3. Prabhu krupaasanamulo palinundi pravahinchi subhamaina nadhi yundi sukhamichchu nachchatan
Ubhaya theeramulandhu nundu vrukshamulu sourabha dheeptha subhamulai rakshaa phalamulichchu

4. Jananambu maranambu samsaara sukha baadhalanubhavinchuta kaluga dhaa puramunandhu
Munu neethi korakaapadhanu bondhu thanavaari kanu neellanniyu thuduchu mana Dhevudandhundi

5. Velakandharaani nischalamaina ghana jeeva vila pathkireetamulu galavu aapuramuna
Pilichinappude vibhuni pendli vindhuna kegu kula bandhuvulaku nichchala nichchuchu Dhevudu$keerthana$),
    ($keerthana$పరిశుద్ధ పరిశుద్ధ పరిశుద్ధ బయెన యా$keerthana$, $keerthana$Thuluri Cornelius$keerthana$, $keerthana$Praise$keerthana$, $keerthana$పరిశుద్ధ పరిశుద్ధ పరిశుద్ధ బయెన యా
పరమ కానానున కురుగున దేవుడో
పరిశుద్ధ పరిశుద్ధ

1. పరిశుద్ధమైన యా యెరూసలేము పురము
వర పద్మరాగంపు స్థిరపునాదులతోడ
పరిధవిలు సువర్ణ ప్రాకారియు గోడలు
నూరు రత్న ద్వారంబులదిరిగ గల వహహ

2. ఆ నీతిపరమున నాకాశమున వెల్గు
భానుండ శశి కానబడబోవు దేదీప్య
మానంబై విలసిలు మణిత గొరయ
దానికి జ్యోతియై తనరుచుండు నహహ

3. శృంగారమైనట్టి బంగారు వీధులలో
చెంగు చెంగున దాటు శ్రేష్ఠ సమయంబున
మంగక ప్రధానమైన మహిమ రాజ్యమునందు
రంగైన ప్రభు యేసు రాజున్ దర్శింతును

4. తళతళ మెరసెడు ధవళంపు టంగిలు
కల్లెనుచుండంగ గాలార ధరియించి
భలిర యొంచు భక్తాళితో నెపుడు
నెలవుగా నుందుము నిజ రక్షకుని చెంత

5. భూరి వీణెల చేత బొల్పగ ధరియించి
సారెకు మీటుచు సంగీతములు పాడి
శ్రీ రాజ నీకు జోహారంచు ప్రభు యేసు
పేర గీర్తింతురు ప్రియ భక్తులందరు

6. కరముల జోడించి శిరముల్ క్రిందికి వంచి
వర పీఠమున జుట్టి తిరుగు దూతలగూడి
పరిశుద్ధ పరిశుద్ధ పరిశుద్ధ మని నేను
పరమ సంగీతంబు పాడుచుండెద నహ$keerthana$, $keerthana$Parishuddha parishuddha parishuddha bayena yaa
Parama Kaanaanuna kuruguna Dhevudo
Parishuddha parishuddha

1. Parishuddhamaina yaa Yeroosalaemu puramu
Vara padmaraagampu sthirapunaadhulathoda
Paridhavilu suvarna praakaariyu godalu
Nooru rathna dhwaarambuladhiriga gala vahaha

2. Aa neethiparamuna naakaasamuna velgu
Bhaanunda sashi kaanabadabovu dhedheepya
Maanambai vilasilu manitha goraya
Dhaaniki jyothiyai thanaruchundu nahaha

3. Shrungaaramainatti bangaaru veedhulalo
Chengu chenguna dhaatu sreshta samayambuna
Mangaka pradhaanmaina mahima raajyamunandhu
Rangaina Prabhu Yesu raajun darshinthunu

4. Thalathala merasedu dhavalampu tangilu
Kallenuchundanga gaalaara dhariyinchi
Bhalira yonchu bhakthaalitho nepudu
Nelavugaa nundhumu nija rakshakuni chentha

5. Bhoori veenela chetha bolpaga dhariyinchi
Saareku meetuchu sangeethamulu baadi
Shri raaja neeku johaaranchu Prabhu Yesu
Pera geerthinthuru priya bhakthulandharu

6. Karamula jodinchi shiramul krindhiki vanchi
Vara peetamuna jutti thirugu dhoothalagoodi
Parishuddha parishuddha parishuddha mani nenu
Parama sangeethambu baaduchundedha naha$keerthana$),
    ($keerthana$పరమ దేశమిదిగో నూతన యెరూసలేమదిగో$keerthana$, $keerthana$Medikayala Saduvu$keerthana$, $keerthana$Worship$keerthana$, $keerthana$పరమ దేశమిదిగో నూతన యెరూసలేమదిగో సోదరా
తిరమగు పరమది దివ్య సుందరము తరముగాదు తదయు వర్ణింపగా
పరమ దేశమిదిగో

1. ద్వాదశ రత్నముల ప్రోలుపు నదులుగా నుండు సోదరా
యాధట ధీరక నాని ముత్తియు విణొద్ద్వారములు నమరి వెలయు

2. శుద్ధ సువర్ణమున నెంతో శుద్ధి మార్గముండు సోదరా
శుద్ధులెల్ల భరి శుద్ధ గణముల శుద్ధిని నెపుడు సుతి యొనరింతురు

3. పరమ జనకు సముఖంబచ్చట నరులతోడ నుండున్ సోదరా
నరులు దేవుని నరులై యుందురు పరమాత్ముడు తన వారలతో నుండును

4. కనీరుదడుగ దేవుడు కనుల దుడుచునుగా సోదరా
యొనగ మరణంబిక నుండదు మరి చెనుగ భేదము శీఘ్రము తొలగును

5. ఆకలియుండదుగా నిజమిగ నాకులముండదుగా సోదరా
ప్రాకటముగ జీవ జలోభచట నీకు నొసంగును నిరతము వరదుడు

6. ప్రభు సన్నిధినుండి పారును శుభనది సుఖమియున్ సోదరా
యుభయ తీరముల నుండు తరులు సౌరభ దీప్తిని శుభ రక్షణ ఫలమిడు$keerthana$, $keerthana$Parama dheshamidhigo noothana Yeroosalemaadhigo sodharaa
Thiramagu paramadhi dhivya sundharamu tharamugaadhu thadhayu varnimpagaa
Parama dheshamidhigo

1. Dhvaadasha rathnamula prolupu nadhulugaa nundu sodharaa
Yaadhata dheeraka naani muththiyu vinodhvaar amulu namari velayu

2. Shuddha suvarnamuna nentho shuddhi maargamundu sodharaa
Shuddhulella bhari shuddha ganamula shuddhini nepudu suthi yonarinthuru

3. Parama janaku samukham bachchata narulathoda nundun sodharaa
Narulu Dhevuni narulai yundhuru Paramaathmudu thana vaaralatho nundunu

4. Kaneerudhaduga Dhevudu kanula dhuduchunugaa sodharaa
Yonaga maranambika nundadhu mari chenuga bhedhamu sheeghramu tholagunu

5. Aakaliyundadhugaa nijamiga naakulamundadhugaa sodharaa
Praakatamuga jeeva jalobhachata neeku nosungunu nirathamu varadhudu

6. Prabhu sannidhinundi paarunu shubhanadhi sukhamiyun sodharaa
Yubhaya theeramula nundu tharulu sourabha dheepthini shubha rakshana phalamidu$keerthana$),
    ($keerthana$పరలోకపు విందు$keerthana$, $keerthana$Bethala John$keerthana$, $keerthana$Worship$keerthana$, $keerthana$విందు పరమందు పెండ్లి – విందు పరమందు – బంధు జనుల డెందముల నందయు నొందు
విందు పరమందు పెండ్లి

సత్యసంధుడైన యేసు – స్వామికి సభకు
నిత్య ప్రధానము యెహోవా నిర్ణయించెను రండు
విందు పరమందు పెండ్లి

నీతి కనికరములతోడ – నేను ప్రధానము
ప్రీతిగా నొనరించితినని – పిలిచె సత్యము రండు
విందు పరమందు పెండ్లి

ఎన్నడు విడనాడునా నే – నెంత మాత్రము
నేనెడబాయనను మాట – నిజము తథ్యము రండు
విందు పరమందు పెండ్లి

పరమ నగరు ద్వారములు – తెరవబడినవి
గురుతరమని తోరణమును కూర్పబడినవి రండు
విందు పరమందు పెండ్లి

నిత్యజీవ పదార్థములు – నిండి యున్నవి
సత్యమచట మనము చేర – స్వరము మనవి రండు
విందు పరమందు పెండ్లి

6. దూతలంతా యేసు ప్రభుని – భృతి చేయును
నూతన సంగీతములను – చేతురు వినును రండు
విందు పరమందు పెండ్లి$keerthana$, $keerthana$Vindu paramandu pendli – vindu paramandu – bandhu janula dendamula nandayu nondu
Vindu paramandu pendli

Satyasandhudaina Yesu – swamiki sabhaku
nithya pradhanamu Yehova nirnayinchenu randu
Vindu paramandu pendli

Neethi kanikaramulathoda – nenu pradhanamu
preethiga nonarinchithinani – piliche satyamu randu
Vindu paramandu pendli

Ennadu vidanaduna ne – nentha mathramu
nenedabayanu mata – nijamu thathyamu randu
Vindu paramandu pendli

Parama nagaru dwaramulu – theravabadinavi
gurutharamani thoranamunu koorpabadinavi randu
Vindu paramandu pendli

Nithyajeeva padarthamulu – nindi yunnavi
satyamachata manamu chera – swaramu manavi randu
Vindu paramandu pendli

6. Doothalantha Yesu Prabhuni – bhrithi cheyunu
noothana sangeethamulanu – chethuru vinunu randu
Vindu paramandu pendli$keerthana$),
    ($keerthana$చక్కని పరలోక$keerthana$, $keerthana$Chadhalavada Jecharya$keerthana$, $keerthana$Worship$keerthana$, $keerthana$చక్కని పరలోక – సంబంధులతో గూడి – సంతోషించుట ఎన్నడో
మిక్కిలి ప్రియమైన – తండ్రి దేవుని యెదుట – మ్రొక్కి పాడుట ఎన్నడో
చక్కని పరలోక

1. నిత్యము విలసిల్లు – నిజరత్నపు నదులా తుతమ పురమున
ముత్యాల ద్వారముల – ముదముతో బోవుచు – నృత్యమెపుడు చేతుమో
చక్కని పరలోక

2. పన్నెండు ద్వారముల – పరమపురమును నా – కనుజూచుట ఎన్నడో
చేను మెరంగ – భక్తశ్రేష్ఠులతో గూడి – సన్నుతించుట ఎన్నడో
చక్కని పరలోక

3. పరిశుద్ధ దూతలతో – ప్రభు యేసు మరల యీ ధరకేతెంచుట ఎన్నడో
పరిపూర్ణలతో గూడి – బహుమానమును బొంది – మరియూ చూచుట ఎన్నడో
చక్కని పరలోక

4. మహిమ కిరీటము – ధరించియున్న యా – మహాతుని గనుటెన్నడో
అహహ యా ప్రభునితో – మహిమపరచబడి – మహికేతెంచుట ఎన్నడో
చక్కని పరలోక

5. పాప శరీరము బాసి – ప్రభుని యొక్క – రూపునొందుట ఎన్నడో
పాప మరణ దుఃఖ – మీ యాపదలకెడ బాపు నొందుట ఎన్నడో
చక్కని పరలోక

6. రమ్ము రమ్ము యేసు – మము నీ పురముకుని – పొమ్ము వేవేగమునే
ఈ మహి కష్టములనుండి – నెమ్మది నిత్యము నిమ్ము వేగమే
చక్కని పరలోక$keerthana$, $keerthana$Chakkani paraloka – sambandhulatho goodi – santhoshinchuta ennado
Mikkili priyamaina – Thandri Devuni yeduta – mrokki paduta ennado
Chakkani paraloka

1. Nithyamu vilasillu – nijarathnapu nadula thuthama puramuna
muthyala dwaramula – mudamutho bovuchu – nruthyamepudu chethumo
Chakkani paraloka

2. Pannendu dwaramula – paramapuramunu naa – kanujoochuta ennado
chenu meranga – bhakthashreshtulatho goodi – sannuthinchuta ennado
Chakkani paraloka

3. Parishuddha doothalatho – Prabhu Yesu marala yee dharakethenchuta ennado
paripoornulatho goodi – bahumanamunu bondhi – mariyu choochuta ennado
Chakkani paraloka

4. Mahima kireetamu – dharinchiyunna yaa – mahathuni ganutennado
ahaha yaa Prabhunitho – mahimaparachabadi – mahikethenchuta ennado
Chakkani paraloka

5. Papa shareeramu baasi – Prabhuni yokka – roopunonduta ennado
papa marana dhukha – mee yapadhalakeda baapu nonduta ennado
Chakkani paraloka

6. Rammu rammu Yesu – mamu nee puramukuni – pommu vevegamune
ee mahi kashtamulanundi – nemmadhi nithyamu nimmu vegame
Chakkani paraloka$keerthana$),
    ($keerthana$మోక్ష వర్ణన$keerthana$, $keerthana$Thuupili Daniel$keerthana$, $keerthana$Worship$keerthana$, $keerthana$దేవదేవుని గొప్ప పురము పరలోకానందము క్రైస్తవ జీవితము
యా పురము దేవదేవుని గొప్ప పురము

1. దేవుని పురము – దైదీశ్యకరము – జీవ మందిరము జైగియ గృహము
దేవదేవుని గొప్ప పురము

2. పరిశుద్ధ పురము – పరమార్థకరము – పరదా ఇసు పురము
దేవదేవుని గొప్ప పురము

3. ఆనంద పురము – ఆది నిరంతరము – కాను దుద్ధరము – ఘన మనోహరము
దేవదేవుని గొప్ప పురము

4. శృంగార పురము – సుర చిరకరము – బంగారు మేరము – ప్రభల భాసురము
దేవదేవుని గొప్ప పురము

5. వైభవ పురము – వంద్యమ పురము – సౌభాగ్యకరము – స్ఫటిక మందిరము
దేవదేవుని గొప్ప పురము

6. కెంపు పాండురము – కీర్తి బంధురము – ఏన్‌పావు నగరము – ఏదియే
దేవదేవుని గొప్ప పురము

7. క్షుధలేని పురము – సుక్షేమకరము – ముదము విస్తరము – రోధలు దుస్తరము
దేవదేవుని గొప్ప పురము

8. ఆశ్చర్య పురము – ఆశ్రయకరము – నిశ్చయ పరము – నిజదేవ పురము
దేవదేవుని గొప్ప పురము

9. మాణిక్య పురము – మనుల గోపురము – వినేల స్వరము – వేణ మనోహరము
దేవదేవుని గొప్ప పురము

10. సూర్యభాసురము – చోరనోటి పురము – కార్య మభురము గావించు కరము
దేవదేవుని గొప్ప పురము

11. సీయోను పురము – శ్రేయసాగరము – మాయ విధురము – మరి సపత్కరము
దేవదేవుని గొప్ప పురము

12. ఏచు నిర్భరము – యెరూషలేము – మోచు నభురము – మెరయు మా పురము
దేవదేవుని గొప్ప పురము$keerthana$, $keerthana$Devadevuni goppa puramu paralokanandamu Kraisthava jeevithamu
yaa puramu Devadevuni goppa puramu

1. Devuni puramu – daideeshyakaramu – jeeva mandiramu jaigiya gruhamu
Devadevuni goppa puramu

2. Parishuddha puramu – paramarthakaramu – paradha isu puramu
Devadevuni goppa puramu

3. Aanandha puramu – aadhi nirantharamu – kaanu dhuddharamu – ghana manoharamu
Devadevuni goppa puramu

4. Shrungara puramu – sura chirakaramu – bangaru meramu – prabhala bhasuramu
Devadevuni goppa puramu

5. Vaibhava puramu – vandhyama puramu – sowbhagyakaramu – sphatika mandiramu
Devadevuni goppa puramu

6. Kempu panduramu – keerthi bandhuramu – einpavu nagaramu – eidhiye
Devadevuni goppa puramu

7. Kshudhaleni puramu – sukshemakaramu – mudamu vistharamu – rodhalu dhustharamu
Devadevuni goppa puramu

8. Aashcharya puramu – aashrayakaramu – nishchaya paramu – nijadeva puramu
Devadevuni goppa puramu

9. Maanikya puramu – manula gopuramu – vinela swaramu – vena manoharamu
Devadevuni goppa puramu

10. Sooryabhasuramu – choranoti puramu – kaarya mabhuramu gaavinchu karamu
Devadevuni goppa puramu

11. Seeyonu puramu – shreyasagaramu – maaya vidhuramu – mari sapathkaramu
Devadevuni goppa puramu

12. Eichu nirbharamu – Yerushalemu – mochou nabhuramu – merayu maa puramu
Devadevuni goppa puramu$keerthana$),
    ($keerthana$మోక్షాపేక్ష$keerthana$, $keerthana$Mikkili Samuel$keerthana$, $keerthana$Worship$keerthana$, $keerthana$ఏదియది ఏదియది – ఏదిరే మన దేశము
పాదుకో లౌకికునకు – బహుళ దుఃఖ పాశము
ఏదియది ఏదియది

1. సిలోమను కొలను గల – జీవన ప్రదేశము
పాలు తేనె లొల్కునటి – పరమ కానన దేశము
ఏదియది ఏదియది

2. ఆయత్తమై యున్నదది – యమర జనుల కోసము
సీయోనను పేరుగల – శ్రీకరుని నివాసము
ఏదియది ఏదియది

3. జీవ ప్రవాహముల గల – జీవుల స్వదేశము
కేవక పరిశుద్ధమైన కెరూబుల స్వదేశము
ఏదియది ఏదియది

4. యేసు జనస్వాస్థ్యమేయిదే – ఇశ్రాయేలు దేశము
మెసయ్య అను రాజు సదా – మృతములిదు దేశము
ఏదియది ఏదియది

5. కోరికలు దీరునట్లు – గోభనానే బోధురా
చేరి సౌఖ్యమొంద మదిని – స్థిరత భూని యుంటిరా
ఏదియది ఏదియది

6. మరణమును యోర్దాను నది – మధ్యమందు గంటిరా
తరుణమునే గాచి దాని – దాటిపోవ నుంటిరా
ఏదియది ఏదియది

7. కాలు ధరను నిల్వదది – కండ్లుబడు దాకరా
మేలుకొని యుంటిరా – మేర దాట లేకరా
ఏదియది ఏదియది$keerthana$, $keerthana$Ediyadi ediyadi – edhire mana deshamu
paadhuko loukikunaku – bahula dhukha paashamu
Ediyadi ediyadi

1. Silomanu kolanu gala – jeevana pradeshamu
paalu thene lolkunati – parama kaanana deshamu
Ediyadi ediyadi

2. Aayatthamai yunnadhadhi – yamara janula kosamu
Seeyonanu perugala – Shreekaruni nivasamu
Ediyadi ediyadi

3. Jeeva pravahamula gala – jeevula swadeshamu
kevaka parishuddhamaina Kerubula swadeshamu
Ediyadi ediyadi

4. Yesu janaswaasthyameyidhe – Ishrayelu deshamu
Mesayya yanu raaju sadhaa – mruthamulidu deshamu
Ediyadi ediyadi

5. Korikalu dheerunatlu – gobhanane bhodhuraa
cheri soukhyamondha madhini – sthiratha bhuni yuntiraa
Ediyadi ediyadi

6. Maranamunu Yordhanu nadhi – madhyamandhu gantiraa
tharunamune gaachi dhaani – dhaatipova nuntiraa
Ediyadi ediyadi

7. Kaalu dharanu nilvadhadhi – kandlubadu dhaakaraa
melukoni yuntiraa – mera dhaata lekaraa
Ediyadi ediyadi$keerthana$),
    ($keerthana$మోక్ష రాజ్యము$keerthana$, $keerthana$E D Nithyanandham$keerthana$, $keerthana$Worship$keerthana$, $keerthana$స్వతంత్ర రాజ్యము ప్రభురాజ్యము స్వామి యేసు ఘన సామ్రాజ్యము
స్వకీయ రాజ్యమాన రాజ్యము – సమాధానముగల రాజ్యము
స్వతంత్ర

1. ఆద్యంతము లేనిది యీ రాజ్యము – అక్షయ విమల సదా సుఖరాజ్యము
చోద్యము వచింప సుందర రాజ్యము – సురచిర నితియు గల రాజ్యము
స్వతంత్ర

2. మన దేవుని సహవాసము కలుగున్ – మరణ దుఃఖ బాధలు మరి తొలుగున్
ఎన్నలేని కాంతియే ప్రభు వెలుగున్ – కనలేమిక చీకటి తొలుగున్
స్వతంత్ర

3. సూర్చు నెండువడ గాలియు నైనన్ – సోకదు తన ప్రజలకు నింతైనన్
ఆర్యసహాయము బాకలియైనన్ – అతనుండవు దాహములైనన్
స్వతంత్ర

4. నీతిమంతులట నూతన గీతము – ప్రీతిగా పాడుచు ప్రభుని సమేతము
దూతల బోలి వసింతురు నిరతము – జ్యోతులవలె వెలుగుదురు సతము
స్వతంత్ర

5. జీవ వృక్ష ఫలముల దినిపించున్ – జీవ జలంబుల మరి ద్రవించున్
దేవుడే మన కన్నీటిని దుడుచున్ – దేవతలందరి పైనుంచున్
స్వతంత్ర$keerthana$, $keerthana$Swatantra rajyamu Prabhurajyamu Swami Yesu ghana samrajyamu
swakeeya rajyamana rajyamu – samadhanamugala rajyamu
Swatantra

1. Aadhyanthamu lenidhi yee rajyamu – akshaya vimala sadhaa sukharajyamu
chodhyamu vachimpa sundhara rajyamu – surachira nithiyu gala rajyamu
Swatantra

2. Mana Devuni sahavasamu kalugun – marana dhukha bhadhalu mari tholugun
ennenleni kaanthiye Prabhu velugun – kanalemika cheekati tholugun
Swatantra

3. Soorchu nenduvada gaaliyu nainan – sokadhu thana prajalaku ninthainan
aaryasahayamu baakaliyainan – athanundavu dhaahamulainan
Swatantra

4. Neethimanthulata noothana geethamu – preethiga paaduchu Prabhuni samethamu
dhoothala boli vasinthuru nirathamu – jyothulavale velugudhuru sathamu
Swatantra

5. Jeeva vruksha phalamula dhinipinchun – jeeva jalambula mari dravinchun
Devude mana kanneetinini dhuduchun – devathalandhari painunchun
Swatantra$keerthana$),
    ($keerthana$శృంగార దేశము చేరగానే$keerthana$, $keerthana$Charles H. Gabriel$keerthana$, $keerthana$Worship$keerthana$, $keerthana$1. శృంగార దేశము చేరగానే – ఆ దుఃఖ ఆదలన్నియు పోవున్
యేసుని యొద్దను నితము నే నుండుట మిక్కిలి ఆశ్చర్యము
ఇదే నాకు ఆనందము, ఆనందము, ఆనందము
నేను ఆయనను చూచుటయే ఇదే నాకు పరమానందము

2. అమితమైన కృప వలన నన్ను స్వర్గంబున చేర్చుదురు
అచ్చోట నుండి యేసుని గాంచి స్తుతి కీర్తనలు పాడుదును

3. నేను ప్రేమించు స్నేహితులను అక్కడ చూచి సంతోషింతును
నా యేసు ముహము చూచుటయే నితము నాకది ఆనందము

4. ఆ స్వర్గ సౌఖ్యమొందు వరకు కండ్లతో చూడ పోయినను
యేసుని మాటలు గైకొనుచు ఆత్మతో చూచి సంతోషింతును$keerthana$, $keerthana$1. Shrungaara deshamu cheragaane – aa dhukha aadhalanniyu povun
Yesuni yoddanu nithamu ne nunduta mikkili aashcharyamu
Idhe naaku aanandhamu, aanandhamu, aanandhamu
nenu Aayananu choochutaye idhe naaku paramaanandhamu

2. Amithamaina krupa valana nannu swargambuna cherchudhuru
achchota nundi Yesuni gaanchi sthuthi keerthanalu paadhudhunu

3. Nenu preminchu snehithulanu akkada choochi santhoshinthunu
naa Yesu muhamu choochutaye nithamu naakadhi aanandhamu

4. Aa swarga soukhyamondhu varaku kandlatho chooda poyinanu
Yesuni maatalu gaikonuchu aathmatho choochi santhoshinthunu$keerthana$),
    ($keerthana$కుటుంబారాధన$keerthana$, $keerthana$Chetty Bhanumurthy$keerthana$, $keerthana$Worship$keerthana$, $keerthana$దేవర బ్రోవుమా – దీన కుటుంబమును
దీవెన లొసగుచు – ధాత్రిని నడుపుమా
దేవర బ్రోవుమా

1. పావనమగు స్వభావము నిమ్మా
పాలించరా మా – పాలిత దైవమా
దేవర బ్రోవుమా

2. యేసు ప్రభువా మా – యింటికి స్రసువై
వాసము జేయుమా – యందున నిలువుమా
దేవర బ్రోవుమా

3. అనుదిన భోజనం – బనురహించి మా పని పాటలలో – ప్రక్కను నిలువుమా
దేవర బ్రోవుమా

4. పిల్లల పెద్దలను – పెంచుమా ప్రేమతో
ఎల్ల సమయముల – యందున గావుమా
దేవర బ్రోవుమా

5. అణకువ త్యాగము – అతిథి సత్కారముల్
గణుతించుచు నిను కొలుతుము దేవ
దేవర బ్రోవుమా

6. నీ పరిశుద్ధ – నేర్పుమా యేసువా
కాపరి నీవై – కాయుము మమ్ము
దేవర బ్రోవుమా

7. క్రైస్తవ జీవము – క్రమమునొందుచు
ప్రస్తుతింతుమో – ప్రభువా బ్రోవుమా
దేవర బ్రోవుమా$keerthana$, $keerthana$Devara broavumaa – dheena kutumbamunu
deevena losaguchu – dhaathrini nadupumaa
Devara broavumaa

1. Paavanamagu swabhaavamu nimmaa
paalinchara maa – paalitha dhaivamaa
Devara broavumaa

2. Yesu Prabhuvaa maa – yintiki srasuvai
vaasamu jeyumaa – yandhuna niluvumaa
Devara broavumaa

3. Anudhina bhojanam – banurahinchi maa pani paatalalo – prakkanu niluvumaa
Devara broavumaa

4. Pillala pedhdhalanu – penchumaa prematho
ella samayamula – yandhuna gaavumaa
Devara broavumaa

5. Anakuva thyaagamu – athidhi sathkaaramul
ganuthinchuchu ninu koluthumu Deva
Devara broavumaa

6. Nee parishuddha – nerpumaa Yesuvaa
kaapari neevai – kaayumu mammu
Devara broavumaa

7. Kraisthava jeevamu – kramamunondhuchu
prasthuthinthumo – Prabhuvaa broavumaa
Devara broavumaa$keerthana$),
    ($keerthana$క్రీస్తును గృహమున ప్రతిష్టించుట$keerthana$, $keerthana$C Vijaya Charles$keerthana$, $keerthana$Worship$keerthana$, $keerthana$ప్రభువుగాన్ ప్రతిష్టింపరే – గృహమున క్రీస్తున్ – ప్రభువుగా ప్రతిష్టింపరే
విభవమొందగా నతని – శుభమౌ నామము ధర సౌరభమును వెదజల్లగా
ప్రబలమౌ ప్రేమను – ప్రభుని యెడ గనపరచరే
ప్రభువుగాన్ ప్రతిష్టింపరే

1. పూర్ణ ప్రేమను జూపరే – గృహమున క్రీస్తుకు – పూర్ణ ప్రేమను జూపరే
పూర్ణ హృదయముతోను – పూర్ణ యాత్మతో – మరి పూర్ణ శక్తితో జూపరే
క్రీస్తునిలో సంపూర్ణులగుటకు సాగరే
ప్రభువుగాన్ ప్రతిష్టింపరే

2. భక్తి తోడను కొల్వరే – గృహమున క్రీస్తును – భక్తి తోడను కొల్వరే
ముక్తి నాథుడు తన స్వరక్తమియను మనకై – రక్తుడాయెను జూడరే
ముక్తి దాతను నా శక్తితో నొనియాడరే
ప్రభువుగాన్ ప్రతిష్టింపరే

3. నమ్మకస్థులై యుండరే – గృహమున క్రీస్తుకు – నమ్మకస్థులై యుండరే
అమ్మహాత్ముని నామ – మిమ్మహిన్ దా జాతను – నామమ్మును జూడరే
సమ్మతిన్ క్రీస్తును – నమ్మకంబుగా చాటరే
ప్రభువుగాన్ ప్రతిష్టింపరే$keerthana$, $keerthana$Prabhuvugaan prathishtimpare – gruhamuna Kristhun – Prabhuvugaa prathishtimpare
vibhavamondhagaa nathani – subhamou naamamu dhara sourabhamunu vedhajallagaa
prabalamou premanu – Prabhuni yeda ganaparachare
Prabhuvugaan prathishtimpare

1. Poorna premanu joopare – gruhamuna Kristhuku – poorna premanu joopare
poorna hrudhayamuthonu – poorna yaathmatho – mari poorna shakthitho joopare
Kristhunilo sampoornulagutaku saagare
Prabhuvugaan prathishtimpare

2. Bhakthi thodanu kolvare – gruhamuna Kristhunu – bhakthi thodanu kolvare
mukthi naadhudu thana swarakthamiyanu manakai – rakthudaayenu joodare
mukthi dhaathanu naa shakthitho noniyaadare
Prabhuvugaan prathishtimpare

3. Nammakasthulai yundare – gruhamuna Kristhuku – nammakasthulai yundare
ammahaathmuni naama – mimmahin dhaa jaathanu – naamammunu joodare
sammathin Kristhunu – nammakambugaa chaatare
Prabhuvugaan prathishtimpare$keerthana$),
    ($keerthana$యేసు క్రీస్తుని దాసులారా$keerthana$, $keerthana$C.Vijaya Charles$keerthana$, $keerthana$Worship$keerthana$, $keerthana$యేసు క్రీస్తుని దాసులారా – మీ సుతులకును నేర్పరే
ఆసతో యెహోవా ఆజ్ఞల – నభ్యసింపగ జేయరే
యేసు క్రీస్తుని దాసులారా

1. పిల్లలెప్పుడు అనుసరింతురు – తల్లి దండ్రుల నడతలను
ఎల్ల విషయములందు మాదిరి – పిల్లలకు కనపరచరే
యేసు క్రీస్తుని దాసులారా

2. మోదమిచ్చు కుటుంబ ప్రార్థన – ఏ దినంబున మానక
ఆదివారపు బడికి బిడ్డల – నాదరముతో పంపరే
యేసు క్రీస్తుని దాసులారా

3. యేసు నాథుని బోలు నాయకు – దీ జగంబున లేడని
యేసుకే నిజ శిష్యులగుటకు – నేర్పరే యౌవనులకు
యేసు క్రీస్తుని దాసులారా

4. యేసు సౌశీల్యమును వారికి – వాసిగా బోధింపరే
పసితనముననే వారి హృదయము – యేసు రూపము దాల్చును
యేసు క్రీస్తుని దాసులారా

5. క్రీస్తులో నిలిచి వారలు యేపు మీర ఫలింపగా
యేసు వాక్యము వారి యెదలలో – ఆస తోడను నాటరే
యేసు క్రీస్తుని దాసులారా$keerthana$, $keerthana$Yesu Kristhuni dhaasulaaraa – mee suthulakunu nerpare
aasatho Yehova aagnala – nabhyasimpaga jeyare
Yesu Kristhuni dhaasulaaraa

1. Pillaleppudu anusarinthuru – thalli dhandrula nadathalanu
ella vishayamulandhu maadhiri – pillalaku kanaparachare
Yesu Kristhuni dhaasulaaraa

2. Modhamichchu kutumba praardhana – eae dhinambuna maanaka
Aadhivaarapu badiki biddala – naadharamutho pamparae
Yesu Kristhuni dhaasulaaraa

3. Yesu naadhuni bolu naayaku – dee jagambuna ledani
Yesuke nija shishyulagutaku – nerpare youvanulaku
Yesu Kristhuni dhaasulaaraa

4. Yesu souseelyamunu vaariki – vaasigaa bodhimpare
pasithanamunane vaari hrudhayamu – Yesu roopamu dhaalchunu
Yesu Kristhuni dhaasulaaraa

5. Kristhulo nilichi vaaralu yepu meera phalimpagaa
Yesu vaakyamu vaari yedhalalo – aasa thodanu naatare
Yesu Kristhuni dhaasulaaraa$keerthana$)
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
