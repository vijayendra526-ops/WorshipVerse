-- WorshipVerse bulk seed: 20 traditional Telugu keerthanalu (2026-12-25)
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
8. Vaasigaa ne paapa lokapu vaasudano naayanaa nee dhaasulalo nokanigaa nanu chesi kaavumu naayanaa$keerthana$)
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
