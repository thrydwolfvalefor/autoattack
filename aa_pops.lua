-- AutoAttack: NM pops and drops -- built by tools/build_pops.py from the LandSandBoat
-- server project data (zones/*/npcs ???, mobs.yaml loot, globals/abyssea.lua). Read for one
-- command and dropped -- nothing kept in memory. Lines:
-- N name zone qm_ids x,y,z;... trade_items key_items script     (an NM and how it pops)
-- D name zone nm item:chance,... ki,... atma_ki,...           (what a mob drops; KI base 20%, red proc: always)
-- R ws skill element level jobs                                 (red proc weapon skills)
-- I id key / K id key                                           (item / key item names)
-- N name zone junction_ids spots - - unity:<RoE objective>:<accolades>   (Unity Wanted NMs, v9.80)
-- S item|ki id text                                            (where a pop item / key item comes from when no mob drops it, v9.78)
return [==[
N	Geush_Urvan	5	16798097	576,-38,125	1824		qm_geush_urvan
N	Golden-Tongued_Culberry	9	16814434	-270,31,257	18014,18016		qm_culberry
N	Goblin_Wolfman	11	16822469	-18,12,-118	4541		Scrawled_Writing
N	Bugbear_Matman	12	16826574	125,20,-61	1878		Moblin_Showman
N	Goblin_Collector	12	16826573	152,20,102	1827		qm_collector
N	Alkonost	15	16839087	54,31,414	2912		qm_alkonost
N	Arimaspi	15	16839088	438,32,358	2913		qm_arimaspi
N	Ashtaerh_the_Gallvexed	15	16839078	360,-16,-400	2914		qm_ashtaerh
N	Bloodeye_Vileberry	15	16839092,16839095,16839098	554,24,714;539,24,714;554,23,699		1467	qm_bloodeye_vileberry
N	Bloodguzzler	15	16839084	-155,64,590	2903		qm_bloodguzzler
N	Bombadeel	15	16839080	-358,8,-42	2909		qm_bombadeel
N	Clingy_Clare	15	16839085	150,18,90	2907		qm_clingy_clare
N	Eccentric_Eve	15	16839090,16839093,16839096	230,32,281;215,33,281;245,32,281		1459,1460,1461,1462,1463	qm_eccentric_eve
N	Fear_Gorta	15	16839089	630,34,410	2905		qm_fear_gorta
N	Hexenpilz	15	16839081	-182,3,32	2908		qm_hexenpilz
N	Keratyrannos	15	16839082	-134,47,416	2910		qm_keratyrannos
N	Kukulkan	15	16839091,16839094,16839097	-40,72,560;-40,69,575;-25,69,560		1464,1465,1466	qm_kukulkan
N	Lentor	15	16839083	-248,48,403	2904		qm_lentor
N	Sarcophilus	15	16839079	-235,-16,-120	2911		qm_sarcophilus
N	Siranpa-kamuy	15	16839086	370,2,10	2906		qm_siranpa-kamuy
N	Deviator	22	16867707	298,-1,-177	1756		qm_deviator
N	Provoker	22	16867709	-260,-0,72	1758		qm_provoker
N	Wailer	22	16867708	339,-2,144	1757		qm_wailer
N	Amaltheia	24	16875824	348,-11,264	15066		qm_amaltheia
N	Kurrea	24	16875825	-249,-16,41	5210		qm_kurrea
N	Gration	25	16879918	114,-16,39	12370,12359		qm_gration
N	Unstable_Cluster	29	16896175	310,-2,-706	1880		qm_unstable_cluster
N	Jailer_of_Hope	33	16912884	-693,-2,-62	1850,1851,1852		qm_jailer_of_hope
N	Jailer_of_Justice	33	16912885	-278,0,-463	1853,1854,1855		qm_jailer_of_justice
N	Jailer_of_Prudence	33	16912886	707,-1,22	1856,1870,1871		qm_jailer_of_prudence
N	Ixaern_MNK	34	16916819	460,0,540	1900		qm_ixaern_mnk
N	Jailer_of_Faith	35	16921029	-580,0,-645	1899		qm_jailer_of_faith
N	Abas	45	16961961	404,-16,-399	2922		qm_abas
N	Alectryon	45	16961962	-40,-8,34	2923,2949		qm_alectryon
N	Cannered_Noz	45	16961957	-354,4,251	2918		qm_cannered_noz
N	Chloris	45	16961966,16961969,16961972	161,1,-16;161,1,-1;161,0,-31		1469,1468,1471,1470	qm_chloris
N	Gancanagh	45	16961959	72,12,-49	2920		qm_gancanagh
N	Glavoid	45	16961967,16961970,16961973	197,32,401;197,35,416;212,34,401		1474,1472,1475,1473	qm_glavoid
N	Halimede	45	16961954	-235,15,-603	2915		qm_halimede
N	Hedetet	45	16961960	-280,7,128	2921,2948		qm_hedetet
N	Lachrymater	45	16961965	-218,-1,-300	2926		qm_lachrymater
N	Lacovie	45	16961968,16961971,16961974	-326,24,432;-336,24,442;-316,24,442		1477,1476	qm_lacovie
N	Muscaliet	45	16961964	247,46,290	2925,2950		qm_muscaliet
N	Ophanim	45	16961956	-195,-17,-164	2945,2946,2917		qm_ophanim
N	Tefenet	45	16961963	-128,15,239	2924		qm_tefenet
N	Treble_Noctules	45	16961958	185,-20,-151	2919,2947		qm_treble_noctules
N	Vetehinen	45	16961955	75,-1,-437	2916		qm_vetehinen
N	Gotoh_Zha_the_Redolent	51	16986623	-340,-32,675	2575		qm3
N	Iriz_Ima	51	16986622	257,-23,121	2577		qm2
N	Tinnin	51	16986624	276,-0,-695	2573		qm4
N	Vulpangue	51	16986621	-696,-8,-127	2580		qm1
N	Dea	52	16990605	-32,-33,485	2576		qm2
N	Lividroot_Amooshah	52	16990604	331,-10,183	2578		qm1
N	Lil_Apkallu	54	16998898	491,-2,167	2601		qm1
N	Nuhn	54	16998901	-453,-7,388	2596		qm4
N	Velionis	54	16998899	313,-4,26	2600		qm2
N	Zareehkl_the_Jubilant	54	16998900	178,-5,181	2598		qm3
N	Anantaboga	61	17027517	-364,-14,362	2587		qm3
N	Brass_Borer	61	17027515	403,-28,122	2590		qm1
N	Claret	61	17027516	501,-9,53	2591		qm2
N	Khromasoul_Bhurborlor	61	17027518	88,-22,72	2585		qm4
N	Sarameya	61	17027519	323,-14,-602	2583		qm5
N	Achamoth	62	17031611	-34,10,339	2586		qm4
N	Big_Bomb	62	17031608	-234,14,287	2384		qm1
N	Dextrose	62	17031609	-140,10,464	2589		qm2
N	Reacton	62	17031610	19,-10,216	2588		qm3
N	Chamrosh	65	17043917	209,15,-285	2581		qm1
N	Iriri_Samariri	65	17043918	-119,7,-79	2579		qm2
N	Chigre	68	17056372	-218,35,14	2602		qm3
N	Nosferatu	68	17056369	-199,9,-62	2584		qm1
N	Pandemonium_Warden	68	17056370	200,34,-140	2572		qm2
N	Armed_Gears	72	17072281	-20,-4,-183	2574		qm_armed_gears
N	Cheese_Hoarder_Gigiroon	72	17072280	-185,-8,20	2582		qm_cheese_hoarder_gigiroon
N	Ob	72	17072279	549,0,-140	2592		qm_ob
N	Wulgaru	72	17072282	-20,-4,207	2597		qm_wulgaru
N	Experimental_Lamia	79	17101293	-771,-12,322	2595		qm2
N	Mahjlaef_the_Paintorn	79	17101294	697,-7,526	2594		qm3
N	Tyger	79	17101295	-756,-12,633	2593		qm4
N	Verdelet	79	17101292	418,-20,-74	2599		qm1
N	Vegnix_Greenthumb	105	17207798	-408,-24,413		1085,1088,1106	qm1
N	Chuglix_Berrypaws	110	17228321	-686,-32,-370		1086,1089,1106	qm1
N	Chaos_Elemental	112	17236284	-335,-26,-49	613		qm1
N	Yara_Ma_Yha_Who	117	17257007	271,-1,-335	4509		qm2
N	Dribblix_Greasemaw	120	17269192	204,0,-239		1087,1090,1106	qm1
N	Edacious_Opo-opo	124	17285617	546,0,-433	4468,4596		qm1
N	Kappa_Akuso	124	17285685	203,0,82		470	qm3
N	Kappa_Biwa	124	17285685	203,0,82		470	qm3
N	Kappa_Bonze	124	17285685	203,0,82		470	qm3
N	Behemoth	127	17297459	-269,-20,74	3341,3342		qm_behemoth
N	King_Behemoth	127	17297459	-269,-20,74	3341,3342		qm_behemoth
N	Adamantoise	128	17301543	1,0,-36	3343,3344		qm_adamantoise
N	Aspidochelone	128	17301543	1,0,-36	3343,3344		qm_adamantoise
N	Byakko	130	17310002	-411,-70,400	1422,1423		qm3
N	Genbu	130	17310000,17310107	254,-70,517;254,-70,517	1424,1425		qm1
N	Seiryu	130	17310001	569,-70,-82	1418,1419		qm2
N	Suzaku	130	17310003	-511,-70,-269	1420,1421		qm4
N	Adamastor	132	17318476	-716,16,640	2894		qm_adamastor
N	Baba_Yaga	132	17318480	-73,19,135	2898		qm_baba_yaga
N	Briareus	132	17318485,17318488,17318491	-180,8,260;-170,8,270;-190,7,270		1482,1483,1484	qm_briareus
N	Carabosse	132	17318486,17318489,17318492	11,18,148;-4,18,148;26,20,148		1485,1486	qm_carabosse
N	Dozing_Dorian	132	17318473	697,41,283	2891		qm_dozing_dorian
N	Grandgousier	132	17318478	-398,-0,-322	2896		qm_grandgousier
N	Hadhayosh	132	17318487,17318490,17318493	434,24,41;410,25,41;449,24,41		1478,1479,1481,1480	qm_hadhayosh
N	La_Theine_Liege	132	17318479	82,16,194	2897		qm_la_theine_liege
N	Lugarhoo	132	17318484	-87,24,-512	2902		qm_lugarhoo
N	Megantereon	132	17318475	-764,-8,121	2893		qm_megantereon
N	Nguruvilu	132	17318481	310,24,-524	2899		qm_nguruvilu
N	Pantagruel	132	17318477	-357,8,164	2895		qm_pantagruel
N	Poroggo_Dom_Juan	132	17318482	406,26,-543	2900		qm_poroggo_dom_juan
N	Toppling_Tuber	132	17318483	-325,39,201	2901		qm_toppling_tuber
N	Trudging_Thomas	132	17318474	279,24,-82	2892		qm_trudging_thomas
N	One-eyed_Gwajboj	149	17388027	-33,4,-217	1095	220,221	Village_Well
N	Three-eyed_Prozpuz	149	17388027	-33,4,-217	1095	220,221	Village_Well
N	Fafnir	154	17408033	82,7,42	3339,3340		qm_fafnir
N	Nidhogg	154	17408033	82,7,42	3339,3340		qm_fafnir
N	Alkyoneus	158	17424518	-300,-176,20	2385		qm1
N	Pallas	158	17424519	-300,-160,20	2386		qm2
N	Beryl-footed_Molberry	159	17428862	-60,-1,5	1266		qm4
N	Crimson-toothed_Pawberry	159	17428863	-40,-24,29	1183		qm_crimson_pawberry
N	Death_from_Above	159	17428865	50,-1,-71	1267		qm7
N	Sacrificial_Goblet	159	17428864	300,1,258	1184		qm6
N	Sozu_Rogberry	159	17428868	221,-9,260	2387		qm_sozu_rogberry
N	Hakutaku	160	17433012	26,23,-310	1298		qm_hakutaku
N	Rancor_Torch	160	17433063	119,13,-320	1139		_4ge
N	Morion_Worm	173	17486216	-63,-5,105	643		qm1
N	Cancer	174	17490254	-25,-13,-148	4514		qm2
N	Brigandish_Blade	177	17502582	0,-2,-281	16575		qm2
N	Kirin	178	17506693	-79,33,0	1404,1406,1405,1407		qm2
N	Ullikummi	178	17506694	740,-100,-580	2388		qm3
N	Chocoboleech	191	17559876	-471,4,-5	1898		qm1
N	Awd_Goggie	197	17584456	124,-35,-75	4365		qm1
N	Awd_Goggie	197	17584457	44,-3,195	4365		qm2
N	Awd_Goggie	197	17584458	4,-3,285	4529		qm3
N	Awd_Goggie	197	17584459	-75,-3,244	4529		qm4
N	Awd_Goggie	197	17584460	-337,-4,-253	4530		qm5
N	Awd_Goggie	197	17584461	-141,-34,21	4530		qm6
N	Awd_Goggie	197	17584462	-253,-2,253	4531		qm7
N	Guardian_Statue	200	17596816	-162,-1,224	1094		Oaken_Box
N	Altedour_I_Tavnazia	204	17613246	-53,-16,38	1098		qm1
N	Tarasque	205	17617179	126,18,166	1189		qm1
N	Tribunus_VII-I	208	17629669	-50,-1,-139	1190		qm2
N	Berstuk	215	17658359	-280,-4,-39	3080		qm_berstuk
N	Blazing_Eruca	215	17658352	233,20,-243	3073		qm_blazing_eruca
N	Drekavac	215	17658356	-158,-0,220	3077		qm_drekavac
N	Gaizkin	215	17658354	-132,0,1	3075		qm_gaizkin
N	Granite_Borer	215	17658351	401,20,-283	3072		qm_granite_borer
N	Itzpapalotl	215	17658367	440,20,-194		1488,1489,1490	qm_itzpapalotl_1
N	Itzpapalotl	215	17658371	425,20,-194		1488,1489,1490	qm_itzpapalotl_2
N	Itzpapalotl	215	17658375	440,21,-179		1488,1489,1490	qm_itzpapalotl_3
N	Kampe	215	17658358	-402,4,-201	3079		qm_kampe
N	Kharon	215	17658355	-404,-4,201	3076		qm_kharon
N	Maahes	215	17658360	214,20,-94	3081		qm_maahes
N	Mielikki	215	17658363	481,20,40	3084		qm_mielikki
N	Nightshade	215	17658361	410,20,13	3082		qm_nightshade
N	Pallid_Percy	215	17658353	281,20,174	3075		qm_pallid_percy
N	Smok	215	17658364	-538,-7,-26		1497	qm_smok_1
N	Smok	215	17658368	-530,-5,-39		1497	qm_smok_2
N	Smok	215	17658372	-547,-5,-13		1497	qm_smok_3
N	Svarbhanu	215	17658357	-545,-12,-72	3078		qm_svarbhanu
N	Titlacauan	215	17658365	-404,-4,246		1493,1494,1495,1496	qm_titlacauan_1
N	Titlacauan	215	17658369	-389,-4,246		1493,1494,1495,1496	qm_titlacauan_2
N	Titlacauan	215	17658373	-397,-3,259		1493,1494,1495,1496	qm_titlacauan_3
N	Ulhuadshi	215	17658366	351,19,210		1491,1492	qm_ulhuadshi_1
N	Ulhuadshi	215	17658370	361,20,199		1491,1492	qm_ulhuadshi_2
N	Ulhuadshi	215	17658374	340,20,220		1491,1492	qm_ulhuadshi_3
N	Wherwetrice	215	17658362	198,20,109	3083		qm_wherwetrice
N	Amarok	218	17670592	-558,0,161	3231,3232,3238		qm_amarok
N	Bennu	218	17670604	91,-1,-140		1522	qm_bennu_1
N	Bennu	218	17670608	102,0,-151		1522	qm_bennu_2
N	Bennu	218	17670612	80,0,-129		1522	qm_bennu_3
N	Bugul_Noz	218	17670600	-608,-1,-397	3243		qm_bugul_noz
N	Chickcharney	218	17670598	36,0,-240	3240		qm_chickcharney
N	Dragua	218	17670603	-221,1,-335		1521	qm_dragua_1
N	Dragua	218	17670607	-221,1,-350		1521	qm_dragua_2
N	Dragua	218	17670611	-221,1,-320		1521	qm_dragua_3
N	Emperador_de_Altepa	218	17670594	-491,0,-611	3234,3244		qm_emperador_de_altepa
N	Ironclad_Smiter	218	17670591	-744,-17,-696	3230,3236		qm_ironclad_smiter
N	Orthrus	218	17670602	-400,0,112		1520	qm_orthus_1
N	Orthrus	218	17670606	-400,1,97		1520	qm_orthus_2
N	Orthrus	218	17670610	-400,0,127		1520	qm_orthus_3
N	Rani	218	17670601	-812,-9,-379		1518,1519	qm_rani_1
N	Rani	218	17670605	-801,-8,-368		1518,1519	qm_rani_2
N	Rani	218	17670609	-823,-8,-390		1518,1519	qm_rani_3
N	Sharabha	218	17670596	-314,0,308	3237		qm_sharabha
N	Shaula	218	17670593	-71,0,408	3233,3242		qm_shaula
N	Tablilla	218	17670595	-877,-8,-524	3235		qm_tablilla
N	Vadleany	218	17670599	-56,1,123	3241		qm_vadleany
N	Waugyl	218	17670597	-408,1,-299	3239		qm_waugyl
N	Alfard	254	17818092	310,-32,173		1530	qm_alfard_1
N	Alfard	254	17818096	310,-34,158		1530	qm_alfard_2
N	Alfard	254	17818100	310,-39,190		1530	qm_alfard_3
N	Amphitrite	254	17818094	-147,-32,-221		1532	qm_amphitrite_1
N	Amphitrite	254	17818098	-137,-32,-231		1532	qm_amphitrite_2
N	Amphitrite	254	17818102	-162,-32,-221		1532	qm_amphitrite_3
N	Azdaja	254	17818093	-568,-167,138		1531	qm_azdaja_1
N	Azdaja	254	17818097	-552,-169,138		1531	qm_azdaja_2
N	Azdaja	254	17818101	-583,-167,138		1531	qm_azdaja_3
N	Bomblix_Flamefinger	254	17818084	556,24,-318	3264,3274		qm_bomblix_flamefinger
N	Burstrox_Powderpate	254	17818090	397,40,-436	3273		qm_burstrox_powderpate
N	Ika-Roa	254	17818088	158,-30,-215	3270		qm_ika_roa
N	Ironclad_Sunderer	254	17818081	502,26,503	3260,3266		qm_ironclad_sunderer
N	Lorelei	254	17818089	-192,-32,481	3271		qm_lorelei
N	Minaruja	254	17818086	340,-15,-117	3267		qm_minaruja
N	Ningishzida	254	17818082	380,-31,240	3261,3262,3268		qm_ningishzida
N	Raja	254	17818091	481,56,680		1529,1528	qm_raja_1
N	Raja	254	17818095	496,57,680		1529,1528	qm_raja_2
N	Raja	254	17818099	466,57,680		1529,1528	qm_raja_3
N	Teekesselchen	254	17818085	320,48,644	3265		qm_teekesselchen
N	Teugghia	254	17818083	-68,-7,657	3263,3272		qm_teugghia
N	Xibalba	254	17818087	-488,-168,212	3269		qm_xibalba
N	Mastop	261	17846833	-280,0,-290	6014		qm_mastop
N	Supernal_Chapuli	261	17846831	160,0,-400	6012		qm_supernal
N	Taxet	261	17846834	-280,0,-290	6015		qm_taxet
N	Transcendent_Scorpion	261	17846832	-230,-0,36	6013		qm_transcendent_s
N	Unfettered_Twitherym	261	17846830	278,0,-129	6011		qm_unfettered
N	Minax_Bugard	216	17662556	521,16,-271	3085		qm1
N	Sirrush	216	17662557	347,16,-438	3086		qm2
N	Funereal_Apkallu	216	17662558	180,-23,287	3087		qm3
N	Manohra	216	17662559	121,-8,-121	3088		qm4
N	Cep-Kamuy	216	17662560	-161,-16,639	3089		qm5
N	Ironclad_Observer	216	17662561	-199,-32,77	3090		qm6
N	Nehebkau	216	17662562	321,24,-354	3091		qm7
N	Avalerion	216	17662563	41,-16,80	3092		qm8
N	Karkatakam	216	17662564	201,-16,521	3093,3094		qm9
N	Nonno	216	17662565	718,1,-485	3095		qm10
N	Tuskertrap	216	17662566	-23,-24,657	3096		qm11
N	Npfundlwa	216	17662567	411,-8,49	3097		qm12
N	Cirein-croin	216	17662568,17662572,17662576	39,-16,520;54,-16,520;39,-16,535		1504,1505	qm13
N	Amhuluk	216	17662569,17662573,17662577	0,-16,-50;15,-16,-50;0,-16,-35		1501,1502,1503	qm14
N	Sobek	216	17662570,17662574,17662578	429,24,-376;443,24,-370;416,23,-384		1498,1499,1500	qm15
N	Ironclad_Pulverizer	216	17662571,17662575,17662579	-199,-32,160;-214,-31,160;-199,-32,145		1506,1507	qm16
N	Khalkotaur	217	17666576	-116,-40,-202	3098		qm1
N	Quasimodo	217	17666577	-279,-41,-367	3099		qm2
N	Iku-Turso	217	17666578	243,-32,241	3100		qm3
N	Dvalinn	217	17666579	-639,-48,-479	3101		qm4
N	Kadraeth_the_Hatespawn	217	17666580	-475,-40,-282	3102		qm5
N	Rakshas	217	17666581	-204,-40,-28	3103		qm6
N	Seps	217	17666582	-240,-40,-718	3104		qm7
N	Xan	217	17666583	120,-40,-553	3105		qm8
N	Chhir_Batti	217	17666584	-396,-32,358	3106		qm9
N	Armillaria	217	17666585	-397,-32,196	3107		qm10
N	Pascerpot	217	17666586	-214,-48,-593	3108		qm11
N	Gnawtooth_Gary	217	17666587	-345,-39,-644	3109		qm12
N	Bukhis	217	17666588,17666592,17666596	-202,-40,-281;-202,-40,-266;-202,-40,-296		1508,1509,1510	qm13
N	Sedna	217	17666589,17666593,17666597	404,-32,391;404,-31,376;403,-32,406		1511,1512	qm14
N	Durinn	217	17666590,17666594,17666598	-572,-47,-555;-556,-48,-565;-572,-48,-570		1513,1514,1515	qm15
N	Karkadann	217	17666591,17666595,17666599	-158,-32,118;-158,-31,103;-158,-32,88		1516,1517	qm16
N	Ironclad_Triturator	253	17813949	-15,-175,56	3245,3251		qm1
N	Dhorme_Khimaira	253	17813950	-281,-156,268	3253,3247,3246		qm2
N	Blanga	253	17813951	-615,-40,-16	3248,3257		qm3
N	Yaguarogui	253	17813952	427,0,-417	3259,3249		qm4
N	Koghatu	253	17813953	-116,-176,5	3250		qm5
N	Upas-Kamuy	253	17813954	-214,-184,449	3252		qm6
N	Veri_Selen	253	17813955	1,-140,477	3254		qm7
N	Anemic_Aloysius	253	17813956	458,-53,126	3255		qm8
N	Chillwing_Hwitti	253	17813957	-481,-20,-82	3256		qm9
N	Audumbla	253	17813958	337,21,-279	3258		qm10
N	Pantokrator	253	17813959,17813963,17813967	-199,-176,156;-199,-175,141;-199,-176,171		1523,1524	qm11
N	Apademak	253	17813960,17813964,17813968	-333,-156,362;-333,-156,347;-333,-157,377		1525	qm12
N	Isgebind	253	17813961,17813965,17813969	161,-116,472;176,-113,472;146,-117,472		1526	qm13
N	Resheph	253	17813962,17813966,17813970	422,-51,156;433,-52,145;411,-51,166		1527	qm14
N	Hugemaw_Harold	101	17191543,17191544,17191545	522,-30,-41;238,-20,-160;565,-10,-378			unity:817:200
N	Bounding_Belinda	107	17216190,17216191,17216192	-208,20,-437;-520,40,-199;-154,-0,-201			unity:818:200
N	Prickly_Pitriv	116	17253079,17253080,17253081	143,-13,110;362,0,-195;-246,-1,-107			unity:819:200
N	Ironhorn_Baldurno	102	17195686,17195687,17195688	-123,-8,-44;-269,-16,-161;119,8,-159			unity:820:400
N	Sleepy_Mabel	108	17220174,17220175,17220176	-315,48,565;-80,8,83;-119,-32,-199			unity:821:400
N	Valkurm_Imperator	103	17199760,17199761,17199762	-403,-16,321;-360,0,-41;719,0,-84			unity:822:1500
N	Serpopard_Ninlil	117	17257084,17257085,17257086	81,-8,-242;-442,-40,-154;76,8,40			unity:823:400
N	Abyssdiver	118	17261207,17261208,17261209	446,0,-319;442,0,200;19,-16,93			unity:824:1500
N	Intuila	4	16794044,16794045,16794046	583,-21,848;199,-28,563;361,-20,320			unity:825:1500
N	Emperor_Arthro	104	17203897,17203898,17203899	85,0,-201;81,0,363;313,-16,-515			unity:826:1800
N	Orcfeltrap	2	16785786,16785787,16785788	126,-7,-440;153,-9,-511;78,-6,-603			unity:827:1500
N	Lumber_Jill	105	17207879,17207880,17207881	-637,-24,404;310,9,147;-163,-24,-163			unity:828:2100
N	Joyous_Green	109	17224359,17224360,17224361	281,24,-52;-26,24,-155;115,24,414			unity:829:1800
N	Strix	110	17228386,17228387,17228388	-678,-32,-483;-481,-8,118;208,8,46			unity:830:2100
N	Warblade_Beak	119	17265300,17265301,17265302	675,-16,-482;-70,7,-110;336,-9,-132			unity:831:1800
N	Arke	120	17269271,17269272,17269273	242,16,-118;-277,8,41;597,24,199			unity:832:2100
N	Largantua	111	17232297,17232298,17232299	445,-0,-206;399,0,38;240,-0,128			unity:833:2100
N	Beist	112	17236358,17236359,17236360	401,-0,-245;353,-8,-67;344,-8,111			unity:834:2100
N	Jester_Malatrix	126	17293792,17293793,17293794	140,-21,23;-160,-20,77;-122,-19,216			unity:835:1500
N	Cactrot_Veloz	114	17244662,17244663,17244664	-71,8,-328;246,-10,412;344,1,-211			unity:836:1800
N	Woodland_Mender	124	17285707,17285708,17285709	-231,0,-398;231,0,-403;34,-0,125			unity:837:1800
N	Sybaritic_Samantha	123	17281663,17281664,17281665	-402,16,-415;-403,0,-192;71,0,397			unity:854:1500
N	Keeper_of_Heiligtum	121	17273425,17273426,17273427	433,0,-480;443,0,-37;400,0,-273			unity:855:1800
N	Douma_Weapon	122	17277235,17277236,17277237	47,-2,-92;-59,-2,-124;-184,-8,-56			unity:856:2100
N	King_Uropygid	125	17289806,17289807,17289808	-394,-0,-518;-519,0,-80;149,0,251			unity:857:2100
N	Vedrfolnir	113	17240524,17240525,17240526	163,8,156;-32,-0,80;196,8,-4			unity:858:2400
N	Immanibugard	24	16875918,16875919,16875920	-168,-16,117;200,0,-89;398,1,-144			unity:859:1500
N	Tiyanak	25	16879997,16879998,16879999	-66,-15,19;-223,-31,119;298,25,-342			unity:860:1800
N	Muut	7	16806389,16806390,16806391	-357,-4,240;-595,-4,119;-240,-4,-75			unity:861:2100
N	Camahueto	5	16798157,16798158,16798159	-241,-19,-303;-605,-48,-124;-639,-39,-16			unity:862:2400
N	Voso	213	17649908,17649909,17649910	-118,0,121;-40,6,51;49,6,171			unity:863:1800
N	Mephitas	200	17596876,17596877,17596878	-168,19,322;-361,19,283;-260,19,234			unity:864:2100
N	Coca	205	17617281,17617282,17617283	7,4,232;-111,4,111;-50,4,289			unity:865:2100
N	Ayapec	153	17404424,17404425,17404426	20,10,69;51,-18,-155;-167,9,-92			unity:866:2100
N	Specter_Worm	174	17490331,17490332,17490333	-21,21,4;40,0,167;158,-8,-60			unity:867:2100
N	Azrael	160	17433102,17433103,17433104	38,36,-86;29,36,-192;-5,36,-364			unity:868:2400
N	Borealis_Shadow	204	17613282,17613283,17613284	44,-15,150;124,-23,61;-148,-16,-70			unity:869:2400
N	Garbage_Gel	167	17461593,17461594,17461595	66,0,-26;68,1,-291;-223,-0,-98			unity:891:1800
N	Bakunawa	176	17498679,17498680,17498681	-48,20,-202;-100,10,-299;-305,49,-255			unity:892:2100
N	Azure-toothed_Clawberry	159	17429036,17429037,17429038	226,0,-25;-97,-0,-60;-182,-0,20			unity:893:2100
N	Vermillion_Fishfly	24	16875918,16875919,16875920	-168,-16,117;200,0,-89;398,1,-144			unity:894:2100
N	Volatile_Cluster	25	16879997,16879998,16879999	-66,-15,19;-223,-31,119;298,25,-342			unity:895:2400
N	Kubool_Ja's_Mhuufya	51	16986843,16986844,16986845	361,-16,-52;184,-20,-94;105,-20,48			unity:896:2100
N	Grand_Grenade	61	17027633,17027634,17027635	-440,-14,405;-588,-14,278;-280,-14,241			unity:897:2400
N	Centurio_XX-I	208	17629791,17629792,17629793	814,2,-561;778,2,-657;822,-8,-383			unity:898:2100
N	Vidmapire	72	17072392,17072393,17072394	-113,-8,113;-113,-8,-73;73,-4,-73			unity:899:2400
N	Sovereign_Behemoth	127	17297497,17297498,17297499	-247,-20,32;-49,-4,-6;161,4,-86			unity:914:3100
N	Hidhaegg	153	17404424,17404425,17404426	20,10,69;51,-18,-155;-167,9,-92			unity:915:3100
N	Tolba	128	17301599,17301600,17301601	-46,-0,3;-127,-0,-43;-66,0,-50			unity:916:3100
N	Carousing_Celine	204	17613282,17613283,17613284	44,-15,150;124,-23,61;-148,-16,-70			unity:918:2400
N	Glazemane	113	17240524,17240525,17240526	163,8,156;-32,-0,80;196,8,-4			unity:919:2400
N	Wyvernhunter_Bambrox	212	17645908,17645909,17645910	-76,0,198;-119,0,42;-209,1,154			unity:920:2400
N	Thu'ban	51	16986843,16986844,16986845	361,-16,-52;184,-20,-94;105,-20,48			unity:921:3100
N	Sarama	61	17027633,17027634,17027635	-440,-14,405;-588,-14,278;-280,-14,241			unity:922:3100
N	Shedu	79	17101404,17101405,17101406	681,0,442;593,-8,321;742,-4,391			unity:923:3100
N	Tumult_Curator	68	17056482,17056483,17056484	164,37,-44;289,39,24;244,40,124			unity:924:4100
D	Hugemaw_Harold	101	1	6312:A,8974:U		
D	Bounding_Belinda	107	1	6313:A,8975:U		
D	Prickly_Pitriv	116	1	6314:A,8976:U		
D	Ironhorn_Baldurno	102	1	6315:A,8977:U		
D	Sleepy_Mabel	108	1	6316:A,8978:U		
D	Valkurm_Imperator	103	1	6317:A,8979:U		
D	Serpopard_Ninlil	117	1	6318:A,8980:U		
D	Abyssdiver	118	1	6319:A,8981:U		
D	Intuila	4	1	6320:A,8982:U		
D	Emperor_Arthro	104	1	6321:A,8983:U		
D	Orcfeltrap	2	1	6322:A,8984:U		
D	Lumber_Jill	105	1	6323:A,8985:U		
D	Joyous_Green	109	1	6324:A,8986:U		
D	Strix	110	1	6325:A,8987:U		
D	Warblade_Beak	119	1	6326:A,8988:U		
D	Arke	120	1	6327:A,8989:U		
D	Largantua	111	1	6328:A,8990:U		
D	Beist	112	1	6329:A,8991:U		
D	Jester_Malatrix	126	1	6330:A,8992:U		
D	Cactrot_Veloz	114	1	6331:A,8993:U		
D	Woodland_Mender	124	1	6332:A,8994:U		
D	Sybaritic_Samantha	123	1	6350:A,9027:U		
D	Keeper_of_Heiligtum	121	1	6351:A,9028:U		
D	Douma_Weapon	122	1	6352:A,9029:U		
D	King_Uropygid	125	1	6353:A,9030:U		
D	Vedrfolnir	113	1	6354:A,9031:U		
D	Immanibugard	24	1	6357:A,9047:U		
D	Tiyanak	25	1	6356:A,9046:U		
D	Muut	7	1	6358:A,9048:U		
D	Camahueto	5	1	6359:A,9051:U		
D	Voso	213	1	6360:A,9054:U		
D	Mephitas	200	1	6361:A,9055:U		
D	Coca	205	1	6362:A,9056:U		
D	Ayapec	153	1	6363:A,9057:U		
D	Specter_Worm	174	1	6364:A,9058:U		
D	Azrael	160	1	6365:A,9059:U		
D	Borealis_Shadow	204	1	6366:A		
D	Garbage_Gel	167	1	6382:A,9092:U		
D	Bakunawa	176	1	6383:A,9093:U		
D	Azure-toothed_Clawberry	159	1	6384:A,9094:U		
D	Vermillion_Fishfly	24	1	6385:A,9095:U		
D	Volatile_Cluster	25	1	6386:A,9096:U		
D	Kubool_Ja's_Mhuufya	51	1	6387:A,9097:U		
D	Grand_Grenade	61	1	6388:A,9098:U		
D	Centurio_XX-I	208	1	6390:A,9104:U		
D	Vidmapire	72	1	6389:A,9103:U		
D	Sovereign_Behemoth	127	1	6405:A,9151:U		
D	Hidhaegg	153	1	6404:A,9149:U		
D	Tolba	128	1	6403:A,9150:U		
D	Carousing_Celine	204	1	6484:A,9208:U		
D	Glazemane	113	1	6483:A,9207:U		
D	Wyvernhunter_Bambrox	212	1	6485:A,9209:U		
D	Thu'ban	51	1	6480:A,9204:U		
D	Sarama	61	1	6481:A,9205:U		
D	Shedu	79	1	6482:A,9206:U		
D	Tumult_Curator	68	1	6479:A,9203:U		
D	Aipaloovik	1	1	868:U		
D	Fishtrap	1	0	1727:U,1617:VR		
D	Flytrap	1	0	1617:R		
D	Giant_Pugil	1	0	1727:U,4484:R		
D	Ooze	1	0	1727:U,637:R		
D	Protozoan_fished	1	0	1727:U,637:R		
D	Snipper_fished	1	0	936:C,4400:R,881:VR		
D	Stubborn_Dredvodd	1	1	15296:A,14667:U,15326:C		
D	Thickshell_fished	1	0	936:C,4400:VR		
D	Thunder_Elemental	1	0	4108:A,4108:C,4108:C		
D	Vodyanoi	1	1	14335:C,15368:U		
D	Water_Elemental	1	0	4109:A,4109:C,4109:C		
D	Battrap	2	0	1617:R		
D	Beady_Beetle	2	0	846:C,894:R		
D	Birdtrap	2	0	1617:R		
D	Bulldog_Bats	2	0	922:C,891:C		
D	Clipper_fished	2	0	936:C,4400:R,881:VR		
D	Digger_Wasp	2	0	846:U,925:VR		
D	Diving_Beetle	2	0	894:R,846:C		
D	Fishtrap	2	0	1727:U,1617:VR		
D	Flytrap	2	0	1617:R		
D	Forest_Tiger	2	0	884:C,861:U		
D	Fosse_Pugil	2	0	868:U		
D	Ghoul_blm	2	0	880:C,940:R		
D	Ghoul_war	2	0	880:C,940:R		
D	Glide_Bomb	2	0	928:C,17316:U		
D	Hercules_Beetle	2	1	894:C,15422:U,846:VC		
D	Land_Pugil	2	0	868:U		
D	Marsh_Funguar	2	0	4374:C,4373:U		
D	Mycophile	2	1	14884:C		
D	Orctrap	2	1	1617:C,17792:U,15291:R		
D	Poison_Funguar_Carpenters	2	0	4374:C,4373:R		
D	Sabertooth_Tiger_CL_BD	2	0	884:VC,861:U		
D	Shrieker_Carpenters_Landing	2	0	4374:C,4373:U		
D	Snipper_fished	2	0	936:C,4400:R,881:VR		
D	Specter_Bat	2	0	922:C,891:U,924:VR		
D	Spider_Wasp	2	0	846:U,925:VR		
D	Spinous_Pugil	2	0	868:U		
D	Spunkie_Carpenters_Landing	2	0	928:C,17316:U		
D	Stag_Beetle	2	0	846:C,894:R		
D	Tempest_Tigon	2	1	16026:C		
D	Thunder_Elemental	2	0	4108:A,4108:C,4108:C		
D	Triangle_Crab	2	0	936:C,4400:VR		
D	Water_Elemental	2	0	4109:A,4109:C,4109:C		
D	Wendigo_war	2	0	880:C,940:R		
D	Wight_blm	2	0	880:C,4824:R		
D	Will-o-the-Wisp_Carpenters_Landi	2	0	928:C,17316:U		
D	Clot	3	0	1633:R		
D	Colossal_Calamari	3	0	888:C,4484:VR		
D	Cutter_Manaclipper	3	0	936:C,4400:R,881:VR		
D	Cyclopean_Conch	3	1	1618:R		
D	Fatty_Pugil	3	0	868:U,4484:R		
D	Ghost_Crab_fished	3	0	936:C,4400:R,881:VR		
D	Harajnite	3	1	1618:U,1719:R		
D	Kraken_fished	3	0	888:C,4484:VR		
D	Uragnite	3	0	888:C,1618:R		
D	Zoredonite	3	1	888:R,14668:C,15173:C,15300:A,17450:C		
D	Alraune	4	0	4368:U,4369:R		
D	Bight_Rarab	4	0	856:U,4358:C		
D	Camelopard	4	0	4359:C,4359:U,893:R,2123:U		
D	Catoblepas	4	0	4359:C,4359:U,893:R,2123:U		
D	Coastal_Opo-opo	4	0	17296:C,4468:U,5187:R,4412:VR		
D	Coralline_Uragnite	4	0	888:C,1889:U,1618:R		
D	Eft	4	0	4362:U,1623:R,1741:VR		
D	Ghost_Crab_fished	4	0	936:A,4400:C,881:U		
D	Goblin_Pathfinder	4	0	1708:R,511:R,510:VR,749:VR		
D	Goblin_Shaman	4	0	511:R,510:VR,749:VR		
D	Grindylow	4	0	936:A,4400:C,881:U		
D	Hobgoblin_Animalier	4	0	511:R,510:VR		
D	Hobgoblin_Fascinator	4	0	511:R,510:VR		
D	Hobgoblin_Martialist	4	0	508:R,507:VR		
D	Hobgoblin_Toreador	4	0	511:R,510:VR		
D	Hobgoblin_Venerer	4	0	511:R,510:VR,1878:R		
D	Hypnos_Eft	4	0	1741:C,4362:U,1623:R		
D	Ignis_Fatuus_Bibiki_Bay	4	0	928:A,17316:C		
D	Intulo	4	1	14759:C,15372:U,1623:U		
D	Island_Rarab	4	0	856:U,4358:C		
D	Jagil	4	0	868:U,4484:R		
D	Kraken	4	0	888:C,4484:VR		
D	Kraken_fished	4	0	888:C,4484:VR		
D	Lancet_Jagil	4	1	1668:A		
D	Locus_Bight_Rarab	4	0	856:U,4358:C		
D	Locus_Camelopard	4	0	4359:C,4359:U,893:R,2123:U		
D	Locus_Ghost_Crab	4	0	936:A,4400:C,881:U		
D	Locus_Hypnos_Eft	4	0	1741:C,4362:U,1623:R		
D	Marine_Dhalmel	4	0	893:R,4359:U,4359:U,857:VR,857:VR,938:VR		
D	Raven	4	0	847:C,4570:R		
D	Serra	4	1	15347:U,868:R,4484:VR		
D	Shankha	4	1	16187:U		
D	Shen	4	1	14469:A		
D	Splacknuck	4	1	16298:U		
D	Tartarus_Eft	4	0	1741:C,4362:U,1623:R		
D	Toucan	4	0	847:C,4570:R		
D	Tragopan	4	0	847:C,4570:R		
D	Tropical_Rarab	4	0	856:U,4358:C		
D	Viscous_Clot	4	0	1633:R		
D	Agloolik	5	0	17306:C		
D	Akselloak	5	0	17306:C		
D	Black_Coney	5	1	4358:C,17212:U,4382:R		
D	Bonnacon	5	1	5152:VC,1628:C,18052:U,15323:U		
D	Brontotaur	5	0	1620:U,1621:R		
D	Buffalo	5	0	5703:C,5152:U,1628:VR		
D	Cwn_Annwn	5	0	858:R,1725:U,940:VR		
D	Doom_Mage	5	0	880:C,940:U,4759:R		
D	Doom_Soldier	5	0	880:C,4876:VR,4877:VR,4878:VR		
D	Dread_Demon_UR	5	0	902:U,886:R,4754:R,4783:R,4784:VR,4755:VR,4812:SR		
D	Esbat	5	0	922:VC,891:U,924:R,930:VR		
D	Fachan	5	0	557:U,921:C,935:R		
D	Father_Frost	5	1	17306:VC,15507:C		
D	Frost_Flambeau	5	1	2819:U,2820:U		
D	Geush_Urvan	5	1	15465:A		
D	Giant_Buffalo	5	0	5703:C,5152:U,1628:R,1615:VR		
D	Glacier_Eater	5	0	1885:C,642:C,643:VR		
D	Gore_Demon_UR	5	0	902:R,886:R		
D	Ice_Elemental	5	0	4105:A,4105:C,4105:C		
D	Jormungand	5	1	647:A,647:A,647:A,647:A,17586:C		
D	Judicator_Demon_UR	5	0	902:U,886:R,4875:R		
D	Kindred_Black_Mage_UR	5	0	902:R,4783:R,886:R		
D	Kindred_Dark_Knight_UR	5	0	902:R,886:R		
D	Kindred_Summoner_UR	5	0	902:R,886:R,4903:VR		
D	Kindred_Warrior_UR	5	0	902:R,886:R		
D	King_Buffalo	5	0	5703:C,5152:U,1628:R,1615:VR		
D	Magnotaur	5	1	18770:U		
D	Mindgazer	5	0	939:R,914:C		
D	Molech	5	0	1620:U,1621:R		
D	Morozko	5	0	17306:C		
D	Mountain_Worm	5	0	1885:C,642:U,643:VR		
D	Mountain_Worm_NM	5	1	14886:U,1885:C		
D	Nightmare_Bats_Uleguerand_Range	5	0	922:VC,891:U,924:R,930:VR		
D	Nival_Raptor	5	0	853:U		
D	Phasma	5	0	825:C,4788:U		
D	Polar_Hare	5	0	4358:C,856:U,4382:R		
D	Scowlenkos	5	0	557:U,921:C,935:R		
D	Skvader	5	1	2820:U,2821:U		
D	Smolenkos	5	0	557:U,921:C,935:R		
D	Snoll	5	0	17306:C		
D	Snow_Maiden	5	1	17306:VC,15507:C		
D	Srei_Ap	5	0	825:C,1844:R,4788:R		
D	Stygian_Demon_UR	5	0	902:U,886:R,4897:R		
D	Succubus_Bats_Uleguerand_Range	5	0	922:VC,891:U,924:R,930:VR		
D	Tyrannotaur	5	0	1620:U,1621:R		
D	Uleguerand_Tiger	5	0	884:C,861:U,1725:R		
D	Variable_Hare	5	0	4358:C,856:U,4382:R		
D	White_Coney	5	1	4358:C,17212:U,4382:R		
D	Air_Elemental	7	0	4106:A,4106:C,4106:C		
D	Alastor_Antlion	7	1	15350:A		
D	Ambusher_Antlion	7	1	14467:A,1616:R		
D	Arch_Corse	7	0	1740:C,1614:U,1639:R		
D	Attohwa_Coeurl	7	0	927:C,4377:U,863:U		
D	Bane_Lizard	7	0	926:C,852:R,4362:U		
D	Bifrons_Attohwa_Chasm	7	0	928:A,17316:C		
D	Burrow_Antlion	7	0	1616:R,1649:R		
D	Cave_Antlion	7	0	1649:C,1864:C,1616:U		
D	Chasm_Lizard	7	0	926:C,852:R,4362:U		
D	Citipati	7	1	15374:U,1614:U,18001:R		
D	Corse	7	0	880:VC,1740:U,1614:R,1639:VR		
D	Cutlass_Scorpion_AC	7	0	897:VC,896:U,1473:R		
D	Doom_Scorpion	7	0	897:C,896:U		
D	Earth_Elemental	7	0	4107:A,4107:C,4107:C		
D	Flesh_Eater_AC	7	0	768:C,1654:R,640:U		
D	Gallinipper_AC	7	0	846:U,1683:U		
D	Goblin_Furrier	7	0	511:R,510:VR,749:VR,850:VR,848:VR,855:SR,506:UR		
D	Goblin_Pathfinder	7	0	511:R,510:VR,749:VR		
D	Goblin_Poacher	7	0	511:R,510:VR,749:VR		
D	Goblin_Reaper	7	0	508:R,507:VR,4876:VR,4877:VR,4878:VR,749:VR		
D	Goblin_Robber	7	0	511:R,510:VR,749:VR		
D	Goblin_Shaman	7	0	511:R,510:VR,749:VR		
D	Goblin_Smithy	7	0	508:R,507:VR		
D	Goblin_Trader	7	0	511:R,510:VR,828:UR		
D	Hecteyes_AC	7	0	914:C,914:U,939:R		
D	Hunter_Antlion	7	0	1616:R		
D	Lich	7	0	880:C,940:R		
D	Master_Coeurl	7	0	4377:U,863:U,927:C		
D	Monarch_Ogrefly	7	0	846:U,1683:U		
D	Mummy	7	0	880:C,940:U		
D	Ogrefly	7	0	846:U,1683:U		
D	Pit_Antlion	7	0	1616:U,1649:R		
D	Sand_Lizard	7	0	926:C,4362:U,852:R		
D	Sargas	7	1	2811:U,2812:U		
D	Sekhmet	7	1	16374:U		
D	Tiamat	7	1	14869:C,27456:C		
D	Tomb_Mage	7	0	880:C,940:U,4759:R		
D	Tomb_Warrior	7	0	880:C,940:U		
D	Tracer_Antlion	7	0	1616:VR		
D	Tracker_Antlion	7	0	1616:R,1649:VR		
D	Trench_Antlion	7	0	1649:C,1864:C,1616:U		
D	Tulwar_Scorpion	7	0	897:C,896:U		
D	Will-o-the-Wykes	7	0	928:A,17316:C		
D	Xolotl	7	1	15182:VC,14873:U,18002:R		
D	Archaic_Chest	9	0	1693:VC		
D	Avalanche	9	0	17306:C		
D	Blubber_Eyes_PX	9	0	939:R,1064:R,914:C		
D	Camazotz_PX	9	0	1782:R,922:C,891:U,1064:R,930:VR		
D	Cryptonberry_Cutter	9	0	1119:C,1064:R,4171:U,17303:VR,4962:VR,4956:SR,4953:SR		
D	Cryptonberry_Harrier	9	0	1119:C,1064:R,4171:U,4901:VR		
D	Cryptonberry_Plaguer	9	0	1119:C,1728:R,4171:U,1064:VR		
D	Cryptonberry_Stalker	9	0	1119:C,1728:R,724:R,1064:R,4171:VR		
D	Dark_Elemental	9	0	4111:A,4111:C,4111:C		
D	Demonic_Millstone	9	0	954:C,914:U		
D	Dire_Bat_PsoXja	9	0	1782:VR,922:C,891:U,930:VR		
D	Diremite	9	0	2013:VC,2013:VC,1782:C,1694:U,1626:R		
D	Diremite_Assaulter	9	0	1694:C,1782:C,1626:U		
D	Diremite_Dominator	9	0	1694:C,1782:C,1626:U		
D	Diremite_Stalker	9	0	1782:U,1700:C,1694:U,1626:R		
D	Frost_Lizard	9	0	1692:C,852:R,4362:U		
D	Gargoyle	9	0	1064:R,1165:R,914:U		
D	Gazer_PX	9	0	939:R,914:C		
D	Goblin_Alchemist	9	0	1428:U,4702:U,4719:R,4613:VR,4618:VR,4741:R,4750:R		
D	Goblin_Bandit	9	0	511:R,510:VR,748:VR		
D	Goblin_Bouncer	9	0	508:R,507:VR,748:VR		
D	Goblin_Enchanter	9	0	511:R,510:VR,650:VR,744:VR,745:SR,746:SR		
D	Goblin_Hunter	9	0	511:R,510:VR,748:VR		
D	Goblin_Jeweler	9	0	4509:C,605:U,511:R,510:VR,4518:R		
D	Goblin_Mercenary	9	0	1426:R,508:R,507:VR,748:VR		
D	Goblin_Veterinarian	9	0	17088:VC,859:C,1434:U,17865:R		
D	Gyre-Carlin_PX	9	1	1782:C,14866:U,17247:U,1626:U		
D	Ice_Elemental	9	0	4105:A,4105:C,4105:C		
D	Labyrinth_Lizard_PX	9	0	1064:VR,926:C,4362:U,852:R		
D	Magic_Millstone	9	0	954:C,914:U,1064:VR		
D	Maledict_Millstone	9	0	954:C,954:C,914:R		
D	Maze_Lizard	9	0	926:C,4362:U,852:R		
D	Million_Eyes_PX	9	0	939:R,914:C		
D	Morozko	9	0	17306:C		
D	Purgatory_Bat_PsoXja	9	0	1782:VR,922:C,891:U,930:VR		
D	Snoll	9	0	17306:R		
D	Snow_Lizard	9	0	1692:C,852:R,4362:U		
D	Snowball	9	0	17306:C,1064:VR		
D	Thousand_Eyes_PX	9	0	914:C,914:U,939:R		
D	Vampire_Bat_PsoXja	9	0	1782:VR,922:C,891:U,930:VR		
D	Amoebic_Nodule	11	0	637:C		
D	Ancient_Bomb	11	0	1669:A,1669:C,1669:C,1669:U,1062:R		
D	Blind_Crab	11	0	936:C,4400:VR		
D	Bugbear_Bondman	11	0	1650:C,1062:R,1624:R,1654:VR		
D	Bugbear_Muscleman	11	1	2827:U		
D	Bugbear_Servingman	11	0	1650:C,1624:R,1654:VR		
D	Bugbear_Strongman	11	1	15369:C,14334:U,1624:R		
D	Cutter_fished	11	0	936:C,4400:R,881:VR		
D	Dark_Bats_Oldton_Movalpolos	11	0	922:VC,891:U,924:R,930:VR		
D	Earth_Elemental	11	0	4107:A,4107:C,4107:C		
D	Ghost_Crab_fished	11	0	936:C,4400:R,881:VR		
D	Goblin_Craftsman	11	0	508:R,507:VR		
D	Goblin_Doorman	11	0	508:R,507:VR,1062:R		
D	Goblin_Freelance	11	0	1858:U,508:R,507:VR		
D	Goblin_Gutterman	11	0	511:R,510:VR		
D	Goblin_Hammerman	11	0	1696:U,508:R,507:VR		
D	Goblin_Leadman	11	0	1696:U,511:R,510:VR		
D	Goblin_Oilman	11	0	1696:U,1062:R,508:R,507:VR		
D	Goblin_Shovelman	11	0	1062:R,511:R,510:VR		
D	Goblin_Tollman	11	0	1696:U,1062:R,511:R,510:VR		
D	Goblin_Wolfman	11	1	15506:C,507:R,508:VR		
D	Moblin_Ashman	11	0	1062:R,1729:C,1858:U,1632:R,1625:VR		
D	Moblin_Chapman	11	0	1651:C,1638:R,1861:U,1631:VR		
D	Moblin_Coalman	11	0	1062:R,1638:R,1631:VR		
D	Moblin_Gasman	11	0	1062:R,1638:R,1631:VR		
D	Moblin_Gurneyman	11	0	1638:R,1631:VR		
D	Moblin_Pickman	11	0	1638:R,1631:VR		
D	Moblin_Pikeman	11	0	1062:R,1638:R,1631:VR		
D	Moblin_Ragman	11	0	1638:R,1631:VR		
D	Moblin_Repairman	11	0	1062:R,1638:R,1631:VR		
D	Moblin_Rodman	11	0	1062:R,508:R,507:VR		
D	Moblin_Witchman	11	0	1651:C,1638:U,1861:R,1631:VR		
D	Snipper_fished	11	0	936:C,4400:VR		
D	Stirge_Oldton_Movalpolos	11	0	922:VC,891:U,924:R,930:VR		
D	Thunder_Elemental	11	0	4108:A,4108:C,4108:C,1062:R		
D	Bugbear_Deathsman	12	0	1781:U,1624:R,1650:U,1063:R,1654:VR		
D	Bugbear_Matman	12	1	15349:C,1781:U,1650:R,1624:VR		
D	Bugbear_Trashman	12	0	1781:U,1624:R,1650:C,1654:VR		
D	Bugbear_Watchman	12	0	1781:U,1624:R,1650:U,1063:R,1654:VR		
D	Dire_Bat_Newton_Movalpolos	12	0	922:VC,891:U,924:R,930:VR		
D	Earth_Elemental	12	0	4107:A,4107:C,4107:C		
D	Goblin_Collector	12	1	14889:U		
D	Goblin_Fireman	12	0	1684:U,508:R,507:VR		
D	Goblin_Foreman	12	0	1684:U,511:R,510:VR		
D	Goblin_Hangman	12	0	508:R,507:VR,947:U		
D	Goblin_Headman	12	0	511:R,510:VR,947:U		
D	Goblin_Junkman	12	0	947:U,1063:R,508:R,507:VR		
D	Goblin_Lengthman	12	0	1684:U,511:R,510:VR		
D	Goblin_Marksman	12	0	511:R,510:VR,947:U		
D	Goblin_Packman	12	0	1684:U,508:R,507:VR		
D	Goblin_Swordsman	12	0	1781:A,508:R,507:VR		
D	Mimic	12	1	1063:A		
D	Moblin_Aidman	12	0	1063:VR,1651:C,1861:U,1631:R		
D	Moblin_Draftsman	12	0	1638:U,1861:U,1631:R,4769:VR,4798:VR,4799:VR,4818:VR		
D	Moblin_Engineman	12	0	947:C,1638:U,1861:U,1631:R,4764:VR,4765:VR,4793:VR,4794:VR		
D	Moblin_Groundman	12	0	1729:C,1625:U,1632:R		
D	Moblin_Roadman	12	0	947:C,1638:U,17385:R,1631:R		
D	Moblin_Scalpelman	12	0	1638:U,1631:R		
D	Moblin_Tankman	12	0	1684:R,1638:U,1861:U,1631:VR		
D	Moblin_Topsman	12	0	1651:C,1638:U,1631:R		
D	Moblin_Workman	12	0	1684:R,1638:U,1631:VR		
D	Moblin_Yardman	12	0	1684:R,1638:U,1631:VR		
D	Nightmare_Bats_Newton_Movalpolos	12	0	922:C,891:U,924:U,1063:R,930:VR		
D	Purgatory_Bat_Newton_Movapolos	12	0	922:C,891:U,924:U,1063:R,930:R		
D	Succubus_Bats_Newton_Movalpolos	12	0	922:VC,891:U,924:R,930:VR		
D	Swashstox_Beadblinker	12	1	1781:U,15371:C,13172:U		
D	Sword_Sorcerer_Solisoq	12	1	2811:U,2819:U,2815:U		
D	Thunder_Elemental	12	0	4108:A,4108:C,4108:C		
D	Abxzomit	15	0	2490:VR		
D	Alkonost	15	1	11563:C	1464	1296
D	Arimaspi	15	1	11743:C,921:VR	1466	
D	Bakka	15	1	2938:A,2938:VC,16654:C,11593:R		
D	Balaur	15	1	2943:A,2943:VC,13000:C,11591:R		1295
D	Bloodeye_Vileberry	15	1	11516:A,12921:C,13001:R,3211:U,3213:U,1119:R,1162:VR		1290
D	Bloodguzzler	15	1	16059:C		
D	Bombadeel	15	1	11740:C		
D	Clingy_Clare	15	1	11561:C	1461	
D	Cryptonberry_Occultist	15	0	1119:C,1162:U,2490:VR		
D	Cryptonberry_Occultist_Small	15	0	1119:C,1162:U,2490:VR		
D	Dapifer_Imp	15	0	2163:C,2490:VR		
D	Dapifer_Imp_Small	15	0	2163:C,2490:VR		
D	Deep_Eye	15	0	2913:U,557:R,935:VR		
D	Deep_Eye_Small	15	0	2913:U,557:R,935:VR		
D	Depths_Digester	15	1	11417:C,14041:R		
D	Dybbuk	15	0	2490:VR		
D	Dybbuk_Small	15	0	2490:VR		
D	Eccentric_Eve	15	1	11513:A,12997:VC,14887:U,3210:VC,3213:R,920:R,837:VR		1289
D	Ephemeral_Clionid	15	0	2890:R,2888:VR		
D	Ephemeral_Clionid_Large	15	0	2890:R,2888:VR		
D	Ephemeral_Clionid_Small	15	0	2890:R,2888:VR		
D	Ephemeral_Clionid_XLarge	15	0	2890:R,2888:VR		
D	Ephemeral_Limule	15	0	2889:R,2888:VR		
D	Ephemeral_Limule_Large	15	0	2889:R,2888:VR		
D	Ephemeral_Limule_Small	15	0	2889:R,2888:VR		
D	Ephemeral_Limule_XLarge	15	0	2889:R,2888:VR		
D	Fear_Gorta	15	1	11527:C	1424	
D	Fistule	15	1	11518:A,2931:A,2931:VC,3210:VC,3213:VC,11522:C,17808:R	1462	1293
D	Gangly_Gean	15	1	11524:C,11598:R	1459	
D	Gneiss_Leech	15	0	2903:U,924:C		
D	Gneiss_Leech_Small	15	0	2903:U,924:C		
D	Guimauve	15	0	11416:VC,19247:R		
D	Gunge_Slug	15	0	2904:U,2509:VR		
D	Gunge_Slug_Small	15	0	2904:U,2509:VR		
D	Hadal_Satiator	15	1	11514:A,15430:C,15426:R,3212:VC,3210:U		1294
D	Hexenpilz	15	1	11556:C		
D	Highland_Rafflesia	15	0	2513:U,2514:R,2490:VR		
D	Highland_Rafflesia_Small	15	0	2513:U,2514:R,2490:VR		
D	Highland_Treant	15	0	2906:U,923:U,4448:U		
D	Highland_Treant_Small	15	0	2906:U,923:U,4448:U		
D	Hoary_Ragwort	15	0	2909:U,1237:VR		
D	Hoary_Ragwort_Small	15	0	2909:U,1237:VR		
D	Keratyrannos	15	1	11643:C	1465	
D	Khalamari	15	1	11506:C,11603:R		1298
D	Kukulkan	15	1	2932:A,2932:VC,11520:A,11731:VC,2497:U,3211:VC,3212:U	1463	1292
D	Lentor	15	1	11421:C		
D	Ley_Clionid	15	0	2914:U,2890:R,2888:VR		
D	Ley_Clionid_Small	15	0	2914:U,2890:R,2888:VR		
D	Licorice	15	0	2490:U		
D	Licorice_Small	15	0	2490:U		
D	Meanderer	15	1	2490:VR		
D	Mesa_Wivre	15	0	2910:U,2427:C,2428:VR		
D	Mesa_Wivre_Small	15	0	2910:U,2427:C,2428:VR		
D	Morboling	15	0	2907:U		
D	Morboling_Small	15	0	2907:U		
D	Pavan	15	1		1413	
D	Qaitu	15	0	2905:U,825:C,940:U,529:R		
D	Qaitu_Small	15	0	2905:U,825:C,940:U,529:R		
D	Raskovnik	15	1	2937:A,2937:VC,11553:VC,11555:R	1460	1297
D	Razorback	15	0	2911:U,4362:C,1623:R		
D	Razorback_Small	15	0	2911:U,4362:C,1623:R		
D	Sarcophilus	15	1	11526:C		
D	Shadow_Funguar	15	0	2908:U,4373:U,5682:U		
D	Shadow_Funguar_Small	15	0	2908:U,4373:U,5682:U		
D	Shadow_Lizard	15	0	2490:VR		
D	Shadow_Lizard_Small	15	0	2490:VR		
D	Sods_Limule	15	0	2914:U,2889:R,2888:VR		
D	Sods_Limule_Small	15	0	2914:U,2889:R,2888:VR		
D	Tonberry_Bedeviler	15	0	1119:C,1162:U,1443:VR,2490:VR		
D	Tonberry_Bedeviler_Small	15	0	1119:C,1162:U,1443:VR,2490:VR		
D	Tonberry_Lieje	15	1	2944:A,2944:VC,11550:C,11739:R	1467	
D	Trotting_Sapling	15	0	953:U,572:U,575:U,2490:VR		
D	Trotting_Sapling_Small	15	0	953:U,572:U,575:U,2490:VR		
D	Turul	15	1	11730:VC,13573:C,14337:R,3211:VC,3212:VC		1291
D	Viridis_Wyvern	15	0	1124:R,1122:U,2490:VR		
D	Viridis_Wyvern_Small	15	0	1124:R,1122:U,2490:VR		
D	Ypotryll	15	0	2912:U		
D	Ypotryll_Small	15	0	2912:U		
D	Cerebrator	16	1	1756:A,1720:VC,1720:VC,1720:VC		
D	Seether_Prom	16	0	1689:U		
D	Thinker_PH	16	0	1688:U,1687:U,1720:R		
D	Wanderer_PV	16	0	1687:U		
D	Weeper_PH	16	0	1688:U		
D	Gorger_PD	18	0	1689:U,1688:U,1721:R		
D	Satiator	18	1	1758:A,1721:VC,1721:VC,1721:VC		
D	Seether_Prom	18	0	1687:U		
D	Wanderer_PV	18	0	1688:U		
D	Weeper_PV	18	0	1689:U		
D	Neosatiator	19	0	4374:A,4373:C,1040:R,4375:R,1089:C		
D	Coveter	20	1	1757:A,1722:VC,1722:VC,1722:VC		
D	Craver_PM	20	0	1687:U,1689:U,1722:R		
D	Seether_Prom	20	0	1688:U		
D	Wanderer_PV	20	0	1689:U		
D	Weeper_PV	20	0	1687:U		
D	Craver_PV	22	0	1687:U,1689:U,1723:R		
D	Deviator	22	1	1723:A,1723:VC,1723:VC,1759:VC		
D	Gorger_PV	22	0	1689:U,1688:U,1723:R		
D	Provoker	22	1	1723:A,1723:VC,1723:VC,1761:VC		
D	Seether_PV	22	0	1688:U		
D	Thinker_PV	22	0	1688:U,1687:U,1723:R		
D	Wailer	22	1	1723:A,1723:VC,1723:VC,1760:VC		
D	Wanderer_Large	22	0	1689:U		
D	Weeper_Large	22	0	1687:U		
D	Abraxas	24	0	842:C,842:C,843:R		
D	Acrophies	24	0	924:U,930:R,1125:VR		
D	Air_Elemental	24	0	4106:A,4106:C,4106:C		
D	Amaltheia	24	1	874:A,531:A,895:C,859:VC,895:C,859:C,859:C,859:C		
D	Atomic_Cluster	24	0	1667:A,1630:U,17305:R		
D	Bugard	24	0	1640:C,1622:VR		
D	Clipper_fished	24	0	936:C,4400:R,881:VR		
D	Cluster	24	0	1667:A,17305:R,1630:U		
D	Colorful_Leshy	24	1	14804:VC,703:R		
D	Crimson_Knight_Crab	24	0	4400:C,881:U,1888:R		
D	Dark_Elemental	24	0	4111:A,4111:C,4111:C		
D	Death_Jacket_LM_MC	24	0	912:C,4370:U,846:R,925:VR		
D	Defoliate_Leshy	24	1	14805:VC,703:R		
D	Flockbock	24	1	2836:U		
D	Fomor_Beastmaster_LM	24	0	940:VR		
D	Fomor_Monk_LM	24	0	1698:R,940:VR		
D	Fomor_Paladin_LM	24	0	1698:R,940:VR		
D	Fomor_Ranger	24	0	940:VR		
D	Fomor_Ranger_Large	24	0	940:VR		
D	Fomor_Samurai	24	0	1698:R,940:VR		
D	Fomor_Summoner	24	0	940:VR		
D	Fomor_Thief	24	0	940:VR		
D	Fomor_Warrior	24	0	1698:R,940:VR		
D	Gigantobugard	24	0	1640:C,1622:VR		
D	Gigas_Braver	24	0	1666:U,499:VR,12290:R		
D	Gigas_Catapulter	24	0	1666:U,499:VR,12290:R		
D	Gigas_Fighter	24	0	1666:U,499:VR,12290:R		
D	Gigas_Martialist	24	0	1666:U,499:VR,12290:R		
D	Gigas_Slinger	24	0	1666:U,499:VR,12290:R		
D	Gigas_Warwolf	24	0	1666:U,499:VR,12290:R		
D	Gigas_Wrestler	24	0	1666:U,499:VR,12290:R		
D	Grindylow	24	0	936:U,4400:U		
D	Kurrea	24	1	15425:A		
D	Leshachikha	24	0	953:C,574:R,575:VR		
D	Leshy	24	0	923:C,918:U,4448:R		
D	Megalobugard	24	1	15324:U,14659:U,1640:U,1718:R		
D	Miner_Bee	24	0	912:C,4370:U,846:R,925:VR		
D	Orcish_Beastrider_LM	24	0	5154:R		
D	Orcish_Bowshooter_LM	24	0	5154:R		
D	Orcish_Brawler_LM	24	0	5154:R		
D	Orcish_Footsoldier_LM	24	0	5154:R		
D	Orcish_Gladiator_Lufaise	24	0	5154:R		
D	Orcish_Nightraider_LM	24	0	5154:R		
D	Orcish_Stonelauncher	24	0	17292:VR		
D	Orcish_Trooper	24	0	5154:R		
D	Tavnazian_Ram	24	0	859:C,895:U,531:R,5208:C		
D	Tavnazian_Sheep	24	0	4372:C,882:R,505:R,505:R,4378:VR,4378:VR,5154:VR		
D	Thunder_Elemental	24	0	4108:A,4108:C,4108:C		
D	Vampire_Bat_Lufaise_Meadows	24	0	922:C,891:U,924:VR		
D	Wingrats_Lufaise_Meadows	24	0	922:C,891:U,924:VR		
D	Air_Elemental	25	0	4106:A,4106:C,4106:C		
D	Atomic_Cluster	25	0	1667:A,1630:U,17305:R		
D	Bigclaw_noaggro_MC	25	0	4400:C,881:U,1888:R,1193:VR		
D	Bugard	25	0	1640:C,1680:R,1622:VR		
D	Clipper_fished	25	0	936:C,4400:R,881:VR		
D	Crimson_Knight_Crab	25	0	4400:C,881:U,1888:R		
D	Dark_Elemental	25	0	4111:A,4111:C,4111:C		
D	Death_Jacket_LM_MC	25	0	912:C,4370:U,846:R,925:VR		
D	Diatryma_MC	25	0	5209:C,842:U,843:R		
D	Fomor_Bard	25	0	1843:R,940:VR		
D	Fomor_Paladin	25	0	1843:R,940:VR		
D	Fomor_Red_Mage	25	0	1843:R,940:VR		
D	Fomor_Summoner	25	0	940:VR		
D	Gigantobugard	25	0	1640:VC,1680:U,1622:R		
D	Gigas_Braver	25	0	497:C,12290:U,499:R		
D	Gigas_Catapulter	25	0	497:C,12290:U,499:R,14018:VR		
D	Gigas_Martialist	25	0	497:C,12290:U,499:R		
D	Gigas_Warwolf	25	0	497:C,12290:U,499:R		
D	Goaftrap	25	1	16035:R		
D	Grindylow	25	0	936:U,4400:U		
D	Makara	25	0	1888:C,868:U		
D	Mantrap	25	0	1695:U		
D	Miner_Bee	25	0	912:C,4370:U,846:R,925:VR		
D	Odqan	25	1	1667:A,14658:C,1630:U,15373:R		
D	Okyupete	25	1	16297:R		
D	Orcish_Bowshooter_MC	25	0	1661:U,5154:R		
D	Orcish_Gladiator_MC	25	0	1661:U		
D	Orcish_Stonelauncher	25	0	17292:VR		
D	Orcish_Trooper_MC	25	0	1661:U		
D	Overgrown_Rose_MC	25	0	920:C,920:C,920:U		
D	Seaboard_Vulture	25	0	847:C,4570:U		
D	Tavnazian_Sheep	25	0	4372:C,505:C,4378:R,882:R,5154:VR		
D	Thunder_Elemental	25	0	4108:A,4108:C,4108:C		
D	Upyri	25	1	14443:A,15197:C,15338:C,14783:R		
D	Vampire_Bat_Misareaux_Coast	25	0	922:C,891:U,924:VR		
D	Wingrats_Misareaux_Coast	25	0	922:C,891:U,924:VR		
D	Ziphius	25	1	14807:C		
D	Addled_Tumor	27	0	849:C		
D	Air_Elemental	27	0	4106:A,4106:C,4106:C		
D	Aqueduct_Spider	27	0	2198:U		
D	Big_Jaw_noaggro	27	0	1888:C,868:U		
D	Canal_Bats_PA	27	0	922:VC,891:U,924:R,930:VR		
D	Dark_Elemental	27	0	4111:A,4111:C,4111:C		
D	Diremite	27	0	1700:U,1626:VR		
D	Eba	27	1	14466:VC		
D	Fomor_Bard	27	0	15381:C,1660:R,940:VR		
D	Fomor_Beastmaster	27	0	15388:C,1660:R,940:VR		
D	Fomor_Black_Mage	27	0	15375:C,940:VR		
D	Fomor_Dark_Knight	27	0	15383:C,1660:R,940:VR		
D	Fomor_Dragoon	27	0	15379:C,1660:R,940:VR		
D	Fomor_Monk	27	0	15385:C,1660:R,940:VR		
D	Fomor_Ninja	27	0	15376:C,1660:R,1738:U,1738:U,940:VR		
D	Fomor_Paladin	27	0	15386:C,1660:R,940:VR		
D	Fomor_Ranger	27	0	15380:C,1660:R,1739:U,1739:U,940:VR		
D	Fomor_Ranger_Large	27	0	15380:C,1660:R,1739:U,1739:U,940:VR		
D	Fomor_Red_Mage	27	0	15382:C,1660:R,940:VR		
D	Fomor_Samurai	27	0	15378:C,1660:R,1738:U,1738:U,940:VR		
D	Fomor_Summoner	27	0	15384:C,1660:R,940:VR		
D	Fomor_Thief	27	0	15377:C,1660:R,1739:U,1739:U,940:VR		
D	Fomor_Warrior	27	0	1660:R,940:VR		
D	Foul_Meat	27	0	849:U		
D	Freshwater_Trepang	27	0	637:C		
D	Gloop	27	0	637:U		
D	Hell_Bat_Phomiuna_Aqueducts	27	0	922:VC,891:U,924:R,930:VR		
D	Mahisha	27	1	15219:C		
D	Makara_PA	27	0	1888:C,868:U		
D	Oil_Spill	27	0	637:C		
D	Sponge	27	0	637:C		
D	Stegotaur_PA	27	0	1697:U,1877:R,1620:R		
D	Taurus	27	0	1697:U,1877:R,1620:R		
D	Thunder_Elemental	27	0	4108:A,4108:C,4108:C		
D	Tres_Duendes	27	1	17510:VC,18007:VC,17794:VC		
D	Vampire_Bat_Phomiuna_Aqueducts	27	0	922:VC,891:U,924:R,930:VR		
D	Water_Pumpkin	27	0	637:C		
D	Air_Elemental	28	0	4106:A,4106:C,4106:C		
D	Aqueduct_Spider	28	0	2198:U		
D	Balor	28	1	15457:VC		
D	Blubber_Eyes	28	0	939:R,914:C		
D	Caithleann	28	1	15457:VC		
D	Dark_Elemental	28	0	4111:A,4111:C,4111:C		
D	Elel	28	1	1614:A,14867:U,1639:U,15174:U		
D	Fomor_Bard	28	0	1659:U,15381:R,1061:R,940:VR		
D	Fomor_Beastmaster	28	0	1659:U,15388:R,1061:R,940:VR		
D	Fomor_Black_Mage	28	0	1659:U,15375:R,1061:R,940:VR		
D	Fomor_Dark_Knight	28	0	1659:U,15383:R,1061:R,940:VR		
D	Fomor_Dragoon	28	0	1659:U,15379:R,1061:R,940:VR		
D	Fomor_Monk	28	0	1659:U,15385:R,1061:R,940:VR		
D	Fomor_Ninja	28	0	1659:U,15376:R,1738:C,1738:C,1061:R		
D	Fomor_Paladin	28	0	1659:U,15386:R,1061:R,940:VR		
D	Fomor_Ranger	28	0	1659:U,15380:R,1739:U,1739:U,1061:R,940:VR		
D	Fomor_Ranger_Large	28	0	1659:U,15380:R,1739:U,1739:U,1061:R,940:VR		
D	Fomor_Red_Mage	28	0	1659:U,15382:R,1061:R,940:VR		
D	Fomor_Samurai	28	0	1659:U,15378:R,1738:C,1738:C,1061:R		
D	Fomor_Summoner	28	0	1659:U,15384:R,1061:R,940:VR		
D	Fomor_Thief	28	0	1659:U,15377:R,1739:C,1739:C,1061:R		
D	Fomor_Warrior	28	0	1659:U,1061:R,940:VR		
D	Gazer	28	0	914:C,939:R,1061:R		
D	Greater_Gaylas_Sacrarium	28	0	922:VC,891:U,924:R,930:VR		
D	Indich	28	1	15457:VC		
D	Keremet	28	1	1658:A		
D	Lich	28	0	880:C,940:R		
D	Lobais	28	1	15457:VC		
D	Luaith	28	1	15457:VC		
D	Mummy	28	0	1061:R		
D	Stegotaur_S	28	0	1877:R,1620:R		
D	Teratotaur	28	0	1877:R,1620:R		
D	Thunder_Elemental	28	0	4108:A,4108:C,4108:C		
D	Utukku_S	28	0	825:C,940:U,1061:R		
D	Air_Elemental	29	0	4106:A,4106:C,4106:C		
D	Bahamut	29	0	1704:VC,1703:VC,647:VC,647:VC,1714:C,1713:C,1816:VC		
D	Blazedrake	29	0	1691:VC,1122:U,1124:R,2188:R		
D	Boroka	29	1	13692:A,14874:VC,13178:VC,14763:VC		
D	Earth_Elemental	29	0	4107:A,4107:C,4107:C		
D	Ignidrake	29	0	1691:VC,1122:R,1124:VR		
D	Imdugud	29	1	14758:C,18096:U		
D	Lesser_Roc	29	0	842:C,843:R		
D	Lunantishee	29	0	920:VC,920:C,1446:VR		
D	Nimbus_Hippogryph	29	0	1690:C,1690:C,1690:U,1619:VR		
D	Nitro_Cluster	29	0	1667:A,1880:C,1630:U,17305:R		
D	Pyrodrake	29	0	1691:VC,1122:R,1124:VR		
D	Strato_Hippogryph	29	0	1690:C,1690:C,1690:U,1619:VR		
D	Thunder_Elemental	29	0	4108:A,4108:C,4108:C		
D	Unstable_Cluster	29	1	17813:C,1667:A,1630:C,17305:C		
D	Water_Elemental	29	0	4109:A,4109:C,4109:C		
D	Aiatar	30	1	1691:VC,1122:VC,15367:U,15370:U		
D	Air_Elemental	30	0	4106:A,4106:C,4106:C		
D	Atomic_Cluster	30	0	1667:A,1880:U,1630:U,17305:R		
D	Carmine_Dobsonfly	30	1	15183:A,14669:C,15184:U		
D	Cloud_Hippogryph	30	0	1690:C,1690:C,1690:U,1619:VR		
D	Darner	30	0	846:R		
D	Earth_Elemental	30	0	4107:A,4107:C,4107:C		
D	Firedrake	30	0	1691:VC,1122:U,1124:R		
D	Flamedrake	30	0	1691:VC,1124:R,1122:U		
D	Hawker	30	0	846:C		
D	Hawkertrap_RSA	30	0	1617:R		
D	Heliodromos	30	1	1690:C,1690:U,1690:U,15348:U		
D	Hippogryph	30	0	1690:C,1690:C,1690:U		
D	Ouryu	30	1	1703:A,1703:A,2108:A,1703:A,1816:A,17658:A,17799:U		
D	Ouryu_Large	30	1	1703:A,1703:A,2108:A,1703:A,1816:A,17658:A,17799:U		
D	Riverne_Vulture	30	0	847:U,1665:U,4570:R		
D	Shieldtrap	30	1	14885:VC,1617:VC		
D	Thunder_Elemental	30	0	4108:A,4108:C,4108:C		
D	Water_Elemental	30	0	4109:A,4109:C,4109:C		
D	Ziryu	30	0	1830:C,1831:C		
D	Earth_Elemental	31	0	4107:A,4107:C,4107:C		
D	Mammet-19_Epsilon	31	1	5264:VC,5264:C		
D	Mammet-800	31	0	5264:A,5264:VC		
D	Mammet-22_Zeta	32	1	5264:VC,5264:C		
D	Absolute_Virtue	33	1	1916:A,1917:A,1918:A,1919:C,1914:C,1913:C,1915:R		
D	Aweuvhi	33	0	1818:R,1899:R,1783:R		
D	Jailer_of_Hope	33	1	1847:A,17595:A,15509:U		
D	Jailer_of_Justice	33	1	1848:A,17710:A,15508:U		
D	Jailer_of_Love	33	1	18100:A,1911:C,1912:C,15514:C		
D	Jailer_of_Prudence	33	1	1849:A,18397:A,15510:U		
D	Omaern_blm	33	0	1786:R,1783:VR		
D	Omaern_brd	33	0	1786:R,1783:VR		
D	Omaern_bst	33	0	1786:R,1783:VR		
D	Omaern_drg	33	0	1786:R,1783:VR		
D	Omaern_drk	33	0	1786:R,1783:VR		
D	Omaern_mnk	33	0	1786:R,1783:VR		
D	Omaern_nin	33	0	1786:R,1783:VR		
D	Omaern_pld	33	0	1786:R,1783:VR		
D	Omaern_rdm	33	0	1786:R,1783:VR		
D	Omaern_rng	33	0	1786:R,1783:VR		
D	Omaern_sam	33	0	1786:R,1783:VR		
D	Omaern_smn	33	0	1786:R,1783:VR		
D	Omaern_thf	33	0	1786:R,1783:VR		
D	Omaern_war	33	0	1786:R,1783:VR		
D	Omaern_whm	33	0	1786:R,1783:VR		
D	Omhpemde	33	0	1871:U,1787:U,1783:VR		
D	Omhpemde_nodive	33	0	1871:U,1787:U,1783:VR		
D	Omphuabo	33	0	1784:VC,1784:U,1783:R,1852:VR		
D	Omxzomit	33	0	1785:U,1855:U,1783:R		
D	Omyovra	33	1	1788:A,1788:R,1783:R		
D	Ulaern_blm	33	0	1786:U,1783:R		
D	Ulaern_brd	33	0	1786:U,1783:R		
D	Ulaern_bst	33	0	1786:U,1783:R		
D	Ulaern_drg	33	0	1786:U,1783:R		
D	Ulaern_drk	33	0	1786:U,1783:R		
D	Ulaern_mnk	33	0	1786:U,1783:R		
D	Ulaern_nin	33	0	1786:U,1783:R		
D	Ulaern_pld	33	0	1786:U,1783:R		
D	Ulaern_rdm	33	0	1786:U,1783:R		
D	Ulaern_rng	33	0	1786:U,1783:R		
D	Ulaern_sam	33	0	1786:U,1783:R		
D	Ulaern_smn	33	0	1786:U,1783:R		
D	Ulaern_thf	33	0	1786:U,1783:R		
D	Ulaern_war	33	0	1786:U,1783:R		
D	Ulaern_whm	33	0	1786:U,1783:R		
D	Ulhpemde	33	0	1871:R,1787:R,1783:VR		
D	Ulphuabo	33	0	1784:U,1784:R,1852:R,1783:VR		
D	Ulxzomit	33	0	1785:VR,1855:VR,1783:VR		
D	Ulyovra	33	1	1788:VC,1783:R		
D	Eoeuvhi	34	0	1783:R,1818:VR		
D	Eoeuvhi_closed	34	0	1783:R,1818:VR		
D	Eoghrah	34	0	1819:U,1872:R		
D	Eozdei	34	0	1819:U		
D	Eozdei_Left	34	0	1819:U		
D	Indoor_aern_blm	34	0	1786:U,1900:R,1783:R		
D	Indoor_aern_brd	34	0	1786:U,1900:R,1783:R		
D	Indoor_aern_bst	34	0	1786:U,1900:R,1783:R		
D	Indoor_aern_drg	34	0	1786:U,1900:R,1783:R		
D	Indoor_aern_drk	34	0	1786:U,1900:R,1783:R		
D	Indoor_aern_mnk	34	0	1786:U,1900:R,1783:R		
D	Indoor_aern_nin	34	0	1786:U,1900:R,1783:R		
D	Indoor_aern_pld	34	0	1786:U,1900:R,1783:R		
D	Indoor_aern_rdm	34	0	1786:U,1900:R,1783:R		
D	Indoor_aern_rng	34	0	1786:U,1900:R,1783:R		
D	Indoor_aern_sam	34	0	1786:U,1900:R,1783:R		
D	Indoor_aern_smn	34	0	1786:U,1900:R,1783:R		
D	Indoor_aern_thf	34	0	1786:U,1900:R,1783:R		
D	Indoor_aern_war	34	0	1786:U,1900:R,1783:R		
D	Indoor_aern_whm	34	0	1786:U,1900:R,1783:R		
D	Jailer_of_Temperance	34	1	1850:A,17948:A,15513:U		
D	Aweuvhi	35	0	1818:R,1899:R,1783:R		
D	Aweuvhi_closed	35	0	1818:R,1899:R,1783:R		
D	Awghrah	35	0	1819:U,1872:VR		
D	Awzdei	35	0	1819:U		
D	Awzdei_Fast	35	0	1819:U		
D	Awzdei_Left	35	0	1819:U		
D	Awzdei_LeftFast	35	0	1819:U		
D	Indoor_aern_blm	35	0	1786:U,1783:R		
D	Indoor_aern_brd	35	0	1786:U,1783:R		
D	Indoor_aern_bst	35	0	1786:U,1783:R		
D	Indoor_aern_drg	35	0	1786:U,1783:R		
D	Indoor_aern_drk	35	0	1786:U,1783:R		
D	Indoor_aern_mnk	35	0	1786:U,1783:R		
D	Indoor_aern_nin	35	0	1786:U,1783:R		
D	Indoor_aern_pld	35	0	1786:U,1783:R		
D	Indoor_aern_rdm	35	0	1786:U,1783:R		
D	Indoor_aern_rng	35	0	1786:U,1783:R		
D	Indoor_aern_sam	35	0	1786:U,1783:R		
D	Indoor_aern_smn	35	0	1786:U,1783:R		
D	Indoor_aern_thf	35	0	1786:U,1783:R		
D	Indoor_aern_war	35	0	1786:U,1783:R		
D	Indoor_aern_whm	35	0	1786:U,1783:R		
D	Jailer_of_Faith	35	1	1856:A,18360:A,15512:U		
D	Jailer_of_Fortitude	35	1	1853:A,18222:A,15511:U		
D	Adamantking_Effigy	39	0	4248:R,749:VR,748:VR,1455:VR		
D	Arch_Christelle	39	1	10754:C,10755:C,10940:C,3495:C		
D	Cirrate_Christelle	39	1	3470:A,3495:VR		
D	Fairy_Ring	39	1	5895:A,3495:VR		
D	Goblin_Replica	39	0	4248:R,749:VR,748:VR		
D	Lost_Fairy_Ring	39	1	3472:A,10817:C,3495:C		
D	Lost_Nantina	39	1	3471:A,10943:C,3495:C		
D	Lost_Stcemqestcint	39	1	3473:A,17069:C,3495:C		
D	Manifest_Icon	39	0	4248:R,749:VR,748:VR,1449:VR		
D	Nantina	39	1	5896:A,3495:VR		
D	Nightmare_Fly	39	0	3456:VR,3495:R		
D	Nightmare_Fly_HI	39	0	3461:R,3495:U		
D	Nightmare_Flytrap	39	0	3456:VR,3495:R		
D	Nightmare_Flytrap_HI	39	0	3461:R,3495:U		
D	Nightmare_Funguar	39	0	3456:VR,3495:R		
D	Nightmare_Funguar_HI	39	0	3461:R,3495:U		
D	Nightmare_Goobbue	39	0	3456:VR,3495:R		
D	Nightmare_Goobbue_HI	39	0	3462:R,3495:U		
D	Nightmare_Hippogryph	39	0	3456:VR,3495:R		
D	Nightmare_Hippogryph_HI	39	0	3460:R,3495:U		
D	Nightmare_Manticore	39	0	3456:VR,3495:R		
D	Nightmare_Manticore_HI	39	0	3462:R,3495:U		
D	Nightmare_Sabotender	39	0	3456:VR,3495:R		
D	Nightmare_Sabotender_HI	39	0	3460:R,3495:U		
D	Nightmare_Sheep	39	0	3456:VR,3495:R		
D	Nightmare_Sheep_HI	39	0	3460:R,3495:U		
D	Nightmare_Treant	39	0	3456:VR,3495:R		
D	Nightmare_Treant_HI	39	0	3462:R,3495:U		
D	Serjeant_Tombstone	39	0	4248:R,749:VR,748:VR,1452:VR		
D	Stcemqestcint	39	1	5897:A,3495:VR		
D	Vanguard_Alchemist	39	0	3495:VR		
D	Vanguard_Alchemist_Large	39	0	3495:U		
D	Vanguard_Ambusher	39	0	3495:VR		
D	Vanguard_Ambusher_Large	39	0	3495:U		
D	Vanguard_Amputator	39	0	3495:VR		
D	Vanguard_Amputator_Large	39	0	3495:U		
D	Vanguard_Armorer	39	0	3495:VR		
D	Vanguard_Armorer_Large	39	0	3495:U		
D	Vanguard_Assassin	39	0	3495:VR		
D	Vanguard_Assassin_Large	39	0	3495:U		
D	Vanguard_Backstabber	39	0	3495:VR		
D	Vanguard_Backstabber_Large	39	0	3495:U		
D	Vanguard_Beasttender	39	0	3495:VR		
D	Vanguard_Beasttender_Large	39	0	3495:U		
D	Vanguard_Bugler	39	0	3495:VR		
D	Vanguard_Bugler_Large	39	0	3495:U		
D	Vanguard_Chanter	39	0	3495:VR		
D	Vanguard_Constable	39	0	3495:VR		
D	Vanguard_Constable_Large	39	0	3495:U		
D	Vanguard_Defender	39	0	3495:VR		
D	Vanguard_Defender_Large	39	0	3495:U		
D	Vanguard_Dollmaster	39	0	3495:VR		
D	Vanguard_Dollmaster_Large	39	0	3495:U		
D	Vanguard_Dragontamer	39	0	3495:VR		
D	Vanguard_Dragontamer_Large	39	0	3495:U		
D	Vanguard_Drakekeeper	39	0	3495:VR		
D	Vanguard_Drakekeeper_Large	39	0	3495:U		
D	Vanguard_Enchanter	39	0	3495:VR		
D	Vanguard_Enchanter_Large	39	0	3495:U		
D	Vanguard_Exemplar	39	0	3495:VR		
D	Vanguard_Exemplar_Large	39	0	3495:U		
D	Vanguard_Footsoldier	39	0	3495:U		
D	Vanguard_Footsoldier_Large	39	0	3495:U		
D	Vanguard_Grappler	39	0	3495:VR		
D	Vanguard_Grappler_Large	39	0	3495:U		
D	Vanguard_Gutslasher	39	0	3495:VR		
D	Vanguard_Hatamoto	39	0	3495:VR		
D	Vanguard_Hatamoto_Large	39	0	3495:U		
D	Vanguard_Hawker	39	0	3495:VR		
D	Vanguard_Hawker_Large	39	0	3495:U		
D	Vanguard_Hitman	39	0	3495:VR		
D	Vanguard_Hitman_Large	39	0	3495:U		
D	Vanguard_Impaler	39	0	3495:VR		
D	Vanguard_Inciter	39	0	3495:VR		
D	Vanguard_Inciter_Large	39	0	3495:U		
D	Vanguard_Kusa	39	0	3495:VR		
D	Vanguard_Kusa_Large	39	0	3495:U		
D	Vanguard_Liberator	39	0	3495:VR		
D	Vanguard_Liberator_Large	39	0	3495:U		
D	Vanguard_Maestro	39	0	3495:VR		
D	Vanguard_Maestro_Large	39	0	3495:U		
D	Vanguard_Mason	39	0	3495:VR		
D	Vanguard_Mason_Large	39	0	3495:U		
D	Vanguard_Mesmerizer	39	0	3495:VR		
D	Vanguard_Mesmerizer_Large	39	0	3495:U		
D	Vanguard_Militant	39	0	3495:VR		
D	Vanguard_Militant_Large	39	0	3495:U		
D	Vanguard_Minstrel	39	0	3495:VR		
D	Vanguard_Minstrel_Large	39	0	3495:U		
D	Vanguard_Neckchopper	39	0	3495:VR		
D	Vanguard_Neckchopper_Large	39	0	3495:U		
D	Vanguard_Necromancer	39	0	3495:VR		
D	Vanguard_Necromancer_Large	39	0	3495:U		
D	Vanguard_Ogresoother	39	0	3495:VR		
D	Vanguard_Ogresoother_Large	39	0	3495:U		
D	Vanguard_Oracle	39	0	3495:VR		
D	Vanguard_Partisan	39	0	3495:VR		
D	Vanguard_Partisan_Large	39	0	3495:U		
D	Vanguard_Pathfinder	39	0	3495:VR		
D	Vanguard_Pathfinder_Large	39	0	3495:U		
D	Vanguard_Persecutor	39	0	3495:VR		
D	Vanguard_Persecutor_Large	39	0	3495:U		
D	Vanguard_Pillager	39	0	3495:VR		
D	Vanguard_Pillager_Large	39	0	3495:U		
D	Vanguard_Pitfighter	39	0	3495:VR		
D	Vanguard_Pitfighter_Large	39	0	3495:U		
D	Vanguard_Predator	39	0	3495:VR		
D	Vanguard_Predator_Large	39	0	3495:U		
D	Vanguard_Prelate	39	0	3495:VR		
D	Vanguard_Prelate_Large	39	0	3495:U		
D	Vanguard_Priest	39	0	3495:VR		
D	Vanguard_Priest_Large	39	0	3495:U		
D	Vanguard_Protector	39	0	3495:VR		
D	Vanguard_Protector_Large	39	0	3495:U		
D	Vanguard_Purloiner	39	0	3495:VR		
D	Vanguard_Purloiner_Large	39	0	3495:U		
D	Vanguard_Ronin	39	0	3495:VR		
D	Vanguard_Ronin_Large	39	0	3495:U		
D	Vanguard_Salvager	39	0	3495:VR		
D	Vanguard_Salvager_Large	39	0	3495:U		
D	Vanguard_Sentinel	39	0	3495:VR		
D	Vanguard_Sentinel_Large	39	0	3495:U		
D	Vanguard_Shaman	39	0	3495:VR		
D	Vanguard_Shaman_Large	39	0	3495:U		
D	Vanguard_Skirmisher	39	0	3495:VR		
D	Vanguard_Smithy	39	0	3495:VR		
D	Vanguard_Smithy_Large	39	0	3495:U		
D	Vanguard_Thaumaturge	39	0	3495:VR		
D	Vanguard_Thaumaturge_Large	39	0	3495:U		
D	Vanguard_Tinkerer	39	0	3495:VR		
D	Vanguard_Tinkerer_Large	39	0	3495:U		
D	Vanguard_Trooper	39	0	3495:VR		
D	Vanguard_Trooper_Large	39	0	3495:U		
D	Vanguard_Undertaker	39	0	3495:VR		
D	Vanguard_Undertaker_Large	39	0	3495:U		
D	Vanguard_Vexer	39	0	3495:VR		
D	Vanguard_Vexer_Large	39	0	3495:U		
D	Vanguard_Vigilante	39	0	3495:VR		
D	Vanguard_Vigilante_Large	39	0	3495:U		
D	Vanguard_Vindicator	39	0	3495:VR		
D	Vanguard_Vindicator_Large	39	0	3495:U		
D	Vanguard_Visionary	39	0	3495:VR		
D	Vanguard_Welldigger	39	0	3495:VR		
D	Vanguard_Welldigger_Large	39	0	3495:U		
D	Adamantking_Effigy	40	0	4248:R,749:VR,748:VR,1455:VR		
D	Aitvaras	40	1	5901:A,3497:VR		
D	Alklha	40	1	5900:A,3497:VR		
D	Apocalyptic_Beast	40	1	3474:A,3497:VR		
D	Arch_Apocalyptic_Beast	40	1	10818:C,10756:C,10757:C,3497:C		
D	Baa_Dava_the_Bibliophage	40	1	5902:R,3497:VR,15116:U		
D	Barong	40	1	5899:A,3497:VR		
D	Doo_Peku_the_Fleetfoot	40	1	5902:R,3497:VR,15144:U		
D	Elvaansticker_Bxafraff	40	1	5902:R,3497:VR,15145:U		
D	Flamecaller_Zoeqdoq	40	1	5902:R,3497:VR,15105:U		
D	GiBhe_Fleshfeaster	40	1	5902:R,3497:VR,15074:U		
D	Goblin_Replica	40	0	4248:R,749:VR,748:VR		
D	Gosspix_Blabberlips	40	1	5902:R,3497:VR,15106:U		
D	Hamfist_Gukhbuk	40	1	5902:R,3497:3,15118:U		
D	Koo_Rahi_the_Levinblade	40	1	5902:R,3497:VR,15128:U		
D	Lost_Aitvaras	40	1	3478:A,18541:C,3497:C		
D	Lost_Alklha	40	1	3477:A,11923:C,3497:C		
D	Lost_Barong	40	1	3476:A,10984:C,3497:C		
D	Lost_Stihi	40	1	3475:A,10941:C,3497:C		
D	Lyncean_Juwgneg	40	1	5902:R,15127:U,3497:VR		
D	Manifest_Icon	40	0	4248:R,749:VR,748:VR,1449:VR		
D	Nightmare_Bunny	40	0	3457:VR,3497:R		
D	Nightmare_Bunny_HI	40	0	3463:R,3466:VR,3497:U		
D	Nightmare_Crab	40	0	3457:VR,3497:R		
D	Nightmare_Crab_HI	40	0	3465:R,3466:VR,3497:U		
D	Nightmare_Crawler	40	0	3457:VR,3497:R		
D	Nightmare_Crawler_HI	40	0	3464:R,3466:VR,3497:U		
D	Nightmare_Dhalmel	40	0	3457:VR,3497:R,3465:R,3466:VR		
D	Nightmare_Dhalmel_Small	40	0	3457:VR,3497:R		
D	Nightmare_Eft	40	0	3457:VR,3497:R		
D	Nightmare_Eft_HI	40	0	3463:R,3466:VR,3497:U		
D	Nightmare_Mandragora	40	0	3457:VR,3497:R		
D	Nightmare_Mandragora_HI	40	0	3463:R,3466:VR,3497:U		
D	Nightmare_Raven	40	0	3457:VR,3497:R		
D	Nightmare_Raven_HI	40	0	3464:R,3466:VR,3497:U		
D	Nightmare_Scorpion	40	0	3457:VR,3497:R		
D	Nightmare_Scorpion_HI	40	0	3465:R,3466:VR,3497:U		
D	Nightmare_Uragnite	40	0	3457:VR,3497:R		
D	Nightmare_Uragnite_HI	40	0	3464:R,3466:VR,3497:U		
D	QuPho_Bloodspiller	40	1	5902:R,3497:VR,15102:U		
D	Ree_Nata_the_Melomanic	40	1	5902:R,15081:U,3497:VR		
D	Serjeant_Tombstone	40	0	4248:R,749:VR,748:VR,1452:VR		
D	Shamblix_Rottenheart	40	1	5902:R,15109:U,3497:VR		
D	Stihi	40	1	5898:A,3497:VR		
D	TeZha_Ironclad	40	1	5902:R,3497:VR,15108:U		
D	VaRhu_Bodysnatcher	40	1	5902:R,3497:VR,15092:U		
D	Vanguard_Alchemist	40	0	3497:VR		
D	Vanguard_Alchemist_Large	40	0	3497:U		
D	Vanguard_Ambusher	40	0	3497:VR		
D	Vanguard_Ambusher_Large	40	0	3497:U		
D	Vanguard_Amputator	40	0	3497:VR		
D	Vanguard_Amputator_Large	40	0	3497:U		
D	Vanguard_Armorer	40	0	3497:VR		
D	Vanguard_Armorer_Large	40	0	3497:U		
D	Vanguard_Assassin	40	0	3497:VR		
D	Vanguard_Assassin_Large	40	0	3497:U		
D	Vanguard_Backstabber	40	0	3497:VR		
D	Vanguard_Backstabber_Large	40	0	3497:U		
D	Vanguard_Beasttender	40	0	3497:VR		
D	Vanguard_Beasttender_Large	40	0	3497:U		
D	Vanguard_Bugler	40	0	3497:VR		
D	Vanguard_Bugler_Large	40	0	3497:U		
D	Vanguard_Chanter	40	0	3497:VR		
D	Vanguard_Chanter_Large	40	0	3497:U		
D	Vanguard_Constable	40	0	3497:VR		
D	Vanguard_Constable_Large	40	0	3497:U		
D	Vanguard_Defender	40	0	3497:VR		
D	Vanguard_Defender_Large	40	0	3497:U		
D	Vanguard_Dollmaster	40	0	3497:VR		
D	Vanguard_Dollmaster_Large	40	0	3497:U		
D	Vanguard_Dragontamer	40	0	3497:U		
D	Vanguard_Dragontamer_Large	40	0	3497:U		
D	Vanguard_Drakekeeper	40	0	3497:VR		
D	Vanguard_Drakekeeper_Large	40	0	3497:U		
D	Vanguard_Enchanter	40	0	3497:VR		
D	Vanguard_Enchanter_Large	40	0	3497:U		
D	Vanguard_Exemplar	40	0	3497:VR		
D	Vanguard_Exemplar_Large	40	0	3497:U		
D	Vanguard_Footsoldier	40	0	3497:VR		
D	Vanguard_Footsoldier_Large	40	0	3497:U		
D	Vanguard_Grappler	40	0	3497:VR		
D	Vanguard_Grappler_Large	40	0	3497:U		
D	Vanguard_Gutslasher	40	0	3497:VR		
D	Vanguard_Gutslasher_Large	40	0	3497:U		
D	Vanguard_Hatamoto	40	0	3497:VR		
D	Vanguard_Hatamoto_Large	40	0	3497:U		
D	Vanguard_Hawker	40	0	3497:VR		
D	Vanguard_Hawker_Large	40	0	3497:U		
D	Vanguard_Hitman	40	0	3497:VR		
D	Vanguard_Hitman_Large	40	0	3497:U		
D	Vanguard_Impaler	40	0	3497:VR		
D	Vanguard_Impaler_Large	40	0	3497:U		
D	Vanguard_Inciter	40	0	3497:VR		
D	Vanguard_Inciter_Large	40	0	3497:U		
D	Vanguard_Kusa	40	0	3497:VR		
D	Vanguard_Kusa_Large	40	0	3497:U		
D	Vanguard_Liberator	40	0	3497:VR		
D	Vanguard_Liberator_Large	40	0	3497:U		
D	Vanguard_Maestro	40	0	3497:VR		
D	Vanguard_Maestro_Large	40	0	3497:U		
D	Vanguard_Mason	40	0	3497:VR		
D	Vanguard_Mason_Large	40	0	3497:U		
D	Vanguard_Mesmerizer	40	0	3497:VR		
D	Vanguard_Mesmerizer_Large	40	0	3497:U		
D	Vanguard_Militant	40	0	3497:VR		
D	Vanguard_Militant_Large	40	0	3497:U		
D	Vanguard_Minstrel	40	0	3497:VR		
D	Vanguard_Minstrel_Large	40	0	3497:U		
D	Vanguard_Neckchopper	40	0	3497:VR		
D	Vanguard_Neckchopper_Large	40	0	3497:U		
D	Vanguard_Necromancer	40	0	3497:VR		
D	Vanguard_Necromancer_Large	40	0	3497:U		
D	Vanguard_Ogresoother	40	0	3497:VR		
D	Vanguard_Ogresoother_Large	40	0	3497:U		
D	Vanguard_Oracle	40	0	3497:VR		
D	Vanguard_Partisan	40	0	3497:VR		
D	Vanguard_Partisan_Large	40	0	3497:U		
D	Vanguard_Pathfinder	40	0	3497:VR		
D	Vanguard_Pathfinder_Large	40	0	3497:U		
D	Vanguard_Persecutor	40	0	3497:VR		
D	Vanguard_Persecutor_Large	40	0	3497:U		
D	Vanguard_Pillager	40	0	3497:VR		
D	Vanguard_Pillager_Large	40	0	3497:U		
D	Vanguard_Pitfighter	40	0	3497:VR		
D	Vanguard_Pitfighter_Large	40	0	3497:U		
D	Vanguard_Predator	40	0	3497:VR		
D	Vanguard_Predator_Large	40	0	3497:U		
D	Vanguard_Prelate	40	0	3497:VR		
D	Vanguard_Prelate_Large	40	0	3497:U		
D	Vanguard_Priest	40	0	3497:VR		
D	Vanguard_Priest_Large	40	0	3497:U		
D	Vanguard_Protector	40	0	3497:VR		
D	Vanguard_Protector_Large	40	0	3497:U		
D	Vanguard_Purloiner	40	0	3497:VR		
D	Vanguard_Purloiner_Large	40	0	3497:U		
D	Vanguard_Ronin	40	0	3497:VR		
D	Vanguard_Ronin_Large	40	0	3497:U		
D	Vanguard_Salvager	40	0	3497:VR		
D	Vanguard_Salvager_Large	40	0	3497:U		
D	Vanguard_Sentinel	40	0	3497:VR		
D	Vanguard_Sentinel_Large	40	0	3497:U		
D	Vanguard_Shaman	40	0	3497:VR		
D	Vanguard_Shaman_Large	40	0	3497:U		
D	Vanguard_Skirmisher	40	0	3497:VR		
D	Vanguard_Skirmisher_Large	40	0	3497:U		
D	Vanguard_Smithy	40	0	3497:VR		
D	Vanguard_Smithy_Large	40	0	3497:U		
D	Vanguard_Thaumaturge	40	0	3497:VR		
D	Vanguard_Thaumaturge_Large	40	0	3497:U		
D	Vanguard_Tinkerer	40	0	3497:VR		
D	Vanguard_Tinkerer_Large	40	0	3497:U		
D	Vanguard_Trooper	40	0	3497:VR		
D	Vanguard_Trooper_Large	40	0	3497:U		
D	Vanguard_Undertaker	40	0	3497:VR		
D	Vanguard_Undertaker_Large	40	0	3497:U		
D	Vanguard_Vexer	40	0	3497:VR		
D	Vanguard_Vexer_Large	40	0	3497:U		
D	Vanguard_Vigilante	40	0	3497:VR		
D	Vanguard_Vigilante_Large	40	0	3497:U		
D	Vanguard_Vindicator	40	0	3497:VR		
D	Vanguard_Vindicator_Large	40	0	3497:U		
D	Vanguard_Visionary	40	0	3497:VR		
D	Vanguard_Visionary_Large	40	0	3497:U		
D	Vanguard_Welldigger	40	0	3497:VR		
D	Vanguard_Welldigger_Large	40	0	3497:U		
D	Woodnix_Shrillwhistle	40	1	5902:R,3497:VR,15095:U		
D	Adamantking_Effigy	41	0	4248:R,749:VR,748:VR,1455:VR		
D	Antaeus	41	1	3479:A,3496:VR		
D	Arch_Antaeus	41	1	11461:C,10758:C,10759:C,3496:C		
D	Goblin_Replica	41	0	4248:R,749:VR,748:VR		
D	Lost_Scolopendra	41	1	3481:A,10983:C,3496:C		
D	Lost_Stringes	41	1	3480:A,10942:C,3496:C		
D	Lost_Suttung	41	1	3482:A,19738:C,3496:C		
D	Manifest_Icon	41	0	4248:R,749:VR,748:VR,1449:VR		
D	Nightmare_Diremite	41	0	3458:VR,3496:R		
D	Nightmare_Diremite_HI	41	0	3469:R,3496:U		
D	Nightmare_Gaylas	41	0	3458:VR,3496:R		
D	Nightmare_Gaylas_HI	41	0	3468:R,3496:U		
D	Nightmare_Kraken	41	0	3458:VR,3496:R		
D	Nightmare_Kraken_HI	41	0	3468:R,3496:U		
D	Nightmare_Raptor	41	0	3458:VR,3496:R		
D	Nightmare_Raptor_HI	41	0	3469:R,3496:U		
D	Nightmare_Roc	41	0	3458:VR,3496:R		
D	Nightmare_Roc_HI	41	0	3468:R,3496:U		
D	Nightmare_Snoll	41	0	3458:VR,3496:R		
D	Nightmare_Snoll_HI	41	0	3467:R,3496:U		
D	Nightmare_Stirge	41	0	3458:VR,3496:R		
D	Nightmare_Stirge_HI	41	0	3467:R,3496:U		
D	Nightmare_Tiger	41	0	3458:VR,3496:R		
D	Nightmare_Tiger_HI	41	0	3469:R,3496:U		
D	Nightmare_Weapon	41	0	3458:VR,3496:R		
D	Nightmare_Weapon_HI	41	0	3467:R,3496:U		
D	Scolopendra	41	1	5903:A,3496:VR		
D	Serjeant_Tombstone	41	0	4248:R,749:VR,748:VR,1452:VR		
D	Stringes	41	1	5904:A,3496:VR		
D	Suttung	41	1	5905:A,3496:VR		
D	Vanguard_Alchemist	41	0	3496:VR		
D	Vanguard_Ambusher	41	0	3496:VR		
D	Vanguard_Amputator	41	0	3496:VR		
D	Vanguard_Amputator_Large	41	0	3496:U		
D	Vanguard_Armorer	41	0	3496:VR		
D	Vanguard_Assassin	41	0	3496:VR		
D	Vanguard_Assassin_Large	41	0	3496:U		
D	Vanguard_Backstabber	41	0	3496:VR		
D	Vanguard_Backstabber_Large	41	0	3496:U		
D	Vanguard_Beasttender	41	0	3496:VR		
D	Vanguard_Beasttender_Large	41	0	3496:U		
D	Vanguard_Bugler	41	0	3496:VR		
D	Vanguard_Bugler_Large	41	0	3496:U		
D	Vanguard_Chanter	41	0	3496:VR		
D	Vanguard_Chanter_Large	41	0	3496:U		
D	Vanguard_Constable	41	0	3496:VR		
D	Vanguard_Constable_Large	41	0	3496:U		
D	Vanguard_Defender	41	0	3496:VR		
D	Vanguard_Defender_Large	41	0	3496:U		
D	Vanguard_Dollmaster	41	0	3496:VR		
D	Vanguard_Dollmaster_Large	41	0	3496:U		
D	Vanguard_Dragontamer	41	0	3496:VR		
D	Vanguard_Dragontamer_Large	41	0	3496:U		
D	Vanguard_Drakekeeper	41	0	3496:VR		
D	Vanguard_Drakekeeper_Large	41	0	3496:U		
D	Vanguard_Enchanter	41	0	3496:VR		
D	Vanguard_Exemplar	41	0	3496:VR		
D	Vanguard_Footsoldier	41	0	3496:VR		
D	Vanguard_Footsoldier_Large	41	0	3496:U		
D	Vanguard_Grappler	41	0	3496:VR		
D	Vanguard_Grappler_Large	41	0	3496:U		
D	Vanguard_Gutslasher	41	0	3496:VR		
D	Vanguard_Gutslasher_Large	41	0	3496:U		
D	Vanguard_Hatamoto	41	0	3496:VR		
D	Vanguard_Hatamoto_Large	41	0	3496:U		
D	Vanguard_Hawker	41	0	3496:VR		
D	Vanguard_Hawker_Large	41	0	3496:U		
D	Vanguard_Hitman	41	0	3496:VR		
D	Vanguard_Hitman_Large	41	0	3496:U		
D	Vanguard_Impaler	41	0	3496:VR		
D	Vanguard_Impaler_Large	41	0	3496:U		
D	Vanguard_Inciter	41	0	3496:VR		
D	Vanguard_Kusa	41	0	3496:VR		
D	Vanguard_Kusa_Large	41	0	3496:U		
D	Vanguard_Liberator	41	0	3496:VR		
D	Vanguard_Liberator_Large	41	0	3496:U		
D	Vanguard_Maestro	41	0	3496:VR		
D	Vanguard_Maestro_Large	41	0	3496:U		
D	Vanguard_Mason	41	0	3496:VR		
D	Vanguard_Mason_Large	41	0	3496:U		
D	Vanguard_Mesmerizer	41	0	3496:VR		
D	Vanguard_Mesmerizer_Large	41	0	3496:U		
D	Vanguard_Militant	41	0	3496:VR		
D	Vanguard_Militant_Large	41	0	3496:U		
D	Vanguard_Minstrel	41	0	3496:VR		
D	Vanguard_Minstrel_Large	41	0	3496:U		
D	Vanguard_Neckchopper	41	0	3496:VR		
D	Vanguard_Neckchopper_Large	41	0	3496:U		
D	Vanguard_Necromancer	41	0	3496:VR		
D	Vanguard_Necromancer_Large	41	0	3496:U		
D	Vanguard_Ogresoother	41	0	3496:VR		
D	Vanguard_Ogresoother_Large	41	0	3496:U		
D	Vanguard_Oracle	41	0	3496:VR		
D	Vanguard_Oracle_Large	41	0	3496:U		
D	Vanguard_Partisan	41	0	3496:VR		
D	Vanguard_Partisan_Large	41	0	3496:U		
D	Vanguard_Pathfinder	41	0	3496:VR		
D	Vanguard_Pathfinder_Large	41	0	3496:U		
D	Vanguard_Persecutor	41	0	3496:VR		
D	Vanguard_Persecutor_Large	41	0	3496:U		
D	Vanguard_Pillager	41	0	3496:VR		
D	Vanguard_Pillager_Large	41	0	3496:U		
D	Vanguard_Pitfighter	41	0	3496:VR		
D	Vanguard_Pitfighter_Large	41	0	3496:U		
D	Vanguard_Predator	41	0	3496:VR		
D	Vanguard_Predator_Large	41	0	3496:U		
D	Vanguard_Prelate	41	0	3496:VR		
D	Vanguard_Prelate_Large	41	0	3496:U		
D	Vanguard_Priest	41	0	3496:VR		
D	Vanguard_Priest_Large	41	0	3496:U		
D	Vanguard_Protector	41	0	3496:VR		
D	Vanguard_Protector_Large	41	0	3496:U		
D	Vanguard_Purloiner	41	0	3496:VR		
D	Vanguard_Purloiner_Large	41	0	3496:U		
D	Vanguard_Ronin	41	0	3496:VR		
D	Vanguard_Ronin_Large	41	0	3496:U		
D	Vanguard_Salvager	41	0	3496:VR		
D	Vanguard_Salvager_Large	41	0	3496:U		
D	Vanguard_Sentinel	41	0	3496:VR		
D	Vanguard_Shaman	41	0	3496:VR		
D	Vanguard_Shaman_Large	41	0	3496:U		
D	Vanguard_Skirmisher	41	0	3496:VR		
D	Vanguard_Smithy	41	0	3496:VR		
D	Vanguard_Smithy_Large	41	0	3496:U		
D	Vanguard_Thaumaturge	41	0	3496:VR		
D	Vanguard_Thaumaturge_Large	41	0	3496:U		
D	Vanguard_Tinkerer	41	0	3496:VR		
D	Vanguard_Trooper	41	0	3496:VR		
D	Vanguard_Trooper_Large	41	0	3496:U		
D	Vanguard_Undertaker	41	0	3496:VR		
D	Vanguard_Undertaker_Large	41	0	3496:U		
D	Vanguard_Vexer	41	0	3496:VR		
D	Vanguard_Vexer_Large	41	0	3496:U		
D	Vanguard_Vigilante	41	0	3496:VR		
D	Vanguard_Vigilante_Large	41	0	3496:U		
D	Vanguard_Vindicator	41	0	3496:VR		
D	Vanguard_Vindicator_Large	41	0	3496:U		
D	Vanguard_Visionary	41	0	3496:VR		
D	Vanguard_Visionary_Large	41	0	3496:U		
D	Vanguard_Welldigger	41	0	3496:VR		
D	Adamantking_Effigy	42	0	4248:R,749:VR,748:VR,1455:VR		
D	Diabolos_Club	42	1	3483:A		
D	Diabolos_Diamond	42	1	3483:A		
D	Diabolos_Heart	42	1	3483:A		
D	Diabolos_Letum	42	1	10944:C,11924:C,10761:U,10760:U,3493:U,3494:U		
D	Diabolos_Nox	42	1	10944:C,11924:C,10761:U,10760:U,3493:U,3494:U		
D	Diabolos_Somnus	42	1	10944:C,11924:C,10761:U,10760:U,3493:U,3494:U		
D	Diabolos_Spade	42	1	3483:A		
D	Diabolos_Umbra	42	1	10944:C,11924:C,10761:U,10760:U,3493:U,3494:U		
D	Goblin_Replica	42	0	4248:R,749:VR,748:VR		
D	Hydra_Bard	42	0	3459:VR		
D	Hydra_Beastmaster	42	0	3459:VR		
D	Hydra_Black_Mage	42	0	3459:VR		
D	Hydra_Dark_Knight	42	0	3459:VR		
D	Hydra_Dragoon	42	0	3459:VR		
D	Hydra_Monk	42	0	3459:VR		
D	Hydra_Ninja	42	0	3459:VR		
D	Hydra_Paladin	42	0	3459:VR		
D	Hydra_Ranger	42	0	3459:VR		
D	Hydra_Red_Mage	42	0	3459:VR		
D	Hydra_Samurai	42	0	3459:VR		
D	Hydra_Summoner	42	0	3459:VR		
D	Hydra_Thief	42	0	3459:VR		
D	Hydra_Warrior	42	0	3459:VR		
D	Hydra_White_Mage	42	0	3459:VR		
D	Kindred_Bard	42	0	3484:R		
D	Kindred_Beastmaster	42	0	3484:R		
D	Kindred_Black_Mage	42	0	3484:R		
D	Kindred_Dark_Knight	42	0	3484:R		
D	Kindred_Dragoon	42	0	3484:R		
D	Kindred_Monk	42	0	3484:R		
D	Kindred_Ninja	42	0	3484:R		
D	Kindred_Paladin	42	0	3484:R		
D	Kindred_Ranger	42	0	3484:R		
D	Kindred_Red_Mage	42	0	3484:R		
D	Kindred_Samurai	42	0	3484:R		
D	Kindred_Summoner	42	0	3484:R		
D	Kindred_Thief	42	0	3484:R		
D	Kindred_Warrior	42	0	3484:R		
D	Kindred_White_Mage	42	0	3484:R		
D	Manifest_Icon	42	0	4248:R,749:VR,748:VR,1449:VR		
D	Nightmare_Bugard	42	0	3459:VR		
D	Nightmare_Cluster	42	0	3485:VR,3486:VR		
D	Nightmare_Hornet	42	0	3459:VR		
D	Nightmare_Leech	42	0	3485:VR,3486:VR		
D	Nightmare_Makara	42	0	3459:VR		
D	Nightmare_Worm	42	0	3459:VR		
D	Serjeant_Tombstone	42	0	4248:R,749:VR,748:VR,1452:VR		
D	Vanguard_Eye	42	1	4248:R,749:VR,748:VR		
D	Abas	45	1	2949:A,11525:C		
D	Adze	45	1	11735:C,11594:R	1475	1306
D	Alectryon	45	1	11642:C	1472	
D	Beholder	45	0	2917:U,914:C,939:R		
D	Bhumi	45	1	2490:VR	1434	
D	Blood_Bat	45	0	2919:U,922:U		
D	Bog_Body	45	0	2212:U,2165:VR,2490:R		
D	Cannered_Noz	45	1	2947:U,11607:C		
D	Canyon_Eft	45	0	2922:U,4362:C,1623:R		
D	Canyon_Scorpion	45	0	2921:U,897:U,896:U		
D	Caoineag	45	0	2918:U		
D	Chloris	45	1	11509:A,2928:A,2928:VC,12741:VC,3225:VC,14888:R,3223:R	1476	1300
D	Chukwa	45	1	2933:A,2933:VC,17185:C,11595:R	1471	1305
D	Cluckatrice	45	0	2923:U,842:U,854:U,4435:U		
D	Cuelebre	45	1	2939:A,2939:VC,17626:C,11592:R	1406	1307
D	Ephemeral_Clionid	45	0	2890:R,2888:VR		
D	Ephemeral_Clionid_Large	45	0	2890:R,2888:VR		
D	Ephemeral_Clionid_Small	45	0	2890:R,2888:VR		
D	Ephemeral_Clionid_XLarge	45	0	2890:R,2888:VR		
D	Ephemeral_Limule	45	0	2889:R,2888:VR		
D	Ephemeral_Limule_Large	45	0	2889:R,2888:VR		
D	Ephemeral_Limule_Small	45	0	2889:R,2888:VR		
D	Ephemeral_Limule_XLarge	45	0	2889:R,2888:VR		
D	Gancanagh	45	1	2948:A,19249:C		
D	Glavoid	45	1	11508:A,2927:A,2927:VC,2499:VC,3222:VC,3225:R,2499:R	1477	1301
D	Gulch_Limule	45	0	2916:U,2889:R,2888:VR		
D	Gully_Clionid	45	0	2915:U,2890:R,2888:VR		
D	Halimede	45	1	2945:A,11564:C,2890:R,2888:VR		
D	Hedetet	45	1	12480:C	1470	
D	Hieracosphinx	45	0	2925:U,1116:U,1123:R		
D	Iratham	45	1	11733:A,11637:C,3222:VC,3225:VC,13791:R,2490:VR		1302
D	Jaguarundi	45	0	2924:U,4377:U,863:U		
D	Lachrymater	45	1	19250:C		
D	Lacovie	45	1	11521:A,11729:R,11507:VC,3224:VC,3222:R		1299
D	Lamenter	45	0	2926:U		
D	Manananggal	45	1	2934:A,2934:VC,11604:C,11737:R	1406	
D	Mictlantecuhtli	45	1	2940:A,2940:VC,15019:C,11597:R	1434	1308
D	Minhocao	45	1	18510:C,11596:R	1473	
D	Muscaliet	45	1	11419:C	1474	
D	Myrmecoleon	45	1	11517:A,11548:VC,3222:VC,17113:R,3223:VC		1304
D	Naul	45	0	2490:VR		
D	Nematocera	45	0	2522:C,2490:VR		
D	Ophanim	45	1	15429:C	1468	
D	Pachypodium	45	0	2920:U,17868:U		
D	Quetzalli	45	1	11551:C,11605:R	1388	
D	Tefenet	45	1	2950:A,11741:C		
D	Thalassinon	45	0	2490:VR		
D	Treble_Noctules	45	1	11641:C	1469	
D	Usurper	45	1			1303
D	Vermes_Carnium	45	0	2490:VR		
D	Vetehinen	45	1	2946:A,11640:C,2889:R,2888:VR		
D	Wiederganger	45	0	1639:U,1614:U,2490:VR		
D	Blanched_Kraken	46	0	888:A,4484:R		
D	Gugru_Crab	46	0	4400:C,881:U,1889:R,1193:VR		
D	Gugru_Jagil	46	0	868:U		
D	Gugru_Orobon	46	0	5563:R		
D	Northern_Piranu	46	0	18418:U,15702:U		
D	Ocean_Jagil	46	0	868:U		
D	Ocean_Kraken	46	0	888:A,4484:R		
D	Passage_Crab	46	0	4400:C,1889:R,881:R,1193:VR		
D	Revenant_SoZ_ENS_FY	46	0	825:C,940:U		
D	Thunder_Elemental	46	0	4108:A,4108:C,4108:C		
D	Water_Elemental	46	0	4109:A,4109:C,4109:C		
D	Blanched_Kraken	47	0	888:A,4484:R		
D	Gugru_Crab	47	0	4400:C,881:U,1889:R,1193:VR		
D	Gugru_Jagil	47	0	868:U		
D	Gugru_Orobon	47	0	5563:R		
D	Ocean_Jagil	47	0	868:U		
D	Ocean_Kraken	47	0	888:A,4484:R		
D	Passage_Crab	47	0	4400:C,1889:R,881:R,1193:VR		
D	Revenant_SoZ_ENS_FY	47	0	825:C,940:U		
D	Southern_Piranu	47	0	18419:U,15702:U		
D	Thunder_Elemental	47	0	4108:A,4108:C,4108:C		
D	Water_Elemental	47	0	4109:A,4109:C,4109:C		
D	Aht_Urhgan_Attercop	51	0	838:C,2462:R		
D	Air_Elemental	51	0	4106:A,4106:C,4106:C		
D	Ameretat	51	0	2307:C,2361:U,2361:U,1446:VR		
D	Berried_Chigoe	51	1	2015:C,942:R		
D	Carmine_Eruca	51	0	839:U,816:R,4357:C		
D	Chelicerata	51	1	2815:U,2816:U		
D	Chigoe	51	0	2229:C,2365:VR		
D	Chigoe_Small	51	0	2229:C,2365:VR		
D	Dark_Esquire	51	0	928:C,17316:U		
D	Defoliate_Treant	51	0	923:VC,918:C,4448:U		
D	Gharial	51	1	17971:U		
D	Gotoh_Zha_the_Redolent	51	1	2611:A,19032:VC,19037:VC		
D	Grand_Marid	51	0	2151:C,2166:R		
D	Great_Ameretat	51	0	2307:C,2361:U,2361:U,1446:VR		
D	Haunt	51	0	825:C,940:U		
D	Hydra	51	1	2172:A,2172:C,5564:A,2158:A,5564:A,2158:C,15530:C,17952:C		
D	Iriz_Ima	51	1	2613:A,19154:C,11366:C		
D	Jaded_Jody	51	1	18741:C,15613:U,2307:U		
D	Kissing_Leech	51	0	924:U,930:R,1125:VR		
D	Lesser_Colibri	51	0	2150:VC,2171:C		
D	Mamool_Ja_Bounder	51	0	2331:U,2225:U,2162:VR		
D	Mamool_Ja_Mimicker	51	0	2331:U,2225:U,2162:VR		
D	Mamool_Ja_Savant	51	0	2331:U,2225:U,2227:VR		
D	Mamool_Ja_Sophist	51	0	2331:U,2225:U,2227:VR		
D	Mamool_Ja_Zenist	51	0	2331:U,2225:U,2162:VR		
D	Marid	51	0	2151:C,2166:R		
D	Mercurial_Makara	51	0	868:U		
D	Puk_WW	51	0	2148:VC,5569:U,2229:R		
D	Red_Kisser	51	0	924:U,930:R,1125:VR		
D	Red_Osculator	51	0	924:U,930:R,1125:VR		
D	Red_Smoocher	51	0	924:U,930:R,1125:VR		
D	Soldier_Pephredo	51	0	2164:C,5562:U,925:R,4508:VR		
D	Tinnin	51	1	5564:A,2172:A,2172:U,2158:A,2609:A		
D	Treant_Sapling_WW_BT	51	0	953:C,574:R,575:VR		
D	Vulpangue	51	1	2616:A,16154:C,17754:C		
D	Wajaom_Tiger	51	0	884:C,2461:R		
D	Woodland_Runner	51	0	853:U		
D	Woodtroll_Dark_Knight	51	0	2333:U,2860:U,2223:R,2161:VR		
D	Woodtroll_Monk	51	0	2333:U,2223:R,2160:VR		
D	Woodtroll_Ranger	51	0	2333:U,2223:R,2160:VR		
D	Woodtroll_Warrior	51	0	2333:U,2860:U,2223:R,2161:VR		
D	Worker_Pephredo	51	0	2164:C,5562:U,925:R,4508:VR		
D	Zoraal_Jas_Pkuucha	51	1	15979:C,17953:C		
D	Aht_Urhgan_Attercop	52	0	838:C,2462:R		
D	Air_Elemental	52	0	4106:A,4106:C,4106:C		
D	Ameretat	52	0	2307:C,2361:U,2361:U,1446:VR		
D	Berried_Chigoe	52	1	2015:C,942:R		
D	Chigoe	52	0	2229:C,2365:VR		
D	Chigoe_Small	52	0	2229:C,2365:VR		
D	Colibri	52	0	2150:VC,2171:U		
D	Dark_Esquire	52	0	928:C,17316:U		
D	Date_Eruca	52	0	839:U,816:R,4357:C		
D	Dea	52	1	2612:A,19031:U,19038:U		
D	Emergent_Elm	52	1	18386:C,15701:U		
D	Grand_Marid	52	0	2151:C,2166:R		
D	Harvestman	52	1	2814:U,2811:U		
D	Haunt	52	0	825:C,940:U		
D	Incubus_Bats_BT	52	0	922:VC,891:U,924:R,930:VR		
D	Kissing_Leech	52	0	924:U,930:R,1125:VR		
D	Lesser_Colibri	52	0	2150:VC,2171:C		
D	Lividroot_Amooshah	52	1	2614:A,11367:C,16153:C		
D	Locus_Colibri	52	0	2150:VC,2171:C		
D	Locus_Wivre	52	0	2427:C,2426:R,2428:VR		
D	Mahishasura	52	1	19235:U		
D	Mamool_Ja_Blusterer	52	0	2226:U,2227:VR		
D	Mamool_Ja_Infiltrator	52	0	2226:U,2162:VR		
D	Mamool_Ja_Lurker	52	0	17716:VC,16167:U,2162:VR		
D	Mamool_Ja_Mimer	52	0	17716:VC,16167:U,2162:VR		
D	Mamool_Ja_Philosopher	52	0	2226:U,2227:VR		
D	Mamool_Ja_Pikeman	52	0	2226:U,2162:VR		
D	Mamool_Ja_Stabler	52	0	2226:U,16167:U,2162:VR		
D	Marid	52	0	2151:C,2166:R		
D	Mercurial_Makara	52	0	868:U		
D	Nis_Puk	52	1	15946:U		
D	Olden_Treant	52	0	923:VC,918:C,4448:U		
D	Red_Kisser	52	0	924:U,930:R,1125:VR		
D	Red_Osculator	52	0	924:U,930:R,1125:VR		
D	Red_Smoocher	52	0	924:U,930:R,1125:VR		
D	Sea_Puk_BT	52	0	2148:VC,5569:C,2229:U		
D	Skoffin	52	0	1122:U,1124:R		
D	Treant_Sapling_WW_BT	52	0	953:C,574:R,575:VR		
D	Troll_Sabreur	52	0	2333:U,2223:R,8801:R,2160:VR		
D	Troll_Shieldbearer	52	0	2333:U,2223:R,8801:R,2161:VR		
D	Troll_Surveillant	52	0	2333:U,2223:R,8801:R,2160:VR		
D	Wajaom_Tiger	52	0	884:C,2461:R		
D	Archaic_Mirror	54	0	2174:A		
D	Arrapago_Apkallu	54	0	2149:VC,5568:C		
D	Arrapago_Leech	54	0	924:U,930:R,1125:VR		
D	Ashakku	54	0	924:U,930:R,1125:VR		
D	Bhoot	54	0	940:U,2274:C		
D	Bloody_Bones	54	1	15529:U,18066:U		
D	Dark_Elemental	54	0	4111:A,4111:C,4111:C		
D	Draugar_Servant_blm	54	0	880:C,2219:U		
D	Draugar_Servant_drg	54	0	880:C,2219:U		
D	Draugar_Servant_drk	54	0	880:C,2219:U		
D	Draugar_Servant_thf	54	0	880:C,2219:U		
D	Dweomershell	54	0	4400:C,881:U,1889:R,1193:VR		
D	Emperor_Apkallu	54	0	2149:VC,5568:U		
D	Ephramadian_Shade_cor	54	0	2861:C		
D	Ephramadian_Shade_mnk	54	0	2861:C		
D	Ephramadian_Shade_rdm	54	0	2861:C		
D	Ephramadian_Shade_rng	54	0	2861:C		
D	Euryale	54	1	19125:R		
D	Heraldic_Imp	54	0	2163:VC,2157:R		
D	Ice_Elemental	54	0	4105:A,4105:C,4105:C		
D	Jnun_AR	54	0	940:C,849:U		
D	Lahama	54	0	888:A,4484:VR		
D	Lahama_fished	54	0	888:A,4484:VR		
D	Lamia_Bellydancer	54	0	1869:U,2229:R,2167:VR		
D	Lamia_Dancer	54	0	2332:U,1869:U,2229:R,2167:VR		
D	Lamia_Dartist	54	0	2332:U,1869:U,2229:R,2167:VR		
D	Lamia_Deathdancer	54	0	1869:U,2229:R,2167:VR		
D	Lamia_Fatedealer	54	0	2332:U,2229:R,2167:VR		
D	Lamia_Graverobber	54	0	2332:U,1869:U,2229:R,2167:VR		
D	Lamia_Idolater_blm	54	0	2159:C,2220:R,2218:R,2165:VR		
D	Lamia_Idolater_drk	54	0	2159:C,2220:R,2218:R,2165:VR		
D	Lamia_Necromancer_AR	54	0	1869:C,2229:U,2167:VR		
D	Lamia_No19	54	1	15614:U,18841:U		
D	Lamia_Toxophilite_AR	54	0	1869:C,18688:C,2167:VR		
D	Lamie_Bellydancer	54	0	1869:U,2229:R,2167:VR		
D	Lamie_Deathdancer	54	0	1869:U,2229:R,2167:VR		
D	Lamie_Necromancer	54	0	1869:U,2229:R,2167:VR		
D	Lamie_No7	54	1	17737:C,1869:U,2229:R,2167:VR		
D	Lamie_No8	54	1	16083:C,1869:U,2229:R,2167:VR		
D	Lamie_No9	54	1	14960:C,1869:U,2167:VR		
D	Lamie_Toxophilite	54	0	1869:C,18688:C,2167:VR		
D	Lil_Apkallu	54	1	2637:A,11369:C,11368:C		
D	Llamhigyn_Y_Dwr	54	0	940:C,849:U		
D	Medusa	54	1	2357:VC,14959:C		
D	Merrow_Bladedancer	54	0	2146:C,2219:U,2229:R		
D	Merrow_Chantress	54	0	2332:U,2146:R,2219:U,2229:VR		
D	Merrow_Icedancer	54	0	2332:U,2146:R,2219:U,2229:VR		
D	Merrow_Kabukidancer	54	0	2332:U,2146:R,2219:U,2229:VR		
D	Merrow_No5	54	1	15710:C,2146:U,2229:R		
D	Merrow_Shadowdancer	54	0	2332:U,2146:R,2219:U,2229:VR		
D	Merrow_Songstress	54	0	2146:C,2219:U,2229:R		
D	Merrow_Typhoondancer	54	0	2146:C,2219:U,2229:R		
D	Merrow_Typhoondancer_Large	54	0	2146:C,2219:U,2229:R		
D	Merrow_Wavedancer	54	0	2146:C,2219:U,2229:R		
D	Naraka_Bat	54	0	922:VC,891:U,924:R,930:VR		
D	Nipper	54	0	4400:C,1889:R,881:R,1193:VR		
D	Nirgali	54	0	924:U,930:R,1125:VR		
D	Nix_Bladedancer	54	0	2146:C,2219:U,2229:R		
D	Nix_Songstress	54	0	2146:C,2219:U,2229:R		
D	Nix_Typhoondancer	54	0	2146:C,2219:U,2229:R		
D	Nix_Wavedancer	54	0	2146:C,2219:U,2229:R		
D	Nostokulshedra	54	0	888:A,4484:R		
D	Nuhn	54	1	2632:A,19037:VC,19033:VC		
D	Phasma	54	0	825:C,940:U		
D	Purgatory_Bat_Arrapago	54	0	922:VC,891:U,924:R,930:VR		
D	Qiqirn_Trailer	54	0	2503:VC,17296:VR,2153:VR,1196:VR,947:SR,1155:SR,5595:UR,1888:UR		
D	Qiqirn_Treasure_Hunter	54	0	2503:VC,17296:VR,2153:VR,1196:VR,947:SR,1155:SR,5595:UR,1888:UR		
D	Qutrub_blm	54	0	2220:U,2159:C,2165:VR		
D	Qutrub_drk	54	0	2220:U,2159:C,2165:VR		
D	Reserve_Draugar_AR_blm	54	0	2219:U,880:C,940:U		
D	Reserve_Draugar_AR_drg	54	0	2219:U,880:C,940:U		
D	Reserve_Draugar_AR_drk	54	0	2219:U,880:C,940:U		
D	Reserve_Draugar_AR_thf	54	0	2219:U,880:C,940:U		
D	Seneschal_Imp_AR	54	0	2163:C,2157:R		
D	Soulflayer	54	0	2335:C,2336:U,1724:R		
D	Velionis	54	1	2636:A,18950:C,15916:C		
D	Wootzshell_fished	54	0	4400:C,881:U,1889:R,1193:VR		
D	Zareehkl_the_Jubilant	54	1	2634:A,18949:C,19108:C		
D	Giant_Orobon	57	0	5563:R		
D	Llamhigyn_Y_Dwr	57	0	940:C,849:U		
D	Wootzshell_fished	57	0	4400:C,881:U,1889:R,1193:VR		
D	Abyssal_Pugil	58	0	868:U		
D	Air_Elemental	58	0	4106:A,4106:C,4106:C		
D	Apkallu	58	0	2149:VC,5568:C		
D	Bigclaw_noaggro	58	0	4400:C,1889:R,1193:VR,881:U		
D	Cyan_Deep_Crab	58	0	4400:C,1889:R,881:R,1193:VR		
D	Cyan_Deep_Pugil	58	0	868:U		
D	Imp	58	0	2163:C,2157:R		
D	Kulshedra	58	0	888:A,4484:R		
D	Proteus	58	1	15532:C,17722:U		
D	Submarine_Nipper	58	0	4400:C,1889:R,881:R,1193:VR		
D	Thalassic_Pugil	58	0	868:U		
D	Thunder_Elemental	58	0	4108:A,4108:C,4108:C		
D	Utukku_S	58	0	825:C,940:U		
D	Air_Elemental	59	0	4106:A,4106:C,4106:C		
D	Almighty_Apkallu	59	1	15466:U,15700:U		
D	Apkallu	59	0	2149:VC,5568:C		
D	Bigclaw_noaggro	59	0	4400:C,1889:R,1193:VR,881:U		
D	Cyan_Deep_Crab	59	0	4400:C,1889:R,881:R,1193:VR		
D	Cyan_Deep_Pugil	59	0	868:U		
D	Imp	59	0	2163:C,2157:R		
D	Kulshedra	59	0	888:A,4484:R		
D	Submarine_Nipper	59	0	4400:C,1889:R,881:R,1193:VR		
D	Thalassic_Pugil	59	0	868:U		
D	Thunder_Elemental	59	0	4108:A,4108:C,4108:C		
D	Utukku_S	59	0	825:C,940:U		
D	Anantaboga	61	1	2623:A,19109:C,18448:C		
D	Ancient_Bombs	61	1	644:VR		
D	Assassin_Fly	61	0	846:C		
D	Assassin_Fly_Large	61	0	846:C		
D	Brass_Borer	61	1	2626:A,15018:C,17961:C		
D	Cerberus	61	1	2168:A,2169:A,5565:A,2168:A,18385:VC		
D	Chary_Apkallu	61	1	2815:U,2818:U		
D	Claret	61	1	2627:A,18859:C,16274:C		
D	Dark_Esquire	61	0	928:C,17316:U		
D	Earth_Elemental	61	0	4107:A,4107:C,4107:C		
D	Ebony_Pudding	61	0	2175:VC		
D	Energetic_Eruca	61	1	18584:C,14947:U		
D	Fahrafahr_the_Bloodied	61	1	18872:U		
D	Fire_Elemental	61	0	4104:A,4104:C,4104:C		
D	Garharlor_the_Unruly	61	1	14948:VC,15895:C		
D	Giant_Orobon	61	0	5563:R		
D	Hilltroll_Dark_Knight	61	0	2860:C,2161:VR		
D	Hilltroll_Monk	61	0	2160:VR,2711:R		
D	Hilltroll_Paladin	61	0	18409:C,16166:U,2161:VR		
D	Hilltroll_Puppetmaster	61	0	2160:VR		
D	Hilltroll_Ranger	61	0	2160:VR,2711:R		
D	Hilltroll_Red_Mage	61	0	2729:U,2160:VR		
D	Hilltroll_Warrior	61	0	2860:C,2729:U,2161:VR		
D	Ignamoth	61	1	19232:U		
D	Khromasoul_Bhurborlor	61	1	2621:A,19034:VC,19038:VC		
D	King_Apkallu	61	0	2149:VC,5568:U		
D	Magmatic_Eruca	61	0	839:U,816:R,4357:C		
D	Orichalcumshell	61	0	4400:C,881:U,1889:R,1193:VR		
D	Phasma	61	0	825:C,940:U		
D	Sarameya	61	1	5565:A,2168:A,2169:A,2619:A		
D	Scoriaceous_Eruca	61	0	839:U,816:R,4357:C		
D	Sicklemoon_Crab	61	0	4400:C,881:U,1889:R,1193:VR		
D	Sicklemoon_Jagil	61	0	868:U		
D	Sulphuric_Jagil	61	0	868:U		
D	Sweeping_Cluster	61	0	1630:U,17305:R		
D	Volcanic_Leech	61	0	924:U,930:R,1125:VR		
D	Wamoura	61	0	2173:R		
D	Wamoura_Eclosion	61	0	2337:C,2338:VC		
D	Wamoura_Prince	61	0	2173:U		
D	Wootzshell	61	0	4400:C,881:U,1889:R,1193:VR		
D	Zazalda_Jagil	61	0	868:R,4484:VR		
D	Zhayolm_Apkallu	61	0	2149:VC,5568:U		
D	Achamoth	62	1	2622:A,19034:VC,19035:VC		
D	Antares_H	62	0	897:VC,896:U,1473:R		
D	Archaic_Mirror	62	0	2174:A		
D	Big_Bomb	62	1	17471:C,18707:U		
D	Black_Pudding	62	0	2175:VC		
D	Copper_Borer	62	1	11536:U		
D	Dextrose	62	1	2625:A,18127:C,16338:C		
D	Dorgerwor_the_Astute	62	1	16222:C,2160:R		
D	Earth_Elemental	62	0	4107:A,4107:C,4107:C		
D	Ebony_Pudding	62	0	2175:VC		
D	Farlarder_the_Shrewd	62	1	15624:C,2160:R		
D	Fire_Elemental	62	0	4104:A,4104:C,4104:C		
D	Friars_Lantern	62	0	928:VC,17316:R		
D	Friars_Lantern_Grow	62	0	928:C,2384:R		
D	Gurfurlur_the_Menacing	62	1	2356:VC,15792:C		
D	Kirlirger_the_Abhorrent	62	1	15709:C,2161:R		
D	Magmatic_Eruca	62	0	839:U,816:R,4357:C		
D	Moblin_Billionaire	62	0	2221:A,1638:U,1631:R		
D	Moblin_Millionaire	62	0	2221:A,1638:U,1861:U,1631:R		
D	Mythril_Mouth_Monamaq	62	1	15984:C,1638:U,1631:U		
D	Purgatory_Bat_Halvung	62	0	922:VC,891:U,924:R,930:VR		
D	Qiqirn_Diamantaire	62	0	2503:VC,17296:VR,2153:VR,1196:VR,947:SR,1155:SR,5595:UR,1888:UR		
D	Qiqirn_Mercenary	62	0	2503:VC,17296:VR,2153:VR,1196:VR,947:SR,1155:SR,5595:UR,1888:UR		
D	Reacton	62	1	2624:A,19028:C,19211:C		
D	Troll_Artilleryman_H	62	0	2222:U,2160:VR,2711:R		
D	Troll_Cameist	62	0	2333:U,2223:R,8801:R,2160:VR		
D	Troll_Combatant	62	0	2222:U,2160:VR,2711:R		
D	Troll_Cuirasser_H	62	0	2860:U,2222:U,2161:VR		
D	Troll_Engraver	62	0	2333:U,2223:R,8801:R,2160:VR		
D	Troll_Gemologist	62	0	2333:U,2223:R,8801:R,2161:VR		
D	Troll_Grenadier_H	62	0	2222:U,2160:VR		
D	Troll_Ironworker	62	0	2333:U,2860:U,2223:R,2161:VR		
D	Troll_Lapidarist	62	0	2333:U,2860:U,2223:R,2161:VR		
D	Troll_Machinist	62	0	2222:U,2160:VR		
D	Troll_Scrimer	62	0	2860:U,2222:U,2161:VR		
D	Troll_Smelter	62	0	2333:U,2223:R,2160:VR		
D	Troll_Stoneworker	62	0	2333:U,2223:R,2160:VR		
D	Troll_Targeteer	62	0	18409:C,16166:U,2161:VR		
D	Volcanic_Bats	62	0	922:VC,891:U,924:R,930:VR		
D	Wamoura	62	0	2337:C,2338:VC		
D	Wamouracampa	62	0	2173:R		
D	Wamouracampa_Small	62	0	2173:R		
D	Air_Elemental	65	0	4106:A,4106:C,4106:C		
D	Archaic_Mirror	65	0	2174:A		
D	Battle_Bugard	65	0	1640:C,1622:VR,1680:R		
D	Brei	65	0	637:C		
D	Carriage_Lizard	65	0	926:C,852:U,4362:C		
D	Chamrosh	65	1	2617:A,16240:C,16000:C		
D	Colibri	65	0	2150:VC,2171:U		
D	Darting_Kachaal_Ja	65	1	15898:C,2227:R		
D	Devout_Radol_Ja	65	1	16082:C,2227:R		
D	Dragonscaled_Bugaal_Ja	65	1	14958:U,2162:R		
D	Firedance_Magmaal_Ja	65	1	19234:U		
D	Gulool_Ja_Ja	65	1	2355:VC,15791:C		
D	Hundredfaced_Hapool_Ja	65	1	18422:C,2162:R		
D	Hunting_Raptor	65	0	853:U		
D	Iriri_Samariri	65	1	2615:A,15017:C,16339:C		
D	Mamook_Crab	65	0	936:U,4400:U		
D	Mamool_Ja_Bloodsucker	65	0	924:U		
D	Mamool_Ja_Blusterer_Mamook	65	0	2226:U,2227:VR		
D	Mamool_Ja_Bounder	65	0	2331:U,2225:U,2162:VR		
D	Mamool_Ja_Diver	65	0	2224:VC,888:C,4484:U,887:R		
D	Mamool_Ja_Frogman	65	0	2224:VC,888:C,4484:U,887:R		
D	Mamool_Ja_Infiltrator_Mamook	65	0	2226:U,2162:VR		
D	Mamool_Ja_Lurker_Mamook	65	0	17716:VC,16167:U,2162:VR		
D	Mamool_Ja_Mimer_Mamook	65	0	17716:VC,16167:U,2162:VR		
D	Mamool_Ja_Mimicker	65	0	2331:U,2225:U,2162:VR		
D	Mamool_Ja_Philosopher_Mamook	65	0	2226:U,2227:VR		
D	Mamool_Ja_Pikeman_Mamook	65	0	2226:U,2162:VR		
D	Mamool_Ja_Savant	65	0	2331:U,2225:U,2227:VR		
D	Mamool_Ja_Sophist	65	0	2331:U,2225:U,2227:VR		
D	Mamool_Ja_Spearman	65	0	2331:U,2225:U,2162:VR		
D	Mamool_Ja_Stabler_Mamook	65	0	2226:U,16167:U,2162:VR		
D	Mamool_Ja_Strapper	65	0	2331:U,2225:U,2162:VR		
D	Mamool_Ja_Zenist	65	0	2331:U,2225:U,2227:VR		
D	Nipper_M	65	0	4400:C,881:U,1888:R,1193:VR		
D	Poroggo	65	0	2334:C		
D	Puk_M	65	0	2148:C,5569:R,2229:VR		
D	Qiqirn_Goldsmith	65	0	2503:VC,17296:VR,2153:VR,1196:VR,947:SR,1155:SR,5595:UR,1888:UR		
D	Qiqirn_Poulterer	65	0	2503:VC,17296:VR,2153:VR,1196:VR,947:SR,1155:SR,5595:UR,1888:UR		
D	Sea_Puk_M	65	0	2148:VC,5569:C,2229:U		
D	Spinner	65	0	838:C		
D	Suhur_Mas	65	0	1888:C,868:U		
D	Watch_Wyvern	65	0	1124:R,1122:U		
D	Ziz	65	0	842:U,5581:C		
D	Zizzy_Zillah	65	1	18437:U,14945:C		
D	Air_Elemental	68	0	4106:A,4106:C,4106:C		
D	Anautogenous_Slug	68	0	924:U,930:VR		
D	Aydeewa_Crab	68	0	936:U,4400:U		
D	Aydeewa_Diremite	68	0	2463:U,1700:U,1626:R		
D	Bluestreak_Gyugyuroon	68	1	15531:U,18706:U		
D	Cave_Pugil	68	0	1888:C,868:U		
D	Cave_Tiger	68	0	884:C,861:U		
D	Chigre	68	1	2638:A,15827:C,15828:C		
D	Crystal_Eater	68	1	15978:U,16072:U		
D	Defoliator	68	0	4357:C,839:U,816:R		
D	Deforester	68	0	4357:C,839:U,816:R		
D	Fossorial_Flea	68	0	2229:C,2365:VR		
D	Great_Ameretat	68	0	2307:C,2361:U,2361:U,1446:VR		
D	Lizardtrap	68	1	11496:R		
D	Mold_Eater	68	0	768:C,640:U,642:R,736:VR		
D	Mycohopper	68	0	4373:C,4375:U,4386:R		
D	Mycoskulker	68	0	4373:C,4375:U,4386:VR		
D	Nosferatu	68	1	2620:A,19036:VC,19033:VC		
D	Pandemonium_Warden	68	1	3503:A,3503:R,2372:A,2169:A,2172:A,2158:VC,2168:VC,2371:VC,11281:VC,18447:VC,18759:VC,18594:VC		
D	Phlebotomic_Slug	68	0	924:U,930:R,1125:VR		
D	Puktrap	68	0	1617:R		
D	Qiqirn_Archaeologist	68	0	2503:VC,17296:VR,2153:VR,1196:VR,947:SR,1155:SR,5595:UR,1888:UR		
D	Qiqirn_Enterpriser	68	0	2503:VC,17296:VR,2153:VR,1196:VR,947:SR,1155:SR,5595:UR,1888:UR		
D	Qiqirn_Lieuter	68	0	2503:VC,17296:VR,2153:VR,1196:VR,947:SR,1155:SR,5595:UR,1888:UR		
D	Qiqirn_Mosstrooper	68	0	2503:VC,17296:VR,2153:VR,1196:VR,947:SR,1155:SR,5595:UR,1888:UR		
D	Slime_Eater	68	0	768:C,640:U,642:R,736:VR		
D	Slime_Mold	68	0	637:C		
D	Treant_Sapling_AS_CM	68	0	953:C,574:R,575:VR		
D	Armed_Gears	72	1	2610:A,19036:VC,19035:VC		
D	Boompadu	72	1	16375:U		
D	Cheese_Hoarder_Gigiroon	72	1	2618:A,16340:C,17755:C		
D	Cookieduster_Lipiroon	72	1	19233:U		
D	Ob	72	1	2628:A,15999:C,2413:U,2414:U,3310:R,3312:R,3313:R,3314:R,2325:VR,2324:R,2327:VR,2328:VR,2322:VR,2326:VR,2329:VR,2323:VR		
D	Oupire	72	1	2810:A,2825:VC,2825:C,2825:U,646:VC,739:C,739:U,739:U,2810:R,19280:U		
D	Qiqirn_Goldsmith	72	0	2503:VC,17296:VR,2153:VR,1196:VR,947:SR,1155:SR,5595:UR,1888:UR		
D	Qiqirn_Poulterer	72	0	2503:VC,17296:VR,2153:VR,1196:VR,947:SR,1155:SR,5595:UR,1888:UR		
D	Wulgaru	72	1	2633:A,16174:C,16152:C		
D	Archaic_Chariot	73	1	2375:C,2488:U		
D	Archaic_Gear	73	1	2375:C,2488:U		
D	Archaic_Gears	73	1	2375:C,2488:U		
D	Archaic_Rampart	73	1	2375:C,2488:U		
D	Battleclad_Chariot	73	1	5736:U		
D	Bull_Bugard	73	0	5365:A,5373:A,5374:A,5375:A		
D	Draco_Lizard	73	0	5367:VC,5368:A,5368:A,5370:0		
D	First_Rampart	73	0	2375:U		
D	Fourth_Rampart	73	0	2375:U,2488:U		
D	Jakko	73	0	14551:A		
D	Mamool_Ja_Bounder	73	0	5366:A,5367:VC,5380:A,5380:A,5380:A,5383:VC,5384:VC,5381:A,5381:A,5381:A,5377:A,5377:A,5379:A,5379:A		
D	Mamool_Ja_Mimicker	73	0	5380:A,5382:A,5377:A,5381:A		
D	Mamool_Ja_Savant	73	0	5370:0,5376:A,5383:A,5378:A,5379:A		
D	Mamool_Ja_Sophist	73	0	5380:A,5382:A,5377:A,5381:A,5376:A,5383:A,5378:A,5379:A		
D	Mamool_Ja_Spearman	73	0	5369:A,5367:VC,5376:A,5376:A,5376:A,5383:VC,5384:VC,5379:A,5379:A,5379:A,5380:A,5380:A,5380:A,5382:A,5382:A,5382:A,5378:A,5378:A,5378:A		
D	Mamool_Ja_Strapper	73	0	5376:A,5376:A,5376:A,5383:VC,5384:VC,5378:A,5378:A,5378:A,5381:A,5381:A,5381:A,5382:A,5382:A,5382:A		
D	Mamool_Ja_Zenist	73	0	5366:VC,5370:VC,5377:A,5377:A,5377:A,5383:VC,5384:VC,5379:A,5379:A,5379:A,5380:A,5380:A,5380:A,5376:A,5376:A,5376:A,5381:A,5381:A,5382:A,5382:A		
D	Poroggo_Gent	73	0	5365:A,5365:A,5371:VC,5384:VC,5367:VC,5372:VC,5366:VC,5370:VC,5375:A,5375:A,5374:A,5374:A,5373:A,5373:A		
D	Poroggo_Madame	73	0	15638:A,15720:A,16089:A,5735:A,14561:U,14972:U,15632:U,15714:U,15730:U,16099:U		
D	Puk_WW	73	0	5365:A,5373:A,5374:A,5375:A		
D	Second_Rampart	73	0	2375:U		
D	Third_Rampart	73	0	2375:U		
D	Vagrant_Lindwurm	73	0	5374:A,5375:A,5365:A,5373:A		
D	Wyvern	73	0	5366:A,5366:A,5367:VC,5369:A,5369:A		
D	Ziz	73	0	5374:A,5375:A		
D	Archaic_Chariot	74	1	5367:A,5369:A,5372:A,5735:A,5367:50,5369:50,5372:50,14976:12,15636:12,15718:U		
D	Archaic_Gear	74	1	5373:80,5369:68,2488:U,15642:8,2376:6,14966:6,15724:6,15626:2,16093:2		
D	Archaic_Gears	74	1	2376:U,2488:U,5367:U,5371:U,14966:U,15626:U,15642:U,15724:U,16093:U		
D	Archaic_Rampart	74	1	2376:U,2488:U,5368:U,5383:U,5384:U		
D	Armored_Chariot	74	1	5736:U		
D	Demonic_Rose	74	0	5367:U,5369:U		
D	Deviate_Bhoot	74	1	5374:U,5375:U,5378:U,5378:U,5735:U		
D	Devil_Manta	74	0	5369:U,5370:U		
D	Gespenst	74	0	5372:U,5378:U,5380:U,5372:R		
D	Goobbue_Wanderer	74	1	5376:U,5377:U		
D	Korrigan	74	0	5378:U,5379:U		
D	Lamia_Dancer	74	0	5375:U,5384:U		
D	Lamia_Dartist	74	0	5365:U,5371:U,5374:U		
D	Lamia_Fatedealer	74	0	5371:U,5374:U		
D	Lamia_Graverobber	74	0	5375:U,5384:U		
D	Merrow_Chantress	74	0	5371:U,5375:U		
D	Merrow_Icedancer	74	0	5371:U,5374:U		
D	Merrow_Kabukidancer	74	0	5374:U,5384:U		
D	Merrow_Shadowdancer	74	0	5375:U,5384:U		
D	Migrant_Russula	74	1	5366:U,5381:U,5384:U		
D	Mourioche	74	0	5382:U		
D	Nipper	74	0	5377:U,5378:U		
D	Orobon_AR	74	0	5367:U,5368:U		
D	Princess_Pudding	74	1	14555:A,5374:U,5375:U,5384:U		
D	Psycheflayer	74	0	16103:14,5374:U,5375:U,5735:U		
D	Qiqirn_Astrologer	74	0	5380:A,5369:A,5375:97,5380:70,5369:58,5735:51,5375:48,5380:46,5369:38,14549:7		
D	Qiqirn_Treasure_Hunter	74	0	5377:A,5379:A,5377:69,5365:57,5379:51,5377:46,5365:28,5735:28,14565:4		
D	Qutrub_drk	74	0	5365:20,5366:19		
D	Reserve_Draugar_AR_blm	74	0	5370:U,5376:U,5378:U,5379:U,5380:U,5383:U		
D	Reserve_Draugar_AR_drg	74	0	5370:U,5376:U,5378:U,5379:U,5380:U,5383:U		
D	Reserve_Draugar_AR_drk	74	0	5370:U,5376:U,5378:U,5379:U,5380:U,5383:U		
D	Reserve_Draugar_AR_thf	74	0	5370:U,5376:U,5378:U,5379:U,5380:U,5383:U		
D	Sabotender_Maestro	74	0	5379:U,5382:U		
D	Seasonal_Treant	74	0	5376:U,5377:U		
D	Staggering_Sapling	74	0	5377:U,5381:U		
D	Archaic_Chariot	75	1	2377:UR,2488:C,2488:SR		
D	Archaic_Gear	75	1	2488:U,2488:SR,5374:R,5375:R,2377:UR		
D	Archaic_Gears	75	1	2488:U,2488:SR,5374:R,5375:R		
D	Demented_Jalaawa	75	0	14559:A		
D	Empathic_Flan	75	1	5374:U,5374:U,5375:U,5375:U		
D	Gate_Widow	75	0	5735:A,5735:SR,14980:U,15640:R		
D	Long-Bowed_Chariot	75	1	5736:C		
D	Peryton	75	0	5735:A,5735:SR,14553:R,15640:R		
D	Reactionary_Rampart	75	0	2377:U,2488:U,2488:R,2488:3		
D	Skirmish_Pephredo	75	1	5735:A,5735:SR,15722:R,16091:R		
D	Sulfur_Scorpion	75	0	5374:U,5374:U,5375:U,5375:U		
D	Wandering_Wamoura	75	0	5374:U,5374:U,5375:U,5375:U		
D	Zebra_Zachary	75	1	5735:A,5735:SR,14964:R,16091:R		
D	Archaic_Gear	76	1	2488:U		
D	Archaic_Gears	76	1	2488:U		
D	Archaic_Rampart	76	1	2488:U		
D	Citadel_Chelonian	76	1	5735:A,16101:A,14557:3		
D	Dekka	76	0	15716:A,5735:6,15726:R		
D	Don_Poroggo	76	0	14547:A,14563:A		
D	Gyroscopic_Gear	76	1	14974:A,5735:U,14968:7		
D	Gyroscopic_Gears	76	1	5735:A,16085:A,2488:74,15628:3		
D	Hammerblow_Majanun	76	1	5735:A,16095:8		
D	Long-Armed_Chariot	76	1	5736:C		
D	Powderkeg_Yanadahn	76	1	5735:A,15634:A,15644:4		
D	Aiatar	77	1	1122:R,1124:VR		
D	Ameretat_NI	77	0	2361:C,1446:VR		
D	Amikiri	77	1	897:C,896:U		
D	Aquarius	77	1	4400:U,881:VR		
D	Argus	77	1	914:C,939:U		
D	Asphyxiated_Amsel	77	1	825:C,940:R,529:VR		
D	Bat_Eye	77	0	557:R		
D	Bhoot_NI	77	0	940:U,2274:C		
D	Black_Pudding	77	0	2175:C		
D	Bloodpool_Vorax	77	1	924:U		
D	Bloodsucker_NI	77	0	924:U		
D	Bloodtear_Baldurf	77	1	859:A,895:VC,859:VC,895:VC,859:VC,859:VC,859:C,859:C		
D	Bomb_King	77	1	928:C,17316:R		
D	Bonnacon	77	1	5703:C,5152:U,1628:R		
D	Bouncing_Ball_NI	77	0	924:U		
D	Buburimboo	77	1	868:U,4484:U		
D	Bull_Bugard	77	0	1640:C,1622:VR,1680:R		
D	Burned_Bergmann	77	1	825:C,940:R,529:VR		
D	Cactuar_Cantautor	77	1	4509:VC,916:U,1236:R		
D	Capricious_Cassie	77	1	920:C,920:C		
D	Cargo_Crab_Colin	77	1	4400:U,881:VR		
D	Carmine_Eruca_NI	77	0	839:U,816:R,4357:C		
D	Carnero	77	1	4372:C,505:U,882:VR		
D	Crushed_Krause	77	1	825:C,940:R,529:VR		
D	Daggerclaw_Dracos	77	1	853:R		
D	Death_Cap	77	0	4374:VC		
D	Deinonychus	77	0	853:U		
D	Draugar	77	0	880:C		
D	Drooling_Daisy	77	1	920:C,920:C		
D	Dune_Widow	77	1	838:U		
D	Eastern_Shadow	77	1	940:C		
D	Ebony_Pudding	77	0	2175:C		
D	Ellyllon	77	1	4374:C,4449:R,4386:SR		
D	Energetic_Eruca	77	1	839:U,816:R,4357:C		
D	Falcatus_Aranei	77	1	838:U		
D	Friar_Rush	77	1	928:C,17316:R		
D	Friars_Lantern	77	0	928:C,17316:U		
D	Frostmane	77	1	1116:U		
D	Fungus_Beetle	77	1	846:C,889:U,894:R		
D	Gargantua	77	1	644:C,955:VR		
D	Garm	77	0	858:U,940:R		
D	Gem_Heister_Roorooroon	77	0	2503:VC		
D	Golden_Bat	77	1	922:C		
D	Greatclaw	77	0	936:C,4400:R,881:VR		
D	Gyre-Carlin_NI	77	1	1626:VR		
D	Helldiver	77	1	2503:VC,847:C,4570:R		
D	Hellion	77	1	940:C,849:U		
D	Heraldic_Imp	77	0	2163:C,2157:R		
D	Imp	77	0	2163:C,2157:R		
D	Intulo	77	1	4362:U,1623:R		
D	Jaded_Jody	77	1	2361:C,1446:VR		
D	Jaggedy-Eared_Jack	77	1	856:C,4358:U		
D	Jolly_Green	77	1	1237:R		
D	Keeper_of_Halidom	77	1	1237:R		
D	Kulshedra	77	0	888:A,4484:R		
D	Leaping_Lizzy	77	1	926:C,852:U		
D	Leech_King	77	1	924:U		
D	Leshy	77	0	923:C,4448:R,918:U		
D	Lesser_Colibri	77	0	2150:C,2171:R		
D	Locus_Wivre	77	0	2426:R,2428:VR,2427:C		
D	Magic_Flagon_NI	77	0	954:C,914:U		
D	Maighdean_Uaine	77	1	953:C,574:R		
D	Manticore	77	0	1163:VC,1116:U,1123:R		
D	Marid	77	0	2151:C,2166:R		
D	Marsh_Murre	77	0	2503:VC,847:C,4570:R		
D	Mischievous_Micholas	77	1	4432:U,4468:C,4412:U		
D	Mousse_NI	77	0	637:C		
D	Nightmare_Vase	77	1	954:C,914:U		
D	Northern_Shadow	77	1	940:C		
D	Nunyenunc	77	1	2503:VC,847:C,4570:R		
D	Odqan	77	1	17305:R,1630:VR		
D	Old_Two-Wings	77	1	922:C		
D	Orctrap	77	1	1617:U		
D	Panzer_Percival	77	1	846:C,889:U,894:R		
D	Peallaidh_NI	77	1	18139:A,928:VC,17316:U		
D	Peg_Powler	77	1	4484:C,792:VR		
D	Pelican	77	1	4435:C,842:U,854:VR		
D	Peryton	77	0	842:U,843:VR		
D	Poroggo_Gent	77	0	2334:C		
D	Psycheflayer	77	0	2335:C,2336:U,1724:R		
D	Puk_WW	77	0	2148:C,5569:R,2229:VR		
D	Puktrap_NI	77	0	1617:R		
D	Pulverized_Pfeffer	77	1	825:C,940:R,529:VR		
D	Qiqirn_Archaeologist	77	0	2503:VC		
D	Qiqirn_Treasure_Hunter	77	0	2503:VC		
D	Quick_Draw_Sasaroon	77	0	2503:VC		
D	Roc	77	1	842:U,843:VR		
D	Sabotender_Bailarin	77	1	4509:VC,916:U,1236:R		
D	Sabotender_Mariachi	77	1	4509:VC,916:U,1236:R		
D	Sand_Lizard	77	0	926:C,852:U		
D	Serket	77	1	897:C,896:U		
D	Serpopard_Ishtar	77	1	4359:C,857:R,893:R,938:VR		
D	Sewer_Syrup	77	1	637:C,637:C		
D	Shadow_Eye	77	1	557:R		
D	Sharp-Eared_Ropipi	77	1	856:C,4358:U		
D	Simurgh	77	1	842:U,843:VR		
D	Smothered_Schmidt	77	1	825:C,940:R,529:VR		
D	Southern_Shadow	77	1	940:C		
D	Spinner_NI	77	0	838:U		
D	Spiny_Spipi	77	1	816:U		
D	Stealth_Bomber_Gagaroon	77	0	2503:VC		
D	Steelfleece_Baldarich	77	1	859:A,895:VC,859:VC,895:VC,859:VC,859:VC,859:C,859:C		
D	Stinging_Sophie	77	1	912:C,4370:U,846:R,925:R		
D	Stray_Mary	77	1	4372:C,505:U,882:VR		
D	Stygian_Pugil	77	0	868:R,4484:VR		
D	Swamfisk	77	1	868:U,4484:U		
D	Sweeping_Cluster	77	0	17305:R,1630:VR		
D	Tainted_Flesh_NI	77	0	940:C,849:U		
D	Taisaijin	77	1	939:R,914:C		
D	Thousand_Eyes_NI	77	0	939:R,914:C		
D	Tom_Tit_Tat	77	1	4368:C,834:U		
D	Tottering_Toby	77	1	953:C,574:R		
D	Tumbling_Truffle	77	1	18139:A,928:VC,17316:U		
D	Tyrannic_Tunnok	77	1	897:C,896:U		
D	Ungur	77	1	1122:R,1124:VR		
D	Unut	77	1	856:C,4358:U		
D	Valkurm_Emperor	77	1	846:C		
D	Vouivre	77	1	1122:R,1124:VR		
D	Wajaom_Tiger	77	0	884:C,861:U		
D	Wamoura	77	0	2337:U,2338:R		
D	Wamouracampa	77	0	2173:R		
D	Western_Shadow	77	1	940:C		
D	Wild_Karakul	77	0	878:C,5571:U		
D	Wounded_Wurfel	77	1	825:C,940:R,529:VR		
D	Wyvern	77	0	1122:R,1124:VR		
D	Ziz	77	0	842:U,5581:C		
D	Zizzy_Zillah	77	1	842:U,5581:C		
D	Angantyr	78	1	5415:R		
D	Audhumbla	78	1	5415:R		
D	Barri	78	1	5415:R		
D	Battlemite	78	1	5415:R		
D	Berserkr_blm	78	1	5415:R		
D	Berserkr_drk	78	1	5415:R		
D	Berserkr_war	78	1	5415:R		
D	Brami	78	1	5415:R		
D	Bugard-X	78	1	5415:R		
D	Bui	78	1	5415:R		
D	Chigoe_einherjar	78	1	5415:R		
D	Corrupt_Einherjar	78	1	5415:R		
D	Craven_Einherjar	78	1	5415:R		
D	Craven_Einherjar_bhoot	78	1	5415:R		
D	Dark_Elemental_einherjar	78	1	5415:R		
D	Djigga	78	1	5415:R		
D	Einherjar_Brei	78	1	5415:R		
D	Einherjar_Eater	78	1	5415:R		
D	Experimental_Poroggo	78	1	5415:R		
D	Flames_of_Muspelheim	78	1	5415:R		
D	Gardsvor	78	1	5415:R		
D	Hadding_the_Elder	78	1	5415:R		
D	Hadding_the_Younger	78	1	5415:R		
D	Hafgygr	78	1	5415:R		
D	Hazhalm_Bat	78	1	5415:R		
D	Hazhalm_Bats	78	1	5415:R		
D	Hazhalm_Leech	78	1	5415:R		
D	Hervarth	78	1	5415:R		
D	Hjorvarth	78	1	5415:R		
D	Hrani	78	1	5415:R		
D	Hyndla	78	1	5415:R		
D	Idun	78	1	5415:R		
D	Infected_Wamoura	78	1	5415:R		
D	Liquified_Einherjar	78	1	5415:R		
D	Logi	78	1	5415:R		
D	Logi_grow	78	1	5415:R		
D	Manticore-X	78	1	5415:R		
D	Margygr	78	1	5415:R		
D	Marid-X	78	1	5415:R		
D	Nickur	78	1	5415:R		
D	Odins_Fool	78	1	5415:R		
D	Odins_Jester	78	1	5415:R		
D	Ormr	78	1	5415:R		
D	Reifnir	78	1	5415:R		
D	Rotting_Huskarl_blm	78	1	5415:R		
D	Rotting_Huskarl_drk	78	1	5415:R		
D	Rotting_Huskarl_thf	78	1	5415:R		
D	Rotting_Huskarl_war	78	1	5415:R		
D	Sjokrakjen	78	1	5415:R		
D	Soulflayer_einherjar	78	1	5415:R		
D	Tind	78	1	5415:R		
D	Tyrfing	78	1	5415:R		
D	Utgarth_Bat	78	1	5415:R		
D	Utgarth_Bats	78	1	5415:R		
D	Utgarth_Leech	78	1	5415:R		
D	Vampyr_Dog	78	1	5415:R		
D	Vanquished_Einherjar_blm	78	1	5415:R		
D	Vanquished_Einherjar_drk	78	1	5415:R		
D	Vanquished_Einherjar_thf	78	1	5415:R		
D	Waldgeist	78	1	5415:R		
D	Winebibber	78	1	5415:R		
D	Wivre-X	78	1	5415:R		
D	Aynu-Kaysey	79	1	19123:U		
D	Caedarva_Leech	79	0	924:U,930:R,1125:VR		
D	Caedarva_Marshscum	79	0	637:C		
D	Caedarva_Pondscum	79	0	637:C		
D	Chigoe	79	0	2229:C,2365:VR		
D	Chigoe_Caedarva	79	0	2229:C,2365:VR		
D	Chigoe_Small	79	0	2229:C,2365:VR		
D	Dark_Elemental	79	0	4111:A,4111:C,4111:C		
D	Draugar_Servant_blm	79	0	880:C,2219:U		
D	Draugar_Servant_drg	79	0	880:C,2219:U		
D	Draugar_Servant_drk	79	0	880:C,2219:U		
D	Draugar_Servant_thf	79	0	880:C,2219:U		
D	Ephramadian_Shade_cor	79	0	2861:C		
D	Ephramadian_Shade_mnk	79	0	2861:C		
D	Ephramadian_Shade_rdm	79	0	2861:C		
D	Ephramadian_Shade_rng	79	0	2861:C		
D	Experimental_Lamia	79	1	2631:A,19032:VC,19036:VC		
D	Guard_Bhoot	79	0	940:U,2274:C		
D	Guard_Skeleton_blm	79	0	880:C,940:U		
D	Guard_Skeleton_war	79	0	880:C,940:U		
D	Heraldic_Imp_CM	79	0	2163:VC,2157:R		
D	Jnun_CM	79	0	940:C,849:U		
D	Khimaira	79	1	2371:A,2372:A,2373:A,2372:A,18847:U,17738:R		
D	Lamia_Chaukidar	79	0	1869:C,2229:U,2167:VR		
D	Lamia_Fatedealer	79	0	2332:U,2229:R,2167:VR		
D	Lamia_Idolater_blm	79	0	2159:C,2165:VR		
D	Lamia_Idolater_drk	79	0	2159:C,2165:VR		
D	Lamia_Necromancer_CM	79	0	1869:C,2229:U,2167:VR		
D	Lamia_Toxophilite_CM	79	0	1869:C,18688:C,2167:VR		
D	Llamhigyn_Y_Dwr	79	0	940:C,849:U		
D	Mahjlaef_the_Paintorn	79	1	2630:A,19031:VC,19035:VC		
D	Marsh_Murre	79	0	2503:VC,847:C,4570:R		
D	Mature_Treant	79	0	923:VC,918:C,4448:U		
D	Mosshorn	79	0	895:A,859:VC,895:VC,531:A,859:VC,859:VC,859:VC,859:C,859:C		
D	Oil_Slick_CM	79	0	637:C		
D	Orderly_Imp	79	0	2163:C,2157:R		
D	Peallaidh	79	1	14946:VC		
D	Puktrap	79	0	1617:R		
D	Qiqirn_Mireguide	79	0	2503:VC,2153:VR		
D	Qiqirn_Rock_Hound	79	0	2503:VC,2153:VR		
D	Ravin_Raven	79	1	690:R		
D	Reserve_Draugar_CM_blm	79	0	2219:U,880:C,940:U		
D	Reserve_Draugar_CM_thf	79	0	2219:U,880:C,940:U		
D	Slough_Skua	79	0	2503:VC,847:C,4570:R		
D	Soulflayer	79	0	2335:C,2336:U,1724:R		
D	Spongilla_Fly	79	0	846:U		
D	Thunder_Elemental	79	0	4108:A,4108:C,4108:C		
D	Tyger	79	1	2373:A,2371:A,2372:A,2629:A		
D	Vauxia_Fly	79	0	846:U		
D	Verdelet	79	1	2635:A,16239:C,16175:C		
D	Water_Elemental	79	0	4109:A,4109:C,4109:C		
D	Wild_Karakul	79	0	878:C,5571:U		
D	Zikko	79	1	15896:U,18390:C		
D	Battrap_past	81	0	1617:U		
D	Capricornus	81	1	15954:U		
D	Carrion_Worm	81	0	768:C,640:U,642:R,736:VR		
D	Colibri_past	81	0	2150:C,2171:U		
D	Dark_Ixion	81	1	19107:VC,16242:VC,11289:VC,2654:A,2655:A		
D	Ding_Bats_ERS	81	0	922:C		
D	Djinn	81	0	2549:C,18729:U		
D	Enchanted_Bones_blm	81	0	880:C		
D	Enchanted_Bones_war	81	0	880:C		
D	Fighting_Pugil	81	0	868:U		
D	Forest_Hare	81	0	4358:C,856:U		
D	Giant_Spider	81	0	838:VR		
D	Goblin_Draftee	81	0	511:R,510:VR,650:VR,744:VR,745:SR,746:SR		
D	Goblin_Franctireur	81	0	508:R,507:VR,2525:VR,4878:VR,4876:VR,4877:VR		
D	Goblin_Patrolman	81	0	511:R,510:VR,828:SR		
D	Goblin_Skirmisher	81	0	2543:R,2542:R		
D	Goblintrap	81	1	16036:R		
D	Krabkatoa	81	1	2884:VC,2884:VC,11632:U,11502:U,2879:C		
D	Ladybug	81	0	2506:C		
D	Melusine	81	1	2808:U,2809:U		
D	Mouse_Bat_past	81	0	922:C		
D	Mud_Pugil	81	0	868:U		
D	Myradrosh	81	1	11342:U		
D	Orcish_Fodder_past	81	0	2557:U,2510:R		
D	Orcish_Mesmerizer_past	81	0	2557:U		
D	Orcish_Neckchopper_past	81	0	2510:R,4886:VR		
D	Orcish_Stonechucker_past	81	0	2557:U		
D	Pixie	81	0	19210:U		
D	Pug_Pugil_fished	81	0	868:U		
D	Pugil	81	0	868:U,4484:R		
D	River_Crab	81	0	936:C,4400:VR		
D	Scarab_Beetle	81	0	846:U,894:R		
D	Skogs_Fru	81	1	15817:C,2506:VC		
D	Snipper_fished	81	0	936:C,4400:R,881:VR		
D	Walking_Tree_past	81	0	923:C,918:U,4448:R		
D	Wild_Sheep	81	0	4372:C,882:R,505:U		
D	Yacumama	81	1	11586:U		
D	Yilbegan	81	1	19248:U,11629:R,11633:R,14162:U,2878:C		
D	Biddybug	82	0	2506:VC		
D	Boll_Weevil	82	1	15852:R		
D	Brutal_Sheep	82	0	4372:C,882:R,505:U		
D	Brutal_Sheep_Small	82	0	4372:C,882:R,505:U		
D	Capricornus	82	1	15954:U		
D	Dark_Ixion	82	1	19107:VC,16242:VC,11289:VC,2654:A,2655:A		
D	Decrepit_Gnole	82	0	2521:R		
D	Drumskull_Zogdregg	82	1	2822:U,2820:U		
D	Forest_Leech	82	0	924:U,930:VR		
D	Forest_Leech_Small	82	0	924:U,930:VR		
D	Ghoul_war	82	0	880:C,4876:VR,4877:VR,4878:VR		
D	Ghoul_war_Small	82	0	880:C,4876:VR,4877:VR,4878:VR		
D	Gnoletrap	82	0	1617:U		
D	Goblin_Bombardier	82	0	511:R,510:VR		
D	Goblin_Field_Doctor	82	0	2525:U,511:R,510:VR		
D	Goblin_Paratrooper	82	0	508:R,507:VR,748:VR		
D	Goblin_Picket	82	0	2542:U,2543:U		
D	Hawkertrap_JFS	82	0	1617:U		
D	Ignis_Djinn	82	0	2549:VC,18729:C		
D	Jugner_Funguar	82	0	4374:C		
D	Jugner_Funguar_Small	82	0	4374:C		
D	Krabkatoa	82	1	2884:VC,2884:VC,11632:U,11502:U,2879:C		
D	Land_Pugil	82	0	868:U,1888:C		
D	Land_Pugil_Small	82	0	868:U,1888:C		
D	Lobison	82	0	2521:U		
D	Lobison_Large	82	0	2521:U		
D	Orcish_Dragonbrander	82	0	2525:U		
D	Orcish_Dragonbrander_Small	82	0	2525:U		
D	Orcish_Protector_past	82	0	2510:U		
D	Orcish_Protector_past_Small	82	0	2510:U		
D	Orcish_Veteran_past	82	0	2510:U		
D	Orcish_Veteran_past_Small	82	0	2510:U		
D	Screamer	82	0	847:C,4570:U		
D	Screamer_Small	82	0	847:C,4570:U		
D	Skeleton_Esquire	82	0	880:C		
D	Snipper	82	0	4400:C,881:U		
D	Snipper_Small	82	0	4400:C,881:U		
D	Sprite	82	0	19210:U		
D	Sprite_Small	82	0	19210:U		
D	Stag_Beetle_past	82	0	846:C,894:R		
D	Stag_Crab	82	0	936:C,4400:R,881:VR		
D	Thread_Leech_fished	82	0	924:U,930:VR		
D	Thunder_Elemental	82	0	4108:A,4108:C,4108:C		
D	Thunder_Elemental_Small	82	0	4108:A,4108:C,4108:C		
D	Voirloup	82	1	18771:U		
D	Vulkodlac	82	1	2521:VC,15915:C		
D	Walking_Tree_past	82	0	923:C,918:U,4448:R		
D	Wandering_Sapling_past	82	0	2728:C,953:U,572:R		
D	War_Smilodon	82	0	2518:U,5668:R		
D	War_Smilodon_Small	82	0	2518:U,5668:R		
D	Water_Elemental	82	0	4109:A,4109:C,4109:C		
D	Yacumama	82	1	11586:U		
D	Yilbegan	82	1	19248:U,11629:R,11633:R,14162:U,2878:C		
D	Abyssal_Pugil	83	0	868:U		
D	Air_Elemental	83	0	4106:A,4106:C,4106:C		
D	Big_Bang	83	1	2814:U		
D	Bloodsucker_fished_Vunkerl_S	83	0	924:U,930:R,1125:VR		
D	Bugard	83	0	1640:C,1622:VR		
D	Carrion_Marabou	83	0	847:C,4570:U		
D	Chigoe_past	83	0	2229:C,2365:VR		
D	Chigoe_past_Small	83	0	2229:C,2365:VR		
D	Demonic_Rose_past	83	0	920:VC		
D	Dire_Bat_Vunkerl Inlet_S	83	0	922:VC,891:U,924:R,930:VR		
D	Doom_Mage	83	0	880:C,940:U		
D	Doom_Soldier	83	0	880:C		
D	Dragonfly_VIS_RFS	83	0	846:R		
D	Fierce_Smilodon	83	0	2518:U,5668:R		
D	Gigas_Deckhand	83	0	2652:U,2653:R		
D	Gigas_Helmsman	83	0	2652:U,2653:R		
D	Gigas_Jack	83	0	2652:U,2653:R		
D	Gigas_Marine	83	0	2652:U,2653:R		
D	Gnole	83	0	2521:VR		
D	Goblin_Flagman	83	0	511:R,510:VR		
D	Goblin_Grenadier	83	0	2525:R,508:R,507:VR		
D	Goblin_Guerrilla	83	0	511:R,510:VR,17865:VR		
D	Goblin_Toxophilite	83	0	2542:R,2543:R		
D	Goliath_Beetle	83	0	894:R,846:C		
D	Haunt	83	0	825:C,940:R,529:VR		
D	Ignis_Djinn	83	0	2549:VC,18729:C		
D	Judgmental_Julika	83	1	19124:U		
D	Orcish_Footsoldier_past	83	0	2510:R		
D	Orcish_Gladiator_past	83	0	2525:R		
D	Orcish_Hexspinner_past	83	0	2525:R		
D	Orcish_Zerker_past	83	0	2510:U		
D	Pallas	83	1	16173:C,14021:VR		
D	Robber_Crab_past	83	0	4400:C,881:U		
D	Royal_Leech_past	83	0	924:U,930:VR		
D	Sprite	83	0	19210:U		
D	Stygian_Pugil_past	83	0	868:U,1888:C		
D	Submarine_Nipper	83	0	936:C,4400:R,881:VR		
D	Thalassic_Pugil	83	0	868:U		
D	Thunder_Elemental	83	0	4108:A,4108:C,4108:C		
D	Treant	83	0	918:U,923:C,4448:R		
D	Wandering_Sapling_past	83	0	953:C,572:R,573:U		
D	Warabouc	83	1	2812:U,2820:U		
D	Ba_past	84	0	847:C,4570:U		
D	Burlibix_Brawnback	84	1	15854:U		
D	Chaneque	84	1	18767:U		
D	Clipper_past	84	0	4400:C,881:U		
D	Cutter_fished_Batallia_S	84	0	936:C,4400:R,881:VR		
D	Dark_Ixion	84	1	19107:VC,16242:VC,11289:VC,2654:A,2655:A		
D	Djinn	84	0	2549:C,18729:U		
D	Earth_Elemental	84	0	4107:A,4107:C,4107:C		
D	Earth_Elemental_Small	84	0	4107:A,4107:C,4107:C		
D	Evil_Spirit	84	0	825:C		
D	Forester_Beetle	84	0	894:C,889:U		
D	Gnole	84	0	2521:VR		
D	Goblin_Blastmaster	84	0	511:R,510:VR		
D	Goblin_Corpsman	84	0	511:R,510:VR		
D	Goblin_Freesword	84	0	508:R,507:VR		
D	Goblin_Pioneer	84	0	2542:R,2543:R		
D	Greater_Pugil_fished_Batallia_S	84	0	868:U		
D	Habergoass	84	1	11405:U		
D	Ice_Elemental	84	0	4105:A,4105:C,4105:C		
D	Ice_Elemental_Small	84	0	4105:A,4105:C,4105:C		
D	Kraken_fished	84	0	888:C,4484:R,770:VR		
D	La_Velue	84	1	18445:C		
D	Land_Pugil_fished_Batallia_S	84	0	868:U		
D	Lycopodium	84	0	2507:R		
D	Orcish_Brawler_past	84	0	2557:U,2525:R		
D	Orcish_Chasseur	84	0	2557:U		
D	Orcish_Impaler	84	0	2557:U		
D	Orcish_Trooper_past	84	0	2557:U,2510:R		
D	Pixie	84	0	19210:U		
D	Sadfly	84	0	846:R		
D	Skuld	84	1	11544:U		
D	Smilodon	84	0	2518:U,5668:R		
D	Snipper_fished_Batallia_S	84	0	936:C,4400:R,881:VR		
D	Stalking_Sapling_past	84	0	953:C,572:R,573:U		
D	Tsetse_Fly	84	0	846:U		
D	Urd	84	1	16055:U		
D	Verthandi	84	1	2881:VC,2881:VC,11634:U,19244:U,2875:C		
D	Wight_blm	84	0	880:C,940:R		
D	Wight_war_past	84	0	880:C,940:R		
D	Yilbegan	84	1	19248:U,11629:R,11633:R,14162:U,2878:C		
D	Agrios	85	1	2683:A,18500:U,19219:U		
D	All-Seeing_Onyx_Eye	85	1	2681:A,18449:U,11473:U		
D	Ashmaker_Gotblut_past	85	1	15760:C		
D	Cogtooth_Skagnogg	85	1	2682:A,11390:U,19218:U		
D	Coinbiter_Cjaknokk	85	1	2678:A,16277:U,17757:U		
D	Draketrader_Zlodgodd	85	1	2679:A,19039:U,18128:U		
D	Falsespinner_Bhudbrodd	85	1	2684:A,17963:U,18761:U		
D	Feeblescheme_Bhogbigg	85	1	2680:A,16246:U,18597:U		
D	Fighting_Smilodon	85	0	2518:U,5668:R		
D	Gloop_fished	85	0	637:C		
D	Greater_Pugil_fished	85	0	868:U		
D	Hawkeyed_Dnatbat	85	1	19208:U		
D	La_Vaule_Pugil	85	0	868:U		
D	Lobison	85	0	2521:U		
D	Mariehene	85	0	2506:VC		
D	Morbol	85	0	920:VC		
D	Oil_Spill_fished	85	0	637:C		
D	Orcish_Cupholder	85	0	2565:R,2511:VR		
D	Orcish_Dragonbrander	85	0	2525:U		
D	Orcish_Dreadnought_past	85	0	2510:U,2511:VR		
D	Orcish_Farkiller_past	85	0	2511:VR		
D	Orcish_Imperial_Guard	85	0	2510:U,2511:VR		
D	Orcish_Prophetess	85	0	2565:R		
D	Orcish_Protector_past	85	0	2510:U		
D	Orcish_Strategist	85	0	2525:U,2511:VR		
D	Orcish_Veteran_past	85	0	2510:U		
D	Orcish_Warlord_past	85	0	2525:U		
D	Rugaroo	85	1	2685:A,15033:U,18951:U		
D	Seneschal_Imp	85	0	2163:C,2157:R		
D	Shatterskull_Mippdapp_LaVaule_S	85	1	16320:C		
D	Thunder_Elemental	85	0	4108:A,4108:C,4108:C		
D	War_Lizard	85	0	926:C,4362:R,852:R,4362:R,852:R,4362:R		
D	Water_Elemental	85	0	4109:A,4109:C,4109:C		
D	Wolf_Bat_La_Vaule_S	85	0	922:C,891:U,924:VR		
D	Wood_Bats_La_Vaule_S	85	0	922:C,891:U,924:VR		
D	King_Arthro	86	1	16178:VC,11286:VC,836:R,12924:R,15899:R		
D	Lambton_Worm	86	0	11285:VC,16275:VC,16344:VC,17751:VC,909:C,901:C,836:C		
D	Boodlix	87	0	16375:U		
D	Amber_Quadav	88	0	2556:U		
D	Amethyst_Quadav	88	0	2556:U,596:U,4745:VR,4733:VR,4666:VR,4680:VR		
D	Ankabut	88	1	19277:U		
D	Black_Wolf	88	0	858:U,940:R		
D	Blobdingnag	88	1	2882:VC,2882:VC,11631:U,11585:U,2876:C		
D	Copper_Quadav_past	88	0	2531:U,2527:R		
D	Coppercap	88	0	5680:VR		
D	Ding_Bats_NGS	88	0	922:C,930:VR		
D	Drachenlizard	88	0	926:C,3552:R,4362:U,852:R		
D	Enchanted_Bones_blm_NGS	88	0	880:C,940:R		
D	Enchanted_Bones_war	88	0	880:C,940:R		
D	Fighting_Pugil	88	0	868:U		
D	Fledermaus_past	88	0	922:C,924:VR		
D	Gloomanita	88	1	17959:U,5680:VR		
D	Goblin_Aidman	88	0	1638:U,1861:U,1631:VR		
D	Goblin_Chapman	88	0	1638:R,1631:VR,1861:U,4799:VR,4798:SR,4818:UR,4769:VR,4770:SR		
D	Goblin_Draftee	88	0	511:R,510:VR,650:VR,744:VR,745:SR,746:SR		
D	Goblin_Franctireur	88	0	508:R,507:VR,2525:VR,4878:VR,4876:VR,4877:VR		
D	Goblin_Freelance_past	88	0	508:R,507:VR		
D	Goblin_Patrolman	88	0	511:R,510:VR,828:SR		
D	Goblin_Skirmisher	88	0	2543:R,2542:R		
D	Greater_Quadav_past	88	0	2556:U,2504:R,2505:R		
D	Huge_Hornet	88	0	912:C,4370:U,846:R,925:VR		
D	Huge_Spider_past	88	0	838:R		
D	Lamprey_Lord	88	1	16054:U		
D	Land_Crab_fished	88	0	936:C,4400:R,881:VR		
D	Lesser_Wivre	88	0	2427:VR		
D	Maneating_Hornet_past	88	0	912:C,4370:U,846:R,925:VR		
D	Olgoi-Khorkhoi	88	1	18768:U		
D	Onyx_Quadav_past	88	0	4723:U,2531:U,2527:R		
D	Ornery_Sheep	88	0	4372:C,882:R,505:U		
D	Peaseblossom	88	1	2808:U,2809:U		
D	Pixie	88	0	19210:U		
D	Pug_Pugil_fished	88	0	868:U		
D	Revenant_NGS_EN_GC	88	0	825:C,940:R,529:VR		
D	River_Crab	88	0	936:C,4400:VR		
D	Rock_Eater_past	88	0	768:C,640:U,642:R,736:VR		
D	Rock_Lizard	88	0	926:C,852:R,4362:R		
D	Sand_Crab	88	0	936:C,4400:VR		
D	Shoggoth	88	1	19245:U		
D	Stone_Crab	88	0	936:C,4400:R,881:VR		
D	Stone_Eater	88	0	768:C,640:U,642:R,736:VR		
D	Tunnel_Worm	88	0	768:C,640:U,642:R,736:VR		
D	Veteran_Quadav_past	88	0	2556:U,2504:R,2505:R		
D	Vulture	88	0	847:C,4570:U		
D	Walking_Sapling	88	0	953:C,575:U,573:R		
D	Yilbegan	88	1	19248:U,11629:R,11633:R,14162:U,2878:C		
D	Young_Quadav_past	88	0	2556:U,2504:R,2505:R		
D	Air_Elemental	89	0	4106:A,4106:C,4106:C		
D	Air_Elemental_Large	89	0	4106:A,4106:C,4106:C		
D	Ajattara	89	0	1124:R,1122:U		
D	Ajattara_Large	89	0	1124:R,1122:U		
D	Amethyst_Quadav	89	0	2556:U,596:U,4745:VR,4733:VR,4666:VR,4680:VR		
D	Black_Wolf	89	0	858:U,940:R		
D	Blood_Soul_past	89	0	825:C,940:R		
D	Brass_Quadav_past	89	0	2504:R,2505:R		
D	Brasscap	89	0	5680:VR		
D	Bronze_Quadav_past	89	0	2504:R,2505:R		
D	Chigoe_past	89	0	2229:C,2365:VR		
D	Copper_Quadav_past	89	0	2531:U,2527:R		
D	Dark_Ixion	89	1	19107:VC,16242:VC,11289:VC,2654:A,2655:A		
D	Doom_Mage	89	0	880:C,940:U		
D	Doom_Soldier	89	0	880:C		
D	Feyweald_Sapling	89	0	953:C,575:U,573:R		
D	Fighting_Pugil	89	0	868:U		
D	Goblin_Blastmaster	89	0	511:R,510:VR		
D	Goblin_Corpsman	89	0	511:R,510:VR		
D	Goblin_Freesword	89	0	508:R,507:VR		
D	Goblin_Pioneer	89	0	2542:R,2543:R		
D	Grauberg_Hippogryph	89	0	1690:R,1690:R,1690:R,1619:R		
D	Greater_Quadav_past	89	0	2556:U,2504:R,2505:R		
D	Heliodor_Quadav	89	0	4866:VR,4862:VR		
D	Knotty_Treant	89	0	923:C,918:U,4448:R		
D	Kotan-kor_Kamuy	89	1	17854:U		
D	Old_Quadav_past	89	0	2556:U,2504:R,2505:R		
D	Onyx_Quadav_past	89	0	4723:U,2531:U,2527:R		
D	Peiste	89	0	2524:R,2523:VR		
D	Pixie	89	0	19210:U		
D	Pug_Pugil_fished	89	0	868:U		
D	River_Crab_fished	89	0	936:C,4400:R,881:VR		
D	Rock_Eater_past	89	0	768:C,640:U,642:R,736:VR		
D	Sapphirine_Quadav	89	0	596:U,4745:VR,4733:VR,4666:VR,4680:VR		
D	Sarcopsylla	89	1	11408:R		
D	Scitalis	89	1	16150:C,1124:R,1122:U		
D	Sidhe	89	0	19210:VR		
D	Silver_Quadav	89	0	2531:U,2525:R		
D	Thunder_Elemental	89	0	4108:A,4108:C,4108:C		
D	Vampire_Bat_Grauberg_S	89	0	922:C,891:C		
D	Vasiliceratops	89	1	18508:U		
D	Veteran_Quadav_past	89	0	2556:U,2504:R,2505:R		
D	Wandering_Sapling_past	89	0	953:U,5688:U,5688:U,573:U		
D	War_Lizard_past	89	0	926:C,852:R,4362:U		
D	Wingrats_Grauberg_S	89	0	922:VC,891:U,924:R,930:VR		
D	Wivre_past	89	0	2427:C,2426:R		
D	Young_Quadav_past	89	0	2556:U,2504:R,2505:R		
D	Ancient_Quadav_past	90	0	2977:U,2504:R,2505:R		
D	Blobdingnag	90	1	2882:VC,2882:VC,11631:U,11585:U,2876:C		
D	Bog_Bunny	90	0	856:U,4358:C		
D	Bogy	90	0	825:C,940:U,529:R		
D	Elder_Quadav_past	90	0	2505:R,2504:R		
D	Electrumcap	90	0	5680:VR		
D	Gadfly	90	0	846:R		
D	Garnet_Quadav_past	90	0	2531:U		
D	Ghoul_war	90	0	880:C,940:R		
D	Goblin_Flagman	90	0	511:R,510:VR		
D	Goblin_Grenadier	90	0	2525:R,508:R,507:VR		
D	Goblin_Guerrilla	90	0	511:R,510:VR,17865:VR		
D	Goblin_Toxophilite	90	0	2542:R,2543:R		
D	Gold_Quadav	90	0	2977:U,2531:U		
D	Goobbue	90	0	959:R,1237:VR		
D	Kinepikwa	90	1	16238:U,2523:VR,2524:C		
D	Lamprey_Lord	90	1	16054:U		
D	Lou_Carcolh	90	0	2977:U,2509:VR		
D	Malboro	90	0	920:VC		
D	Moor_Hound	90	0	858:U,940:R		
D	Mousse_DoR_PMS	90	0	637:C		
D	Mythril_Quadav_past	90	0	2505:R,2504:R		
D	Nickel_Quadav_past	90	0	2504:R,2505:R		
D	Night_Bats_PMS	90	0	922:VC,891:U,924:R,930:VR		
D	Nommo	90	1	19306:U		
D	Peiste	90	0	2524:U,2523:R		
D	Ruby_Quadav_past	90	0	2525:R,2531:U		
D	Sanguine_Bat	90	0	922:C,891:C		
D	Shoggoth	90	1	19245:U		
D	Silver_Quadav_PMS	90	0	2531:U,2525:R		
D	Snipper	90	0	4400:C,881:U		
D	Snipper_fished	90	0	4400:C,881:U		
D	Sprite	90	0	19210:U		
D	Stag_Crab	90	0	936:C,4400:R,881:VR		
D	Sugaar	90	1	11409:C		
D	Swamp_Leech	90	0	924:U		
D	Thread_Leech	90	0	924:U,930:VR		
D	Thread_Leech_fished	90	0	924:U,930:VR		
D	Thunder_Elemental	90	0	4108:A,4108:C,4108:C		
D	Vajra_Quadav	90	0	2977:U,2531:U		
D	Virulent_Peiste	90	0	2524:U,2523:R		
D	Water_Elemental	90	0	4109:A,4109:C,4109:C		
D	Yilbegan	90	1	19248:U,11629:R,11633:R,14162:U,2878:C		
D	Zircon_Quadav_past	90	0	4862:R,4866:R,2525:U		
D	Zombie_blm	90	0	880:C,940:VR		
D	Berry_Grub_past	91	0	816:U		
D	Brass_Quadav_past	91	0	2504:R,2505:R		
D	Bronze_Quadav_past	91	0	2504:R,2505:R		
D	Champion_Crawler	91	0	816:U,3550:R		
D	Chigoe_past	91	0	2229:C,2365:VR		
D	Chigoe_past_Small	91	0	2229:C,2365:VR		
D	Clipper_past	91	0	936:C,4400:R,881:VR		
D	Coppercap	91	0	5680:VR		
D	Dark_Ixion	91	1	19107:VC,16242:VC,11289:VC,2654:A,2655:A		
D	Death_Jacket_CN_RFS	91	0	912:C,4370:U,846:R,925:VR		
D	Death_Wasp_past	91	0	912:C,4370:U,846:R,925:VR		
D	Delicieuse_Delphine	91	1	11406:U		
D	Dragonfly_VIS_RFS	91	0	846:R		
D	Dyinyinga	91	1	15759:C,2509:VR		
D	Emerald_Quadav	91	0	4727:U,2531:U,2525:VR		
D	Erle	91	1	19122:U		
D	Evil_Spirit_RFS	91	0	825:C		
D	Fire_Elemental	91	0	4104:A,4104:C,4104:C		
D	Goblin_Draftee	91	0	511:R,510:VR,650:VR,744:VR,745:SR,746:SR		
D	Goblin_Franctireur	91	0	508:R,507:VR,2525:VR,4878:VR,4876:VR,4877:VR		
D	Goblin_Patrolman	91	0	511:R,510:VR,828:SR		
D	Goblin_Skirmisher	91	0	2543:R,2542:R		
D	Goobbue_Farmer	91	0	959:R,1237:VR		
D	Greater_Pugil_fished	91	0	868:U		
D	Hawker_past	91	0	846:R		
D	Heliodor_Quadav	91	0	4866:VR,4862:VR		
D	Horrid_Fluke	91	0	924:U,930:VR		
D	Lamina	91	1	15851:R		
D	Lycopodium	91	0	2507:R		
D	Midnight_Wings_RFS	91	0	922:C		
D	Moon_Bat_Rolanberry_Fields_S	91	0	922:C,924:VR		
D	Ochu	91	0	920:C,920:C		
D	Old_Quadav_past	91	0	2556:U,2504:R,2505:R		
D	Poison_Leech_past	91	0	924:U,930:VR		
D	Sapphirine_Quadav	91	0	2556:U,596:U,4745:VR,4733:VR,4666:VR,4680:VR		
D	Scabrous_Slug	91	0	2509:VR		
D	Silver_Quadav	91	0	2531:U,2525:R		
D	Skuld	91	1	11544:U		
D	Snipper_fished	91	0	936:C,4400:R,881:VR		
D	Sprite	91	0	19210:U		
D	Urd	91	1	16055:U		
D	Verthandi	91	1	2881:VC,2881:VC,11634:U,19244:U,2875:C		
D	Water_Elemental	91	0	4109:A,4109:C,4109:C		
D	Wight_blm_RFS	91	0	880:C,940:R		
D	Wight_war_past	91	0	880:C,940:R		
D	Worker_Crawler	91	0	816:U		
D	Yilbegan	91	1	19248:U,11629:R,11633:R,14162:U,2878:C		
D	Adaman_Quadav_past	92	0	2504:R,2505:R		
D	Ancient_Quadav_past	92	0	2977:U,2504:R,2505:R		
D	BaTho_Mercifulheart	92	1	18947:U,2504:R,2505:R		
D	Baetyl_Quadav_BS	92	0	2525:U,4809:VR,4780:SR,4808:VR,4779:R,4822:SR		
D	Blifnix_Oilycheeks	92	1	2691:A,19215:U,19220:U		
D	Bres	92	1	2687:A,11391:U,18760:U		
D	Chatoyant_Quadav_BS	92	0	2531:U,2564:R		
D	DaDha_Hundredmask	92	1	15014:U		
D	DiZho_Spongeshell	92	1	2688:A,19156:U,15830:U		
D	Doyen_Quadav	92	0	2504:R,2505:R		
D	EaTho_Cruelheart_past	92	1	15818:U,2504:R,2505:R		
D	Edible_Slug	92	0	2509:VR		
D	Electrumcap	92	0	5680:VR		
D	Ferroalloy_Quadav	92	0	2504:R,2505:R		
D	GaLhu_Nevermolt	92	1	2686:A,17756:U,16181:U		
D	Gold_Quadav	92	0	2977:U,2531:U		
D	Iron_Quadav_BS	92	0	2504:R,2505:R		
D	Magnes_Quadav_BS	92	0	4862:R,4866:R,2525:R		
D	Meteor_Quadav	92	0	2531:U,2564:VR		
D	MuNhi_Thimbletail	92	1	2690:A,19112:U,15924:U		
D	Observant_Zekka	92	1	2689:A,18596:U,16278:U		
D	Pitchy_Pudding	92	0	2175:C		
D	Platinum_Quadav_BS	92	0	2531:U		
D	RaDha_Scarscute	92	1	2693:A,17962:U,11474:U		
D	Seneschal_Imp_BS	92	0	2163:C,2157:R		
D	Star_Ruby_Quadav_BS	92	0	2531:U		
D	Steel_Quadav_BS	92	0	2504:R,2505:R		
D	Thunder_Elemental	92	0	4108:A,4108:C,4108:C		
D	VaGho_Bloodbasked	92	1	2692:A,19271:U,16354:U		
D	Vajra_Quadav	92	0	2977:U,2531:U		
D	Virulent_Peiste	92	0	2524:U,2523:R		
D	Water_Elemental	92	0	4109:A,4109:C,4109:C		
D	Guivre	93	1	909:A,11288:C,19212:C		
D	Lambton_Worm	93	0	11285:VC,16275:VC,16344:VC,17751:VC,909:C,901:C,836:C		
D	Belladonna	95	1	15943:U		
D	Bumblebee	95	0	846:U,4370:R		
D	Carrion_Crow	95	0	847:C,4570:R		
D	Crawler	95	0	816:U		
D	Dark_Ixion	95	1	19107:VC,16242:VC,11289:VC,2654:A,2655:A		
D	Farruca_Fly	95	1	11635:U		
D	Fighting_Pugil	95	0	868:U		
D	Goblin_Draftee	95	0	511:R,510:VR,650:VR,744:VR,745:SR,746:SR		
D	Goblin_Franctireur	95	0	508:R,507:VR,2525:VR,4878:VR,4876:VR,4877:VR		
D	Goblin_Patrolman	95	0	511:R,510:VR,828:SR		
D	Goblin_Skirmisher	95	0	2543:R,2542:R		
D	Hispid_Rarab	95	0	856:U,4358:C		
D	Jeduah	95	1	17750:C,2507:R		
D	Jyeshtha	95	1	15955:U		
D	Mad_Fox	95	0	858:U,940:R		
D	Mud_Pugil	95	0	868:U		
D	Mugger_Crab	95	0	936:C,4400:VR		
D	Orcus	95	1	2885:VC,11630:U,15948:U,2880:C		
D	Pixie	95	0	19210:U		
D	Pug_Pugil_fished	95	0	868:U		
D	Rafflesia	95	0	2513:R,2514:VR		
D	Ramponneau	95	1	15942:U		
D	River_Crab	95	0	936:C,4400:VR		
D	Savanna_Crab	95	0	936:C,4400:VR		
D	Savanna_Dhalmel	95	0	4359:C,2539:U,4359:U,893:R,857:VR,938:SR		
D	Savanna_Rarab	95	0	4358:C,542:R		
D	Tiffenotte	95	1	2808:U,2809:U		
D	Tiny_Lycopodium	95	0	2507:R		
D	Yagudo_Acolyte_past	95	0	841:U,841:U,841:U,841:U,498:U,4666:VR,4733:VR,4680:VR,4745:VR		
D	Yagudo_Condottiere	95	0	841:U,841:U,841:U,841:U,2525:R		
D	Yagudo_Initiate_past	95	0	1981:C,1982:C,2520:VR		
D	Yagudo_Mendicant_past	95	0	841:U,841:U,841:U,841:U,4898:VR		
D	Yagudo_Persecutor_past	95	0	841:U,841:U,841:U		
D	Yagudo_Piper_past	95	0	2558:U,5008:R,5012:VR		
D	Yagudo_Scribe_past	95	0	841:U,841:U,841:U,841:U,2525:VR		
D	Yilbegan	95	1	19248:U,11629:R,11633:R,14162:U,2878:C		
D	Air_Elemental	96	0	4106:A,4106:C,4106:C		
D	Carrion_Crow	96	0	847:C,4570:R		
D	Dark_Ixion	96	1	19107:VC,16242:VC,11289:VC,2654:A,2655:A		
D	Death_Jacket_FKNS	96	0	912:C,4370:U,846:R		
D	Demoiselle_Desolee	96	1	2814:U		
D	Dragonfly_MMS_FKNS	96	0	846:R		
D	Earth_Elemental	96	0	4107:A,4107:C,4107:C		
D	Emela-ntouka	96	1	19120:U		
D	Goblin_Pioneer	96	0	2542:R,2543:R		
D	Jumbo_Rafflesia	96	0	2513:U,2514:R		
D	Kirtimukha	96	1	18428:C,2513:U,2514:R		
D	Lycopodium	96	0	2507:R		
D	Pixie	96	0	19210:U		
D	Rafflesia	96	0	2513:R,2514:VR		
D	Ratatoskr	96	1	2837:U		
D	Vorpal_Bunny_past	96	0	4358:C,542:R		
D	Wandering_Sapling_past	96	0	953:C,572:U,575:R		
D	War_Lizard_past	96	0	926:C,852:R,4362:U		
D	Yagudo_Drummer_past	96	0	2558:U,5012:VR,5008:R		
D	Yagudo_Herald_past	96	0	841:U,841:U,841:U		
D	Yagudo_Interrogator_past	96	0	841:U,841:U,841:U		
D	Yagudo_Priest_past	96	0	2525:R,498:C,4666:VR,4733:VR		
D	Yagudo_Theologist	96	0	841:U,841:U,841:U,841:U,2525:VR		
D	Yagudo_Votary_past	96	0	2520:R		
D	Axe_Beak	97	0	4435:C,842:U,854:VR		
D	Black_Bat_past	97	0	922:C,924:VR		
D	Bloodlapper	97	1	2522:C,15013:C		
D	Centipedal_Centruroides	97	1	17970:U		
D	Condor	97	0	847:C,4570:U		
D	Dragonfly_MMS_FKNS	97	0	846:R		
D	Earth_Elemental	97	0	4107:A,4107:C,4107:C		
D	Farruca_Fly	97	1	11635:U		
D	Fire_Elemental	97	0	4104:A,4104:C,4104:C		
D	Gnat	97	0	2522:C		
D	Goblin_Bombardier	97	0	511:R,510:VR		
D	Goblin_Field_Doctor	97	0	2525:U,511:R,510:VR		
D	Goblin_Paratrooper	97	0	508:R,507:VR,748:VR		
D	Goblin_Picket	97	0	2542:U,2543:U		
D	Hemodrosophila	97	1	18608:U		
D	Hill_Lizard_past	97	0	926:C,4362:U,852:U		
D	Jubjub_past	97	0	847:C,4570:R		
D	Jumbo_Rafflesia	97	0	2513:U,2514:R		
D	Jyeshtha	97	1	15955:U		
D	Lycopodium	97	0	2507:R		
D	Lynx_MMS	97	0	2512:U,5667:R		
D	Mountain_Jubjub	97	0	847:C,4570:R		
D	Mountain_Scolopendrid	97	0	897:VC,896:R		
D	Muq_Shabeel	97	1	2819:U,2821:U		
D	Night_Bats_MMS	97	0	922:C,891:C		
D	Orcus	97	1	2885:VC,11630:U,15948:U,2880:C		
D	Raptor	97	0	853:U		
D	Scavenging_Hound_past	97	0	858:U,940:R		
D	Scolopendrid	97	0	897:VC,896:R		
D	Sprite	97	0	19210:U		
D	Stag_Beetle_past	97	0	846:C,894:R		
D	Treant_Sapling_past	97	0	953:C,572:R,575:U		
D	Wandering_Sapling_past	97	0	953:C,572:U,575:R		
D	Yagudo_Chanter_past	97	0	2558:U,5022:R,5072:VR		
D	Yagudo_Eradicator_past	97	0	2567:C,2520:U		
D	Yagudo_High_Priest_past	97	0	2525:A,841:C,841:C,841:C,841:C		
D	Yagudo_Knight_Templar	97	0	2567:C,2520:U		
D	Yagudo_Prelate_past	97	0	2567:C,4764:R,4765:VR,4793:R,4794:VR,4816:VR		
D	Yagudo_Prioress	97	0	2567:C,4898:R		
D	Yagudo_Sentinel_past	97	0	841:U,841:U,841:U,841:U,2525:R		
D	Yilbegan	97	1	19248:U,11629:R,11633:R,14162:U,2878:C		
D	Balam-Quitz	98	1	16237:U,2512:U,5667:R		
D	Coquecigrue	98	1	2839:U		
D	Diving_Beetle_past	98	0	894:R,846:C		
D	Earth_Elemental	98	0	4107:A,4107:C,4107:C		
D	Earth_Elemental_Small	98	0	4107:A,4107:C,4107:C		
D	Gnat	98	0	2522:C		
D	Goblin_Flagman	98	0	511:R,510:VR		
D	Goblin_Grenadier	98	0	2525:R,508:R,507:VR		
D	Goblin_Guerrilla	98	0	511:R,510:VR,17865:VR		
D	Goblin_Toxophilite	98	0	2542:R,2543:R		
D	Gouger_Beetle	98	0	846:C,889:U,894:R		
D	Herensugue	98	1	2828:U		
D	Hill_Lizard_past	98	0	926:C,4362:U,852:U		
D	Hyakinthos	98	1	15850:R		
D	Lycopodium	98	0	2507:R		
D	Lynx_SCS	98	0	2512:U,5667:R		
D	Midnight_Wings_SCS	98	0	922:C,891:C		
D	Moon_Bat_Sauromugue_Champaign_S	98	0	922:VC,891:U,924:R,930:VR		
D	Sauromugue_Skink_past	98	0	853:U		
D	Scavenging_Hound_past	98	0	858:U,940:R		
D	Skuld	98	1	11544:U		
D	Sprite	98	0	19210:U		
D	Tabar_Beak_past	98	0	4435:C,842:U,854:VR		
D	Urd	98	1	16055:U		
D	Verthandi	98	1	2881:VC,2881:VC,11634:U,19244:U,2875:C		
D	Yagudo_Abbot_outdoor_S	98	0	841:C,841:C,2562:U		
D	Yagudo_Inquisitor_past	98	0	2562:C,2520:R		
D	Yagudo_Lutenist_past	98	0	2558:C,2562:C,5022:U,5072:R		
D	Yagudo_Missionary	98	0	2562:C,2520:R		
D	Yagudo_Prior_past	98	0	2562:C,4764:R,4765:VR,4793:R,4794:VR,4816:VR		
D	Yagudo_Pythoness	98	0	2562:C,4898:R		
D	Yagudo_Zealot_past	98	0	841:C,2525:R,2562:U		
D	Yilbegan	98	1	19248:U,11629:R,11633:R,14162:U,2878:C		
D	Aa_Xalmo_the_Savage	99	1	18856:C		
D	Antlion_Fly	99	0	846:R		
D	Asterion	99	1	2700:A,18499:U,16355:U		
D	Bastion_Bats_Castle_Oztroja_S	99	0	922:VC,891:U,924:R,930:VR		
D	Blooming_Rafflesia	99	0	2513:C,2514:U		
D	Bulwark_Bat_Castle_Oztroja_S	99	0	922:C,891:U,924:VR		
D	Dee_Zelko_the_Esoteric	99	1	2694:A,15923:U,18861:U		
D	Duu_Masa_the_Onecut	99	1	16272:U,2520:U		
D	Earth_Elemental	99	0	4107:A,4107:C,4107:C		
D	Fire_Elemental	99	0	4104:A,4104:C,4104:C		
D	Fleshgnasher	99	1	2697:A,16247:U,19217:U		
D	Gnat	99	0	2522:C		
D	Immolatory_Pugil	99	0	868:U,4484:R		
D	Loo_Kutto_the_Pensive	99	1	2696:A,18450:U,15829:U		
D	Maa_Illmu_the_Bestower	99	1	2699:A,18862:U,19155:U		
D	Marquis_Forneus	99	1	2695:A,18952:U,19040:U		
D	Seneschal_Imp	99	0	2163:C,2157:R		
D	Suu_Xicu_the_Cantabile	99	1	2701:A,19111:U,19216:U		
D	Vee_Ladu_the_Titterer	99	1	2698:A,16180:U,19272:U		
D	War_Lynx_COS	99	0	2512:C,5667:U		
D	Yagudo_Abbot_indoor_S	99	0	841:VC,841:VC		
D	Yagudo_Chanter_past	99	0	2558:U,5022:R,5072:VR		
D	Yagudo_Conductor_past	99	0	2558:U,5022:R,5072:VR		
D	Yagudo_Eradicator_past	99	0	2567:C,2520:U		
D	Yagudo_Flagellant_past	99	0	841:U,841:U,841:U,841:U,2519:VR,2520:U		
D	Yagudo_High_Priest_past	99	0	2525:A,841:C,841:C,841:C,841:C		
D	Yagudo_Knight_Templar	99	0	2567:C,2520:U		
D	Yagudo_Nokizaru	99	0	2566:U,2519:VR,2520:U		
D	Yagudo_Parasite	99	0	924:U,930:VR		
D	Yagudo_Prelate_past	99	0	2567:C,4764:R,4765:VR,4793:R,4794:VR,4816:VR		
D	Yagudo_Prioress	99	0	2567:C,4898:R		
D	Yagudo_Sentinel_past	99	0	841:U,841:U,841:U,841:U,2525:R		
D	Yagudo_Superior	99	0	2566:C,4898:VR		
D	Yagudo_Yojimbo	99	0	2566:U,2519:VR,2520:U		
D	Zhuu_Buxu_the_Silent_COS	99	1	16319:U,2520:R		
D	Amanita	100	1	19043:C		
D	Bomb	100	0	928:C,17316:U		
D	Carrion_Worm	100	0	768:C,640:U,642:R,736:VR		
D	Ding_Bats	100	0	922:C		
D	Enchanted_Bones_blm	100	0	880:C		
D	Enchanted_Bones_war	100	0	880:C		
D	Forest_Funguar	100	0	4374:C		
D	Forest_Hare	100	0	856:C,856:U		
D	Fungus_Beetle	100	1	12371:A,894:U,846:C		
D	Goblin_Digger_near	100	0	511:R,510:VR		
D	Goblin_Fisher	100	0	508:VR,507:VR,656:VR,17390:VR,17389:VR,17383:SR,17388:SR		
D	Goblin_Thug	100	0	4387:U,511:R,510:VR,656:VR		
D	Goblin_Weaver	100	0	511:R,510:VR,817:VR,824:VR,818:VR,825:SR,656:VR		
D	Jaggedy-Eared_Jack	100	1	856:VC,4358:C,13112:VR		
D	Land_Crab_fished	100	0	936:C,4400:VR		
D	Limicoline_Crab	100	0	936:C,4400:VR		
D	Mouse_Bat_Ronf	100	0	922:VC,924:VR		
D	Orcish_Chasseur_G	100	0	1604:U,1605:U		
D	Orcish_Cursemaker_G	100	0	1604:U,1605:U		
D	Orcish_Fighter_G	100	0	1604:U,1605:U		
D	Orcish_Fighterchief	100	0	1604:U,1605:U		
D	Orcish_Fodder	100	0	16656:C		
D	Orcish_Mesmerizer	100	0	4866:R,4862:R		
D	Orcish_Serjeant	100	0	1604:U,1605:U		
D	Passage_Crab_WSarutabaruta_S	100	0	936:C,4400:VR		
D	Pixie	100	0	19210:A		
D	River_Crab	100	0	936:C,1019:U,4400:VR		
D	Scarab_Beetle	100	0	846:U,894:VR		
D	Tainted_Hound	100	0	858:U,940:R		
D	Tree_Crab	100	0	936:C,4400:VR		
D	Tunnel_Worm	100	0	768:C		
D	Vermivorous_Crab	100	0	936:C,4400:VR		
D	Wild_Rabbit	100	0	4358:C,856:U		
D	Wild_Sheep	100	0	4372:C,882:R,505:U		
D	Bigmouth_Billy	101	1	643:VC,644:VC,769:VR,770:VR,771:VR,772:VR,773:VR,774:VR,775:VR,776:VR		
D	Bomb	101	0	928:C,17316:U		
D	Capricornus	101	1	15954:U		
D	Carrion_Worm	101	0	768:C,640:U,642:R,736:VR		
D	Cheval_Pugil	101	0	868:U		
D	Ding_Bats	101	0	922:C		
D	Enchanted_Bones_blm	101	0	880:C		
D	Enchanted_Bones_war	101	0	880:C		
D	Fighting_Pugil	101	0	868:U		
D	Forest_Funguar	101	0	4374:C		
D	Forest_Hare	101	0	4358:C,856:U		
D	Goblin_Digger_near	101	0	511:R,510:VR		
D	Goblin_Fisher	101	0	508:VR,507:VR,656:VR,17390:VR,17389:VR,17383:SR,17388:SR		
D	Goblin_Thug	101	0	4387:U,511:R,510:VR,656:VR		
D	Goblin_Weaver	101	0	511:R,510:VR,817:VR,824:VR,818:VR,825:SR,656:VR		
D	Krabkatoa	101	1	2884:VC,2884:VC,11632:U,11502:U,2879:C		
D	Mouse_Bat_Ronf	101	0	922:VC,924:VR		
D	Mud_Pugil	101	0	868:U		
D	Orcish_Fodder	101	0	16656:C		
D	Orcish_Mesmerizer	101	0	4866:R,4862:R		
D	Pixie	101	0	19210:A		
D	Pug_Pugil_fished	101	0	868:U		
D	Pugil	101	0	868:U		
D	Pugil_fished	101	0	868:U		
D	Rambukk	101	1	2851:C		
D	Scarab_Beetle	101	0	846:U,894:VR		
D	Swamfisk	101	1	17594:A,868:VC,4484:C		
D	Tainted_Hound	101	0	858:U,940:R		
D	Tunnel_Worm	101	0	768:C		
D	Wild_Rabbit	101	0	856:C,856:U		
D	Wild_Sheep	101	0	4372:C,882:R,505:U		
D	Yacumama	101	1	11586:U		
D	Yilbegan	101	1	19248:U,11629:R,11633:R,14162:U,2878:C		
D	Acro_Bat	102	0	922:VC,924:VR		
D	Air_Elemental	102	0	4106:A,4106:C,4106:C		
D	Akbaba_LTP	102	0	847:C,4570:U		
D	Battering_Ram	102	0	859:A,895:VC,859:VC,531:C,895:VC,859:VC,859:VC,859:C,859:C		
D	Bloodtear_Baldurf	102	1	910:A,895:VC,859:A,895:VC,859:VC,12356:C,859:VC,859:VC,859:C,859:C		
D	Chesma	102	1	16306:U		
D	Coral_Crab	102	0	936:C,4400:VR		
D	Dawon	102	1	2570:VC,15859:U,16151:U,2570:VC		
D	Gale_Bats	102	0	922:C		
D	Ghost	102	0	825:C,940:R,529:VR		
D	Goblin_Ambusher	102	0	937:U,511:R,510:VR,656:VR		
D	Goblin_Archaeologist	102	1	748:A,748:C,748:U,508:R,507:R,856:VR,4196:VR,4495:VR,640:VR,688:VR,948:VR,4197:VR,833:VR,868:VR,485:VR,605:VR,840:VR,943:VR,936:VR		
D	Goblin_Butcher	102	0	508:R,507:VR,656:VR		
D	Goblin_Digger_far	102	0	511:R,510:VR		
D	Goblin_Fisher	102	0	508:VR,507:VR,656:VR,17390:VR,17389:VR,17383:SR,17388:SR		
D	Goblin_Thug	102	0	4387:U,511:R,510:VR,656:VR		
D	Goblin_Tinkerer	102	0	508:R,507:VR,656:VR		
D	Goblin_Weaver	102	0	511:R,510:VR,817:VR,824:VR,818:VR,825:SR,656:VR		
D	Grass_Funguar	102	0	4374:VC,4374:C		
D	Grenade	102	0	928:C,17316:U		
D	Huge_Wasp	102	0	9082:U,912:C,4370:U,846:R,925:VR		
D	Lumbering_Lambert	102	1	910:A,895:VC,859:A,895:VC,859:VC,859:VC,859:C,859:C,859:C		
D	Mad_Sheep	102	0	882:U,505:C,4372:VC		
D	Nihniknoovi	102	1	15503:A		
D	Orcish_Fodder	102	0	16656:C		
D	Orcish_Mesmerizer	102	0	4866:R,4862:R		
D	Pixie	102	0	19210:A		
D	Plague_Bats	102	0	922:C		
D	Poison_Bat	102	0	922:VC,924:VR		
D	Poison_Funguar_LTP	102	0	4374:VC,4374:C		
D	Puffer_Pugil	102	0	868:U		
D	Pug_Pugil_fished	102	0	868:U		
D	Rock_Eater	102	0	768:C,640:U,642:R,736:VR		
D	Skeleton_Sorcerer	102	0	880:C		
D	Skeleton_Warrior	102	0	880:C		
D	Slumbering_Samwell	102	1	2832:C		
D	Steppe_Hare	102	0	4358:C,856:U,4366:R		
D	Strolling_Sapling_LTP_KH	102	0	953:C,573:U,572:R		
D	Tammuz	102	1	16307:U		
D	Thickshell	102	0	936:VC,4400:R,881:VR		
D	Thickshell_fished	102	0	936:VC,4400:R,881:VR		
D	Tumbling_Truffle	102	1	4374:VC,4374:VC,12485:C,4374:VC		
D	Water_Elemental	102	0	4109:A,4109:C,4109:C		
D	Wolf_Zombie	102	0	858:U,940:R		
D	Yilbegan	102	1	19248:U,11629:R,11633:R,14162:U,2878:C		
D	Beach_Pugil	103	0	868:U,4484:R		
D	Beach_Pugil_fished	103	0	868:U,4484:R		
D	Bogy	103	0	540:VC,940:U,529:R		
D	Brutal_Sheep	103	0	882:U,505:C,4372:VC		
D	Cutter_fished	103	0	936:C,4400:R,881:VR		
D	Damselfly	103	0	537:U,846:R		
D	Earth_Elemental	103	0	4107:A,4107:C,4107:C		
D	Fire_Elemental	103	0	4104:A,4104:C,4104:C		
D	Ghoul_blm	103	0	880:U,538:C		
D	Ghoul_war	103	0	880:U,538:C		
D	Giant_Bat	103	0	922:C,924:VR		
D	Goblin_Ambusher	103	0	937:U,511:R,510:VR,656:VR		
D	Goblin_Bounty_Hunter	103	0	508:R,507:VR		
D	Goblin_Butcher	103	0	508:R,507:VR,656:VR		
D	Goblin_Digger_far	103	0	511:R,510:VR		
D	Goblin_Gambler	103	0	511:R,510:VR,952:VR,1604:U,1605:U		
D	Goblin_Gaoler	103	0	1604:U,1605:U		
D	Goblin_Leecher	103	0	511:R,510:VR,4666:R,4680:VR,750:VR,4667:VR,4681:VR,4733:VR,4745:VR,4744:SR,4746:SR,1604:U,1605:U		
D	Goblin_Mugger	103	0	511:R,510:VR,750:VR		
D	Goblin_Swindler	103	0	1604:U,1605:U		
D	Goblin_Swordmaker	103	0	1604:U,1605:U		
D	Goblin_Tinkerer	103	0	508:R,507:VR,656:VR		
D	Golden_Bat	103	1	922:A,13576:C,924:R		
D	Hill_Lizard	103	0	926:C,852:U		
D	Hippomaritimus	103	1	11339:C		
D	Marchelute	103	1	1096:A,940:R		
D	Metal_Shears	103	1	2854:C		
D	Night_Bats_VD	103	0	922:C		
D	Pixie	103	0	19210:A		
D	Puffer_Pugil	103	0	868:U		
D	Sand_Bats	103	0	922:C,1015:U		
D	Sand_Hare	103	0	4358:C,856:U,4366:R		
D	Snipper	103	0	936:C,539:U,4400:R,881:VR		
D	Snipper_fished	103	0	936:C,539:U,4400:R,881:VR		
D	Stag_Crab	103	0	936:C,4400:R,881:VR		
D	Star_Bat	103	0	922:C,924:VR		
D	Thread_Leech	103	0	924:U,1125:VR		
D	Valkurm_Emperor	103	1	846:A,15224:C		
D	Will-o-the-Wisp	103	0	928:C,17316:U		
D	Boggart	104	0	4716:R		
D	Bogy	104	0	540:VC,940:U,529:R		
D	Brutal_Sheep	104	0	882:U,505:C,4372:VC		
D	Capricornus	104	1	15954:U		
D	Forest_Leech	104	0	924:U		
D	Forest_Tiger	104	0	884:C,861:U		
D	Fradubio	104	1	15469:VC		
D	Fraelissa	104	1	17211:VC		
D	Ghoul_war	104	0	880:U,538:C		
D	Goblin_Ambusher	104	0	937:U,511:R,510:VR,656:VR		
D	Goblin_Butcher	104	0	508:R,507:VR,656:VR		
D	Goblin_Digger_far	104	0	511:R,510:VR		
D	Goblin_Gambler	104	0	511:R,510:VR,952:VR		
D	Goblin_Leecher	104	0	511:R,510:VR,4666:R,4680:VR,750:VR,4667:VR,4681:VR,4733:VR,4745:VR,4744:SR,4746:SR		
D	Goblin_Mugger	104	0	511:R,510:VR,750:VR		
D	Goblin_Tinkerer	104	0	508:R,507:VR,656:VR		
D	Huge_Leech	104	0	924:U,930:VR		
D	Jugner_Funguar	104	0	4374:C,4373:U		
D	King_Arthro	104	1	4172:A,4174:A,12924:A,836:VC,836:VC,836:C,15899:R		
D	Knight_Crab	104	0	936:A,4400:C,881:C,4400:C,4400:U		
D	Krabkatoa	104	1	2884:VC,2884:VC,11632:U,11502:U,2879:C		
D	Land_Pugil	104	0	868:U		
D	Meteormauler_Zhagtegg	104	1	17947:VC		
D	Orcish_Chasseur	104	0	1604:U,1605:U		
D	Orcish_Colonel	104	0	1604:U,1605:U		
D	Orcish_Cursemaker	104	0	2740:U,1604:U,1605:U		
D	Orcish_Fighter	104	0	2740:U,1604:U,1605:U		
D	Orcish_Grunt	104	0	2740:U		
D	Orcish_Neckchopper	104	0	2740:U		
D	Orcish_Serjeant	104	0	2740:U,1604:U,1605:U		
D	Orcish_Stonechucker	104	0	2740:U		
D	Panzer_Percival	104	1	894:A,846:U,16714:C,889:C		
D	Sappy_Sycamore	104	1	16027:C		
D	Scavenging_Hound	104	0	858:U,940:R		
D	Screamer	104	0	847:C,4570:U		
D	Snipper	104	0	936:C,4400:R,881:VR		
D	Sprite	104	0	19210:A		
D	Stag_Beetle	104	0	846:C,889:U,894:R		
D	Stag_Crab	104	0	936:C,4400:R,881:VR		
D	Supplespine_Mujwuj	104	1	2847:C		
D	Thread_Leech_fished	104	0	924:U,930:VR		
D	Thunder_Elemental	104	0	4108:A,4108:C,4108:C		
D	Walking_Tree	104	0	923:C,918:U,4448:R,699:VR		
D	Wandering_Sapling	104	0	953:C,573:U,572:R		
D	Water_Elemental	104	0	4109:A,4109:C,4109:C		
D	Will-o-the-Wisp	104	0	928:C,17316:U		
D	Yacumama	104	1	11586:U		
D	Yilbegan	104	1	19248:U,11629:R,11633:R,14162:U,2878:C		
D	Zombie_blm	104	0	880:C		
D	Ahtu	105	1	535:A,918:C,923:VC		
D	Ba	105	0	847:C,4570:U		
D	Clipper	105	0	936:C,4400:R,881:VR		
D	Cutter_fished	105	0	936:C,4400:R,881:VR		
D	Earth_Elemental	105	0	4107:A,4107:C,4107:C		
D	Evil_Spirit	105	0	825:C		
D	Eyegouger	105	1	16021:C		
D	Goblin_Bounty_Hunter	105	0	508:R,507:VR		
D	Goblin_Digger_far	105	0	511:R,510:VR		
D	Goblin_Furrier	105	0	511:R,510:VR,749:VR,850:VR,848:VR,855:SR,506:UR		
D	Goblin_Gambler	105	0	511:R,510:VR,952:VR		
D	Goblin_Leecher	105	0	511:R,510:VR,4666:R,4680:VR,750:VR,4667:VR,4681:VR,4733:VR,4745:VR,4744:SR,4746:SR		
D	Goblin_Mugger	105	0	511:R,510:VR,750:VR		
D	Goblin_Pathfinder	105	0	1708:R,511:R,510:VR,749:VR		
D	Goblin_Shaman	105	0	511:R,510:VR,749:VR		
D	Goblin_Smithy	105	0	508:R,507:VR		
D	Ice_Elemental	105	0	4105:A,4105:C,4105:C		
D	Ignis_Fatuus	105	0	928:C,17316:U		
D	Kraken_fished	105	0	888:C,4484:R,770:VR		
D	Land_Pugil_fished	105	0	868:U		
D	Lumber_Jack	105	1	4172:A,4174:A,13617:A,16580:R,1110:U		
D	Mauthe_Doog_BD	105	0	858:U,940:R		
D	May_Fly	105	0	846:U		
D	Orcish_Beastrider	105	0	1706:U		
D	Orcish_Brawler	105	0	1706:U		
D	Orcish_Impaler	105	0	1706:U		
D	Orcish_Nightraider	105	0	1706:U		
D	Prankster_Maverix	105	1	15945:C		
D	Sabertooth_Tiger_CL_BD	105	0	884:VC,861:U		
D	Skirling_Liger	105	1	16014:C		
D	Skuld	105	1	11544:U		
D	Snipper_fished	105	0	936:C,4400:R,881:VR		
D	Sobbing_Sapling	105	0	953:VC,574:R		
D	Sprite	105	0	19210:A		
D	Stalking_Sapling	105	0	953:C,574:R		
D	Tottering_Toby	105	1	953:A,13013:C,574:C		
D	Treant	105	0	923:VC,918:U,699:R		
D	Urd	105	1	16055:U		
D	Verthandi	105	1	2881:VC,2881:VC,11634:U,19244:U,2875:C		
D	Wight_blm	105	0	880:C,4872:VR		
D	Wight_war	105	0	880:C,4872:VR		
D	Yilbegan	105	1	19248:U,11629:R,11633:R,14162:U,2878:C		
D	Amber_Quadav	106	0	4862:R,4866:R		
D	Amethyst_Quadav	106	0	596:C,4666:VR,4745:VR,4733:VR,4680:VR		
D	Bedrock_Barry	106	1	2842:C		
D	Black_Wolf	106	0	13096:C,858:U,940:R		
D	Blobdingnag	106	1	2882:VC,2882:VC,11631:U,11585:U,2876:C		
D	Brass_Quadav	106	0	1604:U,1605:U		
D	Ding_Bats	106	0	922:C		
D	Enchanted_Bones_blm	106	0	880:C		
D	Enchanted_Bones_war	106	0	880:C		
D	Fighting_Pugil	106	0	868:U		
D	Fledermaus	106	0	922:C,924:VR		
D	Goblin_Digger_near	106	0	511:R,510:VR		
D	Goblin_Fisher	106	0	508:VR,507:VR,656:VR,17390:VR,17389:VR,17383:SR,17388:SR		
D	Goblin_Gambler	106	0	511:R,510:VR,952:VR		
D	Goblin_Leecher	106	0	511:R,510:VR,4666:R,4680:VR,750:VR,4667:VR,4681:VR,4733:VR,4745:VR,4744:SR,4746:SR		
D	Goblin_Mugger	106	0	511:R,510:VR,750:VR		
D	Goblin_Thug	106	0	4387:U,511:R,510:VR,656:VR		
D	Goblin_Weaver	106	0	511:R,510:VR,817:VR,824:VR,818:VR,825:SR,656:VR		
D	Heliodor_Quadav_G	106	0	1604:U,1605:U		
D	Huge_Hornet	106	0	846:U,4370:R		
D	Lamprey_Lord	106	1	16054:U		
D	Land_Crab_fished	106	0	936:C,4400:VR		
D	Lead_Quadav	106	0	1604:U,1605:U		
D	Maighdean_Uaine	106	1	14803:A		
D	Maneating_Hornet	106	0	912:C,4370:U,846:R,925:VR		
D	Old_Quadav_G	106	0	1604:U,1605:U		
D	Ornery_Sheep	106	0	4372:C,505:U,1898:VR,882:VR		
D	Pixie	106	0	19210:A		
D	Pug_Pugil_fished	106	0	868:U		
D	River_Crab	106	0	936:C,4400:VR		
D	Rock_Lizard	106	0	926:C		
D	Sand_Crab	106	0	936:C,4400:VR		
D	Sand_Pugil	106	0	868:U		
D	Sapphirine_Quadav	106	0	1604:U,1605:U		
D	Shoggoth	106	1	19245:U		
D	Shrapnel	106	0	928:C,17316:U		
D	Stinging_Sophie	106	1	912:VC,16486:C,4370:C,846:U		
D	Stone_Crab	106	0	936:C		
D	Stone_Eater	106	0	768:C,640:U,642:R,736:VR		
D	Tunnel_Worm	106	0	768:C		
D	Vulture	106	0	847:C,4570:U		
D	Walking_Sapling	106	0	953:C,575:U,573:R		
D	Yilbegan	106	1	19248:U,11629:R,11633:R,14162:U,2878:C		
D	Young_Quadav	106	0	12415:U		
D	Amber_Quadav	107	0	4862:R,4866:R		
D	Amethyst_Quadav	107	0	596:C,4666:VR,4745:VR,4733:VR,4680:VR		
D	Black_Wolf	107	0	858:U,940:R		
D	Bubbly_Bernie	107	1	550:A,4400:U		
D	Carnero	107	1	17811:A,882:R,505:U,4372:U,1898:R		
D	Ding_Bats	107	0	922:C		
D	Enchanted_Bones_blm	107	0	880:C		
D	Enchanted_Bones_war	107	0	880:C		
D	Fledermaus	107	0	922:C,924:VR		
D	Goblin_Digger_near	107	0	511:R,510:VR		
D	Goblin_Fisher	107	0	508:VR,507:VR,656:VR,17390:VR,17389:VR,17383:SR,17388:SR		
D	Goblin_Thug	107	0	4387:U,511:R,510:VR,656:VR		
D	Goblin_Weaver	107	0	511:R,510:VR,817:VR,824:VR,818:VR,825:SR,656:VR		
D	Huge_Hornet	107	0	846:U,4370:R		
D	Land_Crab	107	0	936:C,4400:VR		
D	Land_Crab_fished	107	0	936:C,4400:VR		
D	Leaping_Lizzy	107	1	926:VC,15351:C,852:U		
D	Maneating_Hornet	107	0	912:C,4370:U,846:R,925:VR		
D	Mole_Crab	107	0	936:C,4400:R,881:VR		
D	Ornery_Sheep	107	0	4372:C,505:U,1898:VR,882:VR		
D	Passage_Crab	107	0	936:C,4400:R,881:VR		
D	Pixie	107	0	19210:A		
D	Rock_Lizard	107	0	926:C		
D	Sand_Crab	107	0	936:C,4400:VR		
D	Shrapnel	107	0	928:C,17316:U		
D	Stone_Crab	107	0	936:C		
D	Stone_Eater	107	0	768:C,640:U,642:R,736:VR		
D	Tococo	107	1	16296:C		
D	Tunnel_Worm	107	0	768:C		
D	Vulture	107	0	847:C,4570:U		
D	Walking_Sapling	107	0	953:C,575:U,573:R		
D	Young_Quadav	107	0	12415:U		
D	Amber_Quadav	108	0	4862:R,4866:R		
D	Amethyst_Quadav	108	0	596:C,4666:VR,4745:VR,4733:VR,4680:VR		
D	Bendigeit_Vran	108	1	18246:A		
D	Chesma	108	1	16306:U		
D	Dawon	108	1	2570:VC,15859:U,16151:U,2570:VC		
D	Earth_Elemental	108	0	4107:A,4107:C,4107:C		
D	Forger	108	1	1152:A		
D	Ghillie_Dhu	108	1	19160:C		
D	Ghost	108	0	825:C,940:R,529:VR		
D	Goblin_Ambusher	108	0	937:U,511:R,510:VR,656:VR		
D	Goblin_Archaeologist	108	1	748:A,748:C,748:U,508:R,507:R,856:VR,4196:VR,4495:VR,640:VR,688:VR,948:VR,4197:VR,833:VR,868:VR,485:VR,605:VR,840:VR,943:VR,936:VR		
D	Goblin_Butcher	108	0	508:R,507:VR,656:VR		
D	Goblin_Digger_far	108	0	511:R,510:VR		
D	Goblin_Thug	108	0	4387:U,511:R,510:VR,656:VR		
D	Goblin_Tinkerer	108	0	508:R,507:VR,656:VR		
D	Goblin_Weaver	108	0	511:R,510:VR,817:VR,824:VR,818:VR,825:SR,656:VR		
D	Grenade	108	0	928:C,17316:U		
D	Haty	108	1	18246:A		
D	Highlander_Lizard	108	1	2834:C		
D	Huge_Wasp	108	0	9082:U,912:C,4370:U,846:R,925:VR		
D	Mad_Sheep	108	0	882:U,505:C,4372:VC		
D	Mist_Lizard	108	0	926:C,852:R		
D	Pixie	108	0	19210:A		
D	Rampaging_Ram	108	1	911:A,895:VC,859:A,895:VC,859:VC,859:VC,859:VC,859:C,859:C,859:C		
D	Rock_Eater	108	0	768:C,640:U,642:R,736:VR		
D	Skeleton_Sorcerer	108	0	880:C		
D	Skeleton_Warrior	108	0	880:C		
D	Steelfleece_Baldarich	108	1	911:A,895:VC,859:A,895:VC,859:VC,12356:C,859:VC,859:VC,859:C,859:C		
D	Stray_Mary	108	1	4527:A,505:C,4372:VC,4378:U,17366:C,882:R		
D	Strolling_Sapling_LTP_KH	108	0	953:C,575:U,573:R		
D	Tammuz	108	1	16307:U		
D	Thunder_Elemental	108	0	4108:A,4108:C,4108:C		
D	Tremor_Ram	108	0	859:A,895:VC,859:VC,895:VC,859:VC,859:VC,859:C,859:C		
D	Wolf_Zombie	108	0	858:U,940:R		
D	Yilbegan	108	1	19248:U,11629:R,11633:R,14162:U,2878:C		
D	Young_Quadav	108	0	12415:U		
D	Black_Bat	109	0	922:C,924:VR		
D	Blobdingnag	109	1	2882:VC,2882:VC,11631:U,11585:U,2876:C		
D	Bloodpool_Vorax	109	1	924:VC,13058:U,1125:VR		
D	BoWho_Warmonger	109	1	12374:VC		
D	Bog_Bunny	109	0	856:U,4358:C		
D	Bog_Dog	109	0	858:U,940:R		
D	Bogy	109	0	540:VC,940:U,529:R		
D	Brass_Quadav	109	0	17397:C,2741:U,1604:U,1605:U		
D	Carnivorous_Crawler	109	0	816:U		
D	Cobalt_Quadav	109	1	1604:U,1605:U		
D	Copper_Quadav	109	0	2741:U		
D	Fox_Fire	109	0	928:C,17316:U		
D	Gadfly	109	0	846:U		
D	Ghoul_war	109	0	880:U,538:C		
D	Goblin_Ambusher	109	0	937:U,511:R,510:VR,656:VR		
D	Goblin_Butcher	109	0	508:R,507:VR,656:VR		
D	Goblin_Digger_far	109	0	511:R,510:VR		
D	Goblin_Gambler	109	0	511:R,510:VR,952:VR		
D	Goblin_Leecher	109	0	511:R,510:VR,4666:R,4680:VR,750:VR,4667:VR,4681:VR,4733:VR,4745:VR,4744:SR,4746:SR		
D	Goblin_Mugger	109	0	511:R,510:VR,750:VR		
D	Goblin_Tinkerer	109	0	508:R,507:VR,656:VR		
D	Goobbue	109	0	953:VC,919:C,959:U,1237:R		
D	Greater_Quadav	109	0	2741:U		
D	Heliodor_Quadav	109	0	1604:U,1605:U		
D	Jolly_Green	109	1	959:A,13228:C,919:U,1237:U		
D	Lamprey_Lord	109	1	16054:U		
D	Land_Pugil	109	0	868:U		
D	Malboro	109	0	920:VC,13838:R		
D	Marsh_Funguar	109	0	4374:C,4373:U		
D	NiZho_Bladebender	109	1	16032:C		
D	Night_Bats_MM_PM	109	0	922:C		
D	Old_Quadav	109	0	2741:U,1604:U,1605:U		
D	Onyx_Quadav	109	0	2741:U		
D	Sapphirine_Quadav	109	0	1604:U,1605:U		
D	Shoggoth	109	1	19245:U		
D	Snipper	109	0	936:C,4400:R,881:VR		
D	Sprite	109	0	19210:A		
D	Stag_Crab	109	0	936:C,4400:R,881:VR		
D	Swamp_Leech	109	0	924:U,930:VR		
D	Thread_Leech	109	0	930:U		
D	Thread_Leech_fished	109	0	924:U,930:VR		
D	Thunder_Elemental	109	0	4108:A,4108:C,4108:C		
D	Toxic_Tamlyn	109	1	2855:VC		
D	Veteran_Quadav	109	0	2741:U		
D	Water_Elemental	109	0	4109:A,4109:C,4109:C		
D	Water_Wasp	109	0	912:C,4370:U,846:R,925:VR		
D	Yilbegan	109	1	19248:U,11629:R,11633:R,14162:U,2878:C		
D	Zombie_blm	109	0	880:C		
D	Berry_Grub	110	0	816:U		
D	Big_Leech	110	0	924:U		
D	Black_Triple_Stars	110	1	891:A,891:C,891:C,891:C		
D	Brass_Quadav	110	0	17397:C		
D	Clipper	110	0	936:C,4400:R,881:VR		
D	Death_Wasp	110	0	912:C,4370:U,846:R,925:VR		
D	Drooling_Daisy	110	1	920:C,920:C,920:C,13838:C		
D	Eldritch_Edge	110	1	16037:C		
D	Evil_Spirit	110	0	825:C,940:R,529:VR		
D	Fire_Elemental	110	0	4104:A,4104:C,4104:C		
D	Garnet_Quadav	110	0	17045:U,4667:U,4744:VR,4681:R,4746:VR		
D	Goblin_Digger_far	110	0	511:R,510:VR		
D	Goblin_Furrier	110	0	511:R,510:VR,749:VR,850:VR,848:VR,855:SR,506:UR		
D	Goblin_Gambler	110	0	511:R,510:VR,952:VR		
D	Goblin_Leecher	110	0	511:R,510:VR,4666:R,4680:VR,750:VR,4667:VR,4681:VR,4733:VR,4745:VR,4744:SR,4746:SR		
D	Goblin_Mugger	110	0	511:R,510:VR,750:VR		
D	Goblin_Pathfinder	110	0	1708:R,511:R,510:VR,749:VR		
D	Goblin_Shaman	110	0	511:R,510:VR,749:VR		
D	Goblin_Smithy	110	0	508:R,507:VR		
D	Goobbue_Farmer	110	0	953:R,1237:R,959:R		
D	Horrid_Fluke	110	0	924:U,930:VR		
D	Ignis_Fatuus	110	0	928:C,17316:U		
D	Midnight_Wings	110	0	922:C		
D	Moon_Bat	110	0	922:C,924:VR		
D	Ochu	110	0	920:VC,920:C,1709:R,13838:R		
D	Poison_Leech	110	0	924:U,1125:VR		
D	Ravenous_Crawler	110	1	16020:C		
D	Silk_Caterpillar	110	1	4526:A,816:C		
D	Simurgh	110	1	4172:A,4174:A,17416:A,15736:C,658:R		
D	Skuld	110	1	11544:U		
D	Snipper_fished	110	0	936:C,4400:R,881:VR		
D	Sprite	110	0	19210:A		
D	Urd	110	1	16055:U		
D	Verthandi	110	1	2881:VC,2881:VC,11634:U,19244:U,2875:C		
D	Water_Elemental	110	0	4109:A,4109:C,4109:C		
D	Wight_blm	110	0	880:C,4872:VR		
D	Wight_war	110	0	880:C,4872:VR		
D	Yilbegan	110	1	19248:U,11629:R,11633:R,14162:U,2878:C		
D	Bat_Eye	111	0	921:U,557:R		
D	Calcabrina	111	1	2853:C		
D	Cold_Gigas	111	0	1536:R,724:VR		
D	Dark_Elemental	111	0	4111:A,4111:C,4111:C		
D	Erebus	111	1	11587:U		
D	Feuerunke	111	1	16056:U		
D	Gargantua	111	1	644:A,13115:C,955:C		
D	Ghast_blm	111	0	880:C,4876:VR,4877:VR,4878:VR		
D	Ghast_war	111	0	880:C,4876:VR,4877:VR,4878:VR		
D	Gigas_Clearcutter	111	1	1604:U,1605:U		
D	Gigas_Hillrazer	111	1	1604:U,1605:U		
D	Gigas_Overseer	111	0	1604:U,1605:U		
D	Goblin_Furrier	111	0	511:R,510:VR,749:VR,850:VR,848:VR,855:SR,506:UR		
D	Goblin_Pathfinder	111	0	1708:R,511:R,510:VR,749:VR		
D	Goblin_Poacher	111	0	511:R,510:VR,749:VR		
D	Goblin_Reaper	111	0	508:R,507:VR,4876:VR,4877:VR,4878:VR,749:VR		
D	Goblin_Robber	111	0	511:R,510:VR,749:VR		
D	Goblin_Shaman	111	0	511:R,510:VR,749:VR		
D	Goblin_Smithy	111	0	508:R,507:VR		
D	Goblin_Trader	111	0	511:R,510:VR,828:UR		
D	Humbaba	111	1	2829:C		
D	Ice_Elemental	111	0	4105:A,4105:C,4105:C		
D	Kirata	111	1	884:VC,18359:VC,861:VC		
D	Kraken_fished	111	0	888:C,4484:R,770:VR		
D	Living_Statue	111	0	1165:R,914:U		
D	Lord_Ruthven	111	1	2883:VC,2883:VC,11628:U,15953:U,2877:C		
D	Lugat	111	0	825:C,940:R,529:VR		
D	Morgawr	111	0	888:C,4484:R,770:VR		
D	Nue	111	1	884:A,861:C,1012:C,861:U		
D	Rime_Gigas	111	0	1536:R,724:VR		
D	Sleet_Gigas	111	0	1536:R,724:VR		
D	Snow_Gigas	111	0	1536:R,724:VR		
D	Stone_Golem	111	0	644:C,955:R		
D	Tundra_Tiger	111	0	884:C,861:U		
D	Yilbegan	111	1	19248:U,11629:R,11633:R,14162:U,2878:C		
D	Barbaric_Weapon	112	1	15056:C		
D	Biast	112	1	15221:VC		
D	Blizzard_Gigas	112	0	725:VR		
D	Chaos_Elemental	112	1	1104:A		
D	Cursed_Weapon	112	0	551:R		
D	Dark_Elemental	112	0	4111:A,4111:C,4111:C		
D	Demon_Aristocrat	112	0	1604:U,1605:U		
D	Demon_Knight	112	0	1537:R,4878:R,4877:VR,4876:VR,1604:U,1605:U		
D	Demon_Pawn	112	0	1537:R		
D	Demon_Wizard	112	0	1537:R,1604:U,1605:U		
D	Duke_Focalor	112	1	2852:C		
D	Erebus	112	1	11587:U		
D	Ereshkigal	112	1	825:C,15467:C,825:U,940:U		
D	Etemmu	112	0	825:C,940:R,529:VR		
D	Evil_Eye	112	0	921:U,557:R		
D	Feuerunke	112	1	16056:U		
D	Frost_Gigas	112	0	725:VR		
D	Graupel_Gigas	112	0	725:VR		
D	Hail_Gigas	112	0	725:VR		
D	Ice_Elemental	112	0	4105:A,4105:C,4105:C		
D	Lord_Ruthven	112	1	2883:VC,2883:VC,11628:U,15953:U,2877:C		
D	Lost_Soul_blm	112	0	880:C,4877:VR,4876:VR,4878:VR		
D	Lost_Soul_war	112	0	880:C,4877:VR,4876:VR,4878:VR		
D	Shadow_Eye	112	1	921:A,13114:C,935:C		
D	Timeworn_Warrior	112	1	19238:U		
D	Yilbegan	112	1	19248:U,11629:R,11633:R,14162:U,2878:C		
D	Air_Elemental	113	0	4106:A,4106:C,4106:C		
D	Beach_Bunny	113	0	4358:C,856:U		
D	Doom_Mage	113	0	880:C,940:U,4759:R		
D	Doom_Soldier	113	0	880:A,907:R,940:R,1433:R		
D	Enna-enna	113	0	928:C,17316:U		
D	Fantasma	113	0	940:C,827:U		
D	Fire_Elemental	113	0	4104:A,4104:C,4104:C		
D	Frostmane	113	1	1116:A,1163:VC,1163:VC,1163:VC,1123:VC,16944:R		
D	Goblin_Alchemist	113	0	1428:U,4703:U,4750:R,4719:R,4741:R,4613:VR,4618:SR		
D	Goblin_Bandit	113	0	511:R,510:VR,748:VR		
D	Goblin_Boss	113	0	1604:U,1605:U		
D	Goblin_Doctor	113	0	1604:U,1605:U		
D	Goblin_Duelist	113	0	1604:U,1605:U		
D	Goblin_Mercenary	113	0	1426:R,508:R,507:VR,748:VR		
D	Goblin_Pirate	113	0	1604:U,1605:U		
D	Goblin_Professor	113	0	1604:U,1605:U		
D	Goblin_Shepherd	113	0	17088:VC,859:C,1434:U,17865:R		
D	Greater_Manticore	113	0	1163:C,1116:U,1123:R		
D	Killer_Jonny	113	1	17969:U		
D	Kreutzet	113	1	18018:VC,842:VC,843:U		
D	Robber_Crab	113	0	4400:C,881:U		
D	Rock_Crab_fished	113	0	936:C,4400:U,881:VR		
D	Sand_Cockatrice	113	0	4435:C,854:U		
D	Sand_Lizard_CT	113	0	926:C,4362:U,852:R,4362:R,4362:R,852:R		
D	Tegmine	113	1	2814:U,2813:U		
D	Terror_Pugil	113	0	868:U		
D	Velociraptor	113	0	853:U		
D	Zmey_Gorynych	113	1	2811:U,2813:U		
D	Antican_Auxiliarius	114	0	16995:C,1118:U,640:VR		
D	Antican_Centurio	114	0	16995:C,1118:U,1540:R,644:VR		
D	Antican_Decurio	114	0	16995:C,1118:U,4720:R,643:VR		
D	Antican_Faber	114	0	16995:C,1121:U,640:VR,16995:C,1121:U,640:VR		
D	Antican_Funditor	114	0	16995:C,1121:U,17320:R,640:VR,16995:C,1121:U,640:VR		
D	Antican_Sagittarius	114	0	16995:C,1121:U,17320:R,643:VR		
D	Antican_Speculator	114	0	16995:C,1121:U,643:VR		
D	Antican_Veles	114	0	16995:C,1118:U,1540:R,644:VR		
D	Bigclaw_fished	114	0	936:C,4400:U,881:VR		
D	Cactrot_Rapido	114	1	13401:C,1236:VC,17165:R,916:R,1236:VC,1592:VC,1817:VC,1817:C,1817:U		
D	Centurio_XII-I	114	1	14806:VC		
D	Centurio_XIII-V	114	1	1604:U,1605:U		
D	Cutter_fished	114	0	936:C,4400:R,881:VR		
D	Decurio_XIII-LV	114	1	1604:U,1605:U		
D	Desert_Dhalmel	114	0	4359:VC,857:U,857:R,4359:VC,857:R,893:U,938:R		
D	Diatryma_Altepa	114	0	5209:C,842:U,843:R		
D	Donnergugi	114	1	2833:U		
D	Doom_Scorpion	114	0	897:VC,896:C,1209:U		
D	Dune_Widow	114	1	838:A,838:A,838:A,13137:R		
D	Earth_Elemental	114	0	4107:A,4107:C,4107:C		
D	Fire_Elemental	114	0	4104:A,4104:C,4104:C		
D	Flesh_Eater_EAD	114	0	768:C,640:U,642:R,643:VR		
D	Giant_Spider	114	0	838:VR		
D	Goblin_Digger_far	114	0	511:R,510:VR		
D	Goblin_Poacher	114	0	511:R,510:VR,749:VR		
D	Goblin_Reaper	114	0	508:R,507:VR,4876:VR,4877:VR,4878:VR,749:VR		
D	Goblin_Robber	114	0	511:R,510:VR,749:VR		
D	Goblin_Trader	114	0	511:R,510:VR,828:UR		
D	Hastatus_XIII-CXXVIII	114	0	1604:U,1605:U		
D	Hastatus_XIII-LXXV	114	0	1604:U,1605:U		
D	Hastatus_XIII-XCVI	114	0	1604:U,1605:U		
D	Hastatus_XIII-XXV	114	0	1604:U,1605:U		
D	Ironshell_fished	114	0	936:C,4400:R,881:VR		
D	Lesser_Manticore	114	0	1163:C,1116:U,1123:R		
D	Lost_Soul_blm	114	0	880:C,940:U		
D	Lost_Soul_war	114	0	880:C,940:U		
D	Nandi	114	1	16025:U		
D	Princeps_XIII-LXXXIX	114	1	1604:U,1605:U		
D	Sabotender	114	0	4509:VC,1817:VC,916:U,1663:U		
D	Sabotender_Corrido	114	1	2818:U,2816:U		
D	Sagittarius_XIII-XXVI	114	0	1604:U,1605:U		
D	Sand_Beetle	114	0	846:C,889:U,894:R		
D	Triarius_XIII-LIX	114	1	1604:U,1605:U		
D	Balloon	115	0	928:C,17316:U		
D	Bumblebee	115	0	846:U,4444:U,4370:R		
D	Carrion_Crow	115	0	847:C,4570:U		
D	Crawler	115	0	816:U,1156:U,583:R,582:R		
D	Farruca_Fly	115	1	11635:U		
D	Giant_Bee	115	0	912:C,4370:U,846:R,925:VR		
D	Goblin_Digger_near	115	0	511:R,510:VR		
D	Goblin_Fisher	115	0	508:VR,507:VR,656:VR,17390:VR,17389:VR,17383:SR,17388:SR		
D	Goblin_Thug	115	0	4387:U,511:R,510:VR,656:VR		
D	Goblin_Weaver	115	0	511:R,510:VR,817:VR,824:VR,818:VR,825:SR,656:VR		
D	Jyeshtha	115	1	15955:U		
D	Land_Crab_fished	115	0	936:C,4400:VR		
D	Mad_Fox	115	0	858:U,940:R		
D	Magicked_Bones_blm	115	0	880:C		
D	Magicked_Bones_club	115	0	880:C		
D	Mandragora	115	0	17344:U,4368:U,934:R,4369:VR		
D	Mugger_Crab	115	0	936:C,4400:VR		
D	Numbing_Norman	115	1	19305:C		
D	Nunyenunc	115	1	18394:A		
D	Orcus	115	1	2885:VC,11630:U,15948:U,2880:C		
D	Palm_Crab	115	0	936:C,4400:VR		
D	Passage_Crab	115	0	936:C,4400:R,881:VR		
D	Passage_Crab_Small	115	0	936:C,4400:R,881:VR		
D	Pixie	115	0	19210:A		
D	River_Crab	115	0	936:C,4400:VR		
D	Savanna_Crab	115	0	936:C,4400:VR		
D	Savanna_Rarab	115	0	856:U,584:R		
D	Tiny_Mandragora	115	0	4368:R		
D	Tom_Tit_Tat	115	1	4368:VC,834:C,16443:C,4369:VR		
D	Yagudo_Acolyte	115	0	841:C,841:C,841:C,841:C,498:C,4666:VR,4733:VR,4680:VR,4745:VR		
D	Yagudo_Condottiere_G	115	0	1604:U,1605:U		
D	Yagudo_Follower	115	0	1604:U,1605:U		
D	Yagudo_Initiate	115	0	841:C,841:C,841:U,841:U,498:U,1981:VR		
D	Yagudo_Priest_G	115	0	1604:U,1605:U		
D	Yagudo_Scribe	115	0	841:C,841:C,841:C,841:C,498:C,4862:R,4866:R		
D	Yagudo_Theologist_G	115	0	1604:U,1605:U		
D	Yagudo_Votary_G	115	0	1604:U,1605:U		
D	Yilbegan	115	1	19248:U,11629:R,11633:R,14162:U,2878:C		
D	Balloon	116	0	928:C,17316:U		
D	Bumblebee	116	0	846:U,4444:U,4370:R		
D	Carrion_Crow	116	0	847:C,4570:U		
D	Crawler	116	0	816:U,1156:U,583:R		
D	Duke_Decapod	116	1	16185:C		
D	Fighting_Pugil	116	0	868:U		
D	Giant_Bee	116	0	912:C,4370:U,846:R,925:VR		
D	Goblin_Digger_near	116	0	511:R,510:VR		
D	Goblin_Fisher	116	0	508:VR,507:VR,656:VR,17390:VR,17389:VR,17383:SR,17388:SR		
D	Goblin_Thug	116	0	4387:U,511:R,510:VR,656:VR		
D	Goblin_Weaver	116	0	511:R,510:VR,817:VR,824:VR,818:VR,825:SR,656:VR		
D	Mad_Fox	116	0	858:U,940:R		
D	Magicked_Bones_blm	116	0	880:C		
D	Magicked_Bones_club	116	0	880:C		
D	Mandragora	116	0	17344:U,4368:U,934:R,4369:VR		
D	Mud_Pugil	116	0	868:U		
D	Palm_Crab	116	0	936:C,4400:VR		
D	Pixie	116	0	19210:A		
D	Pug_Pugil	116	0	868:U		
D	Pug_Pugil_fished	116	0	868:U		
D	River_Crab	116	0	936:C,1016:U,4400:VR		
D	Savanna_Crab	116	0	936:C,4400:VR		
D	Savanna_Rarab	116	0	856:U,585:R		
D	Sharp-Eared_Ropipi	116	1	15218:A		
D	Spiny_Spipi	116	1	816:VC,13607:C,816:VC,816:VC		
D	Tiny_Mandragora	116	0	4368:R		
D	Yagudo_Acolyte	116	0	841:C,841:C,841:C,841:C,498:C,4666:VR,4733:VR,4680:VR,4745:VR		
D	Yagudo_Initiate	116	0	841:C,841:C,841:U,841:U,498:U,1981:VR		
D	Yagudo_Scribe	116	0	841:C,841:C,841:C,841:C,498:C,4862:R,4866:R		
D	Air_Elemental	117	0	4106:A,4106:C,4106:C		
D	Akbaba_TC	117	0	847:C,4570:U		
D	Barghest	117	0	858:U,940:R		
D	Canyon_Crawler	117	0	816:U		
D	Canyon_Rarab	117	0	4358:C,586:R,587:R		
D	Chesma	117	1	16306:U		
D	Dawon	117	1	2570:VC,15859:U,16151:U,2570:VC		
D	Earth_Elemental	117	0	4107:A,4107:C,4107:C		
D	Ghost	117	0	825:C,940:R,529:VR		
D	Goblin_Ambusher	117	0	937:U,511:R,510:VR,656:VR		
D	Goblin_Archaeologist	117	1	748:A,748:C,748:U,508:R,507:R,856:VR,4196:VR,4495:VR,640:VR,688:VR,948:VR,4197:VR,833:VR,868:VR,485:VR,605:VR,840:VR,943:VR,936:VR		
D	Goblin_Butcher	117	0	508:R,507:VR,656:VR		
D	Goblin_Digger_far	117	0	511:R,510:VR		
D	Goblin_Thug	117	0	4387:U,511:R,510:VR,656:VR		
D	Goblin_Tinkerer	117	0	508:R,507:VR,656:VR		
D	Goblin_Weaver	117	0	511:R,510:VR,817:VR,824:VR,818:VR,825:SR,656:VR		
D	Grenade	117	0	928:C,17316:U		
D	Habrok	117	1	11528:C		
D	Herbage_Hunter	117	1	11493:C		
D	Killer_Bee	117	0	912:C,4370:U,846:R,925:VR		
D	Pixie	117	0	19210:A		
D	Pygmaioi	117	0	834:U,4368:U,9083:U,934:R,4369:SR		
D	Serpopard_Ishtar	117	1	893:U,4359:VC,4359:VC,857:U,857:U,857:U,13086:C,938:U		
D	Skeleton_Sorcerer	117	0	880:C		
D	Skeleton_Warrior	117	0	880:C		
D	Strolling_Sapling	117	0	953:C,572:U,575:R		
D	Tammuz	117	1	16307:U		
D	Wild_Dhalmel	117	0	4359:VC,4359:VC,857:U,893:U,857:R,857:R,938:R		
D	Yagudo_Acolyte	117	0	841:C,841:C,841:C,841:C,498:C,4666:VR,4733:VR,4680:VR,4745:VR		
D	Yagudo_Initiate	117	0	841:C,841:C,841:U,841:U,498:U,1981:VR		
D	Yagudo_Mendicant	117	0	841:C,841:C,841:C,841:C,498:C,750:U		
D	Yagudo_Persecutor	117	0	841:C,841:C,841:C,841:C,498:C,750:U		
D	Yagudo_Piper	117	0	841:C,841:C,841:C,841:C,498:C,750:U,5071:R		
D	Yagudo_Scribe	117	0	841:C,841:C,841:C,841:C,498:C,4862:R,4866:R		
D	Yara_Ma_Yha_Who	117	1	15546:A,953:C,572:VR,573:R,575:C		
D	Yilbegan	117	1	19248:U,11629:R,11633:R,14162:U,2878:C		
D	Air_Elemental	118	0	4106:A,4106:C,4106:C		
D	Backoo	118	1	2826:C		
D	Bogy	118	0	540:VC,940:U,529:R		
D	Buburimboo	118	1	868:VC,13057:C		
D	Bull_Dhalmel	118	0	4359:VC,4359:VC,541:C,857:U,857:R,893:U,857:R,938:R		
D	Carnivorous_Crawler	118	0	816:U		
D	Clipper_fished	118	0	936:C,4400:VR		
D	Ghoul_blm	118	0	880:U,538:C		
D	Goblin_Ambusher	118	0	937:U,511:R,510:VR,656:VR		
D	Goblin_Bounty_Hunter	118	0	508:R,507:VR		
D	Goblin_Butcher	118	0	508:R,507:VR,656:VR		
D	Goblin_Digger_far	118	0	511:R,510:VR		
D	Goblin_Furrier	118	0	1604:U,1605:U		
D	Goblin_Gambler	118	0	511:R,510:VR,952:VR		
D	Goblin_Guide	118	0	1604:U,1605:U		
D	Goblin_Leecher	118	0	511:R,510:VR,4666:R,4680:VR,750:VR,4667:VR,4681:VR,4733:VR,4745:VR,4744:SR,4746:SR		
D	Goblin_Mugger	118	0	511:R,510:VR,750:VR		
D	Goblin_Shaman	118	0	1604:U,1605:U		
D	Goblin_Swordmaker	118	0	1604:U,1605:U		
D	Goblin_Thespian	118	0	1604:U,1605:U		
D	Goblin_Tinkerer	118	0	508:R,507:VR,656:VR		
D	Helldiver	118	1	847:A,17281:VC		
D	Mighty_Rarab	118	0	4358:C,542:U		
D	Pixie	118	0	19210:A		
D	Poison_Leech	118	0	2014:VC,2014:VC,2014:R,1125:VR		
D	Puffer_Pugil	118	0	868:U		
D	Shoal_Pugil	118	0	868:U,4484:R		
D	Snipper	118	0	936:C,4400:R,881:VR		
D	Snipper_fished	118	0	936:C,4400:R,881:VR		
D	Stag_Crab	118	0	936:C,4400:R,881:VR		
D	Sylvestre	118	0	834:U,4368:U,934:R,4369:SR		
D	Wake_Warder_Wanda	118	1	18605:C		
D	Water_Elemental	118	0	4109:A,4109:C,4109:C		
D	Will-o-the-Wisp	118	0	928:C,17316:U		
D	Zombie_war	118	0	880:C		
D	Zu	118	0	847:C,4570:U		
D	Axe_Beak	119	0	4435:C,842:U,854:VR		
D	Black_Bat	119	0	922:C,924:VR		
D	Boggart	119	0	4716:R		
D	Bogy	119	0	540:VC,940:U,529:R		
D	Chonchon	119	1	15941:VC		
D	Coeurl	119	0	927:VC,4377:C,863:U		
D	Coo_Keja_the_Unseen	119	1	15504:VC		
D	Crane_Fly	119	0	534:VC,846:C		
D	Daggerclaw_Dracos	119	1	853:C,16434:U		
D	Earth_Elemental	119	0	4107:A,4107:C,4107:C		
D	Farruca_Fly	119	1	11635:U		
D	Fire_Elemental	119	0	4104:A,4104:C,4104:C		
D	Goblin_Ambusher	119	0	937:U,511:R,510:VR,656:VR		
D	Goblin_Butcher	119	0	508:R,507:VR,656:VR		
D	Goblin_Digger_far	119	0	511:R,510:VR		
D	Goblin_Gambler	119	0	511:R,510:VR,952:VR		
D	Goblin_Leecher	119	0	511:R,510:VR,4666:R,4680:VR,750:VR,4667:VR,4681:VR,4733:VR,4745:VR,4744:SR,4746:SR		
D	Goblin_Mugger	119	0	511:R,510:VR,750:VR		
D	Goblin_Tinkerer	119	0	508:R,507:VR,656:VR		
D	Hill_Lizard	119	0	926:C,13360:U,852:U		
D	Jubjub	119	0	847:C,4570:U		
D	Jyeshtha	119	1	15955:U		
D	Naa_Zeku_the_Unwaiting	119	1	16018:C		
D	Night_Bats_MM_PM	119	0	922:C		
D	Orcus	119	1	2885:VC,11630:U,15948:U,2880:C		
D	Patripatan	119	1	19230:C		
D	Raptor	119	0	853:R		
D	Scavenging_Hound	119	0	858:U,940:R		
D	Sprite	119	0	19210:A		
D	Stag_Beetle	119	0	846:C,889:U,894:R		
D	Wandering_Sapling	119	0	953:C,572:U,575:R		
D	Waraxe_Beak	119	1	4435:VC,4435:VC,4435:VC,4435:VC,14005:C,854:VC,854:VC,854:VC,854:VC		
D	Will-o-the-Wisp	119	0	928:C,17316:U		
D	Yagudo_Follower	119	0	1604:U,1605:U		
D	Yagudo_Mendicant	119	0	2742:U,841:C,841:C,841:C,841:C,498:C,750:U		
D	Yagudo_Missionary	119	0	1604:U,1605:U		
D	Yagudo_Persecutor	119	0	2742:U,841:C,841:C,841:C,841:C,498:C,750:U		
D	Yagudo_Piper	119	0	2742:U,841:C,841:C,841:C,841:C,498:C,750:U,5071:R		
D	Yagudo_Priest	119	0	2742:U,841:C,841:C,841:C,841:C,750:U,4695:VR,4744:VR,4746:VR,4667:R,1604:U,1605:U		
D	Yagudo_Theologist	119	0	2742:U,841:C,841:C,841:C,841:C,1604:U,1605:U		
D	Yagudo_Votary	119	0	2742:U,841:C,841:C,841:C,841:C,1604:U,1605:U		
D	Yilbegan	119	1	19248:U,11629:R,11633:R,14162:U,2878:C		
D	Zombie_blm	119	0	880:C		
D	Zombie_war	119	0	880:C		
D	Bashe	120	1	16031:C		
D	Blighting_Brand	120	1	16038:C		
D	Champaign_Coeurl	120	0	927:C,4377:C,863:U		
D	Climbpix_Highrise	120	1	17474:A		
D	Cutter_fished	120	0	936:C,4400:R,881:VR		
D	Deadly_Dodo	120	1	4435:VC,854:VC,842:VC,1014:C		
D	Diving_Beetle	120	0	846:C,889:U,894:R		
D	Earth_Elemental	120	0	4107:A,4107:C,4107:C		
D	Evil_Spirit	120	0	825:C,940:R,529:VR		
D	Goblin_Bounty_Hunter	120	0	508:R,507:VR		
D	Goblin_Digger_far	120	0	511:R,510:VR		
D	Goblin_Furrier	120	0	511:R,510:VR,749:VR,850:VR,848:VR,855:SR,506:UR		
D	Goblin_Gambler	120	0	511:R,510:VR,952:VR		
D	Goblin_Leecher	120	0	511:R,510:VR,4666:R,4680:VR,750:VR,4667:VR,4681:VR,4733:VR,4745:VR,4744:SR,4746:SR		
D	Goblin_Mugger	120	0	511:R,510:VR,750:VR		
D	Goblin_Pathfinder	120	0	1708:R,511:R,510:VR,749:VR		
D	Goblin_Shaman	120	0	511:R,510:VR,749:VR		
D	Goblin_Smithy	120	0	508:R,507:VR		
D	Hill_Lizard	120	0	926:C,4362:U,852:U		
D	Ignis_Fatuus	120	0	928:C,17316:U		
D	Kraken_fished	120	0	888:C,4484:R,770:VR		
D	Midnight_Wings	120	0	922:C		
D	Moon_Bat	120	0	922:C,924:VR		
D	Roc	120	1	4172:A,4174:A,16822:A,18587:C,658:R		
D	Sabertooth_Tiger_SC	120	0	884:VC,861:U		
D	Sauromugue_Skink	120	0	1710:R,853:R		
D	Skuld	120	1	11544:U		
D	Snipper_fished	120	0	936:C,4400:R,881:VR		
D	Sprite	120	0	19210:A		
D	Tabar_Beak	120	0	4435:C,842:U,854:VR		
D	Thunder_Elemental	120	0	4108:A,4108:C,4108:C		
D	Thunderclaw_Thuban	120	1	16028:U		
D	Urd	120	1	16055:U		
D	Verthandi	120	1	2881:VC,2881:VC,11634:U,19244:U,2875:C		
D	Wight_blm	120	0	880:C,4872:VR		
D	Wight_war	120	0	880:C,4872:VR		
D	Yagudo_Drummer	120	0	841:C,841:C,841:C,841:C		
D	Yagudo_Herald	120	0	17301:U,17302:R,1707:R		
D	Yagudo_Interrogator	120	0	841:C,841:C,841:C,841:C,1707:R		
D	Yagudo_Oracle	120	0	841:C,841:C,841:C,841:C,4898:R		
D	Yagudo_Priest	120	0	841:C,841:C,841:C,841:C,750:U,4695:VR,4744:VR,4746:VR,4667:R		
D	Yagudo_Theologist	120	0	841:C,841:C,841:C,841:C		
D	Yagudo_Votary	120	0	841:C,841:C,841:C,841:C		
D	Yilbegan	120	1	19248:U,11629:R,11633:R,14162:U,2878:C		
D	Ancient_Bat	121	0	922:C,891:U,924:VR		
D	Bastet	121	1	2830:U		
D	Bigclaw_fished	121	0	936:C,4400:U,881:VR		
D	Clipper_fished	121	0	936:C,4400:R,881:VR		
D	Elusive_Edwin	121	1	16019:U		
D	Goblin_Bouncer	121	0	1604:U,1605:U		
D	Goblin_Doyen	121	0	1604:U,1605:U		
D	Goblin_Enchanter	121	0	1604:U,1605:U		
D	Goblin_Furrier	121	0	511:R,510:VR,749:VR,850:VR,848:VR,855:SR,506:UR		
D	Goblin_Gambler	121	0	511:R,510:VR,952:VR		
D	Goblin_Leecher	121	0	511:R,510:VR,4666:R,4680:VR,750:VR,4667:VR,4681:VR,4733:VR,4745:VR,4744:SR,4746:SR		
D	Goblin_Mugger	121	0	511:R,510:VR,750:VR		
D	Goblin_Poacher	121	0	1539:R,511:R,510:VR,749:VR,1604:U,1605:U		
D	Goblin_Reaper	121	0	508:R,507:VR,4876:VR,4877:VR,4878:VR,749:VR,1604:U,1605:U		
D	Goblin_Robber_SoZ	121	0	1168:VC,1539:R,511:R,510:VR,749:VR		
D	Goblin_Smithy	121	0	508:R,507:VR		
D	Goblin_Trader	121	0	1539:R,511:R,510:VR,828:UR		
D	Goobbue_Gardener	121	0	919:C,1237:U,1181:R		
D	Goobbue_Parasite	121	0	924:U,930:R,1125:VR		
D	Hell_Hound	121	0	858:U,940:R		
D	Huwasi	121	1	2840:U		
D	Keeper_of_Halidom	121	1	919:A,1237:A,919:A,16990:UR		
D	Lesser_Gaylas	121	0	922:U,2015:VC,2015:VC,924:R		
D	Lost_Soul_blm	121	0	880:C,940:R		
D	Master_Coeurl	121	0	4377:C,863:U,927:R		
D	Myxomycete	121	0	4374:C,4373:U,4375:R		
D	Noble_Mold	121	1	15220:VC		
D	Ogrefly	121	0	846:C		
D	Puroboros	121	0	928:C,17316:U		
D	Revenant_SoZ_ENS_FY	121	0	826:C,940:U		
D	Rock_Golem	121	0	955:R,644:R		
D	Rot_Prowler	121	0	880:C,4860:VR,4878:R,4876:R,4877:VR,940:R		
D	Thunder_Elemental	121	0	4108:A,4108:C,4108:C		
D	Water_Elemental	121	0	4109:A,4109:C,4109:C		
D	Cannonball	122	0	928:C,17316:U		
D	Cursed_Puppet	122	0	1408:C,914:U,1165:R		
D	Darksteel_Golem	122	0	955:R,644:R		
D	Magic_Flagon	122	0	1408:C,954:C,914:U,1430:U,4725:R		
D	Martinet	122	1	2817:U,2812:U		
D	Mythril_Golem	122	0	955:R,644:R		
D	Nargun	122	1	2817:U,2815:U		
D	Nightmare_Vase	122	1	954:A,954:A,914:A,942:C,954:A,954:A,914:A,16913:R		
D	Rogue_Receptacle	122	1	11533:U		
D	Shikigami_Weapon	122	1	14468:VC		
D	Thunder_Elemental	122	0	4108:A,4108:C,4108:C		
D	Water_Elemental	122	0	4109:A,4109:C,4109:C		
D	Bayawak	123	1	19237:C		
D	Bigclaw_fished	123	0	936:A,4400:C,881:U		
D	Bloodsucker_fished_Yuhtunga	123	0	924:U,930:R,1125:VR		
D	Brook_Sahagin	123	0	1604:U,1605:U		
D	Creek_Sahagin	123	0	888:C,4290:U,4484:R,1482:VR		
D	Death_Jacket_jungle	123	0	912:C,4370:U,846:R,925:VR		
D	Fire_Elemental	123	0	4104:A,4104:C,4104:C		
D	Goblin_Digger_jungle	123	0	511:R,510:VR		
D	Goblin_Furrier	123	0	511:R,510:VR,749:VR,850:VR,848:VR,855:SR,506:UR		
D	Goblin_Poacher	123	0	511:R,510:VR,749:VR		
D	Goblin_Reaper	123	0	508:R,507:VR,4876:VR,4877:VR,4878:VR,749:VR		
D	Goblin_Robber	123	0	511:R,510:VR,749:VR		
D	Goblin_Smithy	123	0	508:R,507:VR		
D	Ironshell_fished	123	0	936:C,4400:R,881:VR		
D	Ivory_Lizard	123	0	926:C,852:R,4362:R,1146:VR		
D	Jungle_Coeurl	123	0	4377:C,863:U,927:U		
D	Koropokkur	123	1	11338:U		
D	Lake_Sahagin	123	0	1604:U,1605:U		
D	Lava_Bomb	123	0	928:C,17316:U		
D	Makara	123	0	868:U		
D	Meww_the_Turtlerider	123	1	17843:VC		
D	Mischievous_Micholas	123	1	4468:VC,17296:U,17618:R,4432:VC,4468:VC,4432:VC,4468:VC,4596:U,4412:VC		
D	Overgrown_Rose	123	0	920:VC,4598:R,1983:U,1446:VR		
D	Pyuu_the_Spatemaker	123	1	2850:U		
D	River_Sahagin	123	0	888:U,1664:U,4701:R,4484:R		
D	Rivulet_Sahagin	123	0	1604:U,1605:U		
D	Rose_Garden	123	1	920:C,920:C,15547:U,4598:R,1446:VR		
D	Sahagin_Patriarch	123	0	1604:U,1605:U		
D	Soldier_Crawler	123	0	839:U,816:R,4357:VR		
D	Stream_Sahagin	123	0	888:C,1664:U,4484:R,792:VR		
D	Voluptuous_Vilma	123	1	920:C,920:C,15547:VC,4598:VR,1446:VR		
D	Water_Elemental	123	0	4109:A,4109:C,4109:C		
D	Young_Opo-opo	123	0	17296:C,4468:U,5187:R,4596:VR		
D	Yuhtunga_Mandragora	123	0	4368:U,1154:VR		
D	Acolnahuacatl	124	1	11534:R		
D	Anemone	124	0	920:C,920:C,4602:R,1446:VR,1983:U		
D	Big_Jaw	124	0	868:U		
D	Bisque-heeled_Sunberry	124	1	1487:A		
D	Bright-handed_Kunberry	124	1	15468:VC		
D	Clipper_fished	124	0	936:A,4400:C,881:C,4400:C,4400:U		
D	Edacious_Opo-opo	124	1	4468:VC,14465:U		
D	Fire_Elemental	124	0	4104:A,4104:C,4104:C		
D	Goblin_Bouncer	124	0	508:R,507:VR,748:VR		
D	Goblin_Digger_jungle	124	0	511:R,510:VR		
D	Goblin_Hunter	124	0	511:R,510:VR,748:VR		
D	Goblin_Pathfinder	124	0	1708:R,511:R,510:VR,749:VR		
D	Goblin_Poacher	124	0	511:R,510:VR,749:VR		
D	Goblin_Reaper	124	0	508:R,507:VR,4876:VR,4877:VR,4878:VR,749:VR		
D	Goblin_Robber	124	0	511:R,510:VR,749:VR		
D	Goblin_Shaman	124	0	511:R,510:VR,749:VR		
D	Goblin_Smithy	124	0	508:R,507:VR		
D	Goblin_Trader	124	0	511:R,510:VR,828:UR		
D	Hoar-knuckled_Rimberry	124	1	16034:R		
D	Master_Coeurl	124	0	4377:C,863:U,927:R		
D	Powderer_Penny	124	1	16016:C		
D	Puroboros	124	0	928:C,17316:U		
D	Tonberry_Chopper	124	0	1438:U,1119:C,4158:U,1137:R,17303:VR,4962:SR,4953:UR		
D	Tonberry_Creeper	124	0	1119:C,1162:R,4157:U,1604:U,1605:U		
D	Tonberry_Decimator	124	0	1604:U,1605:U		
D	Tonberry_Harasser	124	0	1119:C,1162:R,4157:U,4901:VR		
D	Tonberry_Hexer	124	0	1119:R,1162:R,4157:R,1486:R,1604:U,1605:U		
D	Tonberry_Jinxer	124	0	1429:U,1119:C,1138:U,4803:R,4774:VR		
D	Tonberry_Shadower	124	0	1119:C,4158:U,748:R,1145:R		
D	Water_Elemental	124	0	4109:A,4109:C,4109:C		
D	White_Lizard	124	0	926:C,4362:U,852:R,852:VR,852:VR		
D	Woodland_Sage	124	1	17529:U		
D	Worker_Crawler	124	0	839:U,816:R,4357:VR		
D	Yhoator_Mandragora	124	0	4368:U,17868:VR		
D	Yhoator_Wasp	124	0	912:C,4370:U,846:R,925:VR		
D	Young_Opo-opo	124	0	17296:C,4468:U,5187:R,4597:VR		
D	Antican_Eques	125	0	16995:C,1118:U,4720:R,643:VR		
D	Antican_Essedarius	125	0	16995:C,1121:U,17320:R,643:VR		
D	Antican_Hoplomachus	125	0	16995:R,1118:R,1478:VR,644:VR		
D	Antican_Lanista	125	0	1980:C,16995:U,1121:R,644:VR		
D	Antican_Retiarius	125	0	16995:C,1121:U,643:VR		
D	Antican_Secutor	125	0	16995:C,1118:U,1540:R,644:VR		
D	Bigclaw_fished	125	0	936:A,4400:C,881:U		
D	Cactuar	125	0	4509:VC,1817:VC,916:U,1663:U		
D	Cactuar_Cantautor	125	1	916:A,1236:A,916:A,14128:U		
D	Calchas	125	1	19278:U		
D	Celphie	125	1	893:U,15505:C,4359:VC,938:VR		
D	Dahu	125	1	2835:U		
D	Desert_Beetle	125	0	846:C,889:U,894:R		
D	Desert_Dhalmel	125	0	4359:VC,857:U,857:R,4359:VC,857:R,893:U,938:R		
D	Desert_Manticore	125	0	1163:C,1116:U,1123:R		
D	Desert_Spider	125	0	838:R		
D	Desert_Worm	125	0	768:C,640:U,642:R,643:VR		
D	Earth_Elemental	125	0	4107:A,4107:C,4107:C		
D	Fallen_Knight	125	0	880:C,4860:VR,4878:VR,4876:VR,4877:VR,940:R		
D	Fire_Elemental	125	0	4104:A,4104:C,4104:C		
D	Goblin_Bouncer	125	0	508:R,507:VR,748:VR		
D	Goblin_Digger_far	125	0	511:R,510:VR		
D	Goblin_Enchanter	125	0	511:R,510:VR,650:VR,744:VR,745:SR,746:SR		
D	Goblin_Hunter	125	0	511:R,510:VR,748:VR		
D	Goblin_Welldigger	125	0	4509:C,605:U,511:R,510:VR,4518:R		
D	Ironshell_fished	125	0	936:C,4400:R,881:VR		
D	King_Vinegarroon	125	1	15223:C,901:U,18255:U		
D	Lich	125	0	880:C,940:U		
D	Phorusrhacos	125	0	842:C,843:R		
D	Picolaton	125	1	11343:C		
D	Tulwar_Scorpion	125	0	897:C,896:U,1209:R		
D	Acrophies	126	0	924:U,1125:VR		
D	Ancient_Bat_Qufim	126	0	922:C,924:VR		
D	Atkorkamuy	126	1	2813:U,2816:U		
D	Banshee	126	0	825:C,940:U,4871:R,529:VR		
D	Clipper	126	0	936:C,4400:R,881:VR		
D	Dancing_Weapon	126	0	16631:R		
D	Dark_Bats	126	0	922:C		
D	Dosetsu_Tree	126	1	17814:C		
D	Giant_Ascetic	126	0	1538:VR		
D	Giant_Hunter	126	0	1199:R,1604:U,1605:U		
D	Giant_Ranger	126	0	1538:VR,1604:U,1605:U		
D	Giant_Trapper	126	0	1538:VR		
D	Glow_Bat	126	0	922:C,924:VR		
D	Goblin_Bounty_Hunter	126	0	508:R,507:VR		
D	Greater_Pugil_QI	126	0	868:U,4484:R		
D	Greater_Pugil_fished	126	0	868:R,4484:VR		
D	Hunting_Chief	126	0	1604:U,1605:U		
D	Kraken	126	0	888:C,4484:VR		
D	Kraken_fished_NM	126	1	888:C,4484:R,1726:R,770:VR		
D	Land_Worm_Qufim	126	0	768:C,640:U,642:R,736:VR		
D	Light_Elemental	126	0	4110:A,4110:C,4110:C		
D	Qoofim	126	1	16033:C		
D	Sea_Bishop	126	0	888:C,4484:R,770:VR		
D	Seeker_Bats_KT_RP_Qufim	126	0	922:C		
D	Slippery_Sucker	126	1	16023:C		
D	Thunder_Elemental	126	0	4108:A,4108:C,4108:C		
D	Trickster_Kinetix	126	1	16657:C		
D	Wight_blm	126	0	880:C,4872:VR		
D	Wight_war	126	0	880:C,4872:VR		
D	Behemoth	127	1	860:VC,860:VC,3342:R		
D	Bhuta	127	0	825:C,940:R,529:VR		
D	Greater_Gayla	127	0	922:C,891:C,891:C,924:VR		
D	King_Behemoth	127	1	860:A,860:C,6416:R,883:A,831:VC,883:C,1527:VC		
D	Lesser_Gaylas	127	0	922:C,891:C,891:C		
D	Light_Elemental	127	0	4110:A,4110:C,4110:C		
D	Lost_Soul_blm	127	0	880:C,4860:VR		
D	Lost_Soul_war	127	0	880:C,4860:VR		
D	Master_Coeurl	127	0	4377:C,863:U,927:VC		
D	Thunder_Elemental	127	0	4108:A,4108:C,4108:C		
D	Adamantoise	128	1	646:A,646:VC,646:C,646:C,12361:U,13794:R,3344:R		
D	Air_Elemental	128	0	4106:A,4106:C,4106:C		
D	Aspidochelone	128	1	646:A,646:VC,646:C,646:C,908:C,1525:VC,12361:U,13794:R		
D	Fire_Elemental	128	0	4104:A,4104:C,4104:C		
D	Peryton	128	0	842:C,843:R		
D	Valley_Manticore	128	0	1163:C,1116:U,1123:R		
D	Velociraptor	128	0	853:U		
D	Lambton_Worm	129	0	11285:VC,16275:VC,16344:VC,17751:VC,909:C,901:C,836:C		
D	Serket	129	1	4175:VR,4173:VR,11287:VC,19213:VC,12348:VR,13552:VR,16767:VR,901:VR		
D	Air_Elemental	130	0	4106:A,4106:C,4106:C		
D	Byakko	130	1	1406:A,18163:A,1406:C,18198:C,722:U,837:U,860:U,860:U,12818:C,658:VR,1311:VR		
D	Dark_Elemental	130	0	4111:A,4111:C,4111:C		
D	Despot	130	1	1422:A,1442:VC,1422:C,18044:U		
D	Earth_Elemental	130	0	4107:A,4107:C,4107:C		
D	Fire_Elemental	130	0	4104:A,4104:C,4104:C		
D	Flamingo	130	0	847:C,4570:U,1058:R		
D	Genbu	130	1	1404:A,18161:A,1404:C,12296:C,12434:C,1110:VR,901:C,908:U,1311:U,655:R,722:VR		
D	Groundskeeper	130	0	914:U,1165:R,1058:VR		
D	Ice_Elemental	130	0	4105:A,4105:C,4105:C		
D	Light_Elemental	130	0	4110:A,4110:C,4110:C		
D	Mimic	130	1	1058:A		
D	Seiryu	130	1	1405:A,1405:C,18162:A,17659:C,12690:C,903:U,1133:U,4272:U,836:VR,837:VR,4486:VR		
D	Sprinkler	130	0	1430:U,954:C,914:U,1058:R		
D	Suzaku	130	1	1407:A,1407:C,18164:A,12946:C,18043:C,836:U,747:R,831:R,901:VR,1110:U,1313:C,1313:U,1313:U		
D	Thunder_Elemental	130	0	4108:A,4108:C,4108:C		
D	Water_Elemental	130	0	4109:A,4109:C,4109:C		
D	Adamastor	132	1	11558:C	1482	
D	Akash	132	1	2490:VR		
D	Angler_Tiger	132	0	2893:U,884:U,861:U		
D	Baba_Yaga	132	1	11745:C	1486	
D	Bathyal_Gigas	132	0	2894:U,497:U,499:R		
D	Black_Merino	132	0	2891:U,878:U,5571:U		
D	Brae_Opo-Opo	132	0	4468:U,4412:R,17296:C,2490:U		
D	Briareus	132	1	11519:A,2929:A,2929:VC,16379:VC,3228:VC,3226:R,2498:R	1480	1280
D	Brooder	132	1	11552:C,14085:R		
D	Cankercap	132	0	2901:U,5680:U		
D	Carabosse	132	1	11512:A,2930:A,2930:VC,16428:VC,3229:VC,3227:R,15427:R	1481	1282
D	Chasmic_Hornet	132	1	2936:A,2936:VC,11549:C,11599:R	1421	
D	Crapaudy	132	0	2490:SR		
D	Crepuscule_Puk	132	0	2899:U,5569:C,2148:C		
D	Demersal_Gigas	132	0	2896:U,497:U,499:R		
D	Dozing_Dorian	132	1	11559:C		1286
D	Ephemeral_Clionid	132	0	2890:R,2888:VR		
D	Ephemeral_Clionid_Large	132	0	2890:R,2888:VR		
D	Ephemeral_Clionid_Small	132	0	2890:R,2888:VR		
D	Ephemeral_Clionid_XLarge	132	0	2890:R,2888:VR		
D	Ephemeral_Limule	132	0	2889:R,2888:VR		
D	Ephemeral_Limule_Large	132	0	2889:R,2888:VR		
D	Ephemeral_Limule_Small	132	0	2889:R,2888:VR		
D	Ephemeral_Limule_XLarge	132	0	2889:R,2888:VR		
D	Farfadet	132	0	2898:U,2874:U		
D	Geier	132	0	847:U,4570:R,2490:VR		
D	Gigadaphnia	132	0	2889:R,2888:VR		
D	Gigadaphnia_HI	132	0	2889:R,2888:VR		
D	Grandgousier	132	1	11742:C	1484	
D	Great_Wasp	132	0	912:C,4370:U,846:R,925:VR,2490:VR		
D	Hadal_Gigas	132	0	2895:U,497:U,499:R		
D	Hadhayosh	132	1	15474:A,12920:VC,14060:R,883:U,3227:VC,3228:U		1279
D	Hammering_Ram	132	0	2892:U,895:VC,859:A,531:R,895:C,859:VC,859:VC,859:C,859:C,859:C		
D	Irate_Sheep	132	0	505:U,4372:U,882:U,2490:VR		
D	Irrlicht	132	1	15060:VC,11736:R		
D	Karkinos	132	1	11515:A,11732:VC,3227:VC,3228:VC,16540:R		1281
D	Keesha_Poppo	132	1	2941:A,2941:VC,12999:C,11602:R		
D	La_Theine_Liege	132	1	11562:C	1485	
D	Lugarhoo	132	1	11418:C		1285
D	Luison	132	0	2902:U,2521:R		
D	Mangy-tailed_Marvin	132	1	2935:A,2935:VC,11638:VC,11554:R	1412	
D	Meditator	132	1	2490:VR		
D	Megamaw_Mikey	132	1	2942:A,2942:VC,18961:C,11738:R		1287
D	Megantereon	132	1	16381:C	1479	1288
D	Nahn	132	1	16488:VC,11600:R	1487	
D	Nguruvilu	132	1	11420:C		
D	Ovni	132	1	11734:A,14365:C,3226:VC,3229:VC,11728:R,1788:R	1380	1284
D	Pantagruel	132	1	11606:C	1483	
D	Pasture_Funguar	132	0	4374:U,4373:U,4375:U,2490:VR		
D	Piasa	132	1	12320:C,11601:R		
D	Plateau_Glider	132	0	2897:U,846:R		
D	Plateau_Hare	132	0	856:U,4358:C,2490:VR		
D	Poroggo_Dom_Juan	132	1	19324:A,11608:C		
D	Poroggo_Seducteur	132	0	2900:U		
D	Psychopomp	132	0	2490:VR		
D	Rock_Grinder	132	0	768:U,642:R,736:VR,738:SR,2490:VR		
D	Ruminator	132	1	11510:A,15020:VC,19282:R,3226:U,3229:U		1283
D	Sentinel_Crab	132	0	4400:C,16188:U,881:R		
D	Toppling_Tuber	132	1	11744:C		
D	Trudging_Thomas	132	1	11557:C	1478	
D	Veld_Clionid	132	0	2890:R,2888:VR		
D	Veld_Clionid_HI	132	0	2890:R,2888:VR		
D	Adamantking_Effigy	134	0	4248:R,1474:U,749:R,1470:R,748:VR,1455:VR		
D	Angra_Mainyu	134	1	3424:A,3493:R		
D	Arch_Angra_Mainyu	134	1	3493:C,11919:C,18623:C,19763:C		
D	Ascetox_Ratgums	134	1	3357:VC,1470:VR,1520:VR,3493:R		
D	Avatar_Icon	134	0	4248:R,1474:U,749:R,1470:R,748:VR,1449:VR		
D	BeZhe_Keeprazer	134	1	3357:VC,1469:VR,1470:VR,1521:VR,3493:R,1456:VR		
D	Bhuu_Wjato_the_Firepool	134	1	3357:VC,1466:VR,1464:VR,1518:VR,3493:R,1450:VR		
D	Bordox_Kittyback	134	1	3357:VC,1470:VR,1520:VR,3493:R		
D	Brewnix_Bittypupils	134	1	3357:VC,1470:VR,1520:VR,3493:R		
D	Caa_Xaza_the_Madpiercer	134	1	3357:VC,1466:VR,1464:VR,1518:VR,3493:R,1450:VR		
D	Cavanneche	134	1	3428:A,11821:C,3493:C		
D	Cobraclaw_Buchzvotch	134	1	3357:VC,1516:VR,1517:VR,1519:VR,3493:R,1453:VR		
D	DeBho_Pyrohand	134	1	3357:VC,1469:VR,1470:VR,1521:VR,3493:R,1456:VR		
D	Deathcaller_Bidfbid	134	1	3357:VC,1516:VR,1517:VR,1519:VR,3493:R,1453:VR		
D	Drakefeast_Wubmfub	134	1	3357:VC,1516:VR,1517:VR,1519:VR,3493:R,1453:VR		
D	Draklix_Scalecrust	134	1	3357:VC,1470:VR,1520:VR,3493:R		
D	Droprix_Granitepalms	134	1	3357:VC,1470:VR,1520:VR,3493:R		
D	Elvaanlopper_Grokdok	134	1	3357:VC,1516:VR,1517:VR,1519:VR,3493:R,1453:VR		
D	Foo_Peku_the_Bloodcloak	134	1	3357:VC,1466:VR,1464:VR,1518:VR,3493:R,1450:VR		
D	GaFho_Venomtouch	134	1	3357:VC,1469:VR,1470:VR,1521:VR,3493:R,1456:VR		
D	Galkarider_Retzpratz	134	1	3357:VC,1516:VR,1517:VR,1519:VR,3493:R,1453:VR		
D	Gibberox_Pimplebeak	134	1	3357:VC,1470:VR,1520:VR,3493:R		
D	GoTyo_Magenapper	134	1	3357:VC,1469:VR,1470:VR,1521:VR,3493:R,1456:VR		
D	Goblin_Replica	134	0	4248:R,1474:U,749:R,1470:R,748:VR		
D	GuKhu_Dukesniper	134	1	3357:VC,1469:VR,1470:VR,1521:VR,3493:R,1456:VR		
D	GuNha_Wallstormer	134	1	3357:VC,1469:VR,1470:VR,1521:VR,3493:R,1456:VR		
D	Guu_Waji_the_Preacher	134	1	3357:VC,1466:VR,1464:VR,1518:VR,3493:R,1450:VR		
D	Heavymail_Djidzbad	134	1	3357:VC,1516:VR,1517:VR,1519:VR,3493:R,1453:VR		
D	Hee_Mida_the_Meticulous	134	1	3357:VC,1466:VR,1464:VR,1518:VR,3493:R,1450:VR		
D	Hitaume	134	1	3427:A,11918:C,3493:C		
D	Humegutter_Adzjbadj	134	1	3357:VC,1516:VR,1517:VR,1519:VR,3493:R,1453:VR		
D	Hydra_Bard	134	0	3360:R,3493:R		
D	Hydra_Bard_HI	134	0	3360:R,3398:R,3493:U		
D	Hydra_Beastmaster	134	0	3363:R,3493:VR		
D	Hydra_Beastmaster_HI	134	0	3363:R,3397:R,3493:U		
D	Hydra_Black_Mage	134	0	3360:R,3493:R		
D	Hydra_Black_Mage_HI	134	0	3360:R,3396:R,3493:U		
D	Hydra_Dark_Knight	134	0	3362:R,3493:VR		
D	Hydra_Dark_Knight_HI	134	0	3362:R,3397:R,3493:U		
D	Hydra_Dragoon	134	0	3363:R,3493:VR		
D	Hydra_Dragoon_HI	134	0	3363:R,3399:R,3493:U		
D	Hydra_Monk	134	0	3361:R,3493:R		
D	Hydra_Monk_HI	134	0	3361:R,3398:R,3493:U		
D	Hydra_Ninja	134	0	3361:R,3493:R		
D	Hydra_Ninja_HI	134	0	3361:R,3398:R,3493:U		
D	Hydra_Paladin	134	0	3359:R,3493:R		
D	Hydra_Paladin_HI	134	0	3359:R,3396:R,3493:U		
D	Hydra_Ranger	134	0	3362:R,3493:VR		
D	Hydra_Ranger_HI	134	0	3362:R,3396:R,3493:U		
D	Hydra_Red_Mage	134	0	3359:R,3493:R		
D	Hydra_Red_Mage_HI	134	0	3359:R,3397:R,3493:U		
D	Hydra_Samurai	134	0	3362:R,3493:VR		
D	Hydra_Samurai_HI	134	0	3362:R,3397:R,3493:U		
D	Hydra_Summoner	134	0	3363:R,3493:VR		
D	Hydra_Summoner_HI	134	0	3363:R,3396:R,3493:U		
D	Hydra_Thief	134	0	3361:R,3493:R		
D	Hydra_Thief_HI	134	0	3361:R,3399:R,3493:U		
D	Hydra_Warrior	134	0	3359:R,3493:R		
D	Hydra_Warrior_HI	134	0	3359:R,3398:R,3493:U		
D	Hydra_White_Mage	134	0	3360:R,3493:R		
D	Hydra_White_Mage_HI	134	0	3360:R,3399:R,3493:U		
D	Jeunoraider_Gepkzip	134	1	3357:VC,1516:VR,1517:VR,1519:VR,3493:R,1453:VR		
D	JiFhu_Infiltrator	134	1	3357:VC,1469:VR,1470:VR,1521:VR,3493:R,1456:VR		
D	JiKhu_Towercleaver	134	1	3357:VC,1469:VR,1470:VR,1521:VR,3493:R,1456:VR		
D	Knii_Hoqo_the_Bisector	134	1	3357:VC,1466:VR,1464:VR,1518:VR,3493:R,1450:VR		
D	Koo_Saxu_the_Everfast	134	1	3357:VC,1466:VR,1464:VR,1518:VR,3493:R,1450:VR		
D	Kuu_Xuka_the_Nimble	134	1	3357:VC,1466:VR,1464:VR,1518:VR,3493:R,1450:VR		
D	Lockbuster_Zapdjipp	134	1	3357:VC,1516:VR,1517:VR,1519:VR,3493:R,1453:VR		
D	Maa_Zaua_the_Wyrmkeeper	134	1	3357:VC,1466:VR,1464:VR,1518:VR,3493:R,1450:VR		
D	MiRhe_Whisperblade	134	1	3357:VC,1469:VR,1470:VR,1521:VR,3493:R,1456:VR		
D	Mithraslaver_Debhabob	134	1	3357:VC,1516:VR,1517:VR,1519:VR,3493:R,1453:VR		
D	Moltenox_Stubthumbs	134	1	3357:VC,1470:VR,1520:VR,3493:R		
D	Morblox_Chubbychin	134	1	3357:VC,1470:VR,1520:VR,3493:R		
D	MuGha_Legionkiller	134	1	3357:VC,1469:VR,1470:VR,1521:VR,3493:R,1456:VR		
D	NaHya_Floodmaker	134	1	3357:VC,1469:VR,1470:VR,1521:VR,3493:R,1456:VR		
D	Nee_Huxa_the_Judgmental	134	1	3357:VC,1466:VR,1464:VR,1518:VR,3493:R,1450:VR		
D	NuBhi_Spiraleye	134	1	3357:VC,1469:VR,1470:VR,1521:VR,3493:R,1456:VR		
D	Pignonpausard	134	1	3426:A,11820:C,3493:C		
D	Puu_Timu_the_Phantasmal	134	1	3357:VC,1466:VR,1464:VR,1518:VR,3493:R,1450:VR		
D	Routsix_Rubbertendon	134	1	3357:VC,1470:VR,1520:VR,3493:R		
D	Ruffbix_Jumbolobes	134	1	3357:VC,1470:VR,1520:VR,3493:R		
D	Ryy_Qihi_the_Idolrobber	134	1	3357:VC,1466:VR,1464:VR,1518:VR,3493:R,1450:VR		
D	Serjeant_Tombstone	134	0	4248:R,1474:U,749:R,1470:R,748:VR,1452:VR		
D	Shisox_Widebrow	134	1	3357:VC,1470:VR,1520:VR,3493:R		
D	Skinmask_Ugghfogg	134	1	3357:VC,1516:VR,1517:VR,1519:VR,3493:R,1453:VR		
D	Slinkix_Trufflesniff	134	1	3357:VC,1470:VR,1520:VR,3493:R		
D	SoGho_Adderhandler	134	1	3357:VC,1469:VR,1470:VR,1521:VR,3493:R,1456:VR		
D	SoZho_Metalbender	134	1	3357:VC,1469:VR,1470:VR,1521:VR,3493:R,1456:VR		
D	Soo_Jopo_the_Fiendking	134	1	3357:VC,1466:VR,1464:VR,1518:VR,3493:R,1450:VR		
D	Spinalsucker_Galflmall	134	1	3357:VC,1516:VR,1517:VR,1519:VR,3493:R,1453:VR		
D	Swypestix_Tigershins	134	1	3357:VC,1470:VR,1520:VR,3493:R		
D	TaHyu_Gallanthunter	134	1	3357:VC,1469:VR,1470:VR,1521:VR,3493:R,1456:VR		
D	Taquede	134	1	3425:A,11456:C,3493:C		
D	Taruroaster_Biggsjig	134	1	3357:VC,1516:VR,1517:VR,1519:VR,3493:R,1453:VR		
D	Tocktix_Thinlids	134	1	3357:VC,1470:VR,1520:VR,3493:R		
D	Ultrasonic_Zeknajak	134	1	3357:VC,1516:VR,1517:VR,1519:VR,3493:R,1453:VR		
D	Vanguard_Alchemist	134	0	1470:VR,1520:VR,3493:VR		
D	Vanguard_Ambusher	134	0	1470:VR,1520:VR,3493:VR		
D	Vanguard_Amputator	134	0	1470:VR,1516:VR,1517:VR,1519:VR,3493:VR		
D	Vanguard_Armorer	134	0	1470:VR,1520:VR,3493:VR		
D	Vanguard_Assassin	134	0	1464:VR,1466:VR,1518:VR,3493:VR		
D	Vanguard_Backstabber	134	0	1470:VR,1516:VR,1517:VR,1519:VR,3493:VR		
D	Vanguard_Beasttender	134	0	1469:VR,1470:VR,1521:VR,3493:VR		
D	Vanguard_Bugler	134	0	1470:VR,1516:VR,1517:VR,1519:VR,3493:VR		
D	Vanguard_Chanter	134	0	1464:VR,1466:VR,1518:VR,3493:VR		
D	Vanguard_Constable	134	0	1469:VR,1470:VR,1521:VR,3493:VR		
D	Vanguard_Defender	134	0	1469:VR,1470:VR,1521:VR,3493:VR		
D	Vanguard_Dollmaster	134	0	1470:VR,1516:VR,1517:VR,1519:VR,3493:VR		
D	Vanguard_Dragontamer	134	0	1470:VR,1520:VR,3493:VR		
D	Vanguard_Drakekeeper	134	0	1469:VR,1470:VR,1521:VR,3493:VR		
D	Vanguard_Enchanter	134	0	1470:VR,1520:VR,3493:VR		
D	Vanguard_Exemplar	134	0	1464:VR,1466:VR,1518:VR,3493:VR		
D	Vanguard_Eye	134	1	4248:U		
D	Vanguard_Footsoldier	134	0	1470:VR,1516:VR,1517:VR,1519:VR,3493:VR		
D	Vanguard_Grappler	134	0	1470:VR,1516:VR,1517:VR,1519:VR,3493:VR		
D	Vanguard_Gutslasher	134	0	1470:VR,1516:VR,1517:VR,1519:VR,3493:VR		
D	Vanguard_Hatamoto	134	0	1469:VR,1470:VR,1521:VR,3493:VR		
D	Vanguard_Hawker	134	0	1470:VR,1516:VR,1517:VR,1519:VR,3493:VR		
D	Vanguard_Hitman	134	0	1470:VR,1520:VR,3493:VR		
D	Vanguard_Impaler	134	0	1470:VR,1516:VR,1517:VR,1519:VR,3493:VR		
D	Vanguard_Inciter	134	0	1464:VR,1466:VR,1518:VR,3493:VR		
D	Vanguard_Kusa	134	0	1469:VR,1470:VR,1521:VR,3493:VR		
D	Vanguard_Liberator	134	0	1464:VR,1466:VR,1518:VR,3493:VR		
D	Vanguard_Maestro	134	0	1470:VR,1520:VR,3493:VR		
D	Vanguard_Mason	134	0	1469:VR,1470:VR,1521:VR,3493:VR		
D	Vanguard_Mesmerizer	134	0	1470:VR,1516:VR,1517:VR,1519:VR,3493:VR		
D	Vanguard_Militant	134	0	1469:VR,1470:VR,1521:VR,3493:VR		
D	Vanguard_Minstrel	134	0	1469:VR,1470:VR,1521:VR,3493:VR		
D	Vanguard_Neckchopper	134	0	1470:VR,1516:VR,1517:VR,1519:VR,3493:VR		
D	Vanguard_Necromancer	134	0	1470:VR,1520:VR,3493:VR		
D	Vanguard_Ogresoother	134	0	1464:VR,1466:VR,1518:VR,3493:VR		
D	Vanguard_Oracle	134	0	1464:VR,1466:VR,1518:VR,3493:VR		
D	Vanguard_Partisan	134	0	1464:VR,1466:VR,1518:VR,3493:VR		
D	Vanguard_Pathfinder	134	0	1470:VR,1520:VR,3493:VR		
D	Vanguard_Persecutor	134	0	1464:VR,1466:VR,1518:VR,3493:VR		
D	Vanguard_Pillager	134	0	1470:VR,1516:VR,1517:VR,1519:VR,3493:VR		
D	Vanguard_Pitfighter	134	0	1470:VR,1520:VR,3493:VR		
D	Vanguard_Predator	134	0	1470:VR,1516:VR,1517:VR,1519:VR,3493:VR		
D	Vanguard_Prelate	134	0	1464:VR,1466:VR,1518:VR,3493:VR		
D	Vanguard_Priest	134	0	1464:VR,1466:VR,1518:VR,3493:VR		
D	Vanguard_Protector	134	0	1469:VR,1470:VR,1521:VR,3493:VR		
D	Vanguard_Purloiner	134	0	1469:VR,1470:VR,1521:VR,3493:VR		
D	Vanguard_Ronin	134	0	1470:VR,1520:VR,3493:VR		
D	Vanguard_Salvager	134	0	1464:VR,1466:VR,1518:VR,3493:VR		
D	Vanguard_Sentinel	134	0	1464:VR,1466:VR,1518:VR,3493:VR		
D	Vanguard_Shaman	134	0	1470:VR,1520:VR,3493:VR		
D	Vanguard_Skirmisher	134	0	1464:VR,1466:VR,1518:VR,3493:VR		
D	Vanguard_Smithy	134	0	1470:VR,1520:VR,3493:VR		
D	Vanguard_Thaumaturge	134	0	1469:VR,1470:VR,1521:VR,3493:VR		
D	Vanguard_Tinkerer	134	0	1470:VR,1520:VR,3493:VR		
D	Vanguard_Trooper	134	0	1470:VR,1516:VR,1517:VR,1519:VR,3493:VR		
D	Vanguard_Undertaker	134	0	1469:VR,1470:VR,1521:VR,3493:VR		
D	Vanguard_Vexer	134	0	1470:VR,1516:VR,1517:VR,1519:VR,3493:VR		
D	Vanguard_Vigilante	134	0	1469:VR,1470:VR,1521:VR,3493:VR		
D	Vanguard_Vindicator	134	0	1469:VR,1470:VR,1521:VR,3493:VR		
D	Vanguard_Visionary	134	0	1464:VR,1466:VR,1518:VR,3493:VR		
D	Vanguard_Welldigger	134	0	1470:VR,1520:VR,3493:VR		
D	Whistrix_Toadthroat	134	1	3357:VC,1470:VR,1520:VR,3493:R		
D	Wraithdancer_Gidbnod	134	1	3357:VC,1516:VR,1517:VR,1519:VR,3493:R,1453:VR		
D	Xaa_Chau_the_Roctalon	134	1	3357:VC,1466:VR,1464:VR,1518:VR,3493:R,1450:VR		
D	Xhoo_Fuza_the_Sublime	134	1	3357:VC,1466:VR,1464:VR,1518:VR,3493:R,1450:VR		
D	Adamantking_Effigy	135	0	4248:R,1474:U,749:R,1470:R,748:VR,1455:VR		
D	Animated_Claymore	135	1	1574:A		
D	Animated_Dagger	135	1	1572:A		
D	Animated_Great_Axe	135	1	1576:A		
D	Animated_Gun	135	1	1585:A		
D	Animated_Hammer	135	1	1581:A		
D	Animated_Horn	135	1	1584:A		
D	Animated_Knuckles	135	1	1571:A		
D	Animated_Kunai	135	1	1579:A		
D	Animated_Longbow	135	1	1583:A		
D	Animated_Longsword	135	1	1573:A		
D	Animated_Scythe	135	1	1577:A		
D	Animated_Shield	135	1	1822:A		
D	Animated_Spear	135	1	1578:A		
D	Animated_Staff	135	1	1582:A		
D	Animated_Tabar	135	1	1575:A		
D	Animated_Tachi	135	1	1580:A		
D	Arch_Dynamis_Lord	135	1	3502:A,3502:R,10975:C,11674:C,3494:C		
D	Avatar_Icon	135	0	4248:R,1474:U,749:R,1470:R,748:VR,1449:VR		
D	Baron_Avnas	135	1	3432:A,11673:C,3494:C		
D	Count_Haagenti	135	1	3433:A,19765:C,3494:C		
D	Count_Raum	135	1	4249:A,3358:VC,3494:R,15107:C		
D	Count_Vine	135	1	4249:A,3358:VC,3494:R,15083:C		
D	Count_Zaebos	135	1	4249:A,3358:VC,3494:R,15087:C		
D	Duke_Berith	135	1	4249:A,3358:VC,3494:R,15076:C		
D	Duke_Gomory	135	1	4249:A,3358:VC,3494:R,15073:C		
D	Duke_Haures	135	1	3430:A,11777:C,3494:C		
D	Duke_Scox	135	1	4249:A,3358:VC,15079:C,3494:R		
D	Dynamis_Lord	135	1	3429:A,13658:C,14646:U,3494:R		
D	Goblin_Replica	135	0	4248:R,1474:U,749:R,1470:R,748:VR		
D	Kindred_Bard	135	0	3494:R		
D	Kindred_Bard_HI	135	0	3401:R,3494:U		
D	Kindred_Beastmaster	135	0	3494:R		
D	Kindred_Beastmaster_HI	135	0	3403:R,3494:U		
D	Kindred_Black_Mage	135	0	3494:R		
D	Kindred_Black_Mage_HI	135	0	3403:R,3494:U		
D	Kindred_Dark_Knight	135	0	3494:R		
D	Kindred_Dark_Knight_HI	135	0	3400:R,3494:U		
D	Kindred_Dragoon	135	0	3494:R		
D	Kindred_Dragoon_HI	135	0	3402:R,3494:U		
D	Kindred_Monk	135	0	3494:R		
D	Kindred_Monk_HI	135	0	3402:R,3494:U		
D	Kindred_Ninja	135	0	3494:R		
D	Kindred_Ninja_HI	135	0	3401:R,3494:U		
D	Kindred_Paladin	135	0	3494:R		
D	Kindred_Paladin_HI	135	0	3403:R,3494:U		
D	Kindred_Ranger	135	0	3494:R		
D	Kindred_Ranger_HI	135	0	3403:R,3494:U		
D	Kindred_Red_Mage	135	0	3494:R		
D	Kindred_Red_Mage_HI	135	0	3400:R,3494:U		
D	Kindred_Samurai	135	0	3494:R		
D	Kindred_Samurai_HI	135	0	3400:R,3494:U		
D	Kindred_Summoner	135	0	3494:R		
D	Kindred_Summoner_HI	135	0	3401:R,3494:U		
D	Kindred_Thief	135	0	3494:R		
D	Kindred_Thief_HI	135	0	3402:R,3494:U		
D	Kindred_Warrior	135	0	3494:R		
D	Kindred_Warrior_HI	135	0	3401:R,3494:U		
D	Kindred_White_Mage	135	0	3494:R		
D	Kindred_White_Mage_HI	135	0	3402:R,3494:U		
D	King_Zagan	135	1	4249:A,3358:VC,15085:C		
D	Marquis_Andras	135	1	4249:A,3358:VC,3494:R,15110:C		
D	Marquis_Caim	135	1	3431:A,19764:C,3494:C		
D	Marquis_Cimeries	135	1	4249:A,3358:VC,3494:R,15097:C		
D	Marquis_Decarabia	135	1	4249:A,3358:VC,3494:R,15126:C		
D	Marquis_Gamygyn	135	1	4249:A,3358:VC,3494:R,15114:C		
D	Marquis_Nebiros	135	1	4249:A,3358:VC,3494:R,15086:C		
D	Marquis_Orias	135	1	4249:A,3358:VC,3494:R,15075:C		
D	Marquis_Sabnak	135	1	4249:A,3358:VC,15093:C,3494:R		
D	Prince_Seere	135	1	4249:A,3358:VC,15104:C,3494:R		
D	Satellite_Claymores	135	1	3367:U		
D	Satellite_Daggers	135	1	3365:U		
D	Satellite_Great_Axes	135	1	3369:U		
D	Satellite_Guns	135	1	3377:U		
D	Satellite_Hammers	135	1	3374:U		
D	Satellite_Horns	135	1	3378:U		
D	Satellite_Knuckles	135	1	3364:U		
D	Satellite_Kunai	135	1	3372:U		
D	Satellite_Longbows	135	1	3376:U		
D	Satellite_Longswords	135	1	3366:U		
D	Satellite_Scythes	135	1	3370:U		
D	Satellite_Shield	135	1	3379:U		
D	Satellite_Spears	135	1	3371:U		
D	Satellite_Staves	135	1	3375:U		
D	Satellite_Tabars	135	1	3368:U		
D	Satellite_Tachi	135	1	3373:U		
D	Serjeant_Tombstone	135	0	4248:R,1474:U,749:R,1470:R,748:VR,1452:VR		
D	Vanguard_Dragon	135	0	4249:A,1589:C		
D	Vanguard_Eye	135	1	4248:U		
D	Amphiptere	136	1	2750:VC,2752:VR,2753:VR		
D	Angler_Crab	136	0	936:C,4400:VR		
D	Came-cruse	136	1	2819:U,2822:U		
D	Dark_Elemental	136	0	4111:A,4111:C,4111:C		
D	Dryptotaur	136	0	1620:U,1621:R		
D	Ekimmu	136	0	825:C,529:VR		
D	Erebus	136	1	11587:U		
D	Feuerunke	136	1	16056:U		
D	Fulminator	136	0	2549:VC,18729:C		
D	Gargouille	136	0	2747:VR,2748:C,2749:U,2823:R		
D	Gawper	136	0	921:C,557:U,935:R		
D	Gigas_Cleaver	136	0	2824:R,2652:U,2653:VR		
D	Gigas_Flesher	136	0	2652:U,2653:R		
D	Gigas_Pelter	136	0	2824:R,2652:U,2653:VR		
D	Gigas_Pounder	136	0	2824:R,2652:U,2653:VR		
D	Glacial_Imp	136	0	2163:C,2157:R		
D	GrandGoule	136	1	18453:U		
D	Ice_Elemental	136	0	4105:A,4105:C,4105:C		
D	Icefang_Tiger	136	0	2518:U,5668:R		
D	Lord_Ruthven	136	1	2883:VC,2883:VC,11628:U,15953:U,2877:C		
D	Ruszor	136	0	5755:C,2755:U,2754:U		
D	Ruszor_Large	136	0	5755:C,2755:U,2754:U		
D	Scylla	136	1	2810:A,2755:VC,2755:VC,2824:VC,2824:VC,1311:U,1312:R,19126:U		
D	Thawed_Bones_blm	136	0	880:C		
D	Thawed_Bones_war	136	0	880:C		
D	Yilbegan	136	1	19248:U,11629:R,11633:R,14162:U,2878:C		
D	Adjudicator_Demon	137	0	902:U,2825:R,886:R,4897:VR		
D	Berserker_Demon	137	0	902:U,2825:R,886:R		
D	Caracal	137	0	2512:C,5667:U		
D	Dark_Elemental	137	0	4111:A,4111:C,4111:C		
D	Demon_Befouler	137	0	902:U,2825:VR		
D	Demon_Justiciar	137	0	902:U,2825:VR		
D	Demon_Magus	137	0	902:U,2825:VR		
D	Demon_Warrior	137	0	902:U,2825:VR		
D	Dire_Gargouille	137	0	2747:VR,2748:C,2749:U,2823:R		
D	Eclipse_Demon	137	0	2825:R,902:U,886:R,4875:VR		
D	Erebus	137	1	11587:U		
D	Feuerunke	137	1	16056:U		
D	Fusty_Gnole	137	0	2521:U		
D	Gidim	137	0	825:C,529:VR		
D	Gigas_Flogger	137	0	2652:U,2653:R		
D	Gigas_Hurler	137	0	2652:U,2653:R		
D	Gigas_Lopper	137	0	2824:R,2652:U,2653:VR		
D	Gigas_Slugger	137	0	2824:R,2652:U,2653:VR		
D	Gorgotaur	137	0	1620:U,1621:R		
D	Graoully	137	1	17766:U		
D	Greater_Amphiptere	137	1	2750:C,2750:U,2750:U,2752:VR,2753:VR		
D	Harum-scarum	137	0	2549:VC,18729:C		
D	Ice_Elemental	137	0	4105:A,4105:C,4105:C		
D	Inferno_Demon	137	0	902:U,886:R,2825:R,4754:R,4783:R,4784:VR,4755:VR,4812:SR		
D	Lord_Ruthven	137	1	2883:VC,2883:VC,11628:U,15953:U,2877:C		
D	Prince_Orobas	137	1	19161:U		
D	Ruly_Imp	137	0	2163:C,2157:R		
D	Savage_Ruszor	137	0	5755:C,2755:U,2754:U		
D	Savage_Ruszor_Large	137	0	5755:C,2755:U,2754:U		
D	Snow_Wight_blm	137	0	880:C		
D	Snow_Wight_war	137	0	880:C		
D	Tarbotaur	137	0	1620:U,1621:R		
D	Tikbalang	137	1	18609:U		
D	Yilbegan	137	1	19248:U,11629:R,11633:R,14162:U,2878:C		
D	Zirnitra	137	1	2810:A,2810:C,2750:VC,2750:VC,2823:VC,2823:VC,2823:VC,647:C,19236:C		
D	Adaman_Quadav_past	138	0	2504:R,2505:R		
D	Ancient_Quadav_past	138	0	2504:R,2505:R		
D	Dark_Elemental	138	0	4111:A,4111:C,4111:C		
D	Deathwreaker_Demon	138	0	902:U,2825:R,886:R		
D	Demon_Befouler	138	0	902:U,2825:VR		
D	Demon_Condemner	138	0	902:U,2825:VR		
D	Demon_Condemner_Large	138	0	902:U,2825:VR		
D	Demon_Corrupter	138	0	902:U,2825:VR		
D	Demon_Corrupter_Large	138	0	902:U,2825:VR		
D	Demon_Entomber	138	0	902:U,2825:VR		
D	Demon_Entomber_Large	138	0	902:U,2825:VR		
D	Demon_Justiciar	138	0	902:U,2825:VR		
D	Demon_Magus	138	0	902:U,2825:VR		
D	Demon_Suppressor	138	0	902:U,2825:VR		
D	Demon_Suppressor_Large	138	0	902:U,2825:VR		
D	Demon_Warrior	138	0	902:U,2825:VR		
D	Dire_Gargouille	138	0	2747:VR,2748:C,2749:U,2823:R		
D	Doom_Lens_CZBS	138	0	921:C,557:U,935:R		
D	Errand_Imp	138	0	2163:C,2157:R		
D	Foredoomer_Demon	138	0	902:U,2825:R,886:R		
D	Gold_Quadav_CZBS	138	0	2504:R,2505:R		
D	Ice_Elemental	138	0	4105:A,4105:C,4105:C		
D	Icefall	138	0	17306:C,17306:U		
D	Iron_Quadav_CZBS	138	0	2504:R,2505:R		
D	Magnes_Quadav_CZBS	138	0	4862:R,4866:R,2525:R		
D	Ogler	138	0	921:C,557:U,935:R		
D	Orcish_Champion_CZBS	138	0	2525:U		
D	Orcish_Dragonbrander_CZB	138	0	2525:U		
D	Orcish_Protector_CZBS	138	0	2525:U		
D	Orcish_Veteran_CZBS	138	0	2510:U		
D	Orcish_Warlord_CZBS	138	0	2525:U		
D	Soulsearer_Demon	138	0	902:U,886:R,2825:R,4754:R,4783:R,4784:VR,4755:VR,4812:SR		
D	Star_Ruby_Quadav_CZBS	138	0	2531:U		
D	Woebringer_Demon	138	0	902:U,2825:R,886:R		
D	Yagudo_Chanter_past	138	0	5022:U,5072:R		
D	Yagudo_Eradicator_past	138	0	2520:R		
D	Yagudo_High_Priest_past	138	0	2525:VC,841:C,841:C,841:U,841:U		
D	Yagudo_Knight_Templar	138	0	2520:R		
D	Yagudo_Prelate_past	138	0	4764:R,4765:VR,4793:R,4794:VR,4816:VR		
D	Yagudo_Sentinel_past	138	0	841:U,841:U,841:U,841:U,2525:R		
D	Cheiroptera_GO	140	0	922:C,924:VR		
D	Ghelsba_Pugil	140	0	868:U		
D	Orcish_Barricader	140	0	12342:R		
D	Orcish_Fodder	140	0	16656:U,12448:VR,12704:VR,12832:VR,12960:VR		
D	Orcish_Grappler	140	0	12448:VR,12832:VR,12960:VR,12704:VR		
D	Orcish_Grunt	140	0	12944:VR,12432:VR,12688:VR,12816:VR		
D	Orcish_Mesmerizer	140	0	4866:R,4862:R,12472:VR,12728:VR,12856:VR,12984:VR		
D	Orcish_Neckchopper	140	0	12944:VR,12432:VR,12688:VR,12816:VR		
D	Orcish_Stonechucker	140	0	12440:VR,12696:VR,12824:VR,12952:VR		
D	Orcish_Stonelauncher	140	0	17255:VR		
D	Orcish_Wallbreacher	140	0	16701:R		
D	Puffer_Pugil	140	0	868:U		
D	Pug_Pugil_fished	140	0	868:U		
D	Pugil_fished	140	0	868:U		
D	Spectacled_Bats_GO	140	0	922:C		
D	Toadstool	140	0	4374:C		
D	Watch_Lizard	140	0	926:C		
D	Chariotbuster_Byakzak	141	1	17708:A		
D	Cheiroptera_FG	141	0	922:C,924:VR		
D	Kegpaunch_Doshgnosh	141	1	11529:C		
D	Land_Pugil_fished	141	0	868:U		
D	Orcish_Cursemaker	141	0	1018:U,1024:R,12737:SR,12865:SR,12993:SR		
D	Orcish_Fighter	141	0	1662:C,1024:R,1528:R,12441:VR,12697:VR,12825:VR,12953:VR		
D	Orcish_Fodder	141	0	16656:U,12448:VR,12704:VR,12832:VR,12960:VR		
D	Orcish_Grappler	141	0	12448:VR,12832:VR,12960:VR,12704:VR		
D	Orcish_Grunt	141	0	12944:VR,12432:VR,12688:VR,12816:VR		
D	Orcish_Mesmerizer	141	0	4866:R,4862:R,12472:VR,12728:VR,12856:VR,12984:VR		
D	Orcish_Neckchopper	141	0	12944:VR,12432:VR,12688:VR,12816:VR		
D	Orcish_Serjeant	141	0	1024:R,530:R		
D	Orcish_Stonechucker	141	0	12440:VR,12696:VR,12824:VR,12952:VR		
D	Puffer_Pugil	141	0	868:U		
D	Pug_Pugil_fished	141	0	868:U		
D	Sentry_Lizard	141	0	926:U,852:VR		
D	Spectacled_Bats_FG	141	0	922:C		
D	Grotto_Bats	142	0	922:C		
D	Orcish_Cursemaker	142	0	1018:U,1024:R,12737:SR,12865:SR,12993:SR		
D	Orcish_Fighter	142	0	1662:C,2757:R,1024:R,1528:R,12441:VR,12697:VR,12825:VR,12953:VR		
D	Orcish_Grunt	142	0	2757:R,12944:VR,12432:VR,12688:VR,12816:VR		
D	Orcish_Neckchopper	142	0	2757:R,12944:VR,12432:VR,12688:VR,12816:VR		
D	Orcish_Serjeant	142	0	2757:R,1024:R,530:R		
D	Orcish_Stonechucker	142	0	2757:R,12440:VR,12696:VR,12824:VR,12952:VR		
D	Riding_Lizard	142	0	926:C,852:R		
D	Stealth_Bat	142	0	922:C,924:VR		
D	Amber_Quadav	143	0	4866:VR,4862:VR		
D	Amethyst_Quadav	143	0	596:C,4666:VR,4745:VR,4733:VR,4680:VR,12728:VR,12984:VR,12472:VR,12856:VR		
D	BeHya_Hundredwall	143	1	2841:C		
D	Brass_Quadav	143	0	17397:C,2758:R,1025:R,12833:VR,12449:VR,12961:VR,12705:VR		
D	Cave_Funguar	143	0	4374:VC		
D	Copper_Beetle	143	0	846:R,894:VR		
D	Copper_Quadav	143	0	1984:C,1025:R,1529:R,2758:R,12833:VR,12449:VR,12961:VR,12705:VR		
D	Coral_Crab	143	0	936:C,4400:VR		
D	Greater_Quadav	143	0	13116:C,2758:R		
D	Mine_Crab	143	0	936:C		
D	Mine_Scorpion	143	0	16783:R,897:VC,896:U		
D	NiGhu_Nestfender	143	1	1101:A		
D	Old_Quadav	143	0	1025:R,2758:R,1984:C,1984:R,12833:VR,12449:VR,12961:VR,12705:VR		
D	Onyx_Quadav	143	0	2758:R,12473:VR,12729:VR,12857:VR,12985:VR		
D	Pit_Hare	143	0	856:U,4358:C		
D	QuVho_Deathhurler	143	1	15052:C		
D	Rabid_Rat	143	0	856:U,4358:C		
D	Scimitar_Scorpion	143	0	1025:R,897:A,896:U,16783:R		
D	Stag_Crab	143	0	936:C,4400:R,881:VR		
D	Veteran_Quadav	143	0	2758:R,12432:VR,12688:VR,12816:VR,12944:VR		
D	Young_Quadav	143	0	12415:U,12448:VR,12704:VR,12832:VR,12960:VR		
D	Digger_Wasp_aggro	145	0	912:C,4370:U,846:R,925:VR		
D	Dirt_Eater	145	0	768:C,640:U,642:R,736:VR		
D	Earth_Eater	145	0	768:C,640:U,642:R,736:VR		
D	Eyy_Mon_the_Ironbreaker	145	1	16509:A		
D	Giant_Pugil	145	0	868:U		
D	Giddeus_Bee	145	0	912:C,4370:U,846:R,925:VR		
D	Giddeus_Pugil	145	0	868:U		
D	Hoo_Mjuu_the_Torrent	145	1	12798:C,4746:C,17132:R		
D	Land_Pugil_fished	145	0	868:U		
D	Puffer_Pugil	145	0	868:U		
D	Pug_Pugil_fished	145	0	868:U		
D	Pugil_fished	145	0	868:U		
D	Quu_Xijo_the_Illusory	145	1	2838:C		
D	Vuu_Puqu_the_Beguiler	145	1	4994:C		
D	Yagudo_Acolyte	145	0	498:C,4666:VR,4733:VR,4680:VR,4745:VR,12472:VR,12728:VR,12856:VR,12984:R		
D	Yagudo_Initiate	145	0	498:C,12448:VR,12704:VR,12832:VR,12960:VR		
D	Yagudo_Mendicant	145	0	2759:R,498:C,750:U,12736:VR,12864:VR,12992:VR		
D	Yagudo_Persecutor	145	0	2759:R,498:C,750:U,12456:VR,12712:VR,12840:VR,12968:VR		
D	Yagudo_Piper	145	0	2759:R,498:C,5071:U,4994:R,12472:VR,12856:VR,12728:VR,12984:VR		
D	Yagudo_Priest	145	0	2759:R,1026:R,4695:VR,4744:VR,4746:VR,4667:R,12473:VR,12729:VR,12857:VR,12985:VR		
D	Yagudo_Scribe	145	0	498:C,4862:R,4866:R,12472:VR,12728:VR,12856:VR,12984:VR		
D	Yagudo_Theologist	145	0	1026:R,2759:R,12473:VR,12729:VR,12857:VR,12985:VR		
D	Yagudo_Votary	145	0	2759:R,1026:R,1530:R,1982:C,12457:SR,12713:SR,12841:SR,12969:SR		
D	Zhuu_Buxu_the_Silent	145	1	12298:A		
D	Queen_of_Batons	146	1	984:U		
D	Queen_of_Cups	146	1	971:U		
D	Ancient_Quadav	147	0	1043:R,1426:U,12417:UR,12673:UR,12801:UR,12929:UR		
D	Big_Jaw_Beadeaux	147	0	868:U		
D	Big_Jaw_Large	147	0	868:U		
D	Brass_Quadav	147	0	17397:C,12833:VR,12449:VR,12961:VR,12705:VR		
D	Bronze_Quadav	147	0	1533:R,12944:VR,12432:VR,12688:VR,12816:VR		
D	Broo	147	0	4372:VC,505:VC,4372:VC,505:VC,4378:C,4372:VC,505:C,4378:U,882:U,4378:U,882:R,1034:R		
D	Caterpillar	147	0	816:U		
D	Charging_Sheep	147	0	4378:C,882:U,505:C,4378:R,882:R,4372:U,505:C,4372:VC,505:U		
D	Copper_Quadav	147	0	12833:VR,12449:VR,12961:VR,12705:VR		
D	Darksteel_Quadav	147	0	1432:U,1043:R,748:VR		
D	DeVyu_Headhunter	147	1	495:A,495:VC,495:VC,495:VC		
D	Elder_Quadav	147	0	1034:R,12416:UR,12672:UR,12800:UR,12928:UR		
D	Emerald_Quadav	147	0	1685:R,1034:VR,12450:SR,12706:SR,12836:SR,12962:SR		
D	Garnet_Quadav	147	0	17045:U,4743:R,4701:R,12474:UR,12730:UR,12858:UR,12986:UR		
D	GeDha_Evileye	147	1	4744:U,4745:U,13073:C,13731:R		
D	Gloop	147	0	637:C,637:U,1034:R		
D	Gloop_Large	147	0	637:C,637:U,1034:R		
D	GoBhu_Gascon	147	1	494:A,494:VC,494:VC,494:VC		
D	Gold_Quadav	147	0	12450:SR,12706:SR,12836:SR,12962:SR		
D	Iron_Quadav	147	0	1034:R,12416:UR,12672:UR,12800:UR,12928:UR		
D	Land_Pugil_Beadeaux	147	0	868:U		
D	Land_Pugil_Small_Beadeaux	147	0	868:U		
D	Larva	147	0	816:U		
D	Mimic	147	1	1043:A		
D	Mythril_Quadav	147	0	12417:UR,12673:UR,12801:UR,12929:UR,4878:VR,4877:VR,4876:VR		
D	Old_Quadav	147	0	501:C		
D	Ooze	147	0	637:U,13366:VR		
D	Platinum_Quadav	147	0	1043:R,656:C,748:R		
D	Sapphire_Quadav	147	0	1429:U,1043:VR,4779:R,4808:VR,4809:VR,4780:VR,4822:VR,12739:UR,12867:UR,12995:UR		
D	Silver_Quadav	147	0	1533:R,12449:VR,12705:VR,12833:VR,12961:VR		
D	Spinel_Quadav	147	0	1034:R,12475:SR,12731:SR,12859:SR,12987:SR		
D	Steel_Quadav	147	0	4720:R,12417:UR,12673:UR,12801:UR,12929:UR		
D	Thunder_Elemental	147	0	4108:A,4108:C,4108:C		
D	Topaz_Quadav	147	0	1114:R,4704:U,4743:U,12739:UR,12867:UR,12995:UR		
D	Water_Elemental	147	0	4109:A,4109:C,4109:C		
D	Zircon_Quadav	147	0	1533:R,12474:UR,12730:UR,12858:UR,12986:UR		
D	Adaman_Quadav	148	1	1433:VC,748:R		
D	Ancient_Quadav	148	0	1426:U,12417:UR,12673:UR,12801:UR,12929:UR		
D	Darksteel_Quadav	148	0	1432:U,748:VR		
D	Diamond_Quadav	148	1	787:A,1428:A,4741:U,4621:R,4719:U,13616:U,4613:R,4618:VR		
D	Platinum_Quadav	148	0	656:C,748:R		
D	Ruby_Quadav	148	1	1430:VC,4659:C,786:VC		
D	Sapphire_Quadav	148	0	1429:U,4779:R,4808:VR,4809:VR,4780:VR,4822:VR,12739:UR,12867:UR,12995:UR		
D	ZaDha_Adamantking_QD	148	1	751:A,1428:A,4748:A,17073:R,4172:VR,4174:VR,4175:VR		
D	Blubbery_Bulge	149	1	637:C,637:C		
D	Davoi_Hornet	149	0	912:C,4370:U,846:R,925:VR		
D	Davoi_Mush	149	0	637:C,637:C		
D	Davoi_Pugil	149	0	868:R		
D	Davoi_Wasp	149	0	912:C,4370:U,846:R,925:VR		
D	Dirtyhanded_Gochakzuk	149	1	17437:A,17437:A		
D	Geezard	149	0	926:A,852:U,4362:VC,852:U,4362:VC		
D	Gloop_fished	149	0	637:C		
D	Morbol	149	0	920:VC,920:C,16937:R,920:C		
D	Oil_Spill_fished	149	0	637:C		
D	One-eyed_Gwajboj	149	1	1095:A		
D	Orcish_Beastrider	149	0	4878:VR,4876:VR,4877:VR,12424:VR,12808:VR,12680:VR,12936:VR		
D	Orcish_Bowshooter	149	0	1033:R,12443:SR,12699:SR,12827:SR,12955:SR		
D	Orcish_Brawler	149	0	1532:R,12458:SR,12714:SR,12842:SR,12970:SR		
D	Orcish_Champion	149	0	1427:U,1042:R,12450:SR,12706:SR,12836:SR,12962:SR		
D	Orcish_Cursemaker	149	0	1018:U,12737:SR,12865:SR,12993:SR		
D	Orcish_Dragoon	149	0	1439:U,1042:R		
D	Orcish_Dreadnought	149	0	1426:U,1042:R,12417:UR,12673:UR,12801:UR,12929:UR		
D	Orcish_Farkiller	149	0	1436:U,1042:R,5010:VR		
D	Orcish_Fighter	149	0	12441:VR,12697:VR,12825:VR,12953:VR		
D	Orcish_Firebelcher_D	149	0	17292:U,17256:R,1033:R		
D	Orcish_Footsoldier	149	0	1686:U,1033:R,12425:SR,12681:SR,12809:SR,12937:SR		
D	Orcish_Gladiator	149	0	1033:R,12450:SR,12706:SR,12836:SR,12962:SR		
D	Orcish_Impaler	149	0	1532:R,12424:VR,12808:VR,12680:VR,12936:VR		
D	Orcish_Nightraider	149	0	1532:R,12442:SR,12698:SR,12826:SR,12954:SR		
D	Orcish_Predator	149	0	12443:SR,12699:SR,12827:SR,12955:SR		
D	Orcish_Serjeant	149	0	530:U,12441:VR,12825:VR,12697:VR,12953:VR		
D	Orcish_Trooper	149	0	554:U,4720:R,1033:R,12416:UR,12672:UR,12800:UR,12928:UR		
D	Orcish_Veteran	149	0	12417:UR,12673:UR,12801:UR,12929:UR		
D	Orcish_Warchief	149	0	4720:R,12417:UR,12673:UR,12801:UR,12929:UR		
D	Orcish_Zerker	149	0	4878:R,4876:R,4877:R,4860:R,12417:UR,12673:UR,12801:UR,12929:UR		
D	Purpleflash_Brukdok	149	1	1103:A		
D	Thunder_Elemental	149	0	4108:A,4108:C,4108:C		
D	Tigerbane_Bakdak	149	1	4876:R,4877:R,4878:VR		
D	War_Lizard	149	0	926:A,4362:C,852:U,4362:U,852:R		
D	Water_Elemental	149	0	4109:A,4109:C,4109:C		
D	Wolf_Bat	149	0	922:C,924:VR		
D	Wood_Bats	149	0	922:C		
D	Mimic	150	1	1042:A		
D	Orcish_Bowshooter	150	0	12443:SR,12699:SR,12827:SR,12955:SR		
D	Orcish_Champion	150	0	1427:U,1042:R,12450:SR,12706:SR,12836:SR,12962:SR		
D	Orcish_Dragoon	150	0	1439:U,1042:R		
D	Orcish_Dreadnought	150	0	1426:U,1042:R,12417:UR,12673:UR,12801:UR,12929:UR		
D	Orcish_Farkiller	150	0	1436:U,1042:R,5010:VR		
D	Orcish_Footsoldier	150	0	1686:U,1033:R,12425:SR,12681:SR,12809:SR,12937:SR		
D	Orcish_Gladiator	150	0	1033:R,12450:SR,12706:SR,12836:SR,12962:SR		
D	Orcish_Hexspinner	150	1	1429:VC,4769:C,4799:R,4798:U,4818:R,4770:VR		
D	Orcish_Overlord	150	1	554:A,751:A,1432:A,16938:U		
D	Orcish_Predator	150	0	12443:SR,12699:SR,12827:SR,12955:SR		
D	Orcish_Protector	150	0	1432:U		
D	Orcish_Trooper	150	0	554:U,4720:R,1033:R,12416:UR,12672:UR,12800:UR,12928:UR		
D	Orcish_Veteran	150	0	12417:UR,12673:UR,12801:UR,12929:UR		
D	Orcish_Warchief	150	0	4720:R,12417:UR,12673:UR,12801:UR,12929:UR		
D	Orcish_Warlord	150	1	1433:VC,4860:C,4798:R,4769:VR,4770:VR,4799:VR,4818:VR		
D	Orcish_Zerker	150	0	4878:R,4876:R,4877:R,4860:R,12417:UR,12673:UR,12801:UR,12929:UR		
D	Overlord_Bakgodek	150	1	1432:A,17928:VC,4172:VR,4174:VR,4175:VR		
D	Bastion_Bats	151	0	922:C		
D	Bulwark_Bat	151	0	922:C,891:U,924:VR		
D	Cutter	151	0	936:A,4400:C,881:C,4400:C,4400:U		
D	Earth_Elemental	151	0	4107:A,4107:C,4107:C,776:U		
D	Fire_Elemental	151	0	4104:A,4104:C,4104:C		
D	Huu_Xalmo_the_Savage	151	1	1100:A		
D	Lii_Jixa_the_Somnolist	151	1	18607:VC		
D	Meat_Maggot	151	0	816:U,776:R		
D	Mimic	151	1	1044:A		
D	Odontotyrannus	151	1	4562:A		
D	Ooze	151	0	637:C,13367:VR,637:U,1035:VR		
D	Saa_Doyi_the_Fervid	151	1	2857:VC		
D	Tzee_Xicu_the_Manifest	151	1	751:A,1440:A,17528:R,4172:VR,4174:VR,4175:VR,17619:A		
D	Yagudo_Abbot	151	0	1097:C,4704:R,4743:VR,12611:SR		
D	Yagudo_Assassin	151	0	1438:U,1044:R,17303:C,4962:R,4956:VR,4953:VR		
D	Yagudo_Avatar	151	1	751:A,1440:A,4898:A		
D	Yagudo_Chanter	151	0	4980:VR,5020:R,5030:VR		
D	Yagudo_Conductor	151	0	1435:U,1044:R,5022:U,5016:U,5072:U,4981:R,5028:VR,5000:VR,5005:SR,5073:SR		
D	Yagudo_Conquistador	151	0	1035:R,17302:R,4941:VR,4944:VR,4929:VR,4932:VR,4935:VR,4938:VR		
D	Yagudo_Drummer	151	0	4984:R,5070:R,1535:R		
D	Yagudo_Flagellant	151	0	1427:U,1044:R,1142:U,12444:UR,12700:UR,12828:UR,12956:UR		
D	Yagudo_Herald	151	0	1535:R,17302:VR		
D	Yagudo_High_Priest	151	1	1428:VC,4750:VC,4741:U,4613:R,4621:R,4719:R,4618:VR		
D	Yagudo_Inquisitor	151	0	12444:UR,12700:UR,12828:UR,12956:UR		
D	Yagudo_Interrogator	151	0	1535:R,12458:SR,12714:SR,12842:SR,12970:SR		
D	Yagudo_Lutenist	151	0	1035:VR,5008:R,5012:VR		
D	Yagudo_Oracle	151	0	4898:R,12474:UR,12730:UR,12858:UR,12986:UR		
D	Yagudo_Parasite	151	0	924:U,1099:C,1035:VR		
D	Yagudo_Prelate	151	0	1044:R,1429:U,4764:R,4765:VR,4793:R,4794:VR,4816:VR,12739:UR,12867:UR,12995:UR		
D	Yagudo_Priest	151	0	4695:VR,4744:VR,4746:VR,4667:R,12473:VR,12729:VR,12857:VR,12985:VR		
D	Yagudo_Prior	151	0	1035:VR,12739:UR,12867:UR,12995:UR		
D	Yagudo_Sentinel	151	0	12443:SR,12699:SR,12827:SR,12955:SR		
D	Yagudo_Templar	151	1	1437:VC		
D	Yagudo_Theologist	151	0	12473:VR,12729:VR,12857:VR,12985:VR		
D	Yagudo_Votary	151	0	12457:SR,12713:SR,12841:SR,12969:SR		
D	Yagudo_Zealot	151	0	1035:R,12443:SR,12955:SR,12699:SR,12827:SR		
D	Ancient_Goobbue	153	1	919:A,1237:A,1264:A,16990:R		
D	Aquarius	153	1	881:A,4400:A		
D	Bark_Spider	153	0	838:U,1052:R		
D	Bark_Tarantula	153	0	838:U		
D	Bouncing_Ball_fished	153	0	924:R,1052:VR,1125:VR,930:VR		
D	Boyahda_Sapling	153	0	953:C,574:R		
D	Darter	153	0	846:C		
D	Death_Cap	153	0	1052:R,4374:C,4373:U,4375:R		
D	Demonic_Rose	153	0	920:VC,920:VC,1446:R		
D	Elder_Goobbue	153	0	919:VC,1237:VC,1414:U,1264:R		
D	Ellyllon	153	1	4374:A,13913:C,4386:R,4449:U		
D	Knight_Crawler_BT	153	0	839:U,4357:VR,4600:R,1052:R		
D	Korrigan	153	0	4368:R,17868:R,1265:VR		
D	Leshonki	153	1	574:A,574:A,1263:A,1236:C,953:U		
D	Mimic	153	1	1052:A		
D	Morbol_Menace	153	0	920:VC,920:VC,1446:R		
D	Moss_Eater	153	0	1052:R,4358:C,856:U		
D	Mourioche	153	0	4368:U,17868:R,1052:R,1150:VR		
D	Mourning_Crawler	153	0	839:C,816:U,3541:U,3542:R,3550:R		
D	Old_Goobbue	153	0	1052:VR,919:C,1237:U,1181:R		
D	Processionaire	153	0	839:U,816:R,4357:VR		
D	Robber_Crab	153	0	4400:C,881:U,1052:R,1193:VR		
D	Scavenger_Crab_fished	153	0	936:C,4400:U,4400:U,881:R		
D	Skimmer	153	0	846:C		
D	Snaggletooth_Peapuk	153	0	3541:U,3542:R,3504:C,5569:U,2229:R		
D	Steelshell	153	0	4400:VC,881:U,1193:VR		
D	Stygian_Pugil_fished	153	0	1052:R		
D	Thunder_Elemental	153	0	4108:A,4108:C,4108:C		
D	Unut	153	1	856:A,856:A,856:A,14287:U		
D	Viseclaw	153	0	3541:U,3542:R,4400:C,881:U,1193:VR		
D	Voluptuous_Vivian	153	1	920:A,13574:U,837:R,13301:R		
D	Water_Elemental	153	0	4109:A,4109:C,4109:C		
D	Bark_Tarantula	154	0	838:U		
D	Darter	154	0	846:C		
D	Demonic_Rose	154	0	920:VC,920:VC,1446:R		
D	Fafnir	154	1	903:A,14075:VC,13914:C,867:VC,867:VC,4486:C,16942:U,17653:U,3340:R,16555:VR		
D	Nidhogg	154	1	4486:A,1133:VC,1133:VC,4272:R,865:U,865:U,865:U,865:U,1526:VC		
D	Adjudicator_Demon	155	0	902:U,2825:R,886:R,4897:VR		
D	Baetyl_Quadav_CZKS	155	0	4862:R,4866:R,2525:U		
D	Berserker_Demon	155	0	902:U,2825:R,886:R		
D	Dark_Elemental	155	0	4111:A,4111:C,4111:C		
D	Demon_Befouler	155	0	902:U,2825:VR		
D	Demon_Condemner	155	0	902:U,2825:VR		
D	Demon_Condemner_Large	155	0	902:U,2825:VR		
D	Demon_Corrupter	155	0	902:U,2825:VR		
D	Demon_Corrupter_Large	155	0	902:U,2825:VR		
D	Demon_Entomber	155	0	902:U,2825:VR		
D	Demon_Entomber_Large	155	0	902:U,2825:VR		
D	Demon_Justiciar	155	0	902:U,2825:VR		
D	Demon_Magus	155	0	902:U,2825:VR		
D	Demon_Suppressor	155	0	902:U,2825:VR		
D	Demon_Suppressor_Large	155	0	902:U,2825:VR		
D	Demon_Warrior	155	0	902:U,2825:VR		
D	Desmodus	155	0	922:C,922:C		
D	Doom_Lens_CZKS	155	0	921:C,557:U,935:R		
D	Doyen_Quadav_CZKS	155	0	2504:R,2505:R		
D	Eclipse_Demon	155	0	2825:R,902:U,886:R,4875:VR		
D	Errand_Imp	155	0	2163:C,2157:R		
D	Gnarled_Gargouille	155	0	2747:VR,2748:C,2749:U,2823:R		
D	Ice_Elemental	155	0	4105:A,4105:C,4105:C		
D	Inferno_Demon	155	0	902:U,886:R,2825:R,4754:R,4783:R,4784:VR,4755:VR,4812:SR		
D	Keep_Imp	155	0	2157:VR		
D	Meteor_Quadav_CZKS	155	0	2531:U		
D	Ogler	155	0	921:C,557:U,935:R		
D	Orcish_Dreadnought_CZKS	155	0	2510:U,2511:VR		
D	Orcish_Farkiller_CZKS	155	0	2511:VR		
D	Orcish_Imperial_Guard_CZ	155	0	2510:U,2511:VR		
D	Orcish_Strategist_CZKS	155	0	2525:U,2511:VR		
D	Orcish_Wyrmbrander_CZKS	155	0	2525:U		
D	Platinum_Quadav_CZKS	155	0	2531:U		
D	Steel_Quadav_CZKS	155	0	2504:R,2505:R		
D	Titanotaur	155	0	1620:U,1621:R		
D	Yagudo_Abbot_indoor_S	155	0	841:U,841:U,841:U		
D	Yagudo_Conductor_past	155	0	5022:U,5072:R		
D	Yagudo_Flagellant_past	155	0	841:U,841:U,841:U,841:U,2519:VR,2520:U		
D	Yagudo_Nokizaru	155	0	2519:VR,2520:U		
D	Yagudo_Yojimbo	155	0	2519:VR,2520:U		
D	Banshee	157	0	825:C,940:U,4871:R,529:VR		
D	Big_Bat	157	0	922:C,891:U,924:VR		
D	Eurytos	157	1	497:A,499:C,14018:U,12290:VC		
D	Evil_Spirit_MDT	157	0	825:C,940:R,1036:R,529:VR		
D	Giant_Gatekeeper	157	0	1538:VR		
D	Giant_Guard	157	0	1538:VR		
D	Giant_Lobber	157	0	1199:R		
D	Giant_Sentry	157	0	1538:VR		
D	Goblin_Furrier	157	0	850:VR,848:VR,855:SR,506:UR,12442:SR,12698:SR,12826:SR,12954:SR		
D	Goblin_Pathfinder	157	0	12817:VR,12433:VR,12689:VR,12945:VR		
D	Goblin_Shaman	157	0	12474:UR,12730:UR,12858:UR,12986:UR		
D	Goblin_Smithy	157	0	12424:VR,12808:VR,12680:VR,12936:VR		
D	Jagd_Doll	157	0	1165:R,914:U		
D	Light_Elemental	157	0	4110:A,4110:C,4110:C		
D	Magic_Jar	157	0	954:C,914:U		
D	Magic_Pot	157	0	954:C,914:U		
D	Mold_Bats	157	0	922:C		
D	Ogygos	157	1	497:A,12292:C,499:U,14019:U		
D	Ophion	157	1	497:A,499:C,14018:U,12290:VC		
D	Panzer_Doll	157	0	914:U,1165:R		
D	Polybotes	157	1	497:A,499:C,14018:U,12290:VC		
D	Rhoikos	157	1	497:A,499:C,14018:U,12290:VC		
D	Rhoitos	157	1	497:A,499:C,14018:U,12290:VC		
D	Stirge	157	0	922:VC,924:VR		
D	Thunder_Elemental	157	0	4108:A,4108:C,4108:C		
D	Tower_Bats	157	0	922:C		
D	Alkyoneus	158	1	12292:VC,497:A,499:U,14022:R		
D	Autarch	158	1	18507:C		
D	Demonic_Doll	158	0	1165:R,914:U		
D	Dire_Bat_UDT_TC_SSG	158	0	922:VC,891:U,924:R,930:VR		
D	Enkelados	158	1	497:A,12292:VC,499:C,14020:U		
D	Gigas_Bonecutter	158	0	1036:R		
D	Gigas_Spirekeeper	158	0	1036:R		
D	Gigas_Stonemason	158	0	1036:R		
D	Gigas_Torturer	158	0	1036:R		
D	Incubus_Bats_UDT	158	0	922:VC,891:U,924:R,930:VR		
D	Ixtab	158	1	940:U,1281:U		
D	Jotunn_Gatekeeper	158	0	1426:U,497:U,499:VR		
D	Jotunn_Hallkeeper	158	0	1427:U,497:U,499:VR		
D	Jotunn_Wallkeeper	158	0	1436:U,5010:VR,497:C,499:VR		
D	Jotunn_Wildkeeper	158	0	1434:U,497:C,499:VR		
D	Light_Elemental	158	0	4110:A,4110:C,4110:C		
D	Magic_Pot_UDT	158	0	954:C,914:U,1430:U		
D	Magic_Urn	158	0	954:C,914:U,1036:R		
D	Mimas	158	1	16721:R		
D	Pallas	158	1	497:A,12292:C,499:U,14021:R		
D	Phasma_UDT	158	0	827:U,940:C		
D	Porphyrion	158	1	549:A,549:A,549:A,549:A,549:A,549:A		
D	Thunder_Elemental	158	0	4108:A,4108:C,4108:C		
D	Beryl-footed_Molberry	159	1	1119:A,1162:VC,16899:R,1443:VR		
D	Bloodsucker_fished	159	0	924:U,930:R,1125:VR		
D	Bonze_Marberry	159	1	1143:A,1143:A		
D	Bouncing_Ball_fished	159	0	924:U,1125:VR		
D	Branding_Iron	159	0	1165:R,914:U		
D	Crimson-toothed_Pawberry	159	1	1119:A,1162:VC,1443:R,4902:U,14062:A,1443:VR		
D	Death_from_Above	159	1	17980:A,4370:A,4370:A,4508:C		
D	Fire_Elemental	159	0	4104:A,4104:C,4104:C		
D	Flauros	159	1	1282:A,1591:C,4377:C,863:U,927:R		
D	Habetrot	159	1	1295:A,1295:VC,1295:C,1295:C		
D	Hover_Tank	159	0	954:C,4726:R,914:U,1430:U,1049:R		
D	Iron_Maiden	159	0	1049:VR,1165:R,914:U		
D	Manipulator	159	1	12378:A,1165:VC,914:VC,1165:VC		
D	Mimic	159	1	1049:A		
D	Rumble_Crawler	159	0	839:U,816:R,4357:VR		
D	Sacrificial_Goblet	159	1	12381:A,954:VC,954:VC,914:C		
D	Sozu_Rogberry	159	1	1119:A,1162:C,16480:A,1443:R		
D	Sozu_Sarberry	159	1	1119:A,1162:C,17303:VC,4962:U,4953:U,4956:R,1443:R,16924:VR		
D	Temple_Bee	159	0	912:C,4370:U,846:R,1049:R,925:VR		
D	Temple_Guardian	159	0	1049:R		
D	Temple_Opo-opo	159	0	4468:U,17296:C,4432:R,4412:VR		
D	Tonberry_Cutter	159	0	1136:U,1119:R,1543:R,17303:R,1484:VR,4953:UR,4962:VR,4956:SR		
D	Tonberry_Dismayer	159	0	1440:U,1119:C,1049:R,4158:U,4901:R		
D	Tonberry_Harrier	159	0	1119:C,1162:R,4171:U,4901:VR,1485:VR		
D	Tonberry_Kinq	159	1	1119:VC,1162:C,4901:R,1443:R,4902:R		
D	Tonberry_Maledictor	159	0	1429:U,1119:C,1138:U,1049:R,4803:R,4774:VR		
D	Tonberry_Pursuer	159	0	1119:C,4158:U,1049:R,1145:R,2387:VR		
D	Tonberry_Stabber	159	0	1438:U,1119:C,1049:R,1137:R,4158:U,677:R,17303:VR,4962:SR,4956:UR,4953:UR		
D	Tonberry_Stalker	159	0	4171:U,904:R,1543:R		
D	Torama	159	0	4377:C,927:U,1591:R		
D	Uggalepih_Leech	159	0	924:U,930:R,1125:VR		
D	Water_Elemental	159	0	4109:A,4109:C,4109:C		
D	Wespe_TU	159	0	912:C,4370:U,846:R,1267:VR		
D	Bifrons_Den_of_Rancor	160	0	928:C,17316:U,1050:R		
D	Bistre-hearted_Malberry	160	1	1119:A,1162:C,17455:U,4809:U,4780:R,4808:U,4779:R,4822:R		
D	Bloodsucker_fished	160	0	924:U,930:R,1125:VR		
D	Bullbeggar	160	0	17296:C,4468:U,5187:R,4596:VR		
D	Carmine-tailed_Janberry	160	1	17454:A,1119:A,4901:U,1162:VC,1443:R		
D	Cave_Worm_DoR	160	0	768:C,640:U,642:R,643:VR		
D	Celeste-eyed_Tozberry	160	1	16912:U,1119:A,1162:VC,1443:R		
D	Cutlass_Scorpion_DR	160	0	897:C,896:U,1473:VR,1050:R		
D	Demonic_Pugil	160	0	868:U		
D	Den_Scorpion	160	0	897:VC,896:U,1473:VR		
D	Dire_Bat	160	0	922:C,891:U,924:VR		
D	Doom_Toad	160	0	849:C		
D	Fire_Elemental	160	0	4104:A,4104:C,4104:C		
D	Friar_Rush	160	1	18139:A,928:VC,17316:U		
D	Hakutaku	160	1	13915:A,4174:VR,4175:VC,4173:VC,4754:U,4784:U,4755:R,4812:VR		
D	Million_Eyes_DR	160	0	939:VC,1288:R,4784:VR,4754:R,4755:VR,4812:VR		
D	Mimic	160	1	1050:A		
D	Mousse_DoR_PMS	160	0	1050:R,637:VC,637:C		
D	Mousse_fished	160	0	1050:R,637:VC,637:C		
D	Ogama	160	1	16911:A,849:VC,940:C		
D	Puck	160	0	4368:U,17868:R		
D	Rock_Crab_fished	160	0	936:C,4400:U,881:VR		
D	Sozu_Bliberry	160	1	1119:A,1162:C,4809:U,4780:C,1443:R		
D	Succubus_Bats	160	0	922:C,891:U,1050:R,924:R		
D	Tawny-fingered_Mugberry	160	1	1119:A,1162:VC,13147:A,1443:R		
D	Tonberry_Beleaguerer	160	0	1440:U,1119:C,1050:R,4158:U,4901:R		
D	Tonberry_Decapitator	160	1	1438:VC,1119:A,1162:VC,17303:VC,16904:R,4962:R,4956:R,4953:VR,1443:R		
D	Tonberry_Imprecator	160	0	1429:U,1119:C,1138:U,4803:R,4774:VR		
D	Tonberry_Pontifex	160	1	1429:VC,1119:A,1162:C,4809:U,4780:R,4808:U,4779:C,4822:R,751:VC,1443:R		
D	Tonberry_Slasher	160	0	1438:U,1119:C,1050:R,1137:R,4158:U,17303:VR,4962:SR,4956:UR,4953:UR		
D	Tonberry_Tracker	160	1	1431:U,1119:C,1162:U,12748:R,1443:R		
D	Tonberry_Trailer	160	0	1119:C,4158:U,1050:R,1145:R,2387:VR		
D	Tormentor	160	0	926:C,852:U,4362:C		
D	Water_Elemental	160	0	4109:A,4109:C,4109:C		
D	Abyssal_Demon	161	0	16867:C,902:U,4897:R,1048:R		
D	Ahriman	161	0	921:C,557:U,1048:R,935:R		
D	Arch_Demon	161	0	17415:C,902:U,1048:R		
D	Blood_Demon	161	0	17293:U,1437:U,1048:R,1653:U		
D	Dark_Elemental	161	0	4111:A,4111:C,4111:C		
D	Demon_Chancellor	161	0	1157:R,1106:U		
D	Demon_Commander	161	0	1106:U		
D	Demon_General	161	0	1106:U,1653:R,4876:VR,4877:VR,4878:R		
D	Demon_Knight	161	0	1537:R,1038:R,4876:VR,4877:VR,4878:R		
D	Demon_Magistrate	161	0	1157:R,1106:U,4897:VR		
D	Demon_Pawn	161	0	1537:R,1038:R		
D	Demon_Warlock	161	0	1038:R,4897:VR		
D	Demon_Wizard	161	0	1537:R,1038:R		
D	Demons_Elemental	161	0	1038:VR		
D	Doom_Demon	161	0	902:R,1048:R		
D	Dread_Demon_CZB	161	0	902:U,4783:U,4754:R,4755:VR,4784:VR,4812:SR		
D	Duke_Haborym	161	1	902:VC,16786:VC,4875:VC,886:C		
D	Elder_Quadav	161	0	12416:UR,12672:UR,12800:UR,12928:UR		
D	Emerald_Quadav	161	0	1685:R,12450:SR,12706:SR,12836:SR,12962:SR		
D	Evil_Eye	161	0	921:U,557:R		
D	Goblin_Poacher	161	0	12443:SR,12699:SR,12827:SR,12955:SR		
D	Goblin_Reaper	161	0	4860:R,4876:VR,4877:VR,4878:VR		
D	Goblin_Robber	161	0	12443:SR,12699:SR,12827:SR,12955:SR		
D	Goblin_Trader	161	0	828:UR,12443:SR,12699:SR,12827:SR,12955:SR		
D	Gore_Demon_CZB	161	0	1437:U,17293:U		
D	Grand_Duke_Batym	161	1	902:VC,16787:C,886:C		
D	Ice_Elemental	161	0	4105:A,4105:C,4105:C		
D	Iron_Quadav	161	0	4720:R,12416:UR,12672:UR,12800:UR,12928:UR		
D	Judicator_Demon_CZB	161	0	17415:C,902:U		
D	Likho	161	1	2849:C		
D	Marquis_Allocen	161	1	902:VC,16757:VC,886:C		
D	Marquis_Amon	161	1	902:VC,17232:VC,4754:U,886:C,4784:R,4755:R,4812:VR		
D	Marquis_Naberius	161	1	2831:C		
D	Marquis_Sabnock	161	1	19239:C		
D	Mimic	161	1	1048:A		
D	Morbid_Eye	161	0	1038:R,921:C,557:U,935:R		
D	Orcish_Bowshooter	161	0	12443:SR,12699:SR,12827:SR,12955:SR		
D	Orcish_Footsoldier	161	0	1686:U,12425:SR,12681:SR,12809:SR,12937:SR		
D	Orcish_Gladiator	161	0	12450:SR,12706:SR,12836:SR,12962:SR		
D	Orcish_Trooper	161	0	554:U,4720:R,12416:UR,12672:UR,12800:UR,12928:UR		
D	Spinel_Quadav	161	0	12475:SR,12731:SR,12859:SR,12987:SR		
D	Stygian_Demon_CZB	161	0	16867:C,902:U,4897:R		
D	Yagudo_Conquistador	161	0	17302:R,4941:VR,4944:VR,4929:VR,4932:VR,4935:VR,4938:VR		
D	Yagudo_Lutenist	161	0	5008:R,5012:VR		
D	Yagudo_Prior	161	0	12739:UR,12867:UR,12995:UR		
D	Yagudo_Zealot	161	0	12443:SR,12699:SR,12827:SR,12955:SR		
D	Baron_Vapula	162	1	902:C,4803:C,886:C,4794:C		
D	Baronet_Romwe	162	1	902:C,16711:U,886:C		
D	Count_Bifrons	162	1	902:VC,16792:U,886:C,4875:C		
D	Deadly_Iris	162	0	921:C,557:U,935:R,1038:VR		
D	Demon_Knight	162	0	1537:R,1038:R,4876:VR,4877:VR,4878:R		
D	Demon_Pawn	162	0	1537:R,1038:R		
D	Demon_Warlock	162	0	1038:R,4897:VR		
D	Demon_Wizard	162	0	1537:R,1038:R		
D	Elder_Quadav	162	0	12416:UR,12672:UR,12800:UR,12928:UR		
D	Emerald_Quadav	162	0	1685:R,12450:SR,12706:SR,12836:SR,12962:SR		
D	Evil_Eye	162	0	921:U,557:R		
D	Goblin_Bouncer	162	0	1038:R,12417:UR,12673:UR,12801:UR,12929:UR		
D	Goblin_Enchanter	162	0	1038:R,650:VR,744:VR,745:SR,746:SR,12739:UR,12867:UR,12995:UR		
D	Goblin_Hunter	162	0	1038:R,12444:UR,12700:UR,12828:UR,12956:UR		
D	Goblin_Poacher	162	0	12443:SR,12699:SR,12827:SR,12955:SR		
D	Goblin_Reaper	162	0	4860:R,4876:VR,4877:VR,4878:VR		
D	Goblin_Robber	162	0	12443:SR,12699:SR,12827:SR,12955:SR		
D	Goblin_Trader	162	0	828:UR,12443:SR,12699:SR,12827:SR,12955:SR		
D	Gold_Quadav	162	0	1038:R,12450:SR,12706:SR,12836:SR,12962:SR		
D	Iron_Quadav	162	0	4720:R,12416:UR,12672:UR,12800:UR,12928:UR		
D	Morbid_Eye	162	0	1038:R,921:C,557:U,935:R		
D	Mythril_Quadav	162	0	1038:R,12417:UR,12673:UR,12801:UR,12929:UR,4878:VR,4877:VR,4876:VR		
D	Orcish_Bowshooter	162	0	12443:SR,12699:SR,12827:SR,12955:SR		
D	Orcish_Footsoldier	162	0	1686:U,12425:SR,12681:SR,12809:SR,12937:SR		
D	Orcish_Gladiator	162	0	12450:SR,12706:SR,12836:SR,12962:SR		
D	Orcish_Predator	162	0	1038:R,12443:SR,12699:SR,12827:SR,12955:SR		
D	Orcish_Trooper	162	0	554:U,4720:R,12416:UR,12672:UR,12800:UR,12928:UR		
D	Orcish_Veteran	162	0	1038:R,12417:UR,12673:UR,12801:UR,12929:UR		
D	Orcish_Warchief	162	0	1038:R,4720:R,12417:UR,12673:UR,12801:UR,12929:UR		
D	Orcish_Zerker	162	0	1038:R,4878:R,4876:R,4877:R,4860:R,12417:UR,12673:UR,12801:UR,12929:UR		
D	Spinel_Quadav	162	0	12475:SR,12731:SR,12859:SR,12987:SR		
D	Steel_Quadav	162	0	4720:R,1038:R,12417:UR,12673:UR,12801:UR,12929:UR		
D	Topaz_Quadav	162	0	1038:R,1114:R,4704:U,4743:U,12739:UR,12867:UR,12995:UR		
D	Viscount_Morax	162	1	886:C,902:C,4903:U		
D	Yagudo_Abbot	162	0	1038:R,1097:C,4704:R,4743:VR,12611:SR		
D	Yagudo_Chanter	162	0	1038:R,4980:VR,5020:R,5030:VR		
D	Yagudo_Conquistador	162	0	17302:R,4941:VR,4944:VR,4929:VR,4932:VR,4935:VR,4938:VR		
D	Yagudo_Inquisitor	162	0	1038:R,12444:UR,12700:UR,12828:UR,12956:UR		
D	Yagudo_Lutenist	162	0	5008:R,5012:VR		
D	Yagudo_Prior	162	0	12739:UR,12867:UR,12995:UR		
D	Yagudo_Sentinel	162	0	1038:R,12443:SR,12699:SR,12827:SR,12955:SR		
D	Yagudo_Zealot	162	0	12443:SR,12699:SR,12827:SR,12955:SR		
D	Buarainech	164	1	2858:A,2858:C,2275:C,747:R,2858:C,2859:VC,19307:C,11411:U		
D	Citadel_Pipistrelles	164	1	2818:U,2814:U		
D	Dire_Bat_Garlaige Citadel_S	164	0	922:VC,891:U,924:R,930:VR		
D	Earth_Elemental	164	0	4107:A,4107:C,4107:C		
D	Elatha	164	1	2858:A,2858:C,2275:C,747:R,2858:C,2859:VC,19162:C,15057:U		
D	Explosure_past	164	0	928:C,17316:U		
D	Incubus_Bats_GCS	164	0	922:VC,891:U,924:R,930:VR		
D	Mousse_SSG	164	0	637:C		
D	Scolopendrid	164	0	897:VC,896:R		
D	Thunder_Elemental	164	0	4108:A,4108:C,4108:C		
D	Yagudo_Abbot_outdoor_S	164	0	841:C,841:C,2562:U		
D	Yagudo_Lutenist_past	164	0	2558:C,2562:C,5022:U,5072:R		
D	Yagudo_Missionary	164	0	2562:C,2520:R		
D	Yagudo_Prior_past	164	0	2562:C,4764:R,4765:VR,4793:R,4794:VR,4816:VR		
D	Yagudo_Pythoness	164	0	2562:C,4898:R		
D	Yagudo_Templar_past	164	0	2562:C,2520:R		
D	Yagudo_Zealot_past	164	0	841:C,2525:R,2562:U		
D	Bat_Eye	166	0	557:C,16675:R,921:A		
D	Bilesucker	166	0	922:C,924:VR		
D	Blade_Bat_Ranguemont_Pass	166	0	922:C,924:VR		
D	Cave_Scorpion	166	0	897:A,896:C,16784:R		
D	Evil_Weapon	166	0	1107:C		
D	Giant_Scorpion	166	0	897:A,896:C,16785:R		
D	Gloom_Eye	166	1	16300:C		
D	Goblin_Artificer	166	0	12424:VR,12808:VR,12680:VR,12936:VR		
D	Goblin_Chaser	166	0	12817:VR,12433:VR,12689:VR,12945:VR		
D	Goblin_Gambler	166	0	952:R,12473:VR,12729:VR,12857:VR,12985:VR		
D	Goblin_Hoodoo	166	0	12474:UR,12730:UR,12858:UR,12986:UR		
D	Goblin_Leecher	166	0	4666:R,4680:R,4667:R,4681:VR,4733:R,4745:R,4744:VR,4746:VR,12473:VR,12729:VR,12857:VR,12985:VR		
D	Goblin_Mugger	166	0	12449:VR,12705:VR,12833:VR,12961:VR		
D	Goblin_Tanner	166	0	850:VR,848:VR,855:SR,506:UR,12442:SR,12698:SR,12826:SR,12954:SR		
D	Goblin_Thug	166	0	4387:C,12448:VR,12704:VR,12832:VR,12960:VR		
D	Goblin_Weaver	166	0	817:R,824:VR,818:VR,825:VR,12472:VR,12728:VR,12856:VR,12984:VR		
D	Hecteyes_RP	166	0	914:U,914:U,939:U,939:U		
D	Hovering_Oculus	166	0	921:C,557:U,935:R,3541:U,3542:U		
D	Mucoid_Mass	166	1	16186:C		
D	Oil_Slick_RP	166	0	637:C		
D	Ooze	166	0	637:U		
D	Seeker_Bats_KT_RP_Qufim	166	0	922:C		
D	Stirge	166	0	922:C,891:C,924:VR		
D	Taisai	166	0	914:C,939:C		
D	Taisaijin	166	1	914:C,939:C,15222:R		
D	Wind_Bats_RP	166	0	922:C		
D	Acid_Grease_fished	167	0	637:C		
D	Arioch	167	1	1272:A,922:VC,930:C		
D	Blind_Bat	167	0	922:C,3543:U,924:VR		
D	Bloodsucker_BO	167	0	924:U,930:R,1125:VR		
D	Bloodsucker_NM	167	1	1271:A,930:C,13302:C		
D	Bloodsucker_fished	167	0	924:U,930:R,1125:VR		
D	Dabilla	167	0	858:C,940:U,3543:R		
D	Dark_Aspic	167	0	637:C,637:U,637:U		
D	Drexerion_the_Condemned	167	1	13912:C,17234:U		
D	Funnel_Bats_BO	167	0	922:VC,891:U,924:R,930:VR		
D	Garm_BO	167	0	858:C,940:U		
D	Gespenst	167	0	829:U,940:C		
D	Gespenst_Large	167	0	829:U,940:C		
D	Haunt	167	0	940:C,827:U		
D	Hecatomb_Hound	167	0	858:C,940:U		
D	Manes	167	1	1279:A,1279:VC,1279:C,1279:C		
D	Mousse_BO	167	0	637:C,637:U,637:U		
D	Mousse_fished	167	0	637:C		
D	Nachtmahr	167	0	940:C,829:R,3541:U,3543:U		
D	Panna_Cotta	167	0	637:U,3541:R,3543:R		
D	Phanduron_the_Condemned	167	1	13912:C,16943:R		
D	Sewer_Syrup	167	1	637:VC,637:VC,637:VC		
D	Shii	167	1	16980:A,858:VC,940:VC		
D	Werebat	167	0	922:VC,891:U,924:R,930:VR		
D	Wurdalak	167	0	3541:C,3543:R		
D	Bigclaw_aggro	169	0	936:A,4400:C,4400:C,881:C		
D	Bigclaw_fished	169	0	936:A,4400:C,4400:C,881:C		
D	Blackwater_Pugil	169	0	3542:R,868:U		
D	Bloodsucker_TC	169	0	924:U,1125:VR		
D	Bloodsucker_fished	169	0	924:U,1125:VR		
D	Bouncing_Ball	169	0	924:U,1057:VR,1125:VR,930:R		
D	Brazen_Bones	169	1	16303:C		
D	Canal_Bats_TC	169	0	922:C,891:C,891:C		
D	Canal_Moocher	169	1	2817:U,2820:U		
D	Dark_Aspic	169	0	637:VC,637:VC,637:U		
D	Deviling_Bats	169	0	922:C,3542:R,3541:R		
D	Dire_Bat_UDT_TC_SSG	169	0	922:C,891:U,924:R,1057:R,930:VR		
D	Doom_Mage_TC	169	0	880:C,940:U,1057:VR,4759:R		
D	Doom_Soldier_TC	169	0	880:C,1433:U,940:U,1057:VR		
D	Drowned_Bones	169	0	3541:U,880:C		
D	Fallen_Knight	169	0	880:C,4876:VR,4877:VR,4878:VR		
D	Fleshcraver	169	0	880:C,940:U,1057:R		
D	Flume_Toad	169	0	3542:R		
D	Girtab	169	0	896:A,897:A,897:A,16676:R,1057:R		
D	Hell_Bat_TC	169	0	922:C,891:U,924:VR		
D	Impish_Bats	169	0	1057:R,922:VC,891:U,924:R,930:VR		
D	Konjac	169	1	2812:C,2813:C		
D	Lich	169	0	880:C,940:R		
D	Makara	169	0	868:U		
D	Mimic	169	1	1057:A		
D	Mindcraver	169	0	1057:R,880:C,940:U,4759:R		
D	Mousse_SSG	169	0	1057:R,637:VC,637:C		
D	Mousse_fished	169	0	1057:R,637:VC,637:C		
D	Oni_Carcass	169	1	849:A,849:VC,849:VC,16969:C,940:VR		
D	Plunderer_Crab	169	0	3541:R,3542:R,936:C,4400:U,881:VR		
D	Poroggo_Excavator	169	0	3541:U,3542:R		
D	Rapier_Scorpion	169	0	3541:U,3542:R,897:C,896:U,1473:VR		
D	Rock_Crab_fished	169	0	936:C,4400:U,881:VR		
D	Rotten_Sod	169	0	940:C,849:U,1057:R		
D	Scavenger_Crab	169	0	4400:C,881:U,1057:R,1193:VR		
D	Sodden_Bones	169	0	3541:U,880:C,940:U		
D	Starborer	169	0	846:C,889:U,894:R,3542:U,3541:R		
D	Starmite	169	0	846:VC,906:U,894:R,1057:VR		
D	Stygian_Pugil	169	0	1057:R,868:U		
D	Ace_of_Batons	170	1	973:VR		
D	Ace_of_Batons_Large	170	1	973:VR		
D	Ace_of_Coins	170	1	999:VR		
D	Ace_of_Coins_Large	170	1	999:VR		
D	Ace_of_Cups	170	1	960:VR		
D	Ace_of_Cups_Large	170	1	960:VR		
D	Ace_of_Swords	170	1	986:VR		
D	Ace_of_Swords_Large	170	1	986:VR		
D	Abatwa	171	1	2818:U,2822:U		
D	Brass_Quadav_past	171	0	2504:R,2505:R		
D	Bronze_Quadav_past	171	0	2504:R,2505:R		
D	Doom_Scorpion_past	171	0	897:C,896:U		
D	Electrumcap	171	0	5680:VR		
D	Emerald_Quadav	171	0	4727:U,2531:U,2525:VR		
D	Fire_Elemental	171	0	4104:A,4104:C,4104:C		
D	Heliodor_Quadav	171	0	4866:VR,4862:VR		
D	Labyrinth_Lizard_CNS	171	0	926:C,852:R,4362:U		
D	Lugh	171	1	2858:A,2858:C,2275:C,747:R,2858:C,2859:VC,17767:C,11410:U		
D	Morille_Mortelle	171	1	11497:C		
D	Old_Quadav_past	171	0	2556:U,2504:R,2505:R		
D	Processionaire_past	171	0	816:U		
D	Puroboros	171	0	928:C,17316:U		
D	Sapphirine_Quadav	171	0	2556:U,596:U,4745:VR,4733:VR,4666:VR,4680:VR		
D	Silver_Quadav	171	0	2531:U,2525:R		
D	Water_Elemental	171	0	4109:A,4109:C,4109:C		
D	Wespe_CNS	171	0	912:C,846:U,4508:R,925:VR		
D	Witch_Hazel_past	171	0	953:C,574:U		
D	Burrower_Worm	172	0	768:C,560:U,642:R,736:VR		
D	Colliery_Bat	172	0	922:C,560:U		
D	Ding_Bats	172	0	922:C,560:U		
D	River_Crab	172	0	560:U,936:C		
D	Soot_Crab	172	0	560:U,936:C,4400:R,881:VR		
D	Veindigger_Leech	172	0	560:U		
D	Bogy	173	0	825:C,940:U		
D	Cargo_Crab_Colin	173	1	4400:A,4400:A,881:VC,881:VC,17650:U		
D	Clipper	173	0	4400:C,881:U		
D	Combat_KT	173	0	922:C,891:U,924:VR		
D	Dame_Blanche	173	1	1280:A,1280:VC,1280:C,1280:C		
D	Falcatus_Aranei	173	1	838:VC,838:VC,838:VC,18040:C		
D	Gigas_Foreman	173	0	1985:U,497:U,12290:R,499:VR,1836:SR		
D	Gigas_Stonecarrier	173	0	1985:U,497:U,12290:R,499:VR,1836:SR		
D	Gigas_Stonegrinder	173	0	1985:U,497:U,12290:R,499:VR,1836:SR		
D	Gigas_Stonemason	173	0	1985:U,497:U,12290:R,499:VR,1836:SR		
D	Goblin_Bounty_Hunter	173	0	508:R,507:VR		
D	Greater_Pugil_KT_GM	173	0	868:U		
D	Greater_Pugil_fished	173	0	868:U		
D	Huge_Spider	173	0	838:VR		
D	Jelly_KT_GM	173	0	637:C,637:U,637:U		
D	Kraken_fished	173	0	888:C,4484:R,770:VR		
D	Land_Worm_Korroloka	173	0	768:C,640:U,642:R,643:VR		
D	Morion_Worm	173	1	18136:U		
D	Sea_Monk	173	0	888:C,4484:VR		
D	Seeker_Bats_KT_RP_Qufim	173	0	922:VC,891:U,924:VR		
D	Snipper_fished	173	0	936:C,4400:R,881:VR		
D	Spool_Leech	173	0	924:U		
D	Thoon	173	1	16024:U		
D	Thread_Leech	173	0	924:U,1125:VR		
D	Thunder_Elemental	173	0	4108:A,4108:C,4108:C		
D	Water_Elemental	173	0	4109:A,4109:C,4109:C		
D	Air_Elemental	174	0	4106:A,4106:C,4106:C		
D	Amemet	174	1	1275:A,1275:VC,1275:C,1275:C		
D	Arachne	174	1	1270:A,1270:VC,1270:C,1270:C		
D	Bloodthirster_Madkix	174	1	507:A,508:A,748:A,17926:C		
D	Cancer	174	1	4400:A,4400:VC,936:U,16945:R,881:A		
D	Cave_Worm_KT	174	0	768:C,640:U,641:R,1051:R,737:VR		
D	Deinonychus	174	0	853:U,1051:VR		
D	Devil_Manta_fished	174	0	876:C,4484:U,1312:R		
D	Diplopod	174	0	897:C,896:U,1473:VR		
D	Fire_Elemental	174	0	4104:A,4104:C,4104:C		
D	Goblin_Alchemist	174	0	1428:U,4702:U,4719:R,4613:VR,4618:VR,4741:R,4750:R		
D	Goblin_Bandit	174	0	511:R,510:VR,748:VR		
D	Goblin_Mercenary	174	0	1426:R,508:R,507:VR		
D	Goblin_Tamer	174	0	1434:U,1541:C,17017:U		
D	Greater_Cockatrice	174	0	4435:C,842:U,854:VR		
D	Guivre	174	1	1124:C,1122:C,909:VC		
D	Haunt	174	0	940:C,827:U,1844:R,1051:R		
D	Kuftal_Delver	174	0	3541:U,3542:R,768:C,640:U,737:VR		
D	Kuftal_Digger	174	0	768:C,640:U,641:R,738:VR		
D	Ladon	174	0	1124:R,1122:U,866:R		
D	Machairodus	174	0	3541:U,3542:R,2518:U,5668:R		
D	Mimic	174	1	1051:A		
D	Ovinnik	174	0	884:C,2121:U		
D	Pelican	174	1	12382:A,4435:C,854:C,4435:C,854:C,4435:C,854:C,4435:C,854:C		
D	Phantom_Worm	174	1	18140:U		
D	Recluse_Spider	174	0	1051:R,838:U,1148:R		
D	Robber_Crab	174	0	4400:C,881:U,1051:R,1193:VR		
D	Sabotender_Mariachi	174	1	916:A,17981:U,1236:U,1592:U		
D	Sabotender_Sediendo	174	0	4509:U,1817:U,1236:U,916:U,1051:R		
D	Sand_Lizard	174	0	926:C,4362:U,852:R,1051:R		
D	Scavenger_Crab_fished	174	0	1051:R,936:VC,936:VC,4400:C,4400:C,881:U		
D	Stygian_Pugil_fished	174	0	1051:R		
D	Yowie	174	1	1296:A,1296:U,1296:R,853:C		
D	Earth_Elemental	175	0	4107:A,4107:C,4107:C		
D	Eastern_Spriggan	175	0	940:VR		
D	Ethniu	175	1	2858:A,2858:C,2275:C,747:R,2858:C,2859:VC,19128:C,16376:U		
D	Gazer	175	0	914:C,939:C		
D	Goblin_Blastmaster	175	0	511:R,510:VR		
D	Goblin_Corpsman	175	0	511:R,510:VR		
D	Goblin_Freesword	175	0	508:R,507:VR		
D	Goblin_Pioneer	175	0	2542:R,2543:R		
D	Hell_Hound	175	0	858:U,940:R		
D	Ice_Elemental	175	0	4105:A,4105:C,4105:C		
D	Ignis_Djinn	175	0	2549:VC,18729:C		
D	Laelaps	175	1	2813:U,2821:U		
D	Lich_ENS	175	0	880:C,940:U		
D	Lost_Soul_war_ENS	175	0	880:C,940:R		
D	Northern_Spriggan	175	0	940:VR		
D	Orcish_Brawler_past	175	0	2557:U,2525:R		
D	Orcish_Chasseur	175	0	2557:U		
D	Orcish_Cursemaker	175	0	2525:VR		
D	Orcish_Trooper_past	175	0	2557:U,2510:R		
D	Revenant_SoZ_ENS_FY	175	0	825:C,940:R,529:VR		
D	Southern_Spriggan	175	0	940:VR		
D	Tethra	175	1	2858:A,2858:C,2275:C,747:R,2858:C,2859:VC,18617:C,16302:U		
D	War_Smilodon	175	0	2518:U,5668:R		
D	Western_Spriggan	175	0	940:VR		
D	Abyss_Sahagin	176	1	1435:VC,4981:C,5074:R,5073:SR		
D	Bigclaw_aggro	176	0	936:R,4400:C,881:U,1055:VR		
D	Bigclaw_fished	176	0	936:R,4400:C,881:U,1055:VR		
D	Blubber_Eyes	176	0	939:C,1290:R,1059:R		
D	Bog_Sahagin	176	0	888:C,624:R,1059:R,4514:VR,4484:R,793:VR,4360:VR,4443:VR		
D	Brook_Sahagin	176	0	888:C,4579:R,1664:U,1055:R,4599:VR,1542:R,1480:VR,792:VR		
D	Charybdis	176	1	17652:A,4484:C,792:U,1311:VR		
D	Coastal_Sahagin	176	0	888:U,1435:U,5022:U,4981:R,5072:R,4990:VR,5000:VR,5005:SR,5073:SR,887:VR		
D	Coral_Sahagin	176	1	1428:VC,4750:C,4621:R,4638:R		
D	Delta_Sahagin	176	0	1439:U,888:C,4484:R,4360:R,624:R,887:VR,4443:VR,4514:SR		
D	Denn_the_Orcavoiced	176	1	4484:C,624:C,4360:R,4443:U,4514:VR,4981:R,5073:VR,5005:VR,5000:VR		
D	Devil_Manta	176	0	876:C,4484:R,888:U		
D	Dire_Bat_UDT_TC_SSG	176	0	922:VC,891:U,924:R,930:VR		
D	Fyuu_the_Seabellow	176	1	14286:C,624:C,4360:U,4443:U,4514:R		
D	Ghast_blm	176	0	880:C,940:U,1055:R,4876:VR,4877:VR,4878:VR		
D	Ghast_war	176	0	880:C,940:U,1055:R,4876:VR,4877:VR,4878:VR		
D	Greatclaw	176	0	4400:C,881:U,1193:VR		
D	Grotto_Pugil	176	0	868:U,1055:VR		
D	Ironshell	176	0	4400:C,881:U,1055:VR		
D	Lagoon_Sahagin	176	0	1428:U,4638:VR,4618:VR,4719:R,4741:R,4613:R,4703:R,887:SR		
D	Lake_Sahagin	176	0	888:C,1664:U,4484:R,792:VR		
D	Marsh_Sahagin	176	0	1059:R,888:C,4484:R,624:R,4360:R,4443:VR,4514:VR,793:VR		
D	Masan	176	1	1271:A,924:VC,924:VC,930:C		
D	Mimic	176	1	1059:A		
D	Mindgazer_SSG	176	0	939:C,1291:R,4754:U		
D	Mousse_SSG	176	0	637:C,637:C		
D	Mouu_the_Waverider	176	1	16883:U,624:C,4360:R,4443:R,4484:VC,4514:R		
D	Namtar	176	1	880:A,1273:A,880:A,940:U		
D	Nightmare_Bats_NM_SSG	176	0	922:C,891:U,930:R,1133:VR		
D	Novv_the_Whitehearted	176	1	624:C,4360:U,4443:U,4741:U,4719:U,4613:R,4618:R,13804:C		
D	Ocean_Sahagin	176	1	1439:VC,4484:C,16855:R		
D	Ooze	176	0	637:C,637:C,1055:R		
D	Pahh_the_Gullcaller	176	1	16882:VC,624:C,4360:R,4443:R,4514:R		
D	Pond_Sahagin	176	0	888:VC,1664:U,4484:R,792:VR		
D	Qull_the_Shellbuster	176	1	17503:C,624:C,4360:C,4443:U,4514:R		
D	Razorjaw_Pugil	176	0	868:U,1059:R		
D	Riparian_Sahagin	176	0	888:C,1664:U,1542:R,1055:VR,792:VR		
D	Rivulet_Sahagin	176	0	888:U,4579:U,1055:R,4704:U,4718:R		
D	Robber_Crab_SSG	176	0	4400:C,881:U,1193:VR		
D	Rock_Crab	176	0	4400:C,881:U,1059:R,936:VR		
D	Rock_Crab_fished	176	0	4400:C,881:U,1059:R,936:VR		
D	Royal_Leech	176	0	1979:VC,1979:VC,1125:VR		
D	Sahagin_Parasite	176	0	924:U,930:R,1125:VR		
D	Sea_Bonze	176	0	888:C,4484:VR		
D	Sea_Hog	176	1	1274:A,4484:A,4484:A,4484:A		
D	Seww_the_Squidlimbed	176	1	1483:A		
D	Shore_Sahagin	176	0	1427:U,888:U,887:VR		
D	Spring_Sahagin	176	0	4290:U,4484:U,4701:U,1481:VR		
D	Swamp_Sahagin	176	0	1059:R,888:C,624:R,4484:R,4443:VR,793:VR,4360:VR,4514:SR		
D	Thunder_Elemental	176	0	4108:A,4108:C,4108:C		
D	Undead_Bats_SSG	176	0	922:C,891:U,924:VR		
D	Vampire_Bat	176	0	922:C,891:U,924:R,1055:R		
D	Voll_the_Sharkfinned	176	1	13875:U,624:C,4360:U,4443:VR,4484:U		
D	Water_Elemental	176	0	4109:A,4109:C,4109:C		
D	Worr_the_Clawfisted	176	1	17504:C,624:C,4360:U,4443:U,4514:R		
D	Wuur_the_Sandcomber	176	1	18137:U,624:C,4360:U,4443:U,4514:R		
D	Yarr_the_Pearleyed	176	1	624:C,4443:U,4360:U,4484:C,4514:R,4613:VR,4750:R,4719:VR,4741:VR,4618:VR		
D	Zuug_the_Shoreleaper	176	1	16884:C,624:C,4360:U,4443:R,4514:R		
D	Air_Elemental	177	0	4106:A,4106:C,4106:C		
D	Brigandish_Blade	177	1	1420:A,1420:C,1441:VC		
D	Caretaker	177	0	1165:R,914:U		
D	Detector	177	0	1060:R		
D	Dustbuster	177	0	1060:VR,1430:U,954:C,914:U		
D	Earth_Elemental	177	0	4107:A,4107:C,4107:C		
D	Enkidu	177	0	644:C,955:R		
D	Fire_Elemental	177	0	4104:A,4104:C,4104:C		
D	Ice_Elemental	177	0	4105:A,4105:C,4105:C		
D	Mimic	177	1	1060:A		
D	Mystic_Weapon	177	0	1060:R		
D	Ornamental_Weapon	177	0	1060:R		
D	Steam_Cleaner	177	1	1418:A,1418:C,1441:C,17511:U,1445:R		
D	Thunder_Elemental	177	0	4108:A,4108:C,4108:C		
D	Water_Elemental	177	0	4109:A,4109:C,4109:C		
D	Zipacna	177	1	1424:A,1424:C,1442:C,17804:U		
D	Air_Elemental	178	0	4106:A,4106:C,4106:C		
D	Aura_Butler	178	0	1165:R,914:U		
D	Aura_Gear	178	0	1165:R,914:U		
D	Aura_Pot	178	0	954:U,1430:U,914:R,1195:R		
D	Aura_Sculpture	178	0	644:C,3541:U,3543:R,955:R		
D	Aura_Statue	178	0	644:U,955:R,1132:VR,2388:VR		
D	Dark_Elemental	178	0	4111:A,4111:C,4111:C		
D	Earth_Elemental	178	0	4107:A,4107:C,4107:C		
D	Faust	178	1	1421:A,1421:C,1442:C,16838:U		
D	Fire_Elemental	178	0	4104:A,4104:C,4104:C		
D	Ice_Elemental	178	0	4105:A,4105:C,4105:C		
D	Kirin	178	1	17567:C,12562:C,4748:U,4818:U		
D	Mother_Globe	178	1	1419:A,1419:C,1441:C,17774:U		
D	Olla_Grande	178	1	1425:A,1425:C,1441:C,16956:U,1445:R		
D	Thunder_Elemental	178	0	4108:A,4108:C,4108:C		
D	Ullikummi	178	1	1423:A,1423:C,1442:C,18199:U		
D	Water_Elemental	178	0	4109:A,4109:C,4109:C		
D	Ancient_Bat_LDT_MoS	184	0	922:C,924:VR		
D	Bogy_LDT	184	0	540:C,940:R,529:VR		
D	Chaos_Idol	184	0	1165:R,914:U		
D	Epialtes	184	1	497:A,499:C,14018:U,12290:VC		
D	Eurymedon	184	1	497:A,499:C,14018:U,12290:VC		
D	Giant_Gatekeeper	184	0	1538:VR		
D	Giant_Guard	184	0	1538:VR		
D	Giant_Lobber	184	0	1199:R		
D	Giant_Sentry	184	0	1538:VR		
D	Gigas_Hallwatcher	184	0	1036:R		
D	Gigas_Punisher	184	0	1036:R		
D	Gigas_Sculptor	184	0	1036:R		
D	Goblin_Leecher	184	0	4666:R,4680:R,4667:R,4681:VR,4733:R,4745:R,4744:VR,4746:VR,12473:VR,12729:VR,12857:VR,12985:VR		
D	Goblin_Mugger	184	0	12449:VR,12705:VR,12833:VR,12961:VR		
D	Hippolytos	184	1	497:A,499:C,14018:U,12290:VC		
D	Light_Elemental	184	0	4110:A,4110:C,4110:C		
D	Magic_Pot	184	0	954:C,914:U		
D	Magic_Urn	184	0	954:C,914:U,1036:VR		
D	Seeker_Bats_LDT	184	0	922:C		
D	Thunder_Elemental	184	0	4108:A,4108:C,4108:C		
D	Tyrant	184	1	2845:U		
D	Arch_Overlord_Tombstone	185	1	11774:U,19790:U,11816:U,3495:C,1474:U,1470:R,749:R,748:R,1453:VR,1452:VR		
D	Bladeburner_Rokgevok	185	1	3405:A,11772:C,1453:VR,3495:C,1516:VR,1517:VR,1519:VR		
D	Bloodfist_Voshgrosh	185	1	3407:A,11773:C,1453:VR,3495:C,1516:VR,1517:VR,1519:VR		
D	Overlords_Tombstone	185	1	3404:A,1474:U,749:R,3495:R,1470:VR,748:VR,1452:VR,1453:VR		
D	Reapertongue_Gadgquok	185	1	3353:VC,1453:VR,3495:R,1516:VR,1517:VR,1519:VR		
D	Serjeant_Tombstone	185	0	1474:U,749:VR,1470:VR,748:VR,1452:VR		
D	Spellspear_Djokvukk	185	1	3408:A,10973:C,1453:VR,3495:C,1516:VR,1517:VR,1519:VR		
D	Steelshank_Kratzvatz	185	1	3406:A,10972:C,1453:VR,3495:C,1516:VR,1517:VR,1519:VR		
D	Vanguard_Amputator	185	0	1516:VR,1517:VR,1519:VR,3495:VR		
D	Vanguard_Backstabber	185	0	1516:VR,1517:VR,1519:VR,3495:VR,3382:R		
D	Vanguard_Bugler	185	0	1516:VR,1517:VR,1519:VR,3495:VR,3381:R		
D	Vanguard_Dollmaster	185	0	1516:VR,1517:VR,1519:VR,3495:VR,3382:R		
D	Vanguard_Footsoldier	185	0	1516:VR,1517:VR,1519:VR,3495:VR		
D	Vanguard_Grappler	185	0	1516:VR,1517:VR,1519:VR,3495:VR,3381:R		
D	Vanguard_Gutslasher	185	0	1516:VR,1517:VR,1519:VR,3495:VR,3381:R		
D	Vanguard_Hawker	185	0	1516:VR,1517:VR,1519:VR,3495:VR,3383:R		
D	Vanguard_Impaler	185	0	1516:VR,1517:VR,1519:VR,3495:VR,3383:R		
D	Vanguard_Mesmerizer	185	0	1516:VR,1517:VR,1519:VR,3495:VR,3383:R		
D	Vanguard_Neckchopper	185	0	1516:VR,1517:VR,1519:VR,3495:VR,3382:R		
D	Vanguard_Pillager	185	0	1516:VR,1517:VR,1519:VR,3495:VR		
D	Vanguard_Predator	185	0	1516:VR,1517:VR,1519:VR,3495:VR		
D	Vanguard_Trooper	185	0	1516:VR,1517:VR,1519:VR,3495:VR,3381:R		
D	Vanguard_Vexer	185	0	1516:VR,1517:VR,1519:VR,3495:VR		
D	Voidstreaker_Butchnotch	185	1	3353:VC,1453:VR,3495:R,1516:VR,1517:VR,1519:VR		
D	Wyrmgnasher_Bjakdek	185	1	3353:VC,1453:VR,3495:R,1516:VR,1517:VR,1519:VR		
D	Adamantking_Effigy	186	0	1474:U,749:VR,1470:VR,748:VR,1455:VR		
D	Arch_GuDha_Effigy	186	1	11670:U,18519:U,11817:U,1474:U,749:R,3496:U,1470:VR,748:VR,1455:VR,1456:VR		
D	BuBho_Truesteel	186	1	3413:A,19767:C,1469:VR,1470:VR,1521:VR,1456:VR,3496:C		
D	GiPha_Manameister	186	1	3354:VC,1469:VR,1470:VR,1521:VR,3496:R,1456:VR		
D	GuDha_Effigy	186	1	3409:A,1474:U,749:R,3496:R,1470:VR,748:VR,1455:VR,1456:VR		
D	GuNhi_Noondozer	186	1	3354:VC,1469:VR,1470:VR,1521:VR,3496:R,1456:VR		
D	KoDho_Cannonball	186	1	3354:VC,1469:VR,1470:VR,1521:VR,3496:R,1456:VR		
D	RaGho_Darkfount	186	1	3411:A,11776:C,1469:VR,1470:VR,1521:VR,1456:VR,3496:C		
D	Vanguard_Beasttender	186	0	1469:VR,1470:VR,1521:VR,3496:VR,3386:R		
D	Vanguard_Beasttender_Large	186	0	3386:R,1469:VR,1470:VR,1521:VR,3496:U		
D	Vanguard_Constable	186	0	1469:VR,1470:VR,1521:VR,3496:VR,3386:R		
D	Vanguard_Constable_Large	186	0	3386:R,1469:VR,1470:VR,1521:VR,3496:U		
D	Vanguard_Defender	186	0	1469:VR,1470:VR,1521:VR,3496:VR,3384:R		
D	Vanguard_Defender_Large	186	0	3384:R,1469:VR,1470:VR,1521:VR,3496:U		
D	Vanguard_Drakekeeper	186	0	1469:VR,1470:VR,1521:VR,3496:VR,3385:R		
D	Vanguard_Drakekeeper_Large	186	0	3385:R,1469:VR,1470:VR,1521:VR,3496:U		
D	Vanguard_Hatamoto	186	0	1469:VR,1470:VR,1521:VR,3496:VR,3385:R		
D	Vanguard_Hatamoto_Large	186	0	3385:R,1469:VR,1470:VR,1521:VR,3496:U		
D	Vanguard_Kusa	186	0	1469:VR,1470:VR,1521:VR,3496:VR,3384:R		
D	Vanguard_Kusa_Large	186	0	3384:R,1469:VR,1470:VR,1521:VR,3496:U		
D	Vanguard_Mason	186	0	1469:VR,1470:VR,1521:VR,3496:VR,3387:R		
D	Vanguard_Mason_Large	186	0	3387:R,1469:VR,1470:VR,1521:VR,3496:U		
D	Vanguard_Militant	186	0	1469:VR,1470:VR,1521:VR,3496:VR,3385:R		
D	Vanguard_Militant_Large	186	0	3385:R,1469:VR,1470:VR,1521:VR,3496:U		
D	Vanguard_Minstrel	186	0	1469:VR,1470:VR,1521:VR,3496:VR,3387:R		
D	Vanguard_Minstrel_Large	186	0	3387:R,1469:VR,1470:VR,1521:VR,3496:U		
D	Vanguard_Protector	186	0	1469:VR,1470:VR,1521:VR,3496:VR,3387:R		
D	Vanguard_Protector_Large	186	0	3387:R,1469:VR,1470:VR,1521:VR,3496:U		
D	Vanguard_Purloiner	186	0	1469:VR,1470:VR,1521:VR,3496:VR,3386:R		
D	Vanguard_Purloiner_Large	186	0	3386:R,1469:VR,1470:VR,1521:VR,3496:U		
D	Vanguard_Thaumaturge	186	0	1469:VR,1470:VR,1521:VR,3496:VR,3387:R		
D	Vanguard_Thaumaturge_Large	186	0	3387:R,1469:VR,1470:VR,1521:VR,3496:U		
D	Vanguard_Undertaker	186	0	1469:VR,1470:VR,1521:VR,3496:VR,3386:R		
D	Vanguard_Undertaker_Large	186	0	3386:R,1469:VR,1470:VR,1521:VR,3496:U		
D	Vanguard_Vigilante	186	0	1469:VR,1470:VR,1521:VR,3496:VR,3385:R		
D	Vanguard_Vigilante_Large	186	0	3385:R,1469:VR,1470:VR,1521:VR,3496:U		
D	Vanguard_Vindicator	186	0	1469:VR,1470:VR,1521:VR,3496:VR,3384:R		
D	Vanguard_Vindicator_Large	186	0	3384:R,1469:VR,1470:VR,1521:VR,3496:U		
D	Vazhe_Pummelsong	186	1	3412:A,17358:C,1469:VR,1470:VR,1521:VR,1456:VR,3496:C		
D	ZeVho_Fallsplitter	186	1	3354:VC,1469:VR,1470:VR,1521:VR,3496:R,1456:VR		
D	ZoPha_Forgesoul	186	1	3410:A,11775:C,1469:VR,1470:VR,1521:VR,1456:VR,3496:C		
D	Arch_Tzee_Xicu_Idol	187	1	10933:U,19295:U,11818:U,1474:U,748:VR,749:R,1470:VR,3497:U,1450:VR		
D	Avatar_Icon	187	0	1474:U,749:VR,1470:VR,748:VR,1449:VR		
D	Fuu_Tzapo_the_Blessed	187	1	3416:A,11030:C,1466:VR,1464:VR,1518:VR,1450:VR,3497:C		
D	Haa_Pevi_the_Stentorian	187	1	3355:VC,1466:VR,1464:VR,1518:VR,1450:VR,3497:R		
D	Loo_Hepe_the_Eyepiercer	187	1	3355:VC,1466:VR,1464:VR,1518:VR,1450:VR,3497:R		
D	Naa_Yixo_the_Stillrage	187	1	3417:A,11672:C,1466:VR,1464:VR,1518:VR,1450:VR,3497:C		
D	Tee_Zaksa_the_Ceaseless	187	1	3418:A,10932:C,1466:VR,1464:VR,1518:VR,1450:VR,3497:C		
D	Tzee_Xicu_Idol	187	1	3414:A,1474:U,748:VR,749:R,1470:VR,3497:R,1450:VR		
D	Vanguard_Assassin	187	0	1464:VR,1466:VR,1518:VR,3497:VR,3390:R		
D	Vanguard_Assassin_Large	187	0	3390:R,1464:VR,1466:VR,1518:VR,3497:U		
D	Vanguard_Chanter	187	0	1464:VR,1466:VR,1518:VR,3497:VR,3390:R		
D	Vanguard_Chanter_Large	187	0	3390:R,1464:VR,1466:VR,1518:VR,3497:U		
D	Vanguard_Exemplar	187	0	1464:VR,1466:VR,1518:VR,3497:VR,3389:R		
D	Vanguard_Exemplar_Large	187	0	3389:R,1464:VR,1466:VR,1518:VR,3497:U		
D	Vanguard_Inciter	187	0	1464:VR,1466:VR,1518:VR,3497:VR,3388:R		
D	Vanguard_Inciter_Large	187	0	3388:R,1464:VR,1466:VR,1518:VR,3497:U		
D	Vanguard_Liberator	187	0	1464:VR,1466:VR,1518:VR,3497:VR,3389:R		
D	Vanguard_Liberator_Large	187	0	3389:R,1464:VR,1466:VR,1518:VR,3497:U		
D	Vanguard_Ogresoother	187	0	1464:VR,1466:VR,1518:VR,3497:VR,3391:R		
D	Vanguard_Ogresoother_Large	187	0	3391:R,1464:VR,1466:VR,1518:VR,3497:U		
D	Vanguard_Oracle	187	0	1464:VR,1466:VR,1518:VR,3497:VR,3388:R		
D	Vanguard_Oracle_Large	187	0	3388:R,1464:VR,1466:VR,1518:VR,3497:U		
D	Vanguard_Partisan	187	0	1464:VR,1466:VR,1518:VR,3497:VR,3389:R		
D	Vanguard_Partisan_Large	187	0	3389:R,1464:VR,1466:VR,1518:VR,3497:U		
D	Vanguard_Persecutor	187	0	1464:VR,1466:VR,1518:VR,3497:VR,3391:R		
D	Vanguard_Persecutor_Large	187	0	3391:R,1464:VR,1466:VR,1518:VR,3497:U		
D	Vanguard_Prelate	187	0	1464:VR,1466:VR,1518:VR,3497:VR,3389:R		
D	Vanguard_Prelate_Large	187	0	3389:R,1464:VR,1466:VR,1518:VR,3497:U		
D	Vanguard_Priest	187	0	1464:VR,1466:VR,1518:VR,3497:VR,3390:R		
D	Vanguard_Priest_Large	187	0	3390:R,1464:VR,1466:VR,1518:VR,3497:U		
D	Vanguard_Salvager	187	0	1464:VR,1466:VR,1518:VR,3497:VR,3388:R		
D	Vanguard_Salvager_Large	187	0	3388:R,1464:VR,1466:VR,1518:VR,3497:U		
D	Vanguard_Sentinel	187	0	1464:VR,1466:VR,1518:VR,3497:VR,3391:R		
D	Vanguard_Sentinel_Large	187	0	3391:R,1464:VR,1466:VR,1518:VR,3497:U		
D	Vanguard_Skirmisher	187	0	1464:VR,1466:VR,1518:VR,3497:VR,3391:R		
D	Vanguard_Skirmisher_Large	187	0	3391:R,1464:VR,1466:VR,1518:VR,3497:U		
D	Vanguard_Visionary	187	0	1464:VR,1466:VR,1518:VR,3497:VR,3388:R		
D	Vanguard_Visionary_Large	187	0	3388:R,1464:VR,1466:VR,1518:VR,3497:U		
D	Wuu_Qoho_the_Razorclaw	187	1	3355:VC,1466:VR,1464:VR,1518:VR,1450:VR,3497:R		
D	Xoo_Kaza_the_Solemn	187	1	3355:VC,1466:VR,1464:VR,1518:VR,1450:VR,3497:R		
D	Xuu_Bhoqa_the_Enigma	187	1	3415:A,11671:C,1466:VR,1464:VR,1518:VR,1450:VR,3497:C		
D	Anvilix_Sootwrists	188	1	3356:C,1470:VR,1520:VR		
D	Arch_Goblin_Golem	188	1	19141:U,11819:U,18811:U,1474:U,748:VR,749:R,1470:VR		
D	Bandrix_Rockjaw	188	1	3356:C,1470:VR,1520:VR		
D	Blazox_Boneybod	188	1	3356:C,1470:VR,1520:VR		
D	Bootrix_Jaggedelbow	188	1	3356:C,1470:VR,1520:VR		
D	Buffrix_Eargone	188	1	3356:C,1470:VR,1520:VR		
D	Cloktix_Longnail	188	1	3356:C,1470:VR,1520:VR		
D	Distilix_Stickytoes	188	1	3356:C,1470:VR,1520:VR		
D	Elixmix_Hooknose	188	1	3356:C,1470:VR,1520:VR		
D	Eremix_Snottynostril	188	1	3356:C,1470:VR,1520:VR		
D	Feralox_Honeylips	188	1	3421:A,19762:C,1470:VR,1520:VR		
D	Gabblox_Magpietongue	188	1	3356:C,1470:VR,1520:VR		
D	Goblin_Golem	188	1	3419:A,1474:U,748:VR,749:R,1470:VR		
D	Goblin_Replica	188	0	1474:U,749:VR,1470:VR,748:VR		
D	Hermitrix_Toothrot	188	1	3356:C,1470:VR,1520:VR		
D	Humnox_Drumbelly	188	1	3356:C,1470:VR,1520:VR		
D	Jabbrox_Grannyguise	188	1	3356:C,1470:VR,1520:VR		
D	Jabkix_Pigeonpecs	188	1	3356:C,1470:VR,1520:VR		
D	Karashix_Swollenskull	188	1	3356:C,1470:VR,1520:VR		
D	Kikklix_Longlegs	188	1	3356:C,1470:VR,1520:VR		
D	Lurklox_Dhalmelneck	188	1	3356:C,1470:VR,1520:VR		
D	Mobpix_Mucousmouth	188	1	3356:C,1470:VR,1520:VR		
D	Morgmox_Moldnoggin	188	1	3356:C,1470:VR,1520:VR		
D	Mortilox_Wartpaws	188	1	3356:C,1470:VR,1520:VR		
D	Prowlox_Barrelbelly	188	1	3356:C,1470:VR,1520:VR		
D	Quicktrix_Hexhands	188	1	3420:A,10974:C,1470:VR,1520:VR		
D	Rutrix_Hamgams	188	1	3356:C,1470:VR,1520:VR		
D	Scourquix_Scaleskin	188	1	3422:A,11031:C,1470:VR,1520:VR		
D	Scruffix_Shaggychest	188	1	3356:C,1470:VR,1520:VR		
D	Slystix_Megapeepers	188	1	3356:C,1470:VR,1520:VR		
D	Smeltix_Thickhide	188	1	3356:C,1470:VR,1520:VR		
D	Snypestix_Eaglebeak	188	1	3356:C,1470:VR,1520:VR		
D	Sparkspox_Sweatbrow	188	1	3356:C,1470:VR,1520:VR		
D	Ticktox_Beadyeyes	188	1	3356:C,1470:VR,1520:VR		
D	Trailblix_Goatmug	188	1	3356:C,1470:VR,1520:VR		
D	Tufflix_Loglimbs	188	1	3356:C,1470:VR,1520:VR		
D	Tymexox_Ninefingers	188	1	3356:C,1470:VR,1520:VR		
D	Vanguard_Alchemist	188	0	1470:VR,1520:VR,3394:R		
D	Vanguard_Alchemist_Large	188	0	3394:R,1470:VR,1520:VR		
D	Vanguard_Ambusher	188	0	1470:VR,1520:VR,3392:R		
D	Vanguard_Ambusher_Large	188	0	3392:R,1470:VR,1520:VR		
D	Vanguard_Armorer	188	0	1470:VR,1520:VR,3393:R		
D	Vanguard_Armorer_Large	188	0	3393:R,1470:VR,1520:VR		
D	Vanguard_Dragontamer	188	0	1470:VR,1520:VR,3393:R		
D	Vanguard_Dragontamer_Large	188	0	3393:R,1470:VR,1520:VR		
D	Vanguard_Enchanter	188	0	1470:VR,1520:VR,3392:R		
D	Vanguard_Enchanter_Large	188	0	3392:R,1470:VR,1520:VR		
D	Vanguard_Hitman	188	0	1470:VR,1520:VR,3394:R		
D	Vanguard_Hitman_Large	188	0	3394:R,1470:VR,1520:VR		
D	Vanguard_Maestro	188	0	1470:VR,1520:VR,3394:R		
D	Vanguard_Maestro_Large	188	0	3394:R,1470:VR,1520:VR		
D	Vanguard_Necromancer	188	0	1470:VR,1520:VR,3392:R		
D	Vanguard_Necromancer_Large	188	0	3392:R,1470:VR,1520:VR		
D	Vanguard_Pathfinder	188	0	1470:VR,1520:VR,3395:R		
D	Vanguard_Pathfinder_Large	188	0	3395:R,1470:VR,1520:VR		
D	Vanguard_Pitfighter	188	0	1470:VR,1520:VR,3395:R		
D	Vanguard_Pitfighter_Large	188	0	3395:R,1470:VR,1520:VR		
D	Vanguard_Ronin	188	0	1470:VR,1520:VR,3395:R		
D	Vanguard_Ronin_Large	188	0	3395:R,1470:VR,1520:VR		
D	Vanguard_Shaman	188	0	1470:VR,1520:VR,3393:R		
D	Vanguard_Shaman_Large	188	0	3393:R,1470:VR,1520:VR		
D	Vanguard_Smithy	188	0	1470:VR,1520:VR,3395:R		
D	Vanguard_Smithy_Large	188	0	3395:R,1470:VR,1520:VR		
D	Vanguard_Tinkerer	188	0	1470:VR,1520:VR,3392:R		
D	Vanguard_Tinkerer_Large	188	0	3392:R,1470:VR,1520:VR		
D	Vanguard_Welldigger	188	0	1470:VR,1520:VR,3393:R		
D	Vanguard_Welldigger_Large	188	0	3393:R,1470:VR,1520:VR		
D	Wasabix_Callusdigit	188	1	3356:C,1470:VR,1520:VR		
D	Wilywox_Tenderpalm	188	1	3423:A,11032:C,1470:VR,1520:VR		
D	Wyrmwix_Snakespecs	188	1	3356:C,1470:VR,1520:VR		
D	Ankou	190	1	18604:VC		
D	Barbastelle	190	1	17967:C		
D	Carrion_Worm	190	0	768:C,640:U,642:R,736:VR		
D	Cemetery_Cherry	190	1	17070:R,722:R		
D	Cherry_Sapling	190	0	953:VC,574:R		
D	Crypt_Ghost	190	0	825:C,940:U,12922:U,529:R,1027:VR		
D	Ding_Bats	190	0	922:C,1112:U		
D	Enchanted_Bones_blm	190	0	880:C		
D	Enchanted_Bones_war	190	0	880:C		
D	Goblin_Ambusher	190	0	937:C,2757:R,1027:VR,12440:VR,12696:VR,12824:VR,12952:VR		
D	Goblin_Butcher	190	0	2757:R,1027:VR,12432:VR,12688:VR,12816:VR,12944:VR		
D	Goblin_Gambler	190	0	2757:R,952:R,12473:VR,12729:VR,12857:VR,12985:VR		
D	Goblin_Gruel	190	0	13364:R,1027:R		
D	Goblin_Leecher	190	0	2757:R,4666:R,4680:R,4667:R,4681:VR,4733:R,4745:R,4744:VR,4746:VR,12473:VR,12729:VR,12857:VR,12985:VR		
D	Goblin_Mugger	190	0	2757:R,12449:VR,12705:VR,12833:VR,12961:VR		
D	Goblin_Thug	190	0	4387:C,12448:VR,12704:VR,12832:VR,12960:VR		
D	Goblin_Tinkerer	190	0	1027:VR,2757:R,12432:VR,12688:VR,12816:VR,12944:VR		
D	Goblin_Weaver	190	0	817:R,824:VR,818:VR,825:VR,12472:VR,12728:VR,12856:VR,12984:VR		
D	Grave_Bat	190	0	922:U,891:U,924:VR		
D	Gwyllgi	190	1	15940:C		
D	Hati	190	0	858:C,940:U		
D	Locus_Armet_Beetle	190	0	846:C,889:U,894:R		
D	Locus_Cutlass_Scorpion	190	0	897:VC,896:U,1473:R		
D	Locus_Dire_Bat	190	0	922:C,924:VR		
D	Locus_Hati	190	0	858:C,940:U		
D	Locus_Lemures	190	0	940:C,827:U		
D	Locus_Spartoi_Sorcerer	190	0	880:VC,940:C,4759:VR,4788:VR,4789:VR,4760:VR,4814:VR		
D	Locus_Spartoi_Warrior	190	0	880:VC,940:VR		
D	Locus_Thousand_Eyes	190	0	939:C,4754:R		
D	Locus_Tomb_Worm	190	0	768:C,640:U,642:R,736:VR		
D	Mouse_Bat_KRT	190	0	922:C,891:U,924:VR		
D	Nachzehrer_blm	190	0	880:C,1027:R		
D	Nachzehrer_war	190	0	880:C,1027:R		
D	Plague_Bats	190	0	1027:R,922:C		
D	Rock_Eater_KRT	190	0	768:A,640:C,642:U,13440:R,1027:R		
D	Spartoi_Sorcerer	190	0	880:VC,940:C,4759:VR,4788:VR,4789:VR,4760:VR,4814:VR		
D	Spartoi_Warrior	190	0	880:VC,940:VR		
D	Spook	190	0	825:C,940:C,13613:U,529:R		
D	Stone_Eater	190	0	13440:R,768:VC,640:C,642:U		
D	Tomb_Bat	190	0	1027:R,922:C,891:U,924:VR		
D	Vrtra	190	1	1712:A,1712:A,1713:A,1713:A,15175:C		
D	Wind_Bats_KRT	190	0	922:C		
D	Chocoboleech	191	1	18412:A		
D	Coral_Crab_Dangruf	191	0	936:C,4400:VR		
D	Couloir_Leech	191	0	924:U		
D	Fire_Elemental_SA	191	1	4104:A,4104:C,4104:C		
D	Fume_Lizard	191	0	926:C,4362:U		
D	Geyser_Lizard	191	1	12567:C,852:C,4362:C		
D	Goblin_Ambusher	191	0	937:C,2758:R,1028:VR,12440:VR,12696:VR,12824:VR,12952:VR		
D	Goblin_Bladesmith	191	0	3541:R,3543:R,12432:VR,12688:VR,12816:VR,12944:VR		
D	Goblin_Brigand	191	0	12449:VR,12705:VR,12833:VR,12961:VR		
D	Goblin_Bushwhacker	191	0	3541:R,3543:R,937:U,12440:VR,12696:VR,12824:VR,12952:VR		
D	Goblin_Butcher	191	0	2758:R,1028:VR,12432:VR,12688:VR,12816:VR,12944:VR		
D	Goblin_Conjurer	191	0	3541:R,3543:R,12473:VR,12729:VR,12857:VR,12985:VR		
D	Goblin_Fisher	191	0	17390:R,17389:VR,17383:SR,17388:VR,12448:VR,12704:VR,12832:VR,12960:VR		
D	Goblin_Headsman	191	0	12432:VR,12688:VR,12816:VR,12944:VR		
D	Goblin_Healer	191	0	12473:VR,12729:VR,12857:VR,12985:VR		
D	Goblin_Thug	191	0	4387:C,12448:VR,12704:VR,12832:VR,12960:VR		
D	Goblin_Tinkerer	191	0	1028:VR,12432:VR,12944:VR,12688:VR,12816:VR		
D	Goblin_Weaver	191	0	817:R,824:VR,818:VR,825:VR,12472:VR,12728:VR,12856:VR,12984:VR		
D	Hoarder_Hare	191	0	856:U,4358:C		
D	Land_Crab_fished	191	0	936:C,4400:R,881:VR		
D	Natty_Gibbon	191	0	3541:R,3543:R,17296:C,4468:U		
D	Prim_Pika	191	0	4358:C,534:U		
D	Rock_Lizard	191	0	926:C		
D	Steam_Lizard	191	0	926:C,4362:U,1028:R		
D	Stone_Eater	191	0	13475:R,768:VC,1108:C,642:U		
D	Teporingo	191	1	19045:VC		
D	Thread_Leech_fished	191	0	924:U		
D	Trimmer	191	0	3541:R,3543:R,4400:C,881:U,1193:VR		
D	Wadi_Crab	191	0	936:C,4400:VR		
D	Wadi_Hare	191	0	4358:C,534:C		
D	Wadi_Leech	191	0	924:U		
D	Wadi_Leech_fished	191	0	924:U		
D	Witchetty_Grub	191	0	768:C,1108:U,642:R		
D	Balloon	192	0	928:C,17316:U,12796:R		
D	Battle_Bat	192	0	922:C,1029:R,924:VR		
D	Battue_Bats	192	0	922:C		
D	Blade_Bat_Inner_Horutoto	192	0	922:C,924:VR		
D	Blob	192	0	1029:VR		
D	Boggart	192	0	4716:R		
D	Covin_Bat	192	0	922:C,924:VR		
D	Deathwatch_Beetle	192	0	846:C,889:U,894:R		
D	Goblin_Flesher	192	0	12432:VR,12688:VR,12816:VR,12944:VR		
D	Goblin_Gambler	192	0	1029:VR,952:R,12473:SR,12729:SR,12857:SR,12985:SR		
D	Goblin_Leecher	192	0	2759:R,1029:VR,4666:R,4680:R,4667:R,4681:VR,4733:R,4745:R,4744:VR,4746:VR,12473:VR,12729:VR,12857:VR,12985:VR		
D	Goblin_Lurcher	192	0	4387:C,12448:VR,12704:VR,12832:VR,12960:VR		
D	Goblin_Metallurgist	192	0	12432:VR,12688:VR,12816:VR,12944:VR		
D	Goblin_Mugger	192	0	2759:R,1029:VR,12449:VR,12705:VR,12833:VR,12961:VR		
D	Goblin_Thug	192	0	4387:C,12448:VR,12704:VR,12832:VR,12960:VR		
D	Goblin_Trailblazer	192	0	937:C,12440:VR,12696:VR,12824:VR,12952:VR		
D	Goblin_Weaver	192	0	817:R,824:VR,818:VR,825:VR,12472:VR,12728:VR,12856:VR,12984:VR		
D	Magicked_Bones_club	192	0	880:C,16753:VR		
D	Magicked_Bones_dagger	192	0	880:C,16753:VR		
D	Maltha	192	1	14464:VC,637:VC		
D	Nocuous_Weapon	192	1	19044:C		
D	Skinnymajinx	192	0	880:C		
D	Skinnymalinks	192	0	880:C,940:U		
D	Slendlix_Spindlethumb	192	1	11494:U		
D	Troika_Bats	192	0	922:C		
D	Wendigo_blm	192	0	880:C,544:R,4824:VR		
D	Wendigo_war	192	0	880:C,16447:U		
D	Will-o-the-Wisp	192	0	928:C,17316:U		
D	Agar_Agar	193	1	16030:U		
D	Air_Elemental	193	0	4106:A,4106:C,4106:C,1030:R		
D	Air_Elemental_SA	193	1	4106:A,4106:C,4106:C,1030:R		
D	Ancient_Bat	193	0	922:C,924:VR		
D	Bilis_Leech	193	0	924:U		
D	Blood_Bunny	193	0	856:U,4358:C		
D	Bombast	193	1	16017:C		
D	Buds_Bunny	193	0	856:U,4358:C		
D	Clipper	193	0	936:C,881:R		
D	Donggu	193	1	16022:C		
D	Dung_Beetle	193	0	846:C,889:U,894:R		
D	Fly_Agaric_OC	193	0	4374:C		
D	Gerwitzs_Axe	193	1	16681:A		
D	Gerwitzs_Sword	193	1	16940:A		
D	Goblin_Ambusher	193	0	937:C,12440:VR,12696:VR,12824:VR,12952:VR		
D	Goblin_Butcher	193	0	12432:VR,12688:VR,12816:VR,12944:VR		
D	Goblin_Furrier	193	0	1030:R,1531:R,850:VR,848:VR,855:SR,506:UR,12442:SR,12698:SR,12826:SR,12954:SR		
D	Goblin_Gambler	193	0	952:R,12473:VR,12729:VR,12857:VR,12985:VR		
D	Goblin_Leecher	193	0	4666:R,4680:R,4667:R,4681:VR,4733:R,4745:R,4744:VR,4746:VR,12473:VR,12729:VR,12857:VR,12985:VR		
D	Goblin_Mugger	193	0	12449:VR,12705:VR,12833:VR,12961:VR		
D	Goblin_Pathfinder	193	0	1030:R,1531:R,12817:VR,12433:VR,12689:VR,12945:VR		
D	Goblin_Shaman	193	0	1030:R,12474:UR,12730:UR,12858:UR,12986:UR		
D	Goblin_Smithy	193	0	1030:R,12424:VR,12808:VR,12680:VR,12936:VR		
D	Goblin_Tinkerer	193	0	12432:VR,12688:VR,12816:VR,12944:VR		
D	Goliath_Beetle_aggro	193	0	1030:VR,846:VC,889:C,894:U		
D	Hognosed_Bat	193	0	922:C,924:VR		
D	Jelly_MS_OC	193	0	637:U		
D	Morbolger	193	1	1013:A,920:VC,920:VC,920:VC		
D	Napalm	193	0	928:C,17316:U,1030:R,16522:R		
D	Poison_Leech_OC	193	0	924:U,1125:VR		
D	Rancid_Ooze_fished	193	0	637:C		
D	Seeker_Bats_MoS_Ord	193	0	922:C,2777:U		
D	Shrieker_OC	193	0	4374:C,4375:U		
D	Slash_Pine	193	0	953:C,575:U,572:R,17134:VR		
D	Snipper_OC	193	0	936:C,4400:R,881:VR		
D	Stag_Crab	193	0	936:C,4400:R,881:VR		
D	Stalking_Sapling_OC	193	0	953:C,573:U,572:R,575:VR		
D	Stink_Bats	193	0	922:C,2777:U		
D	Stroper	193	0	920:A,920:C,920:U,1030:R,13118:R		
D	Stroper_Chyme	193	0	637:U,637:U,1030:R,15551:VR		
D	Swagger_Spruce	193	0	953:C,573:U,572:R,575:R		
D	Targe_Beetle	193	0	846:C,889:U,894:R		
D	Thread_Leech_OC	193	0	924:U		
D	Thread_Leech_fished	193	0	924:U		
D	Vorpal_Bunny	193	0	856:U,4358:C		
D	Water_Elemental	193	0	4109:A,4109:C,4109:C,1030:R		
D	Will-o-the-Wisp	193	0	928:C,17316:U		
D	Ah_Puch	194	1	18610:VC		
D	Balloon_OHR	194	0	928:C,17316:U,17290:R		
D	Battue_Bats	194	0	922:C		
D	Black_Slime	194	0	637:C		
D	Blade_Bat	194	0	922:C,924:VR		
D	Bomb_King	194	1	928:A,13506:C,17316:VC		
D	Combat_OH	194	0	1029:VR,922:C,924:VR		
D	Desmodont	194	1	11531:C		
D	Doppelganger_Dio	194	1	940:A,16773:C		
D	Doppelganger_Gog	194	1	940:A,16863:C		
D	Eight_of_Batons	194	0	980:U		
D	Eight_of_Coins	194	0	1006:U		
D	Eight_of_Cups	194	0	967:U		
D	Eight_of_Swords	194	0	993:U		
D	Fetor_Bats	194	0	922:C		
D	Five_of_Batons	194	0	1029:R,977:U		
D	Five_of_Coins	194	0	1029:R,1003:U		
D	Five_of_Cups	194	0	1029:R,964:U		
D	Five_of_Swords	194	0	1029:R,990:U		
D	Four_of_Batons	194	0	976:U		
D	Four_of_Coins	194	0	1002:U		
D	Four_of_Cups	194	0	963:U		
D	Four_of_Swords	194	0	989:U		
D	Fuligo	194	0	637:U		
D	Ghoul_blm	194	0	880:U,4824:R,538:R		
D	Ghoul_war	194	0	880:U,4824:R,538:R		
D	Goblin_Ambusher	194	0	937:C,12440:VR,12696:VR,12824:VR,12952:VR		
D	Goblin_Butcher	194	0	12432:VR,12688:VR,12816:VR,12944:VR		
D	Goblin_Thug	194	0	4387:C,12448:VR,12704:VR,12832:VR,12960:VR		
D	Goblin_Tinkerer	194	0	12432:VR,12688:VR,12816:VR,12944:VR		
D	Goblin_Weaver	194	0	817:R,824:VR,818:VR,825:VR,12472:VR,12728:VR,12856:VR,12984:VR		
D	Jack_of_Batons	194	1	983:U		
D	Jack_of_Coins	194	1	1009:U		
D	Jack_of_Cups	194	1	970:U		
D	Jack_of_Swords	194	1	996:U		
D	Legalox_Heftyhind	194	1	2846:C		
D	Nine_of_Batons	194	0	981:U		
D	Nine_of_Coins	194	0	1007:U		
D	Nine_of_Cups	194	0	968:U		
D	Nine_of_Swords	194	0	994:U		
D	Queen_of_Coins	194	1	1010:U		
D	Queen_of_Swords	194	1	997:U		
D	Rotten_Jam	194	0	1029:VR		
D	Seven_of_Batons	194	0	979:U		
D	Seven_of_Coins	194	0	1005:U		
D	Seven_of_Cups	194	0	966:U		
D	Seven_of_Swords	194	0	992:U		
D	Six_of_Batons	194	0	1029:VR,978:U		
D	Six_of_Coins	194	0	1029:VR,1004:U		
D	Six_of_Cups	194	0	1029:VR,965:U		
D	Six_of_Swords	194	0	1029:VR,991:U		
D	Stink_Bats_OHR	194	0	922:C,1029:R		
D	Ten_of_Batons	194	0	982:U		
D	Ten_of_Coins	194	0	1008:U		
D	Ten_of_Cups	194	0	969:U,4718:R		
D	Ten_of_Swords	194	0	995:U		
D	Thorn_Bat	194	0	922:C,924:VR		
D	Three_of_Batons	194	0	975:U		
D	Three_of_Coins	194	0	1001:U		
D	Three_of_Cups	194	0	962:U		
D	Three_of_Swords	194	0	988:U		
D	Thunder_Elemental_SA	194	1	4108:A,4108:C,4108:C		
D	Two_of_Batons	194	0	974:U		
D	Two_of_Coins	194	0	1000:U		
D	Two_of_Cups	194	0	961:U		
D	Two_of_Swords	194	0	987:U		
D	Anemone	195	0	920:VC,920:C,920:C,13368:R		
D	Azer	195	0	1039:R,928:C,17316:U		
D	Blood_Soul	195	0	825:C,940:R,1039:R,529:VR		
D	Cwn_Cyrff	195	1	17709:VC		
D	Dark_Stalker_blm	195	0	1098:R,4876:VR,4877:VR,4878:R,940:VR		
D	Dark_Stalker_rng	195	0	1098:R,4876:VR,4877:VR,4878:R,940:VR		
D	Dark_Stalker_thf	195	0	1098:R,940:VR		
D	Dark_Stalker_war	195	0	1098:R,4876:VR,4877:VR,4878:R,940:VR		
D	Earth_Elemental	195	0	4107:A,4107:C,4107:C		
D	Fallen_Knight_EN	195	0	880:VC,1039:R,4876:VR,4877:VR,4878:VR		
D	Gazer	195	0	914:VC,939:VC,1289:R		
D	Haunt_EN	195	0	825:C,4788:U,1046:R,4814:R		
D	Hell_Hound	195	0	858:U,940:R		
D	Hellbound_Warlock	195	0	880:C		
D	Ice_Elemental	195	0	4105:A,4105:C,4105:C		
D	Ice_Elemental_SA	195	1	4105:A,4105:C,4105:C		
D	Ka_blm	195	0	1039:R,940:VR,4878:VR,4876:VR,4877:VR		
D	Ka_rng	195	0	1039:R,940:VR,4878:VR,4876:VR,4877:VR		
D	Ka_thf	195	0	1039:R,940:VR,4878:VR,4876:VR,4877:VR		
D	Ka_war	195	0	1039:R,940:VR,4878:VR,4876:VR,4877:VR		
D	Lich	195	0	1088:C,880:C,1039:R		
D	Lich_C_Magnus	195	0	880:A,17072:C		
D	Lost_Soul_blm_EN	195	0	880:C		
D	Lost_Soul_war_EN	195	0	880:C		
D	Marchosias	195	0	858:U,940:R		
D	Mimic	195	1	1046:A		
D	Mummy	195	0	1039:R,880:C,4860:VR,4876:VR,4877:VR,4878:VR		
D	Nekros_Hound	195	0	858:C,940:U		
D	Puroboros_EN_GC	195	0	928:C,17316:U		
D	Revenant_NGS_EN_GC	195	0	825:C,940:R,529:VR		
D	Shade_drk	195	0	940:U,4860:R,4878:VR,4876:VR,4877:VR		
D	Shade_rng	195	0	940:U,4860:R,4878:VR,4876:VR,4877:VR		
D	Shade_thf	195	0	940:U,4860:R,4878:VR,4876:VR,4877:VR		
D	Shade_war	195	0	940:U,4860:R,4878:VR,4876:VR,4877:VR		
D	Skull_of_Envy	195	1	784:A,16870:U		
D	Skull_of_Gluttony	195	1	801:A,16830:U		
D	Skull_of_Greed	195	1	810:A,16831:U		
D	Skull_of_Lust	195	1	797:A,16765:U		
D	Skull_of_Pride	195	1	791:A,17522:U		
D	Skull_of_Sloth	195	1	805:A,17136:U		
D	Skull_of_Wrath	195	1	803:A,16679:U		
D	Spriggan_blm	195	0	1046:R,940:VR		
D	Spriggan_rng	195	0	1046:R,940:VR		
D	Spriggan_thf	195	0	1046:R,940:VR		
D	Spriggan_war	195	0	1046:R,940:VR		
D	Tomb_Mage	195	0	880:C,4759:R,1046:R		
D	Tomb_Warrior	195	0	880:C,1046:R		
D	Tomb_Wolf	195	0	1039:R,858:C,940:U		
D	Utukku_EN_FY	195	0	1039:VR,825:C,940:U,529:VR		
D	Accursed_Soldier	196	0	880:C,940:U		
D	Accursed_Sorcerer	196	0	880:C		
D	Amphisbaena	196	0	768:C,640:C,642:R,736:VR,1031:VR		
D	Asphyxiated_Amsel	196	1	825:A,13512:C,940:U,529:VR		
D	Bandersnatch	196	0	858:U,940:R		
D	Banshee_GM	196	0	825:C,940:U,4871:R,1031:R,529:VR		
D	Blind_Moby	196	1	563:A,868:VC		
D	Bogy	196	0	540:C,940:R,529:VR		
D	Burned_Bergmann	196	1	825:A,13510:C,940:U,529:VR		
D	Crushed_Krause	196	1	825:A,13508:C,940:U,529:VR		
D	Earth_Elemental	196	0	4107:A,4107:C,4107:C,1031:R		
D	Earth_Elemental_SA	196	1	4107:A,4107:C,4107:C		
D	Feu_Follet	196	0	928:C,17316:U,1031:VR		
D	Fly_Agaric_GM	196	0	4374:C,4373:U		
D	Foul_Meat	196	0	849:U,940:C,13120:U		
D	Gallinipper_GM	196	0	846:U,1031:R		
D	Ghast_blm_GM	196	0	880:VC,2776:U,1031:R		
D	Ghoul_blm_GM	196	0	880:C,538:R,2776:U,4824:VR		
D	Ghoul_war_GM_MoS	196	0	880:C,538:R,2776:U,4824:VR		
D	Greater_Pugil_KT_GM	196	0	868:U,1031:R		
D	Greater_Pugil_fished	196	0	868:U,1031:R		
D	Jelly_KT_GM	196	0	637:C		
D	Juggler_Hecatomb	196	1	16868:VC		
D	Madfly	196	0	846:U		
D	Mauthe_Doog_GM	196	0	858:U,940:R,1031:R		
D	Mush	196	0	637:C		
D	Myconid	196	0	4374:C,4373:U,1031:R		
D	Ooze_fished	196	0	637:C		
D	Ore_Eater	196	0	768:C,640:U,642:R,736:VR		
D	Pulverized_Pfeffer	196	1	825:A,13509:C,940:U,529:VR		
D	Rancid_Ooze	196	0	637:C,637:U,1031:R		
D	Rockmill	196	0	768:C,640:U,642:R,736:VR		
D	Sadfly	196	0	846:U,1031:R		
D	Skeleton_Warrior_GM	196	0	880:C		
D	Smothered_Schmidt	196	1	825:C,940:R,529:VR		
D	Spunkie_GM	196	0	928:C,17316:U,1031:VR		
D	Thunder_Elemental	196	0	4108:A,4108:C,4108:C,1031:R		
D	Wandering_Ghost	196	1	13122:A		
D	Wendigo_war	196	0	880:C,2776:U,1031:VR		
D	Wight_blm	196	0	880:C,2776:U,1031:R,4872:VR,4877:VR,4878:VR,4876:VR		
D	Wight_war_GM	196	0	880:C,2776:U,1031:R,4872:VR,4877:VR,4878:VR,4876:VR		
D	Wounded_Wurfel	196	1	825:A,13511:C,940:U,529:VR		
D	Aqrabuamelu	197	1	2818:U,2817:U		
D	Awd_Goggie	197	1	6603:A,4508:A,816:VC,4357:U		
D	Blazer_Beetle	197	0	846:A,889:VC,894:VC,889:VC,1040:R		
D	Caveberry	197	0	2016:VC,2016:VC,574:R		
D	Crawler_Hunter	197	0	896:A,897:A,897:A,1045:R		
D	Dancing_Jewel	197	0	846:U		
D	Death_Jacket_CN_RFS	197	0	912:C,846:U,4508:R,925:VR		
D	Demonic_Tiphia	197	1	18254:C,4508:VC,4508:VC,4508:VC		
D	Doom_Scorpion	197	0	897:A,896:C,533:U		
D	Dragonfly_CN	197	0	846:U,1040:VR		
D	Dreadbug	197	1	17001:A,17001:VC,17001:VC,17001:VC		
D	Drone_Crawler	197	1	4530:A,816:C,4357:U		
D	Dynast_Beetle	197	1	15853:C		
D	Exoray	197	0	4374:A,4373:C,1040:R,4375:R,1089:C		
D	Fire_Elemental	197	0	1040:R,4104:A,1105:VC,4104:C,4104:C		
D	Guardian_Crawler	197	1	4529:A,816:C,4357:U		
D	Helm_Beetle_aggro	197	0	846:A,889:VC,894:VC,889:VC,1045:R		
D	Hornfly	197	0	846:U,1040:R		
D	Killer_Mushroom	197	0	4373:C,4375:U,4386:R		
D	King_Crawler	197	0	816:U,3550:R		
D	Knight_Crawler_CN	197	0	1045:R,816:U		
D	Labyrinth_Lizard_CN	197	0	1040:R,4362:VC,852:C,4362:VC,926:A,4362:VC,852:C,4362:C,4362:C,852:U,4362:C,852:U,852:U		
D	Matron_Crawler	197	1	4531:A,816:C,4357:U		
D	Maze_Lizard	197	0	4362:VC,926:A,4362:VC,852:C,4362:C,4362:C,852:U,852:U		
D	Mimic	197	1	1045:A		
D	Mushussu_CN	197	0	896:A,897:A,897:A,1040:R		
D	Nest_Beetle	197	0	846:A,889:C,894:C,889:C		
D	Olid_Funguar	197	0	4373:C,4375:U,4386:VR		
D	Puroboros	197	0	928:A,17316:C,13229:R		
D	Queen_Crawler	197	1	4531:A,816:C,4357:U		
D	Rumble_Crawler	197	0	1040:R,816:U		
D	Soldier_Crawler	197	0	816:U		
D	Soul_Stinger	197	0	912:C,4370:U,846:R,1040:VR,925:VR		
D	Vespo	197	0	912:C,4370:U,846:R,925:VR		
D	Water_Elemental	197	0	1105:VC,4109:A,4109:C,4109:C,1040:R		
D	Water_Elemental_SA	197	1	4109:A,4109:C,4109:C		
D	Wespe_CN	197	0	1040:VR,912:VC,4370:U,846:R,925:VR		
D	Witch_Hazel	197	0	2016:VC,1040:R		
D	Worker_Crawler_CN	197	0	816:U		
D	Abyss_Worm	198	0	768:VC,640:U,642:R,1032:VR,736:VR		
D	Air_Elemental	198	0	4106:A,4106:C,4106:C,1032:R		
D	Ancient_Bat_LDT_MoS	198	0	922:C,924:VR		
D	Argus	198	1	914:A,939:VC,939:VC,15515:VC		
D	Bleeder_Leech	198	0	924:U,1125:VR		
D	Carnivorous_Crawler_MS	198	0	816:U,2778:U		
D	Caterchipillar	198	0	816:U,2778:U,1032:R		
D	Chaser_Bats	198	0	922:C		
D	Combat_MoS	198	0	922:C,924:VR		
D	Crypterpillar	198	0	816:U,2778:R		
D	Dark_Elemental_SA	198	1	4111:A,4111:C,4111:C		
D	Earth_Elemental	198	0	4107:A,4107:C,4107:C,1032:R		
D	Ghoul_war_GM_MoS	198	0	880:C,538:R		
D	Gloombound_Lurker	198	1	2844:C		
D	Goblin_Ambusher	198	0	937:C,12440:VR,12696:VR,12824:VR,12952:VR		
D	Goblin_Butcher	198	0	12432:VR,12688:VR,12816:VR,12944:VR		
D	Goblin_Furrier	198	0	1032:R,850:VR,848:VR,855:SR,506:UR,12442:SR,12698:SR,12826:SR,12954:SR		
D	Goblin_Gambler	198	0	952:R,12473:VR,12729:VR,12857:VR,12985:VR		
D	Goblin_Leecher	198	0	4666:R,4680:R,4667:R,4681:VR,4733:R,4745:R,4744:VR,4746:VR,12473:VR,12729:VR,12857:VR,12985:VR		
D	Goblin_Mugger	198	0	12449:VR,12705:VR,12833:VR,12961:VR		
D	Goblin_Pathfinder	198	0	1032:R,12817:VR,12433:VR,12689:VR,12945:VR		
D	Goblin_Shaman	198	0	1032:R,1534:R,12474:UR,12730:UR,12858:UR,12986:UR		
D	Goblin_Smithy	198	0	1032:R,1534:R,12424:VR,12808:VR,12680:VR,12936:VR		
D	Goblin_Tinkerer	198	0	12432:VR,12688:VR,12816:VR,12944:VR		
D	Ichorous_Ire	198	1	16511:A,637:U		
D	Jelly_MS_OC	198	0	637:U		
D	Labyrinth_Scorpion	198	0	1032:R,897:VC,1017:C,896:U		
D	Leech_King	198	1	13359:C,924:VC,1125:R		
D	Lesath	198	1	16015:C		
D	Maze_Maker	198	0	768:C,640:U,642:R,736:VR		
D	Maze_Scorpion	198	0	897:VC,896:U,1017:U		
D	Poison_Leech	198	0	924:U,1125:VR		
D	Protozoan	198	0	637:C,637:R,1032:R		
D	Seeker_Bats_MoS_Ord	198	0	922:C		
D	Stink_Bats	198	0	922:C		
D	Trembler_Tabitha	198	1	2848:C		
D	Warren_Bat	198	0	922:C,924:VR		
D	Wendigo_blm_MoS	198	0	880:C,4824:R		
D	Wight_blm	198	0	880:C,543:U,1032:R,4872:VR,4877:VR,4878:VR,4876:VR		
D	Wight_war	198	0	880:C,543:U,1032:R,4872:VR,4877:VR,4878:VR,4876:VR		
D	Acid_Grease	200	0	637:VC,637:C,637:R,1041:R		
D	Bhuta	200	0	825:C,940:R,529:VR		
D	Borer_Beetle	200	0	846:A,889:VC,889:VC,894:VC		
D	Chamber_Beetle	200	0	846:A,889:VC,894:VC,889:VC		
D	Chandelier	200	1	1091:A		
D	Citadel_Bats	200	0	891:VC,891:C,922:C		
D	Clockwork_Pod_GC	200	0	954:C,914:U,801:VR,1200:R		
D	Donjon_Bat	200	0	922:C,924:VR		
D	Droma_GC	200	0	954:C,914:U,1041:R,784:VR		
D	Earth_Elemental	200	0	4107:A,4107:C,4107:C		
D	Explosure	200	0	1090:VC,1041:R		
D	Fallen_Evacuee_blm	200	0	880:C,502:R,4878:VR,4876:SR,4877:SR		
D	Fallen_Evacuee_war	200	0	880:C,502:R,4878:VR,4876:SR,4877:SR		
D	Fallen_Mage	200	0	880:C,1047:R,4759:R		
D	Fallen_Major	200	0	1047:R		
D	Fallen_Officer_blm	200	0	880:C,1041:R,4878:VR,4876:VR,4877:VR		
D	Fallen_Officer_war	200	0	880:C,1041:R,4878:VR,4876:VR,4877:VR		
D	Fallen_Soldier_blm	200	0	880:C,4860:VR,4878:VR,4876:VR,4877:VR		
D	Fallen_Soldier_war	200	0	880:C,4860:VR,4878:VR,4876:VR,4877:VR		
D	Fetid_Flesh	200	0	849:C,940:C,1041:R		
D	Fortalice_Bats	200	0	922:C		
D	Frogamander	200	1	15944:C		
D	Funnel_Bats_GC	200	0	891:VC,891:VC,922:VC,1041:R		
D	Guardian_Statue	200	1	1094:A		
D	Hazmat	200	1	11404:C		
D	Hellmine	200	0	1047:R		
D	Hovering_Hotpot	200	1	19121:U		
D	Kaboom	200	0	928:C,17316:U		
D	Light_Elemental_SA	200	1	4110:A,4110:C,4110:C		
D	Magic_Jug	200	0	1047:R,4724:U,4659:R		
D	Mimic	200	1	1047:A		
D	Oil_Spill	200	0	637:C,637:C		
D	Old_Two-Wings	200	1	924:A,13598:VC		
D	Over_Weapon	200	0	1047:R		
D	Puroboros_EN_GC	200	0	928:C,17316:U		
D	Revenant_NGS_EN_GC	200	0	825:C,940:R,529:VR		
D	Serket	200	1	4172:A,4173:C,4174:A,4175:C,12348:C,13552:C,901:U,16767:C		
D	Siege_Bat	200	0	891:VC,891:C,922:C,924:VR		
D	Skewer_Sam	200	1	854:A,16857:C,854:VC,854:VC		
D	Tainted_Flesh_GC	200	0	1047:R,849:U,849:U		
D	Thunder_Elemental	200	0	4108:A,4108:C,4108:C,1041:R		
D	Vault_Weapon	200	0	1047:R		
D	Warden_Beetle	200	0	846:C,889:U,894:R		
D	Wingrats_GC	200	0	891:C,891:C,922:C		
D	Wraith	200	0	825:C,1047:R,940:R,529:VR		
D	Altedour_I_Tavnazia	204	1	13842:A,940:R		
D	Balayang	204	0	922:C,3541:U,924:VR		
D	Camazotz_FY	204	0	922:VC,891:VC,891:VC,924:VR		
D	Capricious_Cassie	204	1	4172:VC,4174:VC,13622:VC,4175:C,13978:C,4173:C,13402:C,837:U		
D	Clockwork_Pod_FY	204	0	954:C,914:U,1200:R,805:VR		
D	Colossus	204	0	644:C,955:R		
D	Dark_Elemental	204	0	4111:A,4111:C,4111:C		
D	Droma_FY	204	0	954:VC,4722:R,914:R,797:VR		
D	Drone	204	0	1165:R,914:U		
D	Eastern_Shadow	204	1	940:A,18714:U		
D	Goliath	204	1	1465:A,644:C,955:C		
D	Hellish_Weapon	204	0	4749:R		
D	Ice_Elemental	204	0	4105:A,4105:C,4105:C		
D	Jenglot	204	1	2821:U,2822:U		
D	Mind_Hoarder	204	1	16299:U		
D	Miser_Murphy	204	1	1093:A		
D	Northern_Shadow	204	1	940:A,16723:U		
D	Ore_Golem	204	0	644:C,955:R,1037:VR		
D	Revenant_SoZ_ENS_FY	204	0	825:C,940:R,529:VR		
D	Sentient_Carafe	204	0	3541:U,954:C,914:U		
D	Shadow_blm	204	0	1682:R,1037:R,940:VR		
D	Shadow_rng	204	0	1682:R,1037:R,940:VR		
D	Shadow_thf	204	0	1682:R,1037:R,940:VR		
D	Shadow_war	204	0	1682:R,1037:R,940:VR		
D	Sluagh	204	1	2856:C		
D	Southern_Shadow	204	1	940:A,12344:C		
D	Specter_blm	204	0	940:VR,4878:VR,4876:VR,4877:VR		
D	Specter_rng	204	0	940:VR,4878:VR,4876:VR,4877:VR		
D	Specter_thf	204	0	940:VR,4878:VR,4876:VR,4877:VR		
D	Specter_war	204	0	940:VR,4878:VR,4876:VR,4877:VR		
D	Talos	204	0	1165:R,914:U		
D	Undead_Bats_FY	204	0	922:C,891:C		
D	Underworld_Bats	204	0	1037:VR,891:VC,922:VC,891:VC		
D	Utukku_EN_FY	204	0	825:C,940:U,1158:R,529:VR		
D	Vampire_Bat_FY	204	0	922:C,891:U,924:VR		
D	Wekufe	204	0	825:C,940:U,3541:U,529:VR		
D	Western_Shadow	204	1	940:A,18752:C		
D	Ash_Dragon	205	1	903:A,867:C,1133:R,4486:R,16961:VR		
D	Ash_Lizard	205	0	1189:VR,926:C,852:U,4362:C		
D	Bomb_Queen	205	1	13567:A,928:A,17316:A,16426:U		
D	Dire_Bat	205	0	1053:R,922:C,891:U,924:U,930:VR		
D	Dodomeki	205	0	939:C,4754:U,1292:R,1053:R		
D	Eotyrannus	205	0	853:U		
D	Foreseer_Oramix	205	1	17563:C,511:A,510:A,4719:U,4613:U,4618:R,4741:C		
D	Goblin_Alchemist	205	0	1428:U,4702:U,4719:R,4613:VR,4618:VR,4741:R,4750:R		
D	Goblin_Bandit	205	0	511:R,510:VR,748:VR		
D	Goblin_Mercenary	205	0	1426:R,508:R,507:VR		
D	Goblin_Shepherd	205	0	17088:VC,859:C,1434:U,17865:R		
D	Hurricane_Wyvern	205	0	905:U,1122:U,1124:VR		
D	Lindwurm	205	1	1277:A,1277:U,17983:U,853:U		
D	Magma	205	1	1160:A,1160:A,1160:A,1160:A,1160:A,1160:A		
D	Mimic	205	1	1053:A		
D	Nightmare_Bats_Ifrits_Cauldron	205	0	922:C,891:U,930:R,1133:VR		
D	Old_Opo-opo	205	0	17296:C,4468:U,1053:R,4432:R,4412:VR		
D	Sulfur_Scorpion	205	0	897:VC,896:U,1473:VR		
D	Tarasque	205	1	18042:U,1276:A,1276:C,1276:U		
D	Tyrannic_Tunnok	205	1	17927:A,897:A,896:A,901:VR		
D	Volcanic_Bomb	205	0	928:VC,928:VC,17316:VC,1186:R		
D	Volcanic_Gas	205	0	1053:R,928:VC,928:VC,17316:VC,1187:R		
D	Volcano_Wasp	205	0	1053:R,912:C,4370:U,846:R,925:VR		
D	Vouivre	205	1	16885:A,1124:A,1124:VC,1122:VC,866:A		
D	Antican_Aedilis	208	0	16995:C,1121:R,1436:U,1476:VR,5010:VR		
D	Antican_Antesignanus	208	0	1432:U,645:VR,16995:VC,1118:R		
D	Antican_Consul	208	1	16729:R,1118:A,645:A,1426:VC,1118:VR		
D	Antican_Hastatus	208	0	16995:C,1118:U,1540:R,1054:R,644:VR		
D	Antican_Legatus	208	1	17662:R,1432:U,645:A,1118:C		
D	Antican_Magister	208	1	16686:U,644:A,1118:A		
D	Antican_Praefectus	208	1	16604:U,644:A,1118:A		
D	Antican_Praetor	208	1	645:VC,1429:VC,4770:U,4799:U		
D	Antican_Princeps	208	0	16995:C,1118:U,1540:R,1054:R,644:VR		
D	Antican_Proconsul	208	1	644:VC,4770:U,4799:U		
D	Antican_Quaestor	208	0	16995:VC,4770:U,1121:VC,1429:U,4798:U,4799:R		
D	Antican_Signifer	208	0	1980:U,16995:U,1121:R,1054:R,644:VR,1477:VR		
D	Antican_Triarius	208	0	16995:C,1426:U,1118:R,645:VR		
D	Antican_Tribunus	208	1	644:A,1121:A,17191:U		
D	Centurio_X-I	208	1	1121:A,643:A,13803:C,4769:C,644:VC,4798:C,4799:U,645:U,4770:U,4818:R,646:R		
D	Diamond_Daig	208	1	14063:A,889:C,894:C,846:C		
D	Girtab	208	0	897:VC,896:U,1473:VR		
D	Hastatus_XI-XII	208	1	1479:A		
D	Helm_Beetle	208	0	846:C,889:U,894:R,1054:R		
D	Mimic	208	1	1054:A		
D	Nussknacker	208	1	926:VC,14064:U,852:R,4362:U		
D	Proconsul_XII	208	1	1118:A,643:A,643:A,644:VC,644:C,645:C,646:R,646:R,17651:C		
D	Sabotender_Bailaor	208	0	1054:R,4509:U,916:U,1817:U,1236:U		
D	Sabotender_Bailarin	208	1	18138:VC,1592:C,18138:VC,18138:C		
D	Sabotender_Bailarina	208	1	14168:A,1592:VC,1236:C,916:C		
D	Sagittarius_X-XIII	208	1	1121:A,17199:VC,643:A,643:A,644:VC,644:C,645:U,645:U,646:R,646:R		
D	Sand_Digger	208	0	1147:R		
D	Sand_Eater	208	0	768:C,640:U,642:R,1054:VR,643:VR		
D	Sand_Lizard	208	0	926:C,852:R,4362:C,852:R,1054:R		
D	Sand_Spider	208	0	838:VR,1054:VR		
D	Sand_Tarantula	208	0	838:U		
D	Spelunking_Sabotender	208	0	916:U,1817:U,1149:U,1236:U		
D	Triarius_X-XV	208	1	1118:A,16734:C,643:A,643:A,644:VC,644:C,645:U,645:U,646:R,646:R		
D	Tribunus_VII-I	208	1	1118:A,17924:C,643:A,643:A,644:VC,644:C,645:U,645:U,646:R,646:R		
D	Amikiri	212	1	897:A,896:A,16968:A,901:VR		
D	Antares_GT	212	0	897:VC,896:U,1473:VR		
D	Baobhan_Sith	212	1	1281:A,1281:VC,1281:C,1281:C		
D	Boulder_Eater	212	0	3541:U,3543:R,640:C,641:U,738:VR		
D	Bune	212	1	866:R,1122:VC,1122:VC,1122:VC,1122:VC,1124:C,1124:C,1124:C,16605:R		
D	Demonic_Pugil	212	0	868:U		
D	Doom_Guard	212	0	880:C,1433:U		
D	Doom_Mage	212	0	880:C,940:U,4759:R		
D	Doom_Soldier	212	0	880:C,940:U,1433:R		
D	Doom_Warlock	212	0	880:VC,940:C		
D	Earth_Elemental	212	0	4107:A,4107:C,4107:C		
D	Erlik	212	0	825:C,940:U		
D	Fire_Elemental	212	0	4104:A,4104:C,4104:C		
D	Goblin_Alchemist	212	0	1428:U,4702:U,4719:R,4613:VR,4618:VR,4741:R,4750:R		
D	Goblin_Mercenary	212	0	1426:R,508:R,507:VR		
D	Goblin_Poacher	212	0	12443:SR,12699:SR,12827:SR,12955:SR		
D	Goblin_Reaper	212	0	4860:R,4876:VR,4877:VR,4878:VR		
D	Goblin_Robber	212	0	12443:SR,12699:SR,12827:SR,12955:SR		
D	Goblin_Shepherd	212	0	17088:VC,859:C,1434:U,17865:R		
D	Goblinsavior_Heronox	212	1	507:A,508:A,748:A,16727:C		
D	Greater_Gaylas	212	0	922:VC,891:U,924:R,930:VR		
D	Hawker	212	0	846:C		
D	Hell_Bat	212	0	922:VC,891:U,924:R,930:VR		
D	Labyrinth_Leech	212	0	924:U,930:R,1125:VR		
D	Labyrinth_Lizard_GT	212	0	926:C,852:R,4362:U		
D	Makara	212	0	868:U		
D	Pygmytoise	212	0	3541:U,3543:R,646:R		
D	Robber_Crab	212	0	4400:C,881:U,1193:VR		
D	Taxim	212	1	880:A,880:A,17564:C		
D	Typhoon_Wyvern	212	0	1124:R,1122:U		
D	Ungur	212	1	18141:A,1124:VC,1124:C,1122:VC,1122:C,1122:U,1122:R,866:A		
D	Wyvernpoacher_Drachlox	212	1	510:A,511:A,748:A,17244:C		
D	Air_Elemental	213	0	4106:A,4106:C,4106:C		
D	Babaulas	213	0	3541:U,3543:R,880:C,940:U		
D	Boribaba	213	0	3541:U,3543:R,880:C,940:U		
D	Cockatrice	213	0	4435:C,854:U,1056:R		
D	Flying_Manta	213	0	876:C,888:U,4484:R,1056:VR		
D	Goblin_Alchemist	213	0	1428:U,4702:U,4719:R,4613:VR,4618:VR,4741:R,4750:R		
D	Goblin_Bandit	213	0	511:R,510:VR,748:VR		
D	Goblin_Bouncer	213	0	1056:R,12417:UR,12673:UR,12801:UR,12929:UR		
D	Goblin_Enchanter	213	0	1056:R,650:VR,744:VR,745:SR,746:SR,12739:UR,12867:UR,12995:UR		
D	Goblin_Hunter	213	0	1056:R,12444:UR,12700:UR,12828:UR,12956:UR		
D	Goblin_Mercenary	213	0	1426:R,508:R,507:VR		
D	Goblin_Miner	213	0	605:U,17314:R,1056:R,737:VR		
D	Goblin_Poacher	213	0	12443:SR,12699:SR,12827:SR,12955:SR		
D	Goblin_Reaper	213	0	4860:R,4876:VR,4877:VR,4878:VR		
D	Goblin_Robber	213	0	12443:SR,12699:SR,12827:SR,12955:SR		
D	Goblin_Shepherd	213	0	17088:VC,859:C,1434:U,17865:R		
D	Goblin_Trader	213	0	828:UR,12443:SR,12699:SR,12827:SR,12955:SR		
D	Hellion	213	1	18041:A,849:VC,940:C		
D	Labyrinth_Leech	213	0	2014:VC,2014:C,2014:C,1125:VR,930:VR		
D	Labyrinth_Manticore	213	0	1163:VC,1116:U,1123:R		
D	Lord_of_Onzozo	213	1	4484:A,4484:C,4484:C,18852:R		
D	Mushussu_LO	213	0	897:C,896:U,1056:R		
D	Mysticmaker_Profblix	213	1	510:A,511:A,14724:C		
D	Narasimha	213	1	1163:VC,1293:A,1293:C,1123:VC,1163:C,1163:C,1163:C,1123:C,1163:U,1163:U		
D	Ose	213	1	1283:A,1591:VC,4377:VC,13805:C		
D	Peg_Powler	213	1	16728:A,4484:C,4484:C,792:C		
D	Soulstealer_Skullnix	213	1	510:A,511:A,748:A,17982:C		
D	Tainted_Flesh_LoO	213	0	849:U		
D	Torama	213	0	4377:C,927:R,1591:U		
D	Water_Elemental	213	0	4109:A,4109:C,4109:C		
D	Wyvern	213	0	1124:R,1122:U		
D	Aggressor_Antlion	215	1	18620:VC		
D	Amuckatrice	215	0	3083:U,4435:C,842:R,854:VR		
D	Amun	215	1	18833:R	1492	
D	Berstuk	215	1	11937:U		1316
D	Blazing_Eruca	215	1	18834:U	1489	
D	Chasm_Coeurl	215	0	3081:U,4377:C,4377:R,863:VR		
D	Chasm_Gnat	215	0	2522:C		
D	Crevice_Amoeban	215	0	2641:R,2888:VR		
D	Decayed_Flesh	215	0	3075:U,940:U,849:U		
D	Defile_Scorpion	215	0	3079:U,897:C,896:R		
D	Drekavac	215	1	17855:C	1495	
D	Entozoon	215	0	3074:U,768:C,642:R,736:VR		
D	Ephemeral_Amoeban	215	0	2641:R,2888:VR		
D	Ephemeral_Murex	215	0	2640:R,2888:VR		
D	Funnel_Antlion	215	0	1616:R,1649:VR		
D	Gaizkin	215	1	19261:U	1493	
D	Gieremund	215	1	18456:C	1496	
D	Granite_Borer	215	1	11695:U	1488	
D	Gullycampa	215	0	3072:U,2173:R		
D	Hannequet	215	0	3082:U,4368:R,4369:SR		
D	Ignis_Eruca	215	0	3073:U,839:U,816:U		
D	Inugami	215	0	858:U,940:R		
D	Ironclad_Cleaver	215	1	19254:A,16208:A,11430:VC,11359:R,3220:VC,3221:VC		
D	Itzpapalotl	215	1	2962:A,2962:VC,11432:A,18776:R,3210:A,3213:VC,3214:VC,3215:U		1309
D	Kampe	215	1	11650:U		1315
D	Kharon	215	1	19056:U	1494	
D	Lusca	215	1	19130:R,19167:R,3213:A,3211:VC,3214:VC,3217:VC		1314
D	Maahes	215	1	18802:C		1317
D	Mielikki	215	1	16190:U	1381	
D	Murrain_Chigoe	215	0	2229:C,2365:VR		
D	Myriadeyes	215	0	914:VC,939:R		
D	Nightshade	215	1	11647:U		1318
D	Pallid_Percy	215	1	19257:U	1491	
D	Rift_Dragon	215	0	3078:U		
D	Rift_Treant	215	0	3084:U		
D	Rock_Murex	215	0	2640:R,2888:VR		
D	Schnitter	215	0	3076:U,940:U,4876:VR,4877:VR,4878:VR		
D	Smok	215	1	11616:A,16205:A,11934:R,3214:VC,3218:VC		1313
D	Spuk	215	0	3077:U,825:C,940:R,529:VR		
D	Svarbhanu	215	0		1497	
D	Terminus_Eft	215	0	4362:U,1623:R,1741:VR		
D	Titlacauan	215	1	18513:R,19189:A,3212:A,3210:VC,3216:VC,3217:VC		1311
D	Treacle_Slug	215	0	3080:U,2509:VR		
D	Tunga	215	1	18533:VC,11787:R,2951:VR	1490	
D	Ulhuadshi	215	1	11884:A,18455:R,2963:A,2963:VC,3211:A,3212:VC,3218:VC,3219:U		1310
D	Warbler	215	1	19289:C	1435	
D	Wherwetrice	215	1	19052:U	1395	
D	Whiro	215	1	19190:R		
D	Yaanei	215	1	11617:A,16204:A,11784:R		1312
D	Abyssic_Cluster	216	1	11621:C,18778:U	1507	
D	Abyssobugard	216	0	3085:U,1640:VC,1622:VR		
D	Amhuluk	216	1	19129:A,18532:R,3223:A,3224:C,3215:U,3216:U		1320
D	Ancient_Orobon	216	0	3089:U,5563:VR		
D	Asanbosam	216	1	18967:C	1503	
D	Athamas	216	1	11752:R		
D	Atrociraptor	216	0	3091:U,853:R		
D	Avalerion	216	1	11648:U		1326
D	Boartrap	216	0	3096:U		
D	Brine_Crab	216	0	2954:U		
D	Buzzfly	216	0	846:C		
D	Cep-Kamuy	216	1	11696:U	1504	
D	Cirein-croin	216	1	2965:A,2965:VC,18891:A,3224:A,3222:VC,3221:VC,17066:R,3218:R		1321
D	Coastal_Colibri	216	0	3092:U,2150:C,2171:R		
D	Dusk_Lizard	216	0	3086:U,852:U,4362:C		
D	Dynamo_Cluster	216	0	1667:C,17305:VR,1630:R		
D	Ephemeral_Amoeban	216	0	2641:R,2888:VR		
D	Ephemeral_Murex	216	0	2640:R,2888:VR		
D	Escarp_Murex	216	0	2640:R,2888:VR		
D	Flame_Skimmer	216	0	19313:C	1431	
D	Frigatebird	216	0	3088:U,847:C,4570:R		
D	Funereal_Apkallu	216	1	11754:U	1501	
D	Gasher	216	0	3093:U,4400:C,881:R		
D	Gore_Bats	216	0	922:C,891:U,924:R,930:VR		
D	Gukumatz	216	1	2961:A,2961:VC,18514:C	1500	
D	Heqet	216	1	19193:R	1505	
D	Ironclad_Observer	216	1	19314:C	1506	
D	Ironclad_Pulverizer	216	1	11620:A,16206:A,11936:R,3215:VC,3219:VC		1323
D	Ironclad_Severer	216	1	11619:A,11751:A,16203:A,11360:R,3216:VC,3220:VC		
D	Karkatakam	216	1	16210:C		1327
D	Kutharei	216	1	16209:A,19260:A,11786:R		1322
D	Limestone_Hare	216	0	3097:U		
D	Manohra	216	1	11694:U	1502	
D	Maritime_Peiste	216	0	2524:U,2523:R		
D	Minax_Bugard	216	1	19315:U,1622:R	1498	
D	Nehebkau	216	1	19053:U		1325
D	Nonno	216	1	19055:U		1328
D	Npfundlwa	216	1	19059:U	1398	
D	Observer	216	0	3090:U		
D	Orapodium	216	0	3095:U,4368:R,4369:SR		
D	Overking_Apkallu	216	0	3087:U,2149:C,5568:R,5568:R		
D	Protoamoeban	216	0	2641:R,2888:VR		
D	Shore_Spider	216	0	838:U		
D	Sirrush	216	1	18801:U	1499	
D	Slasher	216	0	3094:U,4400:C,881:R		
D	Sobek	216	1	19287:VC,19312:R,2964:A,2964:C,3222:A,3225:VC,3214:VC,3217:R		1319
D	Tristitia	216	1	18892:R,19187:R,3225:A,3223:VC,3219:VC,3220:VC		1324
D	Tuskertrap	216	1	11623:U	1416	
D	Aestutaur	217	0	3098:U,1620:R,1621:VR		
D	Armillaria	217	1	18803:U	1410	
D	Ayravata	217	1	18894:C,19194:R	1517	
D	Blademaw_Pugil	217	0	868:U,4484:R		
D	Bukhis	217	1	18454:A,18619:R,2966:A,2966:VC,3226:A,3229:U,3214:U,3216:U		1329
D	Chhir_Batti	217	1	19054:U		1337
D	Clammy_Imp	217	0	2163:C		
D	Coccinelle	217	0	3105:U,2506:C		
D	Devegetator	217	0	3108:U,4357:C,816:R		
D	Div-e_Sepid	217	1	11434:R	1515	
D	Durinn	217	1	11431:A,18966:R,3228:A,3226:VC,3220:VC,3221:U		1331
D	Dvalinn	217	1	11649:U	1513	
D	Ephemeral_Amoeban	217	0	2641:R,2888:VR		
D	Ephemeral_Murex	217	0	2640:R,2888:VR		
D	Gnawtooth_Gary	217	1	19259:U		
D	Gruesome_Gargouille	217	0	3099:U,2747:VR,2748:C,2749:R		
D	Hanuman	217	1	17047:C		1338
D	Helter-skelter	217	0	3106:U,2549:C,18729:R		
D	Hrosshvalur	217	1	19131:C	1512	
D	Iktomi	217	1	11886:R	1407	
D	Iku-Turso	217	1	19057:U	1511	
D	Ironclad_Executioner	217	1	11750:A,19255:A,19256:A,11361:R,3218:C,3219:C		
D	Jasconius	217	0	3100:U,888:C,4484:R		
D	Kadraeth_the_Hatespawn	217	1	19258:U	1514	
D	Karkadann	217	1	11615:A,16207:A,3217:VC,3221:VC,11935:R		1333
D	Ketea	217	1	11885:A,19191:R,3229:A,3227:VC,3215:VC,3216:VC		1334
D	Khalkotaur	217	1	19058:U	1508	
D	Lord_Varney	217	1	18893:C	1510	
D	Morose_Marid	217	0	2151:C,2166:R		
D	Pascerpot	217	1		1392	
D	Peapuk	217	0	3104:U,3504:R,2229:R,5569:R		
D	Pneumaflayer	217	0	3102:U,2335:C,1724:R		
D	Quasimodo	217	1	18968:U	1509	
D	Rakshas	217	1	19316:C	1516	
D	River_Murex	217	0	2640:R,2888:VR		
D	Russet_Rarab	217	0	3109:U,4358:C,856:R		
D	Sedna	217	1	2967:A,2967:VC,19288:R,11433:A,3227:A,3228:VC,3215:VC,3217:U		1330
D	Seps	217	1	17856:U		1335
D	Shewriwhile	217	0	3101:U		
D	Sippoy	217	1	11618:A,19253:A,11785:R		1332
D	Slaughterous_Smilodon	217	0	3103:U,2518:C,5668:R		
D	Slough_Bats	217	0	922:C,891:U,924:R,930:VR		
D	Speltercap	217	0	3107:U,4374:C,4375:R		
D	Spitting_Spider	217	0	2953:U,838:U		
D	Stream_Amoeban	217	0	2641:R,2888:VR		
D	Wily_Opo-opo	217	0	17296:C,4468:U,4432:R,4412:VR		
D	Xan	217	1	11753:C		1336
D	Akrab	218	0	3242:U,897:C,896:R		
D	Amarok	218	1	11898:U	1520	1347
D	Ansherekh	218	1	18781:C,11719:U,3232:VC,2518:C,5668:R		
D	Arid_Limule	218	0	2889:R,2888:VR		
D	Badlands_Crab	218	0	2976:C,4400:U,881:R		
D	Barrens_Treant	218	0	3244:U,923:C,4448:R		
D	Battlerigged_Chariot	218	1	11801:C,19731:C,11711:R		
D	Bennu	218	1	18474:A,18896:R,3215:A,3217:U		1342
D	Bonfire	218	0	3236:U,928:C,17316:R		
D	Brulo	218	1	3294:A,3294:VC,11699:C,18473:VC,18552:R		1345
D	Bugul_Noz	218	1	3234:C,11445:U		
D	Camelopardalis	218	0	3238:U,4359:C,4359:C,893:R,857:VR,938:SR		
D	Chickcharney	218	1	11701:U		
D	Cuijatender	218	1	11758:A,18477:A,4509:VC,17077:R,916:C,1236:U		1344
D	Desert_Clionid	218	0	2890:R,2888:VR		
D	Desert_Puk	218	0	3239:U,2148:C,5569:R,2229:VR		
D	Dragua	218	1	18476:A,18534:R,3288:A,3221:A,3288:VC,3219:U		1341
D	Dune_Cockatrice	218	0	3240:U,4435:C,842:R,854:VR		
D	Dune_Manticore	218	0	3237:U,1163:C,1116:R,1123:VR		
D	Emperador_de_Altepa	218	1	11902:U		1351
D	Ergdrake	218	0	1122:U,1124:R		
D	Fear_Dearg	218	0	3243:U,4368:R		
D	Gastornis	218	0	842:U,843:VR		
D	Hazhdiha	218	1	18554:C,11714:U	1521	1348
D	Hedjedjet	218	1	11759:VC,17105:R,3217:VC,3216:VC		1343
D	Ironclad_Smiter	218	1	3293:A,3293:U,18900:U	1518	1346
D	Koios	218	1	11718:U,11722:U	1411	
D	Long-Barreled_Chariot	218	1	11948:C,11705:U	1519,1399	
D	Manigordo	218	0	2975:U,2518:C,5668:R		
D	Nannakola	218	0	3241:U,2506:C		
D	Oasis_Amoeban	218	0	2641:R,2888:VR		
D	Orthrus	218	1	3287:A,16260:A,3287:VC,17801:R,3214:A,3216:VC		1340
D	Ouzelum	218	1	19292:C,11706:U,842:U,843:VR	1522	1349
D	Rani	218	1	18804:A,11698:A,11651:R		1339
D	Sand_Murex	218	0	2640:R,2888:VR		
D	Sand_Pugil	218	0	868:U		
D	Sand_Sweeper	218	0	3235:U,914:C,1165:R		
D	Sharabha	218	1	11653:U,3231:VC		
D	Shaula	218	1	11906:U		1350
D	Tablilla	218	1	3230:VC,11800:U		
D	Vadleany	218	1	3233:VC,11444:U		
D	Waugyl	218	1	11574:C,18898:C,2148:C,5569:R,2229:VR	1384	
D	Ocean_Crab	220	0	580:A		
D	Phantom	220	0	825:C,940:U,4858:R,529:VR		
D	Sea_Crab	220	0	936:C,4400:VR		
D	Sea_Horror	220	1	4484:VC,4484:VC,4484:VC,14122:R		
D	Sea_Monk	220	0	888:C,4484:VR		
D	Sea_Monk_fished	220	0	888:C,4484:VR		
D	Sea_Pugil	220	0	868:U		
D	Sea_Pugil_fished	220	0	868:U		
D	Thunder_Elemental	220	0	4108:A,4108:C,4108:C		
D	Water_Elemental	220	0	4109:A,4109:C,4109:C		
D	Ocean_Crab	221	0	580:A		
D	Phantom	221	0	825:C,940:U,4858:R,529:VR		
D	Sea_Crab	221	0	936:C,4400:VR		
D	Sea_Horror	221	1	4484:VC,4484:VC,4484:VC,14122:R		
D	Sea_Monk	221	0	888:C,4484:VR		
D	Sea_Monk_fished	221	0	888:C,4484:VR		
D	Sea_Pugil	221	0	868:U		
D	Sea_Pugil_fished	221	0	868:U		
D	Thunder_Elemental	221	0	4108:A,4108:C,4108:C		
D	Water_Elemental	221	0	4109:A,4109:C,4109:C		
D	Blackbeard	227	1	880:C,18396:C		
D	Crossbones_blm	227	0	880:C,13095:U		
D	Crossbones_war	227	0	880:C,13095:U		
D	Ocean_Crab	227	0	936:C,4400:VR		
D	Phantom	227	0	825:C,940:U,4858:R,529:VR		
D	Sea_Crab	227	0	936:C,4400:VR		
D	Sea_Monk	227	0	888:C,4484:VR		
D	Sea_Monk_fished	227	0	888:C,4484:VR		
D	Sea_Pugil	227	0	868:U		
D	Sea_Pugil_fished	227	0	868:U		
D	Ship_Wight	227	0	880:C		
D	Crossbones_blm	228	0	880:C,13095:U		
D	Crossbones_war	228	0	880:C,13095:U		
D	Ocean_Crab	228	0	936:C,4400:VR		
D	Phantom	228	0	825:C,940:U,4858:R,529:VR		
D	Sea_Crab	228	0	936:C,4400:VR		
D	Sea_Monk	228	0	888:C,4484:VR		
D	Sea_Monk_fished	228	0	888:C,4484:VR		
D	Sea_Pugil	228	0	868:U		
D	Sea_Pugil_fished	228	0	868:U		
D	Ship_Wight	228	0	880:C		
D	Silverhook	228	1	880:C,18395:C		
D	Adasaurus	253	0	853:R		
D	Anemic_Aloysius	253	0	11949:C,18805:C,768:VC,642:R,736:VR		
D	Apademak	253	1	3289:A,3289:VC,11627:VC,19136:R,3216:A,3215:U		1353
D	Audumbla	253	1	3249:VC,11652:C		
D	Awahondo	253	1	19137:C,11717:U	1527	1362
D	Benumbed_Vodoriga	253	0	3257:U,2748:C,2747:VR,2823:R		
D	Blanga	253	1	11903:U		1363
D	Bluffalo	253	0	3258:U,5152:R,1628:VR		
D	Chillwing_Hwitti	253	1	3248:VC,16308:U		
D	Chione	253	1	11709:U,11721:U	1423	
D	Crag_Limule	253	0	2889:R,2888:VR		
D	Dhorme_Khimaira	253	1	11901:U	1525	1360
D	Ectozoon	253	0	3255:U,768:C,642:R,736:VR		
D	Empousa	253	1	11757:A,16854:R,3214:VC,3217:VC		1356
D	Ermit_Imp	253	0	3256:U,2163:C		
D	Floe_Amoeban	253	0	2641:R,2888:VR		
D	Hoarmite	253	0	1700:U,1626:R		
D	Iceberg_Murex	253	0	2640:R,2888:VR		
D	Impervious_Chariot	253	1	16843:VC,11712:U	1524,1402	
D	Indrik	253	1	11761:A,18779:R,3214:VC,3215:VC		1357
D	Ironclad_Triturator	253	1	3293:A,3293:U,11905:U	1523	1359
D	Isgebind	253	1	3290:A,3290:VC,11756:A,19133:R,18897:R		1354
D	Koghatu	253	1	3245:VC,11909:U		
D	Kur	253	1	19730:C,11704:U	1526	1361
D	Mechanical_Menace	253	0	3250:U		
D	Ogopogo	253	1	3294:A,3294:VC,11760:A,15960:C,18780:R		1358
D	Olyphant	253	0	3253:U,2151:C,2166:R		
D	Pantokrator	253	1	18343:A,11626:A,11799:U		1352
D	Range_Clionid	253	0	2890:R,2888:VR		
D	Refitted_Chariot	253	1	11446:C,18899:C,11715:U		
D	Resheph	253	1	18479:A,18535:R,3218:A,3220:VC		1355
D	Sierra_Tiger	253	0	3259:U,884:C		
D	Sisyphus	253	1	3247:VC,19169:C,11710:U,644:C,955:R		
D	Snowflake	253	0	3252:U,17306:C		
D	Sub-zero_Gear	253	0	3251:U		
D	Svelldrake	253	0	3254:U,1124:R,1122:C		
D	Upas-Kamuy	253	1	3246:VC,15910:U		
D	Verglas_Golem	253	0	644:C,955:R		
D	Veri_Selen	253	1	11572:U	1429	
D	Yaguarogui	253	1	11899:U		1364
D	Alfard	254	1	3291:A,3291:VC,12345:VC,18515:R,3214:U,3217:A		1366
D	Amphitrite	254	1	18478:A,18895:R,3220:A,3221:U		1368
D	Assailer_Chariot	254	1	11843:C,11720:U	1529,1379	
D	Azdaja	254	1	18480:A,19134:R,3292:A,3292:C,3219:A,3218:U		1367
D	Bomblix_Flamefinger	254	1	11900:U		1377
D	Burstrox_Powderpate	254	1	3264:VC,11908:C,12318:C,511:R,510:VR		
D	Deelgeed	254	1	18516:C,11707:U,1640:C,1622:VR	1531	1374
D	Deimobugard	254	0	1640:C,1622:VR		
D	Faunus_Wyvern	254	0	3267:U,1122:C		
D	Fleshflayer_Killakriq	254	1	11755:A,17078:U,19291:R,1638:U,1631:R		1370
D	Fuath	254	1	18475:A,18553:R,3215:VC,3216:VC		1369
D	Gamayun	254	1	17110:U,11703:U	1426	
D	Glade_Wivre	254	0	3268:U,2426:R,2427:C,2428:VR		
D	Glen_Crab	254	0	4400:C,881:U,1193:VR		
D	Goblin_Meatgrinder	254	0	3274:U,507:R,508:VR		
D	Goblin_Plunderer	254	0	3273:U,511:R,510:VR		
D	Hillock_Murex	254	0	2640:R,2888:VR		
D	Ika-Roa	254	1	11947:U		
D	Ironclad_Sunderer	254	1	3293:A,3293:U,19732:U	1528	1372
D	Jaculus	254	1	3262:VC,17806:C,11716:U,3504:U,5569:R		
D	Knoll_Clionid	254	0	2890:R,2888:VR		
D	Lorelei	254	1	3263:VC,11702:U		
D	Maere	254	1	3294:A,3294:VC,11762:A,11700:VC,19135:R		1371
D	Melo_Melo	254	1	18536:C,888:C,11708:U,1889:U,1618:R	1532	1375
D	Minaruja	254	1	3261:VC,11573:U		
D	Ningishzida	254	1	11904:U	1530	1373
D	Peak_Pugil	254	0	3270:U,868:C		
D	Pond_Amoeban	254	0	2641:R,2888:VR		
D	Putrid_Peapuk	254	0	3504:R,5569:R,2229:R		
D	Raja	254	1	11896:A,11897:A,14241:C		1365
D	Rencounter_Chariot	254	1	17079:C,15909:C,11713:U		
D	Seelie	254	0	3271:U		
D	Sensenmann	254	0	3269:U,880:C,940:R		
D	Sinister_Seidel	254	0	3265:U,954:R,914:R		
D	Stream_Limule	254	0	2889:R,2888:VR		
D	Stygian_Djinn	254	0	3266:U,2549:C,18729:R		
D	Teekesselchen	254	1	3260:VC,16309:U		
D	Teugghia	254	1	11907:U		1376
D	Unseelie	254	0	3272:U		
D	Xibalba	254	1	3315:VC,11910:U	1438	
D	Shinryu	255	1	15959:R,16259:U,11625:R		
D	Shinryu_Star	255	1	15959:R,16259:U,11625:R		
D	Belaboring_Wasp	261	0	912:C,4370:U,846:R,925:VR,3960:VR		
D	Blanched_Mandragora	261	0	4368:U,6012:R,3960:VR		
D	Careening_Twitherym	261	0	3930:R,6013:R,3960:VR		
D	Colossal_Spider	261	0	838:U,6014:R,3960:VR		
D	Deathmaw_Orobon	261	0	5563:R,6012:R,3960:VR		
D	Downy_Emerald	261	0	846:C,6014:R,3960:VR		
D	Fernfelling_Chapuli	261	0	3941:U,3932:R,6015:R,3960:VR		
D	Frenzied_Mantis	261	0	3938:R,6015:R,3960:VR		
D	Knobby_Treant	261	0	923:C,918:U,4448:R,701:UR,3960:VR		
D	Longclaw_Raptor	261	0	853:U,3960:VR		
D	Resplendent_Luckybug	261	0	2506:C,3960:VR		
D	Sedge_Scorpion	261	0	897:C,896:U,3960:VR		
D	Undergrowth_Hornet	261	0	912:C,4370:U,846:R,925:VR,3960:VR		
D	Velkk_Torturer	261	0	3928:U,3960:VR		
D	Bellicose_Tarichuk	262	0	4362:U,1623:R,6017:R,3961:VR		
D	Hoary_Craklaw	262	0	3933:R,6018:R,3961:VR		
D	Perfidious_Crab	262	0	4400:U,881:R,6017:R,3961:VR		
D	Phantasmagoric_Umbril	262	0	3935:R,3917:R,3961:VR		
D	Primordial_Orobon	262	0	5563:R,3961:VR		
D	Scummy_Slug	262	0	2509:VR,6019:R,3961:VR		
D	Skinsipper_Chigoe	262	0	6016:R,3961:VR		
D	Vampire_Leech	262	0	924:U,6020:R,3961:VR		
D	Velkk_Destructeur	262	0	3928:U,3961:VR		
D	Velkk_Sage	262	0	3929:U,3961:VR		
D	Vorst_Gnat	262	0	2522:C,6019:R,3961:VR		
D	Zoldeff_Jagil	262	0	868:U,4484:R,6016:R,3961:VR		
D	Zoldeff_Jagil_Small	262	0	868:U,4484:R,6016:R,3961:VR		
D	Snippy_Rafflesia	270	0	8996:U,2513:C,2514:C		
R	seraph_blade	sword	light	125	war,rdm,pld,drk,blu,run
R	seraph_strike	club	light	40	war,whm,pld,drk,sam,blu,geo
R	tachi_koki	great_katana	light	175	sam,nin
R	sunburst	staff		150	war,mnk,whm,pld,geo
R	energy_drain	dagger		175	rdm,thf,brd,rng,nin,dnc
R	blade_ei	katana	dark	175	nin
R	shadow_of_death	scythe	dark	70	war,drk
R	red_lotus_blade	sword	fire	50	war,rdm,pld,drk,blu,run
R	earth_crusher	staff	earth	70	war,mnk,whm,pld,geo
R	cyclone	dagger	wind	125	rdm,thf,brd,rng,nin,dnc
R	tachi_jinpu	great_katana	wind	150	sam,nin
R	freezebite	great_sword	ice	100	war,pld,drk,run
R	raiden_thrust	polearm	thunder	70	war,pld,drg
I	485	broken_willow_fishing_rod
I	494	quadav_augury_shell
I	495	quadav_charm
I	497	gigas_socks
I	498	yagudo_bead_necklace
I	499	gigas_necklace
I	501	quadav_helm
I	502	garlaige_key
I	505	sheepskin
I	506	square_of_coeurl_leather
I	507	goblin_mail
I	508	goblin_helm
I	510	goblin_armor
I	511	goblin_mask
I	529	luminicloth
I	530	copy_of_the_castle_floor_plans
I	531	lanolin_cube
I	533	chunk_of_derfland_humus
I	534	clump_of_gausebit_wildgrass
I	535	engraved_key
I	537	damselfly_worm
I	538	magicked_skull
I	539	crab_apron
I	540	bloody_robe
I	541	cup_of_dhalmel_saliva
I	542	wild_rabbit_tail
I	543	rusty_key
I	544	pile_of_answer_sheets
I	549	delkfutt_key
I	550	steam_clock
I	551	bruised_starfruit
I	554	gold_orcmask
I	557	ahriman_lens
I	560	pinch_of_zeruhn_soot
I	563	chunk_of_glocolite
I	572	bag_of_herb_seeds
I	573	bag_of_vegetable_seeds
I	574	bag_of_fruit_seeds
I	575	bag_of_grain_seeds
I	580	bronze_box
I	582	meteorite
I	583	smooth_stone
I	584	torn_epistle
I	585	muddy_bar_tab
I	586	odd_postcard
I	587	damp_envelope
I	596	quadav_backplate
I	605	pickaxe
I	613	faded_crystal
I	624	clump_of_pamtam_kelp
I	637	vial_of_slime_oil
I	640	chunk_of_copper_ore
I	641	chunk_of_tin_ore
I	642	chunk_of_zinc_ore
I	643	chunk_of_iron_ore
I	644	chunk_of_mythril_ore
I	645	chunk_of_darksteel_ore
I	646	chunk_of_adaman_ore
I	647	chunk_of_molybdenum_ore
I	650	brass_ingot
I	655	adaman_ingot
I	656	beastcoin
I	658	damascus_ingot
I	677	chunk_of_white_steel
I	688	arrowwood_log
I	690	elm_log
I	699	oak_log
I	701	rosewood_log
I	703	petrified_log
I	722	divine_log
I	724	piece_of_magnolia_lumber
I	725	piece_of_hickory_lumber
I	736	chunk_of_silver_ore
I	737	chunk_of_gold_ore
I	738	chunk_of_platinum_ore
I	739	chunk_of_orichalcum_ore
I	744	silver_ingot
I	745	gold_ingot
I	746	platinum_ingot
I	747	orichalcum_ingot
I	748	gold_beastcoin
I	749	mythril_beastcoin
I	750	silver_beastcoin
I	751	platinum_beastcoin
I	768	flint_stone
I	769	red_rock
I	770	blue_rock
I	771	yellow_rock
I	772	green_rock
I	773	translucent_rock
I	774	purple_rock
I	775	black_rock
I	776	white_rock
I	784	jadeite
I	786	ruby
I	787	diamond
I	791	aquamarine
I	792	pearl
I	793	black_pearl
I	797	painite
I	801	chrysoberyl
I	803	sunstone
I	805	zircon
I	810	fluorite
I	816	spool_of_silk_thread
I	817	spool_of_grass_thread
I	818	spool_of_cotton_thread
I	824	square_of_grass_cloth
I	825	square_of_cotton_cloth
I	826	square_of_linen_cloth
I	827	square_of_wool_cloth
I	828	square_of_velvet_cloth
I	829	square_of_silk_cloth
I	831	square_of_shining_cloth
I	833	clump_of_moko_grass
I	834	ball_of_saruta_cotton
I	836	square_of_damascene_cloth
I	837	spool_of_malboro_fiber
I	838	spider_web
I	839	piece_of_crawler_cocoon
I	840	chocobo_feather
I	841	yagudo_feather
I	842	giant_bird_feather
I	843	giant_bird_plume
I	846	insect_wing
I	847	bird_feather
I	848	square_of_dhalmel_leather
I	849	undead_skin
I	850	square_of_sheep_leather
I	852	lizard_skin
I	853	raptor_skin
I	854	cockatrice_skin
I	855	square_of_black_tiger_leather
I	856	rabbit_hide
I	857	dhalmel_hide
I	858	wolf_hide
I	859	ram_skin
I	860	behemoth_hide
I	861	black_tiger_hide
I	863	coeurl_hide
I	865	handful_of_nidhoggs_scales
I	866	handful_of_wyvern_scales
I	867	handful_of_dragon_scales
I	868	handful_of_pugil_scales
I	874	amaltheia_hide
I	876	manta_skin
I	878	karakul_skin
I	880	bone_chip
I	881	crab_shell
I	882	sheep_tooth
I	883	behemoth_horn
I	884	black_tiger_fang
I	886	demon_skull
I	887	coral_fragment
I	888	seashell
I	889	beetle_shell
I	891	bat_fang
I	893	giant_femur
I	894	beetle_jaw
I	895	ram_horn
I	896	scorpion_shell
I	897	scorpion_claw
I	901	venomous_claw
I	902	demon_horn
I	903	dragon_talon
I	904	set_of_giant_fish_bones
I	905	wyvern_skull
I	906	starmite_shell
I	907	cold_bone
I	908	adamantoise_shell
I	909	guivres_skull
I	910	lumbering_horn
I	911	rampaging_horn
I	912	beehive_chip
I	914	vial_of_mercury
I	916	cactuar_needle
I	918	sprig_of_mistletoe
I	919	clump_of_boyahda_moss
I	920	malboro_vine
I	921	bottle_of_ahriman_tears
I	922	bat_wing
I	923	dryad_root
I	924	vial_of_fiend_blood
I	925	giant_stinger
I	926	lizard_tail
I	927	coeurl_whisker
I	928	pinch_of_bomb_ash
I	930	vial_of_beastman_blood
I	934	pinch_of_yuhtunga_sulfur
I	935	ahriman_wing
I	936	chunk_of_rock_salt
I	937	block_of_animal_glue
I	938	sprig_of_papaka_grass
I	939	hecteyes_eye
I	940	revival_tree_root
I	942	philosophers_stone
I	943	pinch_of_poison_dust
I	947	jar_of_firesand
I	948	carnation
I	952	bag_of_poison_flour
I	953	treant_bulb
I	954	magic_pot_shard
I	955	golem_shard
I	959	dahlia
I	960	ace_of_cups_card
I	961	two_of_cups_card
I	962	three_of_cups_card
I	963	four_of_cups_card
I	964	five_of_cups_card
I	965	six_of_cups_card
I	966	seven_of_cups_card
I	967	eight_of_cups_card
I	968	nine_of_cups_card
I	969	ten_of_cups_card
I	970	jack_of_cups_card
I	971	queen_of_cups_card
I	973	ace_of_batons_card
I	974	two_of_batons_card
I	975	three_of_batons_card
I	976	four_of_batons_card
I	977	five_of_batons_card
I	978	six_of_batons_card
I	979	seven_of_batons_card
I	980	eight_of_batons_card
I	981	nine_of_batons_card
I	982	ten_of_batons_card
I	983	jack_of_batons_card
I	984	queen_of_batons_card
I	986	ace_of_swords_card
I	987	two_of_swords_card
I	988	three_of_swords_card
I	989	four_of_swords_card
I	990	five_of_swords_card
I	991	six_of_swords_card
I	992	seven_of_swords_card
I	993	eight_of_swords_card
I	994	nine_of_swords_card
I	995	ten_of_swords_card
I	996	jack_of_swords_card
I	997	queen_of_swords_card
I	999	ace_of_coins_card
I	1000	two_of_coins_card
I	1001	three_of_coins_card
I	1002	four_of_coins_card
I	1003	five_of_coins_card
I	1004	six_of_coins_card
I	1005	seven_of_coins_card
I	1006	eight_of_coins_card
I	1007	nine_of_coins_card
I	1008	ten_of_coins_card
I	1009	jack_of_coins_card
I	1010	queen_of_coins_card
I	1012	nue_fang
I	1013	morbolger_vine
I	1014	dodo_skin
I	1015	sand_bat_fang
I	1016	remi_shell
I	1017	scorpion_stinger
I	1018	bulb_of_shaman_garlic
I	1019	chunk_of_lufet_salt
I	1024	ghelsba_chest_key
I	1025	palborough_chest_key
I	1026	giddeus_chest_key
I	1027	ranperre_chest_key
I	1028	dangruf_chest_key
I	1029	horutoto_chest_key
I	1030	ordelle_chest_key
I	1031	gusgen_chest_key
I	1032	shakhrami_chest_key
I	1033	davoi_chest_key
I	1034	beadeaux_chest_key
I	1035	oztroja_chest_key
I	1036	delkfutt_chest_key
I	1037	feiyin_chest_key
I	1038	zvahl_chest_key
I	1039	eldieme_chest_key
I	1040	nest_chest_key
I	1041	garlaige_chest_key
I	1042	davoi_coffer_key
I	1043	beadeaux_coffer_key
I	1044	oztroja_coffer_key
I	1045	nest_coffer_key
I	1046	eldieme_coffer_key
I	1047	garlaige_coffer_key
I	1048	zvahl_coffer_key
I	1049	uggalepih_coffer_key
I	1050	rancor_den_coffer_key
I	1051	kuftal_coffer_key
I	1052	boyahda_coffer_key
I	1053	cauldron_coffer_key
I	1054	quicksand_coffer_key
I	1055	grotto_chest_key
I	1056	onzozo_chest_key
I	1057	toraimarai_coffer_key
I	1058	ruaun_coffer_key
I	1059	grotto_coffer_key
I	1060	velugannon_coffer_key
I	1061	sacrarium_chest_key
I	1062	oldton_chest_key
I	1063	newton_coffer_key
I	1064	psoxja_chest_key
I	1088	piece_of_ancient_papyrus
I	1089	clump_of_exoray_mold
I	1090	chunk_of_bomb_coal
I	1091	lump_of_chandelier_coal
I	1093	antique_coin
I	1094	nail_puller
I	1095	well_weight
I	1096	tavnazia_pass
I	1097	canteen_of_yagudo_holy_water
I	1098	tavnazia_bell
I	1099	parasite_skin
I	1100	xalmo_feather
I	1101	mottled_quadav_egg
I	1103	davoi_storage_key
I	1104	glowstone
I	1105	bag_of_seeds
I	1106	whine_cellar_key
I	1107	pinch_of_glittersand
I	1108	pinch_of_sulfur
I	1110	vial_of_black_beetle_blood
I	1112	handful_of_orcish_mail_scales
I	1114	vial_of_quadav_mage_blood
I	1116	manticore_hide
I	1118	antican_pauldron
I	1119	tonberry_coat
I	1121	antican_robe
I	1122	wyvern_skin
I	1123	manticore_fang
I	1124	wyvern_wing
I	1125	carbuncles_ruby
I	1132	square_of_raxa
I	1133	vial_of_dragon_blood
I	1136	uggalepih_key
I	1137	prelate_key
I	1138	unlit_lantern
I	1139	rancor_flame
I	1142	judgment_key
I	1143	cursed_key
I	1145	tonberry_board
I	1146	slab_of_elshimo_marble
I	1147	rock_of_ancient_salt
I	1148	clump_of_shoalweed
I	1149	star_spinel
I	1150	snobby_letter
I	1152	lump_of_bomb_steel
I	1154	three-leaf_mandragora_bud
I	1155	handful_of_iron_sand
I	1156	crawler_calculus
I	1157	handful_of_the_sands_of_silence
I	1158	wandering_bulb
I	1160	frag_rock
I	1162	tonberry_lantern
I	1163	lock_of_manticore_hair
I	1165	doll_shard
I	1168	sack_of_fish_bait
I	1181	clump_of_goobbue_humus
I	1183	offering_to_uggalepih
I	1184	uggalepih_whistle
I	1186	bomb_queen_core
I	1187	pinch_of_bomb_queen_ash
I	1189	rattling_egg
I	1190	antican_tag
I	1193	high-quality_crab_shell
I	1195	flask_of_romaeve_spring_water
I	1196	qiqirn_cape
I	1199	northern_fur
I	1200	piece_of_eastern_pottery
I	1209	vial_of_desert_venom
I	1236	bag_of_cactus_stems
I	1237	bag_of_tree_cuttings
I	1263	leshonki_bulb
I	1264	clump_of_great_boyahda_moss
I	1265	four-leaf_korrigan_bud
I	1266	tonberry_rattle
I	1267	bag_of_bee_larvae
I	1270	arachne_web
I	1271	pigeons_blood_ruby
I	1272	arioch_fang
I	1273	namtar_bone
I	1274	southern_pearl
I	1275	amemet_skin
I	1276	tarasque_skin
I	1277	lindwurm_skin
I	1279	square_of_taffeta_cloth
I	1280	square_of_sarcenet_cloth
I	1281	square_of_cheviot_cloth
I	1282	flauros_whisker
I	1283	ose_whisker
I	1288	wooden_hakutaku_eye
I	1289	burning_hakutaku_eye
I	1290	earthen_hakutaku_eye
I	1291	golden_hakutaku_eye
I	1292	damp_hakutaku_eye
I	1293	narasimha_hide
I	1295	twincoon
I	1296	yowie_skin
I	1298	hakutaku_eye_cluster
I	1311	piece_of_oxblood
I	1312	piece_of_angel_skin
I	1313	lock_of_sirens_hair
I	1404	seal_of_genbu
I	1405	seal_of_seiryu
I	1406	seal_of_byakko
I	1407	seal_of_suzaku
I	1408	bottle_of_illuminink
I	1414	piece_of_wisteria_lumber
I	1418	gem_of_the_east
I	1419	springstone
I	1420	gem_of_the_south
I	1421	summerstone
I	1422	gem_of_the_west
I	1423	autumnstone
I	1424	gem_of_the_north
I	1425	winterstone
I	1426	warriors_testimony
I	1427	monks_testimony
I	1428	white_mages_testimony
I	1429	black_mages_testimony
I	1430	red_mages_testimony
I	1431	thiefs_testimony
I	1432	paladins_testimony
I	1433	dark_knights_testimony
I	1434	beastmasters_testimony
I	1435	bards_testimony
I	1436	rangers_testimony
I	1437	samurais_testimony
I	1438	ninjas_testimony
I	1439	dragoons_testimony
I	1440	summoners_testimony
I	1441	libation_abjuration
I	1442	oblation_abjuration
I	1443	pinch_of_dried_mugwort
I	1445	freyas_tear
I	1446	lacquer_tree_log
I	1449	tukuku_whiteshell
I	1450	lungo-nango_jadeshell
I	1452	ordelle_bronzepiece
I	1453	montiont_silverpiece
I	1455	one_byne_bill
I	1456	one_hundred_byne_bill
I	1464	lancewood_log
I	1465	slab_of_granite
I	1466	pile_of_relic_iron
I	1469	chunk_of_wootz_ore
I	1470	sparkling_stone
I	1473	high-quality_scorpion_shell
I	1474	infinity_core
I	1476	bag_of_xhifhut_strings
I	1477	xhifhut_body
I	1478	xhifhut_bow
I	1479	xhifhut_head
I	1480	mermaid_head
I	1481	mermaid_body
I	1482	mermaid_hands
I	1483	mermaid_tail
I	1484	rancor_mantle
I	1485	rancor_globe
I	1486	rancor_tank
I	1487	rancor_handle
I	1516	griffon_hide
I	1517	giant_frozen_head
I	1518	colossal_skull
I	1519	fresh_orc_liver
I	1520	jar_of_goblin_grease
I	1521	vial_of_slime_juice
I	1525	adamantoise_egg
I	1526	wyrm_beard
I	1527	behemoth_tongue
I	1528	red_cryptex
I	1529	darksteel_engraving
I	1530	seven-knot_quipu
I	1531	sack_of_galka_fangs
I	1532	jade_cryptex
I	1533	silver_engraving
I	1534	sack_of_mithra_fangs
I	1535	thirteen-knot_quipu
I	1536	tiger_leather_missive
I	1537	behemoth_leather_missive
I	1538	ram_leather_missive
I	1539	sack_of_hell_hound_fangs
I	1540	dhalmel_leather_missive
I	1541	sack_of_beach_bunny_fangs
I	1542	sheep_leather_missive
I	1543	coeurl_leather_missive
I	1571	mystic_fragment
I	1572	ornate_fragment
I	1573	holy_fragment
I	1574	intricate_fragment
I	1575	runaeic_fragment
I	1576	seraphic_fragment
I	1577	tenebrous_fragment
I	1578	stellar_fragment
I	1579	demoniac_fragment
I	1580	divine_fragment
I	1581	heavenly_fragment
I	1582	celestial_fragment
I	1583	snarled_fragment
I	1584	mysterial_fragment
I	1585	ethereal_fragment
I	1589	shard_of_necropsyche
I	1591	high-quality_coeurl_hide
I	1592	cactuar_root
I	1604	mannequin_legs
I	1605	mannequin_feet
I	1614	corse_bracelet
I	1615	buffalo_horn
I	1616	antlion_jaw
I	1617	flytrap_leaf
I	1618	uragnite_shell
I	1619	hippogryph_feather
I	1620	taurus_horn
I	1621	taurus_wing
I	1622	bugard_tusk
I	1623	eft_skin
I	1624	bugbear_mask
I	1625	moblin_helm
I	1626	bottle_of_avatar_blood
I	1628	buffalo_hide
I	1630	pinch_of_cluster_ash
I	1631	moblin_armor
I	1632	moblin_mail
I	1633	handful_of_clot_plasma
I	1638	moblin_mask
I	1639	corse_robe
I	1640	bugard_skin
I	1649	scarlet_stone
I	1650	chunk_of_kopparnickel_ore
I	1651	spool_of_moblin_thread
I	1653	demon_pen
I	1654	igneous_rock
I	1658	sealion_crest_key
I	1659	coral_crest_key
I	1660	bronze_key
I	1661	bulb_of_misareaux_garlic
I	1662	cathedral_tapestry
I	1663	arnica_root
I	1664	eastern_gem
I	1665	copper_key
I	1666	chameleon_diamond
I	1667	cluster_core
I	1668	cleanly_snapped_rod
I	1669	pinch_of_hoary_bomb_ash
I	1680	high-quality_bugard_skin
I	1682	ingot_of_royal_treasury_gold
I	1683	piece_of_attohwa_ginseng
I	1684	gold_key
I	1685	bottle_of_warding_oil
I	1686	soiled_letter
I	1687	recollection_of_fear
I	1688	recollection_of_pain
I	1689	recollection_of_guilt
I	1690	hippogryph_tailfeather
I	1691	giant_scale
I	1692	carmine_chip
I	1693	cyan_chip
I	1694	gray_chip
I	1695	bunch_of_habanero_peppers
I	1696	magicked_steel_ingot
I	1697	piece_of_spruce_lumber
I	1698	extra-fine_file
I	1700	spool_of_bloodthread
I	1703	chunk_of_kunwu_ore
I	1704	chunk_of_kunwu_iron
I	1706	nyumomo_doll
I	1707	piece_of_eastern_paper
I	1708	handful_of_counterfeit_gil
I	1709	naphille_pochette
I	1710	copy_of_fernans_diaries
I	1712	clump_of_cashmere_wool
I	1713	spool_of_cashmere_thread
I	1714	square_of_cashmere_cloth
I	1718	megalobugard_tusk
I	1719	harajnite_shell
I	1720	teal_memosphere
I	1721	beryl_memosphere
I	1722	indigo_memosphere
I	1723	white_memosphere
I	1724	soulflayer_robe
I	1725	snow_lily
I	1726	egret_fishing_rod
I	1727	piece_of_garhada_teak_lumber
I	1728	chunk_of_ordrynite
I	1729	moblin_hotrok
I	1738	shakudo_ingot
I	1739	square_of_balloon_cloth
I	1740	iolite
I	1741	high-quality_eft_skin
I	1756	remnant_of_a_cerebrator
I	1757	remnant_of_a_coveter
I	1758	remnant_of_a_satiator
I	1759	recollection_of_suffering
I	1760	recollection_of_animosity
I	1761	recollection_of_anxiety
I	1781	sylvan_stone
I	1782	florid_stone
I	1783	sample_of_luminian_tissue
I	1784	phuabo_organ
I	1785	xzomit_organ
I	1786	aern_organ
I	1787	hpemde_organ
I	1788	yovra_organ
I	1816	wyrm_horn
I	1817	cactus_arm
I	1818	euvhi_organ
I	1819	luminion_chip
I	1822	supernal_fragment
I	1824	haunted_muleta
I	1827	premium_bag
I	1830	sack_of_lugworm_sand
I	1831	sack_of_little_worm_mulch
I	1836	marble_slab
I	1843	square_of_spectral_crimson
I	1844	square_of_spectral_goldenrod
I	1847	fifth_virtue
I	1848	fourth_virtue
I	1849	sixth_virtue
I	1850	first_virtue
I	1851	deed_of_placidity
I	1852	high-quality_phuabo_organ
I	1853	second_virtue
I	1854	deed_of_moderation
I	1855	high-quality_xzomit_organ
I	1856	third_virtue
I	1858	moblumin_ingot
I	1861	moblin_sheepskin
I	1864	high-quality_antlion_jaw
I	1869	lamia_skin
I	1870	deed_of_sensibility
I	1871	high-quality_hpemde_organ
I	1872	ghrah_m_chip
I	1877	fomor_codex
I	1878	air_tank
I	1880	pot_of_clustered_tar
I	1885	chunk_of_zincite
I	1888	sack_of_silica
I	1889	sack_of_white_sand
I	1898	vial_of_fresh_blood
I	1899	high-quality_euvhi_organ
I	1900	high-quality_aern_organ
I	1911	aura_of_adulation
I	1912	aura_of_voracity
I	1913	sin_of_indignation
I	1914	sin_of_indolence
I	1915	sin_of_indulgence
I	1916	sin_of_invidiousness
I	1917	sin_of_insolence
I	1918	sin_of_infatuation
I	1919	sin_of_intemperance
I	1979	cup_of_leech_saliva
I	1980	jar_of_antican_acid
I	1981	skull_locust
I	1982	king_locust
I	1983	mushroom_locust
I	1984	snapping_mole
I	1985	helmet_mole
I	2013	vial_of_lizard_blood
I	2014	vial_of_bird_blood
I	2015	vial_of_beast_blood
I	2016	lump_of_loam
I	2108	monarchs_orb
I	2121	ovinnik_hide
I	2123	catoblepas_hide
I	2146	merrow_scale
I	2148	puk_wing
I	2149	apkallu_feather
I	2150	colibri_feather
I	2151	marid_hide
I	2153	qiqirn_sandbag
I	2157	imp_horn
I	2158	hydra_fang
I	2159	qutrub_bandage
I	2160	troll_pauldron
I	2161	troll_vambrace
I	2162	mamool_ja_helmet
I	2163	imp_wing
I	2164	pephredo_hive_chip
I	2165	qutrub_gorget
I	2166	lock_of_marid_hair
I	2167	lamian_armlet
I	2168	cerberus_claw
I	2169	cerberus_hide
I	2171	colibri_beak
I	2172	hydra_scale
I	2173	wamoura_cocoon
I	2174	archaic_mirror
I	2175	chunk_of_flan_meat
I	2188	wyvern_tailskin
I	2198	water_spiders_web
I	2212	gunpowder_swathe
I	2218	lamian_claw_key
I	2219	lamian_fang_key
I	2220	lamian_bone_key
I	2221	halvung_shakudo_key
I	2222	halvung_bronze_key
I	2223	halvung_brass_key
I	2224	mamook_silverscale_key
I	2225	mamook_tanscale_key
I	2226	mamook_blackscale_key
I	2227	mamool_ja_collar
I	2229	vial_of_chimera_blood
I	2274	square_of_mohbwa_cloth
I	2275	scintillant_ingot
I	2307	vial_of_jodys_acid
I	2322	attuner
I	2323	tactical_processor
I	2324	drum_magazine
I	2325	equalizer
I	2326	target_marker
I	2327	mana_channeler
I	2328	eraser
I	2329	smoke_screen
I	2331	blue_mages_testimony
I	2332	corsairs_testimony
I	2333	puppetmasters_testimony
I	2334	poroggo_hat
I	2335	soulflayer_tentacle
I	2336	soulflayer_staff
I	2337	clump_of_wamoura_hair
I	2338	wamoura_scale
I	2355	ja_jas_chestplate
I	2356	gurfurlurs_helmet
I	2357	medusas_armlet
I	2361	ameretat_vine
I	2365	vial_of_demon_blood
I	2371	khimaira_horn
I	2372	khimaira_mane
I	2373	khimaira_tail
I	2375	zhayolm_card
I	2376	arrapago_card
I	2377	bhaflau_card
I	2384	smoke-filled_flask
I	2385	moldy_buckler
I	2386	hoary_battle_horn
I	2387	flickering_lantern
I	2388	chunk_of_diorite
I	2413	coiler
I	2414	steam_jacket
I	2426	wivre_horn
I	2427	wivre_maul
I	2428	wivre_hide
I	2461	rusty_medal
I	2462	frayed_arrow
I	2463	tuft_of_colorful_hair
I	2488	piece_of_alexandrite
I	2490	forbidden_key
I	2497	kukulkans_skin
I	2498	briareuss_sash
I	2499	regurgitated_wing
I	2503	handful_of_almonds
I	2504	heavy_quadav_chestplate
I	2505	heavy_quadav_backplate
I	2506	ladybug_wing
I	2507	lycopodium_flower
I	2509	slug_eye
I	2510	orc_helmet
I	2511	orc_pauldron
I	2512	lynx_hide
I	2513	rafflesia_vine
I	2514	rafflesia_petal
I	2518	smilodon_hide
I	2519	yagudo_osode
I	2520	yagudo_kote
I	2521	gnole_claw
I	2522	gnat_wing
I	2523	peiste_skin
I	2524	peiste_stinger
I	2525	bottled_pixie
I	2527	red_oven_mitt
I	2531	shard_of_obsidian
I	2539	tuft_of_dhalmel_hair
I	2542	goblin_mess_tin
I	2543	goblin_weel
I	2549	pinch_of_djinn_ash
I	2556	dancers_testimony
I	2557	scholars_testimony
I	2558	block_of_yagudo_glue
I	2562	one_hundred_eight-knot_quipu
I	2564	jar_of_peiste_pellets
I	2565	jar_of_gnole_pellets
I	2566	jar_of_gnat_pellets
I	2567	dorter_key
I	2570	pelt_of_dawon
I	2572	pandemonium_key
I	2573	jug_of_monkey_wine
I	2574	bar_of_ferrite
I	2575	bagged_sheep_botfly
I	2576	olzhiryan_cactus_paddle
I	2577	bunch_of_senorita_pamamas
I	2578	jar_of_oily_blood
I	2579	strand_of_samariri_corpsehair
I	2580	hellcage_butterfly
I	2581	jug_of_floral_nectar
I	2582	wedge_of_rodent_cheese
I	2583	chunk_of_buffalo_corpse
I	2584	vial_of_pure_blood
I	2585	vinegar_pie
I	2586	jar_of_rock_juice
I	2587	slab_of_raw_buffalo
I	2588	lump_of_bone_charcoal
I	2589	pinch_of_granulated_sugar
I	2590	clump_of_shadeleaves
I	2591	beaker_of_pectin
I	2592	flask_of_cog_lubricant
I	2593	chunk_of_singed_buffalo
I	2594	bound_exorcism_treatise
I	2595	clump_of_myrrh
I	2596	whole_rose_scampi
I	2597	opalus_gem
I	2598	merrow_no._11_molting
I	2599	mint_drop
I	2600	pile_of_golden_teeth
I	2601	greenling
I	2602	bottle_of_spoilt_blood
I	2609	tinnins_fang
I	2610	armed_gears_fragment
I	2611	gotoh_zhas_necklace
I	2612	deas_horn
I	2613	iriz_imas_hide
I	2614	amooshahs_tendril
I	2615	iriri_samariris_hat
I	2616	vulpangues_wing
I	2617	chamroshs_beak
I	2618	gigiroons_cape
I	2619	sarameyas_hide
I	2620	nosferatus_claw
I	2621	bhurborlors_vambrace
I	2622	achamoths_antenna
I	2623	anantabogas_heart
I	2624	pile_of_reactons_ashes
I	2625	blob_of_dextroses_blubber
I	2626	brass_borers_cocoon
I	2627	globule_of_claret
I	2628	obs_arm
I	2629	tygers_tail
I	2630	mahjlaefs_staff
I	2631	experimental_lamias_armband
I	2632	nuhns_esca
I	2633	wulgarus_head
I	2634	zareekhls_neckpiece
I	2635	verdelets_wing
I	2636	velioniss_bone
I	2637	lil_apkallus_egg
I	2638	chigre
I	2640	murex_spicule
I	2641	amoeban_pseudopod
I	2652	gigas_helm
I	2653	gigas_gauntlets
I	2654	dark_ixion_horn
I	2655	dark_ixion_tail
I	2678	maple_strongbox
I	2679	magnolia_strongbox
I	2680	beech_strongbox
I	2681	evergreen_strongbox
I	2682	holly_strongbox
I	2683	oak_strongbox
I	2684	elm_strongbox
I	2685	willow_strongbox
I	2686	bronze_letterbox
I	2687	brass_letterbox
I	2688	shakudo_letterbox
I	2689	paktong_letterbox
I	2690	pig_iron_letterbox
I	2691	iron_letterbox
I	2692	cast_iron_letterbox
I	2693	wrought_iron_letterbox
I	2694	bamboo_grass_basket
I	2695	bamboo_medicine_basket
I	2696	bamboo_bugcage
I	2697	bamboo_flower_basket
I	2698	bamboo_birdcage
I	2699	bamboo_charcoal_basket
I	2700	bamboo_tea_basket
I	2701	bamboo_snakecage
I	2711	khroma_nugget
I	2728	cernunnos_bulb
I	2729	hydrangea
I	2740	seedspall_lux
I	2741	seedspall_luna
I	2742	seedspall_astrum
I	2747	gargouille_horn
I	2748	gargouille_shank
I	2749	gargouille_eye
I	2750	amphiptere_hide
I	2752	amphiptere_whisker
I	2753	amphiptere_claw
I	2754	ruszor_fang
I	2755	ruszor_hide
I	2757	orcish_armor_plate
I	2758	quadav_backscale
I	2759	block_of_yagudo_caulk
I	2776	pumice_stone
I	2777	vial_of_magicked_blood
I	2778	inferior_cocoon
I	2808	vial_of_ebon_pigment
I	2809	vial_of_furia_pigment
I	2810	vial_of_ebur_pigment
I	2811	aptant_of_primus
I	2812	aptant_of_aecus
I	2813	aptant_of_durus
I	2814	aptant_of_bellum
I	2815	aptant_of_arkhe
I	2816	aptant_of_tachus
I	2817	aptant_of_pera
I	2818	aptant_of_ishis
I	2819	aptant_of_fyrst
I	2820	aptant_of_geoc
I	2821	aptant_of_haelan
I	2822	aptant_of_secan
I	2823	iridium_ingot
I	2824	square_of_shagreen
I	2825	square_of_cambric
I	2826	mandragora_scale
I	2827	spool_of_rugged_gold_thread
I	2828	herensugue_skin
I	2829	square_of_radiant_velvet
I	2830	bastet_fang
I	2831	yellow_brass_chain
I	2832	samwells_shank
I	2833	piece_of_thunder_coral
I	2834	immortal_molt
I	2835	lock_of_dahu_hair
I	2836	woolly_pelage
I	2837	ratatoskr_pelt
I	2838	square_of_ephemeral_cloth
I	2839	coquecigrue_skin
I	2840	imperial_topaz
I	2841	ingot_of_quadav_silver
I	2842	flawed_garnet
I	2844	penumbral_brass_ingot
I	2845	loop_of_aramid_fiber
I	2846	piece_of_hefty_oak_lumber
I	2847	blue_jasper
I	2848	grimy_bronze_sheet
I	2849	likho_talon
I	2850	ingot_of_sahagin_gold
I	2851	bukktooth
I	2852	ingot_of_tenebrium
I	2853	malebolge_mandrel
I	2854	stately_crab_shell
I	2855	piece_of_mahogany_heartwood
I	2856	square_of_ensanguined_cloth
I	2857	lump_of_tokkyu_tama-hagane
I	2858	wolfram_steel_ingot
I	2859	chunk_of_cobalt_ore
I	2860	slab_of_plumbago
I	2861	timeworn_talisman
I	2874	lambent_scale
I	2875	ethereal_squama
I	2876	muculent_ingot
I	2877	ingot_of_befouled_silver
I	2878	square_of_scarlet_kadife
I	2879	igneous_barnacle
I	2880	kidney_stone
I	2881	eye_of_verthandi
I	2882	baby_blobdingnag
I	2883	ruthvens_nail
I	2884	krabkatoa_shell
I	2885	orcus_mandible
I	2888	sanguinet
I	2889	limule_pincer
I	2890	clionid_wing
I	2891	dried_chigoe
I	2892	raw_mutton_chop
I	2893	gargantuan_black_tiger_fang
I	2894	trophy_shield
I	2895	oversized_sock
I	2896	massive_armband
I	2897	transparent_insect_wing
I	2898	piceous_scale
I	2899	winter_puk_egg
I	2900	bug-eaten_hat
I	2901	giant_agaricus_mushroom
I	2902	filthy_gnole_claw
I	2903	vial_of_eft_blood
I	2904	giant_slug_eyestalk
I	2905	square_of_moonglow_cloth
I	2906	rotting_eyeball
I	2907	tiny_morbol_vine
I	2908	oblivispore_mushroom
I	2909	clump_of_snakeskin_moss
I	2910	armored_dragonhorn
I	2911	ripped_eft_skin
I	2912	giant_bugard_tusk
I	2913	clouded_lens
I	2914	murmuring_globule
I	2915	high-quality_clionid_wing
I	2916	high-quality_limule_pincer
I	2917	bloodshot_hecteye
I	2918	baleful_skull
I	2919	bloody_fang
I	2920	clump_of_alkaline_humus
I	2921	venomous_scorpion_stinger
I	2922	eft_egg
I	2923	chunk_of_cockatrice_tailmeat
I	2924	shocking_whisker
I	2925	resilient_mane
I	2926	moaning_vestige
I	2927	glavoid_shell
I	2928	two-leaf_chloris_bud
I	2929	helm_of_briareus
I	2930	carabosses_gem
I	2931	vial_of_fistule_discharge
I	2932	kukulkans_fang
I	2933	chukwas_egg
I	2934	manananggals_necklet
I	2935	marvins_pelage
I	2936	chasmic_stinger
I	2937	raskovnik_vine
I	2938	bakkas_wing
I	2939	cuelebres_horn
I	2940	mictlantecuhtlis_habit
I	2941	keesha_poppos_pamama
I	2942	mikeys_silver_nugget
I	2943	balaur_skull
I	2944	lieje_lantern
I	2945	shriveled_wing
I	2946	tarnished_pincer
I	2947	exorcised_skull
I	2948	clump_of_acidic_humus
I	2949	quivering_eft_egg
I	2950	smooth_whisker
I	2951	piece_of_malachite
I	2953	jar_of_viscous_spittle
I	2954	powder_casket
I	2961	sanguine_spike
I	2962	itzpapalotls_scale
I	2963	ulhuadshis_fang
I	2964	sobeks_skin
I	2965	cirein-croins_lantern
I	2966	bukhiss_wing
I	2967	sednas_tusk
I	2975	manigordo_tusk
I	2976	chunk_of_badlands_salt
I	2977	punch_bug
I	3072	withered_cocoon
I	3073	eruca_egg
I	3074	lump_of_blanched_silver
I	3075	vial_of_undying_ooze
I	3076	handful_of_bone_chips
I	3077	set_of_wailing_rags
I	3078	cracked_dragonscale
I	3079	gory_pincer
I	3080	extended_eyestalk
I	3081	coeurl_round
I	3082	withered_bud
I	3083	mangled_cockatrice_skin
I	3084	great_root
I	3085	bewitching_tusk
I	3086	handful_of_molt_scraps
I	3087	handful_of_apkallu_down
I	3088	avian_remex
I	3089	chunk_of_orobon_cheekmeat
I	3090	spheroid_plate
I	3091	hardened_raptor_skin
I	3092	mocking_beak
I	3093	slice_of_high-quality_crab_meat
I	3094	chunk_of_high-quality_rock_salt
I	3095	worm-eaten_bud
I	3096	spotted_flyfrond
I	3097	black_rabbit_tail
I	3098	gnarled_taurus_horn
I	3099	gargouille_stone
I	3100	moonbeam_clam
I	3101	dented_skull
I	3102	stiffened_tentacle
I	3103	black_whisker
I	3104	opaque_wing
I	3105	fortune_wing
I	3106	vial_of_djinn_ashes
I	3107	shockshroom
I	3108	crawler_floatstone
I	3109	high-quality_rabbit_hide
I	3210	stone_of_vision
I	3211	coin_of_vision
I	3212	jewel_of_vision
I	3213	card_of_vision
I	3214	stone_of_ardor
I	3215	coin_of_ardor
I	3216	jewel_of_ardor
I	3217	card_of_ardor
I	3218	stone_of_wieldance
I	3219	coin_of_wieldance
I	3220	jewel_of_wieldance
I	3221	card_of_wieldance
I	3222	stone_of_balance
I	3223	coin_of_balance
I	3224	jewel_of_balance
I	3225	card_of_balance
I	3226	stone_of_voyage
I	3227	coin_of_voyage
I	3228	jewel_of_voyage
I	3229	card_of_voyage
I	3230	vial_of_tablilla_mercury
I	3231	sharabha_hide
I	3232	tiger_kings_hide
I	3233	vial_of_vadleany_fluid
I	3234	bottle_of_oasis_water
I	3235	sandy_shard
I	3236	smoldering_arm
I	3237	sand-caked_fang
I	3238	high-quality_dhalmel_hide
I	3239	vial_of_puppets_blood
I	3240	high-quality_cockatrice_skin
I	3241	ladybird_leaf
I	3242	high-quality_scorpion_claw
I	3243	handful_of_sabulous_clay
I	3244	sprig_of_giant_mistletoe
I	3245	bevel_gear
I	3246	snow_god_core
I	3247	sisyphus_fragment
I	3248	rimed_wing
I	3249	audumbla_hide
I	3250	helical_gear
I	3251	vial_of_gear_fluid
I	3252	gelid_arm
I	3253	high-quality_marid_hide
I	3254	ice_wyvern_scale
I	3255	handful_of_whiteworm_clay
I	3256	imp_sentrys_horn
I	3257	benumbed_eye
I	3258	high-quality_buffalo_horn
I	3259	high-quality_black_tiger_hide
I	3260	teekesselchen_fragment
I	3261	minaruja_skull
I	3262	jaculus_wing
I	3263	naiads_lock
I	3264	jar_of_goblin_gunpowder
I	3265	flask_of_bubbling_oil
I	3266	darkflame_arm
I	3267	pursuers_wing
I	3268	high-quality_wivre_hide
I	3269	decaying_molar
I	3270	high-quality_pugil_scale
I	3271	fay_teardrop
I	3272	unseelie_eye
I	3273	length_of_goblin_rope
I	3274	jar_of_goblin_oil
I	3287	orthruss_claw
I	3288	draguas_scale
I	3289	apademaks_horn
I	3290	isgebinds_heart
I	3291	alfards_fang
I	3292	azdajas_horn
I	3293	iron_plate
I	3294	colorless_soul
I	3310	barrier_module_ii
I	3312	percolator
I	3313	vivi-valve
I	3314	disruptor
I	3315	ominous_skull
I	3339	jug_of_honey_wine
I	3340	cup_of_sweet_tea
I	3341	beastly_shank
I	3342	savory_shank
I	3343	clump_of_blue_pondweed
I	3344	clump_of_red_pondweed
I	3353	barbaric_bijou
I	3354	steelwall_bijou
I	3355	divine_bijou
I	3356	roving_bijou
I	3357	leering_bijou
I	3358	shrouded_bijou
I	3359	despots_fortune_parchment
I	3360	sadists_fortune_parchment
I	3361	villains_fortune_parchment
I	3362	deluders_fortune_parchment
I	3363	traitors_fortune_parchment
I	3364	mystic_goad
I	3365	ornate_goad
I	3366	holy_goad
I	3367	intricate_goad
I	3368	runaeic_goad
I	3369	seraphic_goad
I	3370	tenebrous_goad
I	3371	stellar_goad
I	3372	demoniac_goad
I	3373	divine_goad
I	3374	heavenly_goad
I	3375	celestial_goad
I	3376	snarled_goad
I	3377	ethereal_goad
I	3378	mysterial_goad
I	3379	supernal_goad
I	3381	square_of_odious_leather
I	3382	odious_cryptex
I	3383	odious_strongbox
I	3384	odious_charm
I	3385	odious_backscale
I	3386	odious_engraving
I	3387	odious_letterbox
I	3388	odious_necklace
I	3389	odious_feather
I	3390	canteen_of_odious_holy_water
I	3391	odious_quipu
I	3392	odious_cup
I	3393	odious_die
I	3394	odious_mask
I	3395	odious_grenade
I	3396	odious_talisman
I	3397	odious_bell
I	3398	odious_tree_root
I	3399	odious_mirror
I	3400	odious_skull
I	3401	odious_horn
I	3402	vial_of_odious_blood
I	3403	odious_pen
I	3404	fiendish_tome_chapter_1
I	3405	fiendish_tome_chapter_2
I	3406	fiendish_tome_chapter_3
I	3407	fiendish_tome_chapter_4
I	3408	fiendish_tome_chapter_5
I	3409	fiendish_tome_chapter_6
I	3410	fiendish_tome_chapter_7
I	3411	fiendish_tome_chapter_8
I	3412	fiendish_tome_chapter_9
I	3413	fiendish_tome_chapter_10
I	3414	fiendish_tome_chapter_11
I	3415	fiendish_tome_chapter_12
I	3416	fiendish_tome_chapter_13
I	3417	fiendish_tome_chapter_14
I	3418	fiendish_tome_chapter_15
I	3419	fiendish_tome_chapter_16
I	3420	fiendish_tome_chapter_17
I	3421	fiendish_tome_chapter_18
I	3422	fiendish_tome_chapter_19
I	3423	fiendish_tome_chapter_20
I	3424	fiendish_tome_chapter_21
I	3425	fiendish_tome_chapter_22
I	3426	fiendish_tome_chapter_23
I	3427	fiendish_tome_chapter_24
I	3428	fiendish_tome_chapter_25
I	3429	fiendish_tome_chapter_26
I	3430	fiendish_tome_chapter_27
I	3431	fiendish_tome_chapter_28
I	3432	fiendish_tome_chapter_29
I	3433	fiendish_tome_chapter_30
I	3456	creepers_juju
I	3457	revelatory_juju
I	3458	undying_juju
I	3459	heralds_juju
I	3460	nightmare_log
I	3461	nightmare_bud
I	3462	flask_of_nightmare_water
I	3463	nightmare_shank
I	3464	nightmare_roast
I	3465	nightmare_loin
I	3466	nightmare_chop
I	3467	nightmare_shell
I	3468	vial_of_nightmare_blood
I	3469	nightmare_shard
I	3470	fiendish_tome_ii_chapter_1
I	3471	fiendish_tome_ii_chapter_2
I	3472	fiendish_tome_ii_chapter_3
I	3473	fiendish_tome_ii_chapter_4
I	3474	fiendish_tome_ii_chapter_5
I	3475	fiendish_tome_ii_chapter_6
I	3476	fiendish_tome_ii_chapter_7
I	3477	fiendish_tome_ii_chapter_8
I	3478	fiendish_tome_ii_chapter_9
I	3479	fiendish_tome_ii_chapter_10
I	3480	fiendish_tome_ii_chapter_11
I	3481	fiendish_tome_ii_chapter_12
I	3482	fiendish_tome_ii_chapter_13
I	3483	fiendish_tome_ii_chapter_14
I	3484	fiendish_tome_ii_chapter_15
I	3485	fiendish_tome_ii_chapter_16
I	3486	fiendish_tome_ii_chapter_17
I	3493	forgotten_thought
I	3494	forgotten_hope
I	3495	forgotten_touch
I	3496	forgotten_journey
I	3497	forgotten_step
I	3502	vial_of_umbral_marrow
I	3503	chunk_of_mulcibars_scoria
I	3504	peapuk_wing
I	3541	seasoning_stone
I	3542	fossilized_bone
I	3543	fossilized_fang
I	3550	spool_of_wyrdstrand
I	3552	squamous_hide
I	3917	leafkin_frond
I	3928	velkk_necklace
I	3929	velkk_mask
I	3930	twitherym_wing
I	3932	chapuli_horn
I	3933	craklaw_pincer
I	3935	jar_of_umbril_ooze
I	3938	mantid_foreleg
I	3941	chapuli_wing
I	3960	celadon_yggrete_rock
I	3961	zaffre_yggrete_rock
I	4104	fire_cluster
I	4105	ice_cluster
I	4106	wind_cluster
I	4107	earth_cluster
I	4108	lightning_cluster
I	4109	water_cluster
I	4110	light_cluster
I	4111	dark_cluster
I	4157	flask_of_poison_potion
I	4158	flask_of_venom_potion
I	4171	flask_of_vitriol
I	4172	reraiser
I	4173	hi-reraiser
I	4174	vile_elixir
I	4175	vile_elixir_+1
I	4196	rotten_quiver
I	4197	rusty_bolt_case
I	4248	copy_of_ginuvas_battle_theory
I	4249	copy_of_schultz_stratagems
I	4272	slice_of_dragon_meat
I	4290	elshimo_frog
I	4357	crawler_egg
I	4358	slice_of_hare_meat
I	4359	slice_of_dhalmel_meat
I	4360	bastore_sardine
I	4362	lizard_egg
I	4365	rolanberry
I	4366	la_theine_cabbage
I	4368	two-leaf_mandragora_bud
I	4369	four-leaf_mandragora_bud
I	4370	pot_of_honey
I	4372	slice_of_giant_sheep_meat
I	4373	woozyshroom
I	4374	sleepshroom
I	4375	danceshroom
I	4377	slice_of_coeurl_meat
I	4378	jug_of_selbina_milk
I	4382	frost_turnip
I	4386	king_truffle
I	4387	wild_onion
I	4400	slice_of_land_crab_meat
I	4412	thundermelon
I	4432	kazham_pineapple
I	4435	slice_of_cockatrice_meat
I	4443	cobalt_jellyfish
I	4444	rarab_tail
I	4448	puffball
I	4449	reishi_mushroom
I	4468	bunch_of_pamamas
I	4484	shall_shell
I	4486	dragon_heart
I	4495	chunk_of_goblin_chocolate
I	4508	serving_of_royal_jelly
I	4509	flask_of_distilled_water
I	4514	quus
I	4518	strip_of_sheep_jerky
I	4526	silkworm_egg
I	4527	jug_of_marys_milk
I	4529	rolanberry_881_c.e.
I	4530	rolanberry_874_c.e.
I	4531	rolanberry_864_c.e.
I	4541	bottle_of_goblin_drink
I	4562	odontotyrannus
I	4570	bird_egg
I	4579	elshimo_newt
I	4596	bunch_of_wild_pamamas
I	4597	wild_melon
I	4598	wild_pineapple
I	4599	blackened_toad
I	4600	lucky_egg
I	4602	warm_egg
I	4613	scroll_of_cure_v
I	4618	scroll_of_curaga_iv
I	4621	scroll_of_raise_ii
I	4638	scroll_of_banish_iii
I	4659	scroll_of_shell_iv
I	4666	scroll_of_paralyze
I	4667	scroll_of_silence
I	4680	scroll_of_barsleep
I	4681	scroll_of_barpoison
I	4695	scroll_of_barpoisonra
I	4701	scroll_of_cura
I	4702	scroll_of_sacrifice
I	4703	scroll_of_esuna
I	4704	scroll_of_auspice
I	4716	scroll_of_regen
I	4718	scroll_of_regen_ii
I	4719	scroll_of_regen_iii
I	4720	scroll_of_flash
I	4722	scroll_of_enfire_ii
I	4723	scroll_of_enblizzard_ii
I	4724	scroll_of_enaero_ii
I	4725	scroll_of_enstone_ii
I	4726	scroll_of_enthunder_ii
I	4727	scroll_of_enwater_ii
I	4733	scroll_of_protectra
I	4741	scroll_of_shellra_iv
I	4743	scroll_of_reraise
I	4744	scroll_of_invisible
I	4745	scroll_of_sneak
I	4746	scroll_of_deodorize
I	4748	scroll_of_raise_iii
I	4749	scroll_of_reraise_ii
I	4750	scroll_of_reraise_iii
I	4754	scroll_of_fire_iii
I	4755	scroll_of_fire_iv
I	4759	scroll_of_blizzard_iii
I	4760	scroll_of_blizzard_iv
I	4764	scroll_of_aero_iii
I	4765	scroll_of_aero_iv
I	4769	scroll_of_stone_iii
I	4770	scroll_of_stone_iv
I	4774	scroll_of_thunder_iii
I	4779	scroll_of_water_iii
I	4780	scroll_of_water_iv
I	4783	scroll_of_firaga_ii
I	4784	scroll_of_firaga_iii
I	4788	scroll_of_blizzaga_ii
I	4789	scroll_of_blizzaga_iii
I	4793	scroll_of_aeroga_ii
I	4794	scroll_of_aeroga_iii
I	4798	scroll_of_stonega_ii
I	4799	scroll_of_stonega_iii
I	4803	scroll_of_thundaga_ii
I	4808	scroll_of_waterga_ii
I	4809	scroll_of_waterga_iii
I	4812	scroll_of_flare
I	4814	scroll_of_freeze
I	4816	scroll_of_tornado
I	4818	scroll_of_quake
I	4822	scroll_of_flood
I	4824	scroll_of_gravity
I	4858	scroll_of_ice_spikes
I	4860	scroll_of_stun
I	4862	scroll_of_blind
I	4866	scroll_of_bind
I	4871	scroll_of_escape
I	4872	scroll_of_tractor
I	4875	scroll_of_absorb-dex
I	4876	scroll_of_absorb-vit
I	4877	scroll_of_absorb-agi
I	4878	scroll_of_absorb-int
I	4886	scroll_of_absorb-acc
I	4897	ice_spirit_pact
I	4898	air_spirit_pact
I	4901	water_spirit_pact
I	4902	light_spirit_pact
I	4903	dark_spirit_pact
I	4929	scroll_of_katon_ni
I	4932	scroll_of_hyoton_ni
I	4935	scroll_of_huton_ni
I	4938	scroll_of_doton_ni
I	4941	scroll_of_raiton_ni
I	4944	scroll_of_suiton_ni
I	4953	scroll_of_hojo_ni
I	4956	scroll_of_kurayami_ni
I	4962	scroll_of_tonko_ni
I	4980	scroll_of_foe_requiem_v
I	4981	scroll_of_foe_requiem_vi
I	4984	scroll_of_horde_lullaby
I	4990	scroll_of_armys_paeon_v
I	4994	scroll_of_mages_ballad
I	5000	scroll_of_knights_minne_iv
I	5005	scroll_of_valor_minuet_iv
I	5008	scroll_of_blade_madrigal
I	5010	scroll_of_archers_prelude
I	5012	scroll_of_dragonfoe_mambo
I	5016	scroll_of_shining_fantasia
I	5020	scroll_of_gold_capriccio
I	5022	scroll_of_warding_round
I	5028	scroll_of_victory_march
I	5030	scroll_of_carnage_elegy
I	5070	scroll_of_magic_finale
I	5071	scroll_of_foe_lullaby
I	5072	scroll_of_goddesss_hymnus
I	5073	scroll_of_chocobo_mazurka
I	5074	scroll_of_maidens_virelai
I	5152	slice_of_buffalo_meat
I	5154	tavnazian_sheep_liver
I	5187	elshimo_coconut
I	5208	slice_of_tavnazian_ram_meat
I	5209	slice_of_diatryma_meat
I	5210	bowl_of_adamantoise_soup
I	5264	bottle_of_yellow_liquid
I	5365	incus_cell
I	5366	castellanus_cell
I	5367	cumulus_cell
I	5368	radiatus_cell
I	5369	stratus_cell
I	5370	cirrocumulus_cell
I	5371	undulatus_cell
I	5372	virga_cell
I	5373	duplicatus_cell
I	5374	opacus_cell
I	5375	praecipitatio_cell
I	5376	pannus_cell
I	5377	fractus_cell
I	5378	congestus_cell
I	5379	nimbus_cell
I	5380	velum_cell
I	5381	pileus_cell
I	5382	mediocris_cell
I	5383	humilus_cell
I	5384	spissatus_cell
I	5415	page_from_balrahns_reflections
I	5562	pot_of_white_honey
I	5563	chunk_of_orobon_meat
I	5564	chunk_of_hydra_meat
I	5565	slice_of_cerberus_meat
I	5568	apkallu_egg
I	5569	puk_egg
I	5571	slice_of_karakul_meat
I	5581	slice_of_ziz_meat
I	5595	bowl_of_nashmau_stew
I	5667	slice_of_lynx_meat
I	5668	smilodon_liver
I	5680	agaricus_mushroom
I	5682	purple_polypore
I	5688	head_of_grauberg_lettuce
I	5703	jug_of_uleguerand_milk
I	5735	cotton_coin_purse
I	5736	linen_coin_purse
I	5755	slab_of_ruszor_meat
I	5895	odorless_fungus
I	5896	clump_of_absorbent_moss
I	5897	redolent_root
I	5898	shadescale_skull
I	5899	shadescale_femur
I	5900	shadescale_talon
I	5901	shadescale_heart
I	5902	vial_of_cagebeast_blood
I	5903	vial_of_sea_monk_venom
I	5904	perforated_wing
I	5905	undying_moiety
I	6011	celadon_yggrete_shard_i
I	6012	celadon_yggrete_shard_ii
I	6013	celadon_yggrete_shard_iii
I	6014	celadon_yggrete_shard_iv
I	6015	celadon_yggrete_shard_v
I	6016	zaffre_yggrete_shard_i
I	6017	zaffre_yggrete_shard_ii
I	6018	zaffre_yggrete_shard_iii
I	6019	zaffre_yggrete_shard_iv
I	6020	zaffre_yggrete_shard_v
I	6416	hunk_of_behemoth_meat
I	6603	bottle_of_rolanberry_854
I	8801	vial_of_moblin_oil
I	8996	slashed_vine
I	9082	clump_of_bee_pollen
I	9083	mandragora_dewdrop
I	10754	moepapa_ring
I	10755	moepapa_annulet
I	10756	tjukurrpa_ring
I	10757	tjukurrpa_annulet
I	10758	aifes_ring
I	10759	aifes_annulet
I	10760	portus_ring
I	10761	portus_annulet
I	10817	moepapa_stone
I	10818	tjukurrpa_belt
I	10932	oneiros_torque
I	10933	mujin_necklace
I	10940	moepapa_pendant
I	10941	tjukurrpa_medal
I	10942	aifes_medal
I	10943	moepapa_medal
I	10944	portus_collar
I	10972	oneiros_cappa
I	10973	oneiros_cape
I	10974	mujin_mantle
I	10975	archon_cape
I	10983	aifes_mantle
I	10984	tjukurrpa_mantle
I	11030	oneiros_earring
I	11031	oneiros_pearl
I	11032	mujin_stud
I	11281	hachiryu_haramaki
I	11285	morganas_cotehardie
I	11286	avalon_breastplate
I	11287	antares_harness
I	11288	zahaks_mail
I	11289	ixion_cloak
I	11338	aegas_doublet
I	11339	channeling_robe
I	11342	restorer_cloak
I	11343	thrakon_breastplate
I	11359	velox_harness
I	11360	taraniss_harness
I	11361	pluviale
I	11366	avocat_pigaches
I	11367	nobushi_kyahan
I	11368	hakke_habaki
I	11369	numerist_pumps
I	11390	llwyds_clogs
I	11391	emissary_boots
I	11404	promptitude_solea
I	11405	kyoshu_kyahan
I	11406	stimulus_sabots
I	11408	moranas_pigaches
I	11409	aoides_pumps
I	11410	setantas_ledelsens
I	11411	shrewd_pumps
I	11416	clout_boots
I	11417	theurgia_clogs
I	11418	poise_shoes
I	11419	lithe_boots
I	11420	ruffian_leggings
I	11421	missile_boots
I	11430	tandava_crackows
I	11431	ballerines
I	11432	aces_leggings
I	11433	dornen_schuhs
I	11434	sapientia_sabots
I	11444	frisky_sabots
I	11445	etamin_gambieras
I	11446	areions_gamashes
I	11456	ryuga_sune-ate
I	11461	aifes_pumps
I	11473	mirror_tiara
I	11474	louhis_mask
I	11493	precision_bandana
I	11494	circes_hat
I	11496	fenrirs_crown
I	11497	spurrer_beret
I	11502	acubens_helm
I	11506	varangian_helm
I	11507	heros_galea
I	11508	tokon_hachimaki
I	11509	issen_hachimaki
I	11510	kensho_hachimaki
I	11512	ryoshi_hachimaki
I	11513	senshin_hachimaki
I	11514	rekka_hachimaki
I	11515	shitotsu_hachimaki
I	11516	kanja_hachimaki
I	11517	kengo_hachimaki
I	11518	rokugo_hachimaki
I	11519	hakke_hachimaki
I	11520	shunten_hachimaki
I	11521	saika_hachimaki
I	11522	lightsome_cap
I	11524	noesis_helm
I	11525	maestria_mask
I	11526	bersail_cap
I	11527	hecates_crown
I	11528	besieger_mantle
I	11529	frugal_cape
I	11531	fidelity_mantle
I	11533	lyricists_gonnelle
I	11534	echo_cape
I	11536	wayang_kulit_mantle
I	11544	veela_cape
I	11548	tactical_mantle
I	11549	terebellum_mantle
I	11550	belenos_mantle
I	11551	metallon_mantle
I	11552	libeccio_mantle
I	11553	cavaros_mantle
I	11554	orison_cape
I	11555	ferine_mantle
I	11556	sunbeam_cape
I	11557	fortis_mantle
I	11558	nifty_mantle
I	11559	ultion_mantle
I	11561	salvus_mantle
I	11562	sharpeye_mantle
I	11563	mesmeric_cape
I	11564	tiresias_cape
I	11572	vita_cape
I	11573	blur_mantle
I	11574	potentia_cape
I	11585	beguiling_collar
I	11586	backlash_torque
I	11587	nyx_gorget
I	11591	ravagers_gorget
I	11592	tantra_necklace
I	11593	goetia_chain
I	11594	estoqueurs_collar
I	11595	creed_collar
I	11596	sylvan_scarf
I	11597	unkai_nodowa
I	11598	iga_erimaki
I	11599	lancers_torque
I	11600	mavi_scarf
I	11601	navarchs_choker
I	11602	cirque_necklace
I	11603	charis_necklace
I	11604	corvus_torque
I	11605	ziel_charm
I	11606	arctiers_torque
I	11607	artemiss_medal
I	11608	barcarolle_medal
I	11615	orison_locket
I	11616	bale_choker
I	11617	ferine_necklace
I	11618	aoidos_matinee
I	11619	callers_pendant
I	11620	savants_chain
I	11621	chrysopoeia_torque
I	11623	noetic_torque
I	11625	twilight_torque
I	11626	torero_torque
I	11627	magoraga_bead_necklace
I	11628	strigoi_ring
I	11629	zilant_ring
I	11630	corneus_ring
I	11631	blobnag_ring
I	11632	karka_ring
I	11633	galdr_ring
I	11634	veela_ring
I	11635	alert_ring
I	11637	meridian_ring
I	11638	adler_ring
I	11640	bifrost_ring
I	11641	metanoia_ring
I	11642	hoard_ring
I	11643	odium_ring
I	11647	airy_ring
I	11648	spiral_ring
I	11649	solemn_ring
I	11650	heed_ring
I	11651	eponas_ring
I	11652	miseria_ring
I	11653	keen_ring
I	11670	oneiros_annulet
I	11671	oneiros_ring
I	11672	mujin_band
I	11673	demonry_ring
I	11674	archon_ring
I	11694	bloodgem_earring
I	11695	volley_earring
I	11696	kemas_earring
I	11698	hecates_earring
I	11699	clearview_earring
I	11700	gifted_earring
I	11701	skald_breloque
I	11702	centaurus_earring
I	11703	ravagers_earring
I	11704	tantra_earring
I	11705	orison_earring
I	11706	goetia_earring
I	11707	estoqueurs_earring
I	11708	raiders_earring
I	11709	creed_earring
I	11710	bale_earring
I	11711	ferine_earring
I	11712	aoidos_earring
I	11713	sylvan_earring
I	11714	unkai_mimikazari
I	11715	iga_mimikazari
I	11716	lancers_earring
I	11717	callers_earring
I	11718	mavi_earring
I	11719	navarchs_earring
I	11720	cirque_earring
I	11721	charis_earring
I	11722	savants_earring
I	11728	bullwhip_belt
I	11729	goading_belt
I	11730	nierenschutz
I	11731	anguinus_belt
I	11732	nuskus_sash
I	11733	aquiline_belt
I	11734	shaolin_belt
I	11735	impulse_belt
I	11736	raiders_belt
I	11737	bale_belt
I	11738	aoidos_belt
I	11739	callers_sash
I	11740	thiazis_belt
I	11741	sentry_belt
I	11742	cognition_belt
I	11743	searing_sash
I	11744	cognizant_belt
I	11745	aristo_belt
I	11750	creed_baudrier
I	11751	cirque_sash
I	11752	diaboloss_rope
I	11753	emphatikos_rope
I	11754	crudelis_belt
I	11755	flame_belt
I	11756	snow_belt
I	11757	breeze_belt
I	11758	soil_belt
I	11759	thunder_belt
I	11760	aqua_belt
I	11761	light_belt
I	11762	shadow_belt
I	11772	oneiros_sash
I	11773	oneiros_belt
I	11774	oneiros_cest
I	11775	oneiros_rope
I	11776	mujin_obi
I	11777	demonry_sash
I	11784	aias_bonnet
I	11785	veloce_zuchetto
I	11786	laurel_wreath
I	11787	hikmet_hat
I	11799	zelus_tiara
I	11800	cenobites_coiffe
I	11801	deceit_mask
I	11816	oneiros_helm
I	11817	oneiros_barbut
I	11818	oneiros_headgear
I	11819	oneiros_coif
I	11820	khthonios_mask
I	11821	khthonios_helm
I	11843	tristans_breastplate
I	11884	eradico_mitts
I	11885	schellenband
I	11886	ample_gloves
I	11896	aces_mufflers
I	11897	schutzen_mittens
I	11898	wave_gages
I	11899	weald_gages
I	11900	savanna_gages
I	11901	tropic_gages
I	11902	strand_gages
I	11903	tide_gages
I	11904	thicket_gages
I	11905	brook_gages
I	11906	wild_gages
I	11907	torrid_gages
I	11908	brute_gauntlets
I	11909	trigger_gloves
I	11910	derobade_mittens
I	11918	khthonios_gloves
I	11919	avesta_bangles
I	11923	tjukurrpa_gauntlets
I	11924	alucinor_mitts
I	11934	cybele_pants
I	11935	ambushers_hose
I	11936	bustle_dirs
I	11937	sagacity_lappas
I	11947	nisse_slacks
I	11948	stanch_cuisses
I	11949	haven_hose
I	12290	maple_shield
I	12292	mahogany_shield
I	12296	genbus_shield
I	12298	parana_shield
I	12318	argos_shield
I	12320	seigneur_shield
I	12342	lantern_shield
I	12344	master_shield
I	12345	bloodbead_ecu
I	12348	serket_shield
I	12356	viking_shield
I	12359	hickory_shield
I	12361	sipar
I	12370	picaroons_shield
I	12371	clipeus
I	12374	tortoise_shield
I	12378	hard_shield
I	12381	charging_shield
I	12382	astral_aspis
I	12415	shell_shield
I	12416	sallet
I	12417	mythril_sallet
I	12424	iron_mask
I	12425	silver_mask
I	12432	faceguard
I	12433	brass_mask
I	12434	genbus_kabuto
I	12440	leather_bandana
I	12441	lizard_helm
I	12442	studded_bandana
I	12443	cuir_bandana
I	12444	raptor_helm
I	12448	bronze_cap
I	12449	brass_cap
I	12450	padded_cap
I	12456	hachimaki
I	12457	cotton_hachimaki
I	12458	soil_hachimaki
I	12472	circlet
I	12473	poets_circlet
I	12474	wool_hat
I	12475	velvet_hat
I	12480	lizard_helm_+1
I	12485	fungus_hat
I	12562	kirins_osode
I	12567	steam_scale_mail
I	12611	white_cloak
I	12672	gauntlets
I	12673	mythril_gauntlets
I	12680	chain_mittens
I	12681	silver_mittens
I	12688	scale_finger_gauntlets
I	12689	brass_finger_gauntlets
I	12690	seiryus_kote
I	12696	leather_gloves
I	12697	lizard_gloves
I	12698	studded_gloves
I	12699	cuir_gloves
I	12700	raptor_gloves
I	12704	bronze_mittens
I	12705	brass_mittens
I	12706	iron_mittens
I	12712	tekko
I	12713	cotton_tekko
I	12714	soil_tekko
I	12728	cuffs
I	12729	linen_cuffs
I	12730	wool_cuffs
I	12731	velvet_cuffs
I	12736	mitts
I	12737	white_mitts
I	12739	black_mitts
I	12741	ludic_mitts
I	12748	thiefs_kote
I	12796	asbestos_mitts
I	12798	zealots_mitts
I	12800	cuisses
I	12801	mythril_cuisses
I	12808	chain_hose
I	12809	silver_hose
I	12816	scale_cuisses
I	12817	brass_cuisses
I	12818	byakkos_haidate
I	12824	leather_trousers
I	12825	lizard_trousers
I	12826	studded_trousers
I	12827	cuir_trousers
I	12828	raptor_trousers
I	12832	bronze_subligar
I	12833	brass_subligar
I	12836	iron_subligar
I	12840	sitabaki
I	12841	cotton_sitabaki
I	12842	soil_sitabaki
I	12856	slops
I	12857	linen_slops
I	12858	wool_slops
I	12859	velvet_slops
I	12864	slacks
I	12865	black_slacks
I	12867	white_slacks
I	12920	matre_bragezenn
I	12921	aces_hose
I	12922	martial_slacks
I	12924	magic_cuisses
I	12928	plate_leggings
I	12929	mythril_leggings
I	12936	greaves
I	12937	silver_greaves
I	12944	scale_greaves
I	12945	brass_greaves
I	12946	suzakus_sune-ate
I	12952	leather_highboots
I	12953	lizard_ledelsens
I	12954	studded_boots
I	12955	cuir_highboots
I	12956	raptor_ledelsens
I	12960	bronze_leggings
I	12961	brass_leggings
I	12962	leggings
I	12968	kyahan
I	12969	cotton_kyahan
I	12970	soil_kyahan
I	12984	ash_clogs
I	12985	holly_clogs
I	12986	chestnut_sabots
I	12987	ebony_sabots
I	12992	solea
I	12993	sandals
I	12995	moccasins
I	12997	danzo_sune-ate
I	12999	susurrus_sabatons
I	13000	praeda_sabatons
I	13001	augurs_gaiters
I	13013	stumbling_sandals
I	13057	buburimu_gorget
I	13058	bloodbead_amulet
I	13073	holy_phial
I	13086	cerulean_pendant
I	13095	sand_charm
I	13096	dog_collar
I	13112	rabbit_charm
I	13114	moon_amulet
I	13115	elemental_charm
I	13116	silver_name_tag
I	13118	shield_pendant
I	13120	clay_amulet
I	13122	miners_pendant
I	13137	spider_torque
I	13147	uggalepih_necklace
I	13172	pachamacs_collar
I	13178	auditory_torque
I	13228	shamans_belt
I	13229	oracles_belt
I	13301	vivian_ring
I	13302	bloodbead_ring
I	13359	bloodbead_earring
I	13360	twinstone_earring
I	13364	valor_earring
I	13366	dodge_earring
I	13367	bull_earring
I	13368	avengers_earring
I	13401	arete_del_sol
I	13402	cassie_earring
I	13440	ascetics_ring
I	13475	hermits_ring
I	13506	bomb_ring
I	13508	maldust_ring
I	13509	malfrost_ring
I	13510	malflame_ring
I	13511	malflash_ring
I	13512	malgust_ring
I	13552	serket_ring
I	13567	bomb_queen_ring
I	13573	searing_cape
I	13574	black_ribbon
I	13576	night_cape
I	13598	bat_cape
I	13607	mist_silk_cape
I	13613	travelers_mantle
I	13616	dodge_cape
I	13617	lightning_mantle
I	13622	amity_cape
I	13658	shadow_mantle
I	13692	skulkers_cape
I	13731	faerie_tunic
I	13791	timarli_jawshan
I	13794	heavy_cuirass
I	13803	shamans_cloak
I	13804	minstrels_coat
I	13805	assault_jerkin
I	13838	dodge_headband
I	13842	tavnazian_mask
I	13875	monsoon_jinpachi
I	13912	shadow_mask
I	13913	mushroom_helm
I	13914	aegishjalmr
I	13915	optical_hat
I	13978	aiming_bracelets
I	14005	monsoon_tekko
I	14018	gigas_bracelets
I	14019	ogygoss_bracelets
I	14020	enkeladoss_bracelets
I	14021	pallass_bracelets
I	14022	alkyoneuss_bracelets
I	14041	susurrus_gauntlets
I	14060	timarli_dastanas
I	14062	carbuncle_mitts
I	14063	protecting_bangles
I	14064	sand_gloves
I	14075	andvaranauts
I	14085	serpentes_sabots
I	14122	monsoon_kyahan
I	14128	kung_fu_shoes
I	14162	agronas_leggings
I	14168	dune_boots
I	14241	portent_pants
I	14286	frog_trousers
I	14287	luna_subligar
I	14334	shinimusha_haidate
I	14335	nokizaru_hakama
I	14337	lokis_kaftan
I	14365	augurs_jaseran
I	14443	vampire_cloak
I	14464	trailers_tunica
I	14465	nanban_kariginu
I	14466	fomor_tunic
I	14467	archers_jupon
I	14468	yinyang_robe
I	14469	reverend_mail
I	14547	enyos_breastplate
I	14549	deimoss_cuirass
I	14551	njords_jerkin
I	14553	freyas_jerkin
I	14555	hoshikazu_gi
I	14557	hikazu_hara-ate
I	14559	anus_doublet
I	14561	enlils_gambison
I	14563	nemains_robe
I	14565	machas_coat
I	14646	shadow_ring
I	14658	atlauas_ring
I	14659	hercules_ring
I	14667	carect_ring
I	14668	zoredonite_ring
I	14669	jaeger_ring
I	14724	moldavite_earring
I	14758	knightly_earring
I	14759	curaga_earring
I	14763	boroka_earring
I	14783	vampire_earring
I	14803	optical_earring
I	14804	harvest_earring
I	14805	heims_earring
I	14806	intruder_earring
I	14807	hospitaler_earring
I	14866	concealing_cuffs
I	14867	magical_mitts
I	14869	noritsune_kote
I	14873	bandomusha_kote
I	14874	horomusha_kote
I	14884	mycophile_cuffs
I	14885	sennight_bangles
I	14886	heavy_gauntlets
I	14887	ocelot_gloves
I	14888	augurs_gloves
I	14889	barbarian_mittens
I	14945	fencing_bracers
I	14946	nightmare_gloves
I	14947	hanzo_tekko
I	14948	genie_gages
I	14958	beast_bazubands
I	14959	mercenarys_dastanas
I	14960	evokers_gages
I	14964	deimoss_gauntlets
I	14966	njords_gloves
I	14968	freyas_gloves
I	14972	hikazu_gote
I	14974	anus_gages
I	14976	enlils_kolluks
I	14980	machas_cuffs
I	15013	vicious_mufflers
I	15014	patricians_cuffs
I	15017	toad_mittens
I	15018	ritterhentzes
I	15019	serpentes_cuffs
I	15020	heafoc_mitts
I	15033	danzo_tekko
I	15052	guerilla_gloves
I	15056	rovers_gloves
I	15057	brictas_cuffs
I	15060	symbios_gloves
I	15066	relic_shield
I	15073	melee_crown
I	15074	clerics_cap
I	15075	sorcerers_petasos
I	15076	duelists_chapeau
I	15079	abyss_burgeonet
I	15081	bards_roundlet
I	15083	saotome_kabuto
I	15085	wyrm_armet
I	15086	summoners_horn
I	15087	warriors_lorica
I	15092	assassins_vest
I	15093	valor_surcoat
I	15095	monster_jackcoat
I	15097	scouts_jerkin
I	15102	warriors_mufflers
I	15104	clerics_mitts
I	15105	sorcerers_gloves
I	15106	duelists_gloves
I	15107	assassins_armlets
I	15108	valor_gauntlets
I	15109	abyss_gauntlets
I	15110	monster_gloves
I	15114	koga_tekko
I	15116	summoners_bracers
I	15118	melee_hose
I	15126	bards_cannions
I	15127	scouts_braccae
I	15128	saotome_haidate
I	15144	koga_kyahan
I	15145	wyrm_greaves
I	15173	kosshin
I	15174	frenzy_sallet
I	15175	revilers_helm
I	15182	zoolater_hat
I	15183	dobson_bandana
I	15184	voyager_sallet
I	15197	vampire_mask
I	15218	entrancing_ribbon
I	15219	sinister_mask
I	15220	rain_hat
I	15221	patrocluss_helm
I	15222	spelunkers_hat
I	15223	aces_helm
I	15224	empress_hairpin
I	15291	hojutsu_belt
I	15296	tathlum_belt
I	15300	nebimonite_belt
I	15323	cure_clogs
I	15324	caitiffs_socks
I	15326	gargoyle_boots
I	15338	vampire_boots
I	15347	volans_greaves
I	15348	mountain_gaiters
I	15349	rutter_sabatons
I	15350	rostrum_pumps
I	15351	bounding_boots
I	15367	falconers_hose
I	15368	war_hose
I	15369	aikido_koshita
I	15370	sable_cuisses
I	15371	darksteel_codpiece
I	15372	magic_slacks
I	15373	bravos_subligar
I	15374	druids_slops
I	15375	aries_subligar
I	15376	taurus_subligar
I	15377	gemini_subligar
I	15378	cancer_subligar
I	15379	leo_subligar
I	15380	virgo_subligar
I	15381	libra_subligar
I	15382	scorpius_subligar
I	15383	sagittarius_subligar
I	15384	capricornus_subligar
I	15385	aquarius_subligar
I	15386	pisces_subligar
I	15388	ophiuchus_subligar
I	15422	black_hose
I	15425	galliard_trousers
I	15426	torrent_subligar
I	15427	teutates_subligar
I	15429	wicca_subligar
I	15430	augurs_brais
I	15457	swift_belt
I	15465	toreadors_cape
I	15466	birdman_cape
I	15467	lucent_cape
I	15468	resentment_cape
I	15469	bellicose_mantle
I	15474	harmony_cape
I	15503	van_pendant
I	15504	ajase_bead_necklace
I	15505	dhalmel_whistle
I	15506	parade_gorget
I	15507	purgatory_collar
I	15508	justice_torque
I	15509	hope_torque
I	15510	prudence_torque
I	15511	fortitude_torque
I	15512	faith_torque
I	15513	temperance_torque
I	15514	love_torque
I	15515	peacock_amulet
I	15529	aces_locket
I	15530	berserkers_torque
I	15531	qiqirn_collar
I	15532	shark_necklace
I	15546	fasting_ring
I	15547	vilmas_ring
I	15551	shikaree_ring
I	15613	jet_seraweels
I	15614	exorcist_hose
I	15624	mercenarys_subligar
I	15626	enyos_cuisses
I	15628	deimoss_cuisses
I	15632	freyas_trousers
I	15634	hoshikazu_hakama
I	15636	hikazu_hakama
I	15638	anus_brais
I	15640	enlils_brayettes
I	15642	nemains_slops
I	15644	machas_slops
I	15700	skanda_boots
I	15701	arborist_nails
I	15702	spagyric_nails
I	15709	mercenarys_boots
I	15710	volunteers_nails
I	15714	deimoss_leggings
I	15716	njords_ledelsens
I	15718	freyas_ledelsens
I	15720	hoshikazu_kyahan
I	15722	hikazu_sune-ate
I	15724	anus_gaiters
I	15726	enlils_crackows
I	15730	machas_pigaches
I	15736	trotter_boots
I	15759	mahant_sandals
I	15760	marabout_sandals
I	15791	volunteers_ring
I	15792	mercenarys_ring
I	15817	ecphoria_ring
I	15818	molioness_ring
I	15827	insect_ring
I	15828	blood_ring
I	15829	skirmishers_ring
I	15830	patriots_ring
I	15850	lavas_ring
I	15851	kushas_ring
I	15852	nasatyas_ring
I	15853	dasras_ring
I	15854	sortie_ring
I	15859	succor_ring
I	15895	trance_belt
I	15896	immortals_sash
I	15898	volunteers_belt
I	15899	velocious_belt
I	15909	cascade_belt
I	15910	primal_belt
I	15915	sothic_rope
I	15916	corsairs_belt
I	15923	grenadier_belt
I	15924	demagogues_sash
I	15940	gosha_sarashi
I	15941	headlong_belt
I	15942	summoning_belt
I	15943	virtuoso_belt
I	15944	selemnus_belt
I	15945	volant_belt
I	15946	tempest_belt
I	15948	bobcat_belt
I	15953	marching_belt
I	15954	fierce_belt
I	15955	fatality_belt
I	15959	twilight_belt
I	15960	siegel_sash
I	15978	rapture_earring
I	15979	fowling_earring
I	15984	volunteers_earring
I	15999	guignol_earring
I	16000	dragoons_earring
I	16014	stormer_earring
I	16015	esse_earring
I	16016	chary_earring
I	16017	ardent_earring
I	16018	ataraxy_earring
I	16019	forte_earring
I	16020	survivor_earring
I	16021	brawn_earring
I	16022	fidelity_earring
I	16023	mystique_earring
I	16024	impetus_earring
I	16025	rathe_earring
I	16026	elan_earring
I	16027	seeker_earring
I	16028	psyche_earring
I	16030	soarer_earring
I	16031	affinity_earring
I	16032	muffle_earring
I	16033	sylph_earring
I	16034	sarabande_earring
I	16035	altdorfs_earring
I	16036	wilhelms_earring
I	16037	helenuss_earring
I	16038	cassandras_earring
I	16054	hirudinea_earring
I	16055	choreia_earring
I	16056	pagondas_earring
I	16059	graiai_earring
I	16072	brigands_mask
I	16082	volunteers_khud
I	16083	mercenarys_turban
I	16085	enyos_mask
I	16089	njords_mask
I	16091	freyas_mask
I	16093	hoshikazu_hachimaki
I	16095	hikazu_kabuto
I	16099	enlils_tiara
I	16101	nemains_crown
I	16103	machas_crown
I	16150	saurian_helm
I	16151	leonine_mask
I	16152	hissho_hachimaki
I	16153	reikyo_hairpin
I	16154	karura_hachigane
I	16166	januwiyah_-1
I	16167	tariqah_-1
I	16173	pallass_shield
I	16174	riot_shield
I	16175	muse_tariqah
I	16178	avalon_shield
I	16180	harpy_shield
I	16181	terror_shield
I	16185	pelte
I	16186	spellcasters_ecu
I	16187	adoubeurs_pavise
I	16188	rusty_shield
I	16190	bloom_buckler
I	16203	goetia_mantle
I	16204	estoqueurs_cape
I	16205	sylvan_chlamys
I	16206	unkai_sugemino
I	16207	iga_dochugappa
I	16208	lancers_pelerine
I	16209	navarchs_mantle
I	16210	ebullient_cape
I	16222	mercenarys_mantle
I	16237	thunderers_mantle
I	16238	poison_tasters_cape
I	16239	solitaire_cape
I	16240	eratos_cape
I	16242	ixion_cape
I	16246	viator_cape
I	16247	caloyer_cape
I	16259	twilight_cape
I	16260	atheling_mantle
I	16272	naraenten_bead_necklace
I	16274	almah_torque
I	16275	ancient_torque
I	16277	bandolero_scarf
I	16278	pipers_torque
I	16296	armigers_lace
I	16297	shepherds_chain
I	16298	knack_pendant
I	16299	lleus_charm
I	16300	wit_pendant
I	16302	bloodbead_gorget
I	16303	larans_pendant
I	16306	halting_stole
I	16307	repelling_collar
I	16308	feud_pendant
I	16309	invidia_torque
I	16319	sangoma_lappas
I	16320	kensei_sitabaki
I	16338	ruby_seraweels
I	16339	paddock_trousers
I	16340	armadillo_cuisses
I	16344	oily_trousers
I	16354	malagigis_trousers
I	16355	bediveres_hose
I	16374	layqa_seraweels
I	16375	surge_subligar
I	16376	bahram_cuisses
I	16379	inmicus_cuisses
I	16381	tumbler_trunks
I	16426	avengers
I	16428	afflictors
I	16434	sonic_knuckles
I	16443	fruit_punches
I	16447	rusty_dagger
I	16480	thiefs_knife
I	16486	beestinger
I	16488	nguul
I	16509	aspir_knife
I	16511	burnite_shell_stone
I	16522	flame_degen
I	16540	tyrfing
I	16555	ridill
I	16575	curtana
I	16580	bloodsword
I	16604	save_the_queen
I	16605	enhancing_sword
I	16631	kaiser_sword
I	16654	glyph_axe
I	16656	orcish_axe
I	16657	tabar
I	16675	storm_axe
I	16676	viking_axe
I	16679	wrath_tabar
I	16681	gerwitzs_axe
I	16686	arcanabane
I	16701	strike_baghnakhs
I	16711	demons_axe
I	16714	neckchopper
I	16721	huge_moth_axe
I	16723	executioner
I	16727	eisentaenzer
I	16728	schwarz_axt
I	16729	berserkers_axe
I	16734	pendragon_axe
I	16753	ceremonial_dagger
I	16757	corsairs_knife
I	16765	lust_dagger
I	16767	triple_dagger
I	16773	cruel_scythe
I	16783	plantreaper
I	16784	frostreaper
I	16785	harvester
I	16786	barbarians_scythe
I	16787	demonslicer
I	16792	goshishos_scythe
I	16822	crimson_blade
I	16830	gluttony_sword
I	16831	greed_scimitar
I	16838	tonbo-giri
I	16843	draconis_lance
I	16854	vougiers_contus
I	16855	colossal_lance
I	16857	wind_spear
I	16863	cruel_spear
I	16867	orc_piercer
I	16868	heavy_halberd
I	16870	envy_spear
I	16882	calamar
I	16883	monsoon_spear
I	16884	narval
I	16885	gae_bolg
I	16899	hototogisu
I	16904	fudo
I	16911	amanojaku
I	16912	kitsutsuki
I	16913	shinogi
I	16924	hocho
I	16937	icicle_sword
I	16938	glorious_sword
I	16940	gerwitzs_sword
I	16942	balmung
I	16943	ascalon
I	16944	lockheart
I	16945	arondight
I	16956	skofnung
I	16961	murasame
I	16968	kamewari
I	16969	onikiri
I	16980	sukesada
I	16990	daihannya
I	16995	piece_of_rotten_meat
I	17001	giant_shell_bug
I	17017	pet_food_beta_biscuit
I	17045	maul
I	17047	magnus_hammer
I	17066	molva_maul
I	17069	moepapa_mace
I	17070	living_rod
I	17072	liliths_rod
I	17073	mistilteinn
I	17077	beneficus
I	17078	siriti
I	17079	winged_wand
I	17088	ash_staff
I	17105	soulscourge
I	17110	celeritas_pole
I	17113	owleyes
I	17132	monster_signa
I	17134	dolphin_staff
I	17136	sloth_wand
I	17165	arco_de_velocidad
I	17185	siege_bow
I	17191	pharaohs_bow
I	17199	loxley_bow
I	17211	almogavar_bow
I	17212	selenes_bow
I	17232	lion_crossbow
I	17234	flagellants_crossbow
I	17244	othinus_bow
I	17247	rikonodo
I	17255	hakenbuechse
I	17256	serpentine_gun
I	17281	wingedge
I	17290	coarse_boomerang
I	17292	long_boomerang
I	17293	yagudo_freezer
I	17296	pebble
I	17301	shuriken
I	17302	juji_shuriken
I	17303	manji_shuriken
I	17305	cluster_arm
I	17306	snoll_arm
I	17314	quake_grenade
I	17316	bomb_arm
I	17320	iron_arrow
I	17344	cornette
I	17358	oneiros_harp
I	17366	marys_horn
I	17383	clothespole
I	17385	glass_fiber_fishing_rod
I	17388	fastwater_fishing_rod
I	17389	bamboo_fishing_rod
I	17390	yew_fishing_rod
I	17397	shell_bug
I	17415	shellbuster
I	17416	arcana_breaker
I	17437	curse_wand
I	17450	healing_mace
I	17454	asklepios
I	17455	skirnirs_wand
I	17471	horrent_mace
I	17474	grapnel
I	17503	exocets
I	17504	pagures
I	17510	vampiric_claws
I	17511	indra_katars
I	17522	pride_staff
I	17528	astral_signa
I	17529	sunlight_pole
I	17563	power_staff
I	17564	cocytus_pole
I	17567	kirins_pole
I	17586	mercurial_pole
I	17594	gelong_staff
I	17595	hope_staff
I	17618	kidney_dagger
I	17619	daylight_dagger
I	17626	auric_dagger
I	17650	nadrs
I	17651	dainslaif
I	17652	joyeuse
I	17653	hrotti
I	17658	tutelary
I	17659	seiryus_sword
I	17662	company_sword
I	17708	auriga_xiphos
I	17709	swan_bilbo
I	17710	justice_sword
I	17716	macuahuitl_-1
I	17722	phantom_fleuret
I	17737	corsairs_scimitar
I	17738	hauteclaire
I	17750	anthos_xiphos
I	17751	fragarach
I	17754	sylphid_epee
I	17755	beast_slayer
I	17756	sinfender
I	17757	merveilleuse
I	17766	lyft_scimitar
I	17767	chipped_scimitar
I	17774	shiranui
I	17792	nikkariaoe
I	17794	niokiyotsuna
I	17799	imanotsurugi
I	17801	kikugosaku
I	17804	ushikirimaru
I	17806	asa-arashi
I	17808	scathacha
I	17811	katayama_ichimonji
I	17813	soboro_sukehiro
I	17814	raikiri
I	17843	oliphant
I	17854	cradle_horn
I	17855	ney
I	17856	syrinx
I	17865	jug_of_singing_herbal_broth
I	17868	jug_of_humus
I	17924	tungi
I	17926	acha_darmas
I	17927	lohar
I	17928	juggernaut
I	17947	garde_pick
I	17948	temperance_axe
I	17952	sirius_axe
I	17953	zoraal_jas_axe
I	17959	viperine_pick
I	17961	lion_tamer
I	17962	fleetwing
I	17963	rainmaker
I	17967	felling_axe
I	17969	fendoir
I	17970	lyft_tabar
I	17971	tartaglia
I	17980	hornetneedle
I	17981	bano_del_sol
I	17982	kard
I	17983	valiant_knife
I	18001	harpe
I	18002	perseuss_harpe
I	18007	chiroptera_dagger
I	18014	odorous_knife
I	18016	odorous_knife_+1
I	18018	sirocco_kukri
I	18040	webcutter
I	18041	a_loutrance
I	18042	ascention
I	18043	suzakus_scythe
I	18044	scarecrow_scythe
I	18052	tredecim_scythe
I	18066	blackjack
I	18096	heavy_lance
I	18100	love_halberd
I	18127	achilles_spear
I	18128	skystrider
I	18136	morion_tathlum
I	18137	holy_ampulla
I	18138	bailathorn
I	18139	bomb_core
I	18140	phantom_tathlum
I	18141	ungur_boomerang
I	18161	arctic_wind
I	18162	east_wind
I	18163	zephyr
I	18164	antarctic_wind
I	18198	byakkos_axe
I	18199	ulfhedinn_axe
I	18222	fortitude_axe
I	18246	rogetsurin
I	18254	tiphia_sting
I	18255	heavy_shell
I	18343	pans_horn
I	18359	boreas_cesti
I	18360	faith_baghnakhs
I	18385	algol
I	18386	gloom_claymore
I	18390	templar_hammer
I	18394	pilgrims_wand
I	18395	seawolf_cudgel
I	18396	sea_robber_cudgel
I	18397	prudence_rod
I	18409	jadagna_-1
I	18412	gassan
I	18418	otori
I	18419	kugui
I	18422	ryumon
I	18428	kogitsunemaru
I	18437	namikirimaru
I	18445	amakura
I	18447	nanatsusayanotachi
I	18448	hacchonenbutsu_dangozashi
I	18449	namioyogi
I	18450	mukademaru
I	18453	unshomaru
I	18454	ishikirimaru
I	18455	ame-no-ohabari
I	18456	yoshihiro
I	18473	flame_sachet
I	18474	snow_sachet
I	18475	breeze_sachet
I	18476	soil_sachet
I	18477	thunder_sachet
I	18478	aqua_sachet
I	18479	light_sachet
I	18480	shadow_sachet
I	18499	alastor
I	18500	sparth
I	18507	kinship_axe
I	18508	lyft_voulge
I	18510	vermeil_bhuj
I	18513	barbarus_bhuj
I	18514	magnus_toporok
I	18515	widowmaker
I	18516	warlords_axe
I	18519	oneiros_axe
I	18532	cleofun_axe
I	18533	magnus_axe
I	18534	charmers_merlin
I	18535	carabiniers_axe
I	18536	artios_axe
I	18541	tjukurrpa_axe
I	18552	maleficus
I	18553	woeborn
I	18554	darklinn_scythe
I	18584	astral_staff
I	18587	dryad_staff
I	18594	dorje
I	18596	kebbie
I	18597	catalyst
I	18604	astaroth_cane
I	18605	melampus_staff
I	18607	ceres_spica
I	18608	atesh_pole
I	18609	lyft_pole
I	18610	spiro_staff
I	18617	cracked_staff
I	18619	chthonic_staff
I	18620	magnus_pole
I	18623	chtonic_staff
I	18688	lamian_kaman_-1
I	18706	peacemaker
I	18707	fire_bomblet
I	18714	valis_bow
I	18729	djinn_arm
I	18741	scogans_knuckles
I	18752	retaliators
I	18759	shenlongs_baghnakhs
I	18760	useshi
I	18761	acantha_shavers
I	18767	birdbanes
I	18768	poppet_katars
I	18770	pygme_sainti
I	18771	lyft_sainti
I	18776	heofon_knuckles
I	18778	marotte_claws
I	18779	taurine_cesti
I	18780	burattinaios
I	18781	furor_cesti
I	18801	danger_grip
I	18802	vallus_grip
I	18803	pax_grip
I	18804	uthers_grip
I	18805	amicus_grip
I	18811	oneiros_grip
I	18833	cantabanks_horn
I	18834	vihuela
I	18841	templar_mace
I	18847	seveneyes
I	18852	octave_club
I	18856	deae_gratia
I	18859	kerykeion
I	18861	grandeur
I	18862	clearpath
I	18872	lyft_ferule
I	18891	hannibals_sword
I	18892	corbenic_sword
I	18893	magnus_sword
I	18894	accolade_sword
I	18895	chimeric_fleuret
I	18896	honorbound
I	18897	isador
I	18898	mageblade
I	18899	runic_anelace
I	18900	skeld_sword
I	18947	molioness_sickle
I	18949	zareehkl_scythe
I	18950	white_joker
I	18951	vendetta
I	18952	faucheuse
I	18961	plaga_scythe
I	18966	crisis_scythe
I	18967	magnus_scythe
I	18968	bounty_sickle
I	19028	magic_strap
I	19031	fire_grip
I	19032	water_grip
I	19033	wind_grip
I	19034	ice_grip
I	19035	thunder_grip
I	19036	earth_grip
I	19037	light_grip
I	19038	dark_grip
I	19039	orca_strap
I	19040	shark_strap
I	19043	tenax_strap
I	19044	disciple_grip
I	19045	succubus_grip
I	19052	divinus_grip
I	19053	curatio_grip
I	19054	fulcio_grip
I	19055	macero_grip
I	19056	elementa_grip
I	19057	caecus_grip
I	19058	vox_grip
I	19059	quire_grip
I	19107	azoth
I	19108	zareehkl_jambiya
I	19109	trilling_dagger
I	19111	silktone
I	19112	farseer
I	19120	avis
I	19121	sleight_kukri
I	19122	coursers_pugio
I	19123	cinquedea
I	19124	creve-coeur
I	19125	lyft_jambiya
I	19126	papilio_kirpan
I	19128	edgeless_knife
I	19129	rapidus_sax
I	19130	clement_skean
I	19131	magnus_dagger
I	19133	triplus_dagger
I	19134	felibres_dague
I	19135	acinaces
I	19136	phurba
I	19137	angr_harpe
I	19141	oneiros_knife
I	19154	ferrara
I	19155	cruadin
I	19156	balisarde
I	19160	estramacon
I	19161	lyft_claymore
I	19162	dull_claymore
I	19167	khloros_blade
I	19169	kriegsmesser
I	19187	murti_bow
I	19189	virtus_crossbow
I	19190	fluid_crossbow
I	19191	exequy_gun
I	19193	aeolus_arrow
I	19194	vertex_bolt
I	19208	grand_crossbow
I	19210	pinch_of_stygian_ash
I	19211	reacton_arm
I	19212	black_tathlum
I	19213	white_tathlum
I	19215	amanokakoyumi
I	19216	failnaught
I	19217	basilisk
I	19218	murderer
I	19219	iwatsubute
I	19220	goblin_cracker
I	19230	nous_arbalest
I	19232	octant
I	19233	lyft_crossbow
I	19234	lyft_hexagun
I	19235	veuglaire
I	19236	hightail_bullet
I	19237	slick_dart
I	19238	jasper_tathlum
I	19239	astrolabe
I	19244	verthandis_gem
I	19245	jinx_ampulla
I	19247	savants_treatise
I	19248	lucky_coin
I	19249	thew_bomblet
I	19250	witchstone
I	19253	ravagers_orb
I	19254	tantra_tathlum
I	19255	mavi_tathlum
I	19256	charis_feather
I	19257	incantor_stone
I	19258	qirmiz_tathlum
I	19259	clarus_stone
I	19260	raiders_boomerang
I	19261	jinx_discus
I	19271	osoraku
I	19272	yagentoshiro
I	19277	tsugumi
I	19278	fuchingiri
I	19280	narigitsune
I	19282	hochomasamune
I	19287	kamome
I	19288	sekirei
I	19289	toki
I	19291	oirandori
I	19292	kogara
I	19295	mujin_tanto
I	19305	pike
I	19306	lyft_lance
I	19307	blunt_lance
I	19312	skogul_lance
I	19313	magnus_lance
I	19314	quint_spear
I	19315	erebuss_lance
I	19316	fetter_lance
I	19324	dried_squid
I	19730	vision_bow
I	19731	suppressor_gun
I	19732	miramar_gun
I	19738	aifes_bow
I	19762	oneiros_tathlum
I	19763	oneiros_cluster
I	19764	demonry_core
I	19765	demonry_stone
I	19767	oneiros_pebble
I	19790	oneiros_lance
I	27456	criers_gaiters
K	220	strange_sheet_of_paper
K	221	knights_confession
K	470	old_trick_box
K	1085	bowl_of_bland_goblin_salad
K	1086	jug_of_greasy_goblin_juice
K	1087	chunk_of_smoked_goblin_grub
K	1088	seedspall_roseum
K	1089	seedspall_caerulum
K	1090	seedspall_viridis
K	1106	viridian_key
K	1279	atma_of_the_lion
K	1280	atma_of_the_stout_arm
K	1281	atma_of_the_twin_claw
K	1282	atma_of_allure
K	1283	atma_of_eternity
K	1284	atma_of_the_heavens
K	1285	atma_of_the_baying_moon
K	1286	atma_of_the_ebon_hoof
K	1287	atma_of_tremors
K	1288	atma_of_the_savage_tiger
K	1289	atma_of_the_voracious_violet
K	1290	atma_of_cloak_and_dagger
K	1291	atma_of_the_stormbird
K	1292	atma_of_the_noxious_fang
K	1293	atma_of_vicissitude
K	1294	atma_of_the_beyond
K	1295	atma_of_stormbreath
K	1296	atma_of_gales
K	1297	atma_of_thrashing_tendrils
K	1298	atma_of_the_drifter
K	1299	atma_of_the_stronghold
K	1300	atma_of_the_harvester
K	1301	atma_of_dunes
K	1302	atma_of_the_cosmos
K	1303	atma_of_the_siren_shadow
K	1304	atma_of_the_impaler
K	1305	atma_of_the_adamantine
K	1306	atma_of_calamity
K	1307	atma_of_the_claw
K	1308	atma_of_baleful_bones
K	1309	atma_of_the_clawed_butterfly
K	1310	atma_of_the_desert_worm
K	1311	atma_of_the_undying
K	1312	atma_of_the_impregnable_tower
K	1313	atma_of_the_smoldering_sky
K	1314	atma_of_the_demonic_skewer
K	1315	atma_of_the_golden_claw
K	1316	atma_of_the_glutinous_ooze
K	1317	atma_of_the_lightning_beast
K	1318	atma_of_the_noxious_bloom
K	1319	atma_of_the_gnarled_horn
K	1320	atma_of_the_strangling_wind
K	1321	atma_of_the_deep_devourer
K	1322	atma_of_the_mounted_champion
K	1323	atma_of_the_razed_ruins
K	1324	atma_of_the_bludgeoning_brute
K	1325	atma_of_the_rapid_reptilian
K	1326	atma_of_the_winged_enigma
K	1327	atma_of_the_cradle
K	1328	atma_of_the_untouched
K	1329	atma_of_the_sanguine_scythe
K	1330	atma_of_the_tusked_terror
K	1331	atma_of_the_minikin_monstrosity
K	1332	atma_of_the_would_be_king
K	1333	atma_of_the_blinding_horn
K	1334	atma_of_the_demonic_lash
K	1335	atma_of_apparitions
K	1336	atma_of_the_shimmering_shell
K	1337	atma_of_the_murky_miasma
K	1338	atma_of_the_avaricious_ape
K	1339	atma_of_the_merciless_matriarch
K	1340	atma_of_the_brother_wolf
K	1341	atma_of_the_earth_wyrm
K	1342	atma_of_the_ascending_one
K	1343	atma_of_the_scorpion_queen
K	1344	atma_of_a_thousand_needles
K	1345	atma_of_the_burning_effigy
K	1346	atma_of_the_smiting_blow
K	1347	atma_of_the_lone_wolf
K	1348	atma_of_the_crimson_scale
K	1349	atma_of_the_scarlet_wing
K	1350	atma_of_the_raised_tail
K	1351	atma_of_the_sand_emperor
K	1352	atma_of_the_omnipotent
K	1353	atma_of_the_war_lion
K	1354	atma_of_the_frozen_fetters
K	1355	atma_of_the_plaguebringer
K	1356	atma_of_the_shrieking_one
K	1357	atma_of_the_holy_mountain
K	1358	atma_of_the_lake_lurker
K	1359	atma_of_the_crushing_cudgel
K	1360	atma_of_purgatory
K	1361	atma_of_blighted_breath
K	1362	atma_of_the_persistent_predator
K	1363	atma_of_the_stone_god
K	1364	atma_of_the_sun_eater
K	1365	atma_of_the_despot
K	1366	atma_of_the_solitary_one
K	1367	atma_of_the_winged_gloom
K	1368	atma_of_the_sea_daughter
K	1369	atma_of_the_hateful_stream
K	1370	atma_of_the_foe_flayer
K	1371	atma_of_the_endless_nightmare
K	1372	atma_of_the_sundering_slash
K	1373	atma_of_entwined_serpents
K	1374	atma_of_the_horned_beast
K	1375	atma_of_aquatic_ardor
K	1376	atma_of_the_fallen_one
K	1377	atma_of_fires_and_flares
K	1379	ivory_abyssite_of_sojourn
K	1380	scarlet_abyssite_of_sojourn
K	1381	jade_abyssite_of_sojourn
K	1384	emerald_abyssite_of_sojourn
K	1388	viridian_abyssite_of_avarice
K	1392	crimson_abyssite_of_confluence
K	1395	jade_abyssite_of_expertise
K	1398	sapphire_abyssite_of_fortune
K	1399	emerald_abyssite_of_fortune
K	1402	vermillion_abyssite_of_kismet
K	1406	viridian_abyssite_of_destiny
K	1407	crimson_abyssite_of_destiny
K	1410	crimson_abyssite_of_acumen
K	1411	emerald_abyssite_of_acumen
K	1412	scarlet_abyssite_of_lenity
K	1413	azure_abyssite_of_lenity
K	1416	sapphire_abyssite_of_lenity
K	1421	scarlet_abyssite_of_perspicacity
K	1423	verm_abyssite_of_perspicacity
K	1424	azure_abyssite_of_the_reaper
K	1426	indigo_abyssite_of_the_reaper
K	1429	vermillion_abyssite_of_guerdon
K	1431	sapphire_abyssite_of_furtherance
K	1434	viridian_abyssite_of_merit
K	1435	jade_abyssite_of_merit
K	1438	indigo_abyssite_of_merit
K	1459	fragrant_treant_petal
K	1460	fetid_rafflesia_stalk
K	1461	decaying_morbol_tooth
K	1462	turbid_slime_oil
K	1463	venomous_peiste_claw
K	1464	tattered_hippogryph_wing
K	1465	cracked_wivre_horn
K	1466	mucid_ahriman_eyeball
K	1467	twisted_tonberry_crown
K	1468	veinous_hecteyes_eyelid
K	1469	torn_bat_wing
K	1470	gory_scorpion_claw
K	1471	mossy_adamantoise_shell
K	1472	fat_lined_cockatrice_skin
K	1473	sodden_sandworm_husk
K	1474	luxuriant_manticore_mane
K	1475	sticky_gnat_wing
K	1476	overgrown_mandragora_flower
K	1477	chipped_sandworm_tooth
K	1478	marbled_mutton_chop
K	1479	bloodied_saber_tooth
K	1480	blood_smeared_gigas_helm
K	1481	glittering_pixie_choker
K	1482	dented_gigas_shield
K	1483	warped_gigas_armband
K	1484	severed_gigas_collar
K	1485	pellucid_fly_eye
K	1486	shimmering_pixie_pinion
K	1487	smoldering_crab_shell
K	1488	venomous_wamoura_feeler
K	1489	bulbous_crawler_cocoon
K	1490	distended_chigoe_abdomen
K	1491	mucid_worm_segment
K	1492	shriveled_hecteyes_stalk
K	1493	blotched_doomed_tongue
K	1494	cracked_skeleton_clavicle
K	1495	writhing_ghost_finger
K	1496	rusted_hound_collar
K	1497	hollow_dragon_eye
K	1498	bloodstained_bugard_fang
K	1499	gnarled_lizard_nail
K	1500	molted_peiste_skin
K	1501	jagged_apkallu_beak
K	1502	clipped_bird_wing
K	1503	bloodied_bat_fur
K	1504	glistening_orobon_liver
K	1505	doffed_poroggo_hat
K	1506	scalding_ironclad_spike
K	1507	blazing_cluster_soul
K	1508	ingrown_taurus_nail
K	1509	ossified_gargouille_hand
K	1510	imbrued_vampyr_fang
K	1511	glossy_sea_monk_sucker
K	1512	shimmering_pugil_scale
K	1513	decayed_dvergr_tooth
K	1514	pulsating_soulflayer_beard
K	1515	chipped_imps_olifant
K	1516	warped_smilodon_choker
K	1517	malodorous_marid_fur
K	1518	broken_iron_giant_spike
K	1519	rusted_chariot_gear
K	1520	steaming_cerberus_tongue
K	1521	bloodied_dragon_ear
K	1522	resplendent_roc_quill
K	1523	warped_iron_giant_nail
K	1524	dented_chariot_shield
K	1525	torn_khimaira_wing
K	1526	begrimed_dragon_hide
K	1527	decaying_diremite_fang
K	1528	shattered_iron_giant_chain
K	1529	warped_chariot_plate
K	1530	venomous_hydra_fang
K	1531	vacant_bugard_eye
K	1532	variegated_uragnite_shell
I	1771	dragon_bone
I	10598	alcedo_cuisses
I	17384	carbon_fishing_rod
I	685	chunk_of_khroma_ore
I	700	mahogany_log
I	702	ebony_log
I	729	bloodwood_log
I	823	spool_of_gold_thread
I	830	square_of_rainbow_cloth
I	1255	chunk_of_fire_ore
I	1256	chunk_of_ice_ore
I	1257	chunk_of_wind_ore
I	1258	chunk_of_earth_ore
I	1259	chunk_of_lightning_ore
I	1260	chunk_of_water_ore
I	1261	chunk_of_light_ore
I	1262	chunk_of_dark_ore
I	1294	spool_of_arachne_thread
I	1606	remnant_of_a_burning_memory
I	1607	remnant_of_a_bitter_memory
I	1608	remnant_of_a_fleeting_memory
I	1609	remnant_of_a_profane_memory
I	1610	remnant_of_a_startling_memory
I	1611	remnant_of_a_somber_memory
I	1612	remnant_of_a_radiant_memory
I	1613	remnant_of_a_malevolent_memory
I	1634	rhodonite
I	1829	square_of_red_grass_cloth
I	1841	unicorn_horn
I	1997	square_of_sailcloth
I	2359	star_sapphire
I	2534	jacaranda_log
I	2843	square_of_lineadach
I	3191	tantra_seal:_feet
I	3196	creed_seal:_feet
I	3202	iga_seal:_feet
I	3206	navarch's_seal:_feet
I	4145	elixir
I	11511	hako_hachimaki
I	11560	pedant_cape
I	11639	blason_ring
I	11646	sirona's_ring
I	12360	tatami_shield
I	13145	uggalepih_pendant
I	14676	assailant's_ring
I	14782	astral_earring
I	15054	beacon_cuffs
I	15428	ocelot_trousers
I	16380	entois_trousers
I	18829	blustery_dagger
S	item	2572	not a drop: Sanraku (Aht Urhgan Whitegate, E-8) -- for the Tier V ZNM (Pandemonium Warden) once you hold its seals
S	item	2573	not a drop: buy it from Sanraku (Aht Urhgan Whitegate, E-8) for Zeni (ZNM pop item)
S	item	2574	not a drop: buy it from Sanraku (Aht Urhgan Whitegate, E-8) for Zeni (ZNM pop item)
S	item	2575	not a drop: buy it from Sanraku (Aht Urhgan Whitegate, E-8) for Zeni (ZNM pop item)
S	item	2576	not a drop: buy it from Sanraku (Aht Urhgan Whitegate, E-8) for Zeni (ZNM pop item)
S	item	2577	not a drop: buy it from Sanraku (Aht Urhgan Whitegate, E-8) for Zeni (ZNM pop item)
S	item	2578	not a drop: buy it from Sanraku (Aht Urhgan Whitegate, E-8) for Zeni (ZNM pop item)
S	item	2579	not a drop: buy it from Sanraku (Aht Urhgan Whitegate, E-8) for Zeni (ZNM pop item)
S	item	2580	not a drop: buy it from Sanraku (Aht Urhgan Whitegate, E-8) for Zeni (ZNM pop item)
S	item	2581	not a drop: buy it from Sanraku (Aht Urhgan Whitegate, E-8) for Zeni (ZNM pop item)
S	item	2582	not a drop: buy it from Sanraku (Aht Urhgan Whitegate, E-8) for Zeni (ZNM pop item)
S	item	2583	not a drop: buy it from Sanraku (Aht Urhgan Whitegate, E-8) for Zeni (ZNM pop item)
S	item	2584	not a drop: buy it from Sanraku (Aht Urhgan Whitegate, E-8) for Zeni (ZNM pop item)
S	item	2585	not a drop: buy it from Sanraku (Aht Urhgan Whitegate, E-8) for Zeni (ZNM pop item)
S	item	2586	not a drop: buy it from Sanraku (Aht Urhgan Whitegate, E-8) for Zeni (ZNM pop item)
S	item	2587	not a drop: buy it from Sanraku (Aht Urhgan Whitegate, E-8) for Zeni (ZNM pop item)
S	item	2588	not a drop: buy it from Sanraku (Aht Urhgan Whitegate, E-8) for Zeni (ZNM pop item)
S	item	2589	not a drop: buy it from Sanraku (Aht Urhgan Whitegate, E-8) for Zeni (ZNM pop item)
S	item	2590	not a drop: buy it from Sanraku (Aht Urhgan Whitegate, E-8) for Zeni (ZNM pop item)
S	item	2591	not a drop: buy it from Sanraku (Aht Urhgan Whitegate, E-8) for Zeni (ZNM pop item)
S	item	2592	not a drop: buy it from Sanraku (Aht Urhgan Whitegate, E-8) for Zeni (ZNM pop item)
S	item	2593	not a drop: buy it from Sanraku (Aht Urhgan Whitegate, E-8) for Zeni (ZNM pop item)
S	item	2594	not a drop: buy it from Sanraku (Aht Urhgan Whitegate, E-8) for Zeni (ZNM pop item)
S	item	2595	not a drop: buy it from Sanraku (Aht Urhgan Whitegate, E-8) for Zeni (ZNM pop item)
S	item	2596	not a drop: buy it from Sanraku (Aht Urhgan Whitegate, E-8) for Zeni (ZNM pop item)
S	item	2597	not a drop: buy it from Sanraku (Aht Urhgan Whitegate, E-8) for Zeni (ZNM pop item)
S	item	2598	not a drop: buy it from Sanraku (Aht Urhgan Whitegate, E-8) for Zeni (ZNM pop item)
S	item	2599	not a drop: buy it from Sanraku (Aht Urhgan Whitegate, E-8) for Zeni (ZNM pop item)
S	item	2600	not a drop: buy it from Sanraku (Aht Urhgan Whitegate, E-8) for Zeni (ZNM pop item)
S	item	2601	not a drop: buy it from Sanraku (Aht Urhgan Whitegate, E-8) for Zeni (ZNM pop item)
S	item	2602	not a drop: buy it from Sanraku (Aht Urhgan Whitegate, E-8) for Zeni (ZNM pop item)
S	item	3341	not a drop: Gobbie Mystery Box (Special Dial), Mog Garden or login points (Repeat Login Campaign); tradeable
S	item	3343	not a drop: Gobbie Mystery Box (Special Dial), Mog Garden or login points (Repeat Login Campaign); tradeable
S	item	3339	not a drop: login points (Repeat Login Campaign) or the event "Early Bird Catches the Wyrm" (Balga's Dais); tradeable
S	item	5210	not a drop: Cooking, or the Auction House
S	item	4365	not a drop: sold by NPC vendors / the Auction House
S	item	4541	not a drop: the Auction House / vendors
S	item	18014	not a drop: a dagger -- the Auction House
S	item	18016	not a drop: a dagger -- the Auction House
S	item	12359	not a drop: Woodworking, or the Auction House
S	item	12370	not a drop: the Auction House
S	item	1824	not dropped by any monster in the data -- a quest / shop / crafted / event item (look it up on BG-Wiki)
S	item	1827	not dropped by any monster in the data -- a quest / shop / crafted / event item (look it up on BG-Wiki)
S	item	15066	not dropped by any monster in the data -- a quest / shop / crafted / event item (look it up on BG-Wiki)
S	item	1851	not dropped by any monster in the data -- a quest / shop / crafted / event item (look it up on BG-Wiki)
S	item	1854	not dropped by any monster in the data -- a quest / shop / crafted / event item (look it up on BG-Wiki)
S	item	1870	not dropped by any monster in the data -- a quest / shop / crafted / event item (look it up on BG-Wiki)
S	item	613	not dropped by any monster in the data -- a quest / shop / crafted / event item (look it up on BG-Wiki)
S	item	2385	not dropped by any monster in the data -- a quest / shop / crafted / event item (look it up on BG-Wiki)
S	item	2386	not dropped by any monster in the data -- a quest / shop / crafted / event item (look it up on BG-Wiki)
S	item	1266	not dropped by any monster in the data -- a quest / shop / crafted / event item (look it up on BG-Wiki)
S	item	1183	not dropped by any monster in the data -- a quest / shop / crafted / event item (look it up on BG-Wiki)
S	item	1184	not dropped by any monster in the data -- a quest / shop / crafted / event item (look it up on BG-Wiki)
S	item	1298	not dropped by any monster in the data -- a quest / shop / crafted / event item (look it up on BG-Wiki)
S	item	1139	not dropped by any monster in the data -- a quest / shop / crafted / event item (look it up on BG-Wiki)
S	item	16575	not dropped by any monster in the data -- a quest / shop / crafted / event item (look it up on BG-Wiki)
S	item	1190	not dropped by any monster in the data -- a quest / shop / crafted / event item (look it up on BG-Wiki)
S	item	6011	not dropped by any monster in the data -- a quest / shop / crafted / event item (look it up on BG-Wiki)
S	ki	1085	key item from a quest or event, not a monster drop (look it up on BG-Wiki)
S	ki	1086	key item from a quest or event, not a monster drop (look it up on BG-Wiki)
S	ki	1087	key item from a quest or event, not a monster drop (look it up on BG-Wiki)
S	ki	1088	key item from a quest or event, not a monster drop (look it up on BG-Wiki)
S	ki	1089	key item from a quest or event, not a monster drop (look it up on BG-Wiki)
S	ki	1090	key item from a quest or event, not a monster drop (look it up on BG-Wiki)
S	ki	1106	key item from a quest or event, not a monster drop (look it up on BG-Wiki)
S	ki	470	key item from a quest or event, not a monster drop (look it up on BG-Wiki)
S	ki	220	key item from a quest or event, not a monster drop (look it up on BG-Wiki)
S	ki	221	key item from a quest or event, not a monster drop (look it up on BG-Wiki)
I	6312	hugemaw_harold's_coffer
I	8974	hugemaw_harold's_red_ore
I	6313	bounding_belinda's_coffer
I	8975	bounding_belinda's_hide
I	6314	prickly_pitriv's_coffer
I	8976	prickly_pitriv's_thread
I	6315	ironhorn_baldurno's_coffer
I	8977	ironhorn_baldurno's_horn
I	6316	sleepy_mabel's_coffer
I	8978	sleepy_mabel's_fur
I	6317	valkurm_imperator's_coffer
I	8979	valkurm_imperator's_wing
I	6318	serpopard_ninlil's_coffer
I	8980	serpopard_ninlil's_bone
I	6319	abyssdiver's_coffer
I	8981	abyssdiver's_feather
I	6320	intuila's_coffer
I	8982	intuila's_hide
I	6321	emperor_arthro's_coffer
I	8983	emperor_arthro's_shell
I	6322	orcfeltrap's_coffer
I	8984	orcfeltrap's_leaf
I	6323	lumber_jill's_coffer
I	8985	lumber_jill's_spittle
I	6324	joyous_green's_coffer
I	8986	joyous_green's_moss
I	6325	strix's_coffer
I	8987	strix's_tailfeather
I	6326	warblade_beak's_coffer
I	8988	warblade_beak's_hide
I	6327	arke's_coffer
I	8989	arke's_wing
I	6328	largantua's_coffer
I	8990	largantua's_shard
I	6329	beist's_coffer
I	8991	beist's_blood
I	6330	jester_malatrix's_coffer
I	8992	jester_malatrix's_shard
I	6331	cactrot_veloz's_coffer
I	8993	cactrot_veloz's_needle
I	6332	woodland_mender's_coffer
I	8994	woodland_mender's_log
I	6350	sybaritic_samantha's_coffer
I	9027	sybaritic_samantha's_vine
I	6351	keeper_of_heiligtum's_coffer
I	9028	heiligtum's_moss
I	6352	douma_weapon's_coffer
I	9029	douma_weapon's_shard
I	6353	king_uropygid's_coffer
I	9030	king_uropygid's_needle
I	6354	vedrfolnir's_coffer
I	9031	vedrfolnir's_wing
I	6357	immanibugard's_coffer
I	9047	immanibugard's_hide
I	6356	tiyanak's_coffer
I	9046	tiyanak's_fang
I	6358	muut's_coffer
I	9048	muut's_vestment
I	6359	camahueto's_coffer
I	9051	camahueto's_fur
I	6360	voso's_coffer
I	9054	voso's_hide
I	6361	mephitas's_coffer
I	9055	mephitas's_claw
I	6362	coca's_coffer
I	9056	coca's_wing
I	6363	ayapec's_coffer
I	9057	ayapec's_shell
I	6364	specter_worm's_coffer
I	9058	specter's_ore
I	6365	azrael's_coffer
I	9059	azrael's_eye
I	6366	borealis_shadow's_coffer
I	6382	garbage_gel's_coffer
I	9092	garbage_gel's_mucus
I	6383	bakunawa's_coffer
I	9093	bakunawa's_ink
I	6384	azure-toothed_clawberry's_coffer
I	9094	azure-toothed_clawberry's_coat
I	6385	vermillion_fishfly's_coffer
I	9095	vermillion_fishfly's_wing
I	6386	volatile_cluster's_coffer
I	9096	volatile_cluster's_ash
I	6387	mhuufya's_coffer
I	9097	mhuufya's_beak
I	6388	grand_grenade's_coffer
I	9098	grand_grenade's_ash
I	6390	centurio_xx-i's_coffer
I	9104	centurio_xx-i's_armor
I	6389	vidmapire's_coffer
I	9103	vidmapire's_claw
I	6405	sovereign_behemoth's_coffer
I	9151	sovereign_behemoth's_hide
I	6404	hidhaegg's_coffer
I	9149	hidhaegg's_scale
I	6403	tolba's_coffer
I	9150	tolba's_shell
I	6484	carousing_celine's_coffer
I	9208	carousing_celine's_vine
I	6483	glazemane's_coffer
I	9207	glazemane's_fang
I	6485	wyvernhunter_bambrox's_coffer
I	9209	wyvernhunter_bambrox's_shawl
I	6480	thu'ban's_coffer
I	9204	thu'ban's_scale
I	6481	sarama's_coffer
I	9205	sarama's_hide
I	6482	shedu's_coffer
I	9206	shedu's_mane
I	6479	tumult_curator's_coffer
I	9203	tumult_curator's_blood
I	652	steel_ingot
I	653	mythril_ingot
I	654	darksteel_ingot
I	678	chunk_of_aluminum_ore
I	692	beech_log
I	719	piece_of_ebony_lumber
I	723	piece_of_divine_lumber
I	732	kapor_log
I	734	chunk_of_thokcha_ore
I	740	chunk_of_phrygian_ore
I	741	chunk_of_palladian_brass_ore
I	756	chunk_of_durium_ore
I	766	ormolu_ingot
I	767	carnelian
I	777	fulmenite
I	778	heliodor
I	779	aventurine
I	780	clarite
I	781	larimar
I	782	selenite
I	783	tenebrite
I	785	emerald
I	789	topaz
I	794	sapphire
I	802	moonstone
I	804	spinel
I	812	deathstone
I	813	angelstone
I	844	phoenix_feather
I	885	turtle_shell
I	898	chicken_bone
I	1299	fire_bead
I	1300	ice_bead
I	1301	wind_bead
I	1302	earth_bead
I	1303	lightning_bead
I	1304	water_bead
I	1305	light_bead
I	1306	dark_bead
I	1447	piece_of_lacquer_tree_lumber
I	1556	attestation_of_might
I	1557	attestation_of_celerity
I	1558	attestation_of_glory
I	1559	attestation_of_righteousness
I	1560	attestation_of_bravery
I	1561	attestation_of_force
I	1562	attestation_of_vigor
I	1563	attestation_of_fortitude
I	1564	attestation_of_legerity
I	1565	attestation_of_decisiveness
I	1566	attestation_of_sacrifice
I	1567	attestation_of_virtue
I	1568	attestation_of_transcendence
I	1569	attestation_of_harmony
I	1570	attestation_of_accuracy
I	1821	attestation_of_invulnerability
I	1901	vice_of_antipathy
I	1902	vice_of_avarice
I	1903	vice_of_aspersion
I	2152	square_of_marid_leather
I	2189	fiendish_skin
I	2315	clump_of_karakul_wool
I	2378	silver_sea_card
I	2408	flocon-de-mer
I	2496	ancient_beast_horn
I	2703	square_of_khromated_leather
I	2957	sacred_kindred's_crest
I	3529	lofty_trophy
I	3530	mired_trophy
I	3531	soaring_trophy
I	3532	veiled_trophy
I	3544	square_of_penelope's_cloth
I	3546	piece_of_staghorn_coral
I	3558	abdhaljs's_honor
I	3559	corvine_abjuration:_head
I	3560	corvine_abjuration:_body
I	3563	corvine_abjuration:_feet
I	3564	supernal_abjuration:_head
I	3565	supernal_abjuration:_body
I	3568	supernal_abjuration:_feet
I	3569	transitory_abjuration:_head
I	3570	transitory_abjuration:_body
I	3573	transitory_abjuration:_feet
I	3574	foreboding_abjuration:_head
I	3575	foreboding_abjuration:_body
I	3578	foreboding_abjuration:_feet
I	3579	lenitive_abjuration:_head
I	3580	lenitive_abjuration:_body
I	3583	lenitive_abjuration:_feet
I	3882	copy_of_ritualistic_plans
I	3883	copy_of_tutelary_plans
I	3936	jar_of_acuex_poison
I	3974	airlixir
I	3975	airlixir_+1
I	4042	chunk_of_acuex_ore
I	4046	chunk_of_corroded_ore
I	4047	spool_of_redoubtable_silk_thread
I	4059	pluton
I	4060	chunk_of_beitetsu
I	4061	riftborn_boulder
I	4223	scorpion_quiver
I	4614	scroll_of_cure_vi
I	4619	scroll_of_curaga_v
I	4630	scroll_of_holy_ii
I	4655	scroll_of_protect_v
I	4660	scroll_of_shell_v
I	4690	scroll_of_baramnesia
I	4691	scroll_of_baramnesra
I	4705	scroll_of_temper
I	4706	scroll_of_enlight
I	4707	scroll_of_endark
I	4756	scroll_of_fire_v
I	4761	scroll_of_blizzard_v
I	4766	scroll_of_aero_v
I	4771	scroll_of_stone_v
I	4776	scroll_of_thunder_v
I	4781	scroll_of_water_v
I	4825	scroll_of_gravity_ii
I	4827	scroll_of_comet
I	4849	scroll_of_addle
I	4850	scroll_of_refresh_ii
I	4851	scroll_of_meteor
I	4856	scroll_of_aspir_ii
I	4863	scroll_of_break
I	4887	scroll_of_absorb-attri
I	4889	scroll_of_breakga
I	4890	scroll_of_firaja
I	4891	scroll_of_blizzaja
I	4892	scroll_of_aeroja
I	4893	scroll_of_stoneja
I	4894	scroll_of_thundaja
I	4895	scroll_of_waterja
I	4917	scroll_of_fira_ii
I	4919	scroll_of_blizzara_ii
I	4921	scroll_of_aerora_ii
I	4923	scroll_of_stonera_ii
I	4925	scroll_of_thundara_ii
I	4927	scroll_of_watera_ii
I	4965	scroll_of_aisha:_ichi
I	4966	scroll_of_myoshu:_ichi
I	4967	scroll_of_yurin:_ichi
I	4968	scroll_of_kakka:_ichi
I	4969	scroll_of_migawari:_ichi
I	4982	scroll_of_foe_requiem_vii
I	4985	scroll_of_horde_lullaby_ii
I	4991	scroll_of_army's_paeon_vi
I	4996	scroll_of_mage's_ballad_iii
I	5001	scroll_of_knight's_minne_v
I	5006	scroll_of_valor_minuet_v
I	5054	scroll_of_fire_carol_ii
I	5055	scroll_of_ice_carol_ii
I	5056	scroll_of_wind_carol_ii
I	5057	scroll_of_earth_carol_ii
I	5058	scroll_of_lightning_carol_ii
I	5059	scroll_of_water_carol_ii
I	5060	scroll_of_light_carol_ii
I	5061	scroll_of_dark_carol_ii
I	5078	scroll_of_sentinel's_scherzo
I	5079	scroll_of_foe_lullaby_ii
I	5080	scroll_of_pining_nocturne
I	5083	scroll_of_cura_iii
I	5085	scroll_of_regen_iv
I	5086	scroll_of_regen_v
I	5087	scroll_of_gain-str
I	5088	scroll_of_gain-dex
I	5089	scroll_of_gain-vit
I	5090	scroll_of_gain-agi
I	5091	scroll_of_gain-int
I	5092	scroll_of_gain-mnd
I	5093	scroll_of_gain-chr
I	5094	scroll_of_boost-str
I	5095	scroll_of_boost-dex
I	5096	scroll_of_boost-vit
I	5097	scroll_of_boost-agi
I	5098	scroll_of_boost-int
I	5099	scroll_of_boost-mnd
I	5100	scroll_of_boost-chr
I	5101	scroll_of_arise
I	5455	ahtapot
I	5819	antlion_quiver
I	5820	darkling_bolt_quiver
I	5821	fusion_bolt_quiver
I	5822	dweomer_bullet_pouch
I	5823	oberon_bullet_pouch
I	5871	ruszor_quiver
I	5872	dark_adaman_bolt_quiver
I	5873	dark_adaman_bullet_pouch
I	5906	page_from_abdhaljs_on_war
I	5967	verboshroom
I	6027	celadon_yggzi_bead_ii
I	6028	celadon_yggzi_bead_iii
I	6029	celadon_yggzi_bead_iv
I	6030	celadon_yggzi_bead_v
I	6031	zaffre_yggzi_bead_i
I	6033	zaffre_yggzi_bead_iii
I	6034	zaffre_yggzi_bead_iv
I	6035	zaffre_yggzi_bead_v
I	6036	alizarin_yggzi_bead_i
I	6038	alizarin_yggzi_bead_iii
I	6039	alizarin_yggzi_bead_iv
I	6040	alizarin_yggzi_bead_v
I	6059	animus_augeo_schema
I	6060	animus_minuo_schema
I	6061	adloquium_schema
I	6091	plate_of_indi-wilt
I	6092	plate_of_indi-frailty
I	6093	plate_of_indi-fade
I	6094	plate_of_indi-malaise
I	6097	plate_of_indi-vex
I	6101	plate_of_indi-gravity
I	6180	pluton_case
I	6181	beitetsu_parcel
I	6182	boulder_case
I	6244	phlox_yggzi_bead_iii
I	6245	phlox_yggzi_bead_iv
I	6246	phlox_yggzi_bead_v
I	6249	russet_yggzi_bead_iii
I	6252	aster_yggzi_bead_i
I	6255	aster_yggzi_bead_iv
I	6256	aster_yggzi_bead_v
I	6486	frayed_sack_of_fecundity
I	6487	frayed_sack_of_plenty
I	6488	frayed_sack_of_opulence
I	8763	bushin_abjuration:_body
I	8764	bushin_abjuration:_hands
I	8765	bushin_abjuration:_legs
I	8766	bushin_abjuration:_feet
I	8767	vale_abjuration:_head
I	8768	vale_abjuration:_body
I	8769	vale_abjuration:_hands
I	8770	vale_abjuration:_legs
I	8771	vale_abjuration:_feet
I	8772	grove_abjuration:_head
I	8773	grove_abjuration:_body
I	8774	grove_abjuration:_hands
I	8775	grove_abjuration:_legs
I	8776	grove_abjuration:_feet
I	8777	triton_abjuration:_head
I	8778	triton_abjuration:_body
I	8779	triton_abjuration:_hands
I	8780	triton_abjuration:_legs
I	8781	triton_abjuration:_feet
I	8782	shinryu_abjuration:_head
I	8783	shinryu_abjuration:_body
I	8784	shinryu_abjuration:_hands
I	8785	shinryu_abjuration:_legs
I	8786	shinryu_abjuration:_feet
I	8787	abyssal_abjuration:_head
I	8788	abyssal_abjuration:_body
I	8789	abyssal_abjuration:_hands
I	8791	abyssal_abjuration:_feet
I	8998	wrecked_pincer
I	9075	chunk_of_vulcanite_ore
I	9084	eschalixir
I	9085	eschalixir_+1
I	9086	eschalixir_+2
I	9106	cronian_abjuration:_body
I	9107	cronian_abjuration:_hands
I	9108	cronian_abjuration:_legs
I	9109	cronian_abjuration:_feet
I	9110	arean_abjuration:_head
I	9111	arean_abjuration:_body
I	9112	arean_abjuration:_hands
I	9113	arean_abjuration:_legs
I	9114	arean_abjuration:_feet
I	9115	jovian_abjuration:_head
I	9116	jovian_abjuration:_body
I	9117	jovian_abjuration:_hands
I	9118	jovian_abjuration:_legs
I	9119	jovian_abjuration:_feet
I	9120	venerian_abjuration:_head
I	9121	venerian_abjuration:_body
I	9122	venerian_abjuration:_hands
I	9123	venerian_abjuration:_legs
I	9124	venerian_abjuration:_feet
I	9125	cyllenian_abjuration:_head
I	9126	cyllenian_abjuration:_body
I	9127	cyllenian_abjuration:_hands
I	9128	cyllenian_abjuration:_legs
I	9129	cyllenian_abjuration:_feet
I	9130	chunk_of_eschite_ore
I	9210	pellucid_stone
I	9211	fern_stone
I	9212	taupe_stone
I	9214	void_crystal
I	9215	tuft_of_void_grass
I	9216	voidsnapper
I	10465	fulad-zereh
I	10466	gunman_gambison
I	10467	pharmakeia_robe
I	10468	kumarbi's_akar
I	10469	eirene's_manteel
I	10515	miodio_gloves
I	10516	antias_mitts
I	10517	repartie_gloves
I	10518	ayao's_gages
I	10613	muddle_pumps
I	10614	wrathwing_nails
I	10615	wurrukatte_boots
I	10772	petrov_ring
I	10773	fortified_ring
I	10774	vertigo_ring
I	10787	asklepian_ring
I	10805	panzer_shield
I	10831	paewr_belt
I	10832	carrier's_sash
I	10833	maniacus_sash
I	10893	prodigy's_circlet
I	10894	striga_crown
I	10895	palnatoke's_cap
I	10896	a'as_circlet
I	10959	inquisitor's_chain
I	10992	vassal's_mantle
I	10993	drachenblut_cape
I	10994	chuparrosa_mantle
I	11051	hearty_earring
I	11052	esper_earring
I	11053	choleric_earring
I	11622	agasaya's_collar
I	11983	triplus_subligar
I	11984	induro_cuisses
I	11985	tussle_breeches
I	11986	mystagog_slacks
I	11987	ngen_seraweels
I	12340	marine_shield
I	12343	faerie_shield
I	12797	coarse_gauntlets
I	12923	jujitsu_sitabaki
I	13051	coarse_leggings
I	13052	light_soleas
I	13071	scale_gorget
I	13227	plate_belt
I	13615	sentinel's_mantle
I	13728	jujitsu_gi
I	13729	priest's_robe
I	13730	frost_robe
I	13732	earth_doublet
I	13837	bonze's_circlet
I	13839	marine_hat
I	13841	valkyrie's_mask
I	14042	praeda_gauntlets
I	14568	askar_korazin
I	14569	denali_jacket
I	14570	goliard_saio
I	14983	askar_manopolas
I	14984	denali_wristbands
I	14985	goliard_cuffs
I	14986	ochimusha_kote
I	15647	askar_dirs
I	15648	denali_kecks
I	15649	goliard_trews
I	15733	askar_gambieras
I	15734	denali_gamashes
I	15735	goliard_clogs
I	15737	sarutobi_kyahan
I	16029	booster_earring
I	16106	askar_zucchetto
I	16107	denali_bonnet
I	16108	goliard_chapeau
I	16703	impact_knuckles
I	16720	plantbane
I	16754	parrying_knife
I	16755	archer's_knife
I	16819	mithran_scimitar
I	16820	strider_sword
I	16821	duel_rapier
I	16853	lizard_piercer
I	16856	obelisk
I	16934	braveheart
I	16935	barbarian's_sword
I	16936	demonic_sword
I	17183	hunter's_longbow
I	17184	assassin's_bow
I	17230	power_crossbow
I	17412	wild_cudgel
I	17413	hermit's_wand
I	17414	pixie_mace
I	17742	vorpal_sword
I	17743	wightslayer
I	17744	brave_blade
I	17875	jug_of_razor_brain_broth
I	17893	jug_of_wool_grease
I	17898	jug_of_chirping_grasshopper_broth
I	17956	double_axe
I	18003	swordbreaker
I	18034	dancing_dagger
I	18120	radiant_lance
I	18249	olibanum_sachet
I	18251	sweet_sachet
I	18252	civet_sachet
I	18426	sasuke_katana
I	18443	windslicer
I	18459	heshikiri-hasebe
I	18460	kagotsurube
I	18492	sturdy_axe
I	18559	void_scythe
I	18589	mage's_staff
I	18590	scepter_staff
I	18592	elder_staff
I	18719	killer_bow
I	18720	quicksilver
I	18753	burning_fists
I	18754	inferno_claws
I	18786	girru
I	18787	shara's_fists
I	18832	apollo's_flute
I	18851	werebuster
I	18883	luckitoo
I	18944	death_sickle
I	19050	eisen_grip
I	19102	main_gauche
I	19147	janamaraka
I	19148	pugiunculus
I	19168	magnus_claymore
I	19176	irasya
I	19192	awilda's_gun
I	19209	molybdosis
I	19279	musanto
I	19298	ikarigiri
I	19301	kawasemi
I	19781	eluder's_sachet
I	19782	iron_gobbet
I	20505	condemners
I	20506	suwaiyas
I	20518	eshus
I	20520	midnights
I	20524	nibiru_sainti
I	20536	tinhaspa
I	20549	rigor_baghnakhs
I	20579	skinflayer
I	20592	sangoma
I	20597	enchufla
I	20598	shijo
I	20599	kali
I	20600	nibiru_knife
I	20620	sabebus
I	20637	aphotic_kukri
I	20677	colada
I	20690	reikiko
I	20699	koboto
I	20701	iris
I	20702	emissary
I	20710	nibiru_blade
I	20739	halachuinic_sword
I	20763	kbiroj
I	20772	voay_sword_-1
I	20778	bereaver
I	20797	skullrender
I	20801	nibiru_tabar
I	20813	emxgha
I	20828	brethren_axe
I	20842	reikiono
I	20846	jokushuono
I	20848	nibiru_chopper
I	20873	bloodbath_axe
I	20887	dacnomania
I	20889	misanthropy
I	20892	deathbane
I	20893	shukuyu's_scythe
I	20895	nibiru_sickle
I	20906	vunetshelo
I	20918	dimmet_scythe
I	20932	habile_mazrak
I	20937	rhomphaia
I	20939	nibiru_lance
I	20949	kumalo
I	20964	ophidian_trident
I	20983	mijin
I	21005	kiji
I	21021	umaru
I	21022	shishio
I	21027	ichigohitofuri
I	21040	shokudaikiri-mitsutada
I	21053	uguisumaru
I	21072	gada
I	21073	izcalli
I	21083	sucellus
I	21084	queller_rod
I	21085	solstice
I	21092	nibiru_cudgel
I	21112	gabaxorea
I	21128	mondaha_cudgel
I	21149	espiritus
I	21150	akademos
I	21151	lathi
I	21152	reikikon
I	21156	nibiru_staff
I	21178	tumafyrig
I	21191	voay_staff_-1
I	21198	soothsayer_staff
I	21199	yaskomo's_pole
I	21215	vijaya_bow
I	21216	nibiru_bow
I	21229	cibitshavore
I	21238	speleogen_bow
I	21273	nibiru_gun
I	21288	surefire_arquebus
I	21377	idaraaja
I	21389	honed_tathlum
I	21390	albin_bane
I	21410	giuoco_grip
I	21411	balarama_grip
I	21413	clemency_grip
I	21414	willpower_grip
I	21415	forefathers'_grip
I	21422	kupayopl
I	21455	alternator
I	21482	compensator
I	21686	zulfiqar
I	21687	takoba
I	21698	bidenhander
I	21746	digirbalag
I	21754	aganoshe
I	21755	hodadenon
I	21804	obschine
I	21854	reienkyo
I	21904	kanaria
I	21905	taka
I	22054	grioavolr
I	22055	oranyan
I	22113	teller
I	22119	wochowsen
I	22134	holliday
I	22195	flanged_grip
I	22196	alber_strap
I	22197	niobid_strap
I	22198	potent_grip
I	22250	seraphic_ampulla
I	22251	grenade_core
I	22252	sapience_orb
I	22262	amar_cluster
I	22263	hydrocera
I	22264	mantoptera_eye
I	22269	barathrum
I	22270	expeditious_pinion
I	22271	pemphredo_tathlum
I	25629	genmei_kabuto
I	25640	odyssean_helm
I	25641	valorous_mask
I	25642	herculean_helm
I	25643	merlinic_hood
I	25644	chironic_hat
I	25653	halitus_helm
I	25654	welkin_crown
I	25655	ipoca_beret
I	25702	reiki_osode
I	25703	uac_jerkin
I	25704	abnoba_kaftan
I	25706	shango_robe
I	25716	odyssean_chestplate
I	25718	herculean_vest
I	25719	merlinic_jubbah
I	25721	vedic_coat
I	25727	passion_jacket
I	25728	zendik_robe
I	25729	vatic_byrnie
I	25730	nzingha_cuirass
I	25731	sayadio's_kaftan
I	25760	mrigavyadha_gloves
I	25761	iktomi_dastanas
I	25840	odyssean_cuisses
I	25841	valorous_hose
I	25842	herculean_trousers
I	25843	merlinic_shalwar
I	25844	chironic_hose
I	25852	darraigner's_brais
I	25853	querkening_brais
I	25854	arjuna_breeches
I	25920	ahosi_leggings
I	26003	baetyl_pendant
I	26004	lissome_necklace
I	26005	carnal_torque
I	26006	decimus_torque
I	26007	bilious_torque
I	26008	agelast_torque
I	26009	yarak_torque
I	26010	acantha_torque
I	26011	maskirova_torque
I	26012	melic_torque
I	26013	henic_torque
I	26014	deceiver's_torque
I	26017	clotharius_torque
I	26018	deino_collar
I	26019	homeric_gorget
I	26160	evanescence_ring
I	26161	shukuyu_ring
I	26170	speaker's_ring
I	26171	rufescent_ring
I	26172	begrudging_ring
I	26173	apate_ring
I	26174	persis_ring
I	26175	hetairoi_ring
I	26240	tantalic_cape
I	26241	scintillating_cape
I	26242	phalangite_mantle
I	26243	perimede_cape
I	26244	agema_cape
I	26320	kobo_obi
I	26321	reiki_yotai
I	26325	refoccilation_stone
I	26326	channeler's_stone
I	26327	asklepian_belt
I	26328	sarissaphoroi_belt
I	26329	luminary_sash
I	26716	highwing_helm
I	26791	eschite_helm
I	26792	despair_helm
I	26794	rawhide_mask
I	26795	pursuer's_beret
I	26796	psycloth_tiara
I	26797	vanya_hood
I	26947	eschite_breastplate
I	26948	despair_mail
I	26949	naga_samue
I	26950	rawhide_vest
I	26953	vanya_robe
I	26963	onca_suit
I	27098	despair_finger_gauntlets
I	27099	naga_tekko
I	27100	rawhide_gloves
I	27102	psycloth_manillas
I	27103	vanya_cuffs
I	27133	kobo_kote
I	27134	kurys_gloves
I	27138	odyssean_gauntlets
I	27139	valorous_mitts
I	27140	herculean_gloves
I	27141	merlinic_dastanas
I	27142	chironic_gloves
I	27143	composer's_mitts
I	27146	bewegt_cuffs
I	27147	redan_gloves
I	27282	eschite_cuisses
I	27283	despair_cuisses
I	27284	naga_hakama
I	27285	rawhide_trousers
I	27286	pursuer's_pants
I	27287	psycloth_lappas
I	27289	doyen_pants
I	27318	jokushu_haidate
I	27319	obatala_subligar
I	27320	selvans_subligar
I	27409	hippomenes_socks
I	27457	eschite_greaves
I	27460	rawhide_boots
I	27461	pursuer's_gaiters
I	27462	psycloth_boots
I	27464	inspirited_boots
I	27489	shukuyu_sune-ate
I	27490	tutyr_sabots
I	27494	odyssean_greaves
I	27495	valorous_greaves
I	27496	herculean_boots
I	27497	merlinic_crackows
I	27498	chironic_slippers
I	27499	composer's_sabots
I	27502	maenadic_gambieras
I	27503	thereoid_greaves
I	27511	dampener's_torque
I	27514	empath_necklace
I	27521	reti_pendant
I	27522	diemer_gorget
I	27523	caro_necklace
I	27524	nodens_gorget
I	27525	jokushu_chain
I	27534	evans_earring
I	27535	halasz_earring
I	27536	assuage_earring
I	27537	ishvara_earring
I	27538	lempo_earring
I	27539	genmei_earring
I	27544	dedition_earring
I	27545	telos_earring
I	27546	thureous_earring
I	27547	dignitary's_earring
I	27552	overbearing_ring
I	27553	resonance_ring
I	27555	warden's_ring
I	27606	disperser's_cape
I	27607	thaumaturge's_cape
I	27611	philidor_mantle
I	27612	sokolski_mantle
I	27613	quarrel_mantle
I	27614	xucau_mantle
I	27615	reiki_cloak
I	27621	relucent_cape
I	27622	impassive_mantle
I	27636	evalach
I	27642	nibiru_shield
I	27645	genmei_shield
I	27658	ate's_mask
I	27659	idi's_mask
I	27660	genta_kabuto
I	27662	neit's_crown
I	27778	bokwus_circlet
I	27783	skormoth_mask
I	27799	idi's_jerkin
I	27800	genta_hara-ate
I	27801	namru's_jubbah
I	27802	neit's_coat
I	27857	respite_cloak
I	27869	xaddi_mail
I	27871	artsieq_jubbah
I	27917	mikinaak_breastplate
I	27918	manibozho_jerkin
I	27919	bokwus_robe
I	27938	ate's_gauntlets
I	27941	namru's_dastanas
I	27942	neit's_cuffs
I	28016	qaaxo_mitaines
I	28057	mikinaak_gauntlets
I	28058	manibozho_gloves
I	28059	bokwus_gloves
I	28081	ate's_flanchard
I	28082	idi's_trousers
I	28084	namru's_shalwar
I	28085	neit's_slops
I	28198	mikinaak_cuisses
I	28199	manibozho_brais
I	28218	ate's_sollerets
I	28219	idi's_ledelsens
I	28221	namru's_crackows
I	28280	sokushitsu_sune-ate
I	28294	xaddi_boots
I	28402	asperity_necklace
I	28408	grunfeld_rope
I	28409	porous_rope
I	28410	sulla_belt
I	28411	yemaya_belt
I	28415	eschan_stone
I	28416	lucidity_sash
I	28417	sinew_belt
I	28431	flax_sash
I	28452	fucho-no-obi
I	28463	zoran's_belt
I	28474	mendicant's_earring
I	28476	calamitous_earring
I	28477	hermetic_earring
I	28507	gwati_earring
I	28520	steelflash_earring
I	28522	dudgeon_earring
I	28523	heartseeker_earring
I	28524	lifestorm_earring
I	28525	psystorm_earring
I	28566	nguruve_ring
I	28582	locus_ring
I	28604	mubvumbamiri_mantle
I	28605	samanisi_cape
I	28642	contriver's_cape
I	28643	refraction_cape
I	28649	rinda_shield
I	28663	steadfast_shield
W	Ab'xzomit	15	0	2490:1.8	6915
W	Abraxas	24	0	842:64.7,843:9.9,4106:0.0	12459
W	Abxzomit	15	0	2490:1.8	6915
W	Abyssdiver	288	1	9084:320,9085:100	5
W	Acrophies	24	0	924:15,930:6.9,1125:1.2	260
W	Adamantoise	77	1	18120:5.6,15649:3.8,18753:2.6,18426:3.2,18851:6.6,17742:4,15733:4.8,18719:4.4,18590:3.7,17956:5,15735:2.9,2488:9.2,18589:3,18944:2.9,15647:5.6,17743:3.5,17744:4.3,18754:4,18720:3.7,15648:5.1,18003:3.5,15734:4.5,18034:3.1,18592:3,18443:1.3,19102:2.6,18492:3.3	1027
W	Addled_Tumor	27	0	849:23.4	291
W	Agloolik	5	0	17306:32.7	4821
W	Air_Elemental	24	0	4106:156.8	118
W	Air_Elemental	25	0	4106:151.3	556
W	Air_Elemental	7	0	4106:153.4	2088
W	Akselloak	5	0	17306:39	77
W	Alastor_Antlion	7	0	15350:100	21
W	Alkonost	15	0	11563:32.7,1294:2.3,1633:2.9,1829:2,4377:2.9,1133:2.7,887:2.3,5152:2,830:1.9,1634:2.6,1740:2.2,4272:2.4,823:2,1311:1.7,1619:1.5,2534:0.1,645:1.8,942:1.9,1997:2.6,739:0.1,1262:0.1,2824:0.0,646:0.1,1258:0.0,1255:0.0,1260:0.0,1257:0.0	2911
W	Alpluachra	288	1	9084:61.5,9085:266.7,9086:30.8,28477:20.5	39
W	Alraune	4	0	4368:24,4369:5.7	1203
W	Amaltheia	24	0	874:102.1,531:102.1,859:224.3,895:76	379
W	Amanita	77	1	2488:31.6,4373:13.5,4374:21.6,4375:7.4	1786
W	Ambusher_Antlion	7	0	14467:100	3
W	Amemet	77	1	4362:10.3,852:8.2,2488:32.2,926:19.1	1541
W	Amoebic_Nodule	11	0	637:51.7	29
W	Amymone	289	1	8777:18.6,9084:154.7,9085:371.6,21698:12.7,21482:10.7,20598:13.6,20892:16.6,9086:23.7,9118:14.8,9120:12.4,8775:14.5	338
W	Ancient_Bomb	11	0	1669:170.7,1062:7.9	331
W	Ancient_Goobbue	77	1	919:18.7,1237:13.3,2488:30	1056
W	Ancient_Weapon	127	1	4106:0.1	651
W	Angrboda	288	1	28416:14.7,9084:131.4,9085:324.1,26948:32.5,27285:31.9,26797:26.7	191
W	Aqueduct_Spider	27	0	2198:24.4,4107:0.0	29170
W	Arachne	77	1	2488:28.6,838:12.7	1642
W	Arch_Corse	7	0	1740:36.9,1639:8.3,1614:16.9	2992
W	Archaic_Chariot	76	1	5381:11.2,5370:11.6,5369:11.5,5366:11.2,5368:11,5378:10.8,5383:11.5,5376:11.4,5372:11.2,5377:11.3,5375:11.5,5365:11.3,5373:11.5,5367:11.3,5371:11,5374:11.1,5379:11.6,5382:11,5384:11.3,2378:5.8,5380:10.9,2488:62.6	20095
W	Archaic_Chest	9	0	1693:39.8	113
W	Archaic_Rampart	75	1	2488:116.1,3882:0.0,3883:0.0	42980
W	Arimaspi	15	0	11743:32.7,823:2,1740:2.3,1133:1.9,4377:2.7,942:2.1,1294:2,935:1.9,1634:2.1,921:6.1,887:2.7,1633:3.3,1311:1.8,1260:0.2,830:2.3,557:0.5,1255:0.2,1829:1.4,1262:0.1,5152:2.1,1997:2.3,4272:2.5,645:1.5,1256:0.2,1257:0.2,836:0.2,1258:0.4,1841:0.1,1312:0.0,739:0.4,646:0.0,1259:0.1,2534:0.2,2824:0.3,1261:0.1,729:0.0	2444
W	Aroma_Fly	196	1	18252:7.7	13
W	Aroma_Leech	193	1	18252:8.3,18251:8.3,18249:8.3	12
W	Ascended_Beetle	291	1	9210:95.2,6487:74.1,6488:68.1,9212:80.1,9211:82.9,9214:52.6,6486:76.5	251
W	Ascended_Chapuli	291	1	9210:107,6487:71.4,6488:73.1,9211:88.2,6486:86.8,9212:82.4,9214:61.3	357
W	Ascended_Chigoe	291	1	9211:60.5,6486:78.9,6488:47.4,9210:94.7,9214:44.7,9212:102.6,6487:65.8	38
W	Ascended_Cyhiraeth	291	1	6488:89.3,9210:94.6,9211:92.9,9215:62.5,9212:85.7,6487:58.9,6486:83.9	56
W	Ascended_Faaz	291	1	6488:67.5,9212:85.1,9210:107.4,9211:77.5,9214:53.4,6486:81.1,6487:62.5	907
W	Ascended_Gefyrst	291	1	9210:100,9212:200,6486:100,9215:100	1
W	Ascended_Hippogryph	291	1	9216:64.4,9211:83,9212:84.2,6486:76.7,6488:52.2,9210:111.1,6487:51.4	253
W	Ascended_Lucani	291	1	9210:102.7,9211:80.8,6486:78.1,9216:57.5,6487:79.5,9212:82.2,6488:72.6	73
W	Ascended_Luckybug	291	1	9210:95,6486:81.2,9215:50.5,6488:52.5,9211:90.1,9212:78.2,6487:65.3	101
W	Ascended_Mantis	291	1	9216:58.8,9211:75.1,9212:83.3,6487:60.4,6488:65.7,9210:109.8,6486:89.8	245
W	Ascended_Mosquito	291	1	9210:99.3,9212:87.3,6487:67.1,9211:82.1,6488:67.5,9215:58.1,6486:86.5	1093
W	Ascended_Naraka	291	1	9210:137.5,9212:81.2,9214:81.2,6487:87.5,6486:87.5,9211:75,6488:37.5	16
W	Ascended_Panopt	291	1	6488:62.3,9210:109.8,9212:79.2,9215:64.5,6486:88,9211:74.3,6487:67.8	183
W	Ascended_Poroggo	291	1	9216:61.4,9211:91.2,9212:84.2,6486:64.9,6487:46.5,6488:43,9210:101.8	114
W	Ascended_Porxie	291	1	6488:65.8,9210:112.7,9212:82.3,9214:57.5,6486:95.4,9211:80.3,6487:61.3	395
W	Ascended_Tiger	291	1	6488:62.8,9216:62.8,9210:97.3,9211:79.2,9212:91.3,6487:75.4,6486:95.1	183
W	Ascended_Ungeweder	291	1	6488:100,9210:133.3,9212:133.3,9216:33.3,6486:66.7,6487:33.3,9211:33.3	3
W	Ash_Dragon	77	1	2488:36.1,867:12,903:23.2,4486:1.2	1121
W	Ashmaker_Gotblut	142	1	17413:93.3,13729:10.9	165
W	Ashmaker_Gotblut	85	1	15760:35.3	34
W	Ashtaerh_The_Gallvexed	15	0	1634:8.3,887:5.6,11560:22.2,823:2.8,942:2.8,1633:2.8,1133:2.8,4377:2.8,1997:2.8,1311:2.8,1294:2.8	36
W	Asida	289	1	9084:129.9,9085:343.3,8774:28.3,21411:26,10774:26.8,8766:26.8	127
W	Atomic_Cluster	24	0	1667:100.8,17305:7.5,1630:12.5	120
W	Atomic_Cluster	25	0	1667:100,1630:36,17305:8	25
W	Attohwa_Coeurl	7	0	927:31.3,863:9,4377:15.9	521
W	Avalanche	9	0	17306:41.4	99
W	Bakka	15	0	11593:12.7,2938:146.8,16654:44.2,645:2.3,1634:2.2,4272:2.4,942:1.6,823:2.3,1133:1.7,830:1.8,1311:2.5,1259:0.2,1294:2.5,5152:2.2,1997:2.4,1829:1.8,1633:2.3,1740:2.1,2824:0.2,4377:1.5,887:2.1,1258:0.1,1256:0.1,2534:0.1,1841:0.2,646:0.1,2490:0.2,739:0.1,1257:0.1,1262:0.1	1886
W	Balaur	15	0	2943:146.4,13000:47.1,5152:2.7,645:1.7,11591:16,823:1.9,942:2.1,887:2.7,1133:1.9,4377:2.4,1997:1.9,1633:2.7,4272:2.3,1294:1.5,1311:1.7,1829:1.7,1124:0.9,1634:2.5,830:1.5,866:0.5,2824:0.1,1740:1.7,1122:0.5,1257:0.0,1841:0.0,836:0.0,1258:0.0,2534:0.1,1256:0.0,646:0.0	2801
W	Bane_Lizard	7	0	926:39.3,4362:7.1,852:7.1	28
W	Barbastelle	77	1	2488:30.7,891:14.8,922:21.3,924:1.3	1898
W	Bashmu	291	1	22054:31,6488:213.3,6486:84.7,26328:41.4,9210:63.1,9211:35,9212:157.1,21754:35.5,6487:52.7	203
W	Battlechoir_Gitchfotch	185	1	1452:42.7	754
W	Battrap	2	0	1617:8.3	444
W	Beady_Beetle	2	0	846:33.4,894:9.5	737
W	Behemoth	77	1	18003:4.4,15734:4.1,18492:4.7,15649:6,15735:4.7,17743:3,15647:5.8,18720:3.1,19102:3.3,2488:10.8,17744:3.5,18590:2.9,18443:3.9,18851:4.8,15733:5,18944:3.9,17742:4.7,18034:5.2,18120:4,18426:2.9,18753:4.7,18589:4.2,15648:3.2,18754:3.1,18719:4.1,17956:2.8,18592:1.8	1053
W	Belphegor	291	1	6487:167,9211:128.1,9212:50.1,6486:39.4,26327:26.7,9210:28.4,27496:33.4,25840:42.9,6488:57.6	587
W	Berserkr	78	1	5415:15.6	37533
W	BiGho_Headtaker	147	1	17230:89.9,16720:13	69
W	Bia	289	1	8776:45.1,9084:138,9085:369,9107:36.6,27521:15.5,21390:21.1	71
W	Bifrons	7	0	928:103.8,17316:35.5	366
W	Big_Jaw	27	0	1888:32.1,868:15.2	567
W	Bigclaw	25	0	881:17.9,4400:36.1,1888:8.4,1193:2.6	1607
W	Bight_Rarab	4	0	4358:25.3,856:13.9	1381
W	Birdtrap	2	0	1617:6.2	22609
W	Black_Coney	5	0	4358:46.2,17212:11.5	26
W	Blightdella	272	1	924:51.8,2957:13.7	3553
W	Blind_Crab	11	0	4400:5.4,936:12.2	74
W	Bloodeye_Vileberry	15	0	3211:10.4,1119:10.4,1162:5.1,11516:100.6,3213:53.9,739:0.8,12921:59,13001:17,1258:1.9,1257:1.5,836:1.5,1469:0.4,646:1.5,1259:1.7,1255:1.1,1443:1.1,2824:0.8,1841:1.1,2534:0.4,1262:0.8,2359:0.2,1261:1.5,1256:1.9,1260:1.7,1312:0.4,4486:0.2,729:1.1,685:0.2	471
W	Bloodguzzler	15	0	887:3.3,830:2.3,16059:33.5,1740:1.7,1311:2,1633:4.1,1634:2.6,942:3.3,1997:3.1,4377:2,1829:2.4,1294:1.7,5152:2.7,1133:2.2,645:2,823:2.3,4272:1.8,1271:0.2,1260:0.1	1209
W	Bloodmoon_Umbril	270	1	3935:47,3917:10.5,2957:5.2	794
W	Bloodsucker	167	1	924:2.7,930:1.3,13302:0.0,1271:0.1,1125:0.2,4109:0.0	663019
W	Blubber_Eyes	9	0	939:8,914:42.7,1064:8	75
W	Bombadeel	15	0	11740:30.3,830:4.6,1133:2.8,1997:1.8,645:5.5,887:3.7,4272:7.3,1633:0.9,4377:3.7,1740:1.8,1294:2.8,1634:1.8,1311:0.9,823:0.9,5152:0.9,1829:1.8	109
W	Bonnacon	5	0	1628:47.4,15323:28,5152:63.2,18052:13.3	511
W	Boroka	77	1	1690:11.3,2488:31.7,1619:6.1	1849
W	Bothersome_Chapuli	260	1	3941:13.6,3932:8.1	675
W	Brontotaur	5	0	1620:3.4,1621:1.4	1989
W	BuGhi_Howlblade	143	1	12340:92.9,13071:7.1	14
W	Bucca	288	1	9084:67.5,9085:265,9086:22.5,28477:37.5	40
W	Buffalo	5	0	5152:21.8,5703:46.7,1628:3.7	38993
W	Bugard	24	0	1640:28.4,1622:1.8	2148
W	Bugard	25	0	1640:34.3,1680:7.7,1622:2	804
W	Bugbear_Bondman	11	0	1624:7.5,1062:8,1650:32,1654:2.1	26486
W	Bugbear_Deathsman	12	0	1650:21.4,1624:9.7,1781:14.3,1063:10,1654:3.2,4108:0.1	649
W	Bugbear_Matman	12	0	1650:33.3,15349:33.3,1624:33.3,1781:33.3	3
W	Bugbear_Muscleman	11	0	2827:18.9	541
W	Bugbear_Servingman	11	0	1650:42.8,1624:9.8,1654:3.2	3653
W	Bugbear_Strongman	11	0	15369:32,1624:7.5,14334:16.2	2459
W	Bugbear_Trashman	12	0	1624:8.4,1650:34.6,1654:2.5,1781:12.7	2621
W	Bugbear_Watchman	12	0	1781:22.5,1654:8.1,1063:6.4,1650:16.6,1624:2.4	1389
W	Bulldog_Bats	2	0	891:20,922:30	10
W	Bune	77	1	2488:33.3,1122:10.8,1124:6.3	994
W	Burrow_Antlion	7	0	1616:11.8,1649:23.5	17
W	Byakko	289	1	9130:36.3,9084:113.4,27525:18.4,9086:111.4,9085:315.4,20846:22.4,27318:15.4	201
W	Byakko	77	1	2488:35.3	323
W	Calydontis	267	1	6252:49.7,6181:14.5,3974:501.8,3975:113.9,6182:11.6,4060:15.1,4061:17.5,28016:6.1,4059:24.2,6180:19.7,28566:13.1,28294:5.8	656
W	Camazotz	9	0	922:35.1,891:14.5,1782:5.7,1064:5.3,930:1.1	262
W	Camelopard	4	0	4359:47,2123:21.1,893:10,4107:0.0	3821
W	Canal_Bats	27	0	922:36.4,924:10.2,891:15.3,930:1.7	118
W	Carthi	123	1	4108:0.1	679
W	Catoblepas	4	0	4359:48.8,2123:20.6,893:10.1,4107:0.0	6629
W	Cave_Antlion	7	0	1864:36.1,1616:17.3,1649:35	3671
W	Cerberus	75	1	27659:10.1,28221:11.6,28084:5.7,27800:2.7,27938:7.2,27658:13.4,28218:17.5,27941:13.3,27662:19.6,5736:11.3,27942:9.1,28081:3.5,28219:9.1,28085:2.8,27802:1.5,27799:1.9,2488:0.0	21367
W	Cerberus	77	1	17956:5.1,18003:12.1,17742:7.8,18720:8,18754:6.9,14568:1.5,18753:15.9,18443:11.5,16106:10.6,17744:8.3,18851:16,18719:7.1,16107:8.2,17743:11.1,18120:8.7,16108:8,19102:7.1,18492:7.7,18944:6.4,18034:14.2,18590:6.9,2488:2.5,14569:1.2,14570:1.0,18589:5.3,14984:0.9,18426:6.4,18592:9.1,14983:1.2,14985:1.0	5050
W	Cerebrator	16	0	1756:101.1,1720:112.6	571
W	Charybdis	77	1	2488:33,4484:6.4,888:19.6	1062
W	Chasm_Lizard	7	0	926:30,4362:7,852:4	100
W	Cherti	267	1	6181:15.9,3974:506.7,3975:114,6180:18.8,6255:60.2,4061:16.1,20763:7.9,6182:14.1,21422:5.9,4059:21.4,4060:17.2,21112:5,21229:5.8	908
W	Chigoe	78	1	5415:13.9	2723
W	Chocoboleech	77	1	2488:32.7,930:6.5,924:14	2795
W	Citipati	7	0	1614:44.4,15374:44.4,18001:3.7	27
W	Clingy_Clare	15	0	1997:1.4,11561:31.8,1740:2,1311:2.9,830:1.8,823:2.2,1829:1.6,4377:2.5,4272:1.6,1133:1.8,942:1.8,1633:3.2,836:0.2,5152:1.8,837:1.8,1261:0.2,887:3.2,920:2.3,1258:0.2,1262:0.2,1294:2.7,1634:2.5,645:1.3,1260:0.2,729:0.2,1841:0.2	557
W	Clipper	2	0	4400:4,936:12	25
W	Clipper	24	0	4400:27.8,936:8.3,881:2.8	36
W	Clipper	25	0	936:40,4400:40	15
W	Clot	3	0	1633:7.5	599
W	Cluster	24	0	1667:103,17305:12.1,1630:9.1	33
W	Coastal_Opo-Opo	4	0	17296:23.8,4468:12.7,5187:6.7,4412:1.8	4296
W	Coastal_Opo-opo	4	0	17296:23.8,4468:12.7,5187:6.7,4412:1.8	4296
W	Colorful_Leshy	24	0	14804:48.6,700:26,702:14.1,701:52,703:5.1	177
W	Colossal_Calamari	3	0	888:26.4,4484:1.9	367
W	Conflagrant_Eruca	269	1	4357:48.4,839:20,816:9.3,2957:2.1	10913
W	Coralline_Uragnite	4	0	1618:7.4,888:26.5,1889:14.9	9629
W	Corse	7	0	880:33.9,1740:20.9,1614:8.8,1639:1.9,4111:0.4	513
W	Coveter	20	0	1757:96.9,1722:130.9	350
W	Cowll_Hippogryph	273	1	28280:29.1,1262:0.9,5078:2.3,4923:2.5,685:5.5,5056:2.1,4486:4.1,26716:15.6,5085:2,4614:1.5,4691:1.8,1469:5.3,4919:2.5,4917:1.2,6092:1.5,1257:1.3,6101:3.6,6059:1.2,4660:2.1,4996:1.4,2408:1.4,5079:1.8,2359:3.7,4863:1,2496:0.2,5099:1.2,4982:2.3,5093:1.8,2534:0.8,2824:0.9,4892:1.8,4690:2.9,6094:4.3,692:3.5,6060:1,1256:1.7,4706:1.8,5054:1.6,5059:2.2,5001:1.3,740:2.6,4771:1.3,4756:1.7,4893:1.9,756:2.9,778:0.7,4856:1.9,1255:1.2,4707:1.3,4969:1.2,1841:0.9,2188:1.2,4849:1.3,5100:2.8,5097:1.5,4925:1.7,4921:0.7,6091:1.2,777:0.7,4766:1.6,6097:1.5,6093:2.1,4967:1.3,4781:1.4,4927:2.1,5090:1,729:1.2,6061:1.2,4991:1.7,5006:1.1,4850:1.0,2189:0.9,4890:1.4,781:0.4,4761:1.9,4965:1.9,779:0.6,1258:2.1,5057:1.7,1312:0.6,5096:1.7,2198:2,4895:0.9,836:0.7,5089:1.3,739:1.0,780:0.7,5092:1.1,4655:1.8,1260:1.4,767:0.7,646:1.2,1259:1.1,1261:1,783:0.5,4966:1.4,782:0.3	1817
W	Craver	20	0	1610:2.5,1722:7,1687:19.3,1608:2.5,1689:20.9,1612:2.6,1613:2.4,1606:2.6,1607:2.2,1611:2.8,1609:2.1	5895
W	Craver	22	0	1689:14.1,1687:14.7,1607:2,1723:6.3,1613:1.8,1609:1.7,1606:1.3,1610:1.8,1608:1.3,1611:2.3,1612:1.7	1582
W	Crimson_Eruca	63	1	4357:4.4,839:2.4,816:1.2	24332
W	Crimson_Knight_Crab	24	0	1888:6.9,4400:43.1,881:27.5	160
W	Crimson_Knight_Crab	25	0	4400:47.6,881:17.3,1888:9.2	185
W	Crom_Dubh	291	1	6488:33.3,9211:43.1,9212:33.3,6486:162.3,26326:28.7,27138:41.5,9210:130.6,6487:62.6,25843:28.7	369
W	Croque-Mitaine	90	1	2821:15.3,2816:11.9	385
W	Cryptonberry_Cutter	9	0	1119:31.2,4171:17.3,4962:2,17303:4,4956:1.0,1064:5.4	202
W	Cryptonberry_Harrier	9	0	1119:34.6,4171:15.4,1064:7.1,4901:2.6	156
W	Cryptonberry_Occultist	15	0	1119:42.1,1162:14.2,1443:3.7,2490:2	34824
W	Cryptonberry_Plaguer	9	0	1119:44.6,4171:18.1,1728:6.4,1064:3.6	392
W	Cryptonberry_Stalker	9	0	1728:14.8,1119:31.1,1064:4.1,724:10.4,4171:2.2	270
W	Cunnast	288	1	26953:20.7,9084:150,9085:307.9,27460:22.6,27098:35.4,21414:23.2	164
W	Cutlass_Scorpion	7	0	897:30.8,896:16.3,1473:8.4,4107:0.0	4808
W	Cutter	11	0	936:23.2,4400:8.9	56
W	Cutter	3	0	936:28.4,881:5.8,4400:9.4	278
W	Cwn_Annwn	5	0	1725:16.4,858:7.8,940:2.3	3216
W	Cwn_Cyrff	77	1	2488:32.3,858:12.1,940:6.2	1796
W	Cyclopean_Conch	3	0	1618:16.7	6
W	DaDha_Hundredmask	147	1	16754:93.6,16819:12.8	47
W	Dagourmarche	134	1	1560:37.1,1567:29.9,1563:33.9	929
W	Dapifer_Imp	15	0	2163:24.3,2490:1.6	17089
W	Dark_Bats	11	0	922:32.6,891:17.9,924:9.4,930:3.2	435
W	Dark_Elemental	24	0	4111:153.3	15
W	Dark_Elemental	25	0	4111:157.1	42
W	Dark_Elemental	27	0	4111:146.2	52
W	Dark_Elemental	78	1	5415:15.7	2931
W	Dark_Elemental	9	0	4111:161.1,1064:1.4	72
W	Dazzling_Dolores	291	1	6487:62.7,9210:135,25643:33.2,6486:168.9,9211:42.2,6488:33.9,22197:19.7,9212:29.5,27494:39.1	386
W	Death_Jacket	24	0	912:32,4370:19.2,846:6.9,925:2.1	829
W	Death_Jacket	25	0	912:20.2,4370:16,846:8.4,925:1	287
W	Death_from_Above	77	1	2488:31.1,912:20.7,4370:11.3,846:8.2,925:1.3	1811
W	Deep_Eye	15	0	935:2.4,2913:13.4,557:8.1	21256
W	Defoliate_Leshy	24	0	700:31.1,701:44.6,14805:47.3,702:16.2,703:8.1	74
W	Demonic_Millstone	9	0	954:66.7	24
W	Demonic_Tiphia	77	1	2488:30.7,912:19.7,4370:11.2,846:7.4,925:1.1	1786
W	Depths_Digester	15	0	11417:39.8,1740:1.8,14041:9.4,645:2,1634:2.5,830:1.9,1294:1.7,1633:3.4,4377:2.1,823:2.3,4272:1.5,2490:0.5,887:2.1,1260:0.2,1311:1.7,1133:1.5,5152:1.5,1997:2.1,942:2.3,2534:0.1,1829:1.3,739:0.1,2824:0.2,1256:0.1,836:0.1,1262:0.1,1261:0.2	1505
W	Desmodont	77	1	2488:32.9,891:13.2,922:19.7,924:1.1	2923
W	Deviator	22	0	1723:184.1,1759:38.6	44
W	Diamond_Daig	77	1	2488:33.1,846:20.2,894:6.5,889:11.6	1800
W	Diatryma	25	0	5209:30.3,842:16.2,843:7.6	44240
W	Digger_Wasp	2	0	846:18.7,925:3.8	315
W	Dire_Bat	12	0	922:28.8,891:10,924:7.5,930:1.2	80
W	Dire_Bat	9	0	891:17.6,922:32.9,1782:4.3,930:2.3	1663
W	Diremite_Assaulter	9	0	1694:34.9,1782:49.3,1626:17.3	2820
W	Diremite_Dominator	9	0	1782:26.6,1694:42.9,1626:21.1	473
W	Diremite_Stalker	9	0	1782:24.9,1700:52.5,1694:24.6,1626:11.5	3157
W	Diremite	27	0	1700:21.8,1626:3.6	9666
W	Diremite	9	0	2013:99.3,1782:25,1694:18.5,1626:8.6	4456
W	Divagating_Jagil	262	1	3974:498.1,28522:14.2,3975:112.4,6033:35,27917:5.5,4061:15.6,4059:22.2,6181:5.1,4060:16,6180:6.2,6182:5.1	1887
W	Diving_Beetle	2	0	846:29.4,894:8.6	1294
W	Doom_Mage	5	0	880:36,940:15.6,4759:5.8	378
W	Doom_Scorpion	7	0	897:25.2,896:14	242
W	Doom_Soldier	5	0	880:26.5,4877:1.8,4878:1.6,4876:0.8	487
W	Doppelganger_Dio	77	1	2488:31.7,940:20.9	2899
W	Doppelganger_Gog	77	1	940:20.2,2488:30.6	1901
W	Dosetsu_Tree	77	1	2488:33,923:20.2,918:11.9,4448:6.4,701:0.7,700:0.3,703:0.1	1833
W	Dread_Demon	5	0	886:11.1,902:13.5,4783:5.2	252
W	Drexerion_the_Condemned	77	1	2488:32.4,940:22.9	1620
W	Dreyruk	1	0	1771:100,10598:100	1
W	Dreyruk	12	0	4145:100,18829:100,10598:100	1
W	Duendes'_Amoroso	27	0	940:2.3	256
W	Duke_Decapod	77	1	881:12.8,2488:33.2,4400:19.4,1193:1.3	1724
W	Duke_Vepar	289	1	28411:19.7,9084:127.8,9085:341.9,9086:125.8,27319:17.2,8783:19.2,9106:17.2,8768:22.7,9130:45.5,20518:16.7,9126:16.2,25706:13.1	198
W	Dybbuk	15	0	2490:1.5	13347
W	EaTho_Cruelheart	92	1	2505:9.1,15818:21.2,2504:12.1	33
W	Earth_Elemental	11	0	4107:159.9,1062:6.2	292
W	Earth_Elemental	12	0	4107:165.6	32
W	Earth_Elemental	7	0	4107:157.9	1016
W	Eccentric_Eve	15	0	11513:100.8,12997:74.3,14887:31.1,3210:60.2,2824:1.3,3213:19.2,920:11.6,1256:1.5,1258:2,837:8.4,685:0.7,836:1.7,646:1.5,1261:1.2,1260:1.3,1257:1.9,1255:1.6,1262:0.9,739:1.8,729:0.9,4486:1.1,1259:0.7,1469:0.8,2534:1,1841:1.0,2359:1,1312:1.3	1978
W	Edacious_Opo-opo	77	1	2488:33.8,4468:13.3,17296:19.9,4432:7.2	1955
W	Eft	4	0	1623:6.6,1741:1.5,4362:13.4	32909
W	Elel	77	1	2488:29.7,1639:11.1,1614:21.3	1717
W	Emergent_Elm	77	1	18592:2,18034:2.8,18754:2.2,18851:4.1,18753:1.8,17743:2.4,18003:3.2,17742:2.6,18590:2.1,18492:3.2,701:3.3,18443:1.9,700:2.9,18120:2,17956:1.3,18719:2.6,18589:2.3,19102:1.1,18720:0.8,703:0.8,18944:2.1,17744:2.4,18426:2.2,702:2.1	1727
W	Emputa	289	1	27536:37.1,9085:334,9084:127.8,9127:32,10773:36.1	97
W	Ephemeral_Clionid	15	0	2890:7,2888:1.7	33948
W	Ephemeral_Limule	15	0	2889:6.6,2888:1.6	23261
W	Erinys	291	1	25761:53.3,9130:106.7,6486:280,6487:206.7,6488:193.3,21755:73.3,22119:26.7,25731:60	15
W	Erupting_Geyser	269	1	853:0.4	1942
W	Esbat	5	0	922:30.3,891:15.3,924:7.1,930:2	3063
W	Eseuvhi	215	1	19192:54.9,4387:6.7,737:2.4,887:2.6,4377:4,745:3.2,902:2.8,746:2,898:3.8,5455:2.8,654:4.2,11622:12,2703:0.1,738:2.7,5564:0.3,2951:3,1740:2.4,678:1.9,4272:1.6,658:0.9,1303:0.2,1305:0.1,1304:0.1,723:0.1,836:0.1,1302:0.0,1300:0.1,655:0.1,1469:0.0,1299:0.1,1312:0.1,729:0.1,1301:0.0,1306:0.1	5271
W	Fachan	5	0	921:37.8,557:18.5,935:8.7	744
W	Faded_Craklaw	262	1	3974:506.4,3975:119.8,27778:6.4,6031:49.2,28525:10.8,28058:4.8,4059:22.1,4061:16.6,4060:17.4,6180:8.2,6181:4.9,6182:4.6	673
W	Fafnir	77	1	18592:2.8,18590:3.3,15647:4,18589:3.5,15735:2.6,17956:3.8,17744:3.9,18851:4.2,2488:9.5,18754:3.3,18426:3,15733:5,15648:4.2,17742:5.7,19102:3.3,18719:3.7,18003:3.8,18492:4.4,18720:2.7,15649:4.5,15734:4.7,18034:4.2,18120:3.1,18944:2.5,17743:2,18753:4.2,18443:2.4	1093
W	Father_Frost	5	0	15507:51,17306:58.8	51
W	Fatty_Pugil	3	0	868:17.8,4484:9.1	287
W	Fear_Gorta	15	0	942:2.9,11527:25.7,4377:2.9,1829:4.4,823:2.5,1294:1.9,5152:2.5,4272:1.9,1740:1.9,830:0.9,1634:3.8,1633:1.6,887:2.2,940:0.9,529:0.9,1311:1.3,645:1.3,1997:0.3,1133:0.9,739:0.3	315
W	Fishtrap	1	0	1727:20	5
W	Fishtrap	2	0	1727:21.4,1617:7.1	14
W	Fistule	15	0	11518:85.1,2931:161.4,3210:61.3,3213:60.8,17808:11.6,11522:55.6,1256:1.6,739:1.6,1633:11.8,685:1.7,646:1,1258:2.2,836:1.1,1469:1.2,1261:1.3,1262:1.5,2824:1.5,1841:1.3,4486:1.2,2359:1.3,1312:1.3,1255:1.6,2534:1.2,1260:1.3,1257:1.6,1259:1.3,729:1.2	12597
W	Flammeri	62	1	19279:20	5
W	Flesh_Eater	7	0	768:25.9,640:16.8,1654:7.2	1056
W	Flockbock	24	0	2836:20.2,4107:0.3	297
W	Flux_Flan	75	1	5372:73.5,5380:2.9,5376:20.6,5368:2.9,5382:2.9,5383:8.8,5370:91.2,5369:2.9,5374:61.8,5373:61.8,5365:32.4,5377:2.9,5375:67.6,5378:2.9,5367:61.8,5384:5.9,5366:58.8	34
W	Flytrap	1	0	1617:6.9	159
W	Flytrap	2	0	1617:7.1	364
W	Fomor_Bard	24	0	940:1.8,1843:12.5	56
W	Fomor_Bard	25	0	1843:2.8,940:4.2	71
W	Fomor_Bard	27	0	1660:7.9,15381:29.1,940:1.3	1195
W	Fomor_Beastmaster	24	0	940:0.8	241
W	Fomor_Beastmaster	27	0	15388:31.5,1660:8.6,940:1.1	476
W	Fomor_Black_Mage	24	0	940:13.8	29
W	Fomor_Black_Mage	27	0	15375:29.6,940:2.6	1049
W	Fomor_Dark_Knight	24	0	1698:5.6,940:5.6	90
W	Fomor_Dark_Knight	25	0	940:4.2	24
W	Fomor_Dark_Knight	27	0	15383:26.5,1660:6.7,940:1.9	1247
W	Fomor_Dragoon	25	0	940:1.6	63
W	Fomor_Dragoon	27	0	15379:29.4,940:2.1,1660:7.6,4111:0.1	1357
W	Fomor_Monk	24	0	1698:11,940:3.7	163
W	Fomor_Monk	27	0	940:2,1660:15.5,15385:24.9	1628
W	Fomor_Ninja	24	0	940:1.6	122
W	Fomor_Ninja	25	0	940:3.6	28
W	Fomor_Ninja	27	0	15376:27.4,1660:6.6,1738:35,940:2.3	2371
W	Fomor_Paladin	24	0	1698:6.2,1843:6.2	32
W	Fomor_Paladin	25	0	1843:5,940:1.2	80
W	Fomor_Ranger	24	0	940:0.6	158
W	Fomor_Ranger	27	0	1739:29.8,1660:6.2,15380:5.5,940:2.5	1552
W	Fomor_Red_Mage	24	0	1843:9.5,940:2.1	95
W	Fomor_Red_Mage	25	0	940:1.5,1843:4.5	66
W	Fomor_Red_Mage	27	0	15382:33,1660:8.6,940:2.3	442
W	Fomor_Samurai	24	0	1698:10.7,940:0.8	131
W	Fomor_Samurai	27	0	15378:29.7,1738:34.6,1660:5.8,940:2.9	1389
W	Fomor_Summoner	24	0	940:1.7	230
W	Fomor_Summoner	25	0	940:4.8	21
W	Fomor_Summoner	27	0	15384:34.1,1660:4.3,940:2.9	586
W	Fomor_Thief	24	0	940:0.7	140
W	Fomor_Thief	25	0	940:1.9	53
W	Fomor_Thief	27	0	1739:40.9,1660:6.6,15377:29.1,940:3,4111:0.1	981
W	Fomor_Warrior	24	0	940:1.7,1698:7.3	234
W	Fomor_Warrior	25	0	940:10.3	29
W	Fomor_Warrior	27	0	1660:7.7,940:2.2	865
W	Forest_Tiger	2	0	861:17.3,884:31.4	191
W	Fosse_Pugil	2	0	868:13.2	144
W	Foul_Meat	27	0	849:20.9	425
W	Fraelissa	77	1	18754:2.4,18719:4.9,17742:3.5,18443:1,701:4.2,18851:2.8,18003:2.8,19102:2.1,18426:2.8,18120:2.8,18753:1,18492:1.7,18589:2.8,18034:1.4,17956:1.4,702:2.1,18592:1.4,18720:2.8,17744:1.4,18590:0.7,18944:1,17743:1.4,700:1.7,703:0.3	287
W	Frost_Flambeau	5	0	2820:17.3,2819:22.2	185
W	Frost_Lizard	9	0	1692:25.5,4362:13.3,852:6.5	664
W	Fulvous_Bats	270	1	922:50.5,924:9.1,891:22.4,2957:7.7	1729
W	Furious_Arundmite	268	1	6101:3.9,4707:1.3,4614:2,5059:2.2,1260:1.5,28431:30.3,27857:15.9,685:5.5,836:1.0,5079:1.7,4690:3.1,4919:2.2,5099:1.6,756:3.1,5092:1.3,4925:1.6,4856:2.2,4849:1.1,4486:4.4,4655:2.1,4660:2.1,4966:1.6,5090:1.7,782:0.5,5057:1.7,4691:2.5,6092:2,4761:1.8,4863:1,5056:2,4781:1.8,4892:1.9,692:3.4,1469:4.1,5085:1.9,4756:1.2,6061:1.6,4890:1.2,4766:1.4,1255:1.1,6094:4.6,5006:1.5,4967:1.4,5097:1.8,740:2.4,1258:1.5,4923:1.7,2359:4.2,5089:1.8,783:0.3,2408:1.5,6097:1.8,729:1.3,4921:1.3,4991:1.8,2198:2.2,1257:1.6,4917:1,4895:1.3,778:0.4,1256:1.1,1259:0.8,4969:1.7,4706:2,5078:1.6,780:0.4,5093:1.6,6093:2,6059:0.9,4982:2.2,4996:1.3,1261:1.3,767:0.6,5100:2.3,4927:1.5,5054:0.2,5096:1.4,2496:0.3,1262:0.8,4850:1.2,6060:1.3,781:0.7,739:1.3,4771:1.6,2824:1.2,4893:1.9,2188:0.9,2189:0.5,4965:1.5,777:0.5,1841:0.8,5001:1.8,6091:1.1,2534:1,646:0.8,1312:0.7,779:0.4	4454
W	GaBhu_Unvanquished	147	1	16821:96.4,13841:10.7	56
W	Gajasimha	291	1	20505:32,9210:188,9211:46,6486:264,6487:80,26174:38,6488:44,9212:36,21804:20,22113:22	50
W	Gallinipper	7	0	846:11.9,1683:7.3,4106:0.1	1016
W	Gangly_Gean	15	0	11524:39.7,1997:2,1294:1.9,11598:9.7,4272:1.8,1133:1.6,4377:1.9,830:1.9,5152:1.9,823:1.4,1633:2.8,887:2.1,1634:2.1,942:1.5,1740:1.7,1311:1.5,1829:1.1,645:1.9,918:0.9,1261:0.1,1260:0.0,739:0.0,1255:0.0,2534:0.0,1262:0.0,729:0.0,1256:0.0,646:0.0	4935
W	Gargoyle	9	0	914:0.8,1165:0.4,1064:0.0	8019
W	Gazer	9	0	914:48.5,939:12	660
W	Genbu	289	1	9130:36.9,9084:105,27645:30.5,9086:88.7,9085:249.6,27539:18.4,25629:22.7	141
W	Genbu	77	1	2488:31.1	334
W	Gestalt	288	1	26792:33.6,9084:145.9,9085:319.2,27100:29.5,27606:24,27462:21.2	146
W	Geush_Urvan	5	0	15465:100	4
W	Ghillie_Dhu	77	1	575:13.9,953:21.2,573:6.5,2488:32.3	2749
W	Ghost_Crab	11	0	936:102.3,4400:62.8,881:27.9	43
W	Ghost_Crab	3	0	936:108.7,4400:54.3,881:30.4	46
W	Ghost_Crab	4	0	936:103.3,4400:34.4,881:34.4	61
W	Ghoul	2	0	940:16.7,880:25	24
W	Giant_Buffalo	5	0	5703:46.5,5152:3.6,1628:1.4,1615:0.8,4105:0.0	4416
W	Giant_Pugil	1	0	4484:6.9,1727:11.8	102
W	Gigantobugard	24	0	1640:25.9,1622:1.8	36100
W	Gigantobugard	25	0	1640:48.4,1680:16.7,1622:8.1	6268
W	Gigas_Braver	24	0	1666:15.6,12290:3.4,499:1.1	442
W	Gigas_Braver	25	0	497:29.1,12290:15.4,499:6.3	1078
W	Gigas_Catapulter	24	0	1666:13.7,12290:7.8,499:0.8	256
W	Gigas_Catapulter	25	0	497:37.8,499:10.9,12290:19.7,14018:4.1	193
W	Gigas_Fighter	24	0	1666:14,12290:5.4,499:2.2	186
W	Gigas_Martialist	24	0	12290:5.7,1666:14.2,499:0.9	212
W	Gigas_Martialist	25	0	497:25.5,499:7.5,12290:15.7	995
W	Gigas_Slinger	24	0	12290:6.4,1666:13.9	187
W	Gigas_Warwolf	24	0	1666:11.2,12290:6,499:0.9	116
W	Gigas_Warwolf	25	0	12290:25,497:41.5,499:9.7	176
W	Gigas_Wrestler	24	0	1666:19,12290:6.3,499:3.5	142
W	Glacier_Eater	5	0	642:20.8,1885:27.7,643:1.9	3115
W	Glide_Bomb	2	0	928:26.3,17316:5.3	19
W	Gloop	27	0	637:22.9	665
W	Gneiss_Leech	15	0	2903:7.2,924:26.5	327087
W	Goaftrap	25	0	16035:10.1	920
W	Goblin's_Bat	12	0	1063:2.5	2292
W	Goblin_Alchemist	9	0	4702:14.7,4750:5.8,4618:2.1,4741:8.9,1428:11.5,4719:1.6,4613:3.1	191
W	Goblin_Bandit	9	0	511:17.9,510:8.9,748:8.9	168
W	Goblin_Craftsman	11	0	508:11,507:4.7	1660
W	Goblin_Doorman	11	0	507:5.3,508:9.3,1062:8.6	874
W	Goblin_Enchanter	9	0	650:3.1	32
W	Goblin_Fireman	12	0	508:7.2,1684:14.7,507:2.9	1980
W	Goblin_Foreman	12	0	1684:14.2,511:5.9,510:3.3	1564
W	Goblin_Freelance	11	0	508:10.7,507:5.3,1858:21.6	2778
W	Goblin_Furrier	7	0	511:4.5,850:6.8,848:1.1,749:2.3	88
W	Goblin_Gutterman	11	0	511:9.3,510:4.9	1070
W	Goblin_Hammerman	11	0	508:11.2,507:4.5,1696:16.3	1155
W	Goblin_Hangman	12	0	508:7.9,947:16.8,507:3.3	303
W	Goblin_Headman	12	0	510:2.2,511:7.8,947:15.3	450
W	Goblin_Hunter	9	0	511:6.1	33
W	Goblin_Jeweler	9	0	4518:3,511:9.1,4509:3,605:3	33
W	Goblin_Junkman	12	0	947:18.8,1063:4.2,508:7.2,507:3	404
W	Goblin_Leadman	11	0	510:5.4,1696:14.1,511:9.6	1114
W	Goblin_Lengthman	12	0	1684:13.5,510:3.9,511:5.4	1781
W	Goblin_Marksman	12	0	511:8.5,510:2.1,947:18.3	284
W	Goblin_Mercenary	9	0	1426:4,508:17.2,507:4	99
W	Goblin_Oilman	11	0	1696:15,508:7.5,507:3.4,1062:7.6	3573
W	Goblin_Packman	12	0	508:6.4,1684:12.9,507:2.8	1910
W	Goblin_Pathfinder	4	0	1708:6,510:2.6,511:2.6,749:1.7	117
W	Goblin_Pathfinder	7	0	511:11.9,510:2.4,749:2.4	42
W	Goblin_Reaper	7	0	4878:5.9,508:5.9,507:11.8,4877:5.9	17
W	Goblin_Robber	7	0	510:14.3,749:7.1	14
W	Goblin_Shaman	4	0	749:1.4,511:4.5,510:1.5	1021
W	Goblin_Shaman	7	0	511:3.2,749:1.1,510:1.6	557
W	Goblin_Shovelman	11	0	1062:6.6,511:7.6,510:3.3	1784
W	Goblin_Smithy	7	0	508:4,507:1.3	631
W	Goblin_Swordsman	12	0	1781:93.8,508:3,507:2.3	305
W	Goblin_Tollman	11	0	511:11,1696:11.6,510:5.1,1062:11.2	447
W	Goblin_Trader	7	0	511:5.9	17
W	Goblin_Veterinarian	9	0	17088:42.1,1434:16.3,859:27.9,17865:5.3	190
W	Goblin_Wolfman	11	0	15506:32.1	28
W	Golden-Tongued_Culberry	9	0	13145:100	1
W	Golden_Kist	291	1	26240:46.6,9210:137.1,6486:175,6487:50.9,6488:31,9211:50,27495:56.9,9212:19.8	116
W	Gore_Demon	5	0	902:10.2,886:6.8	205
W	Gorger	18	0	1610:2.6,1721:4.3,1688:19.9,1689:20,1608:2.5,1606:2.9,1607:2.6,1609:2.5,1611:2.3,1612:2.6,1613:2.7	6815
W	Gorger	22	0	1611:2.6,1607:1.5,1688:16.6,1608:2.7,1689:15.3,1723:7.5,1609:2.4,1606:2.4,1612:2.2,1613:1.4,1610:1.8	1390
W	Goublefaupe	134	1	1561:39.3,1558:29.5,1821:38.4,1559:31.3	8544
W	Gration	25	0	12360:57.1	7
W	Grindylow	24	0	4400:12,936:16	25
W	Grindylow	25	0	936:18.2,4400:27.3	11
W	Grindylow	4	0	936:96.3,4400:40.7,881:33.3	27
W	Guimauve	15	0	11416:62.5,19247:24.4,1633:3.7,645:2.1,1294:2.1,830:2.4,1829:2.5,1311:2.4,4272:2.8,1740:2.1,1997:2.9,887:2.8,942:2.1,1634:2.4,2175:1.5,1133:2.4,4377:2.8,5152:3.3,823:1.4,1260:0.1,1259:0.1,739:0.1,1257:0.0,2824:0.2,836:0.0,1258:0.0,1255:0.0,729:0.0,2534:0.1	4416
W	Gunge_Slug	15	0	2904:6,2509:6.6	45014
W	Gyre-Carlin	77	1	18944:1.3,18720:1.5,18719:2.5,18851:3.7,18492:3,17744:3.3,17743:2.2,18753:2.7,18034:2.7,17956:1.7,19102:1.8,18589:1.7,1626:6.9,18443:1.6,18120:1.9,18590:2.1,18426:1.7,18754:2.2,17742:2.4,18003:2,18592:1.4	1615
W	Gyre-Carlin	9	0	1782:45,14866:5,17247:25,1626:20	20
W	Habetrot	77	1	839:12.4,2488:33.3,4357:20.4,816:6.5	1810
W	Habrok	77	1	847:21.6,2488:32.1,4570:15	2769
W	Hadal_Satiator	15	0	11514:101.2,3212:46.7,15430:51.6,15426:15.6,1258:1.7,3210:17.7,4486:1,1312:1.9,1257:1.6,1255:0.9,2824:1.6,1841:1,1259:1.7,1261:1.2,2359:1.4,1260:1,1256:1.7,2490:1.2,1469:0.5,836:0.7,739:1,2534:0.7,685:0.9,729:0.7,646:0.9,1262:1.4	576
W	Hakawai	266	1	4059:21.7,3974:519,3975:117.7,6244:74.5,27869:7.9,28452:19.5,6182:17.2,4061:16.7,6181:15.8,4060:16.3,6180:18.2	1058
W	Hanbi	289	1	9084:144.2,9085:359.8,8767:16.6,21150:11,21149:13.9,9086:21.6,20597:17,9110:11,9108:13.7,20937:13.5,8765:14.3	518
W	Hawkeyed_Dnatbat	149	1	16755:94.3,17184:8.1	332
W	Heavenly_Veela	291	1	6488:84.8,9210:96.7,9212:81.7,6486:105.7,9214:39.3,9211:82.1,6487:76.2,9215:31.1,9216:30.9,2957:5.3	453
W	Hecteyes	7	0	914:57.9,939:10	1981
W	Hell_Bat	27	0	922:30.2,891:15.1,924:7.3,930:3	371
W	Herbage_Hunter	77	1	839:12.9,816:5.7,2488:31.8,4357:20	1817
W	Hercules_Beetle	77	1	846:21.1,2488:31.6,894:6.5,889:12.4	1898
W	Hexenpilz	15	0	11556:34.7,1133:3.3,5152:3.3,4272:2,830:1.3,1740:2,645:3.3,1311:1.3,1997:2.7,4377:4,887:2.7,1633:4.7,823:2.7,1634:4,1294:1.3,942:2	150
W	Highland_Rafflesia	15	0	2513:14.4,2514:6.8,2490:1.8	38593
W	Highland_Treant	15	0	2906:6.4,702:1.4,700:2,703:0.7,701:3.2,4448:14.9,923:15.1	50570
W	Hippomaritimus	77	1	2488:34.1,868:11.7,4484:6	1809
W	Hoary_Ragwort	15	0	2909:8.3,1237:1.7	14453
W	Hobgoblin_Alastor	4	0	508:5.3,507:4.5,4876:0.8,4878:1.5,4877:0.8	265
W	Hobgoblin_Angler	4	0	508:9.1,507:2.8,17384:8.5	176
W	Hobgoblin_Animalier	4	0	511:5,510:2.9	679
W	Hobgoblin_Blagger	4	0	511:10.4,1878:9.3,510:3	270
W	Hobgoblin_Fascinator	4	0	510:3.4,511:7.3,4104:0.1	841
W	Hobgoblin_Martialist	4	0	507:3.3,508:4.3	723
W	Hobgoblin_Physician	4	0	511:8.1,510:5.9,4613:2.3,4741:4.1,4719:1.4,4618:1.4	221
W	Hobgoblin_Toreador	4	0	510:2.9,511:5.2	384
W	Hobgoblin_Venerer	4	0	511:4.9,510:1.6	449
W	Hovering_Hotpot	77	1	2488:31.4,954:22.5,914:12.9	1709
W	Hugemaw_Harold	288	1	9084:90.9	11
W	Hundredscar_Hajwaj	141	1	13051:100,17412:10.4	96
W	Hungerer	45	1	2490:2.1	18457
W	Hunter_Antlion	7	0	1616:4.7	64
W	Hunting_Wasp	75	1	15722:1.1,16091:1	217244
W	Hyakume	166	1	16029:24.1	145
W	Hydra	73	1	27942:14.8,5736:12,28219:16.7,27658:24.1,28221:20.4,28081:6.7,27660:19.5,27938:13.8,27799:3,28082:5.1,27801:2.4	7487
W	Hydra	77	1	18720:7.2,17742:9.1,18851:16.1,14568:1.3,18592:8.8,19102:6.8,18944:7.5,16106:10.2,18754:7.4,18120:7.8,18590:5.5,18443:10.9,18426:7.5,18719:7.2,14984:0.8,14983:1.4,2488:2.1,18003:12.2,16108:7.3,17956:5.2,18753:15,18492:7.7,18589:6.1,17743:11.1,18034:13.3,14570:1.2,14569:0.9,17744:7.6,16107:7.5,14985:0.8	5036
W	Hypnos_Eft	4	0	1741:35.9,4362:17,1623:9.6,4104:0.1	1203
W	Ice_Elemental	5	0	4105:153.8	1626
W	Ice_Elemental	9	0	4105:156.7,1064:2.3	217
W	Idle_Wanderer	16	0	1608:3.6,1613:3,1606:4.8,1611:4.1,1612:3.5,1609:3.3,1607:3.3,1610:3.6	11898
W	Idle_Wanderer	18	0	1612:5.7,1610:5.5,1606:6.5,1609:4.3,1611:6.3,1613:4.3,1607:3.8,1608:5.1	3569
W	Idle_Wanderer	20	0	1606:2.5,1610:1.8,1613:1.2,1612:1.9,1607:1.8,1609:1.9,1608:1.9,1611:2.1	5388
W	Idle_Wanderer	22	0	1608:4.3,1613:4.1,1611:3.4,1607:3.4,1609:3,1606:5,1612:4.3,1610:4.9	1487
W	Ignis_Fatuus	4	0	928:102.1,17316:14.9	47
W	Immanibugard	288	1	9084:242.9,9085:117.9,27409:1.9	156
W	Intulo	4	0	1623:13.4,14759:20.8,15372:7.5	1790
W	Ionos	288	1	9084:139.5,9085:342.1,20895:23.7,20524:44.7,27607:28.9,21216:21.1,9086:34.2	38
W	Ironbeak_Inguza	266	1	6180:17.5,20620:8.1,3974:520.5,3975:105.4,4059:21.4,28507:12.5,6181:15.3,4061:18,6245:63.1,6182:14.8,4060:17.2,20906:5.2	594
W	Ironclad_Animus	276	1	2957:14.2	261
W	Ironclad_Wrecker	276	1	2957:100	2
W	Ironside	291	1	20677:35.8,6486:47.6,6487:234.8,6488:82.4,9211:167,9212:60.6,21904:36.4,9210:37.6,26019:40	330
W	Island_Rarab	4	0	856:14.3,4358:25.7,4107:0.0	2586
W	Ixaern	34	1	1851:61.8,1901:14.3	3694
W	Ixaern	35	1	1854:19.5,1870:25,1902:4,1903:5.4	2703
W	Jagil	4	0	868:16.8,4484:8.1	22305
W	Jester_Malatrix	288	1	9084:225,9085:125,27636:12.5	8
W	Jormungand	5	0	647:400,655:50,903:50	2
W	Judicator_Demon	5	0	886:13.7,902:18.6,4875:12.3	350
W	Juggler_Hecatomb	77	1	18426:3,17743:2.7,18589:1.9,18003:2.8,18492:2.3,17742:2.7,18592:2,17744:2.9,18851:2.5,18720:1.8,18753:2.9,18034:3.1,18719:3.1,18120:3.2,18443:2.2,18590:2,19102:2.6,18754:1.8,17956:2,18944:2.2	1476
W	Juu_Duzu_the_Whirlwind	145	1	17183:15.5,13052:84.5	168
W	Kabandha	291	1	6488:62.1,9211:139.3,27141:56.4,6487:186.4,26241:42.1,9210:20.7,9212:55.7,6486:34.3	140
W	Kammavaca	289	1	8785:16.9,9084:141.5,9085:364,21027:19.1,9086:24,20599:19.4,9128:19.1,8787:20,20520:17.5	325
W	Kamohoalii	288	1	9084:133.5,9085:344,21415:34.6,21092:40.3,9086:26.7,20801:33.5	191
W	Keeper_of_Heiligtum	288	1	9084:300	1
W	Keratyrannos	15	0	1294:2.1,11643:35.1,1634:3.2,1311:2.4,1740:2.6,4377:3.1,823:2.1,1633:3.7,4272:2.2,1133:2,1997:3,645:2,887:2.6,942:1.9,5152:2.5,2427:0.8,1262:0.1,1255:0.1,2426:0.2,836:0.1,1841:0.1,830:1.8,1829:1.7,739:0.1,1256:0.1,1312:0.0	2868
W	Khalamari	15	0	1294:1.7,5152:2.1,11506:43.5,830:2,11603:14.3,1829:1.8,1311:1.9,823:2.2,1740:1.7,942:1.8,4377:2.2,1634:2.1,1633:2.5,645:1.9,836:0.1,1133:1.6,887:2.4,1997:2,2824:0.2,2490:0.3,4272:2.4,2534:0.1,1257:0.1,1255:0.0,1262:0.2,1258:0.1,1259:0.1,1256:0.0,646:0.0,1312:0.1,1841:0.0,1260:0.0	2912
W	Khimaira	77	1	18851:14.8,18753:15.6,18443:10.4,16107:7.6,17956:5.5,16106:9.7,18754:7.6,14985:0.9,14984:1.2,18426:6.4,18034:13.5,18720:7.3,18719:8,18120:8.4,18492:7.5,18590:6.1,18589:6.7,18944:6.8,17742:8.4,18003:11.8,19102:8.1,14568:1.5,17743:10.8,17744:8.1,16108:7.4,14570:1.4,2488:2.4,18592:7.9,14569:0.8,14983:1.4	5170
W	Khon	289	1	9084:136.6,8789:30.7,9085:329.7,27612:23.3,9124:24.8,27523:21.3	202
W	Khun	289	1	28408:19.7,9084:143.3,9085:328.7,8786:22.9,27535:27.4,8769:28.7	157
W	Kindred_Black_Mage	5	0	4783:12.1,886:5.7,902:5.9	1345
W	Kindred_Dark_Knight	5	0	902:13.6,886:11.1	1346
W	Kindred_Summoner	5	0	886:12.9,902:16.5,4903:4.2	2900
W	Kindred_Warrior	5	0	902:13.3,886:10.3	1360
W	King_Arthro	77	1	2488:31.7,4400:23.5,881:11.1,1193:1.9	1091
W	King_Buffalo	5	0	5152:22.2,5703:47.8,1628:10.4,1615:4.1,4105:0.0	7293
W	Kirata	77	1	861:13.3,884:21.8,2488:34.5	2050
W	Koropokkur	77	1	2488:31.9,4368:20.6,834:11.7	1858
W	Kouryu	289	1	26321:55.9,20842:44.1,9084:139,9130:105.1,9085:372.9,20690:39,27615:57.6,21152:35.6,9086:15.3,25702:20.3	59
W	Krabakarpo	262	1	3974:506.4,3975:108.3,21128:6.4,6035:52.2,20828:7.1,21455:14.7,4059:14,4060:14.2,6180:7.4,6182:4.2,6181:1.7,4061:11.5	408
W	Kraken	3	0	4484:8.3,888:16.7	12
W	Kraken	4	0	888:25.5,4484:2.2	1107
W	Kreutzet	77	1	842:18,2488:31.1,843:6.6	1035
W	Kukulkan	15	0	11520:100.1,11731:60.7,2497:21.4,2932:162.3,3211:61.9,2824:1.5,3212:19.8,4486:1.1,836:1.2,1259:1.4,1255:1.6,1258:1.9,1841:1.1,1260:1.4,646:1.3,1312:1.2,739:2,1261:1.5,1257:1.6,729:1.2,1469:0.8,2359:0.8,1256:1.8,685:1.3,2534:1.1,1262:1.2	4851
W	Kurma	265	1	3974:493.8,3975:110.8,28643:12.7,20873:5.6,21198:5.7,6040:33.4,4061:6.8,4060:8.9,6180:2.9,6182:2.5,4059:10.2,6181:2.2	1038
W	Kurrea	24	0	15425:100	3
W	Labyrinth_Lizard	9	0	926:32.8,4362:16.7,852:9.3,1064:3.2	912
W	Lancet_Jagil	4	0	1668:94.1	118
W	Land_Pugil	2	0	868:10.9	156
W	Lentor	15	0	1311:6.2,11421:36.1,942:2.1,1294:3.5,887:4.2,1997:3.5,645:1.4,5152:4.9,4272:2.8,1633:5.6,1740:2.8,4377:0.7,830:3.5,1133:2.1,1829:2.1,823:0.7	144
W	Leshachikha	24	0	574:7.7,953:40.7,575:2.1	703
W	Leshy	24	0	923:42.7,918:20.5,4448:9.9,702:0.9,700:0.7,701:1.8,703:0.3	3148
W	Lesser_Arimaspi	15	0	5152:2.1,645:1.7,1633:3,1634:2.2,1997:2.1,830:1.8,1829:1.5,887:2.2,1740:1.7,823:1.7,1294:1.9,1133:1.6,4377:2.3,942:1.7,4272:2.2,1311:1.6	10883
W	Ley_Clionid	15	0	2890:7.4,2914:6.9,2888:1.6	9246
W	Lich	7	0	880:25.9,940:7.4	27
W	Licorice	15	0	2490:0.1	125235
W	Lindwurm	77	1	2488:31.6,853:14.1	1540
W	Liquidbone_Leech	269	1	924:20.7,2957:10.2	25388
W	Livid_Seether	16	0	1606:6.2,1612:2.8,1611:4.6,1607:5.2,1608:6.2,1613:1.2,1610:4.3,1609:2.8	325
W	Livid_Seether	18	0	1610:4.4,1608:5.5,1606:6.7,1611:7.1,1609:3.9,1613:4.2,1607:4.9,1612:4.2	566
W	Livid_Seether	20	0	1608:5.3,1612:5.6,1613:6.2,1606:5.9,1607:5,1610:5.6,1611:3.4,1609:4.2	357
W	Livid_Seether	22	0	1606:6,1607:2,1613:2,1608:4,1611:6.5,1612:6,1610:2.5,1609:4	199
W	Livid_Umbril	270	1	3917:9.7,3935:9.6,922:0.0,891:0.0,768:0.0,640:0.3,4374:0.0,2957:2.3,4375:0,3936:0.0,642:0.0,4046:0.1,5967:0.0,4042:0.0,736:0.0,4373:0,924:0.0	39992
W	Lizardtrap	77	1	2488:33.4,1617:11.6	1574
W	Lofty_Adamantoise	183	1	5090:1.5,4892:1.3,5820:3.6,5906:62.1,10992:30.3,4619:0.5,10787:8.8,4761:1.1,17893:3.4,4887:0.7,4891:0.7,5822:4.1,4223:5.2,5056:1.2,5080:0.4,4705:0.4,5054:1.3,4968:0.5,5085:1.2,4969:1.1,5100:2,5093:1.6,4985:0.7,5097:1.5,6061:1.3,5087:0.7,5006:1.3,5094:0.2,4890:1.4,4630:0.5,4756:1,5061:0.1,5055:0.4,5088:0.2,4776:0.8,4827:0.5,4889:0.4,5060:0.2,5095:0.1,5058:0.0,5083:0.1,5086:0.0,5098:0.1,4894:0.0,4825:0.1	2994
W	Lofty_Behemoth	183	1	5906:62.8,5822:3.7,17893:3.6,4761:1.7,4223:4.8,10992:30.6,4825:0.1,6061:1,5820:3.6,5090:1.2,5100:1.6,4889:0.3,4890:0.8,4887:0.6,5056:1.3,4968:0.6,4891:0.6,4705:0.6,10787:9.3,4619:0.6,5097:1.5,4827:0.4,5093:1.2,4985:0.5,5055:0.4,4756:1.8,4969:1.1,5054:1.1,4776:0.8,4892:1.2,5006:1.1,5098:0.1,5080:0.5,5095:0.1,5088:0.1,5094:0.4,4894:0.2,5085:1.5,4630:0.3,5087:0.4,5061:0.1,5083:0.2,5058:0.1,5086:0.0,5091:0.1	3765
W	Lofty_Elasmoth	183	1	5906:74,5819:10.5,732:9.9,654:1.3,5098:0.5,17898:8.9,770:0.3,10992:26.6,734:13.4,740:1.8,10515:13.6,4175:0.8,797:0.5,10787:9.9,5821:6.3,3544:7.4,5823:6.5,652:1.4,3550:10.8,737:0.8,5054:0.8,5100:1.9,4174:0.5,3573:1.9,5060:1.5,3574:3.5,4761:0.8,4705:0.7,3579:1.8,4756:1.4,741:12.8,4776:0.9,3563:2.7,3568:1.7,895:0.8,5085:1,5006:0.7,5091:0.6,802:1.0,4985:1.1,5090:0.9,6061:1,702:1.3,4969:1,745:0.6,801:1.0,644:0.6,4172:0.8,5058:0.5,5088:0.9,4887:0.7,5094:0.6,645:0.6,653:1.7,844:0.1,4894:1.0,3546:2.6,4968:0.7,5080:0.8,756:1.5,703:0.9,784:1,803:0.7,791:0.6,5083:0.6,4630:0.5,4890:1.2,700:1.9,2198:0.4,805:0.2,2408:1.0,4892:0.9,866:0.3,5056:0.7,2188:0.2,810:0.7,5093:0.9,942:0.2,2496:1.0,773:0.2,902:1.2,4619:0.7,5086:0.4,823:0.2,4827:0.2,4173:0.6,4889:0.7,5095:0.7,887:0.6,4825:0.2,5097:0.9,771:0.2,4891:0.5,2189:0.1,1132:0.8,774:0.1,692:0.2,772:0.6,738:0.2,5061:0.7,830:0.1,5087:0.2,5055:0.1	1643
W	Lofty_Ferromantoise	183	1	3568:1.0,740:2.3,5819:10.1,3550:10.9,5906:70.9,3579:1.2,5095:0.6,10992:28.3,734:13.5,18883:14.1,741:13.1,10787:9.5,653:1.6,5821:9.1,5097:1.4,4887:0.6,805:0.5,3544:9.8,802:1.5,4705:0.8,3546:3.4,756:0.5,652:1.1,644:0.6,732:11.1,4756:0.9,3573:2.3,17898:6.6,5823:7.6,4175:1.0,4969:1.4,4776:2.2,2408:0.9,4172:0.6,3574:3.7,5080:0.7,5100:1.1,4761:1.5,5055:0.9,5088:0.3,5087:1.1,4890:0.8,6061:1.0,745:1.6,4174:1.0,775:0.2,4892:1.5,776:0.2,654:0.8,3563:1.7,5006:0.7,4827:1.0,703:1.7,810:0.7,773:0.1,5086:0.3,2188:0.4,5061:0.6,797:1.7,4891:2.4,645:0.5,803:0.3,5083:0.5,791:0.6,700:1.0,2198:0.8,4894:0.6,4985:0.2,4630:1.5,738:0.7,830:0.3,784:0.2,1132:0.4,702:1.6,692:0.5,5056:0.6,887:0.8,5098:0.4,5060:1.1,4889:0.3,801:0.7,5085:0.6,866:0.5,737:0.8,895:0.3,4619:0.5,769:0.3,5093:0.5,2496:0.3,4968:0.5,902:1.1,5090:0.4,4825:0.1,844:0.3,5054:0.8,5091:0.2,823:0.3,5058:0.6,4173:0.7,770:0.4,2189:0.1,772:0.2,5094:0.2,774:0.2	1023
W	Lofty_Harpeia	183	1	3544:10.7,756:2.6,10992:24.5,4174:0.5,734:22.1,3579:2.6,5906:28.3,3573:4.9,902:0.9,741:17,732:17.6,10787:8,10613:23.4,5872:3.3,1132:0.5,4968:1.3,784:1.5,653:2,4619:1.2,19147:1.9,5058:0.4,5873:3.3,3546:4.3,769:0.3,5091:0.9,745:2.2,3529:7.7,692:0.5,3574:5.9,823:0.5,17875:3.5,4887:1.1,802:1.5,775:0.3,5098:0.5,3550:16.5,700:2.3,810:0.9,4985:0.8,652:1.5,791:1.0,5080:0.6,3568:2.7,703:2.8,5088:0.6,5871:3.6,2408:0.9,4705:0.9,3563:4.5,797:0.8,801:0.8,4630:1.2,702:1.9,866:0.6,5061:0.5,5094:1.1,740:2.3,738:0.8,4173:1.0,4175:0.7,895:1.0,2496:0.7,774:0.4,737:1.5,4889:0.7,770:0.4,2188:0.5,5087:1.4,645:0.8,771:0.3,805:1.0,5060:0.6,5055:0.9,4894:0.6,4825:0.4,772:0.2,844:0.1,644:0.7,2198:0.5,654:1.8,887:1.2,4891:1.0,4827:0.9,4776:1.7,1465:0.2,942:0.1,5083:0.4,803:1.2,4172:0.4,2189:0.4,830:0.2,5086:0.4,773:0.2,5095:0.5,776:0.0	4734
W	Lofty_Wyrm	183	1	10787:9.1,17893:3.5,5906:61.9,5820:4.5,4223:4.3,10992:29.3,5822:3.4,4969:1.2,5054:1.2,5100:2,4756:1.1,4825:0.2,4889:0.6,5058:0.2,5006:1.2,4776:0.8,5056:1.7,4968:0.8,5097:2.2,5090:1.1,4892:1.8,4891:0.6,4890:1,5093:1.2,4619:0.6,4827:0.7,4761:1.9,4887:0.6,4985:0.7,4705:0.5,5085:1.3,5055:0.8,5087:0.4,5060:0.1,4630:0.4,5094:0.6,6061:1.4,4894:0.2,5080:0.3,5091:0.0,5095:0.1,5061:0.1,5083:0.0,5086:0.1	3544
W	Lofty_Zilant	183	1	5906:75,3550:10.8,3544:8.3,5819:9.4,732:11.8,4174:0.2,10992:30.8,741:10.5,745:1.5,10787:8.9,791:0.9,10993:8.7,801:0.7,4776:0.7,700:1.5,4173:0.7,5087:0.5,734:13.7,4969:0.8,5091:0.6,3574:3.2,5056:1.1,4630:0.8,3563:2.1,654:1.1,3568:0.7,802:1.6,5821:7.9,5088:0.6,2496:0.9,4619:1.0,3573:2.3,703:1.7,5093:1.3,797:0.5,4887:1.1,4892:1.1,3546:2.2,5823:8.5,738:0.7,10465:2.6,5090:0.7,4827:0.7,4968:0.9,17898:6.6,771:0.2,4890:0.5,887:0.9,805:0.6,895:1.3,773:0.3,902:0.8,740:1.3,4985:0.9,5006:0.8,652:1.1,4825:0.4,5058:0.2,737:0.9,5080:1.0,702:1.1,5094:0.7,2198:0.7,4756:1.2,803:1,4761:1.1,756:1.1,6061:0.6,2408:0.8,5061:0.3,770:0.4,5100:1.4,5097:1.2,5098:0.3,769:0.2,5055:0.6,4175:0.4,5095:0.7,3579:1.2,866:0.6,4705:1.2,810:0.7,2189:0.2,784:1.2,5054:0.9,844:0.2,5060:0.3,692:0.5,5086:0.4,653:1.2,2188:0.2,823:0.4,4894:0.5,776:0.2,4889:0.7,830:0.1,1132:0.4,4891:0.8,645:0.3,775:0.1,5083:0.6,5085:0.7,644:0.6,4172:0.4,1465:0.1,942:0.1,772:0.1,774:0.1	2072
W	Lord_of_Onzozo	77	1	4484:7.3,2488:30.9,888:19.1	1057
W	Lumber_Jack	77	1	2488:30.4,846:18.9,894:5.8,889:12.5	1574
W	Lustful_Lydia	288	1	9084:155.7,27284:35.7,9085:334.3,26796:20,26947:34.3,22250:20	70
W	Magic_Millstone	9	0	954:34.9,914:16.8,1064:1.4	852
W	Magnotaur	5	0	18770:14.3	7
W	Mahishasura	77	1	2488:32,2166:6,2151:20.8	924
W	Mahisha	27	1	15219:47.5	177
W	Maju	291	1	6488:92.8,9130:63.2,26243:34.8,6486:428,6487:139.2,25716:42.8,26175:33.2,25719:38.4	250
W	Makara	25	0	1888:43.1,868:21	1512
W	Makara	27	0	1888:38.5,868:13.5	244
W	Maledict_Millstone	9	0	954:46.3,914:8.2	473
W	Maltha	77	1	637:13.2,2488:32	2943
W	Mantrap	25	0	1695:18.5	2720
W	Marine_Dhalmel	4	0	857:3.5,893:4.8,4359:26.6,938:1.4	2208
W	Marsh_Funguar	2	0	4374:41.1,4373:17.8	292
W	Master_Coeurl	7	0	927:26.9,4377:17.3,863:3.8	52
W	Mastop	261	1	3974:255.7,3975:55.9,28642:3.9,6029:25.9,20918:2.9,21199:3.2,20549:3.3,4059:8.4,4060:7,6182:2,6180:2.7,4061:6.4,6181:2	2041
W	Matamata	265	1	3974:17.1,3975:3.9,28199:0.2,28057:0.2,6036:0.5,28463:0.4	105318
W	Mauve-Wristed_Gomberry	291	1	9210:130.1,25644:39.3,6486:163.8,27139:39.3,9212:27,6487:59.2,26172:28.1,6488:45.4,9211:54.1	196
W	Maze_Lizard	9	0	4362:16.7,852:9.6,926:30.3	1349
W	Maze_Lurker	24	0	889:50,894:50	2
W	Maze_Lurker	27	0	4109:100	1
W	Maze_Lurker	5	0	4484:33.3,868:33.3	3
W	Maze_Lurker	7	0	4484:33.3,868:33.3	3
W	Ma	289	1	8779:33,9084:144.3,9085:312.3,27611:17,9109:23.6,21410:30.2	106
W	Meanderer	15	0	2490:2.1	31188
W	Mee_Deggi_the_Punisher	151	1	16703:92.5,14986:11.1	226
W	Megalobugard	24	0	15324:13,14659:11.7,1640:12.8,1718:6	3794
W	Megalobugard	77	1	2488:32.7,1640:22.6,1622:1.2	1872
W	Mesa_Wivre	15	0	2427:27.4,2910:10.5,2428:2	60047
W	Met	289	1	9122:27.8,9084:136.1,9085:326.8,22262:22.7,8771:19.6,27534:22.3	291
W	Mildaunegeux	134	1	1564:31.4,1570:31.6,1556:38.1	6788
W	Million_Eyes	9	0	914:57.4,939:11.2,4111:0.5	223
W	Mimic	12	0	1063:50	4
W	Mindgazer	5	0	914:50.1,939:8.4	794
W	Miner_Bee	24	0	912:27.9,4370:13.9,846:6.7,925:2.1	761
W	Miner_Bee	25	0	912:25.6,4370:12.5,846:8.5,925:1.9	905
W	Mired_Alfard	183	1	10831:31.5,5906:82.2,5823:6.4,5819:10,3546:7.5,3544:2.2,784:1.2,3550:11.9,4968:1.1,3564:2.5,797:0.4,734:14.3,5100:1.3,844:0.6,10959:9.2,887:1.3,4174:0.6,5093:1.5,10466:12.1,17898:6.5,652:0.9,4890:0.9,5061:0.6,741:8.4,5821:6.3,5060:0.6,644:1.0,5056:1.0,4891:0.6,4761:1.0,732:9.2,769:0.3,3569:1.3,4969:0.6,5085:0.8,2408:0.9,6061:0.7,4892:1.5,700:1.7,4889:0.8,5083:0.8,895:1.0,5087:0.4,942:0.1,740:1.2,5098:0.8,653:1.3,770:0.6,5088:0.6,4173:1.1,802:1.3,4776:1,801:1,3559:1.3,773:0.3,703:1.4,4175:0.4,775:0.3,3578:2.7,5058:0.2,803:1,4630:0.8,4172:0.7,737:0.6,756:1.5,5006:1.0,4705:0.3,5054:1.0,3583:2,702:1.1,866:1.0,5090:0.5,4827:0.6,4985:0.8,5080:0.6,823:0.2,5094:0.5,4619:0.4,5095:0.6,805:0.6,4825:0.6,5055:0.3,5091:0.2,2198:0.5,810:0.4,772:0.2,5086:0.1,791:0.5,1132:0.3,654:1.5,692:0.2,771:0.2,738:0.5,2496:0.4,2188:0.4,745:0.6,774:0.3,5097:0.8,4887:0.3,4894:0.2,645:0.2,2189:0.2,902:0.6,4756:0.6,830:0.3	1433
W	Mired_Cerberus	183	1	5906:64,10831:30.1,4892:1.3,4223:5.6,4756:1.4,5822:3.6,5820:3.2,17893:3.7,10959:9.5,5087:0.4,4776:0.9,4887:0.5,6061:0.9,4890:1,4630:0.4,4969:1.1,4891:0.7,4761:1.5,5006:0.9,5056:1.6,5100:2.1,5055:0.7,4985:0.6,5085:1.3,5058:0.1,5093:1.7,5054:1.0,4889:0.3,4619:0.8,5080:0.6,4968:0.5,5090:1,4705:0.6,4827:0.5,5097:1.5,5095:0.1,5086:0.2,5091:0.1,5094:0.5,5060:0.2,5098:0.0,5083:0.1,4825:0.1,5088:0.0,4894:0.1,5061:0.0	3417
W	Mired_Hydra	183	1	17893:4.2,5906:64.1,5006:1.2,5822:3.5,10831:31.1,5093:1.9,5820:3.8,10959:9.6,5054:1.1,4890:0.8,4825:0.1,5087:0.5,4756:1.3,5097:1.1,4969:1.3,4776:0.9,4223:4.6,4889:0.8,5085:1.1,5100:2.1,4619:0.6,4887:0.6,5090:1.2,5080:0.4,4968:0.6,6061:0.7,4892:1,5094:0.3,4761:0.7,5055:0.7,4891:0.6,4985:0.4,5056:1,5091:0.1,5060:0.2,5083:0.1,4705:0.4,4827:0.4,4630:0.4,5058:0.1,5088:0.1,4894:0.1,5095:0.0,5061:0.2,5098:0.1	3494
W	Mired_Khimaira	183	1	5906:64.1,10831:33.5,17893:3.4,4891:0.8,10959:8.8,6061:1.1,5822:3.2,4756:1.4,5056:1.3,5094:0.3,4223:4.6,5097:1.5,5100:2,5055:0.5,4969:0.8,5820:3.9,5093:1.6,5090:1.4,4705:0.6,4892:1.2,5091:0.1,5054:1.4,5006:1.0,4889:0.4,5085:1.3,4968:0.8,4827:0.5,4619:0.4,5087:0.4,4761:1.4,5083:0.1,4890:1.1,4776:1.1,4985:0.8,5080:0.3,5098:0.1,5061:0.1,5060:0.3,5088:0.1,5058:0.1,4887:0.2,4894:0.1,4630:0.4,5095:0.1	3356
W	Mired_Khrysokhimaira	183	1	10893:11.6,887:1.1,5819:9.2,5906:77.1,10831:30.4,801:0.5,4619:1.0,741:10.3,5821:6.6,700:2.1,17898:7.3,3550:11.7,732:9.9,5097:0.8,703:1.2,784:1.8,5100:1.9,734:13.4,791:0.8,745:1.4,654:0.5,5054:0.8,5058:0.3,4891:1.2,4175:0.8,738:0.6,6061:1.5,3569:1.4,2188:0.4,3578:2.2,802:1.0,5090:1.4,5094:0.8,3546:8.3,3559:1.1,652:1.0,776:0.2,10959:10.2,2408:1.0,5823:5.6,737:1.4,4756:1.0,4776:0.9,4985:1.0,3564:1.5,4892:0.7,902:0.5,5091:0.5,4968:0.9,5080:0.8,3583:3.4,4825:0.3,5088:0.5,3544:2.4,756:0.8,4705:1.1,773:0.3,644:0.6,2189:1.0,653:1.1,5095:0.3,5006:0.7,4894:0.7,5060:0.6,702:1.2,5083:0.5,4887:0.5,4827:0.3,5087:0.6,2198:0.5,645:0.5,4630:0.8,5093:1.3,805:0.5,4172:0.3,740:1.3,4889:0.7,4890:0.4,5056:0.6,797:0.5,5086:0.3,1465:0.1,895:0.4,5061:0.2,4761:0.8,5098:0.3,5055:0.5,4173:0.9,942:0.1,4174:0.3,803:0.5,4969:0.4,692:0.5,2496:0.3,5085:0.7,1132:0.1,810:0.5,866:0.6,830:0.1,769:0.1,823:0.1,775:0.1,774:0.1,844:0.1	1309
W	Mired_Mantis	183	1	18559:19.1,5871:3.9,3546:11.4,3583:6.5,17875:2.8,734:22.6,5906:29.4,3544:4.2,740:2,741:17.9,10831:27.4,5080:1.0,10959:7.7,3550:16.5,19148:4.2,732:17.1,3564:2.4,866:0.9,4172:0.5,4985:1.1,774:0.4,810:1.3,5094:0.8,5086:0.4,4891:1.3,652:1.5,5872:3.3,775:0.3,4776:1.6,5098:0.3,700:1.9,737:1.2,772:0.3,4827:0.9,887:1.2,3530:7.5,2408:0.6,756:2,4968:1.2,745:1.6,4894:0.6,4887:0.8,823:0.6,4175:0.9,3569:2.8,784:1.5,4173:1.2,5873:3.1,3578:4.8,5055:0.6,653:2.1,844:0.2,4705:0.9,805:0.9,5058:0.7,2189:0.2,4619:0.9,4630:1.2,1132:0.6,3559:2.3,654:1.5,703:2.4,738:1,801:1.1,645:1.1,773:0.4,902:0.8,5095:0.4,5087:1.0,770:0.5,797:1.2,5083:0.8,2496:0.4,5091:0.6,2198:0.6,692:0.9,702:1.5,5061:0.7,802:1.8,644:0.7,791:1.1,771:0.2,4889:1,803:0.8,2188:0.2,895:0.9,4174:0.7,5088:0.4,5060:0.8,4825:0.6,769:0.4,942:0.2,830:0.3,776:0.1,1465:0.1	4747
W	Mired_Orthrus	183	1	10831:30.5,5821:7,5906:78.6,732:10.3,10959:10,734:12.5,11985:2.2,5819:9.4,3550:10.9,5090:0.4,11984:9.3,654:0.9,5085:1.4,3546:8.1,756:1.1,805:1.0,5056:1.0,17898:6.8,4969:1.1,5823:6.7,797:1.5,5061:0.8,741:11.3,4889:0.9,6061:0.5,5098:0.6,3564:1.7,895:1.0,3544:3.1,4761:1.1,653:1.3,4892:1.0,740:1.4,1132:0.3,4890:1.2,2188:0.6,5091:0.6,3583:3,5080:0.6,5087:0.4,700:1.5,803:1,5097:1.2,738:0.8,784:0.8,3559:0.7,5055:0.8,4776:1.6,737:0.8,702:1.2,4887:0.4,3578:2,5100:1.3,802:0.6,801:0.5,703:1.5,902:0.2,4825:0.3,5006:0.4,3569:1,4173:1.0,745:1.0,4891:0.8,4985:0.8,2496:0.5,5093:1.2,4630:0.6,4174:0.2,810:0.4,791:0.8,771:0.3,4705:0.5,5083:0.3,866:0.6,4968:1.0,4175:0.2,652:0.6,830:0.1,4756:1.1,776:0.1,4894:0.6,5058:0.3,4619:0.9,4827:0.7,2198:0.1,5095:0.1,692:0.2,5060:0.6,5054:0.6,5086:0.5,645:0.6,887:1,2408:0.6,775:0.1,644:0.6,772:0.2,769:0.1,2189:0.3,773:0.2,770:0.1,5088:0.2,4172:0.1,1465:0.1,823:0.1,5094:0.1,942:0.1	1434
W	Mirka	267	1	6256:70.4,20536:5.7,4059:21.7,3974:513.7,3975:105.7,21377:5.5,6180:19,4060:16.1,4061:15.2,6181:16.4,21178:4.5,6182:14.7,20949:4.5	651
W	Moblin_Aidman	12	0	1631:8.4,1651:41.4,1861:21,1063:0.9	1250
W	Moblin_Ashman	11	0	1729:29.1,1625:4.7,1858:20.5,1632:9.3,1062:11.1	838
W	Moblin_Chapman	11	0	1651:47.2,1638:22.9,1861:9.7,1631:3.8	3434
W	Moblin_Coalman	11	0	1638:10.6,1062:9.4,1631:3.2	2833
W	Moblin_Draftsman	12	0	1861:17.6,1638:33.7,1631:9.8,4769:0.8,4798:0.5,4818:0.1,4799:0.1	1289
W	Moblin_Engineman	12	0	947:35.9,1861:16.8,1631:10.6,4794:0.4,4793:0.7,4764:2,4765:0.1	710
W	Moblin_Gasman	11	0	1638:10.1,1631:3.1,1062:10.2	2805
W	Moblin_Groundman	12	0	1729:30,1625:22.7,1632:5.3	150
W	Moblin_Gurneyman	11	0	1631:19.7,1638:44.3	1719
W	Moblin_Pickman	11	0	1638:8.5,1631:2.8	1583
W	Moblin_Pikeman	11	0	1062:10.8,1638:9.6,1631:3.2	2855
W	Moblin_Ragman	11	0	1638:10.6,1631:2.9	2221
W	Moblin_Repairman	11	0	1638:8.1,1062:8.1,1631:3.3	2491
W	Moblin_Roadman	12	0	947:35.9,1638:17.2,17385:9.9,1063:0.1,1631:3.7	981
W	Moblin_Rodman	11	0	508:14.6,1062:8.9,507:7.2	1320
W	Moblin_Scalpelman	12	0	1631:19.2,1638:33.1	833
W	Moblin_Tankman	12	0	1638:32.8,1684:6,1861:14.7,1631:2.4,4104:0.1	1050
W	Moblin_Topsman	12	0	1651:36.6,1638:17.2,1631:8.1	1338
W	Moblin_Witchman	11	0	1651:48.8,1638:22.5,1861:10.9,1631:4.1	3505
W	Moblin_Workman	12	0	1638:16.8,1684:7.5,1631:2.4	1694
W	Moblin_Yardman	12	0	1638:18.1,1631:2.3,1684:5.8	1455
W	Molech	5	0	1620:20.1,1621:9	1404
W	Monarch_Ogrefly	7	0	846:13.1,1683:10.4,4106:0.0	8760
W	Moo_Ouzi_the_Swiftblade	151	1	16935:92.5,16936:7.8	1203
W	Morboling	15	0	2907:7.7	33640
W	Morozko	5	0	17306:29.2	462
W	Morozko	9	0	17306:31.9	69
W	Morseiu	263	1	4059:19.6,3974:522.3,27871:8.1,6249:62.7,4060:17.3,3975:115,6180:22.3,6181:13.8,4061:18.8,28605:17.7,6182:14.2	260
W	Mountain_Worm	5	0	1885:36.5,642:24,643:2.7,14886:0.7,736:0.1	1144
W	Mucoid_Mass	77	1	2488:32.6,637:12.5	1948
W	Mummy	7	0	940:17.6,880:23.5	17
W	Murkmoan_Umbril	269	1	3935:22.7,3917:9,2957:7	2152
W	Muut	288	1	9084:300	1
W	Mxghrah	216	1	19168:61.3,5455:2.3,18832:16.1,2315:3.1,722:2.5,2152:2.5,4387:6.8,699:2.5,902:3,2428:2.4,887:3.5,719:3.7,4377:3.8,793:2.9,1311:2.6,1447:2.7,885:2.6,1304:0.1,1299:0.1,729:0.1,5564:0.2,4272:1.3,1312:0.1,2703:0.1,1301:0.0,1300:0.1,1305:0.1,655:0.1,1303:0.0,723:0.0,1469:0.0	3810
W	Mycophile	2	0	14884:40	5
W	Mycophile	77	1	2488:32.9,4374:21.6,4373:13.8,4375:5.9	2031
W	Naphula	289	1	9084:144.6,9085:360.2,8782:17.9,21215:17.3,21085:18.1,9125:12.8,9086:23.2,20797:20.4,9123:12.2,8780:11.5	392
W	Narasimha	77	1	2488:34.5,1163:19.5,1116:12.6,1123:5.1	1017
W	Neak	291	1	6488:389.1,25718:52.7,9130:58.7,6486:140.2,6487:101.1,26329:41.3,26244:50.5	184
W	Nerrivik	262	1	3974:509.7,3975:119.3,20637:5.3,28402:6,6034:50.7,20964:5.1,21238:4.1,4061:15.5,6182:6.2,4060:16.7,4059:21.1,6181:5.1,6180:6.2	1303
W	Nightmare_Bats	12	0	922:38.2,891:17.8,924:12.1,1063:7.6,930:3.2	157
W	Nightmare_Bats	5	0	922:33.3,891:17.6,924:6.9,930:2	1253
W	Nis_Puk	77	1	2488:28.9,2148:20.1,2229:6.7,5569:12.1	982
W	Nival_Raptor	5	0	853:1.4	13062
W	NoMho_Crimsonarmor	143	1	13837:96.1,17414:10.1	466
W	Noble_Mold	77	1	4373:13.2,2488:33.5,4374:19.7,4375:6.9	1831
W	Nocuous_Weapon	77	1	2488:35.3	1937
W	Nosoi	288	1	9085:359.5,20710:30.2,28476:30.2,9086:26.7,9084:126.7,20983:26.7,27642:32.8	116
W	Numbing_Norman	77	1	846:6.2,2488:33.5,912:19.1,4370:12.9,925:1.1	1866
W	Nussknacker	77	1	2488:33.7,4362:13.4,926:22.2,852:7	1782
W	Odqan	25	0	1667:105.5,1630:23.6,14658:30.9,15373:5.5	55
W	Ogama	77	1	2488:30.9,849:14.5,940:21	1090
W	Ogrefly	7	0	846:5.9,1683:5.9	17
W	Oil_Spill	27	0	637:22.5	173
W	Okyupete	25	0	16297:7.7	2694
W	Old_Shuck	291	1	21746:36.1,6486:86.9,6487:54.1,6488:234.4,9210:63.9,9211:36.1,21072:24.6,9212:172.1,26242:49.2	61
W	Oni_Carcass	77	1	940:23.5,849:14.1,2488:34	1606
W	Ooze	1	0	1727:17.5,637:2.9	103
W	Orcish_Beastrider	24	0	5154:7.9	555
W	Orcish_Bowshooter	24	0	5154:8.5	389
W	Orcish_Bowshooter	25	0	1661:13.1,5154:6.9	1081
W	Orcish_Brawler	24	0	5154:5	281
W	Orcish_Footsoldier	24	0	5154:8.9	257
W	Orcish_Gladiator	24	0	5154:3.9	153
W	Orcish_Gladiator	25	0	1661:14.3	119
W	Orcish_Grunt	2	0	4104:1.2	83
W	Orcish_Nightraider	24	0	5154:5.3	513
W	Orcish_Stonelauncher	25	0	17292:1.8	2671
W	Orcish_Trooper	24	0	5154:7.6	171
W	Orcish_Trooper	25	0	1661:13.1	1033
W	Orctrap	2	0	1617:19.6,15291:6.1,17792:12.2	1014
W	Oryx	291	1	6488:169.3,9211:33.6,22198:45.5,6487:37.7,25642:57.8,9212:128.3,9210:45.5,6486:59	244
W	Ose	77	1	927:20.7,2488:31.4,863:6.4,4377:12.5	1663
W	Overgrown_Rose	25	0	920:45.4	553
W	Padfoot	24	0	14676:19.8,505:70.1,531:70,14782:12.3	1305
W	Pakecet	289	1	9121:18,8763:23.6,9084:139.1,9085:358.8,9086:130,8778:15.5,9116:16.5,25703:21.1,9130:50.3,27490:17,27134:14.7,27614:13.2	696
W	Paramount_Botulus	183	1	19301:61.8,3580:29.4,4851:59.6,3558:215.6,5906:53.9,5088:1.7,10469:11.4,3575:36.8,5101:51.3,4825:1.3,11987:62.9,10518:77.7,5871:6.3,5873:5,4889:1.7,3560:14.7,4776:3.2,3570:28.5,5087:2.1,5872:4.8,4619:2.5,4968:3.3,4705:2.2,4630:2.8,17875:5.4,5080:1.5,3565:14.5,4985:2.4,5061:1.4,5094:1.6,5060:0.9,5058:1.3,5098:1.0,5091:1,5083:1.2,4827:1.6,4891:2.6,4894:1,5095:0.9,5086:1.1,5055:2.3,4887:1.9,19298:0.5	3337
W	Paramount_Gallu	183	1	10468:12.3,3580:15.9,4851:61.4,3558:215.6,4887:2.2,18787:64.1,10896:76.6,3565:30.9,5871:6.3,4827:2.6,3560:36.9,10615:59.8,5101:50.7,5906:53.6,17875:4.7,3575:28.4,4968:2.8,3570:13.5,5058:1.3,5872:6.6,5055:1.9,5061:1.3,4894:1.5,4776:3.8,5060:1.5,5087:2.7,5873:4.6,5083:0.9,4705:2.5,4985:2.9,5098:1.4,5080:2.2,5086:1.2,4889:1.6,5094:1.9,5095:0.9,4619:2.9,5091:0.6,18786:0.4,5088:1.2,4630:2.1,4891:2.3,4825:0.7	3630
W	Paramount_Harpeia	183	1	11986:74.2,653:2.2,3546:3.6,5906:84.3,3550:11.8,734:14.9,745:1.6,5871:4.1,801:1.3,3529:11.3,5088:0.4,3579:4,3563:6.6,703:2.4,5873:2.4,652:2.1,810:0.7,732:9,784:2.2,5098:0.7,5083:0.7,10467:13.3,756:2.7,4705:1.5,741:11.3,3544:8.3,692:1.6,5058:0.8,887:1.9,3573:6.5,700:2.8,3568:3.8,4827:1.2,4891:1.8,645:1.1,17875:3.7,797:2.1,3574:9.9,4887:1.4,2408:1.2,5055:1.1,805:1.7,5060:1.1,4173:1.4,942:0.2,4172:1.0,4776:2.1,774:0.5,2496:0.5,4825:1.0,5872:2.8,776:0.3,5080:1.4,738:1,5061:0.6,737:1.4,4889:1.3,740:2.5,770:0.5,791:1.8,5086:0.5,644:1.5,4968:1.7,4175:1,902:1.2,4630:1.7,773:0.5,2189:0.6,5087:1.9,866:1.2,823:0.8,803:1.2,4985:1.5,654:1.7,4894:0.9,769:0.4,702:2.1,844:0.3,2188:0.5,4619:1.3,895:1.1,802:1.6,2198:0.5,5091:0.5,5094:1.3,830:0.2,771:0.4,4174:0.5,1465:0.2,1132:0.8,772:0.2,775:0.3,5095:0.3	2830
W	Paramount_Ironclad	183	1	734:15.8,5906:82.5,3546:3.2,810:1.2,19782:73.7,3532:12.4,741:13.1,4887:1.7,3550:9.9,702:2.9,766:7.7,19176:14.2,745:1.4,5061:1,5871:3.3,740:3.1,738:1.5,4891:1.5,654:1.9,3564:6.8,732:11,3579:9.4,3573:3.5,4776:2.6,692:1.3,5094:1.4,791:0.9,703:3.2,5873:2.5,4630:1.1,797:1.3,737:1.6,652:1.6,823:0.6,5872:2.9,4968:1.8,5098:0.8,4174:0.7,802:1.8,4894:1.2,887:1.6,2188:0.6,4173:1.5,5087:1.2,756:2.8,4619:1.3,2189:0.3,5083:0.9,5086:0.7,895:0.9,700:2.6,866:1.4,3574:3.4,5055:1.6,784:2,17875:3.4,3563:3.4,2496:1.2,803:1.4,5080:1.6,645:1.2,769:0.3,801:1.3,2408:1.3,1132:1.3,830:0.6,4175:1.0,772:0.4,773:0.3,653:1.9,5060:0.9,805:1.1,4985:2.2,4827:1,5088:0.6,902:1.4,5091:0.4,5058:0.5,4889:1.3,2198:1,771:0.5,4172:0.7,1465:0.3,644:1.4,4705:1.2,4825:0.8,5095:0.4,776:0.4,770:0.3,775:0.4,774:0.1,844:0.1,942:0.2	3156
W	Paramount_Mantis	183	1	11053:13.2,3550:12.8,5906:84.2,10517:75.5,741:9.8,4619:1.4,3583:9.5,3546:8.1,5055:1.5,5871:3.4,645:1.6,3544:3.1,653:2.6,866:1.5,902:0.9,3564:3.4,5094:1.4,4776:2,805:1.4,745:2.1,2496:0.9,734:14.8,3578:6.9,4985:1.4,700:2.8,4891:1.9,5061:0.4,4825:0.6,4705:1.5,5060:1.1,3530:11.6,756:2.4,4630:1.5,732:11.2,3559:3.4,887:1.5,797:1.8,4968:2.3,803:2,652:1.5,17875:2.8,4827:1.3,3569:4.2,5098:0.9,810:1.3,740:3.5,791:1.5,2198:0.9,5087:1.7,702:2.2,5873:3,5058:1.0,895:1.2,4174:0.5,703:2.6,5088:1.2,4894:0.6,801:1.2,644:1.3,769:0.5,802:1.4,5086:0.6,5872:3.3,2408:1.2,776:0.4,1465:0.3,654:1.9,4889:1.0,771:0.3,4175:1.2,2189:0.6,5083:0.6,5080:1.2,823:0.6,4173:1.4,738:1.1,4887:0.7,737:1.2,773:0.3,692:1,775:0.4,2188:0.6,784:1.6,4172:0.6,774:0.3,770:0.1,5091:0.7,1132:0.5,830:0.5,942:0.1,5095:0.2,844:0.3,772:0.1	2800
W	Paramount_Naraka	183	1	810:10,18460:120,5871:10,4174:20,3578:10,732:30,5906:30,3550:10,692:10,766:10,4889:20,702:10,3569:10,3531:10,734:10,654:10,741:10,791:10,700:10	10
W	Pascerpot	217	1	3191:62.4,3206:47.4,3202:48.2,3196:49.2,11646:16.2	13457
W	Patripatan	77	1	2488:32.9,927:22.3,4377:11.7,863:7.2	1882
W	Pazuzu	288	1	27514:129.3,9084:143.9,9085:341.5,9086:124.4	41
W	Peirithoos	289	1	9084:153.1,9085:320.1,22263:20.5,9129:19.6,27537:19.2,9117:29.9	224
W	Phanduron_the_Condemned	77	1	2488:30.7,940:20.1	1613
W	Phasma	5	0	825:35.4,4788:21.5	65
W	Pit_Antlion	7	0	1649:66.7,1616:33.3	9
W	Plodding_Funguar	270	1	4375:9.2,4373:19.9,4374:47.9,2957:6.9	11125
W	Podarge	266	1	4061:18.8,3974:514.3,3975:118.4,6181:14.3,4060:16.4,6246:59.2,6182:13.5,6180:18.4,21040:6.6,4059:23.6,28649:4.1,28604:4.6,20813:9.1	740
W	Poison_Funguar	2	0	4373:14.4,4374:29.3	229
W	Poisonhand_Gnadgad	149	1	12923:92.1,13728:10.7	178
W	Polar_Hare	5	0	4358:27.4,856:15.7,4382:6.8	3356
W	Prickly_Pitriv	288	1	9084:108.3	12
W	Protozoan	1	0	637:50	4
W	Provoker	22	0	1723:192.1,1761:57.7	227
W	Puca	288	1	9084:72.7,9085:263.6,9086:31.8,28477:47.7	44
W	Pungent_Fungus	269	1	853:11	173
W	Purgatory_Bat	12	0	922:46.5,891:19.2,1063:8.1,924:11.1,930:6.1	99
W	Purgatory_Bat	9	0	922:31.1,891:14.5,1782:3.5,930:1.3	318
W	Qaitu	15	0	825:27.3,2905:9.3,529:4.8,940:16	4975
W	Quiebitiel	134	1	1569:31.8,1557:38.3,1566:30.3	7294
W	Quu_Domi_the_Gallant	151	1	16820:87.8,15737:16	131
W	Rambukk	77	1	2488:33.7,859:34.5,895:10	1778
W	Raskovnik	15	0	2937:147.4,11553:46.8,11555:10.7,1133:2.6,1311:1.6,1829:2.1,645:2.1,830:1.7,4272:1.9,5152:2.3,1633:2.9,1740:1.8,1997:2.4,887:2.6,4377:1.9,823:1.8,1634:1.9,1294:1.8,2513:1.9,942:1.1,1256:0.1,1257:0.1,1255:0.1,1262:0.1,729:0.1,1260:0.1,1258:0.1,646:0.1	2052
W	Raven	4	0	847:28.8,4570:6.3	1529
W	Razorback	15	0	4362:25.2,1623:7.2,2911:6.8	36863
W	Revetaur	288	1	26795:21.5,9085:331.6,22251:25.3,9084:130.4,27103:20.3,27283:34.2	79
W	Rotting_Huskarl	78	1	5415:15.3	11672
W	Ruea	289	1	9084:149.3,10772:22.1,9085:324.4,8764:34.3,8791:22.1,27522:19.7	213
W	Sabertooth_Tiger	2	0	861:15.3,884:30.9	901
W	Sabotender_Royal	291	1	6488:167.9,26018:38.7,9210:34.9,25640:38.7,9212:141.5,6486:61.3,6487:31.1,27498:27.4,9211:27.4	106
W	Sand_Lizard	7	0	926:24.6,4362:11.4,852:6.3	5272
W	Sang_Buaya	291	1	6488:173,9210:51.9,9212:138.3,6486:61.5,27142:32.9,25641:45,9211:30.4,6487:39.3,27546:11.9	1281
W	Sarcophilus	15	0	11526:27.4,645:1.5,1633:5.9,942:2.2,5152:2.2,1311:0.7,1740:3,1634:0.7,4272:2.2,1294:0.7,4377:0.7,1623:1.5,887:1.5,823:0.7,1997:1.5,1133:0.7,830:0.7	135
W	Sargas	7	0	2812:8.2,2811:5.9	269
W	Sarsaok	291	1	6488:95.2,9211:179.5,9212:61,21686:36.3,6487:229.5,9210:32.2,21021:28.8,6486:50.7,22271:46.6	146
W	Satiator	18	0	1758:98.1,1721:120.1	667
W	Sava_Savanovic	289	1	9084:135.7,27524:25.2,9085:353.8,9114:30.8,26160:29.4,9119:21	143
W	Schah	291	1	25730:50,9130:104.5,21687:77.3,6486:209.1,6487:195.5,6488:236.4,25920:45.5,22055:36.4	22
W	Schorl_Umbril	273	1	3935:22.7,2957:10,3917:10.5	4930
W	Scowlenkos	5	0	921:55.8,935:12.3,557:26.5	2713
W	Seaboard_Vulture	25	0	4570:14.5,847:26.1,4104:0.0	98774
W	Seether	16	0	1610:5.7,1689:21.3,1612:17.8,1609:5.6,1611:4.4,1613:14.9,1606:6.2,1607:5.4,1608:5.7	3665
W	Seether	18	0	1687:21.5,1610:5.5,1608:5.9,1613:16.6,1609:6.1,1607:6.2,1612:17.2,1606:6,1611:5.7	10453
W	Seether	20	0	1611:6.2,1613:18.3,1688:24.1,1607:6.6,1608:6.6,1612:18.6,1606:6.7,1609:6.1,1610:6.3	9566
W	Seether	22	0	1613:11.7,1609:3.7,1610:2.8,1611:3,1688:15.7,1606:4.2,1608:3.3,1612:12.1,1607:3.4	2177
W	Seiryu	289	1	26320:17.4,9130:37.7,9084:76.8,9085:214.5,9086:71,27133:27.5,20699:14.5	69
W	Seiryu	77	1	2488:33.1	332
W	Sekhmet	7	0	16374:13.7	146
W	Sekhmet	77	1	2488:32.1,4377:13.3,927:20.9,863:7.2	2017
W	Selkit	291	1	27497:35,9211:135.2,9212:46.6,6487:172.7,6488:62.2,9210:29.8,26173:24.5,6486:36.1,25842:41.9	534
W	Sengann	24	0	2843:10.7	233
W	Sensual_Sandy	288	1	20600:29.8,9084:166,9085:325.5,9086:53.2,21273:31.9,20939:25.5,28417:25.5	47
W	Serpopard_Ninlil	288	1	9085:175,9084:50	8
W	Serra	4	0	15347:18.8,4484:2.4,868:8.6	824
W	Serra	77	1	2488:30.4,4484:5.8,868:15.2	1753
W	Shadow_Funguar	15	0	2908:4.9,5682:15.5,4373:15.7	87451
W	Shadow_Lizard	15	0	2490:0.2	245861
W	Shankha	4	0	16187:14.9	1091
W	Shatterskull_Mippdapp	85	1	16320:50.9	55
W	Shen	4	0	14469:86	314
W	Shii	77	1	2488:31.8,858:11.3,940:7.1	1527
W	Shimmering_Tarichuk	265	1	3974:494.7,28524:12.4,3975:113.7,6038:30.6,27919:5.1,4059:18.9,4060:13.5,6182:4,4061:12,6181:3.9,6180:3.9	772
W	Shockmaw	288	1	27289:42.9,9075:50,9084:173.8,9085:361.9,9086:140.5,27464:54.8,27511:47.6	42
W	Shrieker	2	0	4374:32.5,4373:15.4	533
W	Siranpa-Kamuy	15	0	11639:25.9,1633:1.9,1997:2.8,823:1.9,4272:2.8,1634:2.8,5152:0.9,4377:2.8,1311:3.7,942:2.8,1740:1.9,1133:0.9,887:1.9,1829:0.9,1294:1.9,645:2.8	108
W	Skewer_Sam	77	1	2488:34.3,4435:20.7,842:13,854:1.2	1916
W	Skull_of_Envy	77	1	2488:31.2,880:21.3,940:12.4	1892
W	Skull_of_Gluttony	77	1	2488:30,940:12.1,880:17.9	1837
W	Skull_of_Greed	77	1	2488:33,880:20,940:13.7	1821
W	Skull_of_Lust	77	1	2488:32.3,880:19,940:14.7	1757
W	Skull_of_Pride	77	1	2488:32.9,940:12.4,880:19.4	1922
W	Skull_of_Sloth	77	1	2488:31.8,940:13.1,880:19.5	1776
W	Skull_of_Wrath	77	1	2488:32.2,940:11.7,880:17.2	1801
W	Skvader	5	0	2821:14.7,2820:17.6	34
W	Slumbering_Samwell	77	1	2488:33.9,505:12.9,882:5.9,4372:21.8	2825
W	Smolenkos	5	0	921:43,557:20.2,935:10.2	979
W	Snipper	1	0	936:45,4400:15,881:2.5	40
W	Snipper	11	0	936:25,4400:1.1	88
W	Snipper	2	0	936:37,4400:6.5,881:2.2	46
W	Snoll	5	0	17306:28.3,4105:0.0	8423
W	Snoll	9	0	17306:10.7	197
W	Snow_Lizard	9	0	1692:25.7,4362:11.5,852:6	910
W	Snow_Maiden	5	0	17306:59.1,15507:9.1	22
W	Snowball	9	0	17306:30.5,1064:0.5	737
W	Soaring_Dvergr	183	1	5822:2.7,11051:32.3,5906:65.8,10832:9,5820:3.5,4223:4.6,4761:1.5,4756:1.4,4890:1.0,4619:0.8,5090:0.8,5093:1.3,5056:1.4,5091:0.1,4968:0.6,5100:1.4,17893:3.6,5058:0.2,4892:1.3,4630:0.5,5087:0.5,4985:0.8,4891:0.6,5060:0.1,5085:1.3,4969:1.6,6061:0.8,4776:0.9,5080:0.5,4889:0.5,5055:0.4,4887:0.5,4827:0.3,5006:1.2,5097:1.1,5083:0.1,5095:0.2,5054:0.8,5094:0.3,5088:0.1,5098:0.1,5061:0.0,5086:0.0,4894:0.1,4705:0.1	3339
W	Soaring_Dweorg	183	1	17898:9.2,2198:0.9,741:11.6,5906:83.2,801:1.1,11051:31.5,734:10.2,3550:7.6,732:10.2,5006:1,3559:1.9,10516:13.8,10832:8.8,4756:0.8,5821:6.5,5823:7,5819:9.7,5088:0.5,3578:1.7,5093:0.8,703:2.1,740:2.4,6061:1.1,4890:1.0,692:0.3,3544:7.4,866:0.6,784:1.7,3583:1.0,5058:0.4,3568:3.7,745:0.8,3569:3.1,4175:0.9,4827:0.5,4705:1.3,654:1.3,700:1.3,2408:0.9,902:1.0,791:0.6,645:0.8,702:1.3,4761:1,830:0.3,773:0.4,738:0.9,756:0.7,5097:1.7,644:0.7,653:1.3,4892:1.1,5100:1.3,4887:0.6,5060:1.5,5054:0.5,803:0.8,5061:0.2,4891:0.5,802:0.9,5090:0.8,5098:0.2,766:1.9,4630:0.6,5087:0.5,5056:0.7,737:0.6,5085:0.8,4894:0.3,4825:0.9,4173:1.3,4968:0.6,5080:0.6,895:0.8,5094:0.3,4985:0.8,810:0.3,797:0.5,4172:0.3,5095:0.2,4619:0.6,774:0.2,4889:0.2,823:0.3,4969:0.5,887:1.0,805:0.6,771:0.3,5091:0.3,1132:0.3,844:0.1,652:0.8,5083:0.3,2188:0.1,1465:0.1,4174:0.1,5086:0.1,4776:0.3,2496:0.8,2189:0.1,776:0.1,5055:0.3	1437
W	Soaring_Kumakatok	183	1	10832:9.8,5091:0.9,3544:7.7,5093:1.1,10894:12.2,5906:81.1,5098:0.6,3550:10.4,653:1.7,732:9.6,11051:30.2,741:12.2,5054:0.9,734:14.1,2408:0.7,5056:0.7,5819:9.1,3569:2.9,4756:1.1,5823:6.8,5085:1,756:1,5100:1.5,4175:0.7,700:1.2,4894:0.7,5087:1,5061:0.5,3568:1.5,766:2.4,803:1.7,654:0.9,866:0.9,791:0.7,5821:8.4,3559:1.5,5006:1.1,17898:5.9,802:1.3,805:1.3,5097:0.7,3578:1.5,4892:0.9,703:1.7,823:0.3,4173:1.5,887:0.9,4968:0.6,738:0.9,801:0.9,5055:0.5,4891:1,5086:0.3,895:0.6,5080:0.7,4776:1,797:0.9,702:0.8,652:1.3,4985:1.1,5090:0.5,4890:0.5,645:0.4,4174:0.7,784:1.3,692:0.4,6061:1.3,902:0.6,4630:1,740:1.2,3583:0.9,4619:0.4,5060:0.4,4827:0.4,5094:0.7,4887:0.7,745:1.1,1132:0.3,4889:0.5,737:0.8,810:0.8,4705:0.8,2496:0.7,2188:0.4,775:0.4,942:0.1,2189:0.1,4825:0.3,644:0.9,5083:0.9,4761:0.7,4969:0.4,2198:0.5,769:0.3,5058:0.3,830:0.1,5088:0.5,770:0.2,772:0.3,5095:0.1,4172:0.3,844:0.2,773:0.2,774:0.1,776:0.1	1487
W	Soaring_Naraka	183	1	3550:16.3,5872:3.2,734:20.9,11051:25.9,5906:30.7,3568:4.6,741:15.8,766:3.5,10832:9.1,10833:19.5,703:2.4,3544:10.6,737:1.6,18459:6,802:1.9,17875:2.3,4968:0.8,3578:2.7,776:0.2,887:1,692:1,774:0.3,5094:0.8,740:1.8,732:15.2,866:0.6,3531:8.3,5091:0.6,823:0.3,5088:0.4,3569:6.5,805:1.1,803:1.1,5058:0.4,902:0.9,5083:0.5,797:1.3,5080:0.7,653:1.8,3559:5.1,5873:3.3,745:1.6,801:0.8,4705:0.9,4630:1,756:1.7,700:2,4985:0.8,5087:1,5871:3.3,4894:0.2,4619:0.6,652:1.2,3583:2.2,810:1.4,4173:1.4,644:1.2,702:1.8,4776:1.3,5061:0.6,773:0.3,4891:0.9,645:1.2,769:0.5,4175:0.8,2408:1.1,4887:0.6,784:1.4,1132:0.4,770:0.3,738:1.1,5060:0.8,772:0.2,654:1.4,2198:0.8,791:0.9,4174:0.5,2188:0.2,4889:0.7,5098:0.4,844:0.2,2496:0.7,4827:0.8,2189:0.3,830:0.3,895:0.6,5086:0.3,775:0.1,5095:0.4,5055:0.7,771:0.1,1465:0.1,4825:0.2,942:0.1,4172:0.4	4347
W	Soaring_Strigoi	183	1	11051:33.3,805:0.8,740:1.5,4968:1.7,10832:11.4,703:1.6,5906:77,5819:10.2,756:1.5,10895:11,766:2.1,2198:0.9,654:0.9,5091:0.5,5093:1,942:0.2,3569:2.2,3568:1.5,4891:1.1,734:12.7,702:1,3550:9.3,2496:0.7,5085:0.7,3583:1.7,5823:6.6,741:9.8,902:0.7,4761:1.1,3544:6.2,732:10.6,17898:7.8,4985:1.2,3578:1.8,4827:1.4,5095:0.4,4894:0.8,2188:0.4,5090:0.9,5094:0.7,772:0.3,5054:1.2,5821:7.1,4892:1.3,4174:0.6,700:1.3,3559:2.1,802:1,5080:0.8,644:0.6,769:0.3,653:1.7,803:1.1,652:0.8,5100:1,4172:0.4,4890:0.7,810:1,645:0.9,5097:0.7,4776:1.3,4630:1.2,823:0.4,5061:0.7,895:0.6,797:0.7,801:0.7,737:0.9,1132:0.3,738:0.9,745:0.9,784:1,5087:1.3,770:0.1,4705:0.7,5055:0.3,4825:0.5,4619:0.6,887:0.4,4889:0.5,5098:0.2,4969:0.3,2408:0.4,4887:0.9,5088:0.1,5006:0.3,5056:1.5,4173:0.8,844:0.2,830:0.1,5086:0.3,866:1.7,6061:0.6,2189:0.4,5058:0.2,5083:0.4,773:0.2,791:0.6,4175:1,776:0.1,771:0.3,5060:0.2,4756:0.3,692:0.3,774:0.1	1170
W	Sods_Limule	15	0	2889:7.8,2914:7.8,2888:1.8	11219
W	Soulflayer	78	1	5415:15.6	38222
W	Soulsender_Fugbrag	185	1	1452:44.3	704
W	Sozu_Terberry	159	1	1119:104.5,1162:52.6,4902:47.4,1443:13.5	133
W	Specter_Bat	2	0	891:33.3	3
W	Spider_Wasp	2	0	846:29,925:3.2	31
W	Spinous_Pugil	2	0	868:16.2	328
W	Spunkie	2	0	928:105.3,17316:23.7	76
W	Srei_Ap	5	0	4788:17.3,825:30.8	52
W	Stag_Beetle	2	0	846:36.5,894:9.2	455
W	Stagdella	2	0	4109:28.6	7
W	Steelbiter_Gudrud	149	1	16853:93.4,13615:7.9	76
W	Stegotaur	27	0	1877:6.1,1620:7.4,1697:12.5	1947
W	Stirge	11	0	922:35.8,891:19.6,924:5,930:2.2	179
W	Stray	22	0	1688:0.3	12456
W	Strophadia	291	1	6488:43.8,9210:185.4,27547:29.7,6486:247.4,20579:30.7,9212:30.7,22134:21.9,6487:81.8,9211:53.1,21854:30.2	192
W	Stubborn_Dredvodd	1	0	15296:100,15326:37.5,14667:31.2	16
W	Sturdy_Pyxis	15	0	2490:16	846
W	Stygian_Demon	5	0	4897:9.3,886:8,902:11	237
W	Succubus_Bats	12	0	891:17.2,922:35.9,924:8.6,930:1	198
W	Succubus_Bats	5	0	922:24.8,924:8,891:14.8,930:1.1	714
W	Supernal_Chapuli	261	1	3974:504.9,3975:112.8,28198:4.9,28059:4.9,6027:56.2,28523:7.5,4059:27.4,6181:6.5,4060:21,6180:7.6,4061:22.4,6182:7	6559
W	Surly_Craklaw	272	1	8998:27.5,3933:12.3,2957:25.9	528
W	Suzaku	289	1	26161:16.2,9084:78.8,9085:178.8,9086:68.8,20893:17.5,27489:21.2,9130:23.8	80
W	Suzaku	77	1	2488:31.7	353
W	Swashstox_Beadblinker	12	0	15371:111.8,1781:23.5,13172:23.5	17
W	Sword_Sorcerer_Solisoq	12	0	2815:17.3,2811:23.1,2819:9.6	52
W	Taelmoth_the_Diremaw	291	1	25841:44.4,9211:137.1,9212:49.6,6487:175.4,6488:65.2,26017:28.4,27140:35.9,6486:37.1,9210:31.2	423
W	Tangata_Manu	288	1	9084:128.6,9085:331.4,27102:25.4,27282:29.2,28474:24.9,26794:24.3	185
W	Tarasque	77	1	926:22.4,2488:32.5,852:7.5,4362:15.3	969
W	Tartarus_Eft	4	0	1623:8.3,1741:31.7,4362:16.8	1151
W	Taurus	27	0	1620:6.1,1697:11.9,1877:6.7	997
W	Tavnazian_Ram	24	0	859:27.5,895:9.5,5208:36.1,531:7.3	1760
W	Tavnazian_Sheep	24	0	4372:22,505:14.3,5154:2.5,882:3.4,4378:7.7	2928
W	Tavnazian_Sheep	25	0	4372:26.6,505:18.7,4378:8.1,882:4.9,5154:1.8	1105
W	Taxet	261	1	3974:359.7,3975:81.1,28663:3.6,28582:5.4,6030:20.3,20778:4,21053:3.1,4060:11.9,4059:14.1,4061:12.3,6181:3.8,6180:4.4,6182:3.8	3719
W	Teine_Sith	4	0	928:110,17316:40	10
W	Teles	291	1	27143:73.3,9130:106.7,20592:46.7,6486:240,6487:226.7,6488:200,27499:53.3,20889:40	15
W	Tempest_Tigon	2	0	16026:25	28
W	Tenodera	289	1	8784:34.7,9084:150.8,9085:325.8,8781:30.6,22264:22.6,28410:22.6	124
W	Teporingo	77	1	2488:32.8,4358:21.1,856:12.6	2558
W	Thickshell	1	0	881:5.1,4400:16.3,936:26.5	98
W	Thinker	16	0	1720:7.4,1687:16.6,1612:1.9,1688:16.6,1613:2.1,1610:2,1608:1.3,1609:2.1,1611:2.2,1607:1.8,1606:1.9	3584
W	Thinker	22	0	1607:1.8,1688:13.7,1723:5.3,1687:15.8,1606:1.7,1610:1.6,1613:1.6,1609:2.3,1611:2.1,1612:1.6,1608:1.4	1777
W	Thousand_Eyes	9	0	914:50.1,939:9	913
W	Thousandarm_Deshglesh	140	1	16856:103.2,13227:3.2	124
W	Thunder_Elemental	1	0	4108:120.9	67
W	Thunder_Elemental	11	0	4108:161,1062:3.7	295
W	Thunder_Elemental	12	0	4108:177.8,1063:2.2	45
W	Thunder_Elemental	2	0	4108:140.9	492
W	Thunder_Elemental	24	0	4108:143.7	638
W	Thunder_Elemental	25	0	4108:143.8	242
W	Thunder_Elemental	27	0	4108:163.6	77
W	Tiamat	7	0	1816:75,27456:75,903:25,1311:25,1110:25	4
W	Tococo	77	1	847:20.9,2488:33.5,4570:13	1787
W	Tomb_Mage	7	0	4759:11.5,880:35.4,940:17.7	192
W	Tomb_Warrior	7	0	880:35.2,940:16.8,4107:0.4	250
W	Tonberry_Bedeviler	15	0	1119:42,2490:2,1162:14.5,1443:3.4	234676
W	Tonberry_Lieje	15	0	2944:149.6,1119:1.7,11550:47.6,1997:1.7,11739:13.1,1133:2.3,830:1.3,1634:3.8,5152:2.9,1829:2.2,942:2.1,823:1.5,1311:2,4377:2.6,645:1.5,1294:2,1633:3.7,1162:0.4,729:0.1,1740:1.7,4272:2.2,887:1.8,1258:0.1,1443:0.1,1261:0.1,1257:0.1,1255:0.1,739:0.1	1873
W	Toucan	4	0	847:23.8,4570:6.4	4838
W	Tracer_Antlion	7	0	1616:1.4	1991
W	Tracker_Antlion	7	0	1616:7.1,1649:1.7	9198
W	Tragopan	4	0	4570:7,847:25.3,4104:0.1	1185
W	Transcendent_Scorpion	261	1	3974:294.4,3975:66.2,6028:33.6,28520:9.9,27918:3,6181:2.6,6180:3.9,4059:11.1,4060:8.5,4061:8.4,6182:3.1	2491
W	Treasure_Chest	9	0	1693:40.3,1064:8.6	590
W	Trench_Antlion	7	0	1649:30.3,1864:29.1,1616:13	1002
W	Tres_Duendes	27	1	17510:49.8,17794:50.2,18007:50.9	273
W	Triangle_Crab	2	0	936:18.8	16
W	Trickster_Kinetix	77	1	19102:3,18003:3.9,18426:2.4,18754:2.4,18720:1.2,18944:1.5,18492:2.7,18590:1.8,18851:4.2,17742:2.1,18753:0.9,17743:2.1,18589:1.2,17744:4.8,18719:2.1,18443:1.5,17956:1.8,18120:0.9,18592:1.5,18034:0.6	331
W	Trompe_LOeil	159	1	644:11.1,955:11.1	27
W	Tropical_Rarab	4	0	856:14.1,4358:24.6,4107:0.1	1812
W	Trotting_Sapling	15	0	575:14.6,572:14.7,2490:1.7,953:14.8	213934
W	Tulwar_Scorpion	7	0	897:25.1,896:14.7	12056
W	Turul	15	0	11730:84.5,13573:55.8,3212:52.7,4486:0.6,3211:52.8,646:1.3,836:1.1,2750:6.3,2753:0.9,14337:20.6,2824:1.4,1258:1.6,1312:0.9,1255:1.4,1841:1.2,1262:1.0,739:1.4,1257:1.5,2359:0.6,1256:1.4,1261:1.1,685:0.9,1259:1.2,1469:0.5,1260:1,2752:0.7,2534:0.8,729:1.4	4307
W	Tutewehiwehi	265	1	3974:496.6,3975:114.7,21389:6.4,20739:7.2,6039:29.8,21005:5.4,21288:4.5,4061:8.6,6180:3.5,4060:8.1,4059:8.2,6182:2.2,6181:2.5	1180
W	Tyrannotaur	5	0	1620:19.6,1621:8.5	1020
W	Uleguerand_Tiger	5	0	884:27.9,1725:7.3,861:15	47882
W	Umdhlebi	288	1	20848:44.9,9084:160.9,22252:33.3,9085:356.5,9086:33.3,21156:37.7	69
W	Undead_Crab	55	1	1889:12.4,4400:32.4,881:16.5,1193:2	346
W	Undead_Leech	55	1	924:19.8,930:7.9,1125:1.6	378
W	Undead_Slime	55	1	637:27	152
W	Undead_Toad	55	1	940:27.5,849:10.8	102
W	Underwood_Eruca	263	1	4357:50.8,4047:21.9,816:9.9,2957:4.7	12744
W	Upyri	25	0	14443:103.2,14783:7.1,15338:44.7,15197:42.6	340
W	Uragnite	3	0	888:29.7,1618:5.9	555
W	Urmahlullu	288	1	9084:135.7,9085:369.4,9086:124.5,27783:40.8,28415:39.8,9075:44.9,26963:45.9	98
W	Usurper	45	1	11511:98.3,16380:79.7,15428:38.4,1257:2.9,3223:60.5,3224:8.2,1258:2.3,1262:0.9,2490:1.3,1469:0.6,1312:2.1,739:2.1,1260:2.7,1841:1.3,1256:3,1255:0.9,2824:1.1,836:1.5,1261:0.6,1259:0.9,4486:0.8,2359:0.4,2534:0.2,729:0.9,685:0.2,646:0.6	526
W	Vampire_Bat	24	0	891:50,922:37.5,924:12.5	8
W	Vampire_Bat	25	0	891:21.7,924:17.4,922:17.4	23
W	Vampire_Bat	27	0	922:25,891:13.9,924:10.2,930:1.9	108
W	Vampire_Bat	9	0	1782:6.8,922:33,891:18.6,1064:0.9,930:1.4	221
W	Vanquished_Einherjar	78	1	5415:15.3	13084
W	Variable_Hare	5	0	4358:30.2,4382:7.6,856:15.7,4107:0	54989
W	Veiled_Amphiptere	183	1	5906:71.5,4969:1.4,19781:35,11983:10.8,4892:1.6,4756:1.3,5822:3.7,5054:1.5,5820:4.9,5085:1.8,4223:5.6,5087:0.7,5060:0.2,5006:1.8,5097:2,5100:2.4,4825:0.1,4630:0.7,17893:3.9,4705:0.4,5093:1.5,6061:1.1,4761:1.7,4827:0.5,5056:1.5,5090:1.2,4890:1.2,5080:0.5,4776:0.9,4985:0.5,5061:0.2,5055:0.5,5094:0.3,4887:0.6,4891:0.6,4889:0.6,5086:0.1,4894:0.2,4619:0.7,5091:0.1,4968:0.7,5098:0.1,5088:0.0,5095:0.1,5083:0.1,5058:0.1	4863
W	Veiled_Gigaworm	183	1	17898:7.3,5819:10,5906:80.2,732:10.5,3550:11.5,766:8.8,738:1,19781:34.7,3546:2.5,4619:1.2,10994:12.3,741:12.9,3579:2.9,2198:0.6,703:1.8,4776:1.2,5823:6.7,803:1.2,734:13.6,2188:0.2,810:0.7,5006:0.8,5094:0.8,2496:0.6,740:2.3,4968:0.7,11983:9.8,1132:0.2,4969:0.6,653:1.3,4985:0.7,737:1.2,797:0.9,4887:0.8,4630:0.8,4172:0.4,5821:6.8,5087:0.9,802:1.2,4891:1.2,771:0.4,5056:1.2,745:0.7,3564:2.2,4174:0.3,5097:1.1,3563:1.2,756:1.7,5091:0.3,773:0.2,5100:1.6,652:1.1,5093:1.3,895:0.5,4173:0.6,692:0.9,5080:0.5,791:0.8,823:0.5,2408:0.4,774:0.3,5058:0.4,645:0.5,4827:0.5,6061:0.8,4892:0.6,887:1.1,5090:0.7,4175:0.9,4756:0.9,702:1.7,4761:1,3574:1.2,4890:0.7,5095:1,770:0.2,700:1.6,902:0.6,5083:1.0,654:1,5060:0.8,4705:1.1,5088:0.4,801:0.4,784:1.5,644:0.7,5098:0.4,4894:0.5,844:0.3,866:0.5,5085:0.7,4889:0.7,5055:0.3,1465:0.4,3573:1.1,4825:0.5,5061:0.4,5054:0.7,805:0.6,942:0.3,769:0.3,772:0.2,5086:0.2,2189:0.3,830:0.1,775:0.0,776:0.2	2972
W	Veiled_Ironclad	183	1	766:10.9,19781:33.5,734:28.8,732:21.1,741:22,791:1.1,11052:4.9,5906:36.2,3574:2.2,692:0.7,5872:4.7,10805:20.4,802:1.5,887:1.4,3579:6.7,703:2.5,17875:4.9,5058:0.9,3550:20.8,3563:2.5,5060:1.2,803:0.7,4827:1,11983:9.4,5873:4.6,5871:6.2,4776:2.1,2198:0.8,645:1.0,3564:4.6,737:1.4,4705:1.4,3546:3.7,702:2.2,4889:1.5,740:2.5,652:1.6,3573:2.9,756:2,4619:1.7,797:1.0,745:1.8,4887:1.5,2188:0.4,5088:1.0,5095:0.8,700:2.1,738:0.6,5087:1.7,5080:1.5,5094:1.0,4968:2.1,895:0.9,4175:1.1,810:0.9,4825:0.7,4174:0.5,2496:0.7,775:0.3,4891:1.9,654:1.3,844:0.2,801:1.1,5083:0.9,5098:0.6,823:0.7,4173:1.5,902:0.6,5061:0.6,5086:0.6,653:1.9,4985:1.9,784:1.6,805:1.1,4630:1.7,5055:1.2,866:0.8,771:0.3,1132:0.4,644:0.8,774:0.2,5091:0.6,942:0.2,2408:0.7,4894:1.1,2189:0.5,4172:0.7,773:0.3,772:0.3,830:0.3,776:0.3,770:0.3,769:0.2,1465:0.1	7478
W	Veiled_Ixion	183	1	5090:1.2,5906:74.6,5097:1.2,19781:34.1,4890:1.3,11983:10.3,5100:2.2,5080:0.3,4776:0.9,4968:0.8,5085:1.4,4761:2.1,4705:0.6,4891:0.5,5820:3.8,5006:1.4,4223:5.6,4630:0.6,5822:4,4887:0.6,5091:0.1,17893:2.9,5056:1.6,5095:0.1,4969:1.1,5058:0.3,4892:1.2,6061:1.5,4985:0.7,4756:1.5,4894:0.1,4619:0.5,4889:0.5,5087:0.7,5054:1.0,5098:0.1,5093:1.3,5055:0.4,5094:0.4,4827:0.3,4825:0.2,5088:0.1,5060:0.2,5061:0.1,5086:0.1,5083:0.0	4546
W	Veiled_Sanguiptere	183	1	5906:82.2,4630:0.7,766:7.6,5819:10.3,19781:31.9,3550:11.5,734:15.3,741:10.8,11983:11.1,5083:0.8,10614:13.1,745:1.4,3546:2.8,895:0.6,3574:1.0,740:1.7,4969:0.8,5086:0.3,5821:8,4172:0.4,4887:0.7,4890:0.9,738:0.8,4968:1.2,654:1.1,732:10.7,692:0.9,5094:0.7,4173:1.1,653:2,770:0.2,5060:0.6,4827:0.6,700:1.1,802:0.9,737:1.2,810:0.8,702:1.1,5093:1.3,5091:0.5,4756:0.8,2189:0.5,5080:0.4,4705:0.6,2496:0.5,1132:0.6,6061:0.6,4761:1.1,756:1.5,4891:1.2,5823:6.1,5098:0.5,5085:1.1,17898:5.6,784:0.8,2408:0.8,5087:0.7,4619:0.9,3579:2.8,644:0.7,645:0.7,703:1.7,5097:1.1,5088:0.5,3564:1.9,5006:0.7,5100:1.3,801:0.9,774:0.2,652:1.2,803:0.6,797:0.7,791:1,5090:0.5,902:0.6,4776:1.1,4174:0.4,5095:0.5,4894:0.6,5054:0.8,4889:0.5,805:0.6,5058:0.5,3573:1.2,4985:0.7,830:0.5,866:0.6,4825:0.4,4892:1.2,2188:0.2,5055:0.7,5061:0.6,5056:0.8,3563:0.9,4175:0.8,823:0.2,1465:0.2,775:0.2,776:0.2,887:0.9,2198:0.5,773:0.3,769:0.2,772:0.2,942:0.1,771:0.1,844:0.2	3780
W	Velkk_Defiler	266	1	20772:21,3928:21.9,2957:5.3	14580
W	Velkk_Inquisitor	266	1	3929:22.4,21191:22.5,2957:5.4	4269
W	Velosareon	134	1	1562:38.8,1568:31.9,1565:28.7	5949
W	Venomfang	65	1	2817:15.9,2816:12.7	395
W	Vidala	288	1	9084:140.9,9085:326.3,26950:30.1,27552:19.9,27287:20.8,27457:33	342
W	Vinipata	291	1	9130:100,25655:47.4,6486:231.6,6487:173.7,6488:215.8,21022:63.2,21905:57.9,21073:31.6	19
W	Virava	289	1	27538:12.1,9084:150.5,9130:58.6,9086:130.3,9085:375.3,8773:26.3,9111:22.7,8788:27.3,25704:22.7,21083:16.2,27320:18.2	198
W	Viridis_Wyvern	15	0	1122:15,1124:7.3,2490:1.8	28284
W	Viscous_Clot	4	0	1633:8.7	1061
W	Vodyanoi	1	0	15368:11.9,14335:19	42
W	Voluptuous_Vivian	77	1	2488:32.8,920:39.4	1015
W	Voso	288	1	9084:200,9085:100	2
W	Vyala	288	1	9084:141.5,26949:31.9,9085:311.7,27286:35.1,27553:37.2	94
W	Wailer	22	0	1723:164.4,1760:46.7	45
W	Wake_Warder_Wanda	77	1	2488:29.7,881:13.7,4400:20.6,1193:1.2	2785
W	Wanderer	16	0	1607:5.3,1613:16.2,1687:21.8,1606:5.8,1612:16.8,1611:5.7,1609:5.7,1608:5.7,1610:5.5	8154
W	Wanderer	18	0	1613:17.3,1688:22.2,1612:17.3,1606:6,1610:6.2,1608:6.1,1607:6.2,1609:6,1611:6.1	28390
W	Wanderer	20	0	1613:18.4,1689:23.4,1612:18.4,1609:6.5,1606:5.9,1607:6.1,1608:6.5,1611:6.3,1610:6.4	10798
W	Wanderer	22	0	1608:4.5,1612:13.3,1689:17.3,1606:5.4,1609:4.5,1613:11.7,1610:4.9,1607:4.7,1611:4.6	1620
W	Waraxe_Beak	77	1	2488:31.5,4435:21.9,842:12.3,854:1.3	2061
W	Warder_of_Courage	289	1	27545:62.5,9084:119.6,9085:378.6,9086:137.5,22196:46.4,19209:41.1,20932:53.6,20887:39.3,25728:17.9	56
W	Warder_of_Dignity	289	1	9084:247.2,9085:120,27503:11.8,27622:9.8,26013:15.9	559
W	Warder_of_Faith	289	1	9084:260.4,9085:118.9,22269:11.3,26007:17,27502:21.7	212
W	Warder_of_Fortitude	289	1	9084:260.3,9085:117,26006:15.7,27544:11.8,27146:20.1	229
W	Warder_of_Hope	289	1	27147:12.4,9084:244.8,9085:127.7,26009:13.7,26325:13.1	620
W	Warder_of_Justice	289	1	22195:10.1,9084:243.3,9085:138.8,26008:11.8,25653:16.3	178
W	Warder_of_Love	289	1	9084:239.6,9085:139.6,25727:19.4,26003:12.5,26011:18.1	144
W	Warder_of_Loyalty	289	1	9084:251.5,9085:134.7,26014:13.5,26004:13.7,25729:15.4	577
W	Warder_of_Mercy	289	1	9084:248.5,9085:128.6,25654:11.7,26012:16,26171:13.4	538
W	Warder_of_Prudence	289	1	9084:119.3,9085:57.5,25853:9.9,26010:8.2,27621:4.3	233
W	Warder_of_Temperance	289	1	25852:16.6,9084:254.4,9085:115.6,26005:15.3,26170:13	307
W	Wasserspeier	289	1	28409:27.8,9084:144.4,9085:320.8,27613:31.9,9112:41.7	72
W	Water_Elemental	1	0	4109:148.1	27
W	Water_Elemental	2	0	4109:131.7	293
W	Weeper	16	0	1613:16.4,1609:5.8,1688:21.1,1606:5.6,1612:16.1,1607:5.9,1611:5.4,1610:4.8,1608:6.2	8770
W	Weeper	18	0	1611:6.1,1608:6.3,1689:22.5,1607:6.4,1613:17.5,1612:17.5,1610:6.2,1606:6.3,1609:6.2	39479
W	Weeper	20	0	1687:23.9,1613:18.7,1610:6.3,1608:7.1,1612:18.5,1611:6.6,1606:6.8,1607:6.4,1609:6.3	22997
W	Weeper	22	0	1609:4.5,1607:5.4,1613:13.2,1610:4.7,1611:4.1,1687:18.2,1606:4.8,1612:13.8,1608:3.8	2471
W	Wendigo	2	0	880:37.9,940:13.8	29
W	Wepwawet	288	1	9084:155.4,9085:331.7,26791:31.7,27099:28.7,21413:21.8,27461:28.7	101
W	White_Coney	5	0	4358:52.9,17212:20.6,4382:11.8	34
W	Wight	2	0	880:28,940:12,4824:8	25
W	Will-O'-The-Wisp	2	0	928:105.6,17316:55.6	18
W	Will-O'-The-Wykes	7	0	928:100,17316:23.1	13
W	Will-o-the-Wykes	7	0	928:100,17316:23.1	13
W	Wingrats	24	0	922:28.6	7
W	Wingrats	25	0	922:36,891:12,924:4	25
W	Woeful_Weeper	16	0	1612:3,1611:6.4,1607:3,1608:5.4,1609:2.7,1606:6.8,1610:4.1,1613:3.4	296
W	Woeful_Weeper	18	0	1607:6.2,1612:4.6,1610:6.2,1613:3.1,1608:1.5,1611:6.2,1606:1.5,1609:4.6	65
W	Woeful_Weeper	20	0	1611:5.7,1613:2.7,1610:4,1608:3.7,1609:2.4,1612:4.7,1606:5.7,1607:4.7	297
W	Woeful_Weeper	22	0	1610:6.6,1607:4.1,1611:5.6,1608:3.6,1612:3,1613:3,1606:5.1,1609:1.5	197
W	Woodland_Sage	77	1	923:21.5,2488:28.9,4448:6.1,918:12.5,701:0.9,700:0.5,702:0.1,703:0.1	1860
W	Wrathare	288	1	27555:137.5,9085:385,9086:122.5,9084:122.5	40
W	Xolotl	7	0	15182:62.6,14873:21.8,18002:3.4	179
W	Yaa_Haqa_the_Profane	151	1	13730:97.6,13732:8.9	123
W	Yal-Un_Eke	24	0	15054:8.2	61
W	Yara_Ma_Yha_Who	77	1	2488:31.7,953:21.9,575:13.5,573:6.4	1922
W	Yearner	45	1	19050:39.8,1633:3.1,4377:2.9,14042:10.3,887:2.4,942:1.7,786:1.4,812:2.4,794:2.6,804:2.2,785:3.3,1443:2,4272:1.7,813:1.5,645:1.7,787:1.5,5152:2.7,789:1.7,1262:0.1,2824:0.1,1255:0.1,729:0.1	1431
W	Yilan	289	1	9084:138.4,21084:20.3,9085:344.7,21151:9.9,20701:13,9086:22,8772:17.2,8770:11.6,20702:10.8,9115:13.7,9113:10.8	586
W	Yowie	77	1	853:13.7,2488:30.3	1493
W	Ypotryll	15	0	2912:6.6	168669
W	ZaDha_Adamantking	148	1	751:102.7,844:27,702:5.4,4748:97.3,1428:97.3,1132:33.8,700:14.9,942:27,703:17.6,866:6.8,17073:5.4,658:5.4,738:5.4,830:4.1,4172:5.4,836:4.1,895:4.1,902:5.4,887:9.5,4174:2.7,1110:9.5,737:8.1,4175:1.4,837:2.7,645:4.1	74
W	Zduhac	291	1	6488:155.1,9212:131.5,9211:29.2,25844:58.4,6486:75.3,6487:36,22270:51.7,9210:56.2	89
W	Zerde	291	1	25760:50,9130:118.8,6486:300,6487:237.5,6488:187.5,20506:100,25721:43.8,25854:43.8	16
W	Zhuu_Buxu_the_Silent	99	1	2520:9.1,16319:18.2	22
W	ZiGhi_Boneeater	143	1	12797:91.3,16934:10.3	1165
W	Ziphius	25	0	14807:43.1	65
W	ZoKhu_Blackcloud	147	1	13839:92.3,12343:9.2	936
W	Zoredonite	3	0	15300:105,17450:55,15173:70,14668:40	20
]==]
