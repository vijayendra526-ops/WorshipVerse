-- WorshipVerse bulk seed: 20 traditional Telugu keerthanalu (2026-12-31)
-- Source: UECF Andhra Kraisthava Keerthanalu (English-script edition, Rev. Dr. Samuel Thiparala),
-- Telugu script + Roman transliteration prepared from those pages. NOT christianlyricz.com.
-- Idempotent: inserts only titles not already present for language 'te'. Safe to re-run.
-- Do not run without review. Copyright: traditional hymns; seek UECF/BSI permission before commercial use.

with seed (title, artist, category, lyrics, lyrics_transliteration) as (
  values
    ($keerthana$శ్రీ రాజిల్లుచు యేసు క్రీస్తు$keerthana$, $keerthana$John Chowdhary$keerthana$, $keerthana$Praise$keerthana$, $keerthana$1. శ్రీ రాజిల్లుచు యేసు – క్రీస్తు వేంచేసెను భారతిని జయించి – ప్రజాలిన్ బ్రోచును! ఆ రాజు సాస్వితుండు – భూరి దయాలుడు వీరాగ్రేసరుండాజిన్ – విజయ ద్వజంబదె

2. ఆ హిమాచలమందు – నాటెక్కి మెత్తెను కాహల్ ద్వని యందు – గ్రంథు కొనెనటన్ సౌహార్థ్ర భావమూని – జనాలిన్ బ్రోచుగ ఆహా యీ యేసు ప్రేమ – ఆస్చర్యమైనది

3. ఆంద్ర కాష్మీర వంగ – ఆసేతు వాసులు ఆంద్ర ప్రాయులై యున్న – అరన్య వాసులున్ భంద్ విముక్తు లొఉచు – ప్రభువైన యేసుని బందుర సేవ చెయు – వారలయ్యెదరు

4. వీరెల్ల క్రీస్తునందు – విశ్వాసముంచిన ఆ రాజు వీరిన్ సాస్వ – తానంద సాంరాజ్య దౌరేయులన్ గావించు – ఒఉరా! ఈ వార్తను స్పారానందము తోడ – జాటుదు రెవ్వరు

5. భేరీ తూరార వాది గా రక్షా వార్తను దోరంపు కోర్కె చాటు – మో దేస సంఘమా! సౌరభ్యమౌ నీ ప్రేమ – సారంబు చూపుము దీరతన్ యుద్దమందు – పోరాడి గెల్వుము$keerthana$, $keerthana$1. srii raajilluchu yaesu – kriisthu vaenchaesenu Bhaarathini jayinchi – prajaalin broachunu! Aa raaju saasvithundu – bhuuri dhayaaludu Viiraagraesarundaajin – vijaya dhvajambadhe

2. aa himaachalamandhu – naatekki meththenu Kaahal dhvani yandhu – grandhu konenatan Sowhaardhra bhaavamooni – janaalin broachuga Aahaa yii yaesu praema – aascharyamainadhi

3. aandhra kaashmiira vanga – aasaethu vaasulu Aandhra praayulai yunna – aranya vaasulun Bhandh vimukthu louchu – prabhuvaina yaesuni Bandhura saeva cheayu – vaaralayyedharu

4. viirella kriisthunandhu – visvaasamunchina Aa raaju viirin saasva – thaanandha saamraajya Dhowraeyulan gaavinchu – ouraa! Eii vaarthanu Spaaraanandhamu thoada – jaatudhu revvaru

5. bhaerii thuuraara vaadhi gaa rakshaa vaarthanu Dhoarampu koarke chaatu – moa dhaesa sanghamaa! Sowrabhyamow nii praema – saarambu chuupumu Dhiirathan yudhdhamandhu – poaraadi gelvumu$keerthana$),
    ($keerthana$గ్రీన్‌లాండ్ దేశస్థులను$keerthana$, $keerthana$Reginald Heber, 1819$keerthana$, $keerthana$Praise$keerthana$, $keerthana$1. గ్రీన్‌లాండ్ దేశస్థులను ఇండియా జనులును ఆఫ్రికా హండమందు నివాఉ లెల్లరు సముద్ర డ్వీపస్తులు సువార్త వెలుగు మాఉ నిప్పించుడని మమ్మును పిల్తురు

2. మా దేవు డిచ్చు సుఖ సుషేమ యీవులు ఒకో దేసమందు విస్తార మైనను అజ్ఞానులైన వారలా సత్య దేవుని గొల్వక వేరు వాటిన్ పూజించు చుందురు

3. సువార్త కాంతి మాకు ప్రకాశ మైనదా! అజ్ఞానులైన వారి కందరికి దాని మే ఇయ్యమా రక్షణ దివ్య సువార్త లోకస్తు లెల్లరు విని మా యేసు మీద విశ్వాసులౌదురు

4. సుక్సేమ అరమైన సువార్త సంగతి గాలి తరంగములు వ్యాపింప జేయుడీ మా సృష్టి కర్త రాజు నిర్థోషి ఆయనే మా యేసు దిగి వచ్చి యీ లోక మేలును$keerthana$, $keerthana$1. Greenland dhaesasthulunu eindiya janulunu aafricaa handamandhu nivaau lellaru samudhra dviipasthulu suvaartha velugu maau nippinchudani mammunu pilthuru

2. maa dhaevu dichchu sukha sushaema yiivulu okoa dhaesamandhu visthaara mainanu ajnaanulaina vaaralaa sathya dhaevuni golvaka vaeru vaatin puujinchu chundhuru

3. Suvaartha kaanthi maaku prakaasa mainadhaa! ajnaanulaina vaari kandhariki dhaani mae iyyamaa rakshana dhivya suvaartha loakasthu lellaru vini maa yaesu miidha visvaasulowdhuru

4. Suksaema aramaina suvaartha sangathi gaali tharangamulu vyaapimpa jaeyudii maa srushti kartha raaju nirdhoashi aayanae maa yaesu dhigi vachchi yii loaka maelunu$keerthana$),
    ($keerthana$శ్రీ యేసు రాజ్యముండును$keerthana$, $keerthana$Isaac Watts Tra John Smith Waarhaa$keerthana$, $keerthana$Praise$keerthana$, $keerthana$1. శ్రీ యేసు రాజ్య ముండును సూర్యుండు వెల్గు చోటెల్ల కల్పాంత కాల మౌదాక ఆ రాజ్యము వ్యాపించును

2. నిరంతరంబు ప్రార్థనల్ నిత్య స్తుతుల్ శ్రీ యేసుకు తన్నామము ప్రత్యహము సుగంద మట్లు లేచును

3. సమస్త దేస వాసులు గనింతు రేసు ప్రేమను శ్రీ యేసు పేరు బాలకుల్ బాల్యంబున నుతింతురు

4. యేసుని యీవు లొలూను హైదికి సంకెల్లూడును డాయంగ సాంతి కల్గును సుభ్హఘ్య మబ్బు పేదౌన్

5. శ్రీ యేసు శక్తి చేతను స్వస్తంబు గల్గు నెల్లడన్ దచ్చక్తి యున్న మేరల్నసించు మృత్యు సాపముల్

6. మా రాజు కెల్ల సృష్టియున్ విసేష స్తుల్ సల్పుతన్ దూతాలి మల్లి పాడగాన్ ఘోషించు భూమియు ఆ మె న్$keerthana$, $keerthana$1. Sree yaesu raajya mundunu suuryundu velgu choatella kalpaantha kaala mowdhaaka aa raajyamu vyaapinchunu

2. Nirantharambu praardhanal nithya sthuthul sree yaesuku thannaamamu prathyahamu sugandha matlu laechunu

3. Samastha dhaesa vaasulu ganinthu raesu praemanu sree yaesu paeru baalakul baalyambuna nuthinthuru

4. Yaesuni yiivu loluunu haidhiki sankelluudunu daayanga saanthi kalgunu subhhaghya mabbu paedhaun

5. Sree yaesu sakthi chaethanu svasthambu galgu nelladan dhachchakthi yunna maeralnasinchu mruthyu saapamul

6. Maa raaju kella srushtiyun visaesha sthul salputhan dhuuthaali malli paadagaan ghoashinchu bhuumiyu aa me n$keerthana$),
    ($keerthana$శుభ వార్త వింటిమి$keerthana$, $keerthana$Pris-cil-la J. Ow-ens Tra- Jacob Chamberlane$keerthana$, $keerthana$Praise$keerthana$, $keerthana$1. సుభ వార్త వింటిమి యేసు రక్షించును ఎల్లవారు విననీ యేసు రషించును ప్రభు మాట వింటిరా పర్వతబుల్ దాటుచు వార్త ప్రాటింపుడి యేసు రహించును

2. స్వర మెత్తి పాడుడీ యేసు రక్షించును దైవ బ్రష్టు లెల్లరిన్ యేసు రషించును డ్వీప వాసు లందరు విను నట్లు చాటుడీ దివ్య వర్త మానము యేసు రషించును

3. యిహ బాద నుండియు యేసు రషించును పర బాఘ్య మిచ్చును యేసు రక్షించును దీన జను లెల్లరు భూ నివాసు లందరు ఈ సువార్త వినుడీ యేసు రక్షించును$keerthana$, $keerthana$1. Subha vaartha vintimi yaesu rakshinchunu eallavaaru vinanii yaesu rashinchunu prabhu maata vintiraa parvathabul dhaatuchu vaartha praatimpudi yaesu rahinchunu

2. Svara meththi paadudii yaesu rakshinchunu dhaiva brashtu lellarin yaesu rashinchunu dviipa vaasu landharu vinu natlu chaatudii dhivya vartha maanamu yaesu rashinchunu

3. Yiha baadha nundiyu yaesu rashinchunu para baaghya michchunu yaesu rakshinchunu dhiina janu lellaru bhuu nivaasu landharu eii suvaartha vinudii yaesu rakshinchunu$keerthana$),
    ($keerthana$ఇకనేమి గతి యున్నది$keerthana$, $keerthana$Purushotham Chowdhary$keerthana$, $keerthana$Worship$keerthana$, $keerthana$ఇకనేమి గతి యున్నది – మానవు లారా – ఇకనేమి గతి యున్నది – పాపుల కోస – మిక నేమి గతి యున్నది – యొకడైన పున్యాత్ము – డుర్విన్ లేడని ముందె – ప్రకటిచి దావీదు – పల్కె వేదము నందు ఇకనేమి గతి యున్నది

1. ఇల రక్షకుడు లేమిని – గొర్రెల మంద – లిల చెల్లా చెదు రాయెను – పులులు బోలిన దైవ ములు గురువులు పెక్కు – గల రేల వారు పద్దతి చూప జాలరు – ఇకనేమి గతి యున్నది

2. దురితములన గింపగ – పాపుల నెల్ల్ – దరి చేర్చి బ్రతికింపగ – పరమేస్వరుడు తన – వర పుతృడగు క్రీస్తున్ – దర కంపె నయ్యేసు – సరను జొరక యున్న ఇకనేమి గతి యున్నది$keerthana$, $keerthana$Eikanaemi gathi yunnadhi – maanavu laaraa – eikanaemi gathi yunnadhi – paapula koasa – mika naemi gathi yunnadhi – yokadaina punyaathmu – durvin laedani mundhe – prakatichi dhaaviidhu – palke vaedhamu nandhu Eikanaemi gathi yunnadhi

1. eila rakshakudu laemini – gorrela mandha – lila chellaa chedhu raayenu – pululu boalina dhaiva mulu guruvulu pekku – gala raela vaaru padhdhathi chuupa jaalaru – Eikanaemi gathi yunnadhi

2. dhurithamulana gimpaga – paapula nell – dhari chaerchi brathikimpaga – paramaesvarudu thana – vara puthrudagu kriisthun – dhara kampe nayyaesu – saranu joraka yunna Eikanaemi gathi yunnadhi$keerthana$),
    ($keerthana$ఎందుకు మరచితివి$keerthana$, $keerthana$David Chowdhary$keerthana$, $keerthana$Worship$keerthana$, $keerthana$ఎందుకు మరచితివి – యేసుని ప్రేమ – ఎందుకు మర చితివి – ఎందుకు మరచితివి – పొందితివి నిందలు – సుందరమగు నట్టి – సుఖమైన ప్రభు ప్రేమ – ఎందుకు మరచితివి

1. దేవ గ్రంథము నీవు – చదువ లేదా – భావము న దాని గైకొన లేదా – సేవక వృత్తులు – సేయక పోతివి – చావరాని చావు – సంపాదించితి వయ్యో ఎందుకు మరచితివి

2. చిందెను రక్తము – సిలువ పైని – పొందెను కష్టము – మేకుల పోట్ల – నెంద రెందరు కల్వ రీ మెట్టపై నతని – నిందించి చంపిరి – నిర్థయ్లై అకటా – ఎందుకు మరచితివి

3. పాపేచ్చలోనుండి – మరలి వాని – శ్రీ పాదములు పట్టుము ప్రార్థించుము – కాపాడుటకు దయతో – కని పెట్టి యున్నాడు – పాపి నీ విభుడైఅన్ – ప్రభు మార్గమున పొమ్ము ఎందుకు మరచితివి$keerthana$, $keerthana$Eandhuku marachithivi – yaesuni praema – eandhuku mara chithivi – eandhuku marachithivi – pondhithivi nindhalu – sundharamagu natti – sukhamaina prabhu praema – Eandhuku marachithivi

1. dhaeva grandhamu niivu – chadhuva laedhaa – bhaavamu na dhaani gaikona laedhaa – saevaka vruththulu – saeyaka poathivi – chaavaraani chaavu – sampaadhinchithi vayyoa Eandhuku marachithivi

2. chindhenu rakthamu – siluva paini – pondhenu kashtamu – maekula poatla – nendha rendharu kalva rii mettapai nathani – nindhinchi champiri – nirdhaylai akataa – Eandhuku marachithivi

3. paapaechchaloanundi – marali vaani – sree paadhamulu pattumu praardhinchumu – kaapaadutaku dhayathoa – kani petti yunnaadu – paapi nii vibhudaian – prabhu maarghamuna pommu Eandhuku marachithivi$keerthana$),
    ($keerthana$ధరణిలోని ధనములెల్ల$keerthana$, $keerthana$Pulipaaka Jagannaadham$keerthana$, $keerthana$Worship$keerthana$, $keerthana$దరని లోని దనము లెల్ల – దరని పాలై పోవును – గరిమ తోడ నీవు గైకొను – నియత ముండెడి దనమును దరని లోని దనము లెల్ల

1. యేసునందు నిత్యజీవం – బిపుడుదేవుడిచ్చును – తీసుకొనుము దాని వేగము దివ్య వరముగ నమ్మికన్ దరని లోని దనము లెల్ల

2. విడువు నీదు పాపములను – తడవు జేయ బోకుమీ – విడువ కున్న నీకు కల్గు – వేద నాద్కంబు పో దరని లోని దనము లెల్ల

3. పరుల మాటల బట్టి నీవు – పడకు మోస మందున – నరుల కొరకు జీవ మిచ్చిన – పరమ దాముని నమ్మునీ దరని లోని దనము లెల్ల

4. తలచు కొనుమీ దరని లోన్ – నిలుచు కాల మంతట – విలువ లేని యేసు ప్రేమ – విదము చక్కగ నెరుగుచు దరని లోని దనము లెల్ల

5. దేవ కృపను బోలు నట్టి – దివ్య భాఘ్య మొకటియున్ – నీవు చూడ బోవు మిత్ర – నేట నెచట వెదకినన్ దరని లోని దనము లెల్ల$keerthana$, $keerthana$Dharani loani dhanamu lella – dharani paalai poavunu – garima thoada niivu gaikonu – niatha mundedi dhanamunu Dharani loani dhanamu lella

1. yaesunandhu nithyajiivam – bipududhaevudichchunu – thiisukonumu dhaani vaegamu dhivya varamuga nammikan Dharani loani dhanamu lella

2. viduvu niidhu paapamulanu – thadavu jaeya boakumii – viduva kunna niiku kalgu – vaedha naadhkambu poa Dharani loani dhanamu lella

3. parula maatala batti nuiivu – padaku moasa mandhuna – narula koraku jiiva michchina – parama dhaamuni nammunii Dharani loani dhanamu lella

4. thalachu konumii dharani loan – niluchu kaala manthata – viluva laeni yaesu praema – vidhamu chakkaga neruguchu Dharani loani dhanamu lella

5. dhaeva krupanu boalu natti – dhivya bhaaghya mokatiyun – niivu chuuda boavu mithra – naeta nechata vedhakinan Dharani loani dhanamu lella$keerthana$),
    ($keerthana$నిజముగా పరిశుద్ధుడొకడీ$keerthana$, $keerthana$Purushoatham Chowdhary$keerthana$, $keerthana$Worship$keerthana$, $keerthana$నిజముగా పరిశుద్ధు డొకడీ – నేలపై లేడు – వృజిన ములచే చెడిన మదిని ప విత్ర మూలం బెటుల బొడమును నిజముగా పరిశుద్ధు డొకడీ

1. దురిత లతలకు మూల కందము – దుస్వభావము దాని గూడిన – నరులలో పరి సుద్ద విదు లెన్నటికి గనరావు – నెరవుగా సద్ద్ర్మములనే తెరగు నను గావింప నేర్తురు – దరని లోపల ముసిడి చెట్టున – చెరకు రస ముండనె తలంపగ నిజముగా పరిశుద్ధు డొకడీ

2. మనసు క్రియ లన్నిటికి మూలం – అనుచు సాస్త్రము పల్కు మరి యా మనసు సుచి కానున్న నగునే – తనకు క్రియా శుద్ధి – అనిస మా హృదయము దురిచ్చల – నలరి మిథ్యాశక్తి నుండగ – ఘనత గల సత్కార్య ముల నిల – మనుజు డెట్లొనరింప జాలును నిజముగా పరిశుద్ధు డొకడీ

3. నిరతమును పాపాగ్ని చేతను – గరగు చున్న మనంబు లోపల – పరమ ధర్మము భక్తి ఎటువలె – బాదుకొని యుండున్ – నిరప రాది యొకండు లేడని – నిక్కముగ గన వచ్చు చున్నది – పరమ దేవుడు క్రీస్తు కృతమున పాపులను రక్షింప వలయును నిజముగా పరిశుద్ధు డొకడీ$keerthana$, $keerthana$Nijamugaa parisudhdhu dokadii – naelapai laedu – vrujina mulachae chedina madhini pa vithra muulam betula bodamunu Nijamugaa parisudhdhu dokadii

1. dhuritha lathalaku muula kandhamu – dhusvabhaavamu dhaani guudina – narulaloa pari sudhdha vidhu lennatiki ganaraavu – neravugaa sadhdhrmamulanae theragu nanu gaavimpa naerthuru – dharani loapala musidi chettuna – cheraku rasa mundane thalampaga Nijamugaa parisudhdhu dokadii

2. manasu kriya lannitiki muulam – anuchu saasthramu palku mari yaa manasu suchi kaanunna nagunae – thanaku kriyaa sudhdhi – anisa maa hrudhayamu dhurichchala – nalari midhyaasakthi nundaga – ghanatha gala sathkaarya mula nila – manuju detlonarimpa jaalunu Nijamugaa parisudhdhu dokadii

3. nirathamunu paapaagni chaethanu – garagu chunna manambu loapala – parama dharmamu bhakthi eatuvale – baadhukoni yundun – nirapa raadhi yokandu laedani – nikkamuga gana vachchu chunnadhi – parama dhaevudu kriisthu kruthamuna paapulanu rakshimpa valayunu Nijamugaa parisudhdhu dokadii$keerthana$),
    ($keerthana$పాపులకు సఖుండు$keerthana$, $keerthana$Andhra Kraisthava Keerthanalu$keerthana$, $keerthana$Worship$keerthana$, $keerthana$పాపులకు సఖుండు – మన ప్రాపు యేసె సుమండి – భువి – పాపులకు సఖుండు – పాపులకు సఖుండు

1. రండి రండి మితృలార – నిండు ధైర్య పడండి వేగమె – దండైన అండ మన – కుండు యేసుండని పాపులకు సఖుండు

2. దాహ మనంచు దేవ వాక్యము – దేహ దారు లాఅ రండి – దేహీ యన విహీనుల – సాహయ్యము నో హో యని పాపులకు సఖుండు

3. ద్రవ్య మించుక లేని విక్రమ – మయ్య యీ యేసయ్య రకితము – చేయ లేమయ్య మన – మయ్య దుర్నయ్యముల్పా పులకు సఖుండు

4. నిండు మనసు గలిగి యే – సండ జేర రండి వేగమె – నిండు ప్రియుండు న – ఖండ పురుషుండని పాపులకు సఖుండు

5. నిందలన్ని పొంది ప్రభుని – మందలో వెలుగొందరే తరి – పొందుగ నిందలో – నుందు రానందమున పాపులకు సఖుండు$keerthana$, $keerthana$Paapulaku sakhundu – mana praapu yaese sumandi – bhuvi – paapulaku sakhundu – paapulaku sakhundu

1. randi randi mithrulaara – nindu dhairya padandi vaegame – dhandaina anda mana – kundu yaesundani paapulaku sakhundu

2. dhaaha mananchu dhaeva vaakhyamu – dhaeha dhaaru laaa randi – dhaehii yana vihiinula – saahayyamu noa hoa yani paapulaku sakhundu

3. dhravya minchuka laeni vikrama – mayya yii yaesayya rakithamu – chaeya laemayya mana – mayya dhurnayyamulpaa pulaku sakhundu

4. nindu manasu galigi yae – sanda jaera randi vaegame – nindu priyundu na – khanda purushundani paapulaku sakhundu

5. nindhalanni pondhi prabhuni – mandhaloa velugondharae thari – pondhuga nindhaloa – nundhu raanandhamuna paapulaku sakhundu$keerthana$),
    ($keerthana$యేసునే సేవింప రండి$keerthana$, $keerthana$S.D.Abel$keerthana$, $keerthana$Praise$keerthana$, $keerthana$యేసునే సేవింప రండి – మోసపోకండి – ప్రభు – దోషములను బాపు నండి – దొడ్డ ప్రభువండి యేసునే సేవింప రండి

1. దేవుడీతడే సుమండి – దిగులు పడ కండి – మన – చావు నొంది లేచెనండి – జీవ మితడండి – ప్రభు యేసునే సేవింప రండి

2. పాపులను ప్రేమించెనండి – ప్రాన మిడె నండి – ప్రభు – దాపు జేరి వేడ రండి – దయా మయుడండి – ప్రభు యేసునే సేవింప రండి

3. నరక బాద నొందెనండి – నరుల కొరకండి – ప్రభు – దురితములను బాపునండి – దుఃఖ పడకండి – ప్రభు యేసునే సేవింప రండి$keerthana$, $keerthana$Yaesunae saevimpa randi – moasapokandi – prabhu – dhoa samulanu baapu nandi – dhodda prabhuvandi Yaesunae saevimpa randi

1. dhaevudiithadae sumandi – dhigulu pada kandi – mana – chaavu nondhi laechenandi – jiiva mithadandi – prabhu Yaesunae saevimpa randi

2. paapulanu praeminchenandi – praana mide nandi – prabhu – dhaapu jaeri vaeda randi – dhayaa mayudandi – prabhu Yaesunae saevimpa randi

3. naraka baadha nondhenandi – narula korakandi – prabhu – dhurithamulanu baapunandi – dhukka padakandi – prabhu Yaesunae saevimpa randi$keerthana$),
    ($keerthana$మన మొదటి తలిదండ్రులల్$keerthana$, $keerthana$Purushotham Chowdhary$keerthana$, $keerthana$Worship$keerthana$, $keerthana$మన మొదటి తలిదండ్రులల్ – మాయకు లోనైరి – అన్నలారా – వారి కనుగొనలకు సిగ్గు – గదుర మోములు వంచి – రన్న లారా మన మొదటి తలిదండ్రులల్

1. తన నగ్నతను చూడ తా మొప్ప లేరైరి – అన్న లారా – కొన్ని – అమరిన మర్రాకు – లంగంబులను గట్టి – రన్నలారా మన మొదటి తలిదండ్రులల్

2. పరమాత్ముడిడు నాజ్ఞ – పాలింప లేరైరి – అన్నలారా – పూర్వ – పరి సుద్దత నెడబాసి – పాపాత్ములై పోయి రన్నలారా మన మొదటి తలిదండ్రులల్

3. నర వంశజుల కెల్ల – తరలె దద్దుర వస్త – అన్న లారా – క్రీస్తు – మరణంబు మన పాప – హరణంబు గావించు నన్న లారా మన మొదటి తలిదండ్రులల్$keerthana$, $keerthana$Mana modhati thalidhandrulal – maayaku loanairi – annalaaraa – vaari kanugonalaku siggu – gadhura moamulu vanchi – ranna laaraa Mana modhati thalidhandrulal

1. thana nagnathanu chuuda thaa moppa laerairi – anna laaraa – konni – amarina marraaku – langambulanu gatti – rannalaaraa Mana modhati thalidhandrulal

2. paramaathmudidu naajna – paalimpa laerairi – annalaaraa – puurva – pari sudhdhatha nedabaasi – paapaathmulai poayi rannalaaraa Mana modhati thalidhandrulal

3. nara vamsajula kella – tharale dhadhdhura vastha – anna laaraa – kriisthu – maranambu mana paapa – haranambu gaavinchu nanna laaraa Mana modhati thalidhandrulal$keerthana$),
    ($keerthana$నమ్మరే నరులారా$keerthana$, $keerthana$Gella Ramaiah$keerthana$, $keerthana$Worship$keerthana$, $keerthana$నమ్మరే నరు లార – యేసుని – సమ్మతిగా చేరి – నమ్మిన వారల నిమ్ముగ బ్రోచును – సొమ్ముగ తను జేర్చి నమ్మరే నరు లార

1. యేసు క్రీస్తు కంటె – పోషకు – లెవ్వరు లేరు సుమీ – దోషుల తన దాసులగా దీసియు – దోసము బాపు సుమీ నమ్మరే నరు లార

2. నరకము నొందక మీ – రయ్యో – నరకము బాద్ సుమీ – న్యాయము కాదు సుమి నరులార – నష్టము మీకు సుమీ నమ్మరే నరు లార

3. తండ్రి కొమరుడు విమ లాత్ముడు – త్యేక దేవుండు – తండ్రి వలెను మనలను పాలించును – తండ్రిగ నమ్ముదము నమ్మరే నరు లార

4. దరనిలో నొకడైన – చూడరె – దన్యుడు లేడనుచు – దీర్ఘ దర్శి దావీదు తెల్పె నిటు – దీనుల కందరికి నమ్మరే నరు లార

5. ప్రభు మన పాపముకై – ప్రానము బలిగా – నిచ్చు నుగా – పాపము మోసెను మృతియై లేచెను – పాపుల బ్రోచుటకై నమ్మరే నరు లార

6. దేవ సుతుని రక్తం – అబ్బిన – ద్రొహుల కథి ప్రియము – పావన మొనరించును పాపికి నిక – జీవనమై యుండున్ నమ్మరే నరు లార$keerthana$, $keerthana$Nammare naru laara – yaesuni – sammathigaa chaeri – nammina vaarala nimmuga broachunu – sommuga thanu jaerchi Nammare naru laara

1. yaesu kriisthu kante – poashaku – levvaru laeru sumii – dhoashula thana dhaasulagaa dhiisiyu – dhoasamu baapu sumii Nammare naru laara

2. narakamu nondhaka mii – rayyoa – narakamu baadh sumii – nyaayamu kaadhu sumi narulaara – nashtamu miiku sumii Nammare naru laara

3. thandri komarudu vima laathmudu – thyaeka dhaevundu – thandri valenu manalanu paalinchunu – thandriga nammudhamu Nammare naru laara

4. dharaniloa nokadaina – chuudare – dhanyudu laedanuchu – dhiirga dharsi dhaaviidhu thelpe nitu – dhiinula kandhariki Nammare naru laara

5. prabhu mana paapamukai – praanamu baligaa – nichchu nugaa – paapamu moasenu mruthiyai laechenu – paapula broachutakai Nammare naru laara

6. dhaeva suthuni raktham – abbina – dhrohula kathi priyamu – paavana monarinchunu paapiki nika – jiivanamai yundun Nammare naru laara$keerthana$),
    ($keerthana$యేసు క్రీస్తుని కొలువ రన్నా$keerthana$, $keerthana$Gollapalli Nathaniel$keerthana$, $keerthana$Worship$keerthana$, $keerthana$యేసు క్రీస్తుని గొల్వ రన్న – యీ జగతిలోన – ఎవ్వరు లేరు వాని కన్న – యేసుని వాక్యము ఎవ్వరి కబ్బునో – దోసము విడి పర వాసము దొరకును యేసు క్రీస్తుని

1. సత్యుడు నిత్యుండాయనన్న యీ సర్వ సృష్టి చక్క గ సలిపి నిలిపె నన్న – వత్యా సములే – మియు లేకుండగ – సత్యుండు చేసెను – సర్వ జగంబును యేసు క్రీస్తుని

2. నిరాకారుడు నిస్చయ్డన్న – నరుల రక్షింప – నరావ తారు డై నాడన్న – నరుల పాపములు – పరిహరించుట – కొరకై మరియ కొడుకై పుట్టెను. యేసు క్రీస్తుని

3. పరిశుద్ధవంతు డాయనన్న – ప్రభు యేసు నంద – పాపమే గాన బడుట సున్న – పరులను గావను – దరలో తిరిగెను – నరుల నడుమ బహు – నిరప రాదముతో యేసు క్రీస్తుని

4. భేదా భేదములు గాని బోధ – నాదు డొనరించె – సాధు లెల్లను సంతోషింప – బాదలు బడు స ద్రిక్తుల తోడను – సాదర వాక్కులు – చక్కగ పల్కెను యేసు క్రీస్తుని

5. మహిలోన మనుజు లెవ్వరైన – చేయ లేనట్టి – మహిమా ద్భుతముల జేసె నన్న – మహా రోగులను – మరి మృతులను మహా – మహుండు స్వస్థుల మరి గావించెన్ – యేసు క్రీస్తుని

6. వర్నింప వాలను కాని వాడు మన కోసర మతడు – మరణమై మరల బ్రతికి నాడు – పరలోకమునకు – మరి వేంచేసిన – పరుడగు క్రీస్తుని – పాదము పట్టుము యేసు క్రీస్తుని

7. పరిశుద్ధ దూతల నాదముతో – ప్రభు యేసు క్రీస్తు – ప్రకాశ వస్త్ర మహిమలతో – పరము నుండి బహు – త్వరగా వచ్చును – దరలో నమ్మిన – నరులను బ్రోచును యేసు క్రీస్తుని

8. న్యాయంబు తీర్చు దినము గలదు – నమ్మని వారెల్ల – సాయంబు వెదకినను గన పడదు – సువార్త న్యాయము తీర్చును – నడవడి చొప్పున – నమ్మని పాపుల – నరకము జేర్చును యేసు క్రీస్తుని

9. నమ్మండీ నష్టము నొందక – యేసుని నమ్మిన – పొమ్మని చెప్పడు సుమ్మండి – ఇమ్ముగ కృపతో – నిలలో గాచును – పిమ్మట మోక్ష పురమున జేర్చును యేసు క్రీస్తు ని$keerthana$, $keerthana$Yaesu kriisthuni golva ranna – yii jagathiloana – eavvaru laeru vaani kanna – yaesuni vaakhyamu eavvari kabbunoa – dhoasamu vidi para vaasamu dhorakunu Yaesu kriisthuni

1. sathyudu nithyundaayananna yii sarva srushti chakka ga salipi nilipe nanna – vathyaa samulae – miyu laekundaga – sathyundu chaesenu – sarva jagambunu Yaesu kriisthuni

2. niraakaarudu nischaydanna – narula rakshimpa – naraava thaaru dai naadanna – narula paapamulu – pariharinchuta – korakai mariya kodukai puttenu. Yaesu kriisthuni

3. parisudhdhavanthu daayananna – prabhu yaesu nandha – paapamae gaana baduta sunna – parulanu gaavanu – dharaloa thirigenu – narula naduma bahu – nirapa raadhamuthoa Yaesu kriisthuni

4. bhaedhaa bhaedhamulu gaani boadha – naadhu donarinche – saadhu lellanu santhoashimpa – baadhalu badu sa dhrikthula thoadanu – saadhara vaakkulu – chakkaga palkenu Yaesu kriisthuni

5. Mahiloana manuju levvaraina – chaeya laenatti – mahimaa dhbhuthamula jaese nanna – mahaa roagulanu – mari mruthulanu mahaa – mahundu svasthula mari gaavinchen – Yaesu kriisthuni

6. varnimpa vaalanu kaani vaadu mana koasara mathadu – maranamai marala brathiki naadu – paraloakamunaku – mari vaenchaesina – parudagu kriisthuni – paadhamu pattumu Yaesu kriisthuni

7. parisudhdha dhuuthala naadhamuthoa – prabhu yaesu kriisthu – prakaasa vasthra mahimalathoa – paramu nundi bahu – thvaragaa vachchunu – dharaloa nammina – narulanu broachunu Yaesu kriisthuni

8. nyaayambu thiirchu dhinamu galadhu – nammani vaarella – saayambu vedhakinanu gana padadhu – suvaartha nyaayamu thiirchunu – nadavadi choppuna – nammani paapula – narakamu jaerchunu Yaesu kriisthuni

9. nammandii nashtamu nondhaka – yaesuni nammina – pommani cheppadu summandi – eimmuga krupathoa – nilaloa gaachunu – pimmata moaksha puramuna jaerchunu Yaesu kriisthu ni$keerthana$),
    ($keerthana$రండి యేసుని యొద్దకు$keerthana$, $keerthana$Pulipaaka Jagannadham$keerthana$, $keerthana$Worship$keerthana$, $keerthana$రండి యేసుని యొద్దకు – ప్రియులార మీరు – రండి యేసుని యొద్దకు – రండి రండి – రయమున పిలుచుచు – నుండెడి రక్షకు – డొసగెను ప్రానము రండి

1. మీరు పాపంబు త్యజించి – యేసుని కడకు – రారే వేగము విశ్వసించి – మీరు వచ్చినను – మిమ్మును త్రోయడు – చేరెడు వారిని – చేర్చును తన దరి రండి

2. మీకు బ్రతుకేమి శాశ్వతము – ప్రియ జనులారా – పోకుడి యాసించి లోకమును – లోకాసలకును – లొంగుట చేతను – మీకు ఘటిల్లును – మొండగు దుఃఖము రండి

3. మీరేల జాలము చేసెదరు – ప్రియులార వేగ – రారే కడు భాగ్య మొందెదరు – చేర వచ్చి చిర జీవము నొందుడ – పార ముదంబును – బడయగ దేవుడు రండి$keerthana$, $keerthana$Randi yaesuni yodhdhaku – priyulaara miiru – randi yaesuni yodhdhaku – randi randi – rayamuna piluchuchu – nundedi rakshaku – dosagenu praanamu Randi

1. miiru paapambu thyujinchi – yaesuni kadaku – raarae vaegamu visvasinchi – miiru vachchinanu – mimmunu throayadu – chaeredu vaarini – chaerchunu thana dhari Randi

2. miiku brathukaemi saasvathamu – priya janulaaraa – poakudi yaasinchi loakamunu – loakaasalakunu – longuta chaethanu – miiku ghatillunu – mondagu dhukkamu Randi

3. miiraela jaalamu chaesedharu – priyulaara vaega – raarae kadu bhaagya mondhedharu – chaera vachchi chira jiivamu nondhuda – paara mudhambunu – badayaga dhaevudu Randi$keerthana$),
    ($keerthana$యేసు నాధ కథా సుధారస$keerthana$, $keerthana$Purushotham Chowdhary$keerthana$, $keerthana$Worship$keerthana$, $keerthana$యేసు నాధ కథా సుధా రస – మిదిగ్పో పానము జేయరే – దోసకారి జనంబు లారా – దురిత్ భవముల బాయరే యేసు నాధ కథా

1. ఇహ పరంబు లెవనిచే సృజి యింప బడియెనొ చూడరే – అసహహ యా విభు డవతరించెను – అటని గునముల బాడరే యేసు నాధ కథా

2. దురిత భరితుల దుష్ట చరితుల – నరయ వచ్చెను చూడరే – స్థిరముగా మది నమ్మి యా ప్రభు – కరున మది కొని యాడరే యేసు నాధ కథా

3. పనికి మాలిన వేలుపుల దెస – పరుగు లెత్తుట మానరే – తనువు మీ కొరకిచ్చు క్రీస్తుని – దయకు పాత్రత బూనరే యేసు నాధ కథా

4. మరణ బలి రక్తమున మన అందరిని బ్రోవను వచ్చ్ ఎను – కరునతో పాపులుల పిలుచు గురు – దరికి పోవుద మిచ్చను యేసు నాధ కథా

5. పరమ తత్త్వ విదాన బోధలు బాగుగ ప్రకటించెను – చిర సుఖాస్పద పదము గోరిన – జీవులకు విని పించెను యేసు నాధ కథా

6. మరణమొందిన కొందరికి తా – మరల ప్రానము లిచ్చెను – వర మహాద్భుత కార్యముల ని ద్దర ననేక మొనర్చెను యేసు నాధ కథా

7. కుటిల బుద్దుల ద్రోచి సజ్జన – గోస్టి నుండుట గోరరే – దిటము గను నెమ్మదిని మీ రొందుటకు క్రీస్తుని జేఅరరే యేసు నాధ కథా$keerthana$, $keerthana$Yaeasu naadha kathaa sudhaa rasa – midhigpoa paanamu jaeyarae – dhoasakaari janambu laaraa – dhurith bhavamula baayarae Yaeasu naadha kathaa

1. eiha parambu levanichae sruji yimpa badiyeno chuudarae – asahaha yaa vibhu davatharinchenu – atani gunamula baadarae Yaeasu naadha kathaa

2. dhuritha bharithula dhushta charithula – naraya vachchenu chuudarae – sthiramugaa madhi nammi yaa prabhu – karuna madhi koni yaadarae Yaeasu naadha kathaa

3. paniki maalina vaelupula dhesa – parugu leththuta maanarae – thanuvu mii korakichchu kriisthuni – dhayaku paathratha buunarae Yaeasu naadha kathaa

4. marana bali rakthamuna mana andharini broavanu vachch enu – karunathoa paapulula piluchu guru – dhariki poavudha michchanu Yaeasu naadha kathaa

5. parama thathva vidhaana boadhalu baaguga prakatinchenu – chira sukhaaspadha padhamu goarina – jiivulaku vini pinchenu Yaeasu naadha kathaa

6. maranamondhina kondhariki thaa – marala praanamu lichchenu – vara mahaadhbhutha kaaryamula ni dhdhara nanaeka monarchenu Yaeasu naadha kathaa

7. kutila budhdhula dhroachi sajjana – goasti nunduta goararae – dhitamu ganu nemmadhini mii rondhutaku kriisthuni jaeararae Yaeasu naadha kathaa$keerthana$),
    ($keerthana$రారే యేసుని చూతము$keerthana$, $keerthana$Bethala John$keerthana$, $keerthana$Worship$keerthana$, $keerthana$రారే యేసుని చూతము – కోరిక తీర – రారే యేసుని చూ తము రారే యేసుని జూడ – రారాజై మన జీవా దార కరునామృత – సారమై యున్నాడు రారే యేసుని

1. సార హీనమగు సంసారాబ్దిలో చిక్కి – భారమ నుచి నీత నేరని వారైకి తారకమైన దేవకు – మారుడు యేసుడూ రార్చు చుండుటకు – భూరి సహాయ కారియై చె యూతకు – గోరి యిచ్చుచు క్షేమ – తీరంబునకు జేర్చ – దారి చూపుచు మీ విచార ముల్ తొలగించు రారే యేసుని

2. ఘోరమైన పాప భారంబు మోయుచు – దారి గాన క తారు మారు లైన నరుల – కూరిమితో పిలుచును – నార క బాద – లూరక తొలగించుచు – నీరసులంచు – భార ంబు తా మోయుచు – నోరి మదికము చూపి – నేరంబు బాపి శృంగారమైన మోక్ష – డ్వారమై యున్నాడు రారే యేసుని

3. కార్నుండును నిర్వి కారుడు దురి తోప – కారుండు సుద్ దాలం కారుండౌ యేసుని – నే రీతిగా వింటిమో – యా రీతి మోక్షారామమున చూతుము – సార వాక్య – దోరనిన్ పడి పోదము – దారునంబగు స్రమలు – బారు బారుగా నున్న – పోరి దాంటి ప్రభుని – జేరి సుఖింతము. రారే యేసుని

4. ఆ రంయపురి న బ్రే మారగించుచు నిత్య మా రోగ్య ముకు పొంది – సారె సారెకు ప్రభుని నారవముగ స్తోత్ రము – చారు తర దే వారాదనము చేతము – నో రార నా – పేరునే పూజింతము – దూరస్తులై యున్న – వారలన్ తన రక్త – ధారోదకముచే జే – కూర్చునట్లుగ జేయు రారే యేసుని$keerthana$, $keerthana$Rare yaesuni chuuthamu – koarika thiira – rare yaesuni chuu thamu rare yaesuni juuda – raaraajai mana jiivaa dhaara karunaamrutha – saaramai yunnaadu Rare yaesuni

1. Saara hiinamagu samsaaraabdhiloa chikki – bhaarama nuchi niitha naerani vaaraiki thaarakamaina dhaevaku – maarudu yaesuduu raarchu chundutaku – bhuuri sahaaya kaariyai che yuuthaku – goari yichchuchu kshaema – thiirambunaku jaercha – dhaari chuupuchu mii vichaara mul tholaginchu Rare yaesuni

2. ghoaramaina paapa bhaarambu moayuchu – dhaari gaana ka thaaru maaru laina narula – kuurimithoa piluchunu – naara ka baadha – luuraka tholaginchuchu – niirasulanchu – bhaara mbu thaa moayuchu – noari madhikamu chuupi – naerambu baapi srungaaramaina moaksha – dvaaramai yunnaadu Rare yaesuni

3. kaarnundunu nirvi kaarudu dhuri thoapa – kaarundu sudh dhaalam kaarundow yaesuni – nae riithigaa vintimoa – yaa riithi moakshaaraamamuna chuuthumu – saara vaakhya – dhoaranin padi poadhamu – dhaarunambagu sramalu – baaru baarugaa nunna – poari dhaanti prabhuni – jaeri sukhinthamu. Rare yaesuni

4. aa ramyapuri na brae maaraginchuchu nithya maa roagya muku pondhi – saare saareku prabhuni naaravamuga sthoath ramu – chaaru thara dhae vaaraadhanamu chaethamu – noa raara naa – paerunae puujinthamu – dhuurasthulai yunna – vaaralan thana raktha – dhaaroadhakamuchae jae – kuurchunatluga jaeyu Rare yaesuni$keerthana$),
    ($keerthana$రారో జనులారా$keerthana$, $keerthana$Purushotham Chowdhary$keerthana$, $keerthana$Worship$keerthana$, $keerthana$రారో జనులారా – వేగము గూడి – రారో ప్రియులార – శాశ్వతమైన – ఘన రక్షణ జేర – సారా సారముల్ – సమ్మతి గా జూచి – ధీరత్వమున క్రీస్తు జేరు దారి గోరి రారో

1. అను మానము లన్ని – మీరలు మాని – ఆద్యంతము లేని – కనికరము చేత – మనిల రక్షింపను – తన జీవము నిచ్చు – ఘనును క్రీస్తుని గొల్వ రారో

2. మన పాపము లన్ని మఓయను దేవునిచే బని బూని – మను జవ తారుడై – వినుట కద్బుతమైన – పను లెన్నో చేసి సిల్వను పడిన ఘను జేర రారో

3. పాపాత్ములగు వారి భారము ద్రుంచు – బలుడైన ఉపకారి – ఓపికథో తన – దాపు జేరిన వారి – సాపము తా మోసి – కాపాడు ఘను వేడ రారో

4. తన యాత్మ కు గీడు – గల్గించెడు – ఘనత లెల్లను పాడు – తనువు నిత్య ముగా – దని అభిమాన – మును వీడి మన క్రీస్తుని జడ గతి జూడ రారో

5. సకలాంత్ర్యామి – నిరాకారు – డొకడే అంతట సామి – ప్రకటముగా మర్త్యు – లకు నెల్ల మధ్యస్థు – డొకడే క్రీస్తుడు సంరక్షకుడై యిలకు వచ్చె రారో$keerthana$, $keerthana$Raaroa janulaaraa – vaegamu guudi – raaroa pryulaara – saasvathamaina – ghana rakshana jaera – saaraa saaramul – sammathi gaa juuchi – dhiirathvamuna kriisthu jaeru dhaari goari Raaroa

1. anu maanamu lanni – miiralu maani – aadhyanthamu laeni – kanikaramu chaetha – manila rakshimpanu – thana jiivamu nichchu – ghanunu kriisthuni golva Raaroa

2. mana paapamu lanni maoayanu dhaevunichae bani buuni – manu java thaarudai – vinuta kadhbuthamaina – panu lennoa chaesi silvanu padina ghanu jaera Raaroa

3. paapaathmulagu vaari bhaaramu dhrunchu – baludaina upakaari – oapikathoa thana – dhaapu jaerina vaari – saapamu thaa moasi – kaapaadu ghanu vaeda Raaroa

4. thana yaathma ku giidu – galginchedu – ghanatha lellanu paadu – thanuvu nithya mugaa – dhani abhimaana – munu viidi mana kriisthuni jada gathi juuda Raaroa

5. sakalaanthryaami – niraakaaru – dokadae anthata saami – prakatamugaa marthyu – laku nella madhyasthu – dokadae kriisthudu samrakshakudai yilaku vachche Raaroa$keerthana$),
    ($keerthana$యేసుని సుచరితమెంత$keerthana$, $keerthana$Andhra Kraisthava Keerthanalu$keerthana$, $keerthana$Worship$keerthana$, $keerthana$యేసుని సుచరిత మెంత పొనరినది – యెవ్వరు విని యెద – రీ జగతిన్ భాసుర నమను – బంధము కలిగిన – భక్తుల కిది సౌ – భాగ్యముగా యేసుని

1. దాసుల మొరలను తప్పక వినుచును – ధైర్యము నొసగెడి దాత సుమీ – దోస ముల గమి ద్రొయ బలము గల దొడ్డ దొరకు నుతిదూతల చేన్ యేసుని

2. పాప నరుల గని – పావనంబొనర్చను – భార మనని ఘన – బందువుడు – ఆ పరమ జనకు – నాజ్ఞ బడసి నెరి యాడ్యుడిడిమ – లొందె నుయిలన్ యేసుని

3. సిలువపై నిలచి – చేటు వడుచు మరి చివరౌ జనకుని – చిత్తమునన్ – చెలువగ మనవిని – జేసెన్ నరులకు శిక్ష తొలగుటకు – శ్రీకరుడౌ యేసుని

4. పాప రహిత అపార మహిమున పాత్ర మ మరి కుడి – పర్స్యమునన్ – పాపుల విషయము ప్రార్థన మొనర్చెడి – భావము గల హిత – భాస్కర్డౌ నా యేసుని

5. దుస్టులు నను గని – దూషన నుడువులు – దగ్దము లనక – దూరిన నా – ఇష్టుడు వడసిన యిడుమలు తలచి – యించుకపగ మది – నెంచను నా యేసుని$keerthana$, $keerthana$Yaesuni sucharitha mentha ponarinadhi – yevvaru vini yedha – rii jagathin bhaasura namanu – bandhamu kaligina – bhakthula kidhi sow – bhaagyamugaa Yaesuni

1. dhaasula moralanu thappaka vinuchunu – dhairyamu nosagedi dhaatha sumii – dhoasa mula gami dhroya balamu gala dhodda dhoraku nuthidhuuthala chaen Yaesuni

2. paapa narula gani – paavanambonarchanu – bhaara manani ghana – bandhuvudu – aa parama janaku – naajna badasi neri yaadyudidima – londhe nuyilan Yaesuni

3. siluvapai nilachi – chaetu vaduchu mari chivarau janakuni – chiththamunan – cheluvaga manavini – jaesen narulaku siksha tholagutaku – sriikarudow Yaesuni

4. paapa rahitha apaara mahimuna paathra ma mari kudi – parsyamunan – paapula vishayamu praardhana monarchedi – bhaavamu gala hitha – bhaaskardow naa Yaesuni

5. dhustulu nanu gani – dhuushana nuduvulu – dhagdhamu lanaka – dhuurina naa – eishtudu vadasina yidumalu thalachi – yinchukapaga madhi – nenchanu naa Yaesuni$keerthana$),
    ($keerthana$పోయెగా పోయెగా కాలము$keerthana$, $keerthana$Purushotham Chowdhary$keerthana$, $keerthana$Worship$keerthana$, $keerthana$పోయేగా పోయేగా – కాలము వెల్లి – పోయేగా పోయేగా – మాయ సంసార సం పద గూర్ప మరిగి – యాయు వంతయు వ్యర్థ – మై పోయె తరిగి పోయేగా పోయేగా

1. ఇలలో నెందరు నీ తో – నీడైన వారు – కల గాంచి మేల్కొనా – గతి అడసి నారు పోయేగా పోయేగా

2. జల బుద్బుదము ల్కంటె – చులకని బ్రతుకు – హల పోసి దీని యా – సలు గొయ్యి వెదకు పోయేగా పోయేగా

3. ఏన్నాల్లు సుఖ పెట్టె – నెరవౌ నీ మేను – కన్ను మూసిన నాడె – కాటి పాలౌను పోయేగా పోయేగా

4. మద మత్సరంబుల వెంబడి గూడి నీవు – హృదయా భి మానము – వదలు కొన్నావు పోయేగా పోయేగా

5. చెడు దుర్గునముల పో – షించుట విడువ – గడ బాట్లు నీ కనులు – గాననగ లేవ పోయేగా పోయేగా

6. జవ్వన బలౌచే – క్రొవ్వుచు నీవు – నవ్వులాటల ప్రొద్దు – నడిపి యున్నావు పోయేగా పోయేగా$keerthana$, $keerthana$Poayega poayega – kaalamu velli – poayega poayega – maaya samsaara sam padha guurpa marigi – yaayu vanthayu vyardha – mai poaye tharigi Poayega poayega

1. eilaloa nendharu nii thoa – niidaina vaaru – kala gaanchi maelkonaa – gathi adasi naaru Poayega poayega

2. jala budhbudhamu lkante – chulakani brathuku – hala poasi dhiini yaa – salu goyyi vedhaku Poayega poayega

3. aennaallu sukha pette – neravow nii maenu – kannu muusina naade – kaati paalownu Poayega poayega

4. madha mathsarambula vembadi guudi niivu – hrudhayaa bhi maanamu – vadhalu konnaavu Poayega poayega

5. chedu dhurgunamula poa – shinchuta viduva – gada baatlu nii kanulu – gaananaga laeva Poayega poayega

6. javvana balauchae – krovvuchu niivu – navvulaatala prodhdhu – nadipi yunnaavu Poayega poayega$keerthana$),
    ($keerthana$వినరే యేసు క్రీస్తు బోధ$keerthana$, $keerthana$Pulipaaka Jagannaadham$keerthana$, $keerthana$Worship$keerthana$, $keerthana$వినరే యేసు క్రీస్తు బోధ – మదిని – గొనరే – ఆతని సత్య బోధ – విశ్వాసమున మీరు – గొన యెదరు నిజముగ – గొప్ప భాఘ్యంబులు వినరే యేసు

1. దారి తొలగి యున్న – వారి నెల్లను బ్రోవ – కోరి వచ్చితి నంచు – కూర్మి యేసువు తెల్పె వినరే యేసు

2. మన ప్రానముల నెల్ల – మన కొరకు వహి యించి – మన యందు దయ చేత – తా ప్రాన మర్పించి వినరే యేసు

3. మారు మనసు నొంది – మరల రమ్మంచు వే – మారు పిలుచు యేసు – మైత్రిని తలచ్చు వినరే యేసు

4. తన యాజ్ఞ గైకొని – తన సేవ జేసెడి – మనుజుల కొసగును – మనసున నెమది వినరే యేసు

5. తాను నడచిన త్రోవ – తన జనులు త్రొక్కును – తానెపుడు చేయును – తగిన సహాయ్యంబు వినరే యేసు$keerthana$, $keerthana$Vinarae yaesu kriisthu boadha – madhini – gonarae – aathani sathya boadha – visvaasamuna miiru – gona yedharu nijamuga – goppa bhaaghyambulu Vinarae yaesu

1. dhaari tholagi yunna – vaari nellanu broava – koari vachchithi nanchu – kuurmi yaesuvu thelpe Vinarae yaesu

2. mana praanamula nella – mana koraku vahi yinchi – mana yandhu dhaya chaetha – thaa praana marpinchi Vinarae yaesu

3. maaru manasu nondhi – marala rammanchu vae – maaru piluchu yaesu – maithrini thalachchu Vinarae yaesu

4. thana yaajna gaikoni – thana saeva jaesedi – manujula kosagunu – manasuna nemadhi Vinarae yaesu

5. thaanu nadachina throava – thana janulu throkkunu – thaanepudu chaeyunu – thagina sahaayyambu Vinarae yaesu$keerthana$)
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
