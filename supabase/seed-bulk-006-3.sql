-- WorshipVerse bulk seed: 20 traditional Telugu keerthanalu (2026-12-30)
-- Source: UECF Andhra Kraisthava Keerthanalu (English-script edition, Rev. Dr. Samuel Thiparala),
-- Telugu script + Roman transliteration prepared from those pages. NOT christianlyricz.com.
-- Idempotent: inserts only titles not already present for language 'te'. Safe to re-run.
-- Do not run without review. Copyright: traditional hymns; seek UECF/BSI permission before commercial use.

with seed (title, artist, category, lyrics, lyrics_transliteration) as (
  values
    ($keerthana$ఏమాశ్చర్యము ప్రియులారా$keerthana$, $keerthana$Purushotham Chowdhary$keerthana$, $keerthana$Worship$keerthana$, $keerthana$ఎఎమాస్చర్యము ప్రియు లారా – క్రీస్తు మరణము – ప్రేమ జూడరె మనసార ఆ మహాత్ముడు మరణ – మగు రీతి కను గొన్నా – సామాన్యమగు నొక్క – జనుని చందము గాదు ఏఇ మహిని గల పాప జీవుల – పై మహా కృప చూపి నిత్య – క్షేమ మొసగెడు కొరకు బలు శ్రమ – చే మ్రుతుండై నాడు స్వేచ్చను ఎఎమాస్చర్యము ప్రియు

1. కొండ వలె భారమై – లోక పాపములు – దండింప బడె ఘోరమై నిండు భారము క్రింద – నిలుచున్న వేలను – గుండె దిగులున తనువు – నిండె రక్తపు చెమట ఎండుకొని దుక్కములతో నా – తండ్రి యీ పాత్రమును నా కడ – నుండి తొలగించుటకు మనపై – యుండినను చేయమని వేడెఉ ఎఎమాస్చర్యము ప్రియు

2. కడు దుర్మార్గుల చేతను – క్రీస్తుండు పట్టు – వడె తానంతట తాను చెడుగు లెందరు నింద – జేసి మోముపై నుమిసి – వడి ముల్లతో నల్ల – బడిన కిరీటము తడయ కౌదల బెట్టి కరముల – నడుగులను సిలువ నిడి మేకులు – దొడిపి ప్రక్కను రక్త జలములు – దొరగ గుంతము గ్రుచ్చి రహహా ఎఎమాస్చర్యము ప్రియు

3. ఏరు పార్స్యముల నిద్దరి – దొంగల నునిచి – మరనావస్తల బెట్టిరి నిరపరాది ప్రభువు – దురి తాత్ములొనరించు – తరుచు బాదల కోర్చి అరి వారు కరునించి యెరుగ రేమి యొనర్తురో యీ – దురితస్ జీవులు వీరి నోహో – పరమ జనక క్షమించు మని తన – యరుల కొరకై వేడు కొనియెను ఎఎమాస్చర్యము ప్రియు$keerthana$, $keerthana$Eaemaascharyamu priyu laaraa – kriisthu maranamu – praema juudare manasaara aa mahaathmudu marana – magu riithi kanu gonnaa – saamaanyamagu nokka – januni chandhamu gaadhu eii mahini gala paapa jiivula – pai mahaa krupa chuupi nithya – kshaema mosagedu koraku balu srama – chae mruthundai naadu svaechchanu Eaemaascharyamu priyu

1. konda vale bhaaramai – loaka paapamulu – dhandimpa bade ghoaramai nindu bhaaramu krindha – niluchunna vaelanu – gunde dhiguluna thanuvu – ninde rakthapu chemata endukoni dhukkamulathoa naa – thandri yii paathramunu naa kada – nundi tholaginchutaku manapai – yundinanu chaeyamani vaedeu Eaemaascharyamu priyu

2. kadu dhurmaargula chaethanu – kriisthundu pattu – vade thaananthata thaanu chedugu lendharu nindha – jaesi moamupai numisi – vadi mullathoa nalla – badina kiriitamu thadaya kowdhala betti karamula – nadugulanu siluva nidi maekulu – dhodipi prakkanu raktha jalamulu – dhoraga gunthamu gruchchi rahahaa Eaemaascharyamu priyu

3. eiru paarsyamula nidhdhari – dhongala nunichi – maranaavasthala bettiri niraparaadhi prabhuvu – dhuri thaathmulonarinchu – tharuchu baadhala koarchi ari vaaru karuninchi yeruga raemi yonarthuroa yii – dhurithas jiivulu viiri noahoa – parama janaka kshaminchu mani thana – yarula korakai vaedu koniyenu Eaemaascharyamu priyu$keerthana$),
    ($keerthana$అప్పుడర్చకులుప్పొంగిరి$keerthana$, $keerthana$Purushotham Chowdhary$keerthana$, $keerthana$Worship$keerthana$, $keerthana$అపుడర్చ కాదు లుప్పొంగిరి – ప్రభుని – విపరీతముగ చంప సాగిరి కృప మాలినట్టి పా – పపు చిత్త మున నిశ్టు – రపు సిల్వ మానిపై – ప్రభుని వేయుట కొప్పి అపుడర్చ కాదు లుప్పొంగిరి

1. యెరూశలేమను వూరి బైటను – దుక్క – కరమైన కల్వరి మెట్టను పరమ సాదుని సిల్వ – పై బెట్టి తత్పాద – కర మద్యముల మేకు – లరుదుగ దిగ గొట్టి అపుడర్చ కాదు లుప్పొంగిరి

2. చిమె నిమ్మగు మేని రకితము – దాని – నమ్ము వారల కెంతో యుక్తము నెమ్మోము వాడి కెన్ - దమ్ము పూవలె మస్త - కమ్ము వేటులను ర – క్తము జారి కను పట్టె అపుడర్చ కాదు లుప్పొంగిరి

3. గడి దొంగ లిరువురిని పట్టిరి – ప్రభుని – కుడి యెడమలను సిల్వ గొట్టిరి చెడుగు యూదులు పెట్టు – కడు బాదలను మరియ – కొడు కోర్చు కొని వారి – యెడ దయ విడ డయ్యె అపుడర్చ కాదు లుప్పొంగిరి$keerthana$, $keerthana$Apudarcha kaadhu luppongiri – prabhuni – vipariithamuga champa saagiri krupa maalinatti paa – papu chiththa muna nishtu – rapu silva maanipai – prabhuni vaeyuta koppi Apudarcha kaadhu luppongiri

1. yeruushalaemanu vuuri baitanu – dhukka – karamaina kalvari mettanu parama saadhuni silva – pai betti thathpaadha – kara madhyamula maeku – larudhuga dhiga gotti Apudarcha kaadhu luppongiri

2. chime nimmagu maeni rakithamu – dhaani – nammu vaarala kenthoa yukthamu nemmoamu vaadi ken - dhammu puuvale mastha - kammu vaetulanu ra – kthamu jaari kanu patte Apudarcha kaadhu luppongiri

3. gadi dhonga liruvurini pattiri – prabhuni – kudi yedamalanu silva gottiri chedugu yuudhulu pettu – kadu baadhalanu mariya – kodu koarchu koni vaari – yeda dhaya vida dayye Apudarcha kaadhu luppongiri$keerthana$),
    ($keerthana$ఏ పాపమెరుగని ఓ పావన మూర్తి$keerthana$, $keerthana$Erramsetty Dhaaviidhu$keerthana$, $keerthana$Worship$keerthana$, $keerthana$ఏ పప మెరుగని- ఓ పావన మూర్తి- పప విమో చకుండ నా పాలి దైవమా – నా పాపముల కొరకు- ఈ పాట్లు పొంది నావా ఏపపమెరుగని

1. ముల్లతో కిరీటం – అల్లి నీ సిరముపై – జల్లాటమున మొట్తిరా ముళ్ల పోట్లకు సిరము- తల్లడిల్లగ సొమ్మ – సిల్లి పోతివ రక్షకా ఏపపమెరుగని

2. కల్వరి గిరి దనుక సిలువ మోయలేక – కల వరము నొందినావా సిలువ నీతో మోయ – తులు వలు వేరొకని తోడుగా నిచ్చి నారా ఏపపమెరుగని

3. చెడుగు యూడులు పెట్టు – పడరాని పాట్లకు- సుడి వడి నడచినావా కడకు కల్వరి గిరి – కడ కేగి సిలువను గ్రక్కున దించి నావా ఏపపమెరుగని

4. ఆ కాల కర్ములు- భీకరంబుగ నిన్ను ఆ కొయ్య పై నుంచిరా నీ కాలు సేతులు- ఆ కొయ్యకే సూది – మేకులతో గ్రుచ్చి నారా ఏపపమెరుగని

5. పలువిదంబుల శ్రమలు – చెలరేగ తండ్రికిన్ - ఎలుగెట్తి మొర లిడితివా సిలువపై పలుమారు – కలుగు చుండెడి బాద – వలన దాహము ఆయెన ఏపపమెరుగని

6. బల్లి డుండగు బంటు – బల్లెమున నీ ప్రక్క – చిల్లు పడ పొడిచి నాడా ఉల్లోల ముల వలె – నల్ల నీరు ఉబకనగ చల్లారె గద కోపము ఏపపమెరుగని

కట కట పప సన్- కటము బాపుట కింత పటు బా ద నొంది నావా ఎటువంటి దీ ప్రేమ ఎటువంటి దీ సాంత – మెటుల వర్నింతు స్వామి ఏపపమెరుగని$keerthana$, $keerthana$Ae papa merugani- oa paavana muurthi- papa vimoa chakunda naa paali dhaivamaa – naa paapamula koraku- ii paatlu pondhi naavaa Aepapamerugani

1. Mullathoa kiriitam – alli nii siramupai – jallaatamuna motthiraa mulla poatlaku siramu- thalladillaga somma – silli poathiva rakshakaa Aepapamerugani

2. Kaluvari giri dhanuka siluva moayalaeka – kala varamu nondhinaavaa siluva niithoa moaya – thulu valu vaerokani thoadugaa nicchi naaraa Aepapamerugani

3. Chedugu yuudulu pettu – padaraani paatlaku- sudi vadi nadachinaavaa kadaku kalvari giri – kada kaegi siluvanu grakkuna dhinchi naavaa Aepapamerugani

4. Aa kaala karmulu- bhiikarambuga ninnu aa koyya pai nunchiraa nii kaalu saethulu- aa koyyakae suudhi – maekulathoa grucchi naaraa Aepapamerugani

5. Paluvidhambula sramalu – chelaraega thandrikin - elugetthi mora lidithivaa siluvapai palumaaru – kalugu chundedi baadha – valana dhaahamu aayena Aepapamerugani

6. Balli dundagu Bantu – ballemuna nii prakka – chillu pada podichi naadaa ulloala mula vale – nalla niiru ubakanaga challaare gadha koapamu Aepapamerugani

Kata kata papa san- katamu baaputa kintha patu baa dha nondhi naavaa etuvanti dhii praema etuvanti dhii saantha – metula varninthu swami Aepapamerugani$keerthana$),
    ($keerthana$పాపుల యెడ క్రీస్తుని ప్రియమెట్టిదో$keerthana$, $keerthana$Purushoatham Chowdhary$keerthana$, $keerthana$Worship$keerthana$, $keerthana$పాపుల యెడ క్రీ- స్తుని – ప్రియ మెట్టిదో – పరికింపరె క- ల్వరి గిరిపై నాపదలను తన - కీ గతి బెట్టెడు – కా పురుశుల దెస కను గొను క్రుపతో పాపుల యెడ క్రీస్తుని ప్రియ మెట్టిదో

1. యెరూషలేము క – న్యలు కొందరు తన – యెదుట వచ్చి యేడ్చ్కుచు నిలువన్ వరుస నప్పురికి – వచ్చు నాసన గతు లెరుగపలికి వా- రల నోదార్చెను పాపుల యెడ క్రీస్తుని ప్రియ మెట్టిదో

2. సత్రువు లటు తను – చంపుచు నుండగ – మైత్రి చూపె సమ్మతి తోడన్ స్తోత్రము చేసెను – తండ్రీ వీరల – దురిత మెల్ల ఖమి యింపవె యనుచున్ పాపుల యెడ క్రీస్తుని ప్రియ మెట్టిదో

3. తన ప్రక్కను సిలు – వను వేసిన యొక – తస్కరు డించు క వేడు కొనన్ కనికరమున మన – మున బెనగొన ని- చ్చెను మోక్షము తన – తో యుండుటగున్ పాపుల యెడ క్రీస్తుని ప్రియ మెట్టిదో

4. మితి లేని దురిత జీవుల లోపల – మించి యున్న పతి తుల కైనన్ హితముగ మోక్షం బిచ్చుటకై సో- నిత మిచ్చెను నా – మతి కది సాక్షిగా పాపుల యెడ క్రీస్తుని ప్రియ మెట్టిదో$keerthana$, $keerthana$Paapula yeda krii- sthuni – priya mettidhoa – parikimpare ka- lvari giripai naapadhalanu thana - kii gathi bettedu – kaa purushula dhesa kanu gonu krupathoa Paapula yeda kriisthuni priya mettidhoa

1. yeruushalaemu ka – nyalu kondharu thana – yedhuta vachchi yaedchcuchu niluvan varusa nappuriki – vachchu naasana gathu lerugapaliki vaa- rala noadhaarchenu Paapula yeda kriisthuni priya mettidhoa

2. sathruvu latu thanu – champuchu nundaga – maithri chuupe sammathi thoadan sthoathramu chaesenu – thandrii veerala – dhuritha mella khami yimpave yanuchun Paapula yeda kriisthuni priya mettidhoa

3. thana prakkanu silu – vanu vaesina yoka – thaskaru dinchu ka vaedu konan kanikaramuna mana – muna benagona ni- chchenu moakshamu thana – thoa yundutagun Paapula yeda kriisthuni priya mettidhoa

4. mithi laeni dhuritha jiivula loapala – minchi yunna pathi thula kainan hithamuga moaksham bichchutakai soa- nitha michchenu naa – mathi kadhi saakshigaa Paapula yeda kriisthuni priya mettidhoa$keerthana$),
    ($keerthana$చూడరే క్రీస్తుని జూడరే$keerthana$, $keerthana$Purushoatham Chowdhary$keerthana$, $keerthana$Worship$keerthana$, $keerthana$చూడరే క్రీస్తుని జూడరే- నా సఖులారా – చూడరే క్రీస్తుని జూడరే చూడరే నా ముక్తి పదవికి – రేడు యే దస గూడి నాడో చూడరే క్రీస్తుని జూడరే-

1. మించి పొంతి పిలాతు సత్య మొ- క్కించు కైన తలంప కక్కట – వంచనను కొట్టించి యూదుల మంచి తనమే కోరి అప్ప – గించెనా – మేలు గ – నించెనా ఏతని గాంచి భక్తు లెట్లు స- హించిరో పరికించి మీరిది చూడరే క్రీస్తుని జూడరే-

2. మంటికిని ఆకాసమునకును – మద్యమున వ్రేలాడు చుండగ – నంట గొట్టగ సిలువ మ్రాని – కప్పగించుట కొరకు నిన్ను – గాంచెనా – ఏది మది – నెంచెనా హా నా కంట నే నిటు వంటి ఆపద – గంటి ప్రానము లుండునే ఏక చూడరే క్రీస్తుని జూడరే-

3. వూటగా రక్తంబు కారుచు – నుండ బల్లెపు ప్రక్క పోటు – మాటి మాటికి జూడ దుక్కము – మరలునే తల మీద ముళ్ల కి- రీటమా – ఏతనికి వాటమా యూదులు – మోటులై బాహాటమున నీ – పాటులను గాటముగ జేసిరి చూడరే క్రీస్తుని జూడరే-$keerthana$, $keerthana$Chuudarae kriisthuni juudarae- naa sakhulaaraa – chuudarae kriisthuni juudarae chuudarae naa mukthi padhaviki – raedu yae dhasa guudi naadoa Chuudarae kriisthuni juudarae-

1. minchi ponthi pilaathu sathya mo- kkinchu kaina thalampa kakkata – vanchananu kottinchi yuudhula manchi thanamae koari appa – ginchenaa – maelu ga – ninchenaa eithani gaanchi bhakthu letlu sa- hinchiroa parikinchi miiridhi Chuudarae kriisthuni juudarae-

2. mantikini aakaasamunakunu – madhyamuna vraelaadu chundaga – nanta gottaga siluva mraani – kappaginchuta koraku ninnu – gaanchenaa – eidhi madhi – nenchenaa haa naa kanta nae nitu vanti aapadha – ganti praanamu lundunae eika Chuudarae kriisthuni juudarae-

3. vuutagaa rakthambu kaaruchu – nunda ballepu prakka poatu – maati maatiki juuda dhukkamu – maralunae thala miidha mulla ki- riitamaa – eithaniki vaatamaa yuudhulu – moatulai baahaatamuna nii – paatulanu gaatamuga jaesiri Chuudarae kriisthuni juudarae-$keerthana$),
    ($keerthana$వందనం నీకే వందనం$keerthana$, $keerthana$Raavuri Dhaaviidhu$keerthana$, $keerthana$Worship$keerthana$, $keerthana$వందనం నీకే వందనం – పరిసుద్ద సిరమా – వందనం – నీకే – వందనం వందనంబొనరింతు నీ దౌ – అంద మగు ఘన నామ మునకె వందనం నీకే వందనం

1. సుందరుండ నీ సిరసు హేలన – పొందె ముండ్ల కిరీట ముంచగ – ఎందు చూచిన రక్త బిందులు – చిందు చుండెడి గాయములతో మోము కుందెనా ఏకనే నెందు పోవక నిన్ను కొలిచెద – అందముగ మహిమా ప్రభావా వందనం నీకే వందనం

2. భీకరుడ నీ యెదుట సర్వ – లోకములు వనికెడు ఘన ముఖ – మే కరనిన్ ఉమి వేయ బడియె వి – కార రూపము నొంది కందెను – శ్రికర – శ్రీ సు – భాకరా నే నీ ముఖ ప్రఖాసము పాడు చేసితిన్ – ఓ కరున భస్కర క్షమించుము వందనం నీకే వందనం

3. మించు నీ ముఖ లక్షనము లహ – మంచి పెదవుల రంగు చూడగ – కొంచెమై నను కను పడక క్రు – సించి దౌడలు క్రుంగి పోవుట – నెంచగా నాలో – చించ గా ఆ నీ – అంచితపు బల సౌర్యములు హ – రించి పోయెను మరణ బలమున వందనం నీకే వందనం

4. సిలువ యెదుటను ఏపుడు నేనిక – నిలిచి నిను ప్రార్దిన్ తు ప్రభువా – ఖలుడ నని నను త్రోయకుము నే – నలసి సొలసిన నిన్ను విడువక – పిలిచెద – నిన్నే కొలిచెద నీ తల బలిమి చావున వాల్చగను నా - యేసు నిను చేతులతొ నాపెద వందనం నీకే వందనం

5. నిన్ను నే కొని యాడుటకు నిపు – డున్న భాశలు చాల విక ని – న్నెటుల నే నుతి యింతునో హో – సన్న రక్షక ప్రోవు నన్నెడ బాయకు – ఖిన్నుని – చేయకు నా కొర – కిన్ని బాదల నొందితివి నా – యన్న నా జీవంబు నీదే వందనం నీకే వందనం

6. మరణ దినమున భయపడి నీ – కొర కెదురు చూడగ క్రుపతో వర బలుండా నా విరోదుని – కరకు సరముల త్రుంచ రావె - సూరుడా – దేవ కు – మారుడా అటు నీ – మరణ రూపము సిలువపై నా – తరునమున చూపుము యెహోవా వందనం నీకే వందనం$keerthana$, $keerthana$Vandhanam niikae vandhanam – parisudhdha siramaa – vandhanam – niikae – vandhanam vandhanambonarinthu nii dhou – andha magu ghana naama munake Vandhanam niikae vandhanam

1. sundharunda nii sirasu haelana – pondhe mundla kiriita munchaga – eandhu chuuchina raktha bindhulu – chindhu chundedi gaayamulathoa moamu kundhenaa eikanae nendhu poavaka ninnu kolichedha – andhamuga mahimaa prabhaavaa Vandhanam niikae vandhanam

2. bhiikaruda nii yedhuta sarva – loakamulu vanikedu ghana mukha – mae karanin umi vaeya badiye vi – kaara ruupamu nondhi kandhenu – srikara – srii su – bhaakaraa nae nii mukha prakhaasamu paadu chaesithin – oa karuna bhaskara kshaminchumu Vandhanam niikae vandhanam

3. minchu nii mukha lakshanamu laha – manchi pedhavula rangu chuudaga – konchemai nanu kanu padaka kru – sinchi dhoudalu krungi poavuta – nenchagaa naaloa – chincha gaa aa nii – anchithapu bala souryamulu ha – rinchi poayenu marana balamuna Vandhanam niikae vandhanam

4. siluva yedhutanu eipudu naenika – nilichi ninu praardhin thu prabhuvaa – khaluda nani nanu throayakumu nae – nalasi solasina ninnu viduvaka – pilichedha – ninnae kolichedha nii thala balimi chaavuna vaalchaganu naa - yaesu ninu chaethulatho naapedha Vandhanam niikae vandhanam

5. ninnu nae koni yaadutaku nipu – dunna bhaashalu chaala vika ni – nnetula nae nuthi yinthunoa hoa – sanna rakshaka proavu nanneda baayaku – khinnuni – chaeyaku naa kora – kinni baadhala nondhithivi naa – yanna naa jiivambu niidhae Vandhanam niikae vandhanam

6. marana dhinamuna bhayapadi nii – kora kedhuru chuudaga krupathoa vara balundaa naa viroadhuni – karaku saramula thruncha raave - suurudaa – dhaeva ku – maarudaa atu nii – marana ruupamu siluvapai naa – tharunamuna chuupumu yohoavaa Vandhanam niikae vandhanam$keerthana$),
    ($keerthana$ఆహా ఎంతటి శ్రమలన్ పొందితి$keerthana$, $keerthana$Kothapalli John$keerthana$, $keerthana$Worship$keerthana$, $keerthana$ఆహా యెంతటి శ్రమలన్ పొందితి – వయ్యో – దాహ మాయెను నీకు సిల్వపై ద్రోహులందరు గూడి రయ్యయ్యో – నీదు – దేహంబు బాదించి రయ్యయ్యో ఆహా

1. దుశ్కర్ములకు అప్పగించెనా – యూదా – యిస్కరి యోత్ అనెడి సిశ్యుడు తస్కరించిన వాని భంగిన నిన్ను – నిశ్కారనము గాను పట్టిరా ఆహా

2. కలుశాత్ములందరు గూడిరా – నిన్ను – పలు విదంబుల హింస పెట్టిరా తలపై ముళ్ల కిరీటముంచి ఆ – సిలువ నీ తోనే మోయించిరా ఆహా

3. కాలు సేతుల యందు వారలు – ఏనుప – చీలల దిగ గొట్టి రయ్యయ్యో జాలి – సుమంతైన చూపక – వారు – గేలి చేయుచు బాద పెట్టిరా ఆహా

4. బాద తగ్గింప రానువ వారలు – నీకు చేదు ద్రాక్షా రసము నివ్వగా నీదు మనస్సు దాని నొల్లక గొప్ప - వేదనలను భరియించ్నే ఆహా$keerthana$, $keerthana$Aahaa yenthati sramalan pondhithi – vayyoa – dhaaha maayenu niiku silvapai dhroahulandharu guudi rayyayyoa – niidhu – dhaehambu baadhinchi rayyayyoa Aahaa

1. dhushkarmulaku appaginchenaa – yuudhaa – yiskari yoath anedi sishyudu thaskarinchina vaani bhangina ninnu – nishkaaranamu gaanu pattiraa Aahaa

2. kalushaathmulandharu guudiraa – ninnu – palu vidhambula himsa pettiraa thalapai mulla kiriitamunchi aa – siluva nii thoanae moayinchiraa Aahaa

3. kaalu saethula yandhu vaaralu – einupa – chiilala dhiga gotti rayyayyoa jaali – sumanthaina chuupaka – vaaru – gaeli chaeyuchu baadha pettiraa Aahaa

4. baadha thaggimpa raanuva vaaralu – niiku chaedhu dhraakshaa rasamu nivvagaa niidhu manassu dhaani nollaka goppa - vaedhanalanu bhariyinchnae Aahaa$keerthana$),
    ($keerthana$ఎంతో వింత ఎంతో చింత$keerthana$, $keerthana$Andhra Kraisthava Keerthanalu$keerthana$, $keerthana$Worship$keerthana$, $keerthana$ఎంతో వింత యెంతో చింత - యేసు నాద మరణ మంత పంతముతో చేసి రంత – సొంత ప్రజలు స్వామి నంత ఎంతో వింత యెంతో చింత

1. పట్టి కట్టి నెట్టి కొట్టి – తిట్టి రేసు నాదు నకటా అట్టి శ్రమల నొంది పలుక – డాయె యేసు స్వామి నాడు ఎంతో వింత యెంతో చింత

2. మొయ్య లేని మ్రాను నొకటి – మోపి రేసు వీపు పైని మొయ్య లేక మ్రాని తోడ - మూర్చ పోయె నేసు తండ్రి ఎంతో వింత యెంతో చింత

3. కొయ్య పై నాసయ్యన్ బెట్టి – కాలు సేతులలో చీలల్ కటిను లంత కూడి కొట్టిరి - ఘోరముగ క్రీస్తేసున్ పట్టి ఎంతో వింత యెంతో చింత

4. దాహము గొన చేదు చిరక - త్రావ నిడిరి ద్రోహు లకటా దాత్రి ప్రజల బాద కోర్చి – దన్యుడా దివి కేగె నహాహా ఎంతో వింత యెంతో చింత

5. బల్లెముతో ప్రక్కన్ పొడవన్ – పారె నీరు రక్త మహాహ ఏరై పారె యేసు రక్త – మెల్ల ప్రజల కెలమి నొసంగు ఎంతో వింత యెంతో చింత$keerthana$, $keerthana$Eanthoa vintha yenthoa chintha - yaesu naadha marana mantha panthamuthoa chaesi rantha – sontha prajalu swami nantha Eanthoa vintha yenthoa chintha

1. Patti katti netti kotti – thitti raesu naadhu nakataa atti sramala nondhi paluka – daaye yaesu swami naadu Eanthoa vintha yenthoa chintha

2. Moyya laeni mraanu nokati – moapi raesu viipu paini moyya laeka mraani thoada - muurcha poaye naesu thandri Eanthoa vintha yenthoa chintha

3. Koyya pai naasayyan betti – kaalu saethulaloa chiilal katinu lantha kuudi kottiri - ghoaramuga kriisthaesun patti Eanthoa vintha yenthoa chintha

4. Dhaahamu gona chaedhu chiraka - thraava nidiri dhroahu lakataa dhaathri prajala baadha koarchi – dhanyudaa dhivi kaege nahaahaa Eanthoa vintha yenthoa chintha

5. Ballemuthoa prakkan podavan – paare niiru raktha mahaaha aerai paare yaesu raktha – mella prajala kelami nosangu Eanthoa vintha yenthoa chintha$keerthana$),
    ($keerthana$ఐదు గాయములొందినావా$keerthana$, $keerthana$Bethala John$keerthana$, $keerthana$Worship$keerthana$, $keerthana$ఐదు గాయము లొందినావా – నా కొరకైదుఇ గాయము లొంది నావా ఐదు గాయముల నా – ఆత్మా తలంప నా కారాట మెచ్చినదే – నీ – మైదీగె నావంటి – మ్యర్తుల పాల్జేసి- మరణ మొందితివి గదే ఐదు గాయము

1. గారమైన నీ స – రీర రక్త మిలను – దారయై కారినదా – నా నేరమా యయ్యది భారమై నీ పైని – ఘోరమై యెరిగినద ఐదు గాయము

2. అందమౌ నీ తనువు – కంది రక్త్ స్వేద – బిందువు లై రాలెనే– యీ చంద మూహింప నా డెందమ్ము భీతిచే – గొందలమై తూలెనే ఐదు గాయము

3. ఎల్ల పాపము మోయు – అల్ల దేవుని గొర్రె – పిల్లవు నీవే గదా – నా వల్ల నీ కింత – యల్లట పుట్టెనే – చెల్ల తాలునే నా యెద ఐదు గాయము

4. భంగ మౌనట్టి దు – శ్పాపుల గావ నీ – ప్రాన మర్పించితివా – యీ సంగతి జూడ నీ – సాహస మింక నే – భంగి నీ జగతి మరవ ఐదు గాయము

5. ఆయాసమైన నీ – ఆపద లెల్ల నే – నాలోచింపగ నాత్మలో – నెడ బాయక తద్దివ్య – పాద సరోజముల్ – భాసిల్లు నా ఆత్మలో ఐదు గాయము

6. తల్లి కైన మరి – తండ్రి కైన నన్న – తమ్ముల కైనా లేదే – కన్న పిల్లల కైన నీ – ప్రేమ పోల్చుద - మన్న – ఫ్రుద్విలో గాన రాదే ఐదు గాయము

7. ఏఇ ప్రీతి నీ యోర్మి – నీ మహత్యంబిల – నెవ్వ రూహింతు రొగి – నో హో ప్రభు వా తద్ద – యోత్మట గాంబీర్య – మూహింప నీ కే తగు ఐదు గాయము$keerthana$, $keerthana$Aidhu gaayamu londhinaavaa – naa korakaidhui gaayamu londhi naavaa aidhu gaayamula naa – aathmaa thalampa naa kaaraata mechchinadhae – nii – maidhiige naavanti – myarthula paaljaesi- marana mondhithivi gadhae Aidhu gaayamu

1. Gaaramaina nii sa – riira raktha milanu – dhaarayai kaarinadhaa – naa naeramaa yayyadhi bhaaramai nii paini – ghoaramai yeriginadha Aidhu gaayamu

2. andhamou nii thanuvu – kandhi rakth swaedha – bindhuvu lai raalenae– yii chandha muuhimpa naa dendhammu bhiithichae – gondhalamai thuulenae Aidhu gaayamu

3. Ealla paapamu moayu – alla dhaevuni gorre – pillavu niivae gadhaa – naa valla nii kintha – yallata puttenae – chella thaalunae naa yedha Aidhu gaayamu

4. Bhanga mounatti dhu – shpaapula gaava nii – praana marpinchithivaa – yii sangathi juuda nii – saahasa minka nae – bhangi nii jagathi marava Aidhu gaayamu

5. aayaasamaina nii – aapadha lella nae – naaloachimpaga naathmaloa – neda baayaka thadhdhivya – paadha saroajamul – bhaasillu naa aathmaloa Aidhu gaayamu

6. thalli kaina mari – thandri kaina nanna – thammula kainaa laedhae – kanna pillala kaina nii – praema poalchudha - manna – phrudhviloa gaana raadhae Aidhu gaayamu

7. Eii priithi nii yoarmi – nii mahathyambila – nevva ruuhinthu rogi – noa hoa prabhu vaa thadhdha – yoathmata gaambiirya – muuhimpa nii kae thagu Aidhu gaayamu$keerthana$),
    ($keerthana$చూడరే సిలువను వ్రేలాడు యేసయ్యను$keerthana$, $keerthana$Ongoalu Abrahamu$keerthana$, $keerthana$Worship$keerthana$, $keerthana$చూడరే సిలువను వ్రే – లాడు యేసయ్యను పాడు లోకంబునకై – గోడు ఎందె గదా చూడరే సిలువను

1. నా చేతలు చేసినట్టి - దోశములే గదా నా రాజు చేతులలో ఘోరంపు చీలలు చూడరే సిలువను

2. దురితంపు తలపులే – పరమ గురుని సిరము పై నెనరు లేక మొత్తెనయ్యో – ముండ్ల కిరీటమై చూడరే సిలువను

3. పరుగెత్తి పాదములు – చేసిన పాపంబులు – పరమ రక్షకుని – పాదము లలో మేకులు చూడరే సిలువను

4. పాపేచ్చ తోడ గూడు – నాదు చెడ్డర్ పడకలే పరమ గురుని ప్రక్క లోని – బల్లెంపు పోటులు చూడరే సిలువను$keerthana$, $keerthana$Chuudarae siluvanu vrae – laadu yaesayyanu paadu loakambunakai – goadu endhe gadhaa Chuudarae siluvanu

1. Naa chaethalu chaesinatti - dhoashamulae gadhaa naa raaju chaethulaloa ghoarampu chiilalu Chuudarae siluvanu

2. Dhurithampu thalapulae – parama guruni siramu pai nenaru laeka moththenayyoa – mundla kiriitamai Chuudarae siluvanu

3. Parugeththi paadhamulu – chaesina paapambulu – parama rakshakuni – paadhamu laloa maekulu Chuudarae siluvanu

4. paapaechcha thoada guudu – naadhu cheddar padakalae parama guruni prakka loani – ballempu poatulu Chuudarae siluvanu$keerthana$),
    ($keerthana$యేసునాధుని సిలువపైని$keerthana$, $keerthana$Jutika Dhaaviidhu$keerthana$, $keerthana$Worship$keerthana$, $keerthana$యేసునాదుని సిలువపైని – వేసి శ్రమలు పొందించినది నా – దోశమే – దుస్సహ- వాసమే యేసునాదుని సిలువపైని

1. కంటక కిరీట మౌదల – నంట గొట్టించినది నా చెడు – తలంపులే – పాపపు పలుకులే యేసునాదుని సిలువపైని

2. మ్రుదు కరంబుల మేకులందింపి – నది తలంప నా హస్త క్రుత కా – ర్యంబులే దుశ్ - కర్మంబులే యేసునాదుని సిలువపైని

3. పాద యుగమున నాటి చీలలు – బాద నొందించినది నా చెడు – నడకలే- దోసపు - పడకలే యేసునాదుని సిలువపైని

4. దాహముంగొన చేదు చిరకను – త్రావ తలచినది మదు పానా – సక్తియే – అందను రక్తియే యేసునాదుని సిలువపైని

5. హెచ్చుగ లోహిత పతనముగ - గ్రుచ్చిన కుంతంబు నా పా – పేచ్చలే - హ్రుదయద్రేచ్చలే యేసునాదుని సిలువపైని

6. పావన గాత్రంబు క్షతమయ - మై వెతల పాల్జేసినది నా – దేహమే – అఘసం - దోహమే యేసునాదుని సిలువపైని

7. దీని గని నా మాన సాబ్దము – లోని కలుశము దూర పర్చక – నడుతునా – దారుని – గడుతునా యేసునాదుని సిలువపైని$keerthana$, $keerthana$Yaesunaadhuni siluvapaini – vaesi sramalu pondhinchinadhi naa – dhoashamae – dhussaha- vaasamae Yaesunaadhuni siluvapaini

1. kantaka kiriita moudhala – nanta gottinchinadhi naa chedu – thalampulae – paapapu palukulae Yaesunaadhuni siluvapaini

2. mrudhu karambula maekulandhimpi – nadhi thalampa naa hastha krutha kaa – ryambulae dhush - karmambulae Yaesunaadhuni siluvapaini

3. paadha yugamuna naati chiilalu – baadha nondhinchinadhi naa chedu – nadakalae- dhoasapu - padakalae Yaesunaadhuni siluvapaini

4. dhaahamungona chaedhu chirakanu – thraava thalachinadhi madhu paanaa – sakthiyae – andhanu rakthiyae Yaesunaadhuni siluvapaini

5. hechchuga loahitha pathanamuga - gruchchina kunthambu naa paa – paechchalae - hrudhayadhraechchalae Yaesunaadhuni siluvapaini

6. paavana gaathrambu kshathamaya - mai vethala paaljaesinadhi naa – dhaehamae – aghasam - dhoahamae Yaesunaadhuni siluvapaini

7. dhiini gani naa maana saabdhamu – loani kalushamu dhuura parchaka – naduthunaa – dhaaruni – gaduthunaa Yaesunaadhuni siluvapaini$keerthana$),
    ($keerthana$ఎన్నడు గాంచెదమో యేసుని$keerthana$, $keerthana$Gollapalli Nathaniel$keerthana$, $keerthana$Worship$keerthana$, $keerthana$ఎన్నడు గాంచెదమో- యేసుని - నెన్నడు గాంచెద మో యెన్నడు చూతుము – కన్నె కుమారుని – సన్నుతి చేయుచును ఎన్నడు గాంచెదమో

1. అందుల గాచె నంట - యెహోవా – నదను డిత డౌనట పొందుగ పాపాత్ముల కొర – కై తన – ప్రానము విడచెనట ఎన్నడు గాంచెదమో

2. వేసిరి సిలువనట – క్రీస్తుని – చేసిరి హేలనట డాసిరి యూదులట - బల్లెము - దూసిరి ప్రక్కనట ఎన్నడు గాంచెదమో

3. చిందెను రక్త మట – పరమ – సందులు దెల్పె నంట నిందల కోర్చె నట – మన దగు – నేరము గాచెనట ఎన్నడు గాంచెదమో

4. ఆపద కోర్చెనట – పాపపు – మోపులు మోసెనట కోపము మాంపె నట – యెహోవా – కొడుకై వెలసెనట ఎన్నడు గాంచెదమో

అక్షయు డితడె నట- జగతికి – రక్షకు డాయెనట దీక్ శగ నమ్మిన నరులన్- దరికి ని – రీక్షన దేవుడట ఎన్నడు గాంచెదమో$keerthana$, $keerthana$Eannadu gaanchedhamoa- yaesuni - nennadu gaanchedha moa yennadu chuuthumu – kanne kumaaruni – sannuthi chaeyuchunu Eannadu gaanchedhamoa

1. Andhula gaache nanta - yohoavaa – nadhanu ditha dounata pondhuga paapaathmula kora – kai thana – praanamu vidachenata Eannadu gaanchedhamoa

2. Vaesiri siluvanata – kriisthuni – chaesiri haelanata daasiri yuudhulata - ballemu - dhuusiri prakkanata Eannadu gaanchedhamoa

3. Chindhenu raktha mata – parama – sandhulu dhelpe nanta nindhala koarche nata – mana dhagu – naeramu gaachenata Eannadu gaanchedhamoa

4. aapadha koarchenata – paapapu – moapulu moasenata koapamu maanpe nata – yohoavaa – kodukai velasenata Eannadu gaanchedhamoa

Akshayu dithade nata- jagathiki – rakshaku daayenata dhiik shaga nammina narulan- dhariki ni – riikshana dhaevudata Eannadu gaanchedhamoa$keerthana$),
    ($keerthana$ఆహా మహాత్మా హా శరణ్యా$keerthana$, $keerthana$Panthagaani Paradesi$keerthana$, $keerthana$Worship$keerthana$, $keerthana$ఆహా మహట్మ హా సరన్యా – హా విమోచకా ద్రోహ రహిత చంపె నిను నా – దోశమే గదా ఆహా మహట్మ హా సరన్యా

1. "వీరలను క్షమించు తండ్రి నేర రేమియున్” కోరి తిటుల నిన్ను చంపు క్రూర జనులకై ఆహా మహట్మ హా సరన్యా

2. “ నీవు నాతో పరదైసున – నేడె యుందువు” పావనుండ యిట్లు పలికి – పాపి గాచిత్ ఆహా మహట్మ హా సరన్యా

3. “ అమ్మా! నీ సుతుడటంచు” మరి – యమ్మతో బలికి క్రమ్మర “నీ జనని” యంచు – కర్త నుడివిత్ ఆహా మహట్మ హా సరన్యా

4. “నా దేవ దేవ యేమి విడ – నాడితి” వనుచు శ్రీ దేవ సుత పలికి తివి శ్రమ – చెప్ప సఖ్యమా ఆహా మహట్మ హా సరన్యా

5. “దప్పి గొను చున్నాన్’ అటంచు – చెప్పితివి గద యిప్పగిదిని బాద నొందన్ – ఏమి నీకు హా ఆహా మహట్మ హా సరన్యా

6. శ్రమ ప్రమాదములను గొప్ప – సబ్ద మెత్తి హా “సమాప్తమైనద” ంచు తెలిపి – సమసితివి గదా ఆహా మహట్మ హా సరన్యా

7. “అప్ప గింతు తండ్రి నీకు – నాత్మ” నంచును గొప్ప ఆర్భాటంబు చేసి – కూలి పోతివా ఆహా మహట్మ హా సరన్యా$keerthana$, $keerthana$Aahaa mahatma haa saranyaa – haa vimoachakaa dhroaha rahitha champe ninu naa – dhoashamae gadhaa Aahaa mahatma haa saranyaa

1. "Viiralanu kshaminchu thandri naera raemiyun” koari thitula ninnu champu kruura janulakai Aahaa mahatma haa saranyaa

2. “ Niivu naathoa paradhaisuna – naede yundhuvu” paavanunda yitlu paliki – paapi gaachith Aahaa mahatma haa saranyaa

3. “ Ammaa! nii suthudatanchu” mari – yammathoa baliki krammara “Nii janani” yanchu – kartha nudivith Aahaa mahatma haa saranyaa

4. “Naa dhaeva dhaeva yaemi vida – naadithi” vanuchu sree dhaeva sutha paliki thivi srama – cheppa sakhyamaa Aahaa mahatma haa saranyaa

5. “Dhappi gonu chunnaan’ atanchu – cheppithivi gadha yippagidhini baadha nondhan – aemi niiku haa Aahaa mahatma haa saranyaa

6. Srama pramaadhamulanu goppa – sabdha meththi haa “Samaapthamainadha” nchu thelipi – samasithivi gadhaa Aahaa mahatma haa saranyaa

7. “Appa ginthu thandri niiku – naathma” nanchunu goppa aarbhaatambu chaesi – kuuli poathivaa Aahaa mahatma haa saranyaa$keerthana$),
    ($keerthana$అయ్యో నాదగు ఘోర పాపము గదా$keerthana$, $keerthana$Yedhu Daniel$keerthana$, $keerthana$Worship$keerthana$, $keerthana$అయ్యో నాదగు ఘోర పాపము గదా – భారమై నీ పై నొరిగె నెయ్యము వీడి మెస్సయ్యా నిన్ సిలువ - కొయ్యపైని గొరత లప్పగించిన అయ్యో

1. నిరతము దూతానీక మూడిగము– నెరపు చుండ తండ్రి ప్రజ్న నుండియు నిరు పమాన సౌఖ్యముల తేలు నిను – పరము నుండి క్రిందికి దిగి లాగిన అయ్యో

2. కోరి నిన్ను కడు పార గనియు కను – లార చూచు కొన నేర నట్టి అల మేరి గర్భమున దూయ బడిన కడు – ఘోర మైన ఖడ్గంబు నిజముగ అయ్యో

3. మొయ్య రాని పెను కొయ్య నొండు నీ మూపునైన భారముగ మోపి రయ్యయ్యో ఏంత బాద సల్పినదియూ దయ్య వాసులెంత వాసు లెంత మాత్రమును గారు అయ్యో

4. కోలలచే ఎన్నెన్నొ పెట్లు పెను – కోల గాక ఎన్నెన్నొ తిట్లు కృప మాలి నీదు వదనమ్ము పై నుమియ - నేల ఏంత కోపంబు రాదు నిజము అయ్యో

5. ముండ్ల తోడ మకుట మొక్క టల్లి కడు – మూర్ఖత నీ తల పైని పెట్టి నీ కండ్ల కొక్క గంత గడ - గండు పెట్ట కారనము నిజముగా అయ్యో

6. ఏఇవు ప్రానమును నీవిగ నొసగ - ఏఇటె తోడ ప్రక్కను పొడచుట హా భావ మందు తలపోసి చూడ నల – బంటు గాదు బల్లెంబు గాదు నిజం అయ్యో$keerthana$, $keerthana$Ayyoa naadhagu ghoara paapamu gadhaa – bhaaramai nii pai norige neyyamu viidi messayyaa nin siluva - koyyapaini goratha lappaginchina Ayyoa

1. nirathamu dhuuthaaniika muudigamu– nerapu chunda thandri prajna nundiyu niru pamaana sowkhyamula thaelu ninu – paramu nundi krindhiki dhigi laagina Ayyoa

2. koari ninnu kadu paara ganiyu kanu – laara chuuchu kona naera natti ala maeri garbhamuna dhuuya badina kadu – ghoara maina khadgambu nijamuga Ayyoa

3. moyya raani penu koyya nondu nii muupunaina bhaaramuga moapi rayyayyoa eintha baadha salpinadhiyuu dhayya vaasulentha vaasu lentha maathramunu gaaru Ayyoa

4. koalalachae eannenno petlu penu – koala gaaka eannenno thitlu krupa maali niidhu vadhanammu pai numiya - naela eintha koapambu raadhu nijamu Ayyoa

5. mundla thoada makuta mokka talli kadu – muurkhatha nii thala paini petti nii kandla kokka gantha gada - gandu petta kaaranamu nijamugaa Ayyoa

6. eiivu praanamunu niiviga nosaga - eiite thoada prakkanu podachuta haa bhaava mandhu thalapoasi chuuda nala – bantu gaadhu ballembu gaadhu nijam Ayyoa$keerthana$),
    ($keerthana$సిలువే నా శరణాయెనురా$keerthana$, $keerthana$Chetty Bhanumurthy$keerthana$, $keerthana$Worship$keerthana$, $keerthana$సిలువే నా సరనాయెను రా – నీ – సిలువే నా స్సరనాయెను రా సిలువ యందే ముక్తి బలము - చూచితి రా సిలువే నా సరనాయెను రా

1. సిలువను వ్రాలి యేసు – పలికిన పలుకులందు విలువ లేని ప్రేమామ్రుతము గ్రోలితిరాఅ సిలువే నా సరనాయెను రా

2. సిలువను చూచు కొలది – సిల సమానమైన మనసు నలిగి కరిగి నీ రగు చున్నది రాఅ సిలువే నా సరనాయెను రా

3. సిలువను తరచి తరచితి – విలువ కందగ రాని నీ కృప కలుశ మెల్లను బాపగ చాలును రా సిలువే నా సరనాయెను రా

4. పలు విద పలము లరసి – ఫలిత మేమి గాన లేక సిలువ యెదుటను నిలచి నాడనురా సిలువే నా సరనాయెను రా

5. సరను యేసు సరను సరను – సరను సరను నా ప్రభువా దురిత దూరుడ నీ దరి జేరితి రా సిలువే నా సరనాయెను రా$keerthana$, $keerthana$Siluvae naa saranaayenu raa – nii – siluvae naa ssaranaayenu raa siluva yandhae mukthi balamu - chuuchithi raa Siluvae naa saranaayenu raa

1. siluvanu vraali yaesu – palikina palukulandhu viluva laeni praemaamruthamu groalithiraaa Siluvae naa saranaayenu raa

2. siluvanu chuuchu koladhi – sila samaanamaina manasu naligi karigi nii ragu chunnadhi raaa Siluvae naa saranaayenu raa

3. siluvanu tharachi tharachithi – viluva kandhaga raani nii krupa kalusha mellanu baapaga chaalunu raa Siluvae naa saranaayenu raa

4. palu vidha palamu larasi – phalitha maemi gaana laeka siluva yedhutanu nilachi naadanuraa Siluvae naa saranaayenu raa

5. saranu yaesu saranu saranu – saranu saranu naa prabhuvaa dhuritha dhuuruda nii dhari jaerithi raa Siluvae naa saranaayenu raa$keerthana$),
    ($keerthana$సిరులెల్ల వృధ కాగా$keerthana$, $keerthana$William Dason$keerthana$, $keerthana$Worship$keerthana$, $keerthana$సిరులెల్ల వ్రుద కాగ – పరికించి నాకున్న – గురువము తిరస్క రింతున్ వెర మహిమ రారాజు - మరనాద్భుత పు సిలువన్ - అరయు చున్నట్టి వేలన్ - ముఖ్యములైన సిరులెల్ల వ్రుద కాగ

1. ఓ కర్త నా దేవు – డౌ క్రీస్తు మ్రుతి యందు - గాక మరి మురియ నీయకు ప్రాకట భ్రమ కారి – వ్యర్ద్ వస్తువులను – ప్రభుని రక్తంబు కొరకై - త్యుజించెదను సిరులెల్ల వ్రుద కాగ

2. చారు మస్తక హస్త – పాదముల వలన వి- చారంబు దయయు కలసి సారె ప్రవహించు చున్నది చూడు మెపు డిట్టి – దారి గలదా ముల్లు – తగు కిరీటంబౌన సిరులెల్ల వ్రుద కాగ

3. వాని నిజ రక్తంబు – వస్త్రంబు వలె సిలువ – పై నతని తనువు కప్పె ఐననేనీ లోక - మంతటికి మ్రుతుడ నై - తిని నా కీ లోకము మ్రుతంబయ్యెర్ సిరులెల్ల వ్రుద కాగ$keerthana$, $keerthana$Sirulella vrudha kaaga – parikinchi naakunna – guruvamu thiraska rinthun vera mahima raaraaju - maranaadhbhutha pu siluvan - arayu chunnatti vaelan - mukhyamulaina Sirulella vrudha kaaga

1. oa kartha naa dhaevu – dow kriisthu mruthi yandhu - gaaka mari muriya niiyaku praakata bhrama kaari – vyardh vasthuvulanu – prabhuni rakthambu korakai - thyujinchedhanu Sirulella vrudha kaaga

2. chaaru masthaka hastha – paadhamula valana vi- chaarambu dhayayu kalasi saare pravahinchu chunnadhi chuudu mepu ditti – dhaari galadhaa mullu – thagu kiriitambowna Sirulella vrudha kaaga

3. vaani nija rakthambu – vasthrambu vale siluva – pai nathani thanuvu kappe ainanaenii loaka - manthatiki mruthuda nai - thini naa kii loakamu mruthambayyer Sirulella vrudha kaaga$keerthana$),
    ($keerthana$చెదియలు గుంపు గూడిరి$keerthana$, $keerthana$Andhra Kraisthava Keerthanalu$keerthana$, $keerthana$Worship$keerthana$, $keerthana$చేదియలు గుంపు గూడిరి – క్రీస్తు జాడ గని తాల్మి నీడిరి ఆడికల నోర్చి నేడు మన పాలి – వాడు సిలువను – న్నాడు గదె యనుచు చేడియలు

1. వారి మొగములు వాడెను – యేసు – వారి వెత లెల్ల చూడను నీరు ద్రుక్సర - సీరుహము లందు – జార తమ కొన – గోరులను మీటి చేడియలు

2. రొమ్ములను చేతులుంచుచు – చింత క్రమ్మి నిట్టూర్పు లిచ్చుచు కొమ్మలట నిల్పు - బ్పొమ్మనల చేశ్ట – లిమ్ము చెడి యబ్బు – రమ్ముతో నిల్చి చేడియలు$keerthana$, $keerthana$chaedhiyalu gumpu guudiri – kriisthu jaada gani thaalmi niidiri aadikala noarchi naedu mana paali – vaadu siluvanu – nnaadu gadhe yanuchu Chaediyalu

1. vaari mogamulu vaadenu – yaesu – vaari vetha lella chuudanu niiru dhruksara - siiruhamu landhu – jaara thama kona – goarulanu miiti Chaediyalu

2. rommulanu chaethulunchuchu – chintha krammi nittuurpu lichchuchu kommalata nilpu - bpommanala chaeshta – limmu chedi yabbu – rammuthoa nilchi Chaediyalu$keerthana$),
    ($keerthana$కల్వరి మెట్టపై కలవరమెట్టిదో$keerthana$, $keerthana$Chetty Bhaanumurthy$keerthana$, $keerthana$Worship$keerthana$, $keerthana$కల్వరి మెట్టపై - కలవర మెట్టిదొ – సిలు వెటు లోర్చితివో - పలుశ్రమ లొంది నీ – ప్రానము పెట్టితి కల్వరి మెట్టపై - కలవర మెట్టిదొ

1. తులువలు జేరినన్ – తల పడి మొత్తిరో- అలసితి సొలసితి - నాత్మను గుందితి కల్వరి మెట్టపై - కలవర మెట్టిదొ

2. పాపుల కొరకై – ప్రానము పెట్టితి – ప్రేమ ది యెట్టిదో – నా మది కందదు కల్వరి మెట్టపై - కలవర మెట్టిదొ

3. దారున పాప – భారము మోసితి – దీనుల – రక్షన దాన మైతివి గద కల్వరి మెట్టపై - కలవర మెట్టిదొ

4. జనకు నభీశ్టమున్- చక్కగ తీర్చితి – జనముల బ్రోవనీ – జీవము నిచ్చితి కల్వరి మెట్టపై - కలవర మెట్టిదొ

5. సాంతిని గోరి ది – సాంతముల్తిరిగిన – బ్రంతియె గాని వి – శ్రంతెవ రిత్తురు - కలవర మెట్టిదొ$keerthana$, $keerthana$Kalvari mettapai - kalavara mettidho – silu vetu loarchithivoa - palusrama londhi nii – praanamu pettithi Kalvari mettapai - kalavara mettidho

1. thuluvalu jaerinan – thala padi moththiroa- alasithi solasithi - naathmanu gundhithi Kalvari mettapai - kalavara mettidho

2. paapula korakai – praanamu pettithi – praema dhi yettidhoa – naa madhi kandhadhu Kalvari mettapai - kalavara mettidho

3. dhaaruna paapa – bhaaramu moasithi – dhiinula – rakshana dhaana maithivi gadha Kalvari mettapai - kalavara mettidho

4. janaku nabhiishtamun- chakkaga thiirchithi – janamula broavanii – jiivamu nichchithi Kalvari mettapai - kalavara mettidho

5. saanthini goari dhi – saanthamulthirigina – branthiye gaani vi – srantheva riththuru - kalavara mettidho$keerthana$),
    ($keerthana$కల్వరి గిరి చేరు మనసా$keerthana$, $keerthana$Panthagani paradesi$keerthana$, $keerthana$Worship$keerthana$, $keerthana$కల్వరి గిరి చేరు మనసా – సిలువ సరస కల్వరి గిరి చేరు మనసా

1. సిలువ పైన చూడు మదేమి శ్రీకరుడు ప్రభు యేసు స్వామి తలను ముండ్ల కిరీటంబదేమి తరచి చూడుమీ కల్వరి గిరి చేరు మనసా

2. పరుల కుప కారంబు సలప – దరను వెలసిన వర పాదముల కరకు మేకులు గొట్టెదరేల – కరునాల వాల కల్వరి గిరి చేరు మనసా

3. కరము పట్టి దరిని చేర్చి వరము లిడి దీవించిన యా – కరున గల చేతులలో చీల – గుచ్చెద రేల కల్వరి గిరి చేరు మనసా

4. ప్రేమ కృప నిర్మలత్వమును – నీమమును గల మోము పైన పామరులుమి వేసేదరేల – పాటించ రేల కల్వరి గిరి చేరు మనసా

5. ఘోర యాతనలును నీదు – క్రూర మరణము చూడ గుండె నీరు నీరై పోవదే దేవ – క్రూరుని కైనా కల్వరి గిరి చేరు మనసా

6. పాప మేమి చేసి యెరుగవు – పావన పరమ దేవుడవు ఓ పరాత్పర నీకేమి యింత – ఉత్కట బాద కల్వరి గిరి చేరు మనసా

7. స్వామి మాకై పూట పడను నీఇ – ప్రేమయే కారనము నిజము భూమి యది గుర్తింపగ నిమ్ము – పూజ్యుండ దేవ కల్వరి గిరి చేరు మనసా

8. పావనాత్మ నీవు చావ – పాపి కబ్బును నిత్య జీవ మా వచన సత్యంబు తెల్పుము – మాన వాలికిన్ కల్వరి గిరి చేరు మనసా

9. సిలువ దరి కాకర్శించుము - ఖలుడను ఘోర పాపిని కలుశము విడ సక్తి నీయుము – సిలువ ద్యానమున కల్వరి గిరి చేరు మనసా$keerthana$, $keerthana$Kalvari giri chaeru manasaa – siluva sarasa Kalvari giri chaeru manasaa

1. Siluva paina chuudu madhaemi sriikarudu prabhu yaesu swaamy thalanu mundla kiriitambadhaemi tharachi chuudumii Kalvari giri chaeru manasaa

2. Parula kupa kaarambu salapa – dharanu velasina vara paadhamula karaku maekulu gottedharaela – karunaala vaala Kalvari giri chaeru manasaa

3. Karamu patti dharini chaerchi varamu lidi dhiivinchina yaa – karuna gala chaethulaloa chiila – guchchedha raela Kalvari giri chaeru manasaa

4. Praema krupa nirmalathvamunu – niimamunu gala moamu paina paamarulumi vaesaedharaela – paatincha raela Kalvari giri chaeru manasaa

5. Ghoara yaathanalunu niidhu – kruura maranamu chuuda gunde niiru niirai poavadhae dhaeva – kruuruni kainaa Kalvari giri chaeru manasaa

6. Paapa maemi chaesi yerugavu – paavana parama dhaevudavu oa paraathpara niikaemi yintha – uthkata baadha Kalvari giri chaeru manasaa

7. Swami maakai puuta padanu niii – praemayae kaaranamu nijamu bhuumi yadhi gurthimpaga nimmu – puujyunda dhaeva Kalvari giri chaeru manasaa

8. Paavanaathma niivu chaava – paapi kabbunu nithya jiiva maa vachana sathyambu thelpumu – maana vaalikin Kalvari giri chaeru manasaa

9. Siluva dhari kaakarshinchumu - khaludanu ghoara paapini kalushamu vida sakthi niiyumu – siluva dhyaanamuna Kalvari giri chaeru manasaa$keerthana$),
    ($keerthana$ఎందు పోయెదవో$keerthana$, $keerthana$Ravuri Rangaiah$keerthana$, $keerthana$Worship$keerthana$, $keerthana$ఎందు పోయెదవో – హా ప్రభు రాయ ఎందు పోయెద వో = ఎందు పోయె దవయ్య – యీ దుర్మానవ స్రేని – పొంద దగిన భరంబూని రక్షక నీవు

1. వడగాలి లోనిఉ- నీ నెమ్మోము – వాడి కందగను – నొడల చెమటయు నీరు – నొడిసి వరదై పార – నడుగులు తడ బడ – నయ్యా యిప్పుడు నీవు ఎందు

2. మూపుపై సిలువ సత్రు స – మూహముల్ నడువ = కాపు ప్రచండమౌ కారెండ కాయగ – నేపున నా పాప – మీ పాటు పెట్టగ ఎందు

3. విరువు గట్టివిఓ – జనుల రక్షైంచు – బిరుదలయ్యవియో = పరమ రక్షకుండా నా -పాప బందము లవియో –పరిసోదించెడి వారి పట్టుకొమ్మ లవిఓ ఎందు

4. ఆకాసమందు – దూతలు కొల్వ – నతి తేజమొందు = ప్రాకటమైన నీ సదముల్ పగులు రాల – తాకున పగిలి ర-క్త దార లొల్కగను ఎందు

5. పరము నందు కలుగు – పరిమలముచే – బసమించి వెలుగు = చిరమౌ దేహమునకు నా – యెరూశలేమను నట్టి – పురము లోపలి మన్ను – పూత మయ్యెనా ప్రభువా ఎందు

6. ఒక పాలి వెతలా – రవ్వంతైన – సుకరమౌ స్తితులా = అకటా చెదరి గుండె – లదరి ఝల్ ఝల్ మని – యొకటి బొందక తాప – మొంది కుందునే కర్త ఎందు$keerthana$, $keerthana$Eandhu poayedhavoa – haa prabhu raaya eandhu poayedha voa = eandhu poaye dhavayya – yii dhurmaanava sraeni – pondha dhagina bharambuuni rakshaka niivu

1. vadagaali loaniu- nii nemmoamu – vaadi kandhaganu – nodala chematayu niiru – nodisi varadhai paara – nadugulu thada bada – nayyaa yippudu niivu Eandhu

2. muupupai siluva sathru sa – muuhamul naduva = kaapu prachandamow kaarenda kaayaga – naepuna naa paapa – mii paatu pettaga Eandhu

3. viruvu gattivioa – janula rakshainchu – birudhalayyaviyoa = parama rakshakundaa naa -paapa bandhamu laviyoa –parisoadhinchedi vaari pattukomma lavioa Eandhu

4. aakaasamandhu – dhuuthalu kolva – nathi thaejamondhu = praakatamaina nii sadhamul pagulu raala – thaakuna pagili ra-ktha dhaara lolkaganu Eandhu

5. paramu nandhu kalugu – parimalamuchae – basaminchi velugu = chiramow dhaehamunaku naa – yeruushalaemanu natti – puramu loapali mannu – puutha mayyenaa prabhuvaa Eandhu

6. oka paali vethalaa – ravvanthaina – sukaramow sthithulaa = akataa chedhari gunde – ladhari jhal jhal mani – yokati bondhaka thaapa – mondhi kundhunae kartha Eandhu$keerthana$)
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
