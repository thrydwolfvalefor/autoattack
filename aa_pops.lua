-- AutoAttack: NM pops and drops -- built by tools/build_pops.py from the LandSandBoat
-- server project data (zones/*/npcs ???, mobs.yaml loot, globals/abyssea.lua). Read for one
-- command and dropped -- nothing kept in memory. Lines:
-- N name zone qm_ids x,y,z;... trade_items key_items script     (an NM and how it pops)
-- D name zone nm item:chance,... ki,... atma_ki,...           (what a mob drops; KI base 20%, red proc: always)
-- R ws skill element level jobs                                 (red proc weapon skills)
-- I id key / K id key                                           (item / key item names)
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
D	Aipaloovik	1	1	868:U		
D	Stubborn_Dredvodd	1	1	15296:A,14667:U,15326:C		
D	Vodyanoi	1	1	14335:C,15368:U		
D	Cryptonberry_Assassin_4833	2	1			
D	Cryptonberry_Assassin_4834	2	1			
D	Cryptonberry_Assassin_847	2	1			
D	Cryptonberry_Executor	2	1			
D	Hercules_Beetle	2	1	894:C,15422:U,846:VC		
D	Mycophile	2	1	14884:C		
D	Orcfeltrap	2	1			
D	Orctrap	2	1	1617:C,17792:U,15291:R		
D	Para	2	1			
D	Tempest_Tigon	2	1	16026:C		
D	Cyclopean_Conch	3	1	1618:R		
D	Harajnite	3	1	1618:U,1719:R		
D	Zoredonite	3	1	888:R,14668:C,15173:C,15300:A,17450:C		
D	Bismarck	4	1			
D	Coastal_Opo-opo	4	0	4468:U		
D	Dalham	4	1			
D	Hobgoblin_Venerer	4	0	1878:R		
D	Intuila	4	1			
D	Intulo	4	1	14759:C,15372:U,1623:U		
D	Lancet_Jagil	4	1	1668:A		
D	Peerifool	4	1			
D	Primordial_Pugil	4	1			
D	Rohemolipaud	4	1			
D	Serra	4	1	15347:U,868:R,4484:VR		
D	Shankha	4	1	16187:U		
D	Shen	4	1	14469:A		
D	Shens_Filtrate	4	1			
D	Splacknuck	4	1	16298:U		
D	Black_Coney	5	1	4358:C,17212:U,4382:R		
D	Bonnacon	5	1	5152:VC,1628:C,18052:U,15323:U		
D	Camahueto	5	1			
D	Father_Frost	5	1	17306:VC,15507:C		
D	Frost_Flambeau	5	1	2819:U,2820:U		
D	Geush_Urvan	5	1	15465:A		
D	Glacier_Eater	5	0	643:VR		
D	Isarukitsck	5	1			
D	Jormungand	5	1	647:A,647:A,647:A,647:A,17586:C		
D	Little_Wingman	5	1			
D	Magnotaur	5	1	18770:U		
D	Mountain_Worm	5	0	643:VR		
D	Mountain_Worm_NM	5	1	14886:U,1885:C		
D	Skvader	5	1	2820:U,2821:U		
D	Snow_Maiden	5	1	17306:VC,15507:C		
D	White_Coney	5	1	4358:C,17212:U,4382:R		
D	Eldertaur	6	1			
D	Mindertaur	6	1			
D	Snoll_Tzar	6	1			
D	Alastor_Antlion	7	1	15350:A		
D	Ambusher_Antlion	7	1	14467:A,1616:R		
D	Bloody_Skull	7	1			
D	Citipati	7	1	15374:U,1614:U,18001:R		
D	Executioner_Antlion	7	1			
D	Feeler_Antlion	7	1			
D	Fjalar	7	1			
D	Lioumere	7	1			
D	Muut	7	1			
D	Muuts_Hound_Warrior	7	1			
D	Muuts_Sacrifice	7	1			
D	Sargas	7	1	2811:U,2812:U		
D	Sekhmet	7	1	16374:U		
D	Tiamat	7	1	14869:C,27456:C		
D	Xolotl	7	1	15182:VC,14873:U,18002:R		
D	Armored_Hunter	8	1			
D	Gwyn_Ap_Knudd	8	1			
D	Race_Runner	8	1			
D	Shikaree_X	8	1			
D	Shikaree_X_2	8	1			
D	Shikaree_Xs_Rabbit	8	1			
D	Shikaree_Xs_Rabbit_2	8	1			
D	Shikaree_Z	8	1			
D	Shikaree_Z_2	8	1			
D	Shikaree_Zs_Wyvern	8	1			
D	Shikaree_Zs_Wyvern_2	8	1			
D	Shrewd_Hunter	8	1			
D	Swift_Hunter	8	1			
D	Gargoyle-Iota	9	1			
D	Gargoyle-Kappa	9	1			
D	Gargoyle-Lambda	9	1			
D	Gargoyle-Mu	9	1			
D	Gargoyle_5158	9	1			
D	Gargoyle_5158_10	9	1			
D	Gargoyle_5158_11	9	1			
D	Gargoyle_5158_12	9	1			
D	Gargoyle_5158_13	9	1			
D	Gargoyle_5158_14	9	1			
D	Gargoyle_5158_15	9	1			
D	Gargoyle_5158_16	9	1			
D	Gargoyle_5158_2	9	1			
D	Gargoyle_5158_3	9	1			
D	Gargoyle_5158_4	9	1			
D	Gargoyle_5158_5	9	1			
D	Gargoyle_5158_6	9	1			
D	Gargoyle_5158_7	9	1			
D	Gargoyle_5158_8	9	1			
D	Gargoyle_5158_9	9	1			
D	Goblin_Jeweler	9	0	4509:C		
D	Golden-Tongued_Culberry	9	1			
D	Gyre-Carlin_PX	9	1	1782:C,14866:U,17247:U,1626:U		
D	Nunyunuwi	9	1			
D	Diabolos_DN	10	1			
D	Diabolos_WD	10	1			
D	Diabolos_WD_2	10	1			
D	Diremite_Dominator	10	1			
D	Diremite_TSM	10	1			
D	Bugallug	11	1			
D	Bugbear_Muscleman	11	1	2827:U		
D	Bugbear_Porterman	11	1			
D	Bugbear_Strongman	11	1	15369:C,14334:U,1624:R		
D	Goblin_Preceptor	11	1			
D	Goblin_Wolfman	11	1	15506:C,507:R,508:VR		
D	Awoken_Andhrimnir	12	1			
D	Bugbear_Matman	12	1	15349:C,1781:U,1650:R,1624:VR		
D	Goblin_Collector	12	1	14889:U		
D	Mimic	12	1	1063:A		
D	Swashstox_Beadblinker	12	1	1781:U,15371:C,13172:U		
D	Sword_Sorcerer_Solisoq	12	1	2811:U,2819:U,2815:U		
D	Awoken_Ariri_Samariri_Movalpolos	13	1			
D	Awoken_Hildesvini_Movalpolos	13	1			
D	Awoken_Vampyr_Jarl_Movalpolos	13	1			
D	Bugbby	13	1			
D	Chekochuk	13	1			
D	Elvaan_Automaton	13	1			
D	Fantoccini_Automaton	13	1			
D	Galkan_Automaton	13	1			
D	Gloom_Phantom	13	1			
D	Hume_Automaton	13	1			
D	Jabbos	13	1			
D	Mithran_Automaton	13	1			
D	Movamuq	13	1			
D	Swipostik	13	1			
D	Tarutaru_Automaton	13	1			
D	Trikotrak	13	1			
D	Alkonost	15	1	11563:C	1464	1296
D	Arimaspi	15	1	11743:C,921:VR	1466	
D	Ashtaerh_the_Gallvexed	15	1			
D	Bakka	15	1	2938:A,2938:VC,16654:C,11593:R		
D	Balaur	15	1	2943:A,2943:VC,13000:C,11591:R		1295
D	Bloodeye_Vileberry	15	1	11516:A,12921:C,13001:R,3211:U,3213:U,1119:R,1162:VR		1290
D	Bloodguzzler	15	1	16059:C		
D	Bombadeel	15	1	11740:C		
D	Clingy_Clare	15	1	11561:C	1461	
D	Deep_Eye	15	0	2913:U		
D	Deep_Eye_Small	15	0	2913:U		
D	Depths_Digester	15	1	11417:C,14041:R		
D	Eccentric_Eve	15	1	11513:A,12997:VC,14887:U,3210:VC,3213:R,920:R,837:VR		1289
D	Fear_Gorta	15	1	11527:C	1424	
D	Fistule	15	1	11518:A,2931:A,2931:VC,3210:VC,3213:VC,11522:C,17808:R	1462	1293
D	Gangly_Gean	15	1	11524:C,11598:R	1459	
D	Gneiss_Leech	15	0	2903:U		
D	Gneiss_Leech_Small	15	0	2903:U		
D	Gunge_Slug	15	0	2904:U		
D	Gunge_Slug_Small	15	0	2904:U		
D	Hadal_Mirror	15	1			
D	Hadal_Satiator	15	1	11514:A,15430:C,15426:R,3212:VC,3210:U		1294
D	Hexenpilz	15	1	11556:C		
D	Highland_Treant	15	0	2906:U		
D	Highland_Treant_Small	15	0	2906:U		
D	Hoary_Ragwort	15	0	2909:U		
D	Hoary_Ragwort_Small	15	0	2909:U		
D	Keratyrannos	15	1	11643:C	1465	
D	Khalamari	15	1	11506:C,11603:R		1298
D	Kukulkan	15	1	2932:A,2932:VC,11520:A,11731:VC,2497:U,3211:VC,3212:U	1463	1292
D	Lentor	15	1	11421:C		
D	Lesser_Arimaspi	15	1			
D	Ley_Clionid	15	0	2914:U		
D	Ley_Clionid_Small	15	0	2914:U		
D	Meanderer	15	1	2490:VR		
D	Mesa_Wivre	15	0	2910:U		
D	Mesa_Wivre_Small	15	0	2910:U		
D	Morboling	15	0	2907:U		
D	Morboling_Small	15	0	2907:U		
D	Pavan	15	1		1413	
D	Pavan_Large	15	1			
D	Pavan_Small	15	1			
D	Pustule	15	1			
D	Qaitu	15	0	2905:U		
D	Qaitu_Small	15	0	2905:U		
D	Raskovnik	15	1	2937:A,2937:VC,11553:VC,11555:R	1460	1297
D	Razorback	15	0	2911:U		
D	Razorback_Small	15	0	2911:U		
D	Sarcophilus	15	1	11526:C		
D	Shadow_Funguar	15	0	2908:U		
D	Shadow_Funguar_Small	15	0	2908:U		
D	Siranpa-kamuy	15	1			
D	Sods_Limule	15	0	2914:U		
D	Sods_Limule_Small	15	0	2914:U		
D	Tonberry_Lieje	15	1	2944:A,2944:VC,11550:C,11739:R	1467	
D	Turul	15	1	11730:VC,13573:C,14337:R,3211:VC,3212:VC		1291
D	Ypotryll	15	0	2912:U		
D	Ypotryll_Small	15	0	2912:U		
D	Cerebrator	16	1	1756:A,1720:VC,1720:VC,1720:VC		
D	Memory_Receptacle_PH	16	1			
D	Stray	16	1			
D	Memory_Receptacle_PD	18	1			
D	Satiator	18	1	1758:A,1721:VC,1721:VC,1721:VC		
D	Stray	18	1			
D	Coveter	20	1	1757:A,1722:VC,1722:VC,1722:VC		
D	Memory_Receptacle_PM	20	1			
D	Stray	20	1			
D	Deviator	22	1	1723:A,1723:VC,1723:VC,1759:VC		
D	Memory_Receptacle_PV	22	1			
D	Ponderer	22	1			
D	Propagator	22	1			
D	Provoker	22	1	1723:A,1723:VC,1723:VC,1761:VC		
D	Solicitor	22	1			
D	Stray_PV	22	1			
D	Stray_Seether_PV	22	1			
D	Stray_Weeper_PV	22	1			
D	Wailer	22	1	1723:A,1723:VC,1723:VC,1760:VC		
D	Agonizer	23	1			
D	Cumulator	23	1			
D	Memory_Receptacle_PH	23	1			
D	Memory_Receptacle_PH_2	23	1			
D	Neoingurgitator	23	1			
D	Procreator	23	1			
D	Abhac	24	1			
D	Abununnu	24	1			
D	Amaltheia	24	1	874:A,531:A,895:C,859:VC,895:C,859:C,859:C,859:C		
D	Asrai	24	1			
D	Baumesel	24	1			
D	Blackbone_Frazdiz	24	1			
D	Cetic_Parasite	24	1			
D	Colorful_Leshy	24	1	14804:VC,703:R		
D	Defoliate_Leshy	24	1	14805:VC,703:R		
D	Ferrocrab	24	1			
D	Flockbock	24	1	2836:U		
D	Gloam_Servitor_mage	24	1			
D	Gloam_Servitor_melee	24	1			
D	Immanibugard	24	1			
D	Kurrea	24	1	15425:A		
D	Megalobugard	24	1	15324:U,14659:U,1640:U,1718:R		
D	Nakki	24	1			
D	Padfoot	24	1			
D	Petrocrab	24	1			
D	Rainbringer_Yjatvot	24	1			
D	Sengann	24	1			
D	Vermillion_Fishfly	24	1			
D	Vu-Murt	24	1			
D	Yal-un_Eke	24	1			
D	Alsha	25	1			
D	Bloodswiller_Fly	25	1			
D	Bloody_Coffin	25	1			
D	Boggelmann	25	1			
D	Goaftrap	25	1	16035:R		
D	Gration	25	1			
D	Odqan	25	1	1667:A,14658:C,1630:U,15373:R		
D	Okyupete	25	1	16297:R		
D	Tsui-Goab	25	1			
D	Upyri	25	1	14443:A,15197:C,15338:C,14783:R		
D	Volatile_Cluster	25	1			
D	Warder_Aglaia	25	1			
D	Warder_Euphrosyne	25	1			
D	Warder_Thalia	25	1			
D	Ziphius	25	1	14807:C		
D	Eba	27	1	14466:VC		
D	Mahisha	27	1	15219:C		
D	Minotaur	27	1			
D	Tres_Duendes	27	1	17510:VC,18007:VC,17794:VC		
D	Balor	28	1	15457:VC		
D	Caithleann	28	1	15457:VC		
D	Elel	28	1	1614:A,14867:U,1639:U,15174:U		
D	Indich	28	1	15457:VC		
D	Keremet	28	1	1658:A		
D	Lobais	28	1	15457:VC		
D	Luaith	28	1	15457:VC		
D	Mariselles_Pupil	28	1			
D	Old_Professor_Mariselle	28	1			
D	Airi	29	1			
D	Boroka	29	1	13692:A,14874:VC,13178:VC,14763:VC		
D	Imdugud	29	1	14758:C,18096:U		
D	Iruci	29	1			
D	Jormungand_bv2	29	1			
D	Nitro_Cluster	29	0	1880:C		
D	Ouryu_bv2	29	1			
D	Pey	29	1			
D	Tiamat_bv2	29	1			
D	Unstable_Cluster	29	1	17813:C,1667:A,1630:C,17305:C		
D	Vrtra_bv2	29	1			
D	Aiatar	30	1	1691:VC,1122:VC,15367:U,15370:U		
D	Arcane_Phantasm	30	1			
D	Atomic_Cluster	30	0	1880:U		
D	Carmine_Dobsonfly	30	1	15183:A,14669:C,15184:U		
D	Heliodromos	30	1	1690:C,1690:U,1690:U,15348:U		
D	Ouryu	30	1	1703:A,1703:A,2108:A,1703:A,1816:A,17658:A,17799:U		
D	Ouryu_Large	30	1	1703:A,1703:A,2108:A,1703:A,1816:A,17658:A,17799:U		
D	Shieldtrap	30	1	14885:VC,1617:VC		
D	Guard_Hippogryph	31	1			
D	Gullinkambi	31	1			
D	Mammet-19_Epsilon	31	1	5264:VC,5264:C		
D	Ouryu	31	1			
D	Ouryu_2	31	1			
D	Watch_Hippogryph	31	1			
D	Cherukiki	32	1			
D	Cherukiki_2	32	1			
D	Kukki-Chebukki	32	1			
D	Kukki-Chebukki_2	32	1			
D	Makki-Chebukki	32	1			
D	Makki-Chebukki_2	32	1			
D	Mammet-22_Zeta	32	1	5264:VC,5264:C		
D	Omega	32	1			
D	Omega_2	32	1			
D	Tenzen	32	1			
D	Tenzen_2	32	1			
D	Ultima	32	1			
D	Ultima_2	32	1			
D	Absolute_Virtue	33	1	1916:A,1917:A,1918:A,1919:C,1914:C,1913:C,1915:R		
D	Aweuvhi	33	0	1899:R		
D	Jailer_of_Hope	33	1	1847:A,17595:A,15509:U		
D	Jailer_of_Justice	33	1	1848:A,17710:A,15508:U		
D	Jailer_of_Love	33	1	18100:A,1911:C,1912:C,15514:C		
D	Jailer_of_Prudence	33	1	1849:A,18397:A,15510:U		
D	Omhpemde	33	0	1871:U		
D	Omhpemde_nodive	33	0	1871:U		
D	Omphuabo	33	0	1852:VR		
D	Omxzomit_2978	33	0	1855:U		
D	Omxzomit_7094	33	0	1855:U		
D	Omyovra	33	1	1788:A,1788:R,1783:R		
D	Qnhpemde	33	1			
D	Qnxzomit	33	1			
D	Ruaern_blm	33	1			
D	Ruaern_drk	33	1			
D	Ruaern_mnk	33	1			
D	Ruaern_pld	33	1			
D	Ruaern_rdm	33	1			
D	Ruaern_rng	33	1			
D	Ruaern_sam	33	1			
D	Ruaern_war	33	1			
D	Ruaern_whm	33	1			
D	Ruphuabo	33	1			
D	Ulhpemde	33	0	1871:R		
D	Ulphuabo	33	0	1852:R		
D	Ulxzomit_2615	33	0	1855:VR		
D	Ulxzomit_4088	33	0	1855:U		
D	Ulyovra	33	1	1788:VC,1783:R		
D	Indoor_aern_blm	34	0	1900:R		
D	Indoor_aern_brd	34	0	1900:R		
D	Indoor_aern_bst	34	0	1900:R		
D	Indoor_aern_drg	34	0	1900:R		
D	Indoor_aern_drk	34	0	1900:R		
D	Indoor_aern_mnk	34	0	1900:R		
D	Indoor_aern_nin	34	0	1900:R		
D	Indoor_aern_pld	34	0	1900:R		
D	Indoor_aern_rdm	34	0	1900:R		
D	Indoor_aern_rng	34	0	1900:R		
D	Indoor_aern_sam	34	0	1900:R		
D	Indoor_aern_smn	34	0	1900:R		
D	Indoor_aern_thf	34	0	1900:R		
D	Indoor_aern_war	34	0	1900:R		
D	Indoor_aern_whm	34	0	1900:R		
D	Ixaern_mnk	34	1			
D	Ixghrah	34	1			
D	Jailer_of_Temperance	34	1	1850:A,17948:A,15513:U		
D	Qnaern_rdm	34	1			
D	Qnaern_whm	34	1			
D	Aweuvhi	35	0	1899:R		
D	Aweuvhi_closed	35	0	1899:R		
D	Ixaern_drg	35	1			
D	Ixaern_drgs_Wynav	35	1			
D	Ixaern_drk	35	1			
D	Ixzdei_BLM	35	1			
D	Ixzdei_RDM	35	1			
D	Jailer_of_Faith	35	1	1856:A,18360:A,15512:U		
D	Jailer_of_Fortitude	35	1	1853:A,18222:A,15511:U		
D	Kfghrah_blm	35	1			
D	Kfghrah_whm	35	1			
D	Qnzdei	35	1			
D	Ealdnarche_Apoc_Nigh	36	1			
D	Kamlanaut_Apoc_Nigh	36	1			
D	Metus	36	1			
D	Promathia_3205	36	1			
D	Promathia_5106	36	1			
D	Agoge	37	1			
D	Agrios_Aern	37	1			
D	Agrios_Alicorn	37	1			
D	Agrios_Ixion	37	1			
D	Ankusa	37	1			
D	Arcadian	37	1			
D	Archmages	37	1			
D	Bagua	37	1			
D	Baguas_Luopan	37	1			
D	Bihu	37	1			
D	Caballarius	37	1			
D	Fallens	37	1			
D	Futhark	37	1			
D	Glyphic	37	1			
D	Glyphics_Avatar	37	1			
D	Hesychasts	37	1			
D	Horos	37	1			
D	Lanun	37	1			
D	Luhlaza	37	1			
D	Mochizuki	37	1			
D	Pallikari_Ironclad	37	1			
D	Pallikari_Khrysokhimaira	37	1			
D	Pallikari_Mammet	37	1			
D	Pedagogy	37	1			
D	Piety	37	1			
D	Pitre	37	1			
D	Plunderers	37	1			
D	Pteroslaver	37	1			
D	Sakonji	37	1			
D	Ultima_Forerunner	37	1			
D	Ultimas_Zisurru	37	1			
D	Vitiation	37	1			
D	Academics	38	1			
D	Anchorites	38	1			
D	Assimilators	38	1			
D	Atrophy	38	1			
D	Brioso	38	1			
D	Convokers	38	1			
D	Convokers_Avatar	38	1			
D	Foire	38	1			
D	Geomancy	38	1			
D	Geomancys_Luopan	38	1			
D	Hachiya	38	1			
D	Ignominy	38	1			
D	Ischyros_Adamantoise	38	1			
D	Ischyros_Mantis	38	1			
D	Ischyros_Sandworm	38	1			
D	Laksamanas	38	1			
D	Maxixi	38	1			
D	Omega_Forerunner	38	1			
D	Omegas_Bit	38	1			
D	Orion	38	1			
D	Pillagers	38	1			
D	Pummelers	38	1			
D	Reverence	38	1			
D	Runeist	38	1			
D	Spaekonas	38	1			
D	Theophany	38	1			
D	Tolimi_Dvergr	38	1			
D	Tolimi_Vampyr	38	1			
D	Tolimi_Wyrm	38	1			
D	Totemic	38	1			
D	Vishap	38	1			
D	Wakido	38	1			
D	Adamantking_Image	39	1			
D	Arch_Christelle	39	1	10754:C,10755:C,10940:C,3495:C		
D	Avatar_Idol	39	1			
D	Cirrate_Christelle	39	1	3470:A,3495:VR		
D	Fairy_Ring	39	1	5895:A,3495:VR		
D	Goblin_Statue	39	1			
D	Lost_Fairy_Ring	39	1	3472:A,10817:C,3495:C		
D	Lost_Nantina	39	1	3471:A,10943:C,3495:C		
D	Lost_Stcemqestcint	39	1	3473:A,17069:C,3495:C		
D	Nantina	39	1	5896:A,3495:VR		
D	Stcemqestcint	39	1	5897:A,3495:VR		
D	Warchief_Tombstone	39	1			
D	Adamantking_Image	40	1			
D	Aitvaras	40	1	5901:A,3497:VR		
D	Alklha	40	1	5900:A,3497:VR		
D	Apocalyptic_Beast	40	1	3474:A,3497:VR		
D	Arch_Apocalyptic_Beast	40	1	10818:C,10756:C,10757:C,3497:C		
D	Avatar_Idol	40	1			
D	Baa_Dava_the_Bibliophage	40	1	5902:R,3497:VR,15116:U		
D	Barong	40	1	5899:A,3497:VR		
D	Doo_Peku_the_Fleetfoot	40	1	5902:R,3497:VR,15144:U		
D	Elvaansticker_Bxafraff	40	1	5902:R,3497:VR,15145:U		
D	Flamecaller_Zoeqdoq	40	1	5902:R,3497:VR,15105:U		
D	GiBhe_Fleshfeaster	40	1	5902:R,3497:VR,15074:U		
D	Goblin_Statue	40	1			
D	Gosspix_Blabberlips	40	1	5902:R,3497:VR,15106:U		
D	Hamfist_Gukhbuk	40	1	5902:R,3497:3,15118:U		
D	Koo_Rahi_the_Levinblade	40	1	5902:R,3497:VR,15128:U		
D	Lost_Aitvaras	40	1	3478:A,18541:C,3497:C		
D	Lost_Alklha	40	1	3477:A,11923:C,3497:C		
D	Lost_Barong	40	1	3476:A,10984:C,3497:C		
D	Lost_Stihi	40	1	3475:A,10941:C,3497:C		
D	Lyncean_Juwgneg	40	1	5902:R,15127:U,3497:VR		
D	QuPho_Bloodspiller	40	1	5902:R,3497:VR,15102:U		
D	Ree_Nata_the_Melomanic	40	1	5902:R,15081:U,3497:VR		
D	Shamblix_Rottenheart	40	1	5902:R,15109:U,3497:VR		
D	Stihi	40	1	5898:A,3497:VR		
D	TeZha_Ironclad	40	1	5902:R,3497:VR,15108:U		
D	VaRhu_Bodysnatcher	40	1	5902:R,3497:VR,15092:U		
D	Warchief_Tombstone	40	1			
D	Woodnix_Shrillwhistle	40	1	5902:R,3497:VR,15095:U		
D	Adamantking_Image	41	1			
D	Antaeus	41	1	3479:A,3496:VR		
D	Arch_Antaeus	41	1	11461:C,10758:C,10759:C,3496:C		
D	Avatar_Idol	41	1			
D	Goblin_Statue	41	1			
D	Lost_Scolopendra	41	1	3481:A,10983:C,3496:C		
D	Lost_Stringes	41	1	3480:A,10942:C,3496:C		
D	Lost_Suttung	41	1	3482:A,19738:C,3496:C		
D	Scolopendra	41	1	5903:A,3496:VR		
D	Stringes	41	1	5904:A,3496:VR		
D	Suttung	41	1	5905:A,3496:VR		
D	Warchief_Tombstone	41	1			
D	Diabolos_Club	42	1	3483:A		
D	Diabolos_Diamond	42	1	3483:A		
D	Diabolos_Heart	42	1	3483:A		
D	Diabolos_Letum	42	1	10944:C,11924:C,10761:U,10760:U,3493:U,3494:U		
D	Diabolos_Nox	42	1	10944:C,11924:C,10761:U,10760:U,3493:U,3494:U		
D	Diabolos_Somnus	42	1	10944:C,11924:C,10761:U,10760:U,3493:U,3494:U		
D	Diabolos_Spade	42	1	3483:A		
D	Diabolos_Umbra	42	1	10944:C,11924:C,10761:U,10760:U,3493:U,3494:U		
D	Diaboloss_Vestige	42	1			
D	Effigy_Prototype	42	1			
D	Icon_Prototype	42	1			
D	Prototype_Eye	42	1			
D	Statue_Prototype	42	1			
D	Tombstone_Prototype	42	1			
D	Vanguard_Eye	42	1	4248:R,749:VR,748:VR		
D	Abas	45	1	2949:A,11525:C		
D	Adze	45	1	11735:C,11594:R	1475	1306
D	Alectryon	45	1	11642:C	1472	
D	Ambuscader_Antlion	45	1			
D	Beholder	45	0	2917:U		
D	Bhumi	45	1	2490:VR	1434	
D	Blood_Bat	45	0	2919:U		
D	Cannered_Noz	45	1	2947:U,11607:C		
D	Canyon_Eft	45	0	2922:U		
D	Canyon_Scorpion	45	0	2921:U		
D	Caoineag	45	0	2918:U		
D	Chloris	45	1	11509:A,2928:A,2928:VC,12741:VC,3225:VC,14888:R,3223:R	1476	1300
D	Chukwa	45	1	2933:A,2933:VC,17185:C,11595:R	1471	1305
D	Cluckatrice	45	0	2923:U		
D	Cuelebre	45	1	2939:A,2939:VC,17626:C,11592:R	1406	1307
D	Gancanagh	45	1	2948:A,19249:C		
D	Glavoid	45	1	11508:A,2927:A,2927:VC,2499:VC,3222:VC,3225:R,2499:R	1477	1301
D	Gulch_Limule	45	0	2916:U		
D	Gulch_Limule_2	45	0	2916:U		
D	Gully_Clionid	45	0	2915:U		
D	Halimede	45	1	2945:A,11564:C,2890:R,2888:VR		
D	Hedetet	45	1	12480:C	1470	
D	Hieracosphinx	45	0	2925:U		
D	Hungerer	45	1			
D	Iratham	45	1	11733:A,11637:C,3222:VC,3225:VC,13791:R,2490:VR		1302
D	Jaguarundi	45	0	2924:U		
D	Lachrymater	45	1	19250:C		
D	Lacovie	45	1	11521:A,11729:R,11507:VC,3224:VC,3222:R		1299
D	Lamenter	45	0	2926:U		
D	Manananggal	45	1	2934:A,2934:VC,11604:C,11737:R	1406	
D	Mictlantecuhtli	45	1	2940:A,2940:VC,15019:C,11597:R	1434	1308
D	Minhocao	45	1	18510:C,11596:R	1473	
D	Muscaliet	45	1	11419:C	1474	
D	Myrmecoleon	45	1	11517:A,11548:VC,3222:VC,17113:R,3223:VC		1304
D	Ophanim	45	1	15429:C	1468	
D	Pachypodium	45	0	2920:U		
D	Quetzalli	45	1	11551:C,11605:R	1388	
D	Rubicund_Adenium	45	1			
D	Tefenet	45	1	2950:A,11741:C		
D	Treble_Noctules	45	1	11641:C	1469	
D	Usurper	45	1			1303
D	Vetehinen	45	1	2946:A,11640:C,2889:R,2888:VR		
D	Yearner	45	1			
D	Akhty	48	1			
D	Anguished_Ameretat	48	1			
D	Devoted_Darla	48	1			
D	Erawan	48	1			
D	Gandaberunda	48	1			
D	Garma	48	1			
D	Gulool_Ja_Ja	48	1			
D	Gulool_Ja_Ja_Besieged	48	1			
D	Gurfurlur_the_Menacing	48	1			
D	Gurfurlur_the_Menacing_Besieged	48	1			
D	Ikatere	48	1			
D	Lamia_No9	48	1			
D	Medusa	48	1			
D	Medusa_Besieged	48	1			
D	Ravenous_Colibri	48	1			
D	Restless_Apkallu	48	1			
D	Wicked_Dahak	48	1			
D	Anguished_Ameretat	51	1			
D	Awoken_Hildesvini	51	1			
D	Berried_Chigoe	51	1	2015:C,942:R		
D	Chelicerata	51	1	2815:U,2816:U		
D	Chigoes_Nit	51	1			
D	Dark_Rider	51	1			
D	Devoted_Darla	51	1			
D	Erawan	51	1			
D	Gandaberunda	51	1			
D	Garma	51	1			
D	Gharial	51	1	17971:U		
D	Gotoh_Zha_the_Redolent	51	1	2611:A,19032:VC,19037:VC		
D	Gulool_Ja_Ja	51	1			
D	Gulool_Ja_Ja_Besieged	51	1			
D	Gurfurlur_the_Menacing	51	1			
D	Gurfurlur_the_Menacing_Besieged	51	1			
D	Hydra	51	1	2172:A,2172:C,5564:A,2158:A,5564:A,2158:C,15530:C,17952:C		
D	Iriz_Ima	51	1	2613:A,19154:C,11366:C		
D	Jaded_Jody	51	1	18741:C,15613:U,2307:U		
D	Ravenous_Colibri	51	1			
D	Returned_Soulflayer	51	1			
D	Thuban	51	1			
D	Tinnin	51	1	5564:A,2172:A,2172:U,2158:A,2609:A		
D	Vulpangue	51	1	2616:A,16154:C,17754:C		
D	Wicked_Dahak	51	1			
D	Zoraal_Jas_Pkuucha	51	1	15979:C,17953:C		
D	Akhty	52	1			
D	Berried_Chigoe	52	1	2015:C,942:R		
D	Chigoes_Nit	52	1			
D	Dark_Rider	52	1			
D	Dea	52	1	2612:A,19031:U,19038:U		
D	Emergent_Elm	52	1	18386:C,15701:U		
D	Harvestman	52	1	2814:U,2811:U		
D	Ikatere	52	1			
D	Lamia_No9	52	1			
D	Lividroot_Amooshah	52	1	2614:A,11367:C,16153:C		
D	Mahishasura	52	1	19235:U		
D	Medusa	52	1			
D	Medusa_Besieged	52	1			
D	Nis_Puk	52	1	15946:U		
D	Plague_Chigoe	52	1			
D	Restless_Apkallu	52	1			
D	Assassins_Apprentice	54	1			
D	Awoken_Morbol_Emperor	54	1			
D	Bloody_Bones	54	1	15529:U,18066:U		
D	Bukki	54	1			
D	Dimgruzub	54	1			
D	Euryale	54	1	19125:R		
D	Lamia_No19	54	1	15614:U,18841:U		
D	Lamie_No7	54	1	17737:C,1869:U,2229:R,2167:VR		
D	Lamie_No8	54	1	16083:C,1869:U,2229:R,2167:VR		
D	Lamie_No9	54	1	14960:C,1869:U,2167:VR		
D	Lil_Apkallu	54	1	2637:A,11369:C,11368:C		
D	Medusa	54	1	2357:VC,14959:C		
D	Merrow_No5	54	1	15710:C,2146:U,2229:R		
D	Nuhn	54	1	2632:A,19037:VC,19033:VC		
D	Velionis	54	1	2636:A,18950:C,15916:C		
D	Zareehkl_the_Jubilant	54	1	2634:A,18949:C,19108:C		
D	Kraken_assault	55	1			
D	Undead_Crab	55	1			
D	Undead_Leech	55	1			
D	Undead_Slime	55	1			
D	Undead_Toad	55	1			
D	Bloody_Daggers	56	1			
D	Cursed_Axe	56	1			
D	Demonic_Rod	56	1			
D	King_Goldemar	56	1			
D	Living_Staves	56	1			
D	Magic_Shields	56	1			
D	Gessho	57	1			
D	Gessho_2	57	1			
D	Valkeng	57	1			
D	Valkeng_Large	57	1			
D	Proteus	58	1	15532:C,17722:U		
D	Almighty_Apkallu	59	1	15466:U,15700:U		
D	Ashu_Talif_Captain	60	1			
D	Ashu_Talif_Crew_mnk	60	1			
D	Ashu_Talif_Crew_rdm	60	1			
D	Ashu_Talif_Crew_rng	60	1			
D	Ashu_Talif_Marine	60	1			
D	Black_Bartholomew	60	1			
D	Cutthroat_Kabsalah	60	1			
D	Gessho	60	1			
D	Gowam	60	1			
D	Yazquhl	60	1			
D	Anantaboga	61	1	2623:A,19109:C,18448:C		
D	Ancient_Bombs	61	1	644:VR		
D	Awoken_Mokkuralfi	61	1			
D	Brass_Borer	61	1	2626:A,15018:C,17961:C		
D	Cerberus	61	1	2168:A,2169:A,5565:A,2168:A,18385:VC		
D	Chary_Apkallu	61	1	2815:U,2818:U		
D	Claret	61	1	2627:A,18859:C,16274:C		
D	Dark_Rider	61	1			
D	Energetic_Eruca	61	1	18584:C,14947:U		
D	Fahrafahr_the_Bloodied	61	1	18872:U		
D	Garfurlar_the_Rabid	61	1			
D	Garharlor_the_Unruly	61	1	14948:VC,15895:C		
D	Garhorlur_the_Brutal	61	1			
D	Ignamoth	61	1	19232:U		
D	Khromasoul_Bhurborlor	61	1	2621:A,19034:VC,19038:VC		
D	Sarama	61	1			
D	Sarameya	61	1	5565:A,2168:A,2169:A,2619:A		
D	Vanasarvik	61	1			
D	Achamoth	62	1	2622:A,19034:VC,19035:VC		
D	Achamothcampa	62	1			
D	Big_Bomb	62	1	17471:C,18707:U		
D	Copper_Borer	62	1	11536:U		
D	Dextrose	62	1	2625:A,18127:C,16338:C		
D	Dorgerwor_the_Astute	62	1	16222:C,2160:R		
D	Farlarder_the_Shrewd	62	1	15624:C,2160:R		
D	Flammeri	62	1			
D	Friars_Lantern_Grow	62	0	2384:R		
D	Gurfurlur_the_Menacing	62	1	2356:VC,15792:C		
D	Hilltroll_Elite_Guard	62	1			
D	Kirlirger_the_Abhorrent	62	1	15709:C,2161:R		
D	Mythril_Mouth_Monamaq	62	1	15984:C,1638:U,1631:U		
D	Reacton	62	1	2624:A,19028:C,19211:C		
D	Woodtroll_Elite_Guard	62	1			
D	Woodtroll_Mirror_Guard	62	1			
D	Black_Shuck	63	1			
D	Brittle_Rock	63	1			
D	Crimson_Eruca	63	1			
D	Nocuous_Inferno	63	1			
D	Immortal_Flan	64	1			
D	Two-faced_Flan	64	1			
D	Valkeng	64	1			
D	Chamrosh	65	1	2617:A,16240:C,16000:C		
D	Darting_Kachaal_Ja	65	1	15898:C,2227:R		
D	Devout_Radol_Ja	65	1	16082:C,2227:R		
D	Dragonscaled_Bugaal_Ja	65	1	14958:U,2162:R		
D	Firedance_Magmaal_Ja	65	1	19234:U		
D	Gulool_Ja_Ja	65	1	2355:VC,15791:C		
D	Hundredfaced_Hapool_Ja	65	1	18422:C,2162:R		
D	Hundredfaced_clone	65	1			
D	Iriri_Samariri	65	1	2615:A,15017:C,16339:C		
D	Mamool_Ja	65	1			
D	Mikilulu	65	1			
D	Mikiluru	65	1			
D	Mikirulu	65	1			
D	Mikiruru	65	1			
D	Nikilulu	65	1			
D	Venomfang	65	1			
D	Zizzy_Zillah	65	1	18437:U,14945:C		
D	Drakeweaver_Hageel_Ja	67	1			
D	Fistweaver_Mufaal_Ja	67	1			
D	Glyphweaver_Sikool_Ja	67	1			
D	Mocking_Colibri	67	1			
D	Raubahn	67	1			
D	Riftweaver_Pomaal_Ja	67	1			
D	Awoken_Hrungnir	68	1			
D	Bluestreak_Gyugyuroon	68	1	15531:U,18706:U		
D	Chigre	68	1	2638:A,15827:C,15828:C		
D	Crystal_Eater	68	1	15978:U,16072:U		
D	Lizardtrap	68	1	11496:R		
D	Missabikong	68	1			
D	Morta	68	1			
D	Nosferatu	68	1	2620:A,19036:VC,19033:VC		
D	Nosferatu_Bats	68	1			
D	Nosferatu_Murk	68	1			
D	Nosferatu_Wolf	68	1			
D	Pandemonium_Lamp	68	1			
D	Pandemonium_Warden	68	1	3503:A,3503:R,2372:A,2169:A,2172:A,2158:VC,2168:VC,2371:VC,11281:VC,18447:VC,18759:VC,18594:VC		
D	Pandemonium_Warden_2	68	1	3503:A,3503:R,2372:A,2169:A,2172:A,2158:VC,2168:VC,2371:VC,11281:VC,18447:VC,18759:VC,18594:VC		
D	Pandemonium_Warden_3	68	1	3503:A,3503:R,2372:A,2169:A,2172:A,2158:VC,2168:VC,2371:VC,11281:VC,18447:VC,18759:VC,18594:VC		
D	Pandemonium_Warden_4	68	1	3503:A,3503:R,2372:A,2169:A,2172:A,2158:VC,2168:VC,2371:VC,11281:VC,18447:VC,18759:VC,18594:VC		
D	Pandemonium_Warden_5	68	1	3503:A,3503:R,2372:A,2169:A,2172:A,2158:VC,2168:VC,2371:VC,11281:VC,18447:VC,18759:VC,18594:VC		
D	Pandemonium_Warden_6	68	1	3503:A,3503:R,2372:A,2169:A,2172:A,2158:VC,2168:VC,2371:VC,11281:VC,18447:VC,18759:VC,18594:VC		
D	Pandemonium_Warden_7	68	1	3503:A,3503:R,2372:A,2169:A,2172:A,2158:VC,2168:VC,2371:VC,11281:VC,18447:VC,18759:VC,18594:VC		
D	Ravishing_Rafflesia	68	1			
D	Alexander_Strange_Happenings	72	1			
D	Armed_Gears	72	1	2610:A,19036:VC,19035:VC		
D	Boompadu	72	1	16375:U		
D	Cheese_Hoarder_Gigiroon	72	1	2618:A,16340:C,17755:C		
D	Cookieduster_Lipiroon	72	1	19233:U		
D	Nepionic_Soulflayer	72	1			
D	Ob	72	1	2628:A,15999:C,2413:U,2414:U,3310:R,3312:R,3313:R,3314:R,2325:VR,2324:R,2327:VR,2328:VR,2322:VR,2326:VR,2329:VR,2323:VR		
D	Oupire	72	1	2810:A,2825:VC,2825:C,2825:U,646:VC,739:C,739:U,739:U,2810:R,19280:U		
D	Panaiveriyamman	72	1			
D	Vidmapire	72	1			
D	Wulgaru	72	1	2633:A,16174:C,16152:C		
D	Archaic_Chariot	73	1	2375:C,2488:U		
D	Archaic_Chariot_2	73	1	2375:C,2488:U		
D	Archaic_Chariot_3	73	1			
D	Archaic_Gear	73	1	2375:C,2488:U		
D	Archaic_Gear_2	73	1	2375:C,2488:U		
D	Archaic_Gear_3	73	1			
D	Archaic_Gears	73	1	2375:C,2488:U		
D	Archaic_Gears_2	73	1	2375:C,2488:U		
D	Archaic_Gears_3	73	1			
D	Archaic_Rampart	73	1	2375:C,2488:U		
D	Archaic_Rampart_2	73	1	2375:C,2488:U		
D	Archaic_Rampart_3	73	1	2375:C,2488:U		
D	Archaic_Rampart_4	73	1	2375:C,2488:U		
D	Archaic_Rampart_5	73	1	2375:C,2488:U		
D	Archaic_Rampart_6	73	1	2375:C,2488:U		
D	Archaic_Rampart_7	73	1			
D	Battleclad_Chariot	73	1	5736:U		
D	Battleclad_Chariot_2	73	1			
D	Hydra	73	1			
D	Archaic_Chariot	74	1	5367:A,5369:A,5372:A,5735:A,5367:50,5369:50,5372:50,14976:12,15636:12,15718:U		
D	Archaic_Gear	74	1	5373:80,5369:68,2488:U,15642:8,2376:6,14966:6,15724:6,15626:2,16093:2		
D	Archaic_Gears	74	1	2376:U,2488:U,5367:U,5371:U,14966:U,15626:U,15642:U,15724:U,16093:U		
D	Archaic_Rampart	74	1	2376:U,2488:U,5368:U,5383:U,5384:U		
D	Armored_Chariot	74	1	5736:U		
D	Deviate_Bhoot	74	1	5374:U,5375:U,5378:U,5378:U,5735:U		
D	Goobbue_Wanderer	74	1	5376:U,5377:U		
D	Migrant_Russula	74	1	5366:U,5381:U,5384:U		
D	Princess_Pudding	74	1	14555:A,5374:U,5375:U,5384:U		
D	Archaic_Chariot	75	1	2377:UR,2488:C,2488:SR		
D	Archaic_Gear	75	1			
D	Archaic_Gear_2	75	1	2488:U,2488:SR,5374:R,5375:R		
D	Archaic_Gear_3	75	1	2377:UR,2488:C,2488:SR		
D	Archaic_Gears	75	1			
D	Archaic_Gears_2	75	1	2488:U,2488:SR,5374:R,5375:R		
D	Archaic_Gears_3	75	1	2488:U,2488:SR,5374:R,5375:R		
D	Archaic_Rampart	75	1			
D	Cerberus	75	1			
D	Empathic_Flan	75	1	5374:U,5374:U,5375:U,5375:U		
D	Flux_Flan	75	1			
D	Hunting_Wasp	75	1			
D	Long-Bowed_Chariot	75	1			
D	Long-Bowed_Chariot_2	75	1	5736:C		
D	Mad_Bomber	75	1			
D	Skirmish_Pephredo	75	1	5735:A,5735:SR,15722:R,16091:R		
D	Zebra_Zachary	75	1	5735:A,5735:SR,14964:R,16091:R		
D	Archaic_Chariot	76	1			
D	Archaic_Gear	76	1	2488:U		
D	Archaic_Gear_2	76	1			
D	Archaic_Gears	76	1	2488:U		
D	Archaic_Gears_2	76	1			
D	Archaic_Rampart	76	1	2488:U		
D	Archaic_Rampart_2	76	1			
D	Ashu_Talif_Crew_cor	76	1			
D	Ashu_Talif_Crew_mnk	76	1			
D	Ashu_Talif_Crew_rdm	76	1			
D	Ashu_Talif_Crew_rng	76	1			
D	Citadel_Chelonian	76	1	5735:A,16101:A,14557:3		
D	Gyroscopic_Gear	76	1	14974:A,5735:U,14968:7		
D	Gyroscopic_Gears	76	1	5735:A,16085:A,2488:74,15628:3		
D	Hammerblow_Majanun	76	1	5735:A,16095:8		
D	Long-Armed_Chariot	76	1	5736:C		
D	Long-Armed_Chariot_2	76	1			
D	Powderkeg_Yanadahn	76	1	5735:A,15634:A,15644:4		
D	Adamantoise	77	1			
D	Aiatar	77	1	1122:R,1124:VR		
D	Alexander_Image	77	1			
D	Alexander_NP	77	1			
D	Alexander_WTC	77	1			
D	Amanita	77	1			
D	Amemet	77	1			
D	Amikiri	77	1	897:C,896:U		
D	Amnaf_Psycheflayer	77	1			
D	Amnaf_blu	77	1			
D	Ancient_Goobbue	77	1			
D	Anise_Custard	77	1			
D	Aquarius	77	1	4400:U,881:VR		
D	Arachne	77	1			
D	Archaic_Gear	77	1			
D	Archaic_Gears	77	1			
D	Archaic_Rampart	77	1			
D	Argus	77	1	914:C,939:U		
D	Ash_Dragon	77	1			
D	Asphyxiated_Amsel	77	1	825:C,940:R,529:VR		
D	Balrahn	77	1			
D	Barbastelle	77	1			
D	Battledressed_Chariot	77	1			
D	Behemoth	77	1			
D	Bloodpool_Vorax	77	1	924:U		
D	Bloodtear_Baldurf	77	1	859:A,895:VC,859:VC,895:VC,859:VC,859:VC,859:C,859:C		
D	Bomb_King	77	1	928:C,17316:R		
D	Bonnacon	77	1	5703:C,5152:U,1628:R		
D	Boroka	77	1			
D	Buburimboo	77	1	868:U,4484:U		
D	Bune	77	1			
D	Burned_Bergmann	77	1	825:C,940:R,529:VR		
D	Byakko	77	1			
D	Cactuar_Cantautor	77	1	4509:VC,916:U,1236:R		
D	Capricious_Cassie	77	1	920:C,920:C		
D	Caraway_Custard	77	1			
D	Cargo_Crab_Colin	77	1	4400:U,881:VR		
D	Carnero	77	1	4372:C,505:U,882:VR		
D	Cerberus	77	1			
D	Charybdis	77	1			
D	Chocoboleech	77	1			
D	Cinnamon_Custard	77	1			
D	Crushed_Krause	77	1	825:C,940:R,529:VR		
D	Cumin_Custard	77	1			
D	Cwn_Cyrff	77	1			
D	Daggerclaw_Dracos	77	1	853:R		
D	Death_from_Above	77	1			
D	Demonic_Tiphia	77	1			
D	Desmodont	77	1			
D	Diamond_Daig	77	1			
D	Doppelganger_Dio	77	1			
D	Doppelganger_Gog	77	1			
D	Dosetsu_Tree	77	1			
D	Drexerion_the_Condemned	77	1			
D	Drooling_Daisy	77	1	920:C,920:C		
D	Duke_Decapod	77	1			
D	Dune_Widow	77	1	838:U		
D	Eastern_Shadow	77	1	940:C		
D	Edacious_Opo-opo	77	1			
D	Elel	77	1			
D	Ellyllon	77	1	4374:C,4449:R,4386:SR		
D	Emergent_Elm	77	1			
D	Energetic_Eruca	77	1	839:U,816:R,4357:C		
D	Fafnir	77	1			
D	Falcatus_Aranei	77	1	838:U		
D	Fraelissa	77	1			
D	Friar_Rush	77	1	928:C,17316:R		
D	Frostmane	77	1	1116:U		
D	Fungus_Beetle	77	1	846:C,889:U,894:R		
D	Gargantua	77	1	644:C,955:VR		
D	Genbu	77	1			
D	Ghillie_Dhu	77	1			
D	Ginger_Custard	77	1			
D	Golden_Bat	77	1	922:C		
D	Gyre-Carlin_NI	77	1	1626:VR		
D	Habetrot	77	1			
D	Habrok	77	1			
D	Helldiver	77	1	2503:VC,847:C,4570:R		
D	Hellion	77	1	940:C,849:U		
D	Herbage_Hunter	77	1			
D	Hercules_Beetle	77	1			
D	Hippomaritimus	77	1			
D	Hovering_Hotpot	77	1			
D	Hydra	77	1			
D	Imperial_Gear	77	1			
D	Imperial_Gears	77	1			
D	Intulo	77	1	4362:U,1623:R		
D	Jaded_Jody	77	1	2361:C,1446:VR		
D	Jaggedy-Eared_Jack	77	1	856:C,4358:U		
D	Jolly_Green	77	1	1237:R		
D	Juggler_Hecatomb	77	1			
D	Keeper_of_Halidom	77	1	1237:R		
D	Khimaira	77	1			
D	King_Arthro	77	1			
D	Kirata	77	1			
D	Koropokkur	77	1			
D	Kreutzet	77	1			
D	Leaping_Lizzy	77	1	926:C,852:U		
D	Leech_King	77	1	924:U		
D	Lindwurm	77	1			
D	Lizardtrap	77	1			
D	Long-Gunned_Chariot	77	1			
D	Long-Horned_Chariot	77	1			
D	Lord_of_Onzozo	77	1			
D	Lumber_Jack	77	1			
D	Mahishasura	77	1			
D	Maighdean_Uaine	77	1	953:C,574:R		
D	Maltha	77	1			
D	Megalobugard	77	1			
D	Mint_Custard	77	1			
D	Mischievous_Micholas	77	1	4432:U,4468:C,4412:U		
D	Mucoid_Mass	77	1			
D	Mycophile	77	1			
D	Narasimha	77	1			
D	Nightmare_Vase	77	1	954:C,914:U		
D	Nis_Puk	77	1			
D	Noble_Mold	77	1			
D	Nocuous_Weapon	77	1			
D	Northern_Shadow	77	1	940:C		
D	Numbing_Norman	77	1			
D	Nunyenunc	77	1	2503:VC,847:C,4570:R		
D	Nussknacker	77	1			
D	Nutmeg_Custard	77	1			
D	Odqan	77	1	17305:R,1630:VR		
D	Ogama	77	1			
D	Old_Two-Wings	77	1	922:C		
D	Oni_Carcass	77	1			
D	Orctrap	77	1	1617:U		
D	Ose	77	1			
D	Panzer_Percival	77	1	846:C,889:U,894:R		
D	Patripatan	77	1			
D	Peallaidh_NI	77	1	18139:A,928:VC,17316:U		
D	Peg_Powler	77	1	4484:C,792:VR		
D	Pelican	77	1	4435:C,842:U,854:VR		
D	Phanduron_the_Condemned	77	1			
D	Pulverized_Pfeffer	77	1	825:C,940:R,529:VR		
D	Rambukk	77	1			
D	Raubahn	77	1			
D	Razfahd	77	1			
D	Roc	77	1	842:U,843:VR		
D	Sabotender_Bailarin	77	1	4509:VC,916:U,1236:R		
D	Sabotender_Mariachi	77	1	4509:VC,916:U,1236:R		
D	Seiryu	77	1			
D	Sekhmet	77	1			
D	Serket	77	1	897:C,896:U		
D	Serpopard_Ishtar	77	1	4359:C,857:R,893:R,938:VR		
D	Serra	77	1			
D	Sewer_Syrup	77	1	637:C,637:C		
D	Shadow_Eye	77	1	557:R		
D	Sharp-Eared_Ropipi	77	1	856:C,4358:U		
D	Shielded_Chariot	77	1			
D	Shii	77	1			
D	Simurgh	77	1	842:U,843:VR		
D	Skewer_Sam	77	1			
D	Skull_of_Envy	77	1			
D	Skull_of_Gluttony	77	1			
D	Skull_of_Greed	77	1			
D	Skull_of_Lust	77	1			
D	Skull_of_Pride	77	1			
D	Skull_of_Sloth	77	1			
D	Skull_of_Wrath	77	1			
D	Slumbering_Samwell	77	1			
D	Smothered_Schmidt	77	1	825:C,940:R,529:VR		
D	Southern_Shadow	77	1	940:C		
D	Spiny_Spipi	77	1	816:U		
D	Steelfleece_Baldarich	77	1	859:A,895:VC,859:VC,895:VC,859:VC,859:VC,859:C,859:C		
D	Stinging_Sophie	77	1	912:C,4370:U,846:R,925:R		
D	Stray_Mary	77	1	4372:C,505:U,882:VR		
D	Suzaku	77	1			
D	Swamfisk	77	1	868:U,4484:U		
D	Taisaijin	77	1	939:R,914:C		
D	Tarasque	77	1			
D	Teporingo	77	1			
D	Tococo	77	1			
D	Tom_Tit_Tat	77	1	4368:C,834:U		
D	Tottering_Toby	77	1	953:C,574:R		
D	Trickster_Kinetix	77	1			
D	Tumbling_Truffle	77	1	18139:A,928:VC,17316:U		
D	Tyrannic_Tunnok	77	1	897:C,896:U		
D	Ungur	77	1	1122:R,1124:VR		
D	Unut	77	1	856:C,4358:U		
D	Valkurm_Emperor	77	1	846:C		
D	Vanilla_Custard	77	1			
D	Voluptuous_Vivian	77	1			
D	Vouivre	77	1	1122:R,1124:VR		
D	Wake_Warder_Wanda	77	1			
D	Waraxe_Beak	77	1			
D	Western_Shadow	77	1	940:C		
D	Woodland_Sage	77	1			
D	Wounded_Wurfel	77	1	825:C,940:R,529:VR		
D	Yara_Ma_Yha_Who	77	1			
D	Yowie	77	1			
D	Zizzy_Zillah	77	1	842:U,5581:C		
D	Andhrimnir	78	1			
D	Angantyr	78	1	5415:R		
D	Ariri_Samariri	78	1			
D	Audhumbla	78	1	5415:R		
D	Balrahn	78	1			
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
D	Dendainsonne	78	1			
D	Djigga	78	1	5415:R		
D	Djigga_2	78	1			
D	Einherjar_Brei	78	1	5415:R		
D	Einherjar_Eater	78	1	5415:R		
D	Experimental_Poroggo	78	1	5415:R		
D	Flames_of_Muspelheim	78	1	5415:R		
D	Freke	78	1			
D	Gardsvor	78	1	5415:R		
D	Gorgimera	78	1			
D	Hadding_the_Elder	78	1	5415:R		
D	Hadding_the_Younger	78	1	5415:R		
D	Hafgygr	78	1	5415:R		
D	Hakenmann	78	1			
D	Hazhalm_Bat	78	1	5415:R		
D	Hazhalm_Bats	78	1	5415:R		
D	Hazhalm_Leech	78	1	5415:R		
D	Heithrun	78	1			
D	Hervarth	78	1	5415:R		
D	Hildesvini	78	1			
D	Himinrjot	78	1			
D	Hjorvarth	78	1	5415:R		
D	Hraesvelg	78	1			
D	Hrani	78	1	5415:R		
D	Hrungnir	78	1			
D	Hrungnir_clone	78	1			
D	Huginn	78	1			
D	Hyndla	78	1	5415:R		
D	Idun	78	1	5415:R		
D	Infected_Wamoura	78	1	5415:R		
D	Liquified_Einherjar	78	1	5415:R		
D	Logi	78	1	5415:R		
D	Logi_grow	78	1	5415:R		
D	Manticore-X	78	1	5415:R		
D	Margygr	78	1	5415:R		
D	Marid-X	78	1	5415:R		
D	Mokkuralfi	78	1			
D	Morbol_Emperor	78	1			
D	Motsognir	78	1			
D	Muninn	78	1			
D	Nickur	78	1	5415:R		
D	Nihhus	78	1			
D	Odins_Fool	78	1	5415:R		
D	Odins_Jester	78	1	5415:R		
D	Ormr	78	1	5415:R		
D	Reifnir	78	1	5415:R		
D	Rotting_Huskarl_blm	78	1	5415:R		
D	Rotting_Huskarl_drk	78	1	5415:R		
D	Rotting_Huskarl_thf	78	1	5415:R		
D	Rotting_Huskarl_war	78	1	5415:R		
D	Saehrimnir	78	1			
D	Sjokrakjen	78	1	5415:R		
D	Soulflayer_einherjar	78	1	5415:R		
D	Stoorworm	78	1			
D	Tanngrisnir	78	1			
D	Tind	78	1	5415:R		
D	Tyrfing	78	1	5415:R		
D	Utgarth_Bat	78	1	5415:R		
D	Utgarth_Bats	78	1	5415:R		
D	Utgarth_Leech	78	1	5415:R		
D	Vampyr_Bats	78	1			
D	Vampyr_Dog	78	1	5415:R		
D	Vampyr_Jarl	78	1			
D	Vampyr_Wolf	78	1			
D	Vanquished_Einherjar_blm	78	1	5415:R		
D	Vanquished_Einherjar_drk	78	1	5415:R		
D	Vanquished_Einherjar_thf	78	1	5415:R		
D	Waldgeist	78	1	5415:R		
D	Winebibber	78	1	5415:R		
D	Wivre-X	78	1	5415:R		
D	Arisen_Soulflayer	79	1			
D	Awoken_Vampyr_Jarl	79	1			
D	Aynu-Kaysey	79	1	19123:U		
D	Brekekekex	79	1			
D	Caedarva_Toad	79	1			
D	Chorus_Toad	79	1			
D	Dark_Rider	79	1			
D	Dazbog	79	1			
D	Descended_Winebibber	79	1			
D	Experimental_Lamia	79	1	2631:A,19032:VC,19036:VC		
D	Gloom_Phantom	79	1			
D	Jazaraat	79	1			
D	Khimaira	79	1	2371:A,2372:A,2373:A,2372:A,18847:U,17738:R		
D	Lamia_No27	79	1			
D	Magh_Bihu	79	1			
D	Mahjlaef_the_Paintorn	79	1	2630:A,19031:VC,19035:VC		
D	Moshdahn	79	1			
D	Peallaidh	79	1	14946:VC		
D	Ravin_Raven	79	1	690:R		
D	Shedu	79	1			
D	Tyger	79	1	2373:A,2371:A,2372:A,2629:A		
D	Verdelet	79	1	2635:A,16239:C,16175:C		
D	Zikko	79	1	15896:U,18390:C		
D	Allied_Armored_Belfry	80	1			
D	Eurytos	80	1			
D	Jagidbod_of_Clan_Reaper	80	1			
D	Kaiser_Behemoth_S	80	1			
D	Maat_campaign	80	1			
D	One-eyed_Gwajboj_S	80	1			
D	Allied_Armored_Belfry	81	1			
D	Ancilla_Beetle	81	1			
D	Capricornus	81	1	15954:U		
D	Dark_Ixion	81	1	19107:VC,16242:VC,11289:VC,2654:A,2655:A		
D	Eurytos	81	1			
D	Goblin_Picaroon	81	1			
D	Goblin_Picaroon_Large	81	1			
D	Goblintrap	81	1	16036:R		
D	Jagidbod_of_Clan_Reaper	81	1			
D	Kaiser_Behemoth_S	81	1			
D	Krabkatoa	81	1	2884:VC,2884:VC,11632:U,11502:U,2879:C		
D	Maat_campaign	81	1			
D	Melusine	81	1	2808:U,2809:U		
D	Myradrosh	81	1	11342:U		
D	One-eyed_Gwajboj_S	81	1			
D	Poisonhand_Gnadgad_S	81	1			
D	Quagmire_Pugil	81	1			
D	Sandworm	81	1			
D	Skogs_Fru	81	1	15817:C,2506:VC		
D	Sunderclaw	81	1			
D	Yacumama	81	1	11586:U		
D	Yilbegan	81	1	19248:U,11629:R,11633:R,14162:U,2878:C		
D	Allied_Armored_Belfry	82	1			
D	Boll_Weevil	82	1	15852:R		
D	Capricornus	82	1	15954:U		
D	Cobraclaw_Buchzvotch	82	1			
D	Cobraclaw_Buchzvotch_Large	82	1			
D	Dark_Ixion	82	1	19107:VC,16242:VC,11289:VC,2654:A,2655:A		
D	Drumskull_Zogdregg	82	1	2822:U,2820:U		
D	Eurytos	82	1			
D	Greater_Gnole	82	1			
D	Jagidbod_of_Clan_Reaper	82	1			
D	Kaiser_Behemoth_S	82	1			
D	Kholomodumo	82	1			
D	Krabkatoa	82	1	2884:VC,2884:VC,11632:U,11502:U,2879:C		
D	Maat_campaign	82	1			
D	One-eyed_Gwajboj_S	82	1			
D	Pixietrap	82	1			
D	Quagmire_Pugil	82	1			
D	Steelbiter_Gudrud_S	82	1			
D	Sunderclaw	82	1			
D	Voirloup	82	1	18771:U		
D	Vulkodlac	82	1	2521:VC,15915:C		
D	Yacumama	82	1	11586:U		
D	Yilbegan	82	1	19248:U,11629:R,11633:R,14162:U,2878:C		
D	Zmag_Ognjeni_Vuk	82	1			
D	Allied_Armored_Belfry	83	1			
D	Almops	83	1			
D	Big_Bang	83	1	2814:U		
D	Edonus	83	1			
D	Eurytos_Large	83	1			
D	Gaunab	83	1			
D	Jagidbod_of_Clan_Reaper	83	1			
D	Jotunn_Ruffian	83	1			
D	Judgmental_Julika	83	1	19124:U		
D	Kaiser_Behemoth_S	83	1			
D	Maat_campaign	83	1			
D	Madthrasher_Zradbodd	83	1			
D	One-eyed_Gwajboj_S	83	1			
D	Pallas	83	1	16173:C,14021:VR		
D	Procrustes	83	1			
D	Three-eyed_Prozpuz_past	83	1			
D	Warabouc	83	1	2812:U,2820:U		
D	Aither	84	1			
D	Allied_Armored_Belfry	84	1			
D	Beorht	84	1			
D	Burlibix_Brawnback	84	1	15854:U		
D	Chaneque	84	1	18767:U		
D	Dark_Ixion	84	1	19107:VC,16242:VC,11289:VC,2654:A,2655:A		
D	Deorc	84	1			
D	Dirtyhanded_Gochakzuk	84	1			
D	Eorthe	84	1			
D	Eurytos	84	1			
D	Habergoass	84	1	11405:U		
D	Jagidbod_of_Clan_Reaper	84	1			
D	Kaiser_Behemoth_S	84	1			
D	La_Velue	84	1	18445:C		
D	Lacus	84	1			
D	Maat_campaign	84	1			
D	Menechme	84	1			
D	One-eyed_Gwajboj_S	84	1			
D	Pruina	84	1			
D	Puretos	84	1			
D	Sandworm	84	1			
D	Skuld	84	1	11544:U		
D	Taweret	84	1			
D	Thunor	84	1			
D	Urd	84	1	16055:U		
D	Verthandi	84	1	2881:VC,2881:VC,11634:U,19244:U,2875:C		
D	Yilbegan	84	1	19248:U,11629:R,11633:R,14162:U,2878:C		
D	Agrios	85	1	2683:A,18500:U,19219:U		
D	All-Seeing_Onyx_Eye	85	1	2681:A,18449:U,11473:U		
D	Allied_Armored_Belfry	85	1			
D	Ashmaker_Gotblut_past	85	1	15760:C		
D	Cogtooth_Skagnogg	85	1	2682:A,11390:U,19218:U		
D	Coinbiter_Cjaknokk	85	1	2678:A,16277:U,17757:U		
D	Dirtyhanded_Gochakzuk	85	1			
D	Draketrader_Zlodgodd	85	1	2679:A,19039:U,18128:U		
D	Eurytos	85	1			
D	Falsespinner_Bhudbrodd	85	1	2684:A,17963:U,18761:U		
D	Feeblescheme_Bhogbigg	85	1	2680:A,16246:U,18597:U		
D	Galarhigg	85	1			
D	Hawkeyed_Dnatbat	85	1	19208:U		
D	Jagidbod_of_Clan_Reaper	85	1			
D	Kaiser_Behemoth_S	85	1			
D	Maat_campaign	85	1			
D	One-eyed_Gwajboj_S	85	1			
D	Poisonhand_Gnadgad_S	85	1			
D	Rugaroo	85	1	2685:A,15033:U,18951:U		
D	Shatterskull_Mippdapp_LaVaule_S	85	1	16320:C		
D	Steelbiter_Gudrud	85	1			
D	Steelbiter_Gudrud_Large	85	1			
D	Three-eyed_Prozpuz_past	85	1			
D	Arch_Ahriman	86	1			
D	Bostillette	86	1			
D	Fangmonger_Colossus	86	1			
D	Five_Moons	86	1			
D	Giddy_Bomb	86	1			
D	Goblin_Reaver	86	1			
D	King_Arthro	86	1	16178:VC,11286:VC,836:R,12924:R,15899:R		
D	One-eyed_Gwajboj_S	86	1			
D	Ruby_Quadav	86	1			
D	Young_Behemoth	86	1			
D	Allied_Armored_Belfry	87	1			
D	BiGho_Headtaker_past	87	1			
D	BoDho_Hundredfist	87	1			
D	DeVyu_Headhunter_past	87	1			
D	DiDha_Adamantfist	87	1			
D	Eurytos	87	1			
D	GoBhu_Herohunter	87	1			
D	Kaiser_Behemoth_S	87	1			
D	Maat_campaign	87	1			
D	Allied_Armored_Belfry	88	1			
D	Ankabut	88	1	19277:U		
D	BiGho_Headtaker_past	88	1			
D	Blobdingnag	88	1	2882:VC,2882:VC,11631:U,11585:U,2876:C		
D	BoDho_Hundredfist	88	1			
D	DeVyu_Headhunter_past	88	1			
D	DiDha_Adamantfist	88	1			
D	Eurytos	88	1			
D	Globster	88	1			
D	Gloomanita	88	1	17959:U,5680:VR		
D	GoBhu_Herohunter	88	1			
D	Goblin_Picaroon	88	1			
D	Goblin_Picaroon_Large	88	1			
D	Ground_Guzzler	88	1			
D	Kaiser_Behemoth_S	88	1			
D	Lamprey_Lord	88	1	16054:U		
D	Maat_campaign	88	1			
D	Olgoi-Khorkhoi	88	1	18768:U		
D	Peaseblossom	88	1	2808:U,2809:U		
D	Pixie_Impaler	88	1			
D	Sandworm	88	1			
D	Septic_Boil	88	1			
D	Shoggoth	88	1	19245:U		
D	Stabnix_Skewerfinger	88	1			
D	Time_Bomb	88	1			
D	Ushumgal	88	1			
D	Yilbegan	88	1	19248:U,11629:R,11633:R,14162:U,2878:C		
D	Allied_Armored_Belfry	89	1			
D	BiGho_Headtaker_past	89	1			
D	BoDho_Hundredfist	89	1			
D	Cetus	89	1			
D	Dark_Ixion	89	1	19107:VC,16242:VC,11289:VC,2654:A,2655:A		
D	DeVyu_Headhunter_past	89	1			
D	DiDha_Adamantfist	89	1			
D	Eurytos	89	1			
D	GoBhu_Herohunter	89	1			
D	Hippocentaur	89	1			
D	Kaiser_Behemoth_S	89	1			
D	Kotan-kor_Kamuy	89	1	17854:U		
D	Maat_campaign	89	1			
D	Migratory_Hippogryph	89	1			
D	NoMho_Crimsonarmor_past	89	1			
D	Ocythoe	89	1			
D	Sarcopsylla	89	1	11408:R		
D	Scitalis	89	1	16150:C,1124:R,1122:U		
D	Time_Bomb	89	1			
D	Vasiliceratops	89	1	18508:U		
D	Allied_Armored_Belfry	90	1			
D	BiGho_Headtaker_past	90	1			
D	Blobdingnag	90	1	2882:VC,2882:VC,11631:U,11585:U,2876:C		
D	BoDho_Hundredfist	90	1			
D	Croque-Mitaine	90	1			
D	DeVyu_Headhunter_past	90	1			
D	DiDha_Adamantfist	90	1			
D	Eurytos	90	1			
D	GiGhi_Rockchopper	90	1			
D	Globster	90	1			
D	GoBhu_Herohunter	90	1			
D	Ground_Guzzler	90	1			
D	Kaiser_Behemoth_S	90	1			
D	Kinepikwa	90	1	16238:U,2523:VR,2524:C		
D	Lamprey_Lord	90	1	16054:U		
D	Maat_campaign	90	1			
D	Melancholic_Moira	90	1			
D	Nommo	90	1	19306:U		
D	Septic_Boil	90	1			
D	Shoggoth	90	1	19245:U		
D	Sugaar	90	1	11409:C		
D	Yilbegan	90	1	19248:U,11629:R,11633:R,14162:U,2878:C		
D	AaBho_Slashburner	91	1			
D	Agathos	91	1			
D	Aither	91	1			
D	Allied_Armored_Belfry	91	1			
D	Beorht	91	1			
D	BiGho_Headtaker_past	91	1			
D	BoDho_Hundredfist	91	1			
D	Dark_Ixion	91	1	19107:VC,16242:VC,11289:VC,2654:A,2655:A		
D	DeVyu_Headhunter_past	91	1			
D	Delicieuse_Delphine	91	1	11406:U		
D	Deorc	91	1			
D	DiDha_Adamantfist	91	1			
D	Dyinyinga	91	1	15759:C,2509:VR		
D	Eorthe	91	1			
D	Erle	91	1	19122:U		
D	Eurytos_Large	91	1			
D	GoBhu_Herohunter	91	1			
D	GuDho_Staggershell	91	1			
D	Kaiser_Behemoth_S	91	1			
D	Lacus	91	1			
D	Lamina	91	1	15851:R		
D	Maat_campaign	91	1			
D	Pruina	91	1			
D	Puretos	91	1			
D	Sandworm	91	1			
D	Skuld	91	1	11544:U		
D	Thunor	91	1			
D	Urd	91	1	16055:U		
D	Verthandi	91	1	2881:VC,2881:VC,11634:U,19244:U,2875:C		
D	Yilbegan	91	1	19248:U,11629:R,11633:R,14162:U,2878:C		
D	Allied_Armored_Belfry	92	1			
D	BaTho_Mercifulheart	92	1	18947:U,2504:R,2505:R		
D	BiGho_Headtaker_past	92	1			
D	Blifnix_Oilycheeks	92	1	2691:A,19215:U,19220:U		
D	BoDho_Hundredfist	92	1			
D	Bres	92	1	2687:A,11391:U,18760:U		
D	DaDha_Hundredmask	92	1	15014:U		
D	DeVyu_Headhunter_past	92	1			
D	DiDha_Adamantfist	92	1			
D	DiZho_Spongeshell	92	1	2688:A,19156:U,15830:U		
D	EaTho_Cruelheart_past	92	1	15818:U,2504:R,2505:R		
D	Eurytos_Beadeaux_S	92	1			
D	GaLhu_Nevermolt	92	1	2686:A,17756:U,16181:U		
D	GiGhi_Rockchopper	92	1			
D	GoBhu_Herohunter	92	1			
D	GuDho_Staggershell	92	1			
D	Kaiser_Behemoth_S	92	1			
D	Maat_campaign	92	1			
D	MuNhi_Thimbletail	92	1	2690:A,19112:U,15924:U		
D	NoMho_Crimsonarmor_past	92	1			
D	Observant_Zekka	92	1	2689:A,18596:U,16278:U		
D	RaDha_Scarscute	92	1	2693:A,17962:U,11474:U		
D	VaGho_Bloodbasked	92	1	2692:A,19271:U,16354:U		
D	ZaDha_Adamantking_BS	92	1			
D	Cait_Sith_Ceithir	93	1			
D	Guivre	93	1	909:A,11288:C,19212:C		
D	Ace_of_Batons	94	1			
D	Ace_of_Coins	94	1			
D	Ace_of_Cups	94	1			
D	Ace_of_Swords	94	1			
D	Allied_Armored_Belfry	94	1			
D	Eurytos	94	1			
D	Kaiser_Behemoth_S	94	1			
D	Maat_campaign	94	1			
D	Moo_Ouzi_the_SwiftbladeS	94	1			
D	Ace_of_Batons	95	1			
D	Ace_of_Coins	95	1			
D	Ace_of_Cups	95	1			
D	Ace_of_Swords	95	1			
D	Allied_Armored_Belfry	95	1			
D	Belladonna	95	1	15943:U		
D	Dark_Ixion	95	1	19107:VC,16242:VC,11289:VC,2654:A,2655:A		
D	Eurytos	95	1			
D	Farruca_Fly	95	1	11635:U		
D	Goblin_Picaroon	95	1			
D	Goblin_Picaroon_Large	95	1			
D	Jeduah	95	1	17750:C,2507:R		
D	Jyeshtha	95	1	15955:U		
D	Kaiser_Behemoth_S	95	1			
D	Maat_campaign	95	1			
D	Moo_Ouzi_the_SwiftbladeS	95	1			
D	Orcus	95	1	2885:VC,11630:U,15948:U,2880:C		
D	Raker_Bee	95	1			
D	Ramponneau	95	1	15942:U		
D	Rummager_Beetle	95	1			
D	Sandworm	95	1			
D	Tiffenotte	95	1	2808:U,2809:U		
D	Vuu_Puqu_the_Beguiler_S	95	1			
D	Yilbegan	95	1	19248:U,11629:R,11633:R,14162:U,2878:C		
D	Allied_Armored_Belfry	96	1			
D	Dark_Ixion	96	1	19107:VC,16242:VC,11289:VC,2654:A,2655:A		
D	Demoiselle_Desolee	96	1	2814:U		
D	Emela-ntouka	96	1	19120:U		
D	Eurytos	96	1			
D	Honey_Fly	96	1			
D	Kaiser_Behemoth_A	96	1			
D	Kalasutrax	96	1			
D	Kirtimukha	96	1	18428:C,2513:U,2514:R		
D	Maat_campaign	96	1			
D	Moo_Ouzi_the_SwiftbladeS	96	1			
D	Ratatoskr	96	1	2837:U		
D	Tartalo	96	1			
D	Yuu_Mjuu_the_Awakened	96	1			
D	Akupara	97	1			
D	Allied_Armored_Belfry	97	1			
D	Bloodlapper	97	1	2522:C,15013:C		
D	Brummbar	97	1			
D	Brummer	97	1			
D	Centipedal_Centruroides	97	1	17970:U		
D	Eurytos	97	1			
D	Farruca_Fly	97	1	11635:U		
D	Hemodrosophila	97	1	18608:U		
D	Jyeshtha	97	1	15955:U		
D	Kaiser_Behemoth_S	97	1			
D	Maat_campaign	97	1			
D	Moo_Ouzi_the_SwiftbladeS	97	1			
D	Muq_Shabeel	97	1	2819:U,2821:U		
D	Orcus	97	1	2885:VC,11630:U,15948:U,2880:C		
D	Raker_Bee	97	1			
D	Rummager_Beetle	97	1			
D	Sandworm	97	1			
D	Yilbegan	97	1	19248:U,11629:R,11633:R,14162:U,2878:C		
D	Aither	98	1			
D	Allied_Armored_Belfry	98	1			
D	Balam-Quitz	98	1	16237:U,2512:U,5667:R		
D	Beorht	98	1			
D	Cinderwing	98	1			
D	Coquecigrue	98	1	2839:U		
D	Deorc	98	1			
D	Eorthe	98	1			
D	Eurytos	98	1			
D	Gorebeak	98	1			
D	Gugalanna	98	1			
D	Herensugue	98	1	2828:U		
D	Hyakinthos	98	1	15850:R		
D	Iqi-Balam	98	1			
D	Kaiser_Behemoth_S	98	1			
D	Lacus	98	1			
D	Maat_campaign	98	1			
D	Moo_Ouzi_the_SwiftbladeS	98	1			
D	Pruina	98	1			
D	Puretos	98	1			
D	Sandworm	98	1			
D	Skuld	98	1	11544:U		
D	Thunor	98	1			
D	Time_Bomb	98	1			
D	Urd	98	1	16055:U		
D	Verthandi	98	1	2881:VC,2881:VC,11634:U,19244:U,2875:C		
D	Yilbegan	98	1	19248:U,11629:R,11633:R,14162:U,2878:C		
D	Aa_Xalmo_the_Savage	99	1	18856:C		
D	Allied_Armored_Belfry	99	1			
D	Asterion	99	1	2700:A,18499:U,16355:U		
D	Dee_Zelko_the_Esoteric	99	1	2694:A,15923:U,18861:U		
D	Duu_Masa_the_Onecut	99	1	16272:U,2520:U		
D	Duu_Nazo_the_Spryfooted	99	1			
D	Eurytos	99	1			
D	Fleshgnasher	99	1	2697:A,16247:U,19217:U		
D	Kaiser_Behemoth_S	99	1			
D	Loo_Kutto_the_Pensive	99	1	2696:A,18450:U,15829:U		
D	Maa_Illmu_the_Bestower	99	1	2699:A,18862:U,19155:U		
D	Maat_campaign	99	1			
D	Marquis_Forneus	99	1	2695:A,18952:U,19040:U		
D	Moo_Ouzi_the_SwiftbladeS	99	1			
D	Odontotyrannus	99	1			
D	Suu_Xicu_the_Cantabile	99	1	2701:A,19111:U,19216:U		
D	Tzee_Xicu_the_Manifest	99	1			
D	Vee_Ladu_the_Titterer	99	1	2698:A,16180:U,19272:U		
D	Vee_Ladu_the_Titterer_2	99	1			
D	Vuu_Puqu_the_Beguiler_S	99	1			
D	Yuu_Mjuu_the_Awakened	99	1			
D	Zhuu_Buxu_the_Silent_COS	99	1	16319:U,2520:R		
D	Amanita	100	1	19043:C		
D	Fungus_Beetle	100	1	12371:A,894:U,846:C		
D	Jaggedy-Eared_Jack	100	1	856:VC,4358:C,13112:VR		
D	Marauder_Dvogzog	100	1			
D	Bigmouth_Billy	101	1	643:VC,644:VC,769:VR,770:VR,771:VR,772:VR,773:VR,774:VR,775:VR,776:VR		
D	Capricornus	101	1	15954:U		
D	Gawky_Gawain	101	1			
D	Hugemaw_Harold	101	1			
D	Krabkatoa	101	1	2884:VC,2884:VC,11632:U,11502:U,2879:C		
D	Quagmire_Pugil	101	1			
D	Rambukk	101	1	2851:C		
D	Sarimanok	101	1			
D	Sunderclaw	101	1			
D	Swamfisk	101	1	17594:A,868:VC,4484:C		
D	Yacumama	101	1	11586:U		
D	Yilbegan	101	1	19248:U,11629:R,11633:R,14162:U,2878:C		
D	Bloodtear_Baldurf	102	1	910:A,895:VC,859:A,895:VC,859:VC,12356:C,859:VC,859:VC,859:C,859:C		
D	Chesma	102	1	16306:U		
D	Dawon	102	1	2570:VC,15859:U,16151:U,2570:VC		
D	Goblin_Archaeologist	102	1	748:A,748:C,748:U,508:R,507:R,856:VR,4196:VR,4495:VR,640:VR,688:VR,948:VR,4197:VR,833:VR,868:VR,485:VR,605:VR,840:VR,943:VR,936:VR		
D	Ironhorn_Baldurno	102	1			
D	Lumbering_Lambert	102	1	910:A,895:VC,859:A,895:VC,859:VC,859:VC,859:C,859:C,859:C		
D	Nihniknoovi	102	1	15503:A		
D	Otherworldly_Rimester	102	1			
D	Prickly_Sheep	102	1			
D	Slumbering_Samwell	102	1	2832:C		
D	Stachysaurus	102	1			
D	Tammuz	102	1	16307:U		
D	Tumbling_Truffle	102	1	4374:VC,4374:VC,12485:C,4374:VC		
D	Void_Hare	102	1			
D	Yilbegan	102	1	19248:U,11629:R,11633:R,14162:U,2878:C		
D	Zagh	102	1			
D	Beach_Monk	103	1			
D	Blue_Bascinet	103	1			
D	Doman	103	1			
D	Golden_Bat	103	1	922:A,13576:C,924:R		
D	Halforc_Black_Mage	103	1			
D	Halforc_Dark_Knight	103	1			
D	Halforc_Dragoon	103	1			
D	Halforc_Monk	103	1			
D	Halforc_Paladin	103	1			
D	Halforc_Ranger	103	1			
D	Halforc_Warrior	103	1			
D	Heike_Crab	103	1			
D	Hippomaritimus	103	1	11339:C		
D	Hobgoblin_Beastmaster	103	1			
D	Hobgoblin_Black_Mage	103	1			
D	Hobgoblin_Dark_Knight	103	1			
D	Hobgoblin_Ranger	103	1			
D	Hobgoblin_Red_Mage	103	1			
D	Hobgoblin_Thief	103	1			
D	Hobgoblin_Warrior	103	1			
D	Hobgoblin_White_Mage	103	1			
D	Houu_the_Shoalwader	103	1			
D	Ig-Alima	103	1			
D	Marchelute	103	1	1096:A,940:R		
D	Metal_Shears	103	1	2854:C		
D	Metaquadav_Black_Mage	103	1			
D	Metaquadav_Dark_Knight	103	1			
D	Metaquadav_Paladin	103	1			
D	Metaquadav_Red_Mage	103	1			
D	Metaquadav_Thief	103	1			
D	Metaquadav_Warrior	103	1			
D	Metaquadav_White_Mage	103	1			
D	Onryo	103	1			
D	Valkurm_Emperor	103	1	846:A,15224:C		
D	Belphoebe	104	1			
D	Capricornus	104	1	15954:U		
D	Cernunnos	104	1			
D	Emperor_Arthro	104	1			
D	Fradubio	104	1	15469:VC		
D	Fraelissa	104	1	17211:VC		
D	Halforc_Black_Mage	104	1			
D	Halforc_Dark_Knight	104	1			
D	Halforc_Dragoon	104	1			
D	Halforc_Monk	104	1			
D	Halforc_Paladin	104	1			
D	Halforc_Ranger	104	1			
D	Halforc_Warrior	104	1			
D	Hobgoblin_Beastmaster	104	1			
D	Hobgoblin_Black_Mage	104	1			
D	Hobgoblin_Dark_Knight	104	1			
D	Hobgoblin_Ranger	104	1			
D	Hobgoblin_Red_Mage	104	1			
D	Hobgoblin_Thief	104	1			
D	Hobgoblin_Warrior	104	1			
D	Hobgoblin_White_Mage	104	1			
D	King_Arthro	104	1	4172:A,4174:A,12924:A,836:VC,836:VC,836:C,15899:R		
D	Krabkatoa	104	1	2884:VC,2884:VC,11632:U,11502:U,2879:C		
D	Meteormauler_Zhagtegg	104	1	17947:VC		
D	Panzer_Percival	104	1	894:A,846:U,16714:C,889:C		
D	Quagmire_Pugil	104	1			
D	Sappy_Sycamore	104	1	16027:C		
D	Sunderclaw	104	1			
D	Supplespine_Mujwuj	104	1	2847:C		
D	Yacumama	104	1	11586:U		
D	Yilbegan	104	1	19248:U,11629:R,11633:R,14162:U,2878:C		
D	Ahtu	105	1	535:A,918:C,923:VC		
D	Aither	105	1			
D	Awoken_Freke	105	1			
D	Badshah	105	1			
D	Beorht	105	1			
D	Cherufe	105	1			
D	Deorc	105	1			
D	Eorthe	105	1			
D	Eyegouger	105	1	16021:C		
D	Lacus	105	1			
D	Lanky_Lenglen	105	1			
D	Lumber_Jack	105	1	4172:A,4174:A,13617:A,16580:R,1110:U		
D	Macro_Test	105	1			
D	Prankster_Maverix	105	1	15945:C		
D	Pruina	105	1			
D	Puretos	105	1			
D	Skirling_Liger	105	1	16014:C		
D	Skuld	105	1	11544:U		
D	Sturmtiger	105	1			
D	Suparna	105	1			
D	Suparna_Fledgling	105	1			
D	Thunor	105	1			
D	Tottering_Toby	105	1	953:A,13013:C,574:C		
D	Urd	105	1	16055:U		
D	Vegnix_Greenthumb	105	1			
D	Verthandi	105	1	2881:VC,2881:VC,11634:U,19244:U,2875:C		
D	Weeping_Willow	105	1			
D	Yilbegan	105	1	19248:U,11629:R,11633:R,14162:U,2878:C		
D	Bedrock_Barry	106	1	2842:C		
D	Blobdingnag	106	1	2882:VC,2882:VC,11631:U,11585:U,2876:C		
D	Deathly_Stinger	106	1			
D	Gambilox_Wanderling	106	1			
D	Globster	106	1			
D	Ground_Guzzler	106	1			
D	Lamprey_Lord	106	1	16054:U		
D	Maighdean_Uaine	106	1	14803:A		
D	Ornery_Sheep	106	0	1898:VR		
D	Sallow_Seymour	106	1			
D	Septic_Boil	106	1			
D	Shoggoth	106	1	19245:U		
D	Stinging_Sophie	106	1	912:VC,16486:C,4370:C,846:U		
D	Yilbegan	106	1	19248:U,11629:R,11633:R,14162:U,2878:C		
D	Bhishani	107	1			
D	Bounding_Belinda	107	1			
D	Bubbly_Bernie	107	1	550:A,4400:U		
D	Carnero	107	1	17811:A,882:R,505:U,4372:U,1898:R		
D	Leaping_Lizzy	107	1	926:VC,15351:C,852:U		
D	Ornery_Sheep	107	0	1898:VR		
D	Tococo	107	1	16296:C		
D	Bendigeit_Vran	108	1	18246:A		
D	Chesma	108	1	16306:U		
D	Dawon	108	1	2570:VC,15859:U,16151:U,2570:VC		
D	Forger	108	1	1152:A		
D	Ghillie_Dhu	108	1	19160:C		
D	Goblin_Archaeologist	108	1	748:A,748:C,748:U,508:R,507:R,856:VR,4196:VR,4495:VR,640:VR,688:VR,948:VR,4197:VR,833:VR,868:VR,485:VR,605:VR,840:VR,943:VR,936:VR		
D	Gwynn_ap_Nudd	108	1			
D	Haty	108	1	18246:A		
D	Highlander_Lizard	108	1	2834:C		
D	Otherworldly_Rimester	108	1			
D	Prickly_Sheep	108	1			
D	Rampaging_Ram	108	1	911:A,895:VC,859:A,895:VC,859:VC,859:VC,859:VC,859:C,859:C,859:C		
D	Steelfleece_Baldarich	108	1	911:A,895:VC,859:A,895:VC,859:VC,12356:C,859:VC,859:VC,859:C,859:C		
D	Stray_Mary	108	1	4527:A,505:C,4372:VC,4378:U,17366:C,882:R		
D	Tammuz	108	1	16307:U		
D	Void_Hare	108	1			
D	Yilbegan	108	1	19248:U,11629:R,11633:R,14162:U,2878:C		
D	Ballistosporer	109	1			
D	Blobdingnag	109	1	2882:VC,2882:VC,11631:U,11585:U,2876:C		
D	Bloodpool_Vorax	109	1	924:VC,13058:U,1125:VR		
D	BoWho_Warmonger	109	1	12374:VC		
D	Cobalt_Quadav	109	1	1604:U,1605:U		
D	Globster	109	1			
D	Ground_Guzzler	109	1			
D	Hobgoblin_Beastmaster	109	1			
D	Hobgoblin_Black_Mage	109	1			
D	Hobgoblin_Dark_Knight	109	1			
D	Hobgoblin_Ranger	109	1			
D	Hobgoblin_Red_Mage	109	1			
D	Hobgoblin_Thief	109	1			
D	Hobgoblin_Warrior	109	1			
D	Hobgoblin_White_Mage	109	1			
D	Jolly_Green	109	1	959:A,13228:C,919:U,1237:U		
D	Joyous_Green	109	1			
D	Lamprey_Lord	109	1	16054:U		
D	Metaquadav_Black_Mage	109	1			
D	Metaquadav_Dark_Knight	109	1			
D	Metaquadav_Paladin	109	1			
D	Metaquadav_Red_Mage	109	1			
D	Metaquadav_Thief	109	1			
D	Metaquadav_Warrior	109	1			
D	Metaquadav_White_Mage	109	1			
D	Murk-veined_Baneberry	109	1			
D	NiZho_Bladebender	109	1	16032:C		
D	Septic_Boil	109	1			
D	Shoggoth	109	1	19245:U		
D	Toxic_Tamlyn	109	1	2855:VC		
D	Yilbegan	109	1	19248:U,11629:R,11633:R,14162:U,2878:C		
D	Aither	110	1			
D	Beorht	110	1			
D	Black_Triple_Stars	110	1	891:A,891:C,891:C,891:C		
D	Chuglix_Berrypaws	110	1			
D	Deorc	110	1			
D	Drooling_Daisy	110	1	920:C,920:C,920:C,13838:C		
D	Eldritch_Edge	110	1	16037:C		
D	Eorthe	110	1			
D	Lacus	110	1			
D	Macro_Test	110	1			
D	Pruina	110	1			
D	Puretos	110	1			
D	Ravenous_Crawler	110	1	16020:C		
D	Silk_Caterpillar	110	1	4526:A,816:C		
D	Simurgh	110	1	4172:A,4174:A,17416:A,15736:C,658:R		
D	Skuld	110	1	11544:U		
D	Strix	110	1			
D	Thunor	110	1			
D	Urayuli	110	1			
D	Urd	110	1	16055:U		
D	Verthandi	110	1	2881:VC,2881:VC,11634:U,19244:U,2875:C		
D	Yatagarasu	110	1			
D	Yilbegan	110	1	19248:U,11629:R,11633:R,14162:U,2878:C		
D	Awoken_Gorgimera	111	1			
D	Calcabrina	111	1	2853:C		
D	Erebus	111	1	11587:U		
D	Excenmille_Beaucedine	111	1			
D	Feuerunke	111	1	16056:U		
D	Gargantua	111	1	644:A,13115:C,955:C		
D	Gigas_Beastmaster	111	1			
D	Gigas_Clearcutter	111	1	1604:U,1605:U		
D	Gigas_Hillrazer	111	1	1604:U,1605:U		
D	Gigas_Monk	111	1			
D	Gigas_Ranger	111	1			
D	Gigas_Warrior	111	1			
D	Gjenganger	111	1			
D	Gorehound	111	1			
D	Harnessed_Smilodon_Beaucedine	111	1			
D	Hobgoblin_Beastmaster	111	1			
D	Hobgoblin_Black_Mage	111	1			
D	Hobgoblin_Dark_Knight	111	1			
D	Hobgoblin_Ranger	111	1			
D	Hobgoblin_Red_Mage	111	1			
D	Hobgoblin_Thief	111	1			
D	Hobgoblin_Warrior	111	1			
D	Hobgoblin_White_Mage	111	1			
D	Humbaba	111	1	2829:C		
D	Kalasutrax	111	1			
D	Kirata	111	1	884:VC,18359:VC,861:VC		
D	Largantua	111	1			
D	Lord_Ruthven	111	1	2883:VC,2883:VC,11628:U,15953:U,2877:C		
D	Nue	111	1	884:A,861:C,1012:C,861:U		
D	Orcish_Atlatl	111	1			
D	Orcish_Axeman	111	1			
D	Orcish_Praetor	111	1			
D	Slackjawed_Mukdrom	111	1			
D	Yilbegan	111	1	19248:U,11629:R,11633:R,14162:U,2878:C		
D	Awoken_Angantyr	112	1			
D	Awoken_Hjorvarth	112	1			
D	Awoken_Hrani	112	1			
D	Barbaric_Weapon	112	1	15056:C		
D	Beist	112	1			
D	Biast	112	1	15221:VC		
D	Boreal_Coeurl	112	1			
D	Boreal_Hound	112	1			
D	Boreal_Tiger	112	1			
D	Chaos_Elemental	112	1	1104:A		
D	Duke_Focalor	112	1	2852:C		
D	Erebus	112	1	11587:U		
D	Ereshkigal	112	1	825:C,15467:C,825:U,940:U		
D	Feuerunke	112	1	16056:U		
D	Gigas_Beastmaster	112	1			
D	Gigas_Monk	112	1			
D	Gigas_Ranger	112	1			
D	Gigas_Warrior	112	1			
D	Gjenganger	112	1			
D	Gorehound	112	1			
D	Hobgoblin_Beastmaster	112	1			
D	Hobgoblin_Black_Mage	112	1			
D	Hobgoblin_Dark_Knight	112	1			
D	Hobgoblin_Ranger	112	1			
D	Hobgoblin_Red_Mage	112	1			
D	Hobgoblin_Thief	112	1			
D	Hobgoblin_Warrior	112	1			
D	Hobgoblin_White_Mage	112	1			
D	Koenigstiger	112	1			
D	Kulili	112	1			
D	Lord_Ruthven	112	1	2883:VC,2883:VC,11628:U,15953:U,2877:C		
D	Shadow_Eye	112	1	921:A,13114:C,935:C		
D	Timeworn_Warrior	112	1	19238:U		
D	Yilbegan	112	1	19248:U,11629:R,11633:R,14162:U,2878:C		
D	Axesarion_the_Wanderer	113	1			
D	Frostmane	113	1	1116:A,1163:VC,1163:VC,1163:VC,1123:VC,16944:R		
D	Glazemane	113	1			
D	Hobgoblin_Beastmaster	113	1			
D	Hobgoblin_Black_Mage	113	1			
D	Hobgoblin_Dark_Knight	113	1			
D	Hobgoblin_Ranger	113	1			
D	Hobgoblin_Red_Mage	113	1			
D	Hobgoblin_Thief	113	1			
D	Hobgoblin_Warrior	113	1			
D	Hobgoblin_White_Mage	113	1			
D	Kaneakeluh	113	1			
D	Killer_Jonny	113	1	17969:U		
D	Kreutzet	113	1	18018:VC,842:VC,843:U		
D	Stolas	113	1			
D	Tegmine	113	1	2814:U,2813:U		
D	Vedrfolnir	113	1			
D	Zmey_Gorynych	113	1	2811:U,2813:U		
D	Antican_Decurio	114	0	643:VR		
D	Antican_Decurio_2	114	0	643:VR		
D	Antican_Sagittarius	114	0	643:VR		
D	Antican_Speculator	114	0	643:VR		
D	Antican_Speculator_2	114	0	643:VR		
D	Cactrot_Rapido	114	1	13401:C,1236:VC,17165:R,916:R,1236:VC,1592:VC,1817:VC,1817:C,1817:U		
D	Cactrot_Veloz	114	1			
D	Centurio_XII-I	114	1	14806:VC		
D	Centurio_XIII-V	114	1	1604:U,1605:U		
D	Contantican_Black_Mage	114	1			
D	Contantican_Paladin	114	1			
D	Contantican_Ranger	114	1			
D	Contantican_Warrior	114	1			
D	Decurio_I-III	114	1			
D	Decurio_XIII-LV	114	1	1604:U,1605:U		
D	Donnergugi	114	1	2833:U		
D	Dune_Widow	114	1	838:A,838:A,838:A,13137:R		
D	Flesh_Eater_EAD	114	0	643:VR		
D	Hobgoblin_Beastmaster	114	1			
D	Hobgoblin_Black_Mage	114	1			
D	Hobgoblin_Dark_Knight	114	1			
D	Hobgoblin_Ranger	114	1			
D	Hobgoblin_Red_Mage	114	1			
D	Hobgoblin_Thief	114	1			
D	Hobgoblin_Warrior	114	1			
D	Hobgoblin_White_Mage	114	1			
D	Nandi	114	1	16025:U		
D	Princeps_XIII-LXXXIX	114	1	1604:U,1605:U		
D	Sabotender	114	0	4509:VC		
D	Sabotender_Corrido	114	1	2818:U,2816:U		
D	Triarius_XIII-LIX	114	1	1604:U,1605:U		
D	Tsuchigumo	114	1			
D	Chepelle	115	1			
D	Farruca_Fly	115	1	11635:U		
D	Jyeshtha	115	1	15955:U		
D	Numbing_Norman	115	1	19305:C		
D	Nunyenunc	115	1	18394:A		
D	Orcus	115	1	2885:VC,11630:U,15948:U,2880:C		
D	Raker_Bee	115	1			
D	Rummager_Beetle	115	1			
D	Tom_Tit_Tat	115	1	4368:VC,834:C,16443:C,4369:VR		
D	Virvatuli	115	1			
D	Yilbegan	115	1	19248:U,11629:R,11633:R,14162:U,2878:C		
D	Bolster	116	1			
D	Duke_Decapod	116	1	16185:C		
D	Prickly_Pitriv	116	1			
D	Rw_Nw_Prt_M_Hrw	116	1			
D	Sharp-Eared_Ropipi	116	1	15218:A		
D	Spiny_Spipi	116	1	816:VC,13607:C,816:VC,816:VC		
D	Yagudo_Centurion	116	1			
D	Yagudo_Underling	116	1			
D	Yagudo_Vicar	116	1			
D	Allocamelus	117	1			
D	Chesma	117	1	16306:U		
D	Dawon	117	1	2570:VC,15859:U,16151:U,2570:VC		
D	Goblin_Archaeologist	117	1	748:A,748:C,748:U,508:R,507:R,856:VR,4196:VR,4495:VR,640:VR,688:VR,948:VR,4197:VR,833:VR,868:VR,485:VR,605:VR,840:VR,943:VR,936:VR		
D	Habrok	117	1	11528:C		
D	Herbage_Hunter	117	1	11493:C		
D	Otherworldly_Rimester	117	1			
D	Prickly_Sheep	117	1			
D	Serpopard_Ishtar	117	1	893:U,4359:VC,4359:VC,857:U,857:U,857:U,13086:C,938:U		
D	Serpopard_Ninlil	117	1			
D	Smierc	117	1			
D	Tammuz	117	1	16307:U		
D	Void_Hare	117	1			
D	Yara_Ma_Yha_Who	117	1	15546:A,953:C,572:VR,573:R,575:C		
D	Yilbegan	117	1	19248:U,11629:R,11633:R,14162:U,2878:C		
D	Abyssdiver	118	1			
D	Backoo	118	1	2826:C		
D	Botulus_Rex	118	1			
D	Buburimboo	118	1	868:VC,13057:C		
D	Helldiver	118	1	847:A,17281:VC		
D	Hobgoblin_Beastmaster	118	1			
D	Hobgoblin_Black_Mage	118	1			
D	Hobgoblin_Dark_Knight	118	1			
D	Hobgoblin_Ranger	118	1			
D	Hobgoblin_Red_Mage	118	1			
D	Hobgoblin_Thief	118	1			
D	Hobgoblin_Warrior	118	1			
D	Hobgoblin_White_Mage	118	1			
D	Theoyagudo_Bard	118	1			
D	Theoyagudo_Black_Mage	118	1			
D	Theoyagudo_Monk	118	1			
D	Theoyagudo_Ninja	118	1			
D	Theoyagudo_Samurai	118	1			
D	Theoyagudo_Summoner	118	1			
D	Theoyagudo_White_Mage	118	1			
D	Wake_Warder_Wanda	118	1	18605:C		
D	Chonchon	119	1	15941:VC		
D	Coo_Keja_the_Unseen	119	1	15504:VC		
D	Daggerclaw_Dracos	119	1	853:C,16434:U		
D	Farruca_Fly	119	1	11635:U		
D	Hobgoblin_Beastmaster	119	1			
D	Hobgoblin_Black_Mage	119	1			
D	Hobgoblin_Dark_Knight	119	1			
D	Hobgoblin_Ranger	119	1			
D	Hobgoblin_Red_Mage	119	1			
D	Hobgoblin_Thief	119	1			
D	Hobgoblin_Warrior	119	1			
D	Hobgoblin_White_Mage	119	1			
D	Jyeshtha	119	1	15955:U		
D	Lord_Asag	119	1			
D	Naa_Zeku_the_Unwaiting	119	1	16018:C		
D	Orcus	119	1	2885:VC,11630:U,15948:U,2880:C		
D	Patripatan	119	1	19230:C		
D	Raker_Bee	119	1			
D	Rummager_Beetle	119	1			
D	Theoyagudo_Bard	119	1			
D	Theoyagudo_Black_Mage	119	1			
D	Theoyagudo_Monk	119	1			
D	Theoyagudo_Ninja	119	1			
D	Theoyagudo_Samurai	119	1			
D	Theoyagudo_Summoner	119	1			
D	Theoyagudo_White_Mage	119	1			
D	Waraxe_Beak	119	1	4435:VC,4435:VC,4435:VC,4435:VC,14005:C,854:VC,854:VC,854:VC,854:VC		
D	Warblade_Beak	119	1			
D	Yilbegan	119	1	19248:U,11629:R,11633:R,14162:U,2878:C		
D	Aither	120	1			
D	Arke	120	1			
D	Balam-Agab	120	1			
D	Bashe	120	1	16031:C		
D	Beorht	120	1			
D	Blighting_Brand	120	1	16038:C		
D	Climbpix_Highrise	120	1	17474:A		
D	Deadly_Dodo	120	1	4435:VC,854:VC,842:VC,1014:C		
D	Deorc	120	1			
D	Dribblix_Greasemaw	120	1			
D	Eorthe	120	1			
D	Goji	120	1			
D	Lacus	120	1			
D	Macro_Test	120	1			
D	Old_Sabertooth	120	1			
D	Pruina	120	1			
D	Puretos	120	1			
D	Roc	120	1	4172:A,4174:A,16822:A,18587:C,658:R		
D	Skuld	120	1	11544:U		
D	Thunderclaw_Thuban	120	1	16028:U		
D	Thunor	120	1			
D	Urd	120	1	16055:U		
D	Verthandi	120	1	2881:VC,2881:VC,11634:U,19244:U,2875:C		
D	Yilbegan	120	1	19248:U,11629:R,11633:R,14162:U,2878:C		
D	Bastet	121	1	2830:U		
D	Cath_Palug	121	1			
D	Doomed_Pilgrims	121	1			
D	Elusive_Edwin	121	1	16019:U		
D	Greenman	121	1			
D	Grwnan	121	1			
D	Guardian_Treant	121	1			
D	Hobgoblin_Beastmaster	121	1			
D	Hobgoblin_Black_Mage	121	1			
D	Hobgoblin_Dark_Knight	121	1			
D	Hobgoblin_Ranger	121	1			
D	Hobgoblin_Red_Mage	121	1			
D	Hobgoblin_Thief	121	1			
D	Hobgoblin_Warrior	121	1			
D	Hobgoblin_White_Mage	121	1			
D	Holey_Horror	121	1			
D	Huwasi	121	1	2840:U		
D	Isonade	121	1			
D	Keeper_of_Halidom	121	1	919:A,1237:A,919:A,16990:UR		
D	Keeper_of_Heiligtum	121	1			
D	Noble_Mold	121	1	15220:VC		
D	Ruebezahl	121	1			
D	Skeleton_Scuffler	121	1			
D	Douma_Weapon	122	1			
D	Eldhrimnir	122	1			
D	Fired_Urn	122	1			
D	Katashiro_Weapon	122	1			
D	Lode_Golem	122	1			
D	Martinet	122	1	2817:U,2812:U		
D	Mimic_Jester	122	1			
D	Mimic_King	122	1			
D	Mimic_Mage	122	1			
D	Mokkurkalfi	122	1			
D	Nargun	122	1	2817:U,2815:U		
D	Nightmare_Vase	122	1	954:A,954:A,914:A,942:C,954:A,954:A,914:A,16913:R		
D	Rogue_Receptacle	122	1	11533:U		
D	Shikigami_Weapon	122	1	14468:VC		
D	Steely_Weapon	122	1			
D	Bayawak	123	1	19237:C		
D	Carthi	123	1			
D	Demisahagin_Bard	123	1			
D	Demisahagin_Dragoon	123	1			
D	Demisahagin_Monk	123	1			
D	Demishagin_White_Mage	123	1			
D	Hobgoblin_Beastmaster	123	1			
D	Hobgoblin_Black_Mage	123	1			
D	Hobgoblin_Dark_Knight	123	1			
D	Hobgoblin_Ranger	123	1			
D	Hobgoblin_Red_Mage	123	1			
D	Hobgoblin_Thief	123	1			
D	Hobgoblin_Warrior	123	1			
D	Hobgoblin_White_Mage	123	1			
D	Holy_Moly	123	1			
D	Koropokkur	123	1	11338:U		
D	Meww_the_Turtlerider	123	1	17843:VC		
D	Mischievous_Micholas	123	1	4468:VC,17296:U,17618:R,4432:VC,4468:VC,4432:VC,4468:VC,4596:U,4412:VC		
D	Moly	123	1			
D	Nasus	123	1			
D	Pyuu_the_Spatemaker	123	1	2850:U		
D	Rose_Garden	123	1	920:C,920:C,15547:U,4598:R,1446:VR		
D	Tipha	123	1			
D	Voluptuous_Vilma	123	1	920:C,920:C,15547:VC,4598:VR,1446:VR		
D	Young_Opo-opo	123	0	4468:U,4596:VR		
D	Acolnahuacatl	124	1	11534:R		
D	Bisque-heeled_Sunberry	124	1	1487:A		
D	Bright-handed_Kunberry	124	1	15468:VC		
D	Edacious_Opo-opo	124	1	4468:VC,14465:U		
D	Hoar-knuckled_Rimberry	124	1	16034:R		
D	Hobgoblin_Beastmaster	124	1			
D	Hobgoblin_Black_Mage	124	1			
D	Hobgoblin_Dark_Knight	124	1			
D	Hobgoblin_Ranger	124	1			
D	Hobgoblin_Red_Mage	124	1			
D	Hobgoblin_Thief	124	1			
D	Hobgoblin_Warrior	124	1			
D	Hobgoblin_White_Mage	124	1			
D	Kappa_Akuso	124	1			
D	Kappa_Biwa	124	1			
D	Kappa_Bonze	124	1			
D	Noctonberry_Black_Mage	124	1			
D	Noctonberry_Ninja	124	1			
D	Noctonberry_Summoner	124	1			
D	Noctonberry_Thief	124	1			
D	Powderer_Penny	124	1	16016:C		
D	Woodland_Sage	124	1	17529:U		
D	Young_Opo-opo	124	0	4468:U		
D	Antican_Eques	125	0	643:VR		
D	Antican_Essedarius	125	0	643:VR		
D	Antican_Retiarius	125	0	643:VR		
D	Awoken_Dendainsonne	125	1			
D	Cactuar	125	0	4509:VC		
D	Cactuar_Cantautor	125	1	916:A,1236:A,916:A,14128:U		
D	Calchas	125	1	19278:U		
D	Celphie	125	1	893:U,15505:C,4359:VC,938:VR		
D	Dahu	125	1	2835:U		
D	Desert_Worm	125	0	643:VR		
D	Eastern_Sphinx	125	1			
D	Goblin_Welldigger	125	0	4509:C		
D	King_Uropygid	125	1			
D	King_Vinegarroon	125	1	15223:C,901:U,18255:U		
D	Maharaja	125	1			
D	Picolaton	125	1	11343:C		
D	Sabotender_Campeador	125	1			
D	Sabotender_Enamorado	125	1			
D	Sabotender_Mercenario	125	1			
D	Western_Sphinx	125	1			
D	Atkorkamuy	126	1	2813:U,2816:U		
D	Awoken_Tanngrisnir	126	1			
D	Dazbog_Qufim	126	1			
D	Dosetsu_Tree	126	1	17814:C		
D	Echion	126	1			
D	Giant_Beastmaster	126	1			
D	Giant_High_Ranger	126	1			
D	Giant_Monk	126	1			
D	Giant_Warrior	126	1			
D	Gloom_Phantom_Qufim	126	1			
D	Hobgoblin_Beastmaster	126	1			
D	Hobgoblin_Black_Mage	126	1			
D	Hobgoblin_Dark_Knight	126	1			
D	Hobgoblin_Ranger	126	1			
D	Hobgoblin_Red_Mage	126	1			
D	Hobgoblin_Thief	126	1			
D	Hobgoblin_Warrior	126	1			
D	Hobgoblin_White_Mage	126	1			
D	Ingaevon	126	1			
D	Jester_Malatrix	126	1			
D	Kaggen	126	1			
D	Kraken_fished_NM	126	1	888:C,4484:R,1726:R,770:VR		
D	Magh_Bihu_Qufim	126	1			
D	Malefic_Fencer	126	1			
D	Qoofim	126	1	16033:C		
D	Seed_Mandragora	126	1			
D	Slippery_Sucker	126	1	16023:C		
D	Trickster_Kinetix	126	1	16657:C		
D	Ancient_Weapon	127	1			
D	Behemoth	127	1	860:VC,860:VC,3342:R		
D	Doglix_Muttsnout	127	1			
D	Gudanna	127	1			
D	King_Behemoth	127	1	860:A,860:C,6416:R,883:A,831:VC,883:C,1527:VC		
D	Legendary_Weapon	127	1			
D	Moxnix_Nightgoggle	127	1			
D	Picklix_Longindex	127	1			
D	Pil_VNM	127	1			
D	Sovereign_Behemoth	127	1			
D	Adamantoise	128	1	646:A,646:VC,646:C,646:C,12361:U,13794:R,3344:R		
D	Aspidochelone	128	1	646:A,646:VC,646:C,646:C,908:C,1525:VC,12361:U,13794:R		
D	Tolba	128	1			
D	Count_Bifrons	129	1			
D	Gherrmoga	129	1			
D	Serket	129	1	4175:VR,4173:VR,11287:VC,19213:VC,12348:VR,13552:VR,16767:VR,901:VR		
D	Aello	130	1			
D	Aellos_Handmaiden	130	1			
D	Byakko	130	1	1406:A,18163:A,1406:C,18198:C,722:U,837:U,860:U,860:U,12818:C,658:VR,1311:VR		
D	Despot	130	1	1422:A,1442:VC,1422:C,18044:U		
D	Genbu	130	1	1404:A,18161:A,1404:C,12296:C,12434:C,1110:VR,901:C,908:U,1311:U,655:R,722:VR		
D	Kirin_Strange_Happenings	130	1			
D	Mimic	130	1	1058:A		
D	Seiryu	130	1	1405:A,1405:C,18162:A,17659:C,12690:C,903:U,1133:U,4272:U,836:VR,837:VR,4486:VR		
D	Suzaku	130	1	1407:A,1407:C,18164:A,12946:C,18043:C,836:U,747:R,831:R,901:VR,1110:U,1313:C,1313:U,1313:U		
D	Adamastor	132	1	11558:C	1482	
D	Akash	132	1	2490:VR		
D	Angler_Tiger	132	0	2893:U		
D	Baba_Yaga	132	1	11745:C	1486	
D	Bathyal_Gigas	132	0	2894:U		
D	Black_Merino	132	0	2891:U		
D	Brae_Opo-Opo	132	0	4468:U		
D	Briareus	132	1	11519:A,2929:A,2929:VC,16379:VC,3228:VC,3226:R,2498:R	1480	1280
D	Brooder	132	1	11552:C,14085:R		
D	Cankercap	132	0	2901:U		
D	Carabosse	132	1	11512:A,2930:A,2930:VC,16428:VC,3229:VC,3227:R,15427:R	1481	1282
D	Chasmic_Hornet	132	1	2936:A,2936:VC,11549:C,11599:R	1421	
D	Crepuscule_Puk	132	0	2899:U		
D	Demersal_Gigas	132	0	2896:U		
D	Dozing_Dorian	132	1	11559:C		1286
D	Farfadet	132	0	2898:U		
D	Grandgousier	132	1	11742:C	1484	
D	Hadal_Gigas	132	0	2895:U		
D	Hadhayosh	132	1	15474:A,12920:VC,14060:R,883:U,3227:VC,3228:U		1279
D	Hammering_Ram	132	0	2892:U		
D	Irrlicht	132	1	15060:VC,11736:R		
D	Karkinos	132	1	11515:A,11732:VC,3227:VC,3228:VC,16540:R		1281
D	Keesha_Poppo	132	1	2941:A,2941:VC,12999:C,11602:R		
D	La_Theine_Liege	132	1	11562:C	1485	
D	Lugarhoo	132	1	11418:C		1285
D	Luison	132	0	2902:U		
D	Mangy-tailed_Marvin	132	1	2935:A,2935:VC,11638:VC,11554:R	1412	
D	Meditator	132	1	2490:VR		
D	Megamaw_Mikey	132	1	2942:A,2942:VC,18961:C,11738:R		1287
D	Megantereon	132	1	16381:C	1479	1288
D	Nahn	132	1	16488:VC,11600:R	1487	
D	Nguruvilu	132	1	11420:C		
D	Ovni	132	1	11734:A,14365:C,3226:VC,3229:VC,11728:R,1788:R	1380	1284
D	Pantagruel	132	1	11606:C	1483	
D	Piasa	132	1	12320:C,11601:R		
D	Plateau_Glider	132	0	2897:U		
D	Poroggo_Dom_Juan	132	1	19324:A,11608:C		
D	Poroggo_Seducteur	132	0	2900:U		
D	Ruminator	132	1	11510:A,15020:VC,19282:R,3226:U,3229:U		1283
D	Toppling_Tuber	132	1	11744:C		
D	Trudging_Thomas	132	1	11557:C	1478	
D	Adamantking_Image	134	1			
D	Angra_Mainyu	134	1	3424:A,3493:R		
D	Arch_Angra_Mainyu	134	1	3493:C,11919:C,18623:C,19763:C		
D	Ascetox_Ratgums	134	1	3357:VC,1470:VR,1520:VR,3493:R		
D	Avatar_Idol	134	1			
D	BeZhe_Keeprazer	134	1	3357:VC,1469:VR,1470:VR,1521:VR,3493:R,1456:VR		
D	Bhuu_Wjato_the_Firepool	134	1	3357:VC,1466:VR,1464:VR,1518:VR,3493:R,1450:VR		
D	Bordox_Kittyback	134	1	3357:VC,1470:VR,1520:VR,3493:R		
D	Brewnix_Bittypupils	134	1	3357:VC,1470:VR,1520:VR,3493:R		
D	Caa_Xaza_the_Madpiercer	134	1	3357:VC,1466:VR,1464:VR,1518:VR,3493:R,1450:VR		
D	Cavanneche	134	1	3428:A,11821:C,3493:C		
D	Cobraclaw_Buchzvotch	134	1	3357:VC,1516:VR,1517:VR,1519:VR,3493:R,1453:VR		
D	Dagourmarche	134	1			
D	DeBho_Pyrohand	134	1	3357:VC,1469:VR,1470:VR,1521:VR,3493:R,1456:VR		
D	Deathcaller_Bidfbid	134	1	3357:VC,1516:VR,1517:VR,1519:VR,3493:R,1453:VR		
D	Drakefeast_Wubmfub	134	1	3357:VC,1516:VR,1517:VR,1519:VR,3493:R,1453:VR		
D	Draklix_Scalecrust	134	1	3357:VC,1470:VR,1520:VR,3493:R		
D	Droprix_Granitepalms	134	1	3357:VC,1470:VR,1520:VR,3493:R		
D	Elvaanlopper_Grokdok	134	1	3357:VC,1516:VR,1517:VR,1519:VR,3493:R,1453:VR		
D	Fire_Pukis	134	1			
D	Foo_Peku_the_Bloodcloak	134	1	3357:VC,1466:VR,1464:VR,1518:VR,3493:R,1450:VR		
D	GaFho_Venomtouch	134	1	3357:VC,1469:VR,1470:VR,1521:VR,3493:R,1456:VR		
D	Galkarider_Retzpratz	134	1	3357:VC,1516:VR,1517:VR,1519:VR,3493:R,1453:VR		
D	Gibberox_Pimplebeak	134	1	3357:VC,1470:VR,1520:VR,3493:R		
D	GoTyo_Magenapper	134	1	3357:VC,1469:VR,1470:VR,1521:VR,3493:R,1456:VR		
D	Goblin_Statue	134	1			
D	Goublefaupe	134	1			
D	GuKhu_Dukesniper	134	1	3357:VC,1469:VR,1470:VR,1521:VR,3493:R,1456:VR		
D	GuNha_Wallstormer	134	1	3357:VC,1469:VR,1470:VR,1521:VR,3493:R,1456:VR		
D	Guu_Waji_the_Preacher	134	1	3357:VC,1466:VR,1464:VR,1518:VR,3493:R,1450:VR		
D	Heavymail_Djidzbad	134	1	3357:VC,1516:VR,1517:VR,1519:VR,3493:R,1453:VR		
D	Hee_Mida_the_Meticulous	134	1	3357:VC,1466:VR,1464:VR,1518:VR,3493:R,1450:VR		
D	Hitaume	134	1	3427:A,11918:C,3493:C		
D	Humegutter_Adzjbadj	134	1	3357:VC,1516:VR,1517:VR,1519:VR,3493:R,1453:VR		
D	Jeunoraider_Gepkzip	134	1	3357:VC,1516:VR,1517:VR,1519:VR,3493:R,1453:VR		
D	JiFhu_Infiltrator	134	1	3357:VC,1469:VR,1470:VR,1521:VR,3493:R,1456:VR		
D	JiKhu_Towercleaver	134	1	3357:VC,1469:VR,1470:VR,1521:VR,3493:R,1456:VR		
D	Knii_Hoqo_the_Bisector	134	1	3357:VC,1466:VR,1464:VR,1518:VR,3493:R,1450:VR		
D	Koo_Saxu_the_Everfast	134	1	3357:VC,1466:VR,1464:VR,1518:VR,3493:R,1450:VR		
D	Kuu_Xuka_the_Nimble	134	1	3357:VC,1466:VR,1464:VR,1518:VR,3493:R,1450:VR		
D	Lockbuster_Zapdjipp	134	1	3357:VC,1516:VR,1517:VR,1519:VR,3493:R,1453:VR		
D	Maa_Zaua_the_Wyrmkeeper	134	1	3357:VC,1466:VR,1464:VR,1518:VR,3493:R,1450:VR		
D	MiRhe_Whisperblade	134	1	3357:VC,1469:VR,1470:VR,1521:VR,3493:R,1456:VR		
D	Mildaunegeux	134	1			
D	Mithraslaver_Debhabob	134	1	3357:VC,1516:VR,1517:VR,1519:VR,3493:R,1453:VR		
D	Moltenox_Stubthumbs	134	1	3357:VC,1470:VR,1520:VR,3493:R		
D	Morblox_Chubbychin	134	1	3357:VC,1470:VR,1520:VR,3493:R		
D	MuGha_Legionkiller	134	1	3357:VC,1469:VR,1470:VR,1521:VR,3493:R,1456:VR		
D	NaHya_Floodmaker	134	1	3357:VC,1469:VR,1470:VR,1521:VR,3493:R,1456:VR		
D	Nee_Huxa_the_Judgmental	134	1	3357:VC,1466:VR,1464:VR,1518:VR,3493:R,1450:VR		
D	NuBhi_Spiraleye	134	1	3357:VC,1469:VR,1470:VR,1521:VR,3493:R,1456:VR		
D	Petro_Pukis	134	1			
D	Pignonpausard	134	1	3426:A,11820:C,3493:C		
D	Poison_Pukis	134	1			
D	Puu_Timu_the_Phantasmal	134	1	3357:VC,1466:VR,1464:VR,1518:VR,3493:R,1450:VR		
D	Quiebitiel	134	1			
D	Rearguard_Eye	134	1			
D	Routsix_Rubbertendon	134	1	3357:VC,1470:VR,1520:VR,3493:R		
D	Ruffbix_Jumbolobes	134	1	3357:VC,1470:VR,1520:VR,3493:R		
D	Ryy_Qihi_the_Idolrobber	134	1	3357:VC,1466:VR,1464:VR,1518:VR,3493:R,1450:VR		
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
D	Vanguard_Eye	134	1	4248:U		
D	Velosareon	134	1			
D	Warchief_Tombstone	134	1			
D	Whistrix_Toadthroat	134	1	3357:VC,1470:VR,1520:VR,3493:R		
D	Wind_Pukis	134	1			
D	Wraithdancer_Gidbnod	134	1	3357:VC,1516:VR,1517:VR,1519:VR,3493:R,1453:VR		
D	Xaa_Chau_the_Roctalon	134	1	3357:VC,1466:VR,1464:VR,1518:VR,3493:R,1450:VR		
D	Xhoo_Fuza_the_Sublime	134	1	3357:VC,1466:VR,1464:VR,1518:VR,3493:R,1450:VR		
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
D	Effigy_Prototype	135	1			
D	Icon_Prototype	135	1			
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
D	Prototype_Eye	135	1			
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
D	Statue_Prototype	135	1			
D	Tombstone_Prototype	135	1			
D	Vanguard_Eye	135	1	4248:U		
D	Yang	135	1			
D	Ying	135	1			
D	Allied_Armored_Belfry	136	1			
D	Amphiptere	136	1	2750:VC,2752:VR,2753:VR		
D	Astika	136	1			
D	BoDho_Hundredfist	136	1			
D	Came-cruse	136	1	2819:U,2822:U		
D	DiDha_Adamantfist	136	1			
D	Erebus	136	1	11587:U		
D	Eurytos	136	1			
D	Feuerunke	136	1	16056:U		
D	Frost_Bomb	136	1			
D	Gjenganger	136	1			
D	Gorehound	136	1			
D	GrandGoule	136	1	18453:U		
D	Kaiser_Behemoth_S	136	1			
D	Kaliya	136	1			
D	Lord_Ruthven	136	1	2883:VC,2883:VC,11628:U,15953:U,2877:C		
D	Maat_campaign	136	1			
D	Moo_Ouzi_the_SwiftbladeS	136	1			
D	One-eyed_Gwajboj_S	136	1			
D	Orcish_Bloodletter	136	1			
D	Scylla	136	1	2810:A,2755:VC,2755:VC,2824:VC,2824:VC,1311:U,1312:R,19126:U		
D	Shesha	136	1			
D	Time_Bomb	136	1			
D	Vasuki	136	1			
D	Yilbegan	136	1	19248:U,11629:R,11633:R,14162:U,2878:C		
D	Allied_Armored_Belfry	137	1			
D	BoDho_Hundredfist	137	1			
D	DiDha_Adamantfist	137	1			
D	Erebus	137	1	11587:U		
D	Eurytos	137	1			
D	Feuerunke	137	1	16056:U		
D	Frost_Bomb	137	1			
D	Gjenganger	137	1			
D	Gorehound	137	1			
D	Graoully	137	1	17766:U		
D	Greater_Amphiptere	137	1	2750:C,2750:U,2750:U,2752:VR,2753:VR		
D	Kaiser_Behemoth_S	137	1			
D	Lord_Ruthven	137	1	2883:VC,2883:VC,11628:U,15953:U,2877:C		
D	Maat_campaign	137	1			
D	Moo_Ouzi_the_SwiftbladeS	137	1			
D	One-eyed_Gwajboj_S	137	1			
D	Prince_Orobas	137	1	19161:U		
D	Tikbalang	137	1	18609:U		
D	Time_Bomb	137	1			
D	Yilbegan	137	1	19248:U,11629:R,11633:R,14162:U,2878:C		
D	Zirnitra	137	1	2810:A,2810:C,2750:VC,2750:VC,2823:VC,2823:VC,2823:VC,647:C,19236:C		
D	Allied_Armored_Belfry	138	1			
D	BiGho_Headtaker_past	138	1			
D	DeVyu_Headhunter_past	138	1			
D	Eurytos	138	1			
D	Eurytos_Small	138	1			
D	GoBhu_Herohunter	138	1			
D	Jagidbod_of_Clan_Reaper	138	1			
D	Kaiser_Behemoth_S	138	1			
D	Maat_campaign	138	1			
D	Shadowguard_Demon	138	1			
D	Zvahl_Fortalice	138	1			
D	Armsmaster_Dekbuk	139	1			
D	Armsmaster_Dekbuk_2	139	1			
D	Atori-Tutori_qm	139	1			
D	Bisan	139	1			
D	Bonesetter_Medokvok	139	1			
D	Bruteborn_Krushkosh	139	1			
D	Chest_OPlenty	139	1			
D	Chlevnik	139	1			
D	Coffer_OPlenty	139	1			
D	Compound_Eyes	139	1			
D	Crackshot_Zwogchog	139	1			
D	Darokbok_of_Clan_Reaper	139	1			
D	Derakbak_of_Clan_Wolf	139	1			
D	Dragonian_Berzerker	139	1			
D	Dragonian_Minstrel	139	1			
D	Dread_Dragon	139	1			
D	Evil_Oscar	139	1			
D	Fighting_Sheep	139	1			
D	Gerjis	139	1			
D	Helltail_Harry	139	1			
D	Helltail_Harry_2	139	1			
D	Huntfly	139	1			
D	Invulnerable_Mazzgozz	139	1			
D	Invulnerable_Mazzgozz_2	139	1			
D	Jagidbod_of_Clan_Reaper	139	1			
D	Keeneyed_Aufwuf	139	1			
D	Keeneyed_Aufwuf_2	139	1			
D	Longarmed_Gottditt	139	1			
D	Longarmed_Gottditt_2	139	1			
D	Maat_blm	139	1			
D	Maat_rng	139	1			
D	Maat_war	139	1			
D	Malodorous_Mort	139	1			
D	Minds-eyed_Klugwug	139	1			
D	Minds-eyed_Klugwug_2	139	1			
D	Orcish_Onager	139	1			
D	Pilwiz	139	1			
D	Reaper_Clan_Warmachine	139	1			
D	Sobbing_Eyes	139	1			
D	Spotter	139	1			
D	Undefeatable_Sappdapp	139	1			
D	Undefeatable_Sappdapp_2	139	1			
D	Wolf_Clan_Warmachine	139	1			
D	Wyvernkin_Dragzagg	139	1			
D	Carrion_Dragon	140	1			
D	Colo-colo	140	1			
D	Cyranuce_M_Cutauleon	140	1			
D	Fodderchief_Vokdek	140	1			
D	Kalamainu	140	1			
D	Kilioa	140	1			
D	Strongarm_Zodvad	140	1			
D	Sureshot_Snatgat	140	1			
D	Thousandarm_Deshglesh	140	1			
D	Warchief_Vatgit	140	1			
D	Chariotbuster_Byakzak	141	1	17708:A		
D	Hundredscar_Hajwaj	141	1			
D	Kegpaunch_Doshgnosh	141	1	11529:C		
D	Orcish_Panzer	141	1			
D	Ashmaker_Gotblut	142	1			
D	Awoken_Ariri_Samariri	143	1			
D	BeHya_Hundredwall	143	1	2841:C		
D	BuGhi_Howlblade	143	1			
D	Incensed_Pineapple	143	1			
D	Mind-warped_Scorpion	143	1			
D	NiGhu_Nestfender	143	1	1101:A		
D	NoMho_Crimsonarmor	143	1			
D	QuVho_Deathhurler	143	1	15052:C		
D	ZiGhi_Boneeater	143	1			
D	Atori-Tutori_qm	144	1			
D	Chest_OPlenty	144	1			
D	Coffer_OPlenty	144	1			
D	Dark_Dragon	144	1			
D	Fee	144	1			
D	Gaki	144	1			
D	GoBha_Slaughterer	144	1			
D	KuJhu_Graniteskin	144	1			
D	Maat_bst	144	1			
D	Maat_rdm	144	1			
D	Maat_thf	144	1			
D	Maats_Pet	144	1			
D	Macha	144	1			
D	Metsanhaltija	144	1			
D	Metsanneitsyt	144	1			
D	Onki	144	1			
D	Osschaarts_Bat	144	1			
D	Rasetsu	144	1			
D	SaNha_Soulsaver	144	1			
D	Seeker	144	1			
D	Tartaruga_Gigante	144	1			
D	The_Waughroon_Kid	144	1			
D	Time_Bomb	144	1			
D	Titanis_Dax	144	1			
D	Titanis_Jax	144	1			
D	Titanis_Max	144	1			
D	Titanis_Xax	144	1			
D	Eyy_Mon_the_Ironbreaker	145	1	16509:A		
D	Hoo_Mjuu_the_Torrent	145	1	12798:C,4746:C,17132:R		
D	Juu_Duzu_the_Whirlwind	145	1			
D	Quu_Xijo_the_Illusory	145	1	2838:C		
D	Vaa_Huja_the_Erudite	145	1			
D	Vuu_Puqu_the_Beguiler	145	1	4994:C		
D	Yagudo_Lookout	145	1			
D	Zhuu_Buxu_the_Silent	145	1	12298:A		
D	Atori-Tutori_qm	146	1			
D	Bitoso	146	1			
D	Black_Dragon	146	1			
D	Buu_Xolo_the_Bloodfaced	146	1			
D	Chest_OPlenty	146	1			
D	Coffer_OPlenty	146	1			
D	Dromiceiomimus	146	1			
D	Giant_Moa	146	1			
D	Juu_Zeni_the_Poisonmist	146	1			
D	Kaa_Xehi_the_Doomsayer	146	1			
D	King_of_Batons	146	1			
D	King_of_Coins	146	1			
D	King_of_Cups	146	1			
D	King_of_Swords	146	1			
D	Kutkha	146	1			
D	Large_Box	146	1			
D	Maat_mnk	146	1			
D	Maat_smn	146	1			
D	Maat_whm	146	1			
D	Maats_Avatar	146	1			
D	Macan_Gadangan	146	1			
D	Medium_Box	146	1			
D	Pha_Groxo_the_Aloof	146	1			
D	Queen_of_Batons	146	1	984:U		
D	Queen_of_Cups	146	1	971:U		
D	Searcher	146	1			
D	Small_Box	146	1			
D	Wyrm	146	1			
D	Xee_Khoyi_the_Shrouded	146	1			
D	Zuu_Feya_the_Impassive	146	1			
D	BiGho_Headtaker_B	147	1			
D	DaDha_Hundredmask	147	1			
D	DeVyu_Headhunter	147	1	495:A,495:VC,495:VC,495:VC		
D	GaBhu_Unvanquished	147	1			
D	GeDha_Evileye	147	1	4744:U,4745:U,13073:C,13731:R		
D	GoBhu_Gascon	147	1	494:A,494:VC,494:VC,494:VC		
D	Magnes_Quadav_NM	147	1			
D	Mimic	147	1	1043:A		
D	Nickel_Quadav_NM	147	1			
D	ZoKhu_Blackcloud	147	1			
D	Adaman_Quadav	148	1	1433:VC,748:R		
D	Diamond_Quadav	148	1	787:A,1428:A,4741:U,4621:R,4719:U,13616:U,4613:R,4618:VR		
D	Ruby_Quadav	148	1	1430:VC,4659:C,786:VC		
D	ZaDha_Adamantking_QD	148	1	751:A,1428:A,4748:A,17073:R,4172:VR,4174:VR,4175:VR		
D	Barakbok	149	1			
D	Bilopdop	149	1			
D	Blubbery_Bulge	149	1	637:C,637:C		
D	Deloknok	149	1			
D	Dirtyhanded_Gochakzuk	149	1	17437:A,17437:A		
D	Gavotvut	149	1			
D	Hawkeyed_Dnatbat	149	1			
D	Hematic_Cyst	149	1			
D	One-eyed_Gwajboj	149	1	1095:A		
D	Poisonhand_Gnadgad	149	1			
D	Purpleflash_Brukdok	149	1	1103:A		
D	Steelbiter_Gudrud	149	1			
D	Three-eyed_Prozpuz_D	149	1			
D	Tigerbane_Bakdak	149	1	4876:R,4877:R,4878:VR		
D	Bugaboo	150	1			
D	Mimic	150	1	1042:A		
D	Orcish_Bewitcher	150	1			
D	Orcish_Hexspinner	150	1	1429:VC,4769:C,4799:R,4798:U,4818:R,4770:VR		
D	Orcish_Overlord	150	1	554:A,751:A,1432:A,16938:U		
D	Orcish_Warlord	150	1	1433:VC,4860:C,4798:R,4769:VR,4770:VR,4799:VR,4818:VR		
D	Overlord_Bakgodek	150	1	1432:A,17928:VC,4172:VR,4174:VR,4175:VR		
D	Shatterskull_Mippdapp	150	1			
D	Huu_Xalmo_the_Savage	151	1	1100:A		
D	Lii_Jixa_the_Somnolist	151	1	18607:VC		
D	Mee_Deggi_the_Punisher	151	1			
D	Mimic	151	1	1044:A		
D	Moo_Ouzi_the_Swiftblade	151	1			
D	Odontotyrannus	151	1	4562:A		
D	Quu_Domi_the_Gallant	151	1			
D	Saa_Doyi_the_Fervid	151	1	2857:VC		
D	Tzee_Xicu_the_Manifest	151	1	751:A,1440:A,17528:R,4172:VR,4174:VR,4175:VR,17619:A		
D	Yaa_Haqa_the_Profane	151	1			
D	Yagudo_Avatar	151	1	751:A,1440:A,4898:A		
D	Yagudo_High_Priest	151	1	1428:VC,4750:VC,4741:U,4613:R,4621:R,4719:R,4618:VR		
D	Yagudo_Templar	151	1	1437:VC		
D	Duu_Masa_the_Onecut	152	1			
D	Kee_Taw_the_Nightingale	152	1			
D	Yagudo_Avatar	152	1			
D	Agas	153	1			
D	Ancient_Goobbue	153	1	919:A,1237:A,1264:A,16990:R		
D	Aquarius	153	1	881:A,4400:A		
D	Ayapec	153	1			
D	Beet_Leafhopper	153	1			
D	Ellyllon	153	1	4374:A,13913:C,4386:R,4449:U		
D	Fafnir_Strange_Happenings	153	1			
D	Hidhaegg	153	1			
D	Leshonki	153	1	574:A,574:A,1263:A,1236:C,953:U		
D	Mimic	153	1	1052:A		
D	Modron	153	1			
D	Modrons_Druid	153	1			
D	Templar_Crawler	153	1			
D	Unut	153	1	856:A,856:A,856:A,14287:U		
D	Voluptuous_Vivian	153	1	920:A,13574:U,837:R,13301:R		
D	Fafnir	154	1	903:A,14075:VC,13914:C,867:VC,867:VC,4486:C,16942:U,17653:U,3340:R,16555:VR		
D	Nidhogg	154	1	4486:A,1133:VC,1133:VC,4272:R,865:U,865:U,865:U,865:U,1526:VC		
D	Allied_Armored_Belfry	155	1			
D	BiGho_Headtaker_past	155	1			
D	DeVyu_Headhunter_past	155	1			
D	Eurytos	155	1			
D	Eurytos_Small	155	1			
D	Gargouille_Warden	155	1			
D	GoBhu_Herohunter	155	1			
D	Jagidbod_of_Clan_Reaper	155	1			
D	Kaiser_Behemoth_S	155	1			
D	Maat_campaign	155	1			
D	Shadowbreath	155	1			
D	Shadowguard_Demon	155	1			
D	Varkolak	155	1			
D	Zvahl_Fortalice	155	1			
D	Marquis_Amon_past	156	1			
D	Zeid	156	1			
D	Eurytos	157	1	497:A,499:C,14018:U,12290:VC		
D	Gerwitzs_Scythe	157	1			
D	Ogygos	157	1	497:A,12292:C,499:U,14019:U		
D	Ophion	157	1	497:A,499:C,14018:U,12290:VC		
D	Polybotes	157	1	497:A,499:C,14018:U,12290:VC		
D	Rhoikos	157	1	497:A,499:C,14018:U,12290:VC		
D	Rhoitos	157	1	497:A,499:C,14018:U,12290:VC		
D	Alkyoneus	158	1	12292:VC,497:A,499:U,14022:R		
D	Autarch	158	1	18507:C		
D	Enkelados	158	1	497:A,12292:VC,499:C,14020:U		
D	Ixtab	158	1	940:U,1281:U		
D	Mimas	158	1	16721:R		
D	Pallas	158	1	497:A,12292:C,499:U,14021:R		
D	Porphyrion	158	1	549:A,549:A,549:A,549:A,549:A,549:A		
D	Azure-toothed_Clawberry	159	1			
D	Beryl-footed_Molberry	159	1	1119:A,1162:VC,16899:R,1443:VR		
D	Bonze_Marberry	159	1	1143:A,1143:A		
D	Cleuvarion_M_Resoaix	159	1			
D	Cook_Nalberry	159	1			
D	Cook_Solberry	159	1			
D	Crimson-toothed_Pawberry	159	1	1119:A,1162:VC,1443:R,4902:U,14062:A,1443:VR		
D	Death_from_Above	159	1	17980:A,4370:A,4370:A,4508:C		
D	Flauros	159	1	1282:A,1591:C,4377:C,863:U,927:R		
D	Habetrot	159	1	1295:A,1295:VC,1295:C,1295:C		
D	Manipulator	159	1	12378:A,1165:VC,914:VC,1165:VC		
D	Mimic	159	1	1049:A		
D	Neith	159	1			
D	Nio-A	159	1			
D	Nio-Hum	159	1			
D	Rompaulion_S_Citalle	159	1			
D	Sacrificial_Goblet	159	1	12381:A,954:VC,954:VC,914:C		
D	Sozu_Rogberry	159	1	1119:A,1162:C,16480:A,1443:R		
D	Sozu_Sarberry	159	1	1119:A,1162:C,17303:VC,4962:U,4953:U,4956:R,1443:R,16924:VR		
D	Sozu_Terberry	159	1			
D	Temple_Opo-opo	159	0	4468:U		
D	Tonberry_Kinq	159	1	1119:VC,1162:C,4901:R,1443:R,4902:R		
D	Tonberry_Pursuer	159	0	2387:VR		
D	Trompe_LOeil	159	1			
D	Wespe_TU	159	0	1267:VR		
D	Azrael	160	1			
D	Bistre-hearted_Malberry	160	1	1119:A,1162:C,17455:U,4809:U,4780:R,4808:U,4779:R,4822:R		
D	Bullbeggar	160	0	4468:U,4596:VR		
D	Carmine-tailed_Janberry	160	1	17454:A,1119:A,4901:U,1162:VC,1443:R		
D	Cave_Worm_DoR	160	0	643:VR		
D	Celeste-eyed_Tozberry	160	1	16912:U,1119:A,1162:VC,1443:R		
D	Friar_Rush	160	1	18139:A,928:VC,17316:U		
D	Hakutaku	160	1	13915:A,4174:VR,4175:VC,4173:VC,4754:U,4784:U,4755:R,4812:VR		
D	Mimic	160	1	1050:A		
D	Mokumokuren	160	1			
D	Ogama	160	1	16911:A,849:VC,940:C		
D	Rancor_Torch	160	1			
D	Sozu_Bliberry	160	1	1119:A,1162:C,4809:U,4780:C,1443:R		
D	Tawny-fingered_Mugberry	160	1	1119:A,1162:VC,13147:A,1443:R		
D	Tonberry_Decapitator	160	1	1438:VC,1119:A,1162:VC,17303:VC,16904:R,4962:R,4956:R,4953:VR,1443:R		
D	Tonberry_Pontifex	160	1	1429:VC,1119:A,1162:C,4809:U,4780:R,4808:U,4779:C,4822:R,751:VC,1443:R		
D	Tonberry_Tracker	160	1	1431:U,1119:C,1162:U,12748:R,1443:R		
D	Tonberry_Trailer	160	0	2387:VR		
D	Dark_Spark	161	1			
D	Duke_Haborym	161	1	902:VC,16786:VC,4875:VC,886:C		
D	Grand_Duke_Batym	161	1	902:VC,16787:C,886:C		
D	Likho	161	1	2849:C		
D	Marquis_Allocen	161	1	902:VC,16757:VC,886:C		
D	Marquis_Amon	161	1	902:VC,17232:VC,4754:U,886:C,4784:R,4755:R,4812:VR		
D	Marquis_Andrealphus	161	1			
D	Marquis_Naberius	161	1	2831:C		
D	Marquis_Sabnock	161	1	19239:C		
D	Mimic	161	1	1048:A		
D	Baron_Vapula	162	1	902:C,4803:C,886:C,4794:C		
D	Baronet_Romwe	162	1	902:C,16711:U,886:C		
D	Count_Bifrons	162	1	902:VC,16792:U,886:C,4875:C		
D	Viscount_Morax	162	1	886:C,902:C,4903:U		
D	Cyaneous-toed_Yallberry	163	1			
D	Cyaneous-toed_Yallberry_2	163	1			
D	D_Shantotto	163	1			
D	Graviton	163	1			
D	Hyohh_the_Conchblower	163	1			
D	Hyohh_the_Conchblower_2	163	1			
D	Molybiton	163	1			
D	Pevv_the_Riverleaper	163	1			
D	Pevv_the_Riverleaper_2	163	1			
D	Qull_the_Fallstopper	163	1			
D	Qull_the_Fallstopper_2	163	1			
D	Rauu_the_Whaleswooner	163	1			
D	Rauu_the_Whaleswooner_2	163	1			
D	Sable-tongued_Gonberry	163	1			
D	Sable-tongued_Gonberry_2	163	1			
D	Shantotto	163	1			
D	Tungsiton	163	1			
D	Vermilion-eared_Noberry	163	1			
D	Vermilion-eared_Noberry_2	163	1			
D	Virid-faced_Shanberry	163	1			
D	Virid-faced_Shanberry_2	163	1			
D	Allied_Armored_Belfry	164	1			
D	Buarainech	164	1	2858:A,2858:C,2275:C,747:R,2858:C,2859:VC,19307:C,11411:U		
D	Citadel_Pipistrelles	164	1	2818:U,2814:U		
D	Elatha	164	1	2858:A,2858:C,2275:C,747:R,2858:C,2859:VC,19162:C,15057:U		
D	Eurytos	164	1			
D	Kaiser_Behemoth_S	164	1			
D	Laidly_Laurence	164	1			
D	Maat_campaign	164	1			
D	Moo_Ouzi_the_SwiftbladeS	164	1			
D	Wildfire	164	1			
D	Crimson_Grimoire	165	1			
D	Shadow_Lord_1	165	1			
D	Shadow_Lord_1_2	165	1			
D	Shadow_Lord_2	165	1			
D	Shadow_Lord_2_2	165	1			
D	Shadow_of_Rage	165	1			
D	Zeid	165	1			
D	Gloom_Eye	166	1	16300:C		
D	Harnessed_Smilodon_Ranguemont	166	1			
D	Hyakume	166	1			
D	Mucoid_Mass	166	1	16186:C		
D	Taisaijin	166	1	914:C,939:C,15222:R		
D	Tros	166	1			
D	Arioch	167	1	1272:A,922:VC,930:C		
D	Bloodsucker_NM	167	1	1271:A,930:C,13302:C		
D	Bodach	167	1			
D	Drexerion_the_Condemned	167	1	13912:C,17234:U		
D	Manes	167	1	1279:A,1279:VC,1279:C,1279:C		
D	Phanduron_the_Condemned	167	1	13912:C,16943:R		
D	Sewer_Syrup	167	1	637:VC,637:VC,637:VC		
D	Shii	167	1	16980:A,858:VC,940:VC		
D	Trion_Bostaunieux	167	1			
D	Centurio_V-III	168	1			
D	Centurio_XI-I	168	1			
D	Centurio_XI-I_2	168	1			
D	Goblin_Enforcer	168	1			
D	Goblin_Intimidator	168	1			
D	Goblin_Repossessor	168	1			
D	Hoplomachus_XI-XXVI	168	1			
D	Hoplomachus_XI-XXVI_2	168	1			
D	Maat_drg	168	1			
D	Maat_nin	168	1			
D	Maat_sam	168	1			
D	Maats_Wyvern	168	1			
D	Princeps_V-XI	168	1			
D	Retiarius_XI-XIX	168	1			
D	Retiarius_XI-XIX_2	168	1			
D	Secutor_XI-XXXII	168	1			
D	Secutor_XI-XXXII_2	168	1			
D	Triarius_V-VIII	168	1			
D	Brazen_Bones	169	1	16303:C		
D	Canal_Moocher	169	1	2817:U,2820:U		
D	Konjac	169	1	2812:C,2813:C		
D	Magic_Sludge	169	1			
D	Mimic	169	1	1057:A		
D	Oni_Carcass	169	1	849:A,849:VC,849:VC,16969:C,940:VR		
D	Ace_of_Batons	170	1	973:VR		
D	Ace_of_Batons_Large	170	1	973:VR		
D	Ace_of_Coins	170	1	999:VR		
D	Ace_of_Coins_Large	170	1	999:VR		
D	Ace_of_Cups	170	1	960:VR		
D	Ace_of_Cups_Large	170	1	960:VR		
D	Ace_of_Swords	170	1	986:VR		
D	Ace_of_Swords_Large	170	1	986:VR		
D	Carbuncle_Prime	170	1			
D	Clone_of_Boulders	170	1			
D	Clone_of_Flames	170	1			
D	Clone_of_Glaciers	170	1			
D	Clone_of_Gusts	170	1			
D	Clone_of_Lights	170	1			
D	Clone_of_Shadows	170	1			
D	Clone_of_Sparks	170	1			
D	Clone_of_Torrents	170	1			
D	Fenrir_Prime	170	1			
D	Garuda_Prime_WTB	170	1			
D	Ifrit_Prime_WTB	170	1			
D	Leviathan_Prime_WTB	170	1			
D	Ramuh_Prime_WTB	170	1			
D	Shiva_Prime_WTB	170	1			
D	Titan_Prime_WTB	170	1			
D	Abatwa	171	1	2818:U,2822:U		
D	Allied_Armored_Belfry	171	1			
D	Apex_Blazer_Elytra	171	1			
D	Apex_Helm_Elytra	171	1			
D	Apex_Mycelar	171	1			
D	Apex_Nest_Elytra	171	1			
D	BiGho_Headtaker_past	171	1			
D	BoDho_Hundredfist	171	1			
D	DeVyu_Headhunter_past	171	1			
D	DiDha_Adamantfist	171	1			
D	Eurytos	171	1			
D	GoBhu_Herohunter	171	1			
D	Goldcap	171	1			
D	Kaiser_Behemoth_S	171	1			
D	Kalos_Eunomia	171	1			
D	Locus_Blazer_Elytra	171	1			
D	Locus_Nest_Elytra	171	1			
D	Lugh	171	1	2858:A,2858:C,2275:C,747:R,2858:C,2859:VC,17767:C,11410:U		
D	Maat_campaign	171	1			
D	Morille_Mortelle	171	1	11497:C		
D	Nympha_Eunomia	171	1			
D	Brass_Quadav_TVR	172	1			
D	Copper_Quadav_TVR	172	1			
D	DoBho_Venomtail	172	1			
D	Gloom_Phantom_Zeruhn	172	1			
D	Old_Quadav_TVR	172	1			
D	Cargo_Crab_Colin	173	1	4400:A,4400:A,881:VC,881:VC,17650:U		
D	Dame_Blanche	173	1	1280:A,1280:VC,1280:C,1280:C		
D	Dazbog_Korroloka	173	1			
D	Falcatus_Aranei	173	1	838:VC,838:VC,838:VC,18040:C		
D	Gloom_Phantom_Korroloka	173	1			
D	Jammer_Leech	173	1			
D	Korroloka_Leech	173	1			
D	Land_Worm_Korroloka	173	0	643:VR		
D	Magh_Bihu_Korroloka	173	1			
D	Morion_Worm	173	1	18136:U		
D	Thoon	173	1	16024:U		
D	Amemet	174	1	1275:A,1275:VC,1275:C,1275:C		
D	Arachne	174	1	1270:A,1270:VC,1270:C,1270:C		
D	Bloodthirster_Madkix	174	1	507:A,508:A,748:A,17926:C		
D	Cancer	174	1	4400:A,4400:VC,936:U,16945:R,881:A		
D	Dervos_Ghost	174	1			
D	Gizerls_Ghost	174	1			
D	Gordovs_Ghost	174	1			
D	Guivre	174	1	1124:C,1122:C,909:VC		
D	Kettenkaefer	174	1			
D	Koura	174	1			
D	Mimic	174	1	1051:A		
D	Moki	174	1			
D	Pekapeka	174	1			
D	Pelican	174	1	12382:A,4435:C,854:C,4435:C,854:C,4435:C,854:C,4435:C,854:C		
D	Phantom_Worm	174	1	18140:U		
D	Sabotender_Mariachi	174	1	916:A,17981:U,1236:U,1592:U		
D	Sabotender_Sediendo	174	0	4509:U		
D	Specter_Worm	174	1			
D	Tangaroa	174	1			
D	Yowie	174	1	1296:A,1296:U,1296:R,853:C		
D	Allied_Armored_Belfry	175	1			
D	Dhoul	175	1			
D	Ellylldan	175	1			
D	Enkelados_Eldieme	175	1			
D	Ethniu	175	1	2858:A,2858:C,2275:C,747:R,2858:C,2859:VC,19128:C,16376:U		
D	Eurytos	175	1			
D	Giltine	175	1			
D	Jagidbod_of_Clan_Reaper	175	1			
D	Kaiser_Behemoth_S	175	1			
D	Laelaps	175	1	2813:U,2821:U		
D	Maat_campaign	175	1			
D	One-eyed_Gwajboj_S	175	1			
D	SaJho_Shieldbreaker	175	1			
D	Sharpshot_Luttdrutt	175	1			
D	Tethra	175	1	2858:A,2858:C,2275:C,747:R,2858:C,2859:VC,18617:C,16302:U		
D	Abyss_Sahagin	176	1	1435:VC,4981:C,5074:R,5073:SR		
D	Bakunawa	176	1			
D	Bog_Sahagin	176	0	4514:VR		
D	Charybdis	176	1	17652:A,4484:C,792:U,1311:VR		
D	Coral_Sahagin	176	1	1428:VC,4750:C,4621:R,4638:R		
D	Delta_Sahagin	176	0	4514:SR		
D	Denn_the_Orcavoiced	176	1	4484:C,624:C,4360:R,4443:U,4514:VR,4981:R,5073:VR,5005:VR,5000:VR		
D	Fyuu_the_Seabellow	176	1	14286:C,624:C,4360:U,4443:U,4514:R		
D	Glyryvilu	176	1			
D	Kanavid	176	1			
D	Marsh_Sahagin	176	0	4514:VR		
D	Masan	176	1	1271:A,924:VC,924:VC,930:C		
D	Mimic	176	1	1059:A		
D	Mouu_the_Waverider	176	1	16883:U,624:C,4360:R,4443:R,4484:VC,4514:R		
D	Namtar	176	1	880:A,1273:A,880:A,940:U		
D	Novv_the_Whitehearted	176	1	624:C,4360:U,4443:U,4741:U,4719:U,4613:R,4618:R,13804:C		
D	Ocean_Sahagin	176	1	1439:VC,4484:C,16855:R		
D	Pahh_the_Gullcaller	176	1	16882:VC,624:C,4360:R,4443:R,4514:R		
D	Qull_the_Shellbuster	176	1	17503:C,624:C,4360:C,4443:U,4514:R		
D	Sea_Hog	176	1	1274:A,4484:A,4484:A,4484:A		
D	Seww_the_Squidlimbed	176	1	1483:A		
D	Swamp_Sahagin	176	0	4514:SR		
D	Voll_the_Sharkfinned	176	1	13875:U,624:C,4360:U,4443:VR,4484:U		
D	Worr_the_Clawfisted	176	1	17504:C,624:C,4360:U,4443:U,4514:R		
D	Wuur_the_Sandcomber	176	1	18137:U,624:C,4360:U,4443:U,4514:R		
D	Yarr_the_Pearleyed	176	1	624:C,4443:U,4360:U,4484:C,4514:R,4613:VR,4750:R,4719:VR,4741:VR,4618:VR		
D	Zuug_the_Shoreleaper	176	1	16884:C,624:C,4360:U,4443:R,4514:R		
D	Bisa	177	1			
D	Brigandish_Blade	177	1	1420:A,1420:C,1441:VC		
D	Mimic	177	1	1060:A		
D	Steam_Cleaner	177	1	1418:A,1418:C,1441:C,17511:U,1445:R		
D	Trna	177	1			
D	Uptala	177	1			
D	Zipacna	177	1	1424:A,1424:C,1442:C,17804:U		
D	Aura_Statue	178	0	2388:VR		
D	Bai_Hu	178	1			
D	Byakko_pet	178	1			
D	Faust	178	1	1421:A,1421:C,1442:C,16838:U		
D	Genbu_pet	178	1			
D	Kirin	178	1	17567:C,12562:C,4748:U,4818:U		
D	Mother_Globe	178	1	1419:A,1419:C,1441:C,17774:U		
D	Olla_Grande	178	1	1425:A,1425:C,1441:C,16956:U,1445:R		
D	Olla_Media	178	1			
D	Olla_Pequena	178	1			
D	Qilin	178	1			
D	Qing_Long	178	1			
D	Seiryu_pet	178	1			
D	Slave_Globe	178	1			
D	Suzaku_pet	178	1			
D	Ullikummi	178	1	1423:A,1423:C,1442:C,18199:U		
D	Xuan_Wu	178	1			
D	Zhu_Que	178	1			
D	Counselor_Gadalar	179	1			
D	Counselor_Najelith	179	1			
D	Counselor_Rughadjeen	179	1			
D	Counselor_Zazarg	179	1			
D	Esoteric_Scrivening	179	1			
D	Kamlanaut	179	1			
D	Kamlanaut_2	179	1			
D	Ark_Angel_EV	180	1			
D	Ark_Angel_EV_2	180	1			
D	Ark_Angel_GK	180	1			
D	Ark_Angel_GK_2	180	1			
D	Ark_Angel_HM	180	1			
D	Ark_Angel_HM_2	180	1			
D	Ark_Angel_MR	180	1			
D	Ark_Angel_MR_2	180	1			
D	Ark_Angel_TT	180	1			
D	Ark_Angel_TT_2	180	1			
D	Ark_Angels_Mandragora	180	1			
D	Ark_Angels_Mandragora_2	180	1			
D	Ark_Angels_Tiger	180	1			
D	Ark_Angels_Tiger_2	180	1			
D	Ark_Angels_Wyvern	180	1			
D	Ark_Angels_Wyvern_2	180	1			
D	Exoplates	181	1			
D	Exoplates_2	181	1			
D	Orbital	181	1			
D	Orbital_2	181	1			
D	Albino_Antlion	182	1			
D	Anguis	182	1			
D	Anhanguera	182	1			
D	Annihilative_Adenium	182	1			
D	Anthracite_Antlion	182	1			
D	Barra_Edinazu	182	1			
D	Bedraggled_Bale	182	1			
D	Begrimed_Bale	182	1			
D	Berry_Syrup	182	1			
D	Cait_Sith_Ceithir	182	1			
D	Caldera_Crab	182	1			
D	Canis_Dirus	182	1			
D	Coeurl_Mystic	182	1			
D	Coeurl_Prentice	182	1			
D	Coeurl_Tiro	182	1			
D	Cyanic_Crab	182	1			
D	Damask_Crab	182	1			
D	Electrified_Yanthu	182	1			
D	Elemental_Gyves	182	1			
D	GloomScale	182	1			
D	Gloomtalon	182	1			
D	Grenade_Syrup	182	1			
D	Harpimaira	182	1			
D	Iron_CraniumV1	182	1			
D	Iron_CraniumV2	182	1			
D	Ironclad_Harbinger	182	1			
D	Ironclad_Vaporizer	182	1			
D	Jebutoise	182	1			
D	Killer_Korrigan	182	1			
D	Lady_Lilith	182	1			
D	Larzos	182	1			
D	Leucosia	182	1			
D	Ligeia	182	1			
D	Lilith_Ascendant	182	1			
D	Lunatic_Lycopodium	182	1			
D	Malicious_Magpie	182	1			
D	Mingyi	182	1			
D	Morbid_Molasses	182	1			
D	Murderous_Mandragora	182	1			
D	Myin	182	1			
D	Myrmeleontide	182	1			
D	Natrix	182	1			
D	Ne	182	1			
D	Pardus	182	1			
D	Pernicious_Pachypodium	182	1			
D	Portia	182	1			
D	Pteranodon	182	1			
D	Ragelise	182	1			
D	Raidne	182	1			
D	Saltopus	182	1			
D	Sanguine_Sapsucker	182	1			
D	Scorched_Yanthu	182	1			
D	Sin	182	1			
D	Sitke	182	1			
D	Tapana	182	1			
D	Tapanas_Minion	182	1			
D	Varanus	182	1			
D	Yahhta	182	1			
D	Auspicious_Entity_Dark	183	1			
D	Auspicious_Entity_Earth	183	1			
D	Auspicious_Entity_Ice	183	1			
D	Auspicious_Entity_Wind	183	1			
D	Lofty_Adamantoise	183	1			
D	Lofty_Behemoth	183	1			
D	Lofty_Elasmoth	183	1			
D	Lofty_Ferromantoise	183	1			
D	Lofty_Harpeia	183	1			
D	Lofty_Wyrm	183	1			
D	Lofty_Zilant	183	1			
D	Mired_Alfard	183	1			
D	Mired_Cerberus	183	1			
D	Mired_Hydra	183	1			
D	Mired_Khimaira	183	1			
D	Mired_Khrysokhimaira	183	1			
D	Mired_Mantis	183	1			
D	Mired_Orthrus	183	1			
D	Paramount_Botulus	183	1			
D	Paramount_Gallu	183	1			
D	Paramount_Harpeia	183	1			
D	Paramount_Ironclad	183	1			
D	Paramount_Mantis	183	1			
D	Paramount_Naraka	183	1			
D	Soaring_Dvergr	183	1			
D	Soaring_Dweorg	183	1			
D	Soaring_Kumakatok	183	1			
D	Soaring_Naraka	183	1			
D	Soaring_Strigoi	183	1			
D	Veiled_Amphiptere	183	1			
D	Veiled_Gigaworm	183	1			
D	Veiled_Ironclad	183	1			
D	Veiled_Ixion	183	1			
D	Veiled_Sanguiptere	183	1			
D	Akvan	184	1			
D	Disaster_Idol	184	1			
D	Epialtes	184	1	497:A,499:C,14018:U,12290:VC		
D	Eurymedon	184	1	497:A,499:C,14018:U,12290:VC		
D	Fomorian_Spear	184	1			
D	Hippolytos	184	1	497:A,499:C,14018:U,12290:VC		
D	Orna	184	1			
D	Tyrant	184	1	2845:U		
D	Arch_Overlord_Tombstone	185	1	11774:U,19790:U,11816:U,3495:C,1474:U,1470:R,749:R,748:R,1453:VR,1452:VR		
D	Battlechoir_Gitchfotch	185	1			
D	Bladeburner_Rokgevok	185	1	3405:A,11772:C,1453:VR,3495:C,1516:VR,1517:VR,1519:VR		
D	Bloodfist_Voshgrosh	185	1	3407:A,11773:C,1453:VR,3495:C,1516:VR,1517:VR,1519:VR		
D	Overlords_Tombstone	185	1	3404:A,1474:U,749:R,3495:R,1470:VR,748:VR,1452:VR,1453:VR		
D	Reapertongue_Gadgquok	185	1	3353:VC,1453:VR,3495:R,1516:VR,1517:VR,1519:VR		
D	Soulsender_Fugbrag	185	1			
D	Spellspear_Djokvukk	185	1	3408:A,10973:C,1453:VR,3495:C,1516:VR,1517:VR,1519:VR		
D	Steelshank_Kratzvatz	185	1	3406:A,10972:C,1453:VR,3495:C,1516:VR,1517:VR,1519:VR		
D	Voidstreaker_Butchnotch	185	1	3353:VC,1453:VR,3495:R,1516:VR,1517:VR,1519:VR		
D	Warchief_Tombstone	185	1			
D	Wyrmgnasher_Bjakdek	185	1	3353:VC,1453:VR,3495:R,1516:VR,1517:VR,1519:VR		
D	Adamantking_Image	186	1			
D	Arch_GuDha_Effigy	186	1	11670:U,18519:U,11817:U,1474:U,749:R,3496:U,1470:VR,748:VR,1455:VR,1456:VR		
D	BuBho_Truesteel	186	1	3413:A,19767:C,1469:VR,1470:VR,1521:VR,1456:VR,3496:C		
D	GiPha_Manameister	186	1	3354:VC,1469:VR,1470:VR,1521:VR,3496:R,1456:VR		
D	GuDha_Effigy	186	1	3409:A,1474:U,749:R,3496:R,1470:VR,748:VR,1455:VR,1456:VR		
D	GuNhi_Noondozer	186	1	3354:VC,1469:VR,1470:VR,1521:VR,3496:R,1456:VR		
D	KoDho_Cannonball	186	1	3354:VC,1469:VR,1470:VR,1521:VR,3496:R,1456:VR		
D	RaGho_Darkfount	186	1	3411:A,11776:C,1469:VR,1470:VR,1521:VR,1456:VR,3496:C		
D	Vazhe_Pummelsong	186	1	3412:A,17358:C,1469:VR,1470:VR,1521:VR,1456:VR,3496:C		
D	ZeVho_Fallsplitter	186	1	3354:VC,1469:VR,1470:VR,1521:VR,3496:R,1456:VR		
D	ZoPha_Forgesoul	186	1	3410:A,11775:C,1469:VR,1470:VR,1521:VR,1456:VR,3496:C		
D	Arch_Tzee_Xicu_Idol	187	1	10933:U,19295:U,11818:U,1474:U,748:VR,749:R,1470:VR,3497:U,1450:VR		
D	Avatar_Idol	187	1			
D	Fuu_Tzapo_the_Blessed	187	1	3416:A,11030:C,1466:VR,1464:VR,1518:VR,1450:VR,3497:C		
D	Haa_Pevi_the_Stentorian	187	1	3355:VC,1466:VR,1464:VR,1518:VR,1450:VR,3497:R		
D	Loo_Hepe_the_Eyepiercer	187	1	3355:VC,1466:VR,1464:VR,1518:VR,1450:VR,3497:R		
D	Maa_Febi_the_Steadfast	187	1			
D	Muu_Febi_the_Steadfast	187	1			
D	Naa_Yixo_the_Stillrage	187	1	3417:A,11672:C,1466:VR,1464:VR,1518:VR,1450:VR,3497:C		
D	Tee_Zaksa_the_Ceaseless	187	1	3418:A,10932:C,1466:VR,1464:VR,1518:VR,1450:VR,3497:C		
D	Tzee_Xicu_Idol	187	1	3414:A,1474:U,748:VR,749:R,1470:VR,3497:R,1450:VR		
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
D	Goblin_Statue	188	1			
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
D	Wasabix_Callusdigit	188	1	3356:C,1470:VR,1520:VR		
D	Wilywox_Tenderpalm	188	1	3423:A,11032:C,1470:VR,1520:VR		
D	Wyrmwix_Snakespecs	188	1	3356:C,1470:VR,1520:VR		
D	Airi	190	1			
D	Ankou	190	1	18604:VC		
D	Arcus_Blades	190	1			
D	Barbastelle	190	1	17967:C		
D	Cemetery_Cherry	190	1	17070:R,722:R		
D	Corrupted_Soffeil	190	1			
D	Corrupted_Ulbrig	190	1			
D	Corrupted_Yorgos	190	1			
D	Gwyllgi	190	1	15940:C		
D	Hahava	190	1			
D	Iruci	190	1			
D	Pey	190	1			
D	Vrtra	190	1	1712:A,1712:A,1713:A,1713:A,15175:C		
D	Celaeno	191	1			
D	Chocoboleech	191	1	18412:A		
D	Fire_Elemental_SA	191	1	4104:A,4104:C,4104:C		
D	Geyser_Lizard	191	1	12567:C,852:C,4362:C		
D	Natty_Gibbon	191	0	4468:U		
D	Teporingo	191	1	19045:VC		
D	Maltha	192	1	14464:VC,637:VC		
D	Nocuous_Weapon	192	1	19044:C		
D	Slendlix_Spindlethumb	192	1	11494:U		
D	Agar_Agar	193	1	16030:U		
D	Air_Elemental_SA	193	1	4106:A,4106:C,4106:C,1030:R		
D	Aroma_Leech	193	1			
D	Bombast	193	1	16017:C		
D	Donggu	193	1	16022:C		
D	Gerwitzs_Axe	193	1	16681:A		
D	Gerwitzs_Soul	193	1			
D	Gerwitzs_Sword	193	1	16940:A		
D	Krabimanjaro	193	1			
D	Morbolger	193	1	1013:A,920:VC,920:VC,920:VC		
D	Necroplasm	193	1			
D	Polevik	193	1			
D	Ah_Puch	194	1	18610:VC		
D	Bomb_King	194	1	928:A,13506:C,17316:VC		
D	Custom_Cardian	194	1			
D	Desmodont	194	1	11531:C		
D	Doppelganger_Dio	194	1	940:A,16773:C		
D	Doppelganger_Gog	194	1	940:A,16863:C		
D	Jack_of_Batons	194	1	983:U		
D	Jack_of_Coins	194	1	1009:U		
D	Jack_of_Cups	194	1	970:U		
D	Jack_of_Swords	194	1	996:U		
D	Legalox_Heftyhind	194	1	2846:C		
D	Queen_of_Coins	194	1	1010:U		
D	Queen_of_Swords	194	1	997:U		
D	Thunder_Elemental_SA	194	1	4108:A,4108:C,4108:C		
D	Voidwrought	194	1			
D	Cwn_Cyrff	195	1	17709:VC		
D	Dark_Stalker_blm	195	0	1098:R		
D	Dark_Stalker_rng	195	0	1098:R		
D	Dark_Stalker_thf	195	0	1098:R		
D	Dark_Stalker_war	195	0	1098:R		
D	Dog_Guardian	195	1			
D	Ice_Elemental_SA	195	1	4105:A,4105:C,4105:C		
D	Mimic	195	1	1046:A		
D	Namorodo	195	1			
D	Owl_Guardian	195	1			
D	Skull_of_Envy	195	1	784:A,16870:U		
D	Skull_of_Gluttony	195	1	801:A,16830:U		
D	Skull_of_Greed	195	1	810:A,16831:U		
D	Skull_of_Lust	195	1	797:A,16765:U		
D	Skull_of_Pride	195	1	791:A,17522:U		
D	Skull_of_Sloth	195	1	805:A,17136:U		
D	Skull_of_Wrath	195	1	803:A,16679:U		
D	Sturm	195	1			
D	Yum_Kimil	195	1			
D	Aroma_Fly	196	1			
D	Asphyxiated_Amsel	196	1	825:A,13512:C,940:U,529:VR		
D	Blind_Moby	196	1	563:A,868:VC		
D	Burned_Bergmann	196	1	825:A,13510:C,940:U,529:VR		
D	Crushed_Krause	196	1	825:A,13508:C,940:U,529:VR		
D	Earth_Elemental_SA	196	1	4107:A,4107:C,4107:C		
D	Juggler_Hecatomb	196	1	16868:VC		
D	Lorbulcrud	196	1			
D	Pudding	196	1			
D	Pulverized_Pfeffer	196	1	825:A,13509:C,940:U,529:VR		
D	Smothered_Schmidt	196	1	825:C,940:R,529:VR		
D	Wandering_Ghost	196	1	13122:A		
D	Wounded_Wurfel	196	1	825:A,13511:C,940:U,529:VR		
D	Aqrabuamelu	197	1	2818:U,2817:U		
D	Awd_Goggie	197	1	6603:A,4508:A,816:VC,4357:U		
D	Demonic_Tiphia	197	1	18254:C,4508:VC,4508:VC,4508:VC		
D	Dreadbug	197	1	17001:A,17001:VC,17001:VC,17001:VC		
D	Drone_Crawler	197	1	4530:A,816:C,4357:U		
D	Dynast_Beetle	197	1	15853:C		
D	Guardian_Crawler	197	1	4529:A,816:C,4357:U		
D	Matron_Crawler	197	1	4531:A,816:C,4357:U		
D	Mellonia	197	1			
D	Mimic	197	1	1045:A		
D	Queen_Crawler	197	1	4531:A,816:C,4357:U		
D	Water_Elemental_SA	197	1	4109:A,4109:C,4109:C		
D	Argus	198	1	914:A,939:VC,939:VC,15515:VC		
D	Aroma_Crawler	198	1			
D	Dark_Elemental_SA	198	1	4111:A,4111:C,4111:C		
D	Gloombound_Lurker	198	1	2844:C		
D	Ichorous_Ire	198	1	16511:A,637:U		
D	Leech_King	198	1	13359:C,924:VC,1125:R		
D	Lesath	198	1	16015:C		
D	Lost_Soul_NM	198	1			
D	Ogbunabali	198	1			
D	Trembler_Tabitha	198	1	2848:C		
D	Wyrmfly	198	1			
D	Chandelier	200	1	1091:A		
D	Frogamander	200	1	15944:C		
D	Guardian_Statue	200	1	1094:A		
D	Hazmat	200	1	11404:C		
D	Hovering_Hotpot	200	1	19121:U		
D	Light_Elemental_SA	200	1	4110:A,4110:C,4110:C		
D	Mephitas	200	1			
D	Mimic	200	1	1047:A		
D	Old_Two-Wings	200	1	924:A,13598:VC		
D	Roly-Poly	200	1			
D	Serket	200	1	4172:A,4173:C,4174:A,4175:C,12348:C,13552:C,901:U,16767:C		
D	Skewer_Sam	200	1	854:A,16857:C,854:VC,854:VC		
D	Garuda_Prime_ASA	201	1			
D	Garuda_Prime_TBW	201	1			
D	Garuda_Prime_TBW_2	201	1			
D	Garuda_Prime_TSTBW	201	1			
D	Garuda_Prime_WTB	201	1			
D	Lightning_Gremlin	202	1			
D	Ramuh_Prime_ASA	202	1			
D	Ramuh_Prime_TBL	202	1			
D	Ramuh_Prime_TBL_2	202	1			
D	Ramuh_Prime_TSTBL	202	1			
D	Ramuh_Prime_WTB	202	1			
D	Thunder_Gremlin	202	1			
D	Shiva_Prime_ASA	203	1			
D	Shiva_Prime_TBI	203	1			
D	Shiva_Prime_TBI_2	203	1			
D	Shiva_Prime_TSTBI	203	1			
D	Shiva_Prime_WTB	203	1			
D	Altedour_I_Tavnazia	204	1	13842:A,940:R		
D	Arcus_Blades	204	1			
D	Australis_Shadow	204	1			
D	Borealis_Shadow	204	1			
D	Capricious_Cassie	204	1	4172:VC,4174:VC,13622:VC,4175:C,13978:C,4173:C,13402:C,837:U		
D	Carousing_Celine	204	1			
D	Dabotzs_Ghost	204	1			
D	Eastern_Shadow	204	1	940:A,18714:U		
D	Goliath	204	1	1465:A,644:C,955:C		
D	Jenglot	204	1	2821:U,2822:U		
D	Mind_Hoarder	204	1	16299:U		
D	Miser_Murphy	204	1	1093:A		
D	Northern_Shadow	204	1	940:A,16723:U		
D	Occidentalis_Shadow	204	1			
D	Orientalis_Shadow	204	1			
D	Sluagh	204	1	2856:C		
D	Southern_Shadow	204	1	940:A,12344:C		
D	Western_Shadow	204	1	940:A,18752:C		
D	Ash_Dragon	205	1	903:A,867:C,1133:R,4486:R,16961:VR		
D	Ash_Lizard	205	0	1189:VR		
D	Bomb_Bastard	205	1			
D	Bomb_Prince	205	1			
D	Bomb_Princess	205	1			
D	Bomb_Queen	205	1	13567:A,928:A,17316:A,16426:U		
D	Coca	205	1			
D	Foreseer_Oramix	205	1	17563:C,511:A,510:A,4719:U,4613:U,4618:R,4741:C		
D	Hraun_Dragon	205	1			
D	Ildebrann	205	1			
D	Lindwurm	205	1	1277:A,1277:U,17983:U,853:U		
D	Magma	205	1	1160:A,1160:A,1160:A,1160:A,1160:A,1160:A		
D	Mimic	205	1	1053:A		
D	Old_Opo-opo	205	0	4468:U		
D	Salamander	205	1			
D	Tarasque	205	1	18042:U,1276:A,1276:C,1276:U		
D	Tyrannic_Tunnok	205	1	17927:A,897:A,896:A,901:VR		
D	Vouivre	205	1	16885:A,1124:A,1124:VC,1122:VC,866:A		
D	Ancient_Sorcerer	206	1			
D	Annihilated_Anthony	206	1			
D	Archlich_Taberquoan	206	1			
D	Atori-Tutori_qm	206	1			
D	Chahnameed	206	1			
D	Chahnameeds_Intestines	206	1			
D	Chahnameeds_Liver	206	1			
D	Chahnameeds_Stomach	206	1			
D	Death_Clan_Destroyer	206	1			
D	Doll_Factory	206	1			
D	Earth_Golem	206	1			
D	Fire_Golem	206	1			
D	Generic_Doll	206	1			
D	Generic_Doll_Small	206	1			
D	Generic_Doll_XLarge	206	1			
D	Hell_Fly	206	1			
D	Maat_brd	206	1			
D	Maat_drk	206	1			
D	Maat_pld	206	1			
D	Mauled_Murdock	206	1			
D	Nephiyl_Keepcollapser	206	1			
D	Nephiyl_Keepcollapser_2	206	1			
D	Nephiyl_Moatfiller	206	1			
D	Nephiyl_Moatfiller_2	206	1			
D	Nephiyl_Pinnacletosser	206	1			
D	Nephiyl_Pinnacletosser_2	206	1			
D	Nephiyl_Rampartbreacher	206	1			
D	Nephiyl_Rampartbreacher_2	206	1			
D	Punctured_Percy	206	1			
D	Rallbrog_of_Clan_Death	206	1			
D	Rojgnojs_Left_Hand	206	1			
D	Rojgnojs_Right_Hand	206	1			
D	Shredded_Samson	206	1			
D	Vangknok_of_Clan_Death	206	1			
D	Warlord_Rojgnoj	206	1			
D	Water_Golem	206	1			
D	Wind_Golem	206	1			
D	Worgbut_of_Clan_Death	206	1			
D	Yukvok_of_Clan_Death	206	1			
D	Ifrit_Prime_ASA	207	1			
D	Ifrit_Prime_TBF	207	1			
D	Ifrit_Prime_TBF_2	207	1			
D	Ifrit_Prime_TSTBF	207	1			
D	Ifrit_Prime_WTB	207	1			
D	Ancient_Vessel	208	1			
D	Antican_Consul	208	1	16729:R,1118:A,645:A,1426:VC,1118:VR		
D	Antican_Legatus	208	1	17662:R,1432:U,645:A,1118:C		
D	Antican_Magister	208	1	16686:U,644:A,1118:A		
D	Antican_Praefectus	208	1	16604:U,644:A,1118:A		
D	Antican_Praetor	208	1	645:VC,1429:VC,4770:U,4799:U		
D	Antican_Proconsul	208	1	644:VC,4770:U,4799:U		
D	Antican_Tribunus	208	1	644:A,1121:A,17191:U		
D	Centurio_IV-VII	208	1			
D	Centurio_X-I	208	1	1121:A,643:A,13803:C,4769:C,644:VC,4798:C,4799:U,645:U,4770:U,4818:R,646:R		
D	Centurio_XX-I	208	1			
D	Diamond_Daig	208	1	14063:A,889:C,894:C,846:C		
D	Girtablulu	208	1			
D	Hastatus_XI-XII	208	1	1479:A		
D	Honor	208	1			
D	Malleator_Maurok	208	1			
D	Mimic	208	1	1054:A		
D	Nussknacker	208	1	926:VC,14064:U,852:R,4362:U		
D	Peon_Pounder	208	1			
D	Princeps_IV-XLV	208	1			
D	Proconsul_XII	208	1	1118:A,643:A,643:A,644:VC,644:C,645:C,646:R,646:R,17651:C		
D	Sabotender_Bailaor	208	0	4509:U		
D	Sabotender_Bailarin	208	1	18138:VC,1592:C,18138:VC,18138:C		
D	Sabotender_Bailarina	208	1	14168:A,1592:VC,1236:C,916:C		
D	Sagittarius_X-XIII	208	1	1121:A,17199:VC,643:A,643:A,644:VC,644:C,645:U,645:U,646:R,646:R		
D	Sand_Eater	208	0	643:VR		
D	Sand_Lizard_TVR	208	1			
D	Sand_Tarantula_TVR	208	1			
D	Spelunking_Sabotender_TVR	208	1			
D	Triarius_IV-XIV	208	1			
D	Triarius_X-XV	208	1	1118:A,16734:C,643:A,643:A,644:VC,644:C,645:U,645:U,646:R,646:R		
D	Tribunus_VII-I	208	1	1118:A,17924:C,643:A,643:A,644:VC,644:C,645:U,645:U,646:R,646:R		
D	Uran-Mafran_Quicksand	208	1			
D	Valor	208	1			
D	Titan_Prime_ASA	209	1			
D	Titan_Prime_HTBF	209	1			
D	Titan_Prime_TBE	209	1			
D	Titan_Prime_TSTBE	209	1			
D	Titan_Prime_WTB	209	1			
D	Leviathan_Prime_ASA	211	1			
D	Leviathan_Prime_TBL	211	1			
D	Leviathan_Prime_TBL_2	211	1			
D	Leviathan_Prime_TSTBW	211	1			
D	Leviathan_Prime_WTB	211	1			
D	Amikiri	212	1	897:A,896:A,16968:A,901:VR		
D	Baobhan_Sith	212	1	1281:A,1281:VC,1281:C,1281:C		
D	Baronial_Bat	212	1			
D	Bompupu	212	1			
D	Bune	212	1	866:R,1122:VC,1122:VC,1122:VC,1122:VC,1124:C,1124:C,1124:C,16605:R		
D	Gigaplasm	212	1			
D	Goblinsavior_Heronox	212	1	507:A,508:A,748:A,16727:C		
D	Gorattz	212	1			
D	Macroplasm	212	1			
D	Microplasm	212	1			
D	Nanoplasm	212	1			
D	Renfred	212	1			
D	Taxim	212	1	880:A,880:A,17564:C		
D	Ungur	212	1	18141:A,1124:VC,1124:C,1122:VC,1122:C,1122:U,1122:R,866:A		
D	Wyvernhunter_Bambrox	212	1			
D	Wyvernpoacher_Drachlox	212	1	510:A,511:A,748:A,17244:C		
D	Hellion	213	1	18041:A,849:VC,940:C		
D	Lord_of_Onzozo	213	1	4484:A,4484:C,4484:C,18852:R		
D	Megapod_Megalops	213	1			
D	Mysticmaker_Profblix	213	1	510:A,511:A,14724:C		
D	Narasimha	213	1	1163:VC,1293:A,1293:C,1123:VC,1163:C,1163:C,1163:C,1123:C,1163:U,1163:U		
D	Ose	213	1	1283:A,1591:VC,4377:VC,13805:C		
D	Peg_Powler	213	1	16728:A,4484:C,4484:C,792:C		
D	Soulstealer_Skullnix	213	1	510:A,511:A,748:A,17982:C		
D	Ubume	213	1			
D	Voso	213	1			
D	Aggressor_Antlion	215	1	18620:VC		
D	Amuckatrice	215	0	3083:U		
D	Amun	215	1	18833:R	1492	
D	Ateuvhi	215	1			
D	Berstuk	215	1	11937:U		1316
D	Blazing_Eruca	215	1	18834:U	1489	
D	Chasm_Coeurl	215	0	3081:U		
D	Decayed_Flesh	215	0	3075:U		
D	Defile_Scorpion	215	0	3079:U		
D	Drekavac	215	1	17855:C	1495	
D	Edifier	215	1			
D	Eseuvhi	215	1			
D	Gaizkin	215	1	19261:U	1493	
D	Gieremund	215	1	18456:C	1496	
D	Granite_Borer	215	1	11695:U	1488	
D	Gullycampa	215	0	3072:U		
D	Hannequet	215	0	3082:U		
D	Ignis_Eruca	215	0	3073:U		
D	Ironclad_Cleaver	215	1	19254:A,16208:A,11430:VC,11359:R,3220:VC,3221:VC		
D	Itzpapalotl	215	1	2962:A,2962:VC,11432:A,18776:R,3210:A,3213:VC,3214:VC,3215:U		1309
D	Kampe	215	1	11650:U		1315
D	Kharon	215	1	19056:U	1494	
D	Lusca	215	1	19130:R,19167:R,3213:A,3211:VC,3214:VC,3217:VC		1314
D	Maahes	215	1	18802:C		1317
D	Mielikki	215	1	16190:U	1381	
D	Nightshade	215	1	11647:U		1318
D	Overseer	215	1			
D	Pallid_Percy	215	1	19257:U	1491	
D	Ravager_Chariot	215	1			
D	Rift_Dragon	215	0	3078:U		
D	Rift_Treant	215	0	3084:U		
D	Schnitter	215	0	3076:U		
D	Scrutinizer	215	1			
D	Smok	215	1	11616:A,16205:A,11934:R,3214:VC,3218:VC		1313
D	Spuk	215	0	3077:U		
D	Svarbhanu	215	0		1497	
D	Tejas	215	1			
D	Titlacauan	215	1	18513:R,19189:A,3212:A,3210:VC,3216:VC,3217:VC		1311
D	Treacle_Slug	215	0	3080:U		
D	Tunga	215	1	18533:VC,11787:R,2951:VR	1490	
D	Ulhuadshi	215	1	11884:A,18455:R,2963:A,2963:VC,3211:A,3212:VC,3218:VC,3219:U		1310
D	Vigilant_Gear	215	1			
D	Vigilant_Gears	215	1			
D	Warbler	215	1	19289:C	1435	
D	Wherwetrice	215	1	19052:U	1395	
D	Whiro	215	1	19190:R		
D	Yaanei	215	1	11617:A,16204:A,11784:R		1312
D	Abyssic_Cluster	216	1	11621:C,18778:U	1507	
D	Amhuluk	216	1	19129:A,18532:R,3223:A,3224:C,3215:U,3216:U		1320
D	Asanbosam	216	1	18967:C	1503	
D	Athamas	216	1	11752:R		
D	Avalerion	216	1	11648:U		1326
D	Cep-Kamuy	216	1	11696:U	1504	
D	Cirein-croin	216	1	2965:A,2965:VC,18891:A,3224:A,3222:VC,3221:VC,17066:R,3218:R		1321
D	Edifier	216	1			
D	Flame_Skimmer	216	0		1431	
D	Funereal_Apkallu	216	1	11754:U	1501	
D	Gukumatz	216	1	2961:A,2961:VC,18514:C	1500	
D	Heqet	216	1	19193:R	1505	
D	Ironclad_Observer	216	1	19314:C	1506	
D	Ironclad_Pulverizer	216	1	11620:A,16206:A,11936:R,3215:VC,3219:VC		1323
D	Ironclad_Severer	216	1	11619:A,11751:A,16203:A,11360:R,3216:VC,3220:VC		
D	Jala	216	1			
D	Karkatakam	216	1	16210:C		1327
D	Kutharei	216	1	16209:A,19260:A,11786:R		1322
D	Manohra	216	1	11694:U	1502	
D	Mighrah	216	1			
D	Minax_Bugard	216	1	19315:U,1622:R	1498	
D	Mxghrah	216	1			
D	Nehebkau	216	1	19053:U		1325
D	Nonno	216	1	19055:U		1328
D	Npfundlwa	216	1	19059:U	1398	
D	Overseer	216	1			
D	Ravager_Chariot	216	1			
D	Scrutinizer	216	1			
D	Sirrush	216	1	18801:U	1499	
D	Sobek	216	1	19287:VC,19312:R,2964:A,2964:C,3222:A,3225:VC,3214:VC,3217:R		1319
D	Tristitia	216	1	18892:R,19187:R,3225:A,3223:VC,3219:VC,3220:VC		1324
D	Tuskertrap	216	1	11623:U	1416	
D	Vigilant_Gear	216	1			
D	Vigilant_Gears	216	1			
D	Armillaria	217	1	18803:U	1410	
D	Ayravata	217	1	18894:C,19194:R	1517	
D	Bukhis	217	1	18454:A,18619:R,2966:A,2966:VC,3226:A,3229:U,3214:U,3216:U		1329
D	Chhir_Batti	217	1	19054:U		1337
D	Div-e_Sepid	217	1	11434:R	1515	
D	Durinn	217	1	11431:A,18966:R,3228:A,3226:VC,3220:VC,3221:U		1331
D	Dvalinn	217	1	11649:U	1513	
D	Edifier	217	1			
D	Fulmotondro	217	1			
D	Gnawtooth_Gary	217	1	19259:U		
D	Hanuman	217	1	17047:C		1338
D	Hrosshvalur	217	1	19131:C	1512	
D	Iktomi	217	1	11886:R	1407	
D	Iku-Turso	217	1	19057:U	1511	
D	Ironclad_Executioner	217	1	11750:A,19255:A,19256:A,11361:R,3218:C,3219:C		
D	Kadraeth_the_Hatespawn	217	1	19258:U	1514	
D	Karkadann	217	1	11615:A,16207:A,3217:VC,3221:VC,11935:R		1333
D	Ketea	217	1	11885:A,19191:R,3229:A,3227:VC,3215:VC,3216:VC		1334
D	Khalkotaur	217	1	19058:U	1508	
D	Lord_Varney	217	1	18893:C	1510	
D	Overseer	217	1			
D	Pascerpot	217	1		1392	
D	Quasimodo	217	1	18968:U	1509	
D	Rakshas	217	1	19316:C	1516	
D	Ravager_Chariot	217	1			
D	Scrutinizer	217	1			
D	Sedna	217	1	2967:A,2967:VC,19288:R,11433:A,3227:A,3228:VC,3215:VC,3217:U		1330
D	Seps	217	1	17856:U		1335
D	Sippoy	217	1	11618:A,19253:A,11785:R		1332
D	Vigilant_Gear	217	1			
D	Vigilant_Gears	217	1			
D	Wily_Opo-opo	217	0	4468:U		
D	Xan	217	1	11753:C		1336
D	Akrab	218	0	3242:U		
D	Amarok	218	1	11898:U	1520	1347
D	Ansherekh	218	1	18781:C,11719:U,3232:VC,2518:C,5668:R		
D	Barrens_Treant	218	0	3244:U		
D	Battlerigged_Chariot	218	1	11801:C,19731:C,11711:R		
D	Bennu	218	1	18474:A,18896:R,3215:A,3217:U		1342
D	Bonfire	218	0	3236:U		
D	Brulo	218	1	3294:A,3294:VC,11699:C,18473:VC,18552:R		1345
D	Bugul_Noz	218	1	3234:C,11445:U		
D	Camelopardalis	218	0	3238:U		
D	Chickcharney	218	1	11701:U		
D	Cuijatender	218	1	11758:A,18477:A,4509:VC,17077:R,916:C,1236:U		1344
D	Desert_Puk	218	0	3239:U		
D	Dragua	218	1	18476:A,18534:R,3288:A,3221:A,3288:VC,3219:U		1341
D	Dune_Cockatrice	218	0	3240:U		
D	Dune_Manticore	218	0	3237:U		
D	Emperador_de_Altepa	218	1	11902:U		1351
D	Fear_Dearg	218	0	3243:U		
D	Hazhdiha	218	1	18554:C,11714:U	1521	1348
D	Hedjedjet	218	1	11759:VC,17105:R,3217:VC,3216:VC		1343
D	Ironclad_Smiter	218	1	3293:A,3293:U,18900:U	1518	1346
D	Koios	218	1	11718:U,11722:U	1411	
D	Long-Barreled_Chariot	218	1	11948:C,11705:U	1519,1399	
D	Nannakola	218	0	3241:U		
D	Orthrus	218	1	3287:A,16260:A,3287:VC,17801:R,3214:A,3216:VC		1340
D	Ouzelum	218	1	19292:C,11706:U,842:U,843:VR	1522	1349
D	Rani	218	1	18804:A,11698:A,11651:R		1339
D	Sand_Sweeper	218	0	3235:U		
D	Sharabha	218	1	11653:U,3231:VC		
D	Shaula	218	1	11906:U		1350
D	Tablilla	218	1	3230:VC,11800:U		
D	Vadleany	218	1	3233:VC,11444:U		
D	Waugyl	218	1	11574:C,18898:C,2148:C,5569:R,2229:VR	1384	
D	Enagakure	220	1			
D	Sea_Horror	220	1	4484:VC,4484:VC,4484:VC,14122:R		
D	Sea_Horror	221	1	4484:VC,4484:VC,4484:VC,14122:R		
D	Asb	222	1			
D	Crystal_Fetter	222	1			
D	Pil_provenance	222	1			
D	Rukh	222	1			
D	Sarbaz	222	1			
D	Shah	222	1			
D	Wazir	222	1			
D	Blackbeard	227	1	880:C,18396:C		
D	Enagakure	227	1			
D	Silverhook	228	1	880:C,18395:C		
D	Oshasha	229	1			
D	Shadow_Lord_TR	229	1			
D	Volker_Throne_V	229	1			
D	Apademak	253	1	3289:A,3289:VC,11627:VC,19136:R,3216:A,3215:U		1353
D	Audumbla	253	1	3249:VC,11652:C		
D	Awahondo	253	1	19137:C,11717:U	1527	1362
D	Blanga	253	1	11903:U		1363
D	Chillwing_Hwitti	253	1	3248:VC,16308:U		
D	Chione	253	1	11709:U,11721:U	1423	
D	Dhorme_Khimaira	253	1	11901:U	1525	1360
D	Empousa	253	1	11757:A,16854:R,3214:VC,3217:VC		1356
D	Frost_Bomb_Mk-II	253	1			
D	Impervious_Chariot	253	1	16843:VC,11712:U	1524,1402	
D	Indrik	253	1	11761:A,18779:R,3214:VC,3215:VC		1357
D	Ironclad_Triturator	253	1	3293:A,3293:U,11905:U	1523	1359
D	Isgebind	253	1	3290:A,3290:VC,11756:A,19133:R,18897:R		1354
D	Koghatu	253	1	3245:VC,11909:U		
D	Kur	253	1	19730:C,11704:U	1526	1361
D	Ogopogo	253	1	3294:A,3294:VC,11760:A,15960:C,18780:R		1358
D	Pantokrator	253	1	18343:A,11626:A,11799:U		1352
D	Refitted_Chariot	253	1	11446:C,18899:C,11715:U		
D	Resheph	253	1	18479:A,18535:R,3218:A,3220:VC		1355
D	Sisyphus	253	1	3247:VC,19169:C,11710:U,644:C,955:R		
D	Upas-Kamuy	253	1	3246:VC,15910:U		
D	Veri_Selen	253	1	11572:U	1429	
D	Yaguarogui	253	1	11899:U		1364
D	Alfard	254	1	3291:A,3291:VC,12345:VC,18515:R,3214:U,3217:A		1366
D	Amphitrite	254	1	18478:A,18895:R,3220:A,3221:U		1368
D	Assailer_Chariot	254	1	11843:C,11720:U	1529,1379	
D	Azdaja	254	1	18480:A,19134:R,3292:A,3292:C,3219:A,3218:U		1367
D	Bomblix_Flamefinger	254	1	11900:U		1377
D	Burstrox_Powderpate	254	1	3264:VC,11908:C,12318:C,511:R,510:VR		
D	Deelgeed	254	1	18516:C,11707:U,1640:C,1622:VR	1531	1374
D	Faunus_Wyvern	254	0	3267:U		
D	Fleshflayer_Killakriq	254	1	11755:A,17078:U,19291:R,1638:U,1631:R		1370
D	Fuath	254	1	18475:A,18553:R,3215:VC,3216:VC		1369
D	Gamayun	254	1	17110:U,11703:U	1426	
D	Glade_Wivre	254	0	3268:U		
D	Goblin_Meatgrinder	254	0	3274:U		
D	Goblin_Plunderer	254	0	3273:U		
D	Ika-Roa	254	1	11947:U		
D	Ironclad_Sunderer	254	1	3293:A,3293:U,19732:U	1528	1372
D	Jaculus	254	1	3262:VC,17806:C,11716:U,3504:U,5569:R		
D	Lorelei	254	1	3263:VC,11702:U		
D	Maere	254	1	3294:A,3294:VC,11762:A,11700:VC,19135:R		1371
D	Melo_Melo	254	1	18536:C,888:C,11708:U,1889:U,1618:R	1532	1375
D	Minaruja	254	1	3261:VC,11573:U		
D	Ningishzida	254	1	11904:U	1530	1373
D	Peak_Pugil	254	0	3270:U		
D	Raja	254	1	11896:A,11897:A,14241:C		1365
D	Rencounter_Chariot	254	1	17079:C,15909:C,11713:U		
D	Seelie	254	0	3271:U		
D	Sensenmann	254	0	3269:U		
D	Sinister_Seidel	254	0	3265:U		
D	Stygian_Djinn	254	0	3266:U		
D	Teekesselchen	254	1	3260:VC,16309:U		
D	Teugghia	254	1	11907:U		1376
D	Unseelie	254	0	3272:U		
D	Xibalba	254	1	3315:VC,11910:U	1438	
D	Shinryu	255	1	15959:R,16259:U,11625:R		
D	Shinryu_Star	255	1	15959:R,16259:U,11625:R		
D	Awoken_Hakenmann	258	1			
D	Balamor	259	1			
D	Balamors_Sycophant	259	1			
D	Colkhab	259	1			
D	Kumhau	259	1			
D	Regicidal_Dullahan	259	1			
D	Zurko-Bazurko	259	1			
D	Bothersome_Chapuli	260	1			
D	Cerise_Wasp	260	1			
D	Numbing_Blossom	260	1			
D	Startled_Uragnite	260	1			
D	Blanched_Mandragora	261	0	6012:R		
D	Careening_Twitherym	261	0	6013:R		
D	Colkhab	261	1			
D	Colossal_Spider	261	0	6014:R		
D	Deathmaw_Orobon	261	0	6012:R		
D	Downy_Emerald	261	0	6014:R		
D	Fernfelling_Chapuli	261	0	6015:R		
D	Frenzied_Mantis	261	0	6015:R		
D	Mastop	261	1			
D	Molted_Mantis	261	1			
D	Numbing_Blossom	261	1			
D	Prosperous_Luckybug	261	1			
D	Supernal_Chapuli	261	1			
D	Taxet	261	1			
D	Transcendent_Scorpion	261	1			
D	Truculent_Mantis	261	1			
D	Cinder_Crab	262	1			
D	Craklaw_FdH	262	1			
D	Cunning_Craklaw	262	1			
D	Divagating_Jagil	262	1			
D	Faded_Craklaw	262	1			
D	Insidio	262	1			
D	Krabakarpo	262	1			
D	Nerrivik	262	1			
D	Numbing_Blossom	262	1			
D	Pungent_Patricia	262	1			
D	Sere_Stump	262	1			
D	Wetlands_Orobon	262	1			
D	Arboreal_Bastion	263	1			
D	Crabapple_Treant	263	1			
D	Fervid_Funguar	263	1			
D	Furfluff_Lapinion	263	1			
D	Furibund_Rafflesia	263	1			
D	Inquisitor_Mortuus	263	1			
D	Jovial_Ahriman	263	1			
D	Larkish_Opo-opo	263	1			
D	Morseiu	263	1			
D	Numbing_Blossom	263	1			
D	Soiled_Funguar	263	1			
D	Tenacious_Panopt	263	1			
D	Underwood_Eruca	263	1			
D	Uprooted_Sapling	263	1			
D	Burgeoning_Flames	265	1			
D	Deranged_Ameretat	265	1			
D	Kurma	265	1			
D	Matamata	265	1			
D	Shimmering_Tarichuk	265	1			
D	Steam_Spout	265	1			
D	Tutewehiwehi	265	1			
D	Wivre_Cragdweller	265	1			
D	Avian_Roost	266	1			
D	Gorge_Vulture	266	1			
D	Gramk-Droog	266	1			
D	Hakawai	266	1			
D	Ironbeak_Inguza	266	1			
D	Mligni-Vorgut	266	1			
D	Podarge	266	1			
D	Precipice_Vulture	266	1			
D	Preening_Tulfaire	266	1			
D	Resilient_Colibri	266	1			
D	Undaunted_Colibri	266	1			
D	Velkk_Defiler_TVR	266	1			
D	Velkk_Inquisitor_TVR	266	1			
D	Velkk_Sentinel	266	1			
D	Alpine_Rabbit	267	1			
D	Awoken_Nihhus	267	1			
D	Calydontis	267	1			
D	Cherti	267	1			
D	Contumacious_Ovim	267	1			
D	Famished_Raaz	267	1			
D	Frostfang_Tiger	267	1			
D	Incensed_Lucerewe	267	1			
D	Kumhau	267	1			
D	Mirka	267	1			
D	Pungent_Ovim	267	1			
D	Raptor_Nightstalker	267	1			
D	Sharptusk_Raaz	267	1			
D	Snowpaw_Rabbit	267	1			
D	Territorial_Lucerewe	267	1			
D	Umberwood_Tiger	267	1			
D	Craklaw_SG	268	1			
D	Fomor_Pioneer	268	1			
D	Furious_Arundmite	268	1			
D	Pungent_Fungus	268	1			
D	Conflagrant_Eruca	269	1			
D	Erupting_Geyser	269	1			
D	Incandescent_Baelfyr	269	1			
D	Liquidbone_Leech	269	1			
D	Murkmoan_Umbril	269	1			
D	Pungent_Fungus	269	1			
D	Staumarth	269	1			
D	Ancestral_Rage	270	1			
D	Banespore	270	1			
D	Bloodmoon_Umbril	270	1			
D	Frightful_Funguar	270	1			
D	Fulvous_Bats	270	1			
D	Livid_Umbril	270	1			
D	Molten_Clot	270	1			
D	Plodding_Funguar	270	1			
D	Pungent_Fungus	270	1			
D	Putrid_Funguar	270	1			
D	Pyre_Bat	270	1			
D	Sordid_Lizard	270	1			
D	Blightdella	272	1			
D	Pungent_Fungus	272	1			
D	Surly_Craklaw	272	1			
D	Cowll_Hippogryph	273	1			
D	Schorl_Umbril	273	1			
D	Amaranth_Barrier	274	1			
D	Dimensional_Tether	274	1			
D	Festering_Umbril	274	1			
D	Procrustean_Draugar_drg	274	1			
D	Procrustean_Draugar_drk	274	1			
D	Suspended_Sculpture	274	1			
D	Vengeful_Shunned_1	274	1			
D	Vengeful_Shunned_2	274	1			
D	Vengeful_Shunned_3	274	1			
D	Vengeful_Shunned_4	274	1			
D	Vengeful_Shunned_5	274	1			
D	Vengeful_Shunned_6	274	1			
D	Vengeful_Shunned_7	274	1			
D	Vengeful_Shunned_8	274	1			
D	Dimensional_Tether	276	1			
D	Distraught_Draugar_4843	276	1			
D	Distraught_Draugar_6577	276	1			
D	Heliotrope_Barrier	276	1			
D	Indomitable_Spurned_1	276	1			
D	Indomitable_Spurned_2	276	1			
D	Indomitable_Spurned_3	276	1			
D	Indomitable_Spurned_4	276	1			
D	Indomitable_Spurned_4840	276	1			
D	Indomitable_Spurned_4841	276	1			
D	Indomitable_Spurned_4842	276	1			
D	Indomitable_Spurned_5	276	1			
D	Ironclad_Animus	276	1			
D	Ironclad_Wrecker	276	1			
D	Suspended_Sculpture	276	1			
D	Dazbog_Gwora_Corridor	278	1			
D	Gloom_Phantom_Gwora_Corridor	278	1			
D	Magh_Bihu_Gwora_Corridor	278	1			
D	Mimic	279	1			
D	Lofty_Adamantoise	287	1			
D	Lofty_Behemoth	287	1			
D	Lofty_Elasmoth	287	1			
D	Lofty_Ferromantoise	287	1			
D	Lofty_Harpeia	287	1			
D	Lofty_Wyrm	287	1			
D	Lofty_Zilant	287	1			
D	Mired_Alfard	287	1			
D	Mired_Cerberus	287	1			
D	Mired_Hydra	287	1			
D	Mired_Khimaira	287	1			
D	Mired_Khrysokhimaira	287	1			
D	Mired_Mantis	287	1			
D	Mired_Orthrus	287	1			
D	Paramount_Botulus	287	1			
D	Paramount_Gallu	287	1			
D	Paramount_Harpeia	287	1			
D	Paramount_Ironclad	287	1			
D	Paramount_Mantis	287	1			
D	Paramount_Naraka	287	1			
D	Soaring_Dvergr	287	1			
D	Soaring_Dweorg	287	1			
D	Soaring_Kumakatok	287	1			
D	Soaring_Naraka	287	1			
D	Soaring_Strigoi	287	1			
D	Varanus	287	1			
D	Veiled_Amphiptere	287	1			
D	Veiled_Gigaworm	287	1			
D	Veiled_Ironclad	287	1			
D	Veiled_Ixion	287	1			
D	Veiled_Sanguiptere	287	1			
D	Abyssdiver	288	1			
D	Alpluachra	288	1			
D	Angrboda	288	1			
D	Azi_Dahaka	288	1			
D	Azi_Dahakas_Dragon	288	1			
D	Beist	288	1			
D	Bucca	288	1			
D	Cunnast	288	1			
D	Gestalt	288	1			
D	Hugemaw_Harold	288	1			
D	Immanibugard	288	1			
D	Ionos	288	1			
D	Jester_Malatrix	288	1			
D	Kamohoalii	288	1			
D	Keeper_of_Heiligtum	288	1			
D	Lustful_Lydia	288	1			
D	Muut	288	1			
D	Muuts_Hound_Warrior	288	1			
D	Muuts_Sacrifice	288	1			
D	Nosoi	288	1			
D	Pazuzu	288	1			
D	Prickly_Pitriv	288	1			
D	Puca	288	1			
D	Revetaur	288	1			
D	Sensual_Sandy	288	1			
D	Serpopard_Ninlil	288	1			
D	Shockmaw	288	1			
D	Tangata_Manu	288	1			
D	Umdhlebi	288	1			
D	Urmahlullu	288	1			
D	Vidala	288	1			
D	Voso	288	1			
D	Vyala	288	1			
D	Wepwawet	288	1			
D	Wrathare	288	1			
D	Amymone	289	1			
D	Amymones_Peapuk	289	1			
D	Ark_Angel_EV	289	1			
D	Ark_Angel_GK	289	1			
D	Ark_Angel_HM	289	1			
D	Ark_Angel_MR	289	1			
D	Ark_Angel_TT	289	1			
D	Ark_Angels_Gnat	289	1			
D	Ark_Angels_Wyvern_ER	289	1			
D	Asida	289	1			
D	Balamor_ER	289	1			
D	Bia	289	1			
D	Byakko_ER	289	1			
D	Duke_Vepar	289	1			
D	Duke_Vepars_Gnat	289	1			
D	Emputa	289	1			
D	Genbu_ER	289	1			
D	Hanbi	289	1			
D	Hanbis_Demon	289	1			
D	Kammavaca	289	1			
D	Kammavacas_Amoeban	289	1			
D	Kammavacas_Clionid	289	1			
D	Kammavacas_Limule	289	1			
D	Kammavacas_Murex	289	1			
D	Khon	289	1			
D	Khun	289	1			
D	Kirin_ER	289	1			
D	Kouryu	289	1			
D	Ma	289	1			
D	Met	289	1			
D	Naga_Raja	289	1			
D	Naphula	289	1			
D	Naphulas_Corpselight	289	1			
D	Pakecet	289	1			
D	Pakecets_Pugil	289	1			
D	Palilas_Vulture	289	1			
D	Peirithoos	289	1			
D	Ruea	289	1			
D	Sava_Savanovic	289	1			
D	Seiryu_ER	289	1			
D	Suzaku_ER	289	1			
D	Tenodera	289	1			
D	Virava	289	1			
D	Viravas_Rafflesia	289	1			
D	Warder_of_Courage	289	1			
D	Warder_of_Dignity	289	1			
D	Warder_of_Faith	289	1			
D	Warder_of_Fortitude	289	1			
D	Warder_of_Hope	289	1			
D	Warder_of_Justice	289	1			
D	Warder_of_Love	289	1			
D	Warder_of_Loyalty	289	1			
D	Warder_of_Mercy	289	1			
D	Warder_of_Prudence	289	1			
D	Warder_of_Temperance	289	1			
D	Warders_Ghrah	289	1			
D	Warders_Phuabo	289	1			
D	Warders_Xzomit_5658	289	1			
D	Warders_Xzomit_5663	289	1			
D	Wasserspeier	289	1			
D	Yilan	289	1			
D	Yilans_Dragon	289	1			
D	Sempurne	290	1			
D	Albumens_Korrigan	291	1			
D	Albumens_Lycopodium	291	1			
D	Albumens_Pachypodium	291	1			
D	Ascended_Beetle	291	1			
D	Ascended_Chapuli	291	1			
D	Ascended_Chigoe	291	1			
D	Ascended_Cyhiraeth	291	1			
D	Ascended_Faaz	291	1			
D	Ascended_Gefyrst	291	1			
D	Ascended_Hippogryph	291	1			
D	Ascended_Lucani	291	1			
D	Ascended_Luckybug	291	1			
D	Ascended_Mantis	291	1			
D	Ascended_Mosquito	291	1			
D	Ascended_Naraka	291	1			
D	Ascended_Panopt	291	1			
D	Ascended_Poroggo	291	1			
D	Ascended_Porxie	291	1			
D	Ascended_Tiger	291	1			
D	Ascended_Ungeweder	291	1			
D	Awoken_Stoorworm	291	1			
D	Bashmu	291	1			
D	Belphegor	291	1			
D	Boobrie	291	1			
D	Crom_Dubh	291	1			
D	Dazzling_Dolores	291	1			
D	Erinys	291	1			
D	Gajasimha	291	1			
D	Golden_Kist	291	1			
D	Heavenly_Veela	291	1			
D	Ironside	291	1			
D	Kabandha	291	1			
D	Maju	291	1			
D	Mauve-Wristed_Gomberry	291	1			
D	Neak	291	1			
D	Old_Shuck	291	1			
D	Onycophoras_Sandworm	291	1			
D	Oryx	291	1			
D	Quetzalcoatl	291	1			
D	Sabotender_Royal	291	1			
D	Sang_Buaya	291	1			
D	Sarsaok	291	1			
D	Schah	291	1			
D	Schahs_Ashva	291	1			
D	Schahs_Bhata	291	1			
D	Schahs_Gaja	291	1			
D	Schahs_Mantri	291	1			
D	Schahs_Ratha	291	1			
D	Selkit	291	1			
D	Strophadia	291	1			
D	Taelmoth_the_Diremaw	291	1			
D	Teles	291	1			
D	Vinipata	291	1			
D	Vinipatas_Naraka_1	291	1			
D	Vinipatas_Naraka_2	291	1			
D	Zduhac	291	1			
D	Zerde	291	1			
D	Zerdes_Drisheen	291	1			
D	Zerdes_Haupia	291	1			
D	Zerdes_Kacamak	291	1			
D	Cloud_of_Darkness	293	1			
D	Darkness	293	1			
D	Alexander_NP	298	1			
D	Mimic	298	1			
D	Odin_Prime	298	1			
D	Chaos_Gwora_Throne	299	1			
D	Dazbog_Gwora_Throne	299	1			
D	Dazbog_Gwora_Throne_2	299	1			
D	Gloom_Phantom_Gwora_Throne	299	1			
D	Gloom_Phantom_Gwora_Throne_2	299	1			
D	Magh_Bihu_Gwora_Throne	299	1			
D	Magh_Bihu_Gwora_Throne_2	299	1			
D	Ragelise	299	1			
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
I	499	gigas_necklace
I	505	sheepskin
I	507	goblin_mail
I	508	goblin_helm
I	510	goblin_armor
I	511	goblin_mask
I	529	luminicloth
I	531	lanolin_cube
I	535	engraved_key
I	549	delkfutt_key
I	550	steam_clock
I	554	gold_orcmask
I	557	ahriman_lens
I	563	chunk_of_glocolite
I	572	bag_of_herb_seeds
I	573	bag_of_vegetable_seeds
I	574	bag_of_fruit_seeds
I	575	bag_of_grain_seeds
I	605	pickaxe
I	613	faded_crystal
I	624	clump_of_pamtam_kelp
I	637	vial_of_slime_oil
I	640	chunk_of_copper_ore
I	643	chunk_of_iron_ore
I	644	chunk_of_mythril_ore
I	645	chunk_of_darksteel_ore
I	646	chunk_of_adaman_ore
I	647	chunk_of_molybdenum_ore
I	655	adaman_ingot
I	658	damascus_ingot
I	688	arrowwood_log
I	690	elm_log
I	703	petrified_log
I	722	divine_log
I	739	chunk_of_orichalcum_ore
I	747	orichalcum_ingot
I	748	gold_beastcoin
I	749	mythril_beastcoin
I	751	platinum_beastcoin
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
I	797	painite
I	801	chrysoberyl
I	803	sunstone
I	805	zircon
I	810	fluorite
I	816	spool_of_silk_thread
I	825	square_of_cotton_cloth
I	831	square_of_shining_cloth
I	833	clump_of_moko_grass
I	834	ball_of_saruta_cotton
I	836	square_of_damascene_cloth
I	837	spool_of_malboro_fiber
I	838	spider_web
I	839	piece_of_crawler_cocoon
I	840	chocobo_feather
I	842	giant_bird_feather
I	843	giant_bird_plume
I	846	insect_wing
I	847	bird_feather
I	849	undead_skin
I	852	lizard_skin
I	853	raptor_skin
I	854	cockatrice_skin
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
I	880	bone_chip
I	881	crab_shell
I	882	sheep_tooth
I	883	behemoth_horn
I	884	black_tiger_fang
I	886	demon_skull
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
I	935	ahriman_wing
I	936	chunk_of_rock_salt
I	938	sprig_of_papaka_grass
I	939	hecteyes_eye
I	940	revival_tree_root
I	942	philosophers_stone
I	943	pinch_of_poison_dust
I	948	carnation
I	953	treant_bulb
I	954	magic_pot_shard
I	955	golem_shard
I	959	dahlia
I	960	ace_of_cups_card
I	970	jack_of_cups_card
I	971	queen_of_cups_card
I	973	ace_of_batons_card
I	983	jack_of_batons_card
I	984	queen_of_batons_card
I	986	ace_of_swords_card
I	996	jack_of_swords_card
I	997	queen_of_swords_card
I	999	ace_of_coins_card
I	1009	jack_of_coins_card
I	1010	queen_of_coins_card
I	1012	nue_fang
I	1013	morbolger_vine
I	1014	dodo_skin
I	1030	ordelle_chest_key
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
I	1057	toraimarai_coffer_key
I	1058	ruaun_coffer_key
I	1059	grotto_coffer_key
I	1060	velugannon_coffer_key
I	1063	newton_coffer_key
I	1091	lump_of_chandelier_coal
I	1093	antique_coin
I	1094	nail_puller
I	1095	well_weight
I	1096	tavnazia_pass
I	1098	tavnazia_bell
I	1100	xalmo_feather
I	1101	mottled_quadav_egg
I	1103	davoi_storage_key
I	1104	glowstone
I	1110	vial_of_black_beetle_blood
I	1116	manticore_hide
I	1118	antican_pauldron
I	1119	tonberry_coat
I	1121	antican_robe
I	1122	wyvern_skin
I	1123	manticore_fang
I	1124	wyvern_wing
I	1125	carbuncles_ruby
I	1133	vial_of_dragon_blood
I	1139	rancor_flame
I	1143	cursed_key
I	1152	lump_of_bomb_steel
I	1160	frag_rock
I	1162	tonberry_lantern
I	1163	lock_of_manticore_hair
I	1165	doll_shard
I	1183	offering_to_uggalepih
I	1184	uggalepih_whistle
I	1189	rattling_egg
I	1190	antican_tag
I	1236	bag_of_cactus_stems
I	1237	bag_of_tree_cuttings
I	1263	leshonki_bulb
I	1264	clump_of_great_boyahda_moss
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
I	1418	gem_of_the_east
I	1419	springstone
I	1420	gem_of_the_south
I	1421	summerstone
I	1422	gem_of_the_west
I	1423	autumnstone
I	1424	gem_of_the_north
I	1425	winterstone
I	1426	warriors_testimony
I	1428	white_mages_testimony
I	1429	black_mages_testimony
I	1430	red_mages_testimony
I	1431	thiefs_testimony
I	1432	paladins_testimony
I	1433	dark_knights_testimony
I	1435	bards_testimony
I	1437	samurais_testimony
I	1438	ninjas_testimony
I	1439	dragoons_testimony
I	1440	summoners_testimony
I	1441	libation_abjuration
I	1442	oblation_abjuration
I	1443	pinch_of_dried_mugwort
I	1445	freyas_tear
I	1446	lacquer_tree_log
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
I	1474	infinity_core
I	1479	xhifhut_head
I	1483	mermaid_tail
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
I	1591	high-quality_coeurl_hide
I	1592	cactuar_root
I	1604	mannequin_legs
I	1605	mannequin_feet
I	1614	corse_bracelet
I	1616	antlion_jaw
I	1617	flytrap_leaf
I	1618	uragnite_shell
I	1622	bugard_tusk
I	1623	eft_skin
I	1624	bugbear_mask
I	1626	bottle_of_avatar_blood
I	1628	buffalo_hide
I	1630	pinch_of_cluster_ash
I	1631	moblin_armor
I	1638	moblin_mask
I	1639	corse_robe
I	1640	bugard_skin
I	1650	chunk_of_kopparnickel_ore
I	1658	sealion_crest_key
I	1667	cluster_core
I	1668	cleanly_snapped_rod
I	1690	hippogryph_tailfeather
I	1691	giant_scale
I	1703	chunk_of_kunwu_ore
I	1712	clump_of_cashmere_wool
I	1713	spool_of_cashmere_thread
I	1718	megalobugard_tusk
I	1719	harajnite_shell
I	1720	teal_memosphere
I	1721	beryl_memosphere
I	1722	indigo_memosphere
I	1723	white_memosphere
I	1726	egret_fishing_rod
I	1756	remnant_of_a_cerebrator
I	1757	remnant_of_a_coveter
I	1758	remnant_of_a_satiator
I	1759	recollection_of_suffering
I	1760	recollection_of_animosity
I	1761	recollection_of_anxiety
I	1781	sylvan_stone
I	1782	florid_stone
I	1783	sample_of_luminian_tissue
I	1788	yovra_organ
I	1816	wyrm_horn
I	1817	cactus_arm
I	1822	supernal_fragment
I	1824	haunted_muleta
I	1827	premium_bag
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
I	1869	lamia_skin
I	1870	deed_of_sensibility
I	1871	high-quality_hpemde_organ
I	1878	air_tank
I	1880	pot_of_clustered_tar
I	1885	chunk_of_zincite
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
I	2015	vial_of_beast_blood
I	2108	monarchs_orb
I	2146	merrow_scale
I	2148	puk_wing
I	2158	hydra_fang
I	2160	troll_pauldron
I	2161	troll_vambrace
I	2162	mamool_ja_helmet
I	2167	lamian_armlet
I	2168	cerberus_claw
I	2169	cerberus_hide
I	2172	hydra_scale
I	2227	mamool_ja_collar
I	2229	vial_of_chimera_blood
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
I	2355	ja_jas_chestplate
I	2356	gurfurlurs_helmet
I	2357	medusas_armlet
I	2361	ameretat_vine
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
I	2512	lynx_hide
I	2513	rafflesia_vine
I	2514	rafflesia_petal
I	2518	smilodon_hide
I	2520	yagudo_kote
I	2521	gnole_claw
I	2522	gnat_wing
I	2523	peiste_skin
I	2524	peiste_stinger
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
I	2750	amphiptere_hide
I	2752	amphiptere_whisker
I	2753	amphiptere_claw
I	2755	ruszor_hide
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
I	2961	sanguine_spike
I	2962	itzpapalotls_scale
I	2963	ulhuadshis_fang
I	2964	sobeks_skin
I	2965	cirein-croins_lantern
I	2966	bukhiss_wing
I	2967	sednas_tusk
I	3072	withered_cocoon
I	3073	eruca_egg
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
I	3493	forgotten_thought
I	3494	forgotten_hope
I	3495	forgotten_touch
I	3496	forgotten_journey
I	3497	forgotten_step
I	3502	vial_of_umbral_marrow
I	3503	chunk_of_mulcibars_scoria
I	3504	peapuk_wing
I	4104	fire_cluster
I	4105	ice_cluster
I	4106	wind_cluster
I	4107	earth_cluster
I	4108	lightning_cluster
I	4109	water_cluster
I	4110	light_cluster
I	4111	dark_cluster
I	4172	reraiser
I	4173	hi-reraiser
I	4174	vile_elixir
I	4175	vile_elixir_+1
I	4196	rotten_quiver
I	4197	rusty_bolt_case
I	4248	copy_of_ginuvas_battle_theory
I	4249	copy_of_schultz_stratagems
I	4272	slice_of_dragon_meat
I	4357	crawler_egg
I	4358	slice_of_hare_meat
I	4359	slice_of_dhalmel_meat
I	4360	bastore_sardine
I	4362	lizard_egg
I	4365	rolanberry
I	4368	two-leaf_mandragora_bud
I	4369	four-leaf_mandragora_bud
I	4370	pot_of_honey
I	4372	slice_of_giant_sheep_meat
I	4374	sleepshroom
I	4377	slice_of_coeurl_meat
I	4378	jug_of_selbina_milk
I	4382	frost_turnip
I	4386	king_truffle
I	4400	slice_of_land_crab_meat
I	4412	thundermelon
I	4432	kazham_pineapple
I	4435	slice_of_cockatrice_meat
I	4443	cobalt_jellyfish
I	4449	reishi_mushroom
I	4468	bunch_of_pamamas
I	4484	shall_shell
I	4486	dragon_heart
I	4495	chunk_of_goblin_chocolate
I	4508	serving_of_royal_jelly
I	4509	flask_of_distilled_water
I	4514	quus
I	4526	silkworm_egg
I	4527	jug_of_marys_milk
I	4529	rolanberry_881_c.e.
I	4530	rolanberry_874_c.e.
I	4531	rolanberry_864_c.e.
I	4541	bottle_of_goblin_drink
I	4562	odontotyrannus
I	4570	bird_egg
I	4596	bunch_of_wild_pamamas
I	4598	wild_pineapple
I	4613	scroll_of_cure_v
I	4618	scroll_of_curaga_iv
I	4621	scroll_of_raise_ii
I	4638	scroll_of_banish_iii
I	4659	scroll_of_shell_iv
I	4719	scroll_of_regen_iii
I	4741	scroll_of_shellra_iv
I	4744	scroll_of_invisible
I	4745	scroll_of_sneak
I	4746	scroll_of_deodorize
I	4748	scroll_of_raise_iii
I	4750	scroll_of_reraise_iii
I	4754	scroll_of_fire_iii
I	4755	scroll_of_fire_iv
I	4769	scroll_of_stone_iii
I	4770	scroll_of_stone_iv
I	4779	scroll_of_water_iii
I	4780	scroll_of_water_iv
I	4784	scroll_of_firaga_iii
I	4794	scroll_of_aeroga_iii
I	4798	scroll_of_stonega_ii
I	4799	scroll_of_stonega_iii
I	4803	scroll_of_thundaga_ii
I	4808	scroll_of_waterga_ii
I	4809	scroll_of_waterga_iii
I	4812	scroll_of_flare
I	4818	scroll_of_quake
I	4822	scroll_of_flood
I	4860	scroll_of_stun
I	4875	scroll_of_absorb-dex
I	4876	scroll_of_absorb-vit
I	4877	scroll_of_absorb-agi
I	4878	scroll_of_absorb-int
I	4898	air_spirit_pact
I	4901	water_spirit_pact
I	4902	light_spirit_pact
I	4903	dark_spirit_pact
I	4953	scroll_of_hojo_ni
I	4956	scroll_of_kurayami_ni
I	4962	scroll_of_tonko_ni
I	4981	scroll_of_foe_requiem_vi
I	4994	scroll_of_mages_ballad
I	5000	scroll_of_knights_minne_iv
I	5005	scroll_of_valor_minuet_iv
I	5073	scroll_of_chocobo_mazurka
I	5074	scroll_of_maidens_virelai
I	5152	slice_of_buffalo_meat
I	5210	bowl_of_adamantoise_soup
I	5264	bottle_of_yellow_liquid
I	5366	castellanus_cell
I	5367	cumulus_cell
I	5368	radiatus_cell
I	5369	stratus_cell
I	5371	undulatus_cell
I	5372	virga_cell
I	5373	duplicatus_cell
I	5374	opacus_cell
I	5375	praecipitatio_cell
I	5376	pannus_cell
I	5377	fractus_cell
I	5378	congestus_cell
I	5381	pileus_cell
I	5383	humilus_cell
I	5384	spissatus_cell
I	5415	page_from_balrahns_reflections
I	5564	chunk_of_hydra_meat
I	5565	slice_of_cerberus_meat
I	5569	puk_egg
I	5581	slice_of_ziz_meat
I	5667	slice_of_lynx_meat
I	5668	smilodon_liver
I	5680	agaricus_mushroom
I	5703	jug_of_uleguerand_milk
I	5735	cotton_coin_purse
I	5736	linen_coin_purse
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
I	6416	hunk_of_behemoth_meat
I	6603	bottle_of_rolanberry_854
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
I	12290	maple_shield
I	12292	mahogany_shield
I	12296	genbus_shield
I	12298	parana_shield
I	12318	argos_shield
I	12320	seigneur_shield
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
I	12434	genbus_kabuto
I	12480	lizard_helm_+1
I	12485	fungus_hat
I	12562	kirins_osode
I	12567	steam_scale_mail
I	12690	seiryus_kote
I	12741	ludic_mitts
I	12748	thiefs_kote
I	12798	zealots_mitts
I	12818	byakkos_haidate
I	12920	matre_bragezenn
I	12921	aces_hose
I	12924	magic_cuisses
I	12946	suzakus_sune-ate
I	12997	danzo_sune-ate
I	12999	susurrus_sabatons
I	13000	praeda_sabatons
I	13001	augurs_gaiters
I	13013	stumbling_sandals
I	13057	buburimu_gorget
I	13058	bloodbead_amulet
I	13073	holy_phial
I	13086	cerulean_pendant
I	13112	rabbit_charm
I	13114	moon_amulet
I	13115	elemental_charm
I	13122	miners_pendant
I	13137	spider_torque
I	13147	uggalepih_necklace
I	13172	pachamacs_collar
I	13178	auditory_torque
I	13228	shamans_belt
I	13301	vivian_ring
I	13302	bloodbead_ring
I	13359	bloodbead_earring
I	13401	arete_del_sol
I	13402	cassie_earring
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
I	14555	hoshikazu_gi
I	14557	hikazu_hara-ate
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
I	14974	anus_gages
I	14976	enlils_kolluks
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
I	15613	jet_seraweels
I	15614	exorcist_hose
I	15624	mercenarys_subligar
I	15626	enyos_cuisses
I	15628	deimoss_cuisses
I	15634	hoshikazu_hakama
I	15636	hikazu_hakama
I	15642	nemains_slops
I	15644	machas_slops
I	15700	skanda_boots
I	15701	arborist_nails
I	15709	mercenarys_boots
I	15710	volunteers_nails
I	15718	freyas_ledelsens
I	15722	hikazu_sune-ate
I	15724	anus_gaiters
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
I	16091	freyas_mask
I	16093	hoshikazu_hachimaki
I	16095	hikazu_kabuto
I	16101	nemains_crown
I	16150	saurian_helm
I	16151	leonine_mask
I	16152	hissho_hachimaki
I	16153	reikyo_hairpin
I	16154	karura_hachigane
I	16173	pallass_shield
I	16174	riot_shield
I	16175	muse_tariqah
I	16178	avalon_shield
I	16180	harpy_shield
I	16181	terror_shield
I	16185	pelte
I	16186	spellcasters_ecu
I	16187	adoubeurs_pavise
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
I	16480	thiefs_knife
I	16486	beestinger
I	16488	nguul
I	16509	aspir_knife
I	16511	burnite_shell_stone
I	16540	tyrfing
I	16555	ridill
I	16575	curtana
I	16580	bloodsword
I	16604	save_the_queen
I	16605	enhancing_sword
I	16654	glyph_axe
I	16657	tabar
I	16679	wrath_tabar
I	16681	gerwitzs_axe
I	16686	arcanabane
I	16711	demons_axe
I	16714	neckchopper
I	16721	huge_moth_axe
I	16723	executioner
I	16727	eisentaenzer
I	16728	schwarz_axt
I	16729	berserkers_axe
I	16734	pendragon_axe
I	16757	corsairs_knife
I	16765	lust_dagger
I	16767	triple_dagger
I	16773	cruel_scythe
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
I	17001	giant_shell_bug
I	17047	magnus_hammer
I	17066	molva_maul
I	17069	moepapa_mace
I	17070	living_rod
I	17073	mistilteinn
I	17077	beneficus
I	17078	siriti
I	17079	winged_wand
I	17105	soulscourge
I	17110	celeritas_pole
I	17113	owleyes
I	17132	monster_signa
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
I	17281	wingedge
I	17296	pebble
I	17303	manji_shuriken
I	17305	cluster_arm
I	17306	snoll_arm
I	17316	bomb_arm
I	17358	oneiros_harp
I	17366	marys_horn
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
I	17722	phantom_fleuret
I	17737	corsairs_scimitar
I	17738	hauteclaire
I	17750	anthos_xiphos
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
I	18412	gassan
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
I	18706	peacemaker
I	18707	fire_bomblet
I	18714	valis_bow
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
]==]
