-- WorshipVerse bulk seed: 20 traditional Telugu keerthanalu (2026-12-30)
-- Source: UECF Andhra Kraisthava Keerthanalu (English-script edition, Rev. Dr. Samuel Thiparala),
-- Telugu script + Roman transliteration prepared from those pages. NOT christianlyricz.com.
-- Idempotent: inserts only titles not already present for language 'te'. Safe to re-run.
-- Do not run without review. Copyright: traditional hymns; seek UECF/BSI permission before commercial use.

with seed (title, artist, category, lyrics, lyrics_transliteration) as (
  values
    ($keerthana$సిలువ గనుడీ$keerthana$, $keerthana$Ravuri Rangaiah$keerthana$, $keerthana$Worship$keerthana$, $keerthana$సిలువ గనుడీ
సిలువలో వ్రేలాడు ప్రభువే - విలువ కందగ రాని యీవుల = నెలమి మనకై – కొనియె కల్వరిన్ - ఇపుడు సాస్టాంగము లొనర్చ్చు సిలువ గనుడీ

1. కొరత చావయిన నుమరనము-మరనము వరకుత నుతగ్గించుకొని మన = కొరకు దాసుడగుచు రిక్తుని – కరని నిట జీవము నొసంగెడు సిలువ గనుడీ

2. తనను నమ్మినవారు చావక – అనిస జీవము నొంది బతుకను = తన స్వపుత్రుని నిచ్చు నంతగ – తండ్రి ప్రేమించెను జగంబును సిలువ గనుడీ

3. పాప మెరుగని వాని మనకై – పాపముగ నొనరించి దేవుడు = సాప గ్రస్తులలోను నొకడుగ - మా ప్రభుండెంచంగ బడియెను సిలువ గనుడీ

4. లోక మామ్స పిసాచులని యెడి – భీకారుల పొంగు గ్రుంగను = స్రీకరుడు మన దేవతనయ్న్ – డౌ క్రుప్ ఆనిది దీను డయ్యెను సిలువ గనుడీ

5. ఘోర యుద్దము చేసి వైరిని – కూలందోసిన తావిదే మన = పార మార్దిక బలము కిరువగు – దీర స్రేశ్టుండు దిసలు గల్లన సిలువ గనుడీ

6. సరను గలదిక పాప కోటికి – స్వామి ద్రోహపు సత్రులకు సహా = కరున రుదిర కనా గతంబున కలు శ రహిత మనంత రక్షన సిలువ గనుడీ

7. మాకు ప్రేమ సారమయ్యెను – మాకు జీవనాదార మయ్యెను = మాకు త్రుప్తి సునీరమయ్యెను – మాకు పరమ విచారమయ్యెను సిలువ గనుడీ

8. నమ్ముదము సైన్యముల ప్రభువును చిమ్ముదము సందియము లాత్మను =క్రం ముదము మోక్షపురి బాట సు- ఖమ్ము మన హ్రుదయము లొందను సిలువ గనుడీ$keerthana$, $keerthana$Siluva ganudii
Siluvaloa vraelaadu prabhuvae - viluva kandhaga raani yiivula = nelami manakai – koniye kalvarin - eipudu saastaangamu lonarchchu Siluva ganudii

1. koratha chaavayina numaranamu-maranamu varakutha nuthagginchukoni mana = koraku dhaasudaguchu rikthuni – karani nita jiivamu nosangedu Siluva ganudii

2. thananu namminavaaru chaavaka – anisa jiivamu nondhi bathukanu = thana svaputhruni nichchu nanthaga – thandri praeminchenu jagambunu Siluva ganudii

3. paapa merugani vaani manakai – paapamuga nonarinchi dhaevudu = saapa grasthulaloanu nokaduga - maa prabhundenchanga badiyenu Siluva ganudii

4. loaka maamsa pisaachulani yedi – bhiikaarula pongu grunganu = sreekarudu mana dhaevathanayn – dow krup aanidhi dhiinu dayyenu Siluva ganudii

5. ghoara yudhdhamu chaesi vairini – kuulandhoasina thaavidhae mana = paara maardhika balamu kiruvagu – dhiira sraeshtundu dhisalu gallana Siluva ganudii

6. saranu galadhika paapa koatiki – svaami dhroahapu sathrulaku sahaa = karuna rudhira kanaa gathambuna kalu sha rahitha manantha rakshana Siluva ganudii

7. maaku praema saaramayyenu – maaku jiivanaadhaara mayyenu = maaku thrupthi suniiramayyenu – maaku parama vichaaramayyenu Siluva ganudii

8. nammudhamu sainyamula prabhuvunu chimmudhamu sandhiyamu laathmanu =kram mudhamu moakshapuri baata su- khammu mana hrudhayamu londhanu Siluva ganudii$keerthana$),
    ($keerthana$ఏమి నేరంబు లేక$keerthana$, $keerthana$Bethala John$keerthana$, $keerthana$Worship$keerthana$, $keerthana$ఏమి నేరంబు లేక – యా మరన స్తంబము - నేల మోయ నాయెను – నా యేసు – ఎంత ఘోరము లాయెను = ఈ మానవులు యెరూశలేము బైటకు దీయ – నేమి నేరము దోచెను ఏమి నేరంబు లేక

1. మున్ను దీర్గ దర్సు లెన్నిన రీహిని – కన్నె కడుపున పుటిన - నా యేసు – వన్నె మీరగ పెరిగిన = చెన్నైన నీ మేను - చెమట పుఅంగ నీ – కిన్ని కడగండ్లాయెను ఏమి నేరంబు లేక

2. కన్న తల్లి యిట్టి- కడ గండ్లు గాంచిన – కడుపే రీతి నోర్చును – నా యేసు – గాంచ నేలను గూలును – నిన్నెరిగి నట్టి వారు – నీ పాట్లు గని యేడ్చు – చున్నర లీ వేలను ఏమి నేరంబు లేక

3. అయయయ్యో యూదు – లింత నెయ్యంబు తప్పి దైన – భ యంబు విడిచి పూని – నా యేసు – మోయ సఖ్యంబు కాని = కొయ్య మూపు నెత్తి – రయ్య నీ కెంత భార – మయ్య వెత చూడ జాలను ఏమి నేరంబు లేక

4. పిల్ల లాట్లాడినట్లు – ముల్లులతొ కిరీటమల్లి నెత్తిన గొట్టిరి – నా యేసు – పల్లరుపు లదిక మాడిరి = ఏల్ల వారి లో నిన్ను – ఏగతాలి గావించి – మొగము మీదెల్లను నుమిసిరి ఏమి నేరంబు లేక

5. కొరడాలతో నిన్ను – కొట్టి కండ్లకు గంత – గట్టి చేజరిచి వేడ్కను – నా యేసు – అట్టి వారెవ్వరంచును = విరగ భావంబు నడిగి – నెక్కిరించుచు నీ – వెంబడి వతురేలను ఏమి నేరంబు లేక

6. ఎలెడివారు నడువ – మ్రోల వస్త్రంబులను – నేల పరచిన రీతిగా – నా యేసు – మ్రోల పరిచిరి అట్లుగ = ఎల కోడిగంబు – లేల నీ మీద కంటు – ఏమి నేరంబు లేదుగ ఏమి నేరంబు లేక

7. చాల బాదించి క- పాల స్తలమునకు వచ్చి – నేల పాతిరి కొయ్యను – నా యేసు – జాలి రవ్వన్హ లేకను = కాలు సేతులినుప చీలలతో బిగించ – జిమ్మి రక్తంబు గారెను ఏమి నేరంబు లేక

8. నా దేవ నా దేవ – నన్నెందుకై విడిచి – నా వంచు మొర పెడిహివి – నా యేసు నమ్మితివి లో బడితివి = వేదనదికంబాయె – నే దిక్కూ లేనట్టు – యూదాలి కగు పడితివి ఏమి నేరంబు లేక

9. అందకారము దేస్ – మన్హట కలిగెను – ఆవరించెను సూర్యుని – నా యేసు – ఆలయపు తెర చినిగెను = బంద స్తంబము నుండి – బహు గొప్ప సబ్దముతో పిలిచెద వే మిట్లను ఏమి నేరంబు లేక

10. ఓ హండ్రి నీ చేతి–కొప్ప గించు చున్నాను – ఒనరంగ నా ఆత్మను – నా యేసు – అని ప్రానమును వీడెను = ఏ హప్పిదంబు లేక – నీ పాటు నొందితివి – ఎంతో వింతై నిలుచును ఏమి నేరంబు లేక

11. నీచత్ము డొకడు నిర్ర – నీల్గి బల్లెంబు తోడ – నీ ప్రక్క బొడిచె చావను – నా యేసు – నీరు నెత్తురు గారెను = ఏచి యున్నట్టి కస్తి – కెట్లు నీ యొడలు సైచె – నెంతో చోద్యంబు చూడను ఏమి నేరంబు లేక

12. పాపాత్ములకు పూట – బడిన వల్లనే యింత – పరితా ప మరన మాయెను- నా యేసు –ఏరిగే అనుభవించెను = నా పాప ఫలము నిన్ను – వేపాట్లు బెట్టి చంప – నోపితి వయ్య ప్రేమను ఏమి నేరంబు లేక

13. ఏంత అమూల్యమైన – దెంత అనంతమైన – దెంత అగాదమైనది – నా యేసు – ఎంతో ఉచిత మైనది = ఏంతఒ వింతైన ప్రేమ – ఎహ్యులమైన మాకు ఎల కనపరచ బడ్డది ఏమి నేరంబు లేక

14. ప్రేమాతిసయుడ నేను – ఏమాహ్రుడను నెన్న – నా మానసమున కందను – నా యేసు – ప్రేమ సారంబు తెలియను = పామరాలిని బ్రోచు – క్షేమాదికారి నిన్ను యేమంచు వర్నింతును ఏమి నేరంబు లేక$keerthana$, $keerthana$Aemi naerambu laeka – yaa marana sthambamu - naela moaya naayenu – naa yaesu – eantha ghoaramu laayenu = eii maanavulu yeruushalaemu baitaku dhiiya – naemi naeramu dhoachenu Aemi naerambu laeka

1. munnu dhiirga dharsu lennina riihini – kanne kadupuna putina - naa yaesu – vanne miiraga perigina = chennaina nii maenu - chemata puanga nii – kinni kadagandlaayenu Aemi naerambu laeka

2. kanna thalli yitti- kada gandlu gaanchina – kadupae riithi noarchunu – naa yaesu – gaancha naelanu guulunu – ninnerigi natti vaaru – nii paatlu gani yaedchu – chunnara lii vaelanu Aemi naerambu laeka

3. ayayayyoa yuudhu – lintha neyyambu thappi dhaina – bha yambu vidichi puuni – naa yaesu – moaya sakhyambu kaani = koyya muupu neththi – rayya nii kentha bhaara – mayya vetha chuuda jaalanu Aemi naerambu laeka

4. pilla laatlaadinatlu – mullulatho kiriitamalli neththina gottiri – naa yaesu – pallarupu ladhika maadiri = aella vaari loa ninnu – aegathaali gaavinchi – mogamu miidhellanu numisiri Aemi naerambu laeka

5. koradaalathoa ninnu – kotti kandlaku gantha – gatti chaejarichi vaedkanu – naa yaesu – atti vaarevvaranchunu = viraga bhaavambu nadigi – nekkirinchuchu nii – vembadi vathuraelanu Aemi naerambu laeka

6. ealedivaaru naduva – mroala vasthrambulanu – naela parachina riithigaa – naa yaesu – mroala parichiri atluga = eala koadigambu – laela nii miidha kantu – aemi naerambu laedhuga Aemi naerambu laeka

7. chaala baadhinchi ka- paala sthalamunaku vachchi – naela paathiri koyyanu – naa yaesu – jaali ravvanha laekanu = kaalu saethulinupa chiilalathoa bigincha – jimmi rakthambu gaarenu Aemi naerambu laeka

8. naa dhaeva naa dhaeva – nannendhukai vidichi – naa vanchu mora pedihivi – naa yaesu nammithivi loa badithivi = vaedhanadhikambaaye – nae dhikkuu laenattu – yuudhaali kagu padithivi Aemi naerambu laeka

9. andhakaaramu dhaes – manhata kaligenu – aavarinchenu suuryuni – naa yaesu – aalayapu thera chinigenu = bandha sthambamu nundi – bahu goppa sabdhamuthoa pilichedha vae mitlanu Aemi naerambu laeka

10. oa handri nii chaethi–koppa ginchu chunnaanu – onaranga naa aathmanu – naa yaesu – ani praanamunu viidenu = ae happidhambu laeka – nii paatu nondhithivi – eanthoa vinthai niluchunu Aemi naerambu laeka

11. niichathmu dokadu nirra – niilgi ballembu thoada – nii prakka bodice chaavanu – naa yaesu – niiru neththuru gaarenu = aechi yunnatti kasthi – ketlu nii yodalu saiche – nenthoa choadhyambu chuudanu Aemi naerambu laeka

12. paapaathmulaku puuta – badina vallanae yintha – parithaa pa marana maayenu- naa yaesu –aerigae anubhavinchenu = naa paapa phalamu ninnu – vaepaatlu betti champa – noapithi vayya praemanu Aemi naerambu laeka

13. aentha amuulyamaina – dhentha ananthamaina – dhentha agaadhamainadhi – naa yaesu – eanthoa uchitha mainadhi = aenthao vinthaina praema – eahyulamaina maaku eala kanaparacha baddadhi Aemi naerambu laeka

14. praemaathisayuda naenu – aemaahrudanu nenna – naa maanasamuna kandhanu – naa yaesu – praema saarambu theliyanu = paamaraalini broachu – kshaemaadhikaari ninnu Yaemanchu varninthunu Aemi naerambu laeka$keerthana$),
    ($keerthana$కరుణ సాగర$keerthana$, $keerthana$Gollapalli Nathaniel$keerthana$, $keerthana$Worship$keerthana$, $keerthana$1. కరున సాగర నీవే కావా- మరన మొంద సిల్వ మెట్టకు మోసినావా = కరున సాగర నైవె కావా = మరియు కల్వరి మెట్ట మీదను కడకు మేకులు గొట్టబడి నీ – మర న రక్తము చేత నరులకు–పరమ రక్షన తెల్పినావా కరున సాగర

2. నజరేతు పుర విహారా–నరుల బ్రోవ– నరు దెంచి నావ్ ఆ=నజరేతు పుర విహారా= ప్రజల పాపము పరిహరి చియు–ప్రజల సద్గతి నొంద జేయను – విజయమును పొంది తివి యిలలో – సజను లందరు భజన సేయగ కరున సాగర

3. మరియ అనే కన్య కుమారా – నరక బాద తప్పించి నావా = మరియ అనే కన్య కుమారా = మార్గ సత్యము జీవనములీ – మహిని నమ్మిన వారి కెల్లను – మీరె గాకిక వరే లేరని – సారె సారెకు చెప్పినావా కరున సాగర

4. మహిలోను మనుజ కుమారా=యహా తండ్రిని వేడి నావా =మహిలోను మనుజ కుమారా=యిహములో నిను నమ్ము వార్ నిని – బహు నీ కటాక్షంబు చేత ను– మహిమ జనకా కావుమనుచు- త్రాహి యని ప్రార్దించి నావా కరున సాగర

5. పరమ తండ్రి ప్రియ కుమారా – పావనము చేయ మీరే కారా = పరమ తండ్రి ప్రియ కుమారా = పరముడా నీ పంచ గాయమూ లరయగా రక్తముతో నిండెను – దరను మా పాపములు – కడుగను – చిరముగా ను త్తరమునాయె కరున సాగర$keerthana$, $keerthana$1. karuna saagara niivae kaavaa- marana mondha silva mettaku moasinaavaa = karuna saagara naive kaavaa = mariyu kalvari metta miidhanu kadaku maekulu gottabadi nii – mara na rakthamu chaetha narulaku–parama rakshana thelpinaavaa karuna saagara

2. najaraethu pura vihaaraa–narula broava– naru dhenchi naav aa=najaraethu pura vihaaraa= prajala paapamu parihari chiyu–prajala sadhgathi nondha jaeyanu – vijayamunu pondhi thivi yilaloa – sajanu landharu bhajana saeyaga karuna saagara

3. mariya anae kanya kumaaraa – naraka baadha thappinchi naavaa = mariya anae kanya kumaaraa = maarga sathyamu jiivanamulii – mahini nammina vaari kellanu – miire gaakika varae laerani – saare saareku cheppinaavaa karuna saagara

4. mahiloanu manuja kumaaraa=yahaa thandrini vaedi naavaa =mahiloanu manuja kumaaraa=yihamuloa ninu nammu vaar nini – bahu nii kataakshambu chaetha nu– mahima janakaa kaavumanuchu- thraahi yani praardhinchi naavaa karuna saagara

5. parama thandri priya kumaaraa – paavanamu chaeya miirae kaaraa = parama thandri priya kumaaraa = paramudaa nii pancha gaayamuu larayagaa rakthamuthoa nindenu – dharanu maa paapamulu – kaduganu – chiramugaa nu ththaramunaaye karuna saagara$keerthana$),
    ($keerthana$ఎంత గొప్ప బొబ్బ$keerthana$, $keerthana$Mangamuri Devadas$keerthana$, $keerthana$Worship$keerthana$, $keerthana$ఎంత గొప్ప బొబ్బ పుట్టెను – దానితో రక్షన మంతయును సమాప్త మాయెను = ఎంత గొప్ప బొబ్బ పుట్టెను – యేసునకు కల్వరి మెట్టను – సంతసముతో సిల్వ గొట్టంగ – సూర్యు డంద కార మాయెను ఎంత గొప్ప

1. గలిబిలి కలిగె నొకప్పుడు –సిన్యారు బాబెలు కటడము కట్టు నప్పుడు = పలుకు భాశయు నొక్కటైనను – పలు విదములగు భాశలాయెను- నలు దెసలకును జనులు పోయిరి – కలువరిపై కలుసు కొనిరి ఎంత గొప్ప

2. పావనుండగు ప్రభువు మన కొరకై – ఆ సిలువ మీద చావు నొందెడు సమయమందున = దేవుడా నా దేవుడా నన్నేల చేయి విడిచితివి అని యా – రావముగ మొర పెట్టెను యో- హోవ యను తన తండ్రి తోను ఎంత గొప్ప

3. అందు దిమిరము క్రమ్ము గడియయ్యె – నా నీతి సూర్యుని నంత చుట్టెను బందకంబులు = న్నింద వాయువు లెనో వీచెను – కందు యేసుని ఆవరించెను – పందెముగ నొక కాటు వేసెను – పాత సర్పము ప్రభువు యేసును ఎంత గొప్ప

4. సాంతమాయె నాంచు పలుకుచును – ఆ రక్షకుడు తన – స్వన్హ విలువగు ప్రాన మును వీడెన్- = ఇంతలో నొక భౌడు తనదగు – ఈఎహో ప్రభు ప్రక్క పొడవగ – చెన్హ చరెడి పాపులను ర- క్షించు రఖపు దార గారెను ఎంత గొప్ప$keerthana$, $keerthana$Eantha goppa bobba puttenu – dhaanithoa rakshana manthayunu samaaptha maayenu = eantha goppa bobba puttenu – yaesunaku kalvari mettanu – santhasamuthoa silva gottanga – suuryu dandha kaara maayenu Eantha goppa

1. galibili kalige nokappudu –sinyaaru baabelu katadamu kattu nappudu = paluku bhaashayu nokkatainanu – palu vidhamulagu bhaashalaayenu- nalu dhesalakunu janulu poayiri – kaluvaripai kalusu koniri Eantha goppa

2. paavanundagu prabhuvu mana korakai – aa siluva miidha chaavu nondhedu samayamandhuna = dhaevudaa naa dhaevudaa nannaela chaeyi vidichithivi ani yaa – raavamuga mora pettenu yoa- hoava yanu thana thandri thoanu Eantha goppa

3. andhu dhimiramu krammu gadiyayye – naa niithi suuryuni nantha chuttenu bandhakambulu = nnindha vaayuvu lenoa viichenu – kandhu yaesuni aavarinchenu – pandhemuga noka kaatu vaesenu – paatha sarpamu prabhuvu yaesunu Eantha goppa

4. saanthamaaye naanchu palukuchunu – aa rakshakudu thana – svanha viluvagu praana munu viiden- = einthaloa noka bhaudu thanadhagu – eiiehoa prabhu prakka podavaga – chenha charedi paapulanu ra- kshinchu rakhapu dhaara gaarenu Eantha goppa$keerthana$),
    ($keerthana$హర్శమే యెంతో$keerthana$, $keerthana$Mikkili Samuel$keerthana$, $keerthana$Praise$keerthana$, $keerthana$హర్శమే యెంతో హర్శమే – క్రీస్తును కార్యము – హర్శ్ అమే యెంతో హర్శమే = హర్శమే త్భక్తవరు లకు నద్భుతంబగు యేసు క్రియలా-కర్శమై హ్రుదయం బునందలి కలుశమున్ ద్వమ్సింప జేయు హర్శమే యెంతో

1. ఆర్యుడై భాసిల్లు మన ప్రభు – నార్త ద్వనితో జీవ మీయగ = సూర్య రస్మి తొలగి యిరలై క్షోనియును గంపం బు నొందుట హర్శమే యెంతో

2. మారనము తానొందు నయ్యెడ – మంగలముగా మ్రుతు లనేకుల్ దారునిన్ జీవించి మరలను – తా మెరూశలే మందు జొచ్చుట హర్శమే యెంతో

3. పొరి పొరింగాసించు చొకత –స్కరుడు వద్యాస్తంబ మున న –నర్మునకో స్వామి యనన్ ప్రభు – కరునతో మోక్షంబొసంగుట హర్శమే యెంతో

4. ఏలి కను విడ సాలమోంభూ – పౌఉలు నా దేవాలయపు తెర = చీలిపోవను రెండుగా జన – జాల మాస్చర్యమున బొందుట హర్శమే యెంతో

5. సిలువపై యేసుని సపించిన - ఖలులకై దేవుని పితా యని = పిలిచి వీరిన్ గావు మంచును – ప్రేమతో జీవంబు విడచుట హర్శమే యెంతో

6. నెయ్యమున విభు డేసు నాదున్ –డి య్యరులకై ప్రాన మీయగ = వ్రయ్య లాయె దరా దరంబులు – నయ్య రాతులు భీతి నొందుట హర్శమే యెంతో

7. కీటకముతో సాటి యగునా – ఘాటమగు పెను బాటు లెల్ల = నూటికిని దా మీట నేనిక – మేటి జీవ కిరీట మొందుట హర్శమే యెంతో$keerthana$, $keerthana$Harshamae yenthoa harshamae – kriisthunu kaaryamu – harsh amae yenthoa harshamae = harshamae thbhakthavaru laku nadhbhuthambagu yaesu kriyalaa-karshamai hrudhayam bunandhali kalushamun dhvamsimpa jaeyu Harshamae yenthoa

1. aaryudai bhaasillu mana prabhu – naartha dhvanithoa jiiva miiyaga = suurya rasmi tholagi yiralai kshoaniyunu gampam bu nondhuta Harshamae yenthoa

2. Maaranamu thaanondhu nayyeda – mangalamugaa mruthu lanaekul dhaarunin jiivinchi maralanu – thaa meruushalae mandhu jochchuta Harshamae yenthoa

3. pori poringaasinchu chokatha –skarudu vadhyaasthamba muna na –narmunakoa svaami yanan prabhu – karunathoa moakshambosanguta Harshamae yenthoa

4. aeli kanu vida saalamoanbhuu – powulu naa dhaevaalayapu thera = chiilipoavanu rendugaa jana – jaala maascharyamuna bondhuta Harshamae yenthoa

5. siluvapai yaesuni sapinchina - khalulakai dhaevuni pithaa yani = pilichi viirin gaavu manchunu – praemathoa jiivambu vidachuta Harshamae yenthoa

6. neyyamuna vibhu daesu naadhun –di yyarulakai praana miiyaga = vrayya laaye dharaa dharambulu – nayya raathulu bhiithi nondhuta Harshamae yenthoa

7. kiitakamuthoa saati yagunaa – ghaatamagu penu baatu lella = nuutikini dhaa miita naenika – maeti jiiva kiriita mondhuta Harshamae yenthoa$keerthana$),
    ($keerthana$నా కొరకు$keerthana$, $keerthana$Mikkili Samuel$keerthana$, $keerthana$Worship$keerthana$, $keerthana$నా కొరకు హైన్ పోయి నాడ – ఆ దయాకరుండిరు వంక దొంగల తోడ నా కొరకు

1. ఆలకింపగను మనసార నాకు – నానదే యా దయామ్రుత సార దార – భూ లోకమున తనివి తీర – నిట్టి – పున్యాత్ము నే మరచ – పూజింతు మీర నా కొరకు

2. కన్న తలిదండ్రులకు నైన –యింత హైన్ వత్సలతనే – కల్గుటంగాన – విన్న ద్యు లేదు చెవులూన స్వామి – విక్రయంబై కొర్త – వేదనలతోను నా కొరకు

3. కీటకము వంటి నను బ్రోవ – సొంత – కీలాల మర్పించి – ఖేదపడి చావ వా టమా తన కిటుల గావ – నేను – వర్నింప కన్నీరు – వరదలై పోవ నా కొరకు

4. ఘోరముగ ఇనుప మేకులను – గ్రుచ్చి – కొంకకా నిర్దయుల్ – గొల్గతా మనలను మారనంబగు అవస్తలను బెట్ట మా డ్రు సాత్మన్ గావ మౌనమై ఇలను నా కొరకు

5. ఏమి బహుమతుల నర్పింతు నట్టి స్వమి మేల్లెల్ల నా స్వాంతమున నుంతున్ – ప్రేమ భావమున వరింతున్ – నిత్య – కామితర్దంబిడు కర్తను భజింతున్ నా కొరకు

6. చేయనిక హై సంగతము – నాడు – సిలువపై చచిన – స్రీకరుని కతము – పా యకాభ్రభు సత్య వ్రతము – నాదు – ప్రానాతకమౌ దాక ప్రార్దింతు సతము నా కొరకు$keerthana$, $keerthana$Naa koraku hain poayi naada – aa dhayaakarundiru vanka dhongala thoada Naa koraku

1. aalakimpaganu manasaara naaku – naanadhae yaa dhayaamrutha saara dhaara – bhuu loakamuna thanivi thiira – nitti – punyaathmu nae maraca – puujinthu miira Naa koraku

2. kanna thalidhandrulaku naina –yintha hain vathsalathanae – kalgutamgaana – vinna dhyu laedhu chevuluuna svaami – vikrayambai kortha – vaedhanalathoanu Naa koraku

3. kiitakamu vanti nanu broava – sontha – kiilaala marpinchi – khaedhapadi chaava vaa tamaa thana kitula gaava – naenu – varnimpa kanniiru – varadhalai poava Naa koraku

4. ghoaramuga einupa maekulanu – gruchchi – konkakaa nirdhayul – golgathaa manalanu maaranambagu avasthalanu betta maa dru saathman gaava mownamai eilanu Naa koraku

5. Aemi bahumathula narpinthu natti swami maellella naa svaanthamuna nunthun – praema bhaavamuna varinthun – nithya – kaamithardhambidu karthanu bhajinthun Naa koraku

6. chaeyanika hai sangathamu – naadu – siluvapai chachina – sriikaruni kathamu – paa yakaabhrabhu sathya vrathamu – naadhu – praanaathakamow dhaaka praardhinthu sathamu Naa koraku$keerthana$),
    ($keerthana$గాయంబుతో నిండారు$keerthana$, $keerthana$Ber-nard of Clair-vaux, 1153 . Tra- William Giyoaning$keerthana$, $keerthana$Worship$keerthana$, $keerthana$1. గాయంబుతో నిండారు ఓ సుద్ద సిరస్సా!
హా ముండ్ల కిరీటంబు భరించు సిరస్సా!
నీ కిప్పుడు డప కీర్తి హాస్యంబు కల్గెగా
అర్తా ఘనంబు కీర్తి ఎన్నడు కల్గుగా

2. లోకంబు భీతి నొందు ప్రకాస పూర్నుడా!
ఆ యూదు లైన వారు నీ మోము మీదను!
నా డుమ్మి వేసినారా! నీ ముఖ కాంతికి
సమాన కాంతి లేదు కురూపి వైతివా

3. నీ వోర్చి నట్టి బాద నా క్రూర పాపమే
నా కోస మింత బాద వహించి నావుగా!
దైవోగ్ర బాద కేను పాత్రుండ నైతిని
ద్రిశ్టించి నన్ను గాచి కటాక్ష ముంచుమీ

4. నే పాపినైతి గాని నన్ నీవు చేర్చుము!
నీ నిత్య యూట నుండి మేలన్ని పారును
నీ నోరు మాదుర్యంపు సుభోఅద్ చెప్పెను
నీ పావనాత్మ మోక్ష సుఖంబు లిచ్చును

5. నా కోస మింత బాద వహించి నందుకు!
యదార్ద మైన స్తుతి నిత్యంబు నీదగున్
నీ నామ మందు నేను విస్వాస ముంతును
నా యంత్య కాలమందు నా యొద్ద నుండుము$keerthana$, $keerthana$1. Gaayambuthoa nindaaru oa sudhdha sirassaa!
haa mundla kiriitambu bharinchu sirassaa!
nii kippudu dapa kiirthi haasyambu kalgegaa
arthaa ghanambu kiirthi eannadu kalgugaa

2. Loakambu bhiithi nondhu prakaasa puurnudaa!
aa yuudhu laina vaaru nii moamu miidhanu!
naa dummi vaesinaaraa! nii mukha kaanthiki
samaana kaanthi laedhu kuruupi vaithivaa

3. nii voarchi natti baadha naa kruura paapamae
naa koasa mintha baadha vahinchi naavugaa!
dhaivoagra baadha kaenu paathrunda naithini
dhrishtinchi nannu gaachi kataaksha munchumii

4. Nae paapinaithi gaani nan niivu chaerchumu!
nii nithya yuuta nundi maelanni paarunu
nii noaru maadhuryampu subhoaadh cheppenu
nii paavanaathma moaksha sukhambu lichchunu

5. naa koasa mintha baadha vahinchi nandhuku!
yadhaardha maina sthuthi nithyambu niidhagun
nii naama mandhu naenu visvaasa munthunu
naa yanthya kaalamandhu naa yodhdha nundumu$keerthana$),
    ($keerthana$సిల్వ యొద్ద జేరుదున్$keerthana$, $keerthana$Will-iam Mc-Don-ald, 1870: Tra - J Aberly$keerthana$, $keerthana$Worship$keerthana$, $keerthana$1. సిల్వ యొద్ద జేరుదున్ బీద హీన యందుడన్
లోకమున్ త్యుజింతును పూర్న ముక్తి నొందుదున్
కర్త నిన నమ్ముదున్ కల్వరీ గొర్రె పిల్ల
మోఅరించి వేడదన్ నన్ను గావుమో ప్రభో

2. నిన్ నే జేర గోరగా నన్ను బాయు పాపము
సుద్ది జేతు నంచును యేసు మాట నిచ్చెను

3. నన్నును నా మిత్రులన్ ఓక యాస్తి గాలమున్
దేహ యాత యంతయు నీ కర్పింతు నిప్పుడు

4. యేసు మాట నమ్మెదన్ రీస్తు రక్త పున్యము
చూసి మ్రొక్కి యేసుతో నేను మ్రుతి నొందితిన్

5. యేసు తాను వచ్చును నాకు నిచ్చు పూర్నతన్
సుద్ద సౌఖ్య మొందుదున్ జయ స్తోత్ర మాఎసుకు$keerthana$, $keerthana$1. Silva yodhdha jaerudhun biidha hiina yandhudan
loakamun thyujinthunu puurna mukthi nondhudhun
Kartha nina nammudhun kalvarii gorre pilla
moaarinchi vaedadhan nannu gaavumoa prabhoa

2. Nin nae jaera goaragaa nannu baayu paapamu
sudhdhi jaethu nanchunu yaesu maata nichchenu

3. Nannunu naa mithrulan oaka yaasthi gaalamun
dhaeha yaatha yanthayu nii karpinthu nippudu

4. Yaesu maata nammedhan riisthu raktha punyamu
chuusi mrokki yaesuthoa naenu mruthi nondhithin

5. Yaesu thaanu vachchunu naaku nichchu puurnathan
sudhdha sowkhya mondhudhun jaya sthoathra maaesuku$keerthana$),
    ($keerthana$మహాత్ముడైన నా ప్రభు$keerthana$, $keerthana$Isaac Watts, Hymns and Spir-it-u-al Songs, 1707. Tra H. henry Davis$keerthana$, $keerthana$Worship$keerthana$, $keerthana$1. మహాత్ముడైన నా ప్రభు విచిత్ర సిల్వ జూడ నా
ఆస్తిన్ నశ్టంబుగా నెంచి గర్వంబనంగ త్రౌదున్

2. నీ సిల్వ గాక యో దెవా దేనిన్ ప్రేమింప నీయకు
నన్నహరించు సర్వమున్ నీ సిల్వాఇ త్యుజింతును.

3. సిరంబు పాద హస్తముల్ సూచించు దుక్క ప్రేమలు
మరెన్నడైన గూడెనా విశాద ప్రేమ లీ గతిన్?

4. ముడ్లన్ దుర్మార్గు లల్లిన కిరీట మేసు కుండినన్
ఈ కిరీట భూము లన్నీ దానం దూ గంగా చాలునే?

5. లోకంబు నే నర్పించిన అయోఘ్యమైన యీవి యౌ
వింతైన యేసు ప్రేమకై నా యావజ్జివ మిత్తును

6. రక్షింప బడ లోకమా అ రక్షింప చావు పొందిన
రక్షకు డేసునిన్ సదా రావంబు తోడ గొల్వుమా .$keerthana$, $keerthana$1. Mahaathmudaina naa prabhu vichithra silva juuda naa
aasthin nashtambugaa nenchi garvambananga throudhun

2. Nii silva gaaka yoa dhevaa dhaenin praemimpa niiyaku
nannaharinchu sarvamun nii silvaai thyujinthunu.

3. Sirambu paadha hasthamul suuchinchu dhukka praemalu
marennadaina guudenaa vishaadha praema lii gathin?

4. Mudlan dhurmaargu lallina kiriita maesu kundinan
eii kiriita bhuumu lannii dhaanam dhuu gangaa chaalunae?

5. loakambu nae narpinchina ayoaghyamaina yiivi yow
vinthaina yaesu praemakai naa yaavajjiva miththunu

6. Rakshimpa bada loakamaa a rakshimpa chaavu pondhina
rakshaku daesunin sadhaa raavambu thoada golvumaa .$keerthana$),
    ($keerthana$మరణమున్ జయించి లేచెను$keerthana$, $keerthana$Mallela David$keerthana$, $keerthana$Praise$keerthana$, $keerthana$మరనమున్ జయిచి లేచెను – మన ప్రభువు నేడు – మహిమ దేహ మొనర దాల్చెను = దర సమాది బందములను – దన్యముగను త్రెంచి లేచి – కొరత లన్ని తీర్చ్ జీవ – వరము లియ్య వసుద పైని మరనమును జయించి

1. మరియయును సలోమి మొదలగు – మగువలు సబాతు – మరు దినోదయమున ప్రియ మగు = గురుని దేహమునకు బూయ – పరిమలంపు తైలములను – నరగు తీసుకొని సమాది – కరుగు దెంచి కనుల జూడ మరనమును జయించి

2. నేడు ప్రభు సమాది ముఖముపై – నున్న రాయి – న్వడు తీయు కరునన్ మనకై – చెహియ లిట్లనుచు వేగ – చేరి యా సమాహి మూత వీడి యుంట జూచి మిగుల – విస్మయమ్ము నది రప్పుడు మరనమును జయించి

3. వారు తెల్ల నిలువ టంగితో కూర్చున్న పడుచు – వాని జూచి మిగుల భయముతో = జేర రాక నిలిచి యున్న వారి నతడు గాంచి అమ్మా- లార భయ పడకు డటంచు – నూరడించె జుచితముగను మరనమును జయించి

4. కొరత పైని మరన మొందిన – నజ రేయు డేసు – కొరకు మిగుల వెదకు చుండిన = తరును లార మీ ప్రభుండు - తిరిగి బ్రతికె నిక్క మిద్ది – సరగ పేతు రాది సిశ్య – సమితి తోడ చెప్పు డనియె మరనమును జయించి

5. మానితముగ మీ కిటు ముందు – ప్రభు వనిన యట్లు – కాన బడును గలిలయ మందు = గాన వెల్లుడంచి భాసి – తా నరుండు పల్క వినుచు – దీన జనులు జడిసి మిగుల – దిగులు నొంది వనకి రపుడు మరనమును జయించి$keerthana$, $keerthana$Maranamun jayichi laechenu – mana prabhuvu naedu – mahima dhaeha monara dhaalchenu = dhara samaadhi bandhamulanu – dhanyamuganu threnchi laechi – koratha lanni thiirch jiiva – varamu liyya vasudha paini Maranamunu jayinchi

1. mariyayunu saloami modhalagu – maguvalu sabaathu – maru dhinoadhayamuna priya magu = guruni dhaehamunaku buuya – parimalampu thailamulanu – naragu thiisukoni samaadhi – karugu dhenchi kanula juuda Maranamunu jayinchi

2. naedu prabhu samaadhi mukhamupai – nunna raayi – nvadu thiiyu karunan manakai – chehiya litlanuchu vaega – chaeri yaa samaahi muutha viidi yunta juuchi migula – vismayammu nadhi rappudu Maranamunu jayinchi

3. vaaru thella niluva tangithoa kuurchunna paduchu – vaani juuchi migula bhayamuthoa = jaera raaka nilichi yunna vaari nathadu gaanchi ammaa- laara bhaya padaku datanchu – nuuradinche zuchithamuganu Maranamunu jayinchi

4. koratha paini marana mondhina – naja raeyu daesu – koraku migula vedhaku chundina = tharunu laara mii prabhundu - thirigi brathike nikka midhdhi – saraga paethu raadhi sishya – samithi thoada cheppu daniye Maranamunu jayinchi

5. maanithamuga mii kitu mundhu – prabhu vanina yatlu – kaana badunu galilaya mandhu = gaana velludanchi bhaasi – thaa narundu palka vinuchu – dhiina janulu jadisi migula – dhigulu nondhi vanaki rapudu Maranamunu jayinchi$keerthana$),
    ($keerthana$రండు విశ్వాసులారా$keerthana$, $keerthana$Mangamuri Devadas$keerthana$, $keerthana$Praise$keerthana$, $keerthana$రండు విస్వాసులారా – రండు విజయము సూచించు – చుండె డు సంతోశంబును కలిగి – మెండుగ నెత్తుడి రాగముల్ =నిడౌహర్శము మనకు – నియ మించె దేవుడు – విజయం - విజయం – విజయం – విజయం – రండు విస్వాసులారా –

1. నేటి సమయ మన్ని యాత్మలకును – నీ టగు వసంత రుతువగును - వాటముగ చెర సాలను గెల్చె – వరుసగ మున్నాల్ల్ నిద్రించి = సూటిగ లేచెను – యేసు – సూర్యుని వలెన్ రండు విస్వాసులారా –

2. కన్ను కన్ను కానని చీకటి – కాలము క్రీస్తుని కాంతిచే – నిన్నాల్లకు సీఘ్రముగా బోవు చున్నది- స్రీ యేసుని = కెన్నాల్ల కాగని – మన సన్నుతుల్ భువిన్ రండు విస్వాసులారా –

3. బలమగు మరన్ డ్వార బంద్ – ములు నిన్ పట్టక పోయెను = వెలుతురు లేని సమాది గుమ్మ – ములు నిన్నాపక పోయెను = గెలువ వాయెను – కా – వలియు ముద్రయున్ రండు విస్వాసులారా –

4. పన్నిద్దరులో పల నీ వేల – సన్నుతముగ నీవు నిలిచి – యున్నావు మానవుల తెలివి = కెన్నడైన అందని = యౌన్నత్య సాంతిని – ననుగ్రహింతువు జ్ రండు విస్వాసులారా –$keerthana$, $keerthana$Randu visvaasulaaraa – randu vijayamu suuchinchu – chunde du santhoashambunu kaligi – menduga neththudi raagamul =nidowharshamu manaku – niya minche dhaevudu – vijayam - vijayam – vijayam – vijayam – Randu visvaasulaaraa –

1. naeti samaya manni yaathmalakunu – nii tagu vasantha ruthuvagunu - vaatamuga chera saalanu gelche – varusaga munnaall nidhrinchi = suutiga laechenu – yaesu – suuryuni valen Randu visvaasulaaraa –

2. kannu kannu kaanani chiikati – kaalamu kriisthuni kaanthichae – ninnaallaku siighramugaa boavu chunnadhi- sree yaesuni = kennaalla kaagani – mana sannuthul bhuvin Randu visvaasulaaraa –

3. balamagu maran dvaara bandh – mulu nin pattaka poayenu = veluthuru laeni samaadhi gumma – mulu ninnaapaka poayenu = geluva vaayenu – kaa – valiyu mudhrayun Randu visvaasulaaraa –

4. pannidhdharuloa pala nii vaela – sannuthamuga niivu nilichi – yunnaavu maanavula thelivi = kennadaina andhani = yownnathya saanthini – nanugrahinthuvu z Randu visvaasulaaraa –$keerthana$),
    ($keerthana$సుదతులారా మీ$keerthana$, $keerthana$Purushoatham Chowdhary$keerthana$, $keerthana$Praise$keerthana$, $keerthana$సుదతులార మీ –రిచ్చోట నెవ్వరి– వెదకుచు నున్నారు = మ్రుదువు గాను – జీ – వించు వాని పెద్ద – నిదుర బోయి నటు లెదలందు భావించి సుదతులార మీ

1. ఇచట లేడు లేచి – యున్నాడు ప్రభు క్రీస్తు – యేసు స్వతంత్రుడై = ప్రచురంబుగ తన – పాట్లు లేచుటయును – వచియించె గలిలయ్య – వర దాఎసమున మీతో సుదతులార మీ

2. మనుజ కుమారు డె –క్కుడు పాపిశ్టుల చేత – మరన మొందుట సిల్వ పై = తనకు అప మూడవ– దినమందు లేచుట - యును దెల్పె గద మీరు – వినుచుండగ తొల్లి సుదతులార మీ

3. ఏదలలోన జ్ఞాప – కము చేసికొను డింక – యేసు తెలిపిన మాటలు = ముదముతో జీవము – అప లేచె నను వార్త – సుదతు లాలకించి – రది నిక్కముగ తోచ సుదతులార మీ$keerthana$, $keerthana$Sudhathulaara mii –richchoata nevvari– vedhakuchu nunnaaru = mrudhuvu gaanu – jii – vinchu vaani pedhdha – nidhura boayi natu ledhalandhu bhaavinchi Sudhathulaara mii

1. eichata laedu laechi – yunnaadu prabhu kriisthu – yaesu svathanthrudai = prachurambuga thana – paatlu laechutayunu – vachiyinche galilayya – vara dhaaesamuna miithoa Sudhathulaara mii

2. manuja kumaaru de –kkudu paapishtula chaetha – marana mondhuta silva pai = thanaku apa muudava– dhinamandhu laechuta - yunu dhelpe gadha miiru – vinuchundaga tholli Sudhathulaara mii

3. aedhalaloana jnaapa – kamu chaesikonu dinka – yaesu thelipina maatalu = mudhamuthoa jiivamu – apa laeche nanu vaartha – sudhathu laalakinchi – radhi nikkamuga thoacha Sudhathulaara mii$keerthana$),
    ($keerthana$విజయంబు విజయంబు$keerthana$, $keerthana$John Francis Spencer$keerthana$, $keerthana$Praise$keerthana$, $keerthana$విజయంబు విజయంబు – విజయంబు మా యేసు – నిజమె మ్రుత్యువు గెల్చి – నేడు వేంచేసె = యజమాను డెల్ల ప్ర –యాసము లెడ బాప –స్వజన్ల రక్షింప – సమసె సిలువ మీద విజయంబు విజయంబు – విజయంబు మా

1. విజయంబు విజయంబు – విజయంబు మానవుల – వ్రుజిన నివ్రుత్తిని – విభుడొనరింపన్ = గుజనులచే నతడు క్రూర మరనము నొంది – విజిత మ్రుత్యువు నుండి – విజయు ండై వేంచేసె విజయంబు విజయంబు – విజయంబు మా

2. విజయంబు విజయంబు – విజయంబు మా యేసు భుజము మీదను మోయు – పరి పాలనంబు = కుజము మీదను ప్రాన త్యజనము జేసెను - ద్వజము మోయుచు సిల్వ – అప మోడింతుము విజయంబు విజయంబు – విజయంబు మా

3. విజయంబు విజయంబు – విజయంబు మాక – పజయము కాకుండ – ప్రభు యేసు క్రీస్తు = సుజనత్వమున వైరి –వ్రజము గెల్వగ జేసి – నిజముగ పరలోక – నిలయంబులో నిలుపు విజయంబు విజయంబు – విజయంబు మా

4. విజయంబు విజయంబు – విజయం బనెడి పాట – నిజ భక్తితో మనము – నేర్చిన వాని = భజియించుదము బూన – భములు తా పాలించు – అజిత జీవ ప్రదు – డమ రత్వ మిడు మనకు విజయంబు విజయంబు – విజయంబు మా$keerthana$, $keerthana$Vijayambu vijayambu – vijayambu maa yaesu – nijame mruthyuvu gelchi – naedu vaenchaese = yajamaanu della pra –yaasamu leda baapa –svajanla rakshimpa – samase siluva miidha Vijayambu vijayambu – vijayambu maa

1. Vijayambu vijayambu – vijayambu maanavula – vrujina nivruththini – vibhudonarimpan = gujanulachae nathadu kruura maranamu nondhi – vijitha mruthyuvu nundi – vijayu ndai vaenchaese Vijayambu vijayambu – vijayambu maa

2. Vijayambu vijayambu – vijayambu maa yaesu bhujamu miidhanu moayu – pari paalanambu = kujamu miidhanu praana thyajanamu jaesenu - dhvajamu moayuchu silva – apa moadinthumu Vijayambu vijayambu – vijayambu maa

3. Vijayambu vijayambu – vijayambu maaka – pajayamu kaakunda – prabhu yaesu kriisthu = sujanathvamuna vairi –vrajamu gelvaga jaesi – nijamuga paraloaka – nilayambuloa nilupu Vijayambu vijayambu – vijayambu maa

4. Vijayambu vijayambu – vijayam banedi paata – nija bhakthithoa manamu – naerchina vaani = bhajiyinchudhamu boona – bhamulu thaa paalinchu – ajitha jiiva pradhu – dama rathva midu manaku Vijayambu vijayambu – vijayambu maa$keerthana$),
    ($keerthana$హల్లెలూయ యని పాడుడీ$keerthana$, $keerthana$Kadiam Gaabriel$keerthana$, $keerthana$Praise$keerthana$, $keerthana$హల్లెలూయ యని పాడుడీ – సమాదిపై – వెలుగేమో పరికించుడీ= కలడు యేసు సజీవుడైఅ లే –ఖనము లవి అప వేరెను – కలిమి మోదము గలగ, దివి నుతి – సలుప మహిమ వచ్చును హల్లెలూయ యని పాడుడీ

1. హల్లెలూయ యని పాడుడీ – ఈ జగతికి – కలిగె రక్షన చూడుడీ =సిల తొలగెను, ముద్ర వీడె, కా–వలి సమాజము దేవుని – బలిమి కాగక పారి పోయెను – గలిబిలాయెను నరకము హల్లెలూయ యని పాడుడీ

2. హల్లెలూయ యని పాడుడీ – చీకటి పైని – వెలుగే జయ మొందు సుండీ = యిలను మ్రుత్యువు కూలె, బ్రతికెగా – అల విస్వాసము మరలను – బల నిరీక్షన మనకు కలిగెను – ప్రతి హ్రుదయము బలపడెను హల్లెలూయ యని పాడుడీ

3. హల్లెలూయ యని పాడుడీ - దుక్కించునో – చెలియలారా వినుడీ = సొలయ కుండగ మీర లటు నిటు – చూచు చుండుట యెవరిని - ఫలము లేదిక బ్రతుకు యేసు – ప్రభుని వెదకుట మ్రుతులలో హల్లెలూయ యని పాడుడీ

4. హల్లెలూయ యని పాడుడీ – యేసు ప్రభుని – వలననే కలిగె గనుడీ = యిలయు బరమును సఖ్య పడియెను – కలిగె హర్శము చావుచే – సిలువ చింతలు మాని, పొందుడి – కలకలంబగు మోదము హల్లెలూయ యని పాడుడీ

5. హల్లెలూయ యని పాడుడీ - మీ భూరి చిన్-తలు త్హీరె మది నమ్ముడీ = బల హీనపు అప మందా! – ప్రభుని చెంతకు మరలుము – కలుగు జీవము మిమ్ము నాయన – కరునతో నడుపును సదా హల్లెలూయ యని పాడుడీ

6. హల్లెలూయ యని పాడుడీ – సంఘము సదా – నిలిచి యుండును సుమండీ = పలు తెరంగుల రిపుల వలనను – బాద లెన్నియు కలిగినన్ తొలగ కేమియు నన్ని యడ్డుల – గెలిచి వర్దిల్లు చుండును హల్లెలూయ యని పాడుడీ

7. హల్లెలూయ యని పాడుడీ – దేవుని బోద కులు సర్వ రాశ్ట్రంబుల = నెలమి మహిమకు ప్రదమ ఫలమగు – యేసు రక్షన వార్తను –వెలుగు వలె ప్రసరింప చేయుదు రిలను ద్రుతితో నేర్పుతో హల్లెలూయ యని పాడుడీ

8. హల్లెలూయ యని పాడుడీ – భక్తు లారా- విలపింప వలదు సుండీ = కలుగ కుండుడి సందియంబులు – గడుచు కాలము సీఘ్రమే – కలుగు మీకు సమాది మిమ్మును కౌగిలింప నెమ్మది హల్లెలూయ యని పాడుడీ

9. హల్లెలూయ యని పాడుడీ - గోదుమ గింజ – వలె బ్రతుకు దురు మీరలు = ఇల ప్రభువు తన పంట గూర్పను – ఏగుదెంచును చివరను – తొలగ జేయును గురుగులను గో- దుమలనుండి నిజంబుగా హల్లెలూయ యని పాడుడీ$keerthana$, $keerthana$Halleluuya yani paadudii – samaadhipai – velugaemoa parikinchudii= kaladu yaesu sajiivudaia lae –khanamu lavi apa vaerenu – kalimi moadhamu galaga, dhivi nuthi – salupa mahima vachchunu Halleluuya yani paadudii

1. Halleluuya yani paadudii – eii jagathiki – kalige rakshana chuududii =sila tholagenu, mudhra viide, kaa–vali samaajamu dhaevuni – balimi kaagaka paari poayenu – galibilaayenu narakamu Halleluuya yani paadudii

2. Halleluuya yani paadudii – chiikati paini – velugae jaya mondhu sundii = yilanu mruthyuvu koole, brathikegaa – ala visvaasamu maralanu – bala niriikshana manaku kaligenu – prathi hrudhayamu balapadenu Halleluuya yani paadudii

3. Halleluuya yani paadudii - dhukkinchunoa – cheliyalaaraa Vinudii = solaya kundaga miira latu nitu – chuuchu chunduta yevarini - phalamu laedhika brathuku yaesu – prabhuni vedhakuta mruthulaloa Halleluuya yani paadudii

4. Halleluuya yani paadudii – yaesu prabhuni – valananae kalige ganudii = yilayu baramunu sakhya padiyenu – kalige harshamu chaavuchae – siluva chinthalu maani, pondhudi – kalakalambagu moadhamu Halleluuya yani paadudii

5. Halleluuya yani paadudii - mii bhuuri chin-thalu thhiire madhi nammudii = bala hiinapu apa mandhaa! – prabhuni chenthaku maralumu – kalugu jiivamu mimmu naayana – karunathoa nadupunu sadhaa Halleluuya yani paadudii

6. Halleluuya yani paadudii – sanghamu sadhaa – nilichi yundunu sumandii = palu therangula ripula valananu – baadha lenniyu kaliginan tholaga kaemiyu nanni yaddula – gelichi vardhillu chundunu Halleluuya yani paadudii

7. Halleluuya yani paadudii – dhaevuni boadha kulu sarva raashtrambula = nelami mahimaku pradhama phalamagu – yaesu rakshana vaarthanu –velugu vale prasarimpa chaeyudhu rilanu dhruthithoa naerputhoa Halleluuya yani paadudii

8. Halleluuya yani paadudii – bhakthu laaraa- vilapimpa valadhu sundii = kaluga kundudi sandhiyambulu – gaduchu kaalamu siighramae – kalugu miiku samaadhi mimmunu kowgilimpa nemmadhi Halleluuya yani paadudii

9. Halleluuya yani paadudii - goadhuma ginja – vale brathuku dhuru miiralu = eila prabhuvu thana panta guurpanu – aegudhenchunu chivaranu – tholaga jaeyunu gurugulanu goa- dhumalanundi nijambugaa Halleluuya yani paadudii$keerthana$),
    ($keerthana$యేసు లేచెను$keerthana$, $keerthana$Bunyan Joseph$keerthana$, $keerthana$Praise$keerthana$, $keerthana$యేసు లేచెను – ఆది వారమున – యేసు లేచెను – వేకువ జామున యేసు లేచెను –

1. వేకువ జామున – చీకటుండగానే = ఆకాస దూతలు – వీకతో రాగానే యేసు లేచెను –

2. సమాదిపై రాతిన్–స్వామి దూత లిద్దరు= సమముగ తీయను – స్వామి లేచె నహహా యేసు లేచెను –

3. మ్రుతులలో సజీవున్ – వెతకు టేల నని = దూతలు వారితో – దాత లేడని తెలిపి యేసు లేచెను –

4. స్త్రీలు వేగ వెల్లి – సిశ్యులకు తెలుప – చింత మారి పోయి – సందేహము తొలగ యేసు లేచెను –

5. పేశురు యోహానుల్ – పరుగెత్తుకొని వచ్చి = ప్రవేసిన్ చి గుహలోఅ పరమానంద మొంద యేసు లేచెను –

6. యేసు చచ్చి లేచె – యేసు సిశ్యులట్లే = దోసంబు లకు జచ్చి – వాసిగ లేతు రండి యేసు లేచెను –$keerthana$, $keerthana$Yaesu laechenu – aadhi vaaramuna – yaesu laechenu – vaekuva jaamuna Yaesu laechenu –

1. vaekuva jaamuna – chiikatundagaanae = aakaasa dhuuthalu – viikathoa raagaanae Yaesu laechenu –

2. samaadhipai raathin–svaami dhuutha lidhdharu= samamuga thiiyanu – svaami laeche nahahaa Yaesu laechenu –

3. mruthulaloa sajiivun – vethaku taela nani = dhuuthalu vaarithoa – dhaatha laedani thelipi Yaesu laechenu –

4. sthriilu vaega velli – sishyulaku thelupa – chintha maari poayi – sandhaehamu tholaga Yaesu laechenu –

5. paeshuru yoahaanul – parugeththukoni vachchi = pravaesin chi guhaloaa paramaanandha mondha Yaesu laechenu –

6. yaesu chachchi laeche – yaesu sishyulatlae = dhoasambu laku jachchi – vaasiga laethu randi Yaesu laechenu –$keerthana$),
    ($keerthana$క్రీస్తు లేచెను హల్లెలూయ$keerthana$, $keerthana$B.Suryaprakasharao$keerthana$, $keerthana$Praise$keerthana$, $keerthana$క్రీస్తు లేచెను హల్లెలూయ – క్రీస్తు నన్ను లేపును = ఇద్దియె సునాద సత్యము – ఇలను చాటుడి నిత్యము క్రీస్తు లేచెను హల్లెలూయ

1. మ్రుతుల పునరుత్తాన పంటకు – ప్రదమ ఫలమగు క్రీస్తులో = మ్రుతులు లేతురు నేను లేతును – నాదు వరుసలో నిజమిది క్రీస్తు లేచెను హల్లెలూయ

2. అప మరన నరక బలములు – ప్రభుని సక్తికి ఓడెను = పాపి నగు నను బ్రోవ క్రీస్తుని – ప్రాన దాన ప్రభావము క్రీస్తు లేచెను హల్లెలూయ

3. మరనమా! నీ ముల్లెక్కడ్? మరనమా! జయమెక్కడ? = మరనమా! నీ ముల్లు విరిగెను – మహిమ క్రీస్తులో నిప్పుడు క్రీస్తు లేచెను హల్లెలూయ

4. సిలయు ముద్రయు బలిమి కావలి – గలిబిలాయెను రాత్రిలో = ఇలయు పరమును కలుసు కొనియెను – గెలుపునొందిన క్రీస్తులో క్రీస్తు లేచెను హల్లెలూయ

5. మ్రుతులు నీదగు వార లందరు – బ్రతికి లేతురు సత్యము = ప్రేతలను జీవింప చేయును – ఫ్రుదివి క్రీస్త్ ఉని విజయము క్రీస్తు లేచెను హల్లెలూయ

6. స్తుతియు మహిమయు ఘనత నీకె – స్తుతికి పాత్రుడ రక్షకా = స్వంత రక్తము చిందితివి నా – స్వమి ఇదె నా అంజలి క్రీస్తు లేచెను హల్లెలూయ$keerthana$, $keerthana$Kriisthu laechenu halleluuya – kriisthu nannu laepunu = eidhdhiye sunaadha sathyamu – eilanu chaatudi nithyamu Kriisthu laechenu halleluuya

1. mruthula punaruththaana pantaku – pradhama phalamagu kriisthuloa = mruthulu laethuru naenu laethunu – naadhu varusaloa nijamidhi Kriisthu laechenu halleluuya

2. apa marana naraka balamulu – prabhuni sakthiki oadenu = paapi nagu nanu broava kriisthuni – praana dhaana prabhaavamu Kriisthu laechenu halleluuya

3. maranamaa! Nii mullekkad? Maranamaa! Jayamekkada? = maranamaa! Nii mullu virigenu – mahima kriisthuloa nippudu Kriisthu laechenu halleluuya

4. silayu mudhrayu balimi kaavali – galibilaayenu raathriloa = eilayu paramunu kalusu koniyenu – gelupunondhina kriisthuloa Kriisthu laechenu halleluuya

5. mruthulu niidhagu vaara landharu – brathiki laethuru sathyamu = praethalanu jiivimpa chaeyunu – phrudhivi kriisth uni vijayamu Kriisthu laechenu halleluuya

6. sthuthiyu mahimayu ghanatha niike – sthuthiki paathruda rakshakaa = svantha rakthamu chindhithivi naa – swami eidhe naa anjali Kriisthu laechenu halleluuya$keerthana$),
    ($keerthana$యేసు పునరుత్తానమాయెను$keerthana$, $keerthana$Mikkili Samuel$keerthana$, $keerthana$Praise$keerthana$, $keerthana$యేసు పునర్త్తన మాయెను – చావు నొంది క్రీ – స్తేసు పునరుత్తానమాయెను = యేసు పునరుత్తాన మాయెను – దాసులెల్ల నుతింప వింతగ – భాసురంబుగ భక్తలన్ పరవాసులుగ తాన్ చేయు నిప్పుడు యేసు

1. బేద పడి ఆ సిల్వ మీదను – దుశ్టాత్మలాయన – నా దరంబుగ బట్టి మోదను = పాదుకొని ప్రేమన్మతి ంపరి – పంది జనుల గావు మనుచును – సాదరంబుగ వేడె తండ్రిని- సత్రులను రక్షింప నిప్పుడు యేసు

2. దుస్ట జనులేతెంచు చున్నారు – నన్ను బట్టి చాలగ – కశ్ట పెట్ట దలచు కొన్నారు = విశ్ట పంబున సిల్వ మీదను – వేదన క్రూరముగ పెట్టుచు – భ్రశ్టులైన బాసి మీరక – పారి పోయెదరనుచు నిప్పుడు యేసు

3. ఆ మహిన్ పరిసుద్ద వంతుడై – జన్మించె దేవుని – నీ యందున – నీతి మంతుడై = యీ మహిని బోదింప దోశ్ వి – హీనుడైన నిరప రాదిని – స్వమి ద్రోహిగ నెంచి యూదులు – చంపి పూడిచి పెట్ట నిప్పుడు యేసు$keerthana$, $keerthana$Yaesu punarththana maayenu – chaavu nondhi krii – sthaesu punaruththaanamaayenu = yaesu punaruththaana maayenu – dhaasulella nuthimpa vinthaga – bhaasurambuga bhakthalan paravaasuluga thaan chaeyu nippudu Yaesu

1. baedha padi aa silva miidhanu – dhushtaathmalaayana – naa dharambuga batti moadhanu = paadhukoni praemanmathi npari – pandhi janula gaavu manuchunu – saadharambuga vaede thandrini- sathrulanu rakshimpa nippudu Yaesu

2. dhusta janulaethenchu chunnaaru – nannu batti chaalaga – kashta petta dhalachu konnaaru = vishta pambuna silva miidhanu – vaedhana kruuramuga pettuchu – bhrashtulaina baasi miiraka – paari poayedharanuchu nippudu Yaesu

3. aa mahin parisudhdha vanthudai – janminche dhaevuni – nii yandhuna – niithi manthudai = yii mahini boadhimpa dhoash vi – hiinudaina nirapa raadhini – swami dhroahiga nenchi yuudhulu – champi puudichi petta nippudu Yaesu$keerthana$),
    ($keerthana$యేసు సమాధిలో$keerthana$, $keerthana$Ro-bert Low-ry, 1874; Tra - Ongoalu Dhaviidhu$keerthana$, $keerthana$Praise$keerthana$, $keerthana$1. యేసు సమాదిలో పరుండి యుండి
వాసిగమూడవ నాడు లేచెన్
“ లేచెన్ సమాది నుండి
మ్రుత్యువు పై విజయ మొంది
నిత్యమున్ జీవించ్ మద్య వర్తియై ; లేచెను!
లేచెను హల్లెలూయ! లేచెను!”

2. వ్యర్దమే కావలి సమాది యొద్ద
వ్యర్దంబు ముద్రయు యేసు ప్రభూ!

3. మ్రుత్యు బందంబులన్ నిత్యుండు త్రెంచెన్
స్తుతుండు జయించెన్
జయం! జయం!
సత్రువు నోడించి జయ సాలియై$keerthana$, $keerthana$1. Yaesu samaadhiloa parundi yundi
vaasigamuudava naadu laechen
“ laechen samaadhi nundi
mruthyuvu pai vijaya mondhi
nithyamun jiivinch madhya varthiyai ; laechenu!
laechenu halleluuya! laechenu!”

2. vyardhamae kaavali samaadhi yodhdha
vyardhambu mudhrayu yaesu prabhuu!

3. Mruthyu bandhambulan nithyundu threnchen
sthuthundu jayinchen
jayam! jayam!
sathruvu noadinchi jaya saaliyai$keerthana$),
    ($keerthana$క్రీస్తు నేడు లేచెను$keerthana$, $keerthana$Charles Wes-ley, 1739$keerthana$, $keerthana$Praise$keerthana$, $keerthana$1. క్రీస్తు నేడు లేచెను ఆ..ఆ..ఆ హల్లెలూయ
మర్త్య దూత సంఘమా ఆ..ఆ..ఆ హల్లెలూయ
భూమి నాకసంబులో ఆ..ఆ..ఆ హల్లెలూయ
పాడు మిందు చేతను ఆ..ఆ..ఆ హల్లెలూయ

2. మోశమియ్య నాదుడు ఆ..ఆ..ఆ హల్లెలూయ
యుద్దమాడి గెల్చెను ఆ..ఆ..ఆ హల్లెలూయ
సూర్యుడుద్భవింపగ ఆ..ఆ..ఆ హల్లెలూయ
చీకటుల్ గతించెను ఆ..ఆ..ఆ హల్లెలూయ

3. బండ ముద్ర ఆవలి ఆ..ఆ..ఆ హల్లెలూయ
అన్ని వ్యర్దమైనవి ఆ..ఆ..ఆ హల్లెలూయ
యేసు నరాంబును ఆ..ఆ..ఆ హల్లెలూయ
గెల్చి ముక్తి తెచ్చెను ఆ..ఆ..ఆ హల్లెలూయ

4. క్రీస్తు లేచినప్పుడు ఆ..ఆ..ఆ హల్లెలూయ
చావు ముల్లు త్రుంచెను ఆ..ఆ..ఆ హల్లెలూయ
ఎల్లవారి బ్రోచును ఆ..ఆ..ఆ హల్లెలూయ
మ్రుత్యు విన గెలవదు ఆ..ఆ..ఆ హల్లెలూయ

5. యేసు మ్రుతి గెల్చెను ఆ..ఆ..ఆ హల్లెలూయ
మేము కూడ గెల్తుము ఆ..ఆ..ఆ హల్లెలూయ
యేసుడుండు చోటుకు ఆ..ఆ..ఆ హల్లెలూయ
మేము కూడ బోదుము ఆ..ఆ..ఆ హల్లెలూయ

6. భూమి నాఅసంబులో ఆ..ఆ..ఆ హల్లెలూయ
యేసు నీకు స్తోత్రము అ ఆ..ఆ..ఆ హల్లెలూయ
మ్రుత్యు సమ్హార కుండ ఆ..ఆ..ఆ హల్లెలూయ
నీదె నిత్య జయము ఆ..ఆ..ఆ హల్లెలూయ$keerthana$, $keerthana$1. Kriisthu naedu laechenu aa..aa..aa halleluuya
marthya dhuutha sanghamaa aa..aa..aa halleluuya
bhuumi naakasambuloa aa..aa..aa halleluuya
paadu mindhu chaethanu aa..aa..aa halleluuya

2. Moashamiyya naadhudu aa..aa..aa halleluuya
yudhdhamaadi gelchenu aa..aa..aa halleluuya
suuryududhbhavimpaga aa..aa..aa halleluuya
chiikatul gathinchenu aa..aa..aa halleluuya

3. Banda mudhra aavali aa..aa..aa halleluuya
anni vyardhamainavi aa..aa..aa halleluuya
yaesu naraambunu aa..aa..aa halleluuya
gelchi mukthi thechchenu aa..aa..aa halleluuya

4. Kriisthu laechinappudu aa..aa..aa halleluuya
chaavu mullu thrunchenu aa..aa..aa halleluuya
eallavaari broachunu aa..aa..aa halleluuya
mruthyu vina gelavadhu aa..aa..aa halleluuya

5. yaesu mruthi gelchenu aa..aa..aa halleluuya
maemu kuuda gelthumu aa..aa..aa halleluuya
yaesudundu choatuku aa..aa..aa halleluuya
maemu kuuda boadhumu aa..aa..aa halleluuya

6. Bhuumi naaasambuloa aa..aa..aa halleluuya
yaesu niiku sthoathramu a aa..aa..aa halleluuya
mruthyu samhaara kunda aa..aa..aa halleluuya
niidhe nithya jayamu aa..aa..aa halleluuya$keerthana$),
    ($keerthana$క్రీస్తు ప్రభుని ప్రత్యక్షతలను$keerthana$, $keerthana$Mallela David$keerthana$, $keerthana$Worship$keerthana$, $keerthana$క్రీస్తు ప్రభుని ప్రత్యక్షతలను వివ రించెద వినరే ప్రియులార వాస్తవముగ మరనించి బ్రతికెనని – వసుద లో ప్రకటింపరె యూరూర క్రీస్తు ప్రభుని

1. మరియ మగ్దలేనెకు ప్రద మంబున – మన గురువర్యున్ డగపడియె = తరునీ మనులకు రెండవ మారొక– దర్సనము దయతో నిడియె క్రీస్తు ప్రభుని

2. సీమోనను పేతురును కూడ ద- ర్సించె నతడు మూడవ మారు = ప్రేమ తోడ నిమ్మాయి సిశ్యులకు – ప్రియ మొనరిన్ చె మరొక తీరు క్రీస్తు ప్రభుని

3. తోమా లేని తరునమున పదుగురి – తో వసించె గ్రుహ మున చేరి = తోమ అకు కనపడి అతని సమ్సయము – తొలగి ంచెను ప్రభుడొక సారి క్రీస్తు ప్రభుని

4. సందరంపు దరి నేడుగురికి మ –త్స్యంబులు వింతగ సమకూర్చె = సందర్సి చియు యాకోబునకును – సంతో శము నెంతయు గూర్చె క్రీస్తు ప్రభుని

5. ప్రభుడొక మారే నూరుగురి దా – ప్రత్యక్షుండయ్యెను పేర్మి = నశయ మొసగి అపోస్తలులకు క్రీ- స్తారోహును డయ్యెను గూర్మి క్రీస్తు ప్రభుని

6. హత్య జేయ నేగెడు తార్సీయున – కగపడి రక్షించెను సుమ్ము = మ్రుత్యుంజయు డిప్పుడు మన కాత్మలో – ద్రుశ్యున్ డగు నిది సత్యమ్ము క్రీస్తు ప్రభుని$keerthana$, $keerthana$Kriisthu prabhuni prathyakshathalanu viva rinchedha vinarae priyulaara vaasthavamuga maraninchi brathikenani – vasudha loa prakatimpare yuuruura Kriisthu prabhuni

1. mariya magdhalaeneku pradha mambuna – mana guruvaryun dagapadiye = tharunii manulaku rendava maaroka– dharsanamu dhayathoa nidiye Kriisthu prabhuni

2. siimoananu paethurunu kuuda dha- rsinche nathadu muudava maaru = praema thoada nimmaayi sishyulaku – priya monarin che maroka thiiru Kriisthu prabhuni

3. thoamaa laeni tharunamuna padhuguri – thoa vasinche gruha muna chaeri = thoama aku kanapadi athani samsayamu – tholagi nchenu prabhudoka saari Kriisthu prabhuni

4. sandharampu dhari naeduguriki ma –thsyambulu vinthaga samakuurche = sandharsi chiyu yaakoabunakunu – santhoa shamu nenthayu guurche Kriisthu prabhuni

5. prabhudoka maarae nuuruguri dhaa – prathyakshundayyenu paermi = nashaya mosagi apoasthalulaku krii- sthaaroahunu dayyenu guurmi Kriisthu prabhuni

6. hathya jaeya naegedu thaarsiiyuna – kagapadi rakshinchenu summu = mruthyunjayu dippudu mana kaathmaloa – dhrushyun dagu nidhi sathyammu Kriisthu prabhuni$keerthana$)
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
