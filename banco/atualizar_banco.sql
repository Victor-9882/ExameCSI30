\set ON_ERROR_STOP on
BEGIN;
SET LOCAL search_path = pg_catalog, public, pg_temp;
LOCK TABLE public.anime, public.arco, public.episodio, public.avaliacao_publico, public.personagem IN SHARE ROW EXCLUSIVE MODE;
DO $$
BEGIN
 IF (SELECT md5(string_agg(concat_ws(chr(9),id_avaliacao,id_episodio,nota,num_votos,fonte),chr(10) ORDER BY id_avaliacao)) FROM public.avaliacao_publico) IS DISTINCT FROM '8e9394ad4b18e2b633f543d002d4fcc9' THEN
   RAISE EXCEPTION 'A base difere da versão sintética auditada. Nenhuma atualização aplicada.';
 END IF;
END $$;
ALTER TABLE public.avaliacao_publico ADD COLUMN imdb_id_episodio text UNIQUE, ADD COLUMN data_coleta date;
ALTER TABLE public.personagem ADD COLUMN id_episodio_apresentacao integer REFERENCES public.episodio,
 ADD COLUMN id_personagem_original integer REFERENCES public.personagem, ADD COLUMN observacao_estreia text, ADD COLUMN fonte_estreia text;
CREATE TEMP TABLE carga_arco ON COMMIT DROP AS SELECT id_arco, id_anime, nome, tema_central, ordem_cronologica, qtd_episodios, tempo_decorrido_dias FROM public.arco WITH NO DATA;
COPY carga_arco FROM stdin WITH (FORMAT csv);
1,1,East Blue,Formacao da tripulacao inicial,1,61,420
2,1,Alabasta,Guerra civil e organizacao Baroque Works,2,69,476
90,1,Pós-Alabasta,,3,5,28
91,1,Ilha das Cabras,,4,3,14
92,1,Névoa Arco-Íris,,5,5,28
3,1,Skypiea,Exploracao da ilha do ceu e Enel,6,52,357
93,1,G-8,,7,11,70
94,1,Davy Back Fight,,8,22,147
4,1,Water 7,Crise da tripulação e viagem a Water 7,9,35,238
95,1,Enies Lobby,,10,62,427
96,1,Caçadores de Gelo,,11,10,63
97,1,Chopper Man,,12,1,0
5,1,Thriller Bark,Navio fantasma e Gecko Moria,13,45,308
98,1,Arquipélago Sabaody,,14,24,210
99,1,Especial do Chefe Luffy,,15,2,7
100,1,Amazon Lily,,16,14,91
101,1,Impel Down,,17,37,252
6,1,Guerra de Marineford,Resgate de Ace e guerra contra a Marinha,18,58,399
7,1,Ilha dos Homens-Peixe,Reencontro apos timeskip e tensao racial,19,58,399
102,1,Ambição de Z,,20,4,21
103,1,Punk Hazard,,21,50,343
8,1,Dressrosa,Queda de Doflamingo e criacao da Grande Frota,22,118,819
104,1,Silver Mine,,23,4,21
105,1,Zou,,24,29,196
106,1,Recrutas da Marinha,,25,3,14
9,1,Whole Cake Island,Resgate de Sanji e territorio da Big Mom,26,95,658
107,1,Reverie,,27,14,91
10,1,Pais de Wano,Libertacao de Wano e queda de Kaido,28,194,1351
11,2,Pais das Ondas,Primeira missao de escolta e Zabuza,1,19,126
12,2,Exames Chunin,Torneio ninja e invasao de Orochimaru,2,48,329
13,2,Destruicao de Konoha,Batalha contra a Vila da Areia e do Som,3,13,84
14,2,Busca por Tsunade,Procura pela Quinta Hokage e Akatsuki,4,20,133
108,2,Especial da máscara de Kakashi,,5,1,0
109,2,País do Chá,,6,5,28
15,2,Resgate de Sasuke,Perseguicao ao Quarteto do Som,7,29,196
16,2,Missões após o resgate de Sasuke e partida de Naruto,Arcos originais do anime antes do Shippuden,8,85,588
17,3,Agente Shinigami,Ichigo recebe poderes e protege Karakura,1,20,133
18,3,Soul Society,Invasao para resgatar Rukia Kuchiki,2,43,294
19,3,Os Bounts (Filler),Vampiros espirituais criados para o anime,3,46,315
20,3,Arrancar e Hueco Mundo,Guerra contra os Espadas de Aizen,4,58,399
110,3,Novo Capitão Shūsuke Amagai,,5,22,147
111,3,Arrancar e Hueco Mundo (continuação),,6,40,273
21,3,Zanpakuto Rebeldes (Filler),Materializacao e revolta das espadas,7,36,245
22,3,Batalha de Karakura e Fullbring,Derrota de Aizen e recuperacao de poderes,8,101,700
23,4,Saga Saiyajin,"Chegada de Raditz, Nappa e Vegeta",1,35,238
24,4,Saga Freeza,Viagem a Namekusei e transformacao Super Saiyajin,2,72,497
25,4,Saga Garlic Jr. (Filler),Ameaca da Agua Negra na Terra,3,10,63
26,4,Saga Androides e Cell,Viagem no tempo e Jogos de Cell,4,77,532
112,4,Torneio do Outro Mundo,,5,5,28
27,4,Saga Majin Boo,Torneio de artes marciais e despertar de Boo,6,92,637
28,5,Exame Hunter,Provas para obter a licenca Hunter,1,26,175
29,5,Torre Celestial,Aprendizado de Nen e lutas na arena,2,10,63
30,5,Yorknew City,Leilao subterraneo e Trupe Fantasma,3,22,147
31,5,Greed Island,Jogo de cartas criado por Ging Freecss,4,17,112
32,5,Formigas Quimera,Evolucao biologica e invasao ao palacio,5,61,420
33,5,Eleicao do Presidente,Sucessao de Netero e cura de Gon,6,12,77
34,6,Queda de Shiganshina e Trost,Invasao da Muralha Maria e poder de Eren,1,13,84
35,6,Tita Femea,Expedicao fora das muralhas e traicao,2,12,77
36,6,Choque de Titas,Segredos da Muralha Rose e identidade dos guerreiros,3,12,77
113,6,Governo Real,,4,12,77
37,6,Retorno a Shiganshina,Golpe politico e batalha pelo porao,5,10,63
38,6,Marley e Guerra pelo Paraiso,Conflito global e o Estrondo,6,30,203
39,7,Despertar Ghoul e Aogiri (Temp. 1),Transformacao de Kaneki e cafeteria Anteiku,1,12,77
40,7,Rota A (Temp. 2),Desvio original do anime na organizacao Aogiri,2,12,77
41,7,Esquadrao Quinx (:re Parte 1),Identidade de Haise Sasaki na CCG,3,12,77
42,7,Guerra Final (:re Parte 2),Conclusao acelerada da guerra entre humanos e ghouls,4,12,77
43,8,O Caderno e o Confronto com L,Jogo mental entre Light Yagami e L,1,15,98
44,8,Confinamento e Grupo Yotsuba,Perda de memoria e investigacao corporativa,2,10,63
45,8,Sucessores Near e Mello,Nova geracao da Wammy House contra Kira,3,12,77
46,9,Alquimista Federal e Laboratorio 5,Busca pela Pedra Filosofal e segredo de Ishval,1,11,70
47,9,"Dublith, Briggs e Conspiracao","Encontro com Izumi, Lin Yao e fortaleza do Norte",2,34,231
48,9,Dia Prometido,Batalha final contra o Pai e os Homunculos,3,19,126
49,10,Estreia Profissional e Torneio de Novatos,Ippo descobre o boxe e enfrenta Mashiba,1,28,189
50,10,"Final dos novatos, torneio Classe A e desafio ao título","Lutas contra Volg, Date Eiji e preparo fisico",2,29,196
51,10,Cinturao Japones contra Sendo,Disputa pelo titulo nacional dos penas,3,18,119
114,10,Especial de Takamura,,4,1,0
52,11,Detetive Espiritual e Bestas Sagradas,Ressurreicao de Yusuke e primeiras missoes,1,25,168
53,11,Torneio das Trevas,Competicao mortal contra o Time Toguro,2,41,280
54,11,Capitulo Negro (Sensui),Abertura do portal do Makai e territorios,3,28,189
55,11,Tres Reis do Makai,Guerra politica no mundo das trevas,4,18,119
56,12,Amaldicoados e Intercambio,Itadori ingere dedo de Sukuna e torneio entre escolas,1,24,161
57,12,Inventario Oculto e Incidente de Shibuya,Passado de Gojo e selamento em Shibuya,2,23,154
58,13,Treinamento Infantil e Saga Yasha,Preparacao extrema de Baki para superar Yujiro,1,15,98
115,13,Circuito subterrâneo,,2,9,56
59,13,Torneio Maximo Subterraneo,Campeonato sem regras na arena de Tokyo Dome,3,24,161
60,14,Reino dos Duelistas,Torneio na ilha de Pegasus para salvar o avo de Yugi,1,51,350
61,14,Cidade das Batalhas,Torneio de Kaiba e os Deuses Egipcios,2,46,315
62,14,Mundo Virtual de Noah (Filler),Sequestro digital pela familia Kaiba,3,24,161
63,14,Finais da Cidade das Batalhas,Duelos na torre de Alcatraz contra Marik,4,23,154
64,14,Despertar dos Dragoes (Filler),Organizacao Doma e o Selo de Orichalcos,5,40,273
116,14,KC Grand Prix,,6,14,91
65,14,Memorias do Farao,Viagem ao Egito Antigo e duelo cerimonial,7,26,175
66,15,Phantom Blood e Battle Tendency,Jonathan e Joseph Joestar contra Dio e Homens do Pilar,1,26,175
67,15,Stardust Crusaders,Jornada ao Egito e introducao dos Stands,2,48,329
68,15,Diamond is Unbreakable,Misterios na cidade de Morioh e Yoshikage Kira,3,39,266
69,15,Golden Wind,Ascensao de Giorno Giovanna na mafia italiana,4,39,266
70,15,Stone Ocean,Prisao Green Dolphin Street e reinicio do universo,5,38,259
71,16,Inicio no Shohoku e Jogos Treino,Sakuragi entra no time por Haruko e enfrenta Ryonan,1,27,182
72,16,Eliminatorias de Kanagawa,"Disputa pela vaga nacional contra Shoyo, Kainan e Ryonan",2,57,413
73,16,Preparacao Nacional (Misto),Treinos e jogos amistosos antes do Intercolegial,3,17,112
74,17,Guerra Galactica e Cavaleiros Negros,Torneio pela Armadura de Ouro de Sagitario,1,22,147
75,17,Cavaleiros de Prata e Doze Casas,Batalha no Santuario para salvar Atena,2,51,350
76,17,Saga de Asgard (Filler),Guerreiros Deuses de Odin e Hilda de Polaris,3,26,175
77,17,Saga de Poseidon,Destruicao dos Pilares dos Sete Mares,4,15,98
78,18,Entrada nos Touros Negros e Masmorra,Asta sem magia recebe o grimorio de cinco folhas,1,27,182
79,18,Olho do Sol da Meia-Noite e Floresta das Bruxas,Confrontos contra Licht e evolucao dos esquadroes,2,45,308
80,18,"Seleção dos Cavaleiros Reais, reencarnação dos elfos e consequências",Invasao ao Reino Clover e batalha contra Zagred,3,57,392
81,18,Treinamento Heart e Triade Negra,Preparacao contra o Reino Spade e ataque de Dante,4,41,280
82,19,Experimentos com o Micro-ondas Telefonico,Descoberta dos D-Mails e mudancas na linha temporal,1,12,77
83,19,Convergencia Alfa e Steins Gate,Tentativas de salvar Mayuri e Kurisu,2,12,77
84,20,Aincrad,Sobrevivencia no jogo mortal de realidade virtual,1,14,91
85,20,Fairy Dance,Resgate de Asuna no mundo ALfheim Online,2,11,70
86,20,"Phantom Bullet, Calibur e Mother's Rosario",Investigacao em Gun Gale Online e Yuuki Konno,3,24,161
87,20,Alicization e Guerra do Submundo,Inteligencia artificial no Underworld,4,47,322
88,21,Fuga de Grace Field House (Temp. 1),Criancas descobrem o segredo do orfanato e planejam fuga,1,12,77
89,21,Mundo Exterior e Corte de Arcos (Temp. 2),Adaptacao apressada omitindo arcos principais do manga,2,11,70
\.
INSERT INTO public.arco (id_arco, id_anime, nome, tema_central, ordem_cronologica, qtd_episodios, tempo_decorrido_dias) SELECT id_arco, id_anime, nome, tema_central, ordem_cronologica, qtd_episodios, tempo_decorrido_dias FROM carga_arco ON CONFLICT (id_arco) DO UPDATE SET id_anime = excluded.id_anime, nome = excluded.nome, tema_central = excluded.tema_central, ordem_cronologica = excluded.ordem_cronologica, qtd_episodios = excluded.qtd_episodios, tempo_decorrido_dias = excluded.tempo_decorrido_dias;
CREATE TEMP TABLE carga_episodio ON COMMIT DROP AS SELECT id_episodio, id_arco, id_emissora, numero_geral, titulo_episodio, data_exibicao, tipo_canonico FROM public.episodio WITH NO DATA;
COPY carga_episodio FROM stdin WITH (FORMAT csv);
1,1,1,1,I'm Luffy! The Man Who Will Become the Pirate King!,1999-10-20,Canonico
2,1,1,2,"The Great Swordsman Appears! Pirate Hunter, Roronoa Zoro",1999-10-27,Canonico
3,1,1,3,Morgan vs. Luffy! Who's This Beautiful Young Girl?,1999-11-03,Canonico
4,1,1,4,Luffy's Past! The Red-haired Shanks Appears!,1999-11-10,Canonico
5,1,1,5,"Fear, Mysterious Power! Pirate Clown Captain Buggy!",1999-11-17,Canonico
6,1,1,6,Desperate Situation! Beast Tamer Mohji vs. Luffy!,1999-11-24,Canonico
7,1,1,7,Souzetsu Kettou! Kengou Zoro vs Kyokugei no Cabaji!,1999-12-01,Canonico
8,1,1,8,Shousha wa Dotchi? Akuma no Mi no Nouryoku Taiketsu!,1999-12-08,Canonico
9,1,1,9,Seigi no Usotsuki? Captain Usopp,1999-12-15,Canonico
10,1,1,10,Shijou Saikyou no Hen na Yatsu! Saiminjutsushi Jango,1999-12-22,Canonico
11,1,1,11,Inbou wo Abake! Kaizoku Shitsuji Captain Kuro,1999-12-29,Canonico
12,1,1,12,Gekitotsu! Kuroneko Kaizoku-dan Sakamichi no Daikoubou!,2000-01-05,Canonico
13,1,1,13,Kyoufu no Futarigumi! Nyaban Brothers VS Zoro,2000-01-12,Canonico
14,1,1,14,Luffy Fukkatsu! Kaya-ojousama no Kesshi no Teikou,2000-01-19,Canonico
15,1,1,15,Kuro wo Taose! Otoko Usopp Namida no Ketsui!,2000-01-26,Canonico
16,1,1,16,Kayaw wo Mamore! Usopp Kaizoku-dan dai Katsuyaku!,2000-02-02,Canonico
17,1,1,17,Ikari Bakuhatsu! Kuro vs Luffy Ketchaku no Yukue!,2000-02-09,Canonico
18,1,1,18,Anta ga Chinju! Gaimon to Kimyou na Nakama,2000-02-16,Canonico
19,1,1,19,Santouryuu no Kako! Zoro to Kuina no Chikai!,2000-02-23,Canonico
20,1,1,20,Meibutsu Kokku! Kaijou Restaurant no Sanji,2000-03-01,Canonico
21,1,1,21,Manekarezaru Kyaku! Sanji no Meshi to Gin no On,2000-03-08,Filler
22,1,1,22,Saikyou no Kaizoku Kantai! Teitoku Don Krieg,2000-03-15,Canonico
23,1,1,23,Mamore Baratie! Dai Kaizoku: Akaashi no Zeff,2000-03-22,Canonico
24,1,1,24,Taka no Me no Mihawk! Kengou Zoro Umi ni Chiru,2000-03-29,Canonico
25,1,1,25,Hissatsu Ashiwaza Sakuretsu! Sanji vs Teppeki no Pearl,2000-04-05,Canonico
26,1,1,26,Zeff to Sanji no Yume Maboroshi no All Blue,2000-04-12,Filler
27,1,1,27,Reitetsu Hijou no Kijin Kaizoku Kantai Souchou Gin,2000-04-19,Canonico
28,1,1,28,Shinanee yo! Gekitou Luffy vs Krieg!,2000-04-26,Canonico
29,1,1,29,Shitou no Ketchaku! Hara ni Kukutta Ippon no Yari!,2000-05-03,Canonico
30,1,1,30,Tabidachi! Umi no Kokku wa Luffy to Tomo Ni,2000-05-10,Canonico
31,1,1,31,Higashi no Umi Saiaku no Otoko! Gyojin Kaizoku Arlong!,2000-05-17,Canonico
32,1,1,32,Kokoyashi Mura no Majo! Arlong no Onna Kanbu,2000-05-24,Canonico
33,1,1,33,Usopp Shisu? Luffy Jouriku wa Mada?,2000-05-31,Canonico
34,1,1,34,Zenin Shuuketsu! Usopp ga Kataru Nami no Shinjitsu,2000-06-07,Canonico
35,1,1,35,Himerareta Kako! Onna Senshi Bellemere!,2000-06-14,Canonico
36,1,1,36,Ikinuke! Haha Bellemere to Nami no Kizuna!,2000-06-21,Canonico
37,1,1,37,Luffy Tatsu! Uragirareta Yakusoku no Ketsumatsu!,2000-06-28,Canonico
38,1,1,38,Luffy Dai Pinchi! Gyojin vs Luffy Kaizoku-dan,2000-07-05,Canonico
39,1,1,39,Luffy Suibotsu! Zoro vs Tako no Hatchan,2000-07-12,Canonico
40,1,1,40,Hokoritakaki Senshi! Gekitou Sanji to Usopp,2000-07-19,Canonico
41,1,1,41,Luffy Zenkai! Nami no Ketsui to Mugiwara Boushi,2000-07-26,Canonico
42,1,1,42,Sakuretsu! Gyojin Arlong Umi kara no Moukougeki!,2000-08-02,Canonico
43,1,1,43,Gyojin Teikoku no Owari! Nami wa Ore no Nakama Da!,2000-08-09,Canonico
44,1,1,44,Egao no Tabidachi! Saraba Furusato Cocoyashi Mura,2000-08-16,Canonico
45,1,1,45,Joukinkubi! Mugiwara no Luffy Yo ni Shirewataru,2000-08-23,Canonico
46,1,1,46,Mugiwara o Oe! Chiisana Buggy no Daibouken,2000-08-30,Canonico
47,1,1,47,Omachikane! Aa Fukkatsu no Buggy Senchou!,2000-09-06,Canonico
48,1,1,48,Hajimari to Owari no Machi: Loguetown Jouriku,2000-09-13,Canonico
49,1,1,49,Sandai Kitetsu to Yubashiri! Zoro no Shintou to Onna Souchou,2000-09-20,Canonico
50,1,1,50,Usopp Tai Kozure no Daddy: Mahiru no Kettou,2000-09-27,Canonico
51,1,1,51,Honoo no Ryouri Battle? Sanji VS Bijin Chef,2000-10-04,Canonico
52,1,1,52,Buggy no Revenge! Shokeidai de Warau Otoko!,2000-10-11,Canonico
53,1,1,53,Densetsu wa Hajimatta! Mezase Grand Line,2000-10-18,Canonico
54,1,1,54,Aratanaru Bouken no Yokan! Nazo no Shoujo Apis,2000-10-25,Canonico
55,1,1,55,Kiseki no Seibutsu! Apis no Himitsu to Densetsu no Shima,2000-11-01,Canonico
56,1,1,56,Eric Shutsugeki! Gunkanjima kara no Daidasshutsu!,2000-11-08,Canonico
57,1,1,57,Zekkai no Kotou! Densetsu no Lost Island,2000-11-15,Canonico
58,1,1,58,Haikyo no Kettou! Kinpaku no Zoro VS Erik!,2000-11-22,Canonico
59,1,1,59,Luffy Kanzen Houi! Teitoku Nelson no Hisaku,2000-11-29,Canonico
60,1,1,60,Oozora o Mau Mono! Yomigaeru Sennen no Densetsu!,2000-12-06,Canonico
61,1,1,61,Ikari no Kecchaku! Red Line o Norikoero!,2000-12-13,Canonico
62,2,1,62,Saisho no Toride? Kyodai Kujira Laboon Arawaru,2001-03-21,Canonico
63,2,1,63,Otoko no Yakusoku! Luffy to Kujira Saikai no Chikai,2001-03-28,Canonico
64,2,1,64,Kaizoku Kangei no Machi? Whiskey Peak Jouriku,2001-04-04,Canonico
65,2,1,65,Sakuretsu Santouryuu! Zoro VS Baroque Works!,2001-04-11,Canonico
66,2,1,66,Shinken Shoubu! Luffy VS Zoro Nazo no Daikettou!,2001-04-18,Canonico
67,2,1,67,Oujo Vivi o Todokero! Luffy Kaizoku Dan Shukkou,2001-04-25,Canonico
68,2,1,68,Ganbare Coby! Coby-Meppo Kaigun Funtou Ki,2001-05-02,Canonico
69,2,1,69,Coby-Meppo no Ketsui! Garp Chuujou no Oyagokoro,2001-05-09,Canonico
70,2,1,70,Taiko no Shima! Little Garden ni Hisomu Kage!,2001-05-16,Canonico
71,2,1,71,Dekkai Kettou! Kyojin Dorry to Brogy,2001-05-23,Canonico
72,2,1,72,Luffy Ikaru! Seinaru Kettou ni Hiretsu na Wana!,2001-05-30,Canonico
73,2,1,73,Brogy Shouri no Goukyuu! Elbaf no Kecchaku,2001-06-06,Canonico
74,2,1,74,Ma no Candle! Munen no Namida to Ikari no Namida,2001-06-13,Canonico
75,2,1,75,Luffy o Osou Maryoku! Colors Trap,2001-06-20,Filler
76,2,1,76,Iza Hangeki! Usopp no Kiten to Kaenboshi!,2001-06-27,Canonico
77,2,1,77,Saraba Kyojin no Shima! Arabasuta o Mezase,2001-07-04,Canonico
78,2,1,78,Nami ga Byouki? Umi ni Furu Yuki no Mukou ni!,2001-07-11,Canonico
79,2,1,79,Kishuu! Bliking Gou to Blik no Wapol,2001-07-18,Canonico
80,2,1,80,Isha no Inai Shima? Na mo Naki Kuni no Bouken!,2001-07-25,Canonico
81,2,1,81,Happy kai? Majo to Yobareta Isha!,2001-08-01,Canonico
82,2,1,82,Dolton no Kakugo! Wapol Gundan Shima ni Jouriku,2001-08-08,Canonico
83,2,1,83,Yuki no Sumu Shima! Drum-Rocky o Nobore!,2001-08-15,Canonico
84,2,1,84,Tonakai wa Aoppana! Chopper no Himitsu,2001-08-22,Canonico
85,2,1,85,Hamidashi Mono no Yume! Yabuisha Hiluluk!,2001-08-29,Canonico
86,2,1,86,Hiluluk no Sakura to Uketsugareyuku Ishi!,2001-09-05,Canonico
87,2,1,87,Versus Wapol Gundan! Bakubaku no Mi no Nouryoku!,2001-09-12,Filler
88,2,1,88,Zoan-kei Akuma no Mi! Chopper Nanadan Henkei,2001-09-19,Canonico
89,2,1,89,Oukoku no Shihai Owaru Toki! Shinnen no Hata wa Eien ni,2001-09-26,Canonico
90,2,1,90,Hiluluk no Sakura! Drum Rocky no Kiseki,2001-10-03,Canonico
91,2,1,91,Sayonara Drum-tou! Boku wa Umi e Deru!,2001-10-10,Canonico
92,2,1,92,Arabasta no Eiyuu to Senjou no Ballerina,2001-10-17,Canonico
93,2,1,93,Iza Sabaku no Kuni e! Ame o Yobu Kona to Hanrangun,2001-10-24,Canonico
94,2,1,94,Gouketsu-tachi no Saikai! Yatsu no Na wa Hiken no Ace,2001-10-31,Canonico
95,2,1,95,Ace to Luffy! Atsuki Omoi to Kyoudai no Kizuna,2001-11-07,Canonico
96,2,1,96,Midori no Machi Erumaru to Kung Fu Jugon!,2001-11-14,Canonico
97,2,1,97,Suna no Kuni no Bouken! Ennetsu no Daichi ni Sumu Mamono,2001-11-21,Canonico
98,2,1,98,Sabaku no Kaizokudan Toujou! Jiyuu ni Ikiru Otoko-tachi,2001-11-28,Filler
99,2,1,99,Nisemono no Iji! Kokoro no Hanrangun Kamyu!,2001-12-05,Canonico
100,2,1,100,Hanrangun Senshi Kouza! Vivi ni Chikatta Yume!,2001-12-12,Canonico
101,2,1,101,Kagerou no Kettou! Ace vs Otoko Scorpion,2001-12-19,Canonico
102,2,1,102,Iseki to Mayoigo! Vivi to Nakama to Kuni no Katachi,2001-12-26,Canonico
103,2,1,103,Spiders Cafe ni 8-ji Teki Kanbu Shuugou,2002-01-02,Canonico
104,2,1,104,Luffy Tai Vivi! Nakama ni Kakeru Namida no Chikai,2002-01-09,Canonico
105,2,1,105,Alabasta Sensen! Yume no Machi Rainbase,2002-01-16,Canonico
106,2,1,106,Zettai Zetsumei no Wana! Rain Dinners Totsunyuu,2002-01-23,Canonico
107,2,1,107,Utopia Sakusen Hatsudou! Ugokidashita Uneri,2002-01-30,Canonico
108,2,1,108,Kyoufu no Bananawani to Mr. Prince,2002-02-06,Canonico
109,2,1,109,Gyakuten Dai Dasshutsu e no Kagi! Doru-Doru Ball!,2002-02-13,Canonico
110,2,1,110,Nasake Muyou no Shitou! Luffy vs Crocodile,2002-02-20,Canonico
111,2,1,111,Kiseki e no Shissou! Arabasta Doubutsu Land,2002-02-27,Canonico
112,2,1,112,Hanrangun Tai Kokuougun! Kessen wa Alubarna!,2002-03-06,Canonico
113,2,1,113,Nageki no Alubarna! Gekitou Carue Taichou!,2002-03-13,Canonico
114,2,1,114,Nakama no Yume ni Chikau! Kettou Mogurazuka 4-bangai,2002-03-20,Canonico
115,2,1,115,Honjitsu Daikoukai! Mane-Mane Montage!,2002-03-27,Canonico
116,2,1,116,Nami ni Henshin! Bon Clay Renpatsu Ballet Kenpou,2002-04-03,Canonico
117,2,1,117,Nami no Senpuu Chuuihou! Clima Takt Sakuretsu,2002-04-10,Canonico
118,2,1,118,Ouke ni Tsutawaru Himitsu! Kodai Heiki Pluton,2002-04-17,Canonico
119,2,1,119,Gouken no Gokui! Koutetsu o Kiru Chikara to Mono no Kokyuu,2002-04-24,Canonico
120,2,1,120,Tatakai wa Owatta! Kooza ga Kakageta Shiroi Hata,2002-05-01,Canonico
121,2,1,121,Vivi no Koe no Yukue! Hero wa Maiorita!,2002-05-08,Canonico
122,2,1,122,Suna Wani to Mizu Luffy! Kettou Dai 2 Round,2002-05-15,Canonico
123,2,1,123,Wanippoi! Ouke no Haka e Hashire Luffy!,2002-05-22,Canonico
124,2,1,124,Akumu no Toki Semaru! Koko wa Sunasunadan Himitsu Kichi,2002-05-29,Canonico
125,2,1,125,Idainaru Tsubasa! Waga Na wa Kuni no Shugoshin Pell,2002-06-05,Canonico
126,2,1,126,Koeteiku! Arabasta ni Ame ga Furu!,2002-06-12,Canonico
127,2,1,127,Buki yo Saraba! Kaizoku to Ikutsuka no Seigi,2002-06-19,Canonico
128,2,1,128,Kaizoku-tachi no Utage to Arabasta Dasshutsu Sakusen!,2002-06-26,Canonico
129,2,1,129,Hajimari wa Ano Hi! Vivi ga Kataru Boukentan!,2002-07-03,Canonico
130,2,1,130,Kiken na Kaori! Shichininme wa Nico Robin!,2002-07-10,Canonico
131,90,1,131,Hajimete no Kranke! Rumble Ball Hiwa,2002-07-17,Filler
132,90,1,132,Koukaishi no Hanran! Yuzurenai Yume no Tame ni!,2002-07-24,Filler
133,90,1,133,Uketsugareru Recipe! Curry no Tetsujin Sanji,2002-07-31,Filler
134,90,1,134,Sakasete Misemasu! Otoko Usopp Hasshakudama,2002-08-07,Filler
135,90,1,135,Uwasa no Kaizokugari! Sasurai no Kenshi Zoro,2002-08-14,Filler
136,91,1,136,Yagi no Shima no Zenny to Yama no Naka no Kaizokusen!,2002-12-08,Filler
137,91,1,137,Moukarimakka? Kanekashi Zenny no Yabou!,2002-12-15,Filler
138,91,1,138,Shima no Otakara no Yukue! Zenny Kaizokudan Shutsugeki!,2002-12-22,Filler
139,92,1,139,Niji-iro no Kiri Densetsu! Ruluka Tou no Roujin Henzo,2002-12-29,Filler
140,92,1,140,Eien no Kuni no Juunin! Pumpkin Kaizokudan!,2003-01-05,Filler
141,92,1,141,Furusato e no Omoi! Dasshutsu Funou no Kaizoku Hakaba!,2003-01-12,Filler
142,92,1,142,Ransen Hisshi! Wetton no Yabou to Niji no Tou,2003-01-19,Filler
143,92,1,143,Soshite Densetsu ga Hajimaru! Iza Niji no Kanata e,2003-01-26,Filler
144,3,1,144,Ubawareta Log! Salvage-ou Mashira!,2003-02-02,Canonico
145,3,1,145,Kaibutsu Toujou! Shirohige Ichimi ni wa Te o Dasuna,2003-02-09,Canonico
146,3,1,146,Yume o Miruna! Azakeri no Machi Mock Town!,2003-02-16,Canonico
147,3,1,147,Kaizoku no Takami! Yume o Kataru Otoko to Kaitei Tansaku Ou,2003-02-23,Canonico
148,3,1,148,"Densetsu no Ichizoku! ""Usotsuki Norland""",2003-03-02,Canonico
149,3,1,149,Kumo Kaji Ippai! Southbird o Oe!,2003-03-09,Canonico
150,3,1,150,Yume wa Kanawanai!? Bellamy VS Saruyama Rengou,2003-03-16,Canonico
151,3,1,151,Ichioku no Otoko! Sekai Saikou Kenryoku to Kaizoku Kurohige,2003-03-23,Canonico
152,3,1,152,Fune wa Sora o Yuku! Knock-Up Stream ni Nore,2003-03-30,Canonico
153,3,1,153,Koko wa Sora no Umi! Sora no Kishi to Tengoku no Mon,2003-04-06,Canonico
154,3,1,154,Kami no Kuni Skypiea! Kumo no Nagisa no Tenshi-tachi,2003-04-13,Canonico
155,3,1,155,Kindan no Seichi! Kami no Sumu Shima to Ten no Sabaki!,2003-04-20,Canonico
156,3,1,156,Hayaku mo Hanzaisha!? Skypiea no Hou no Bannin,2003-04-27,Canonico
157,3,1,157,Dasshutsu Naru ka!? Ugokihajimeta Kami no Shiren!,2003-05-04,Canonico
158,3,1,158,Lovely-doori no Wana! Zennounaru God Enel,2003-05-11,Canonico
159,3,1,159,Susume Karasumaru! Ikenie no Saidan o Mezase,2003-05-18,Canonico
160,3,1,160,Seizonritsu 10%! Mantra-tsukai no Shinkan Satori!,2003-05-25,Canonico
161,3,1,161,"""Tama no Shiren"" no Kyoui! Mayoi no Mori no Shitou",2003-06-01,Canonico
162,3,1,162,Chopper Abunau Shi! Moto Kami vs Shinkan Shura,2003-06-08,Canonico
163,3,1,163,Makafushigi! Himo no Shiren to Koi no Shiren!?,2003-06-15,Canonico
164,3,1,164,Shandora no tou wo Nobose! Senshi Wiper,2003-06-22,Canonico
165,3,1,165,Tenkuu no Ougonkyou Jaya! Mezase Kami no Yashiro!,2003-06-29,Canonico
166,3,1,166,Ougon Zenya Matsuri! Varse e no Omoi!,2003-07-06,Canonico
167,3,1,167,God Enel Toujou!! Ikinokori e no Yoake Kyoku,2003-07-13,Canonico
168,3,1,168,Kibamuku Uwabami! Tsui ni Hajimaru Survival Game,2003-07-20,Canonico
169,3,1,169,Sutemi no Haigeki! Senki Wiper no Kakugo,2003-07-27,Canonico
170,3,1,170,Kuuchuu no Gekisen! Kaizoku Zoro VS Senshi Braham,2003-08-03,Canonico
171,3,1,171,Unaru Burn Bazooka!! Luffy VS Senki Wiper,2003-08-10,Canonico
172,3,1,172,Numa no Shiren! Chopper VS Shinkan Gedatsu!!,2003-08-17,Canonico
173,3,1,173,Muteki no Nouryoku! Akasareru Enel no Shoutai,2003-08-24,Canonico
174,3,1,174,Maburoshi no Miyako! Yuudai Naru Shandra no Iseki!!,2003-08-31,Canonico
175,3,1,175,Seizonritsu 0%!! Chopper VS Shinkan Ohm,2003-09-07,Canonico
176,3,1,176,Giant Jack o Nobore!! Jouzou Iseki no Shitou,2003-09-14,Canonico
177,3,1,177,Tetsu no Shiren no Shinkoccyou! Shiruibara Death Match!!,2003-09-21,Canonico
178,3,1,178,Hotobashiru Zangeki! Zoro VS Shinkan Ohm!!,2003-09-28,Canonico
179,3,1,179,Kuzure Yuku Jousou Iseki! Finale e no Quintet!!,2003-10-05,Canonico
180,3,1,180,Kodai Iseki no Taiketsu! God Enel no Mokuteki!!,2003-10-12,Canonico
181,3,1,181,Fairy Vearth e no Yabou Hakobune Maxim!!,2003-10-19,Canonico
182,3,1,182,Tsuini Gekitotsu! Kaizoku Luffy VS God Enel!!,2003-10-26,Canonico
183,3,1,183,Maxim Fujou! Ugoki Hajimeta Deathpiea!!,2003-11-02,Canonico
184,3,1,184,Luffy Rakka! Kami no Sabaki to Nami no Nozomi!!,2003-11-09,Canonico
185,3,1,185,Mezameta Futari! Moeru Koi no Kyuushutsu Zensen,2003-11-16,Canonico
186,3,1,186,Zetsubou e no Capriccio Semaei Kuru Sora Shima no Shoumetsu!!,2003-11-23,Canonico
187,3,1,187,Kane no Ne no Michibiki! Daisenshi to Tankenka no Monogatari,2003-11-30,Canonico
188,3,1,188,Jubaku kara no Kaihou! Daisenshi ga Nagashita Namida!!,2003-12-07,Canonico
189,3,1,189,Eien no Shinyuu! Oo-unabari ni Hibikuchikai no Kane!!,2003-12-14,Canonico
190,3,1,190,Angel-tou Shoumetsu! Raigou Kourin no Kyoufu!!,2003-12-21,Canonico
191,3,1,191,Giant Jack o Taose! Dasshutsu e no Saigo no Nozomi,2003-12-28,Canonico
192,3,1,192,Kami no Kune no Kiseki! Tenshi no Todoita Love Song,2004-01-04,Canonico
193,3,1,193,Tatakai no Shuuen! Tooku Hibiku Hokori Takaki Fantasia,2004-01-11,Canonico
194,3,1,194,Ware Koko ni Itaru! Poneglyphs ga Tsumugu Mono,2004-01-18,Canonico
195,3,1,195,Iza Seikai e!! Omoi ga Orinasu Saishuu Gakushou,2004-01-25,Canonico
196,93,1,196,Hijoujitai Hatsurei! Akumei Takaki Kaisokusen Sennyuu!,2004-02-01,Filler
197,93,1,197,Ryourinin Sanji! Kaigun Shokudou de Shinka Hakki!,2004-02-08,Filler
198,93,1,198,Torawareru Zoro to Chopper Kinkyuu Shittou,2004-02-15,Filler
199,93,1,199,Semaru Kaigun no Sousa mou! Torawareta Futari Me!,2004-02-22,Filler
200,93,1,200,Kesshi no Luffy to Sanji! Kyuushutsu Dai Sakusen!,2004-02-29,Filler
201,93,1,201,Nekketsu Tokubetsu Butai Sansen! Bridge Koubousen!,2004-03-07,Filler
202,93,1,202,Houi Mou Toppa! Dakkan Going Merry Gou,2004-03-14,Filler
203,93,1,203,Kieta Kaizokusen! Yousai Koubou Dai 2 Round,2004-03-21,Filler
204,93,1,204,Ougon Dakkan Sakusen to Waver Kaishuu Sakusen!,2004-03-28,Filler
205,93,1,205,Ichimoudajin Keikaku! Jonathan Jishin no Hisaku,2004-04-04,Filler
206,93,1,206,Saraba Kaigun Yousai! Dasshutsu e no Saigo no Koubou,2004-04-11,Filler
207,94,1,207,Long Ring Long Land no Dai Bouken!,2004-10-31,Canonico
208,94,1,208,Foxy Kaizoku Dan to Davy Back!,2004-11-07,Canonico
209,94,1,209,Dai Ikkaisen! Gururi Isshuu Doughnut Race,2004-11-14,Filler
210,94,1,210,Gingitsune no Foxy! Mouretsu Bougai Kousei,2004-11-21,Canonico
211,94,1,211,Dai 2 Kaisen! Buchi Kome Groggy Ring,2004-11-28,Canonico
212,94,1,212,Red Card Renpatsu! Groggy Ring,2004-12-05,Canonico
213,94,1,213,Dai Sankaisen! Guru Guru Roller Race!,2004-12-12,Canonico
214,94,1,214,Hakunetsu Bakusou Race! Saishuu Round Totsunyuu!,2004-12-19,Canonico
215,94,1,215,Unaru Netsukyuu Goukyuu! Kaizoku Dodgeball!,2004-12-26,Canonico
216,94,1,216,Dangai no Kessen! Daruma-san ga Koronda!,2005-01-02,Canonico
217,94,1,217,Captain Taiketsu! Saishuusen Combat!,2005-01-09,Canonico
218,94,1,218,Zenkai Noro Noro Kougeki VS Fujimi no Luffy,2005-01-16,Canonico
219,94,1,219,Souzetsu Nettou Combat! Unmei no Saishuu Kecchaku,2005-01-23,Canonico
220,94,1,220,Ushinatta? Ubawareta? Omae wa Dare Da?,2005-01-30,Canonico
221,94,1,221,Fue o Idaita Nazo no Shounen to Robin no Suiri!,2005-02-06,Canonico
222,94,1,222,Iza Kioku o Dakkan Seyo! Kaizoku Dan Shima ni Jouriku,2005-02-13,Canonico
223,94,1,223,Kiba o Muku Zoro! Tachihadakatta Yajuu!,2005-02-20,Canonico
224,94,1,224,Honjou o Awarashita Kioku Dorobou no Saigo Gyakushuu,2005-02-27,Canonico
225,94,1,225,Hokori takaki otoko! Gin Gitsune no Foxy,2005-03-06,Canonico
226,94,1,226,Mottomo Muteki ni Tsuyoi Yatsu? Tomottomo Kiken na Otoko!,2005-03-13,Canonico
227,94,1,227,Kaigun Honbu Taishou Aokiji! Saikou Senryoku no Kyoui,2005-03-20,Canonico
228,94,1,228,Gomu to Koori no Ikkiuchi! Luffy vs Aokiji,2005-03-27,Canonico
229,4,1,229,Shissou Umi Ressha to Mizu no Toshi Water Seven,2005-04-03,Filler
230,4,1,230,Suijou Toshi no Bouken! Mokushise Kyodai Zousen Koujou,2005-04-10,Canonico
231,4,1,231,Franky ikka to Iceberg san!,2005-04-17,Canonico
232,4,1,232,Garera Company! Soukan Ichiban Dock,2005-04-24,Canonico
233,4,1,233,Kaizoku Yuukai Jiken to Shi o Matsu Dake no Kaizokusen,2005-05-01,Canonico
234,4,1,234,Nakama Kyuushutsu! Harikomi Franky House,2005-05-08,Canonico
235,4,1,235,Gekka no Oogenka! Kanashimi ni Hirugaeru Kaizokuki!,2005-05-15,Canonico
236,4,1,236,Luffy vs Usopp! Butsukaru Otoko no Iji,2005-05-22,Canonico
237,4,1,237,Genkishin Mizu no Toshi! Nerawareta Iceberg,2005-05-29,Canonico
238,4,1,238,Gomu Gomu Ningen VS Ka o Fuku Cyborg,2005-06-05,Canonico
239,4,1,239,Hannin wa Mugiwara Kaizukudan? Mizu no Toshi Youjinbou,2005-06-12,Canonico
240,4,1,240,Eien no Wakare? Yamo o Hiku Onna Nico Robin,2005-06-19,Canonico
241,4,1,241,Robin o Tsukamaero! Mugiwara Ichimi no Ketsui,2005-06-26,Canonico
242,4,1,242,Aizu wa Hougeki to Tomoni! Ugokidashita CP9,2005-07-03,Canonico
243,4,1,243,Kamen o Totta CP9! Sono Odoroki no Sugao,2005-07-10,Canonico
244,4,1,244,Himeta Kizuna! Iceberg to Franky,2005-07-17,Canonico
245,4,1,245,Kaete Koi Robin! CP9 to no Taiketsu!,2005-07-24,Canonico
246,4,1,246,Mugiwara Kaizoku Dan Zenmetsu? Model Leopard no Kyoui,2005-07-31,Canonico
247,4,1,247,Fune kara mo Aisareta Otoko! Usopp no Namida!,2005-08-07,Canonico
248,4,1,248,Franky no Kako! Umi ressha ga Hashitta Hi,2005-08-14,Canonico
249,4,1,249,Spandum no Inbou! Umi Ressha ga Yureta Hi,2005-08-21,Canonico
250,4,1,250,Densetsu no Otoko no Saigo! Umi Ressha ga Naita Hi,2005-08-28,Canonico
251,4,1,251,Uragiri no Shinsou! Robin no Kanashiki Ketsui!,2005-09-04,Canonico
252,4,1,252,Nakama o Hikihanasu Kiteki! Hashiridasu Umi Ressha,2005-09-11,Canonico
253,4,1,253,Sanji Totsunyuu! Arashi no Naka no Umiressha Battle!,2005-09-18,Canonico
254,4,1,254,Nami Tamashii no Sakebi! Mugiwara no Luffy Fukkatsu!,2005-09-25,Canonico
255,4,1,255,Mou Hitotsu no Umi Ressha! Rocketman Shutsugeki,2005-10-02,Canonico
256,4,1,256,Nakama o Sukue! Tekidoushi ga Musunda Chikai no Kizuna!,2005-10-09,Canonico
257,4,1,257,Nami o Kudake! Luffy to Zoro no Saikyou Combo,2005-10-16,Canonico
258,4,1,258,Nazo no Otoko Toujou!? Sono Na wa Sogeking!,2005-10-23,Canonico
259,4,1,259,Kokku Taiketsu! Sanji vs Ramen Kenpou,2005-10-30,Canonico
260,4,1,260,Yane no Ue no Kettou! Franky VS Nero,2005-11-06,Canonico
261,4,1,261,Gekitotsu! Onigiri Zoro VS Funekiri T-Bone,2005-11-13,Canonico
262,4,1,262,Robin Soudatsusen! Sogeking no Kisaku!!,2005-11-20,Canonico
263,4,1,263,Shihou no shima! Enies Lobby!,2005-11-27,Canonico
264,95,1,264,Jouriku Sakusen Shidou! Mugiwara Ichimi Totsunyuu Seyo!,2005-12-04,Canonico
265,95,1,265,Luffy Kaishingeki! Shihou no Shima de Daikessen!!,2005-12-11,Canonico
266,95,1,266,Kyojinzoku to no Koubou! Daini no Tobira o Akero!,2005-12-18,Canonico
267,95,1,267,Katsuro o Hirake! Sora o Tobu Rocketman!,2005-12-25,Filler
268,95,1,268,Luffy ni Oitsuke! Mugiwara Ichimi Souryokusen,2006-01-01,Canonico
269,95,1,269,Uragirareta Robin! Sekai Seifu no Omowaku!,2006-01-08,Canonico
270,95,1,270,Robin o Kaese! Luffy VS Blueno!,2006-01-15,Canonico
271,95,1,271,Tachidomaru na! Hangeki no Noroshi o Agero!,2006-01-22,Canonico
272,95,1,272,Luffy Mokuzen! Saibanshomae Hiroba e Shuuketsu se yo,2006-01-29,Canonico
273,95,1,273,Subete wa Nakama wo Mamoru Tame ni! Gear Second Hatsudou,2006-02-05,Canonico
274,95,1,274,Kotaero Robin! Mugiwara Ichimi no Sakebi!!,2006-02-12,Canonico
275,95,1,275,Robin no Kako! Akuma to Yoba re ta Shoujo!,2006-02-19,Canonico
276,95,1,276,Shukumei no Oyako! Sono Haha no Na wa Olvia!,2006-02-26,Canonico
277,95,1,277,Ohara no Higeki! Buster Call no Kyoufu,2006-03-05,Canonico
278,95,1,278,Ikitai to Ie! Oretachi wa Nakama da!!,2006-03-12,Canonico
279,95,1,279,Taki ni Mukatte Tobe!! Luffy no Omoi!!,2006-03-19,Canonico
280,95,1,280,"Otoko no Ikizama! Zoro no Waza, Usopp no Yume",2006-03-26,Canonico
281,95,1,281,Namida ga Tsumuida Nakama no Kizuna! Nami no Sekai Chizu,2006-04-02,Filler
282,95,1,282,Wakare ga Otoko o Migaku! Sanji to Chopper,2006-04-09,Canonico
283,95,1,283,Subete wa Nakama no Tame ni! Yami no Naka no Robin!,2006-04-16,Canonico
284,95,1,284,Sekkeizu wa Watasanai! Franky no Ketsudan,2006-04-23,Canonico
285,95,1,285,Itsutsu no Kagi o Ubae! Mugiwara Ichimi Tai CP9,2006-04-30,Canonico
286,95,1,286,Akuma no Mi no Chikara! Kaku to Jabra Daihenshin,2006-05-07,Canonico
287,95,1,287,Shinde mo Keran! Sanji Otoko no Kishidou!,2006-05-14,Canonico
288,95,1,288,Fukurou no Gosan! Ore no Cola wa Inochi no Mizu!,2006-05-21,Canonico
289,95,1,289,Zoro Shinwaza Sakuretsu! Katana no Na wa Sogeking?,2006-05-28,Canonico
290,95,1,290,Seigyo Funou! Chopper Kindan no Rumble,2006-06-04,Canonico
291,95,1,291,Luffy Oyabun Futatabi! Yume ka Utsutsu ka Tomikuji Soudou,2006-06-11,Canonico
292,95,1,292,Oshiro de Mochi Maki Dai Race! Akai Hana no Inbou,2006-06-18,Canonico
293,95,1,293,Awatsukai Kalifa! Nami ni Hakaru Sekken no Wana,2006-06-25,Filler
294,95,1,294,Hibikiwataru Kyouhou! Hatsudou Buster Call!,2006-07-02,Canonico
295,95,1,295,Gonin no Nami? Hangeki wa Shinkirou to Tomo ni!,2006-07-09,Canonico
296,95,1,296,Nami no Ketsudan! Bousou Chopper wo Ute!,2006-07-16,Canonico
297,95,1,297,Kariudo Sanji Toujou? Usotsuki Ookami ni Okuru Banka,2006-07-23,Canonico
298,95,1,298,Shakunetsu no Keri! Sanji Ashiwaza no Full Course,2006-07-30,Canonico
299,95,1,299,Hakujin no Moushuu! Zoro Tai Kaku Kyouryoku Zangeki Taiketsu,2006-08-06,Canonico
300,95,1,300,Kishin Zoro! Kihaku ga Miseta Asura no Keshin,2006-08-13,Canonico
301,95,1,301,Spandam Kyougaku! Shihou no Tou ni Tatsu Eiyuu,2006-08-20,Filler
302,95,1,302,Robin Kaihou! Luffy Tai Lucci Choujou Kessen,2006-08-27,Canonico
303,95,1,303,Hannin wa Luffy Oyabun? Kieta Oozakura o Oe,2006-09-03,Canonico
304,95,1,304,Katenakya Daremo Mamorenai! Gear Third Shidou,2006-09-10,Canonico
305,95,1,305,Senritsu no Kako! Yami no Seigi to Rob Lucci,2006-09-17,Canonico
306,95,1,306,Maboroshi no Ningyo Arawaru? Usureyuku Ishiki no Naka de,2006-09-24,Canonico
307,95,1,307,Houka ni Shizumu Shima! Franky Munen no Sakebi,2006-10-01,Canonico
308,95,1,308,Luffy o Mate! Tamerai no Hashi no Shitou!,2006-10-08,Canonico
309,95,1,309,Kobushi ni Kometa Omoi! Luffy Konshin no Gatling,2006-10-15,Canonico
310,95,1,310,"Tomo, Umi yori Kitaru! Mugiwara Ichimi Saikyou no Kizuna",2006-10-22,Canonico
311,95,1,311,Zen'in Dai Dasshutsu! Shousha no Michi wa Kaizoku no Tame ni,2006-10-29,Canonico
312,95,1,312,Arigatou Merry! Yuki ni Kemuru Wakare no Umi,2006-11-05,Filler
313,95,1,313,Yaburareta Ansoku! Ai no Kobushi o Motsu Kaigun Chuujou,2006-11-12,Canonico
314,95,1,314,Saikyou no Kakei? Akasareta Luffy no Chichi!,2006-11-19,Canonico
315,95,1,315,Sono Na wa Shinsekai! Grand Line no Yukue,2006-11-26,Canonico
316,95,1,316,Shanks Ugoku! Bousou Suru Jidai e no Kusabi,2006-12-03,Canonico
317,95,1,317,Yagara o Sagasu Shoujo! Mizu no Miyako Daisousasen,2006-12-10,Canonico
318,95,1,318,Haha wa Tsuyoshi! Zoro no Dotabata Kaji Tetsudai,2006-12-17,Canonico
319,95,1,319,Sanji Shougeki! Nazo no Jii-san to Gekiuma Ryouri,2006-12-24,Canonico
320,95,1,320,Tsui ni Zen'in Shoukin Kubi! 6-okugoe no Ichimi!,2006-12-31,Filler
321,95,1,321,Umi o Nozomu Hyakujuu no Ou! Yume no Fune Doudou Kansei!,2007-01-07,Canonico
322,95,1,322,Saraba Itoshiki Kobun-tachi! Franky Tatsu,2007-01-14,Canonico
323,95,1,323,Shukkou Mizu no Miyako! Otoko Usopp Kettou no Kejime,2007-01-21,Canonico
324,95,1,324,Meguru Tehaisho! Kokyou wa Odoru Fune wa Susumu!,2007-01-28,Canonico
325,95,1,325,Saikyou no Nouryoku! Ace o Osou Kurohige no Yami,2007-02-04,Canonico
326,96,1,326,Nazo no Kaizoku Goikkou! Sunny-gou to Kiken na Wana,2007-10-14,Filler
327,96,1,327,Sunny-gou Pinch! Unare Chousoku no Himitsu Mecha,2007-10-21,Filler
328,96,1,328,Shinsekai ni Shizumu Yume! Shitsui no Kaizoku Puzzle,2007-10-28,Filler
329,96,1,329,Osoikuru Shikaku-tachi! Hyoujou Dai Battle Kaishi,2007-11-04,Filler
330,96,1,330,Dai Kusen Mugiwara Ichimi! Hata ni Kakeru Kaizoku Tamashii,2007-11-11,Filler
331,96,1,331,Atsukurushisa Zenkai! Semaru Futago no Jiryoku Power,2007-11-18,Filler
332,96,1,332,Dai Konran no Yakata! Ikaru Don to Toraware no Ichimi,2007-11-25,Filler
333,96,1,333,Fushichou Futatabi! Tomo ni Chikau Kaizokuki no Yume,2007-12-02,Filler
334,96,1,334,Atsu Atsu Choukessen! Luffy VS Shakunetsu no Don,2007-12-09,Filler
335,96,1,335,Shin Sekai de Matsu! Isamashiki Kaizoku to no Wakare,2007-12-16,Filler
336,97,1,336,Shutsudou Chopperman! Mamore Nagisa no TV-kyoku,2007-12-23,Filler
337,5,1,337,Ma no Umi Totsunyuu! Kiri ni Ukabu Nazo no Gaikotsu,2007-12-30,Canonico
338,5,1,338,Hito ni Aeta Yorokobi! Gaikotsu Shinshi no Shoutai,2008-01-06,Canonico
339,5,1,339,Kai Genshou Zokuzoku! Thriller Bark Jouriku,2008-01-13,Canonico
340,5,1,340,Tensai to Yobareta Otoko! Hogback Arawaru!,2008-01-20,Canonico
341,5,1,341,Nami Dai Pinch! Zombie Yashiki to Toumei Ningen,2008-01-27,Canonico
342,5,1,342,Zombie no Nazo! Akumu no Hogback Kenkyuujo,2008-02-03,Canonico
343,5,1,343,Sono Na wa Moriah! Kage o Nigiru Dai Kaizoku no Wana,2008-02-10,Canonico
344,5,1,344,Zombie Song no Kyouen! Youchi no Kane wa Yami no Oto,2008-02-17,Canonico
345,5,1,345,Doubutsu Ippai? Perona no Wonder Garden,2008-02-24,Canonico
346,5,1,346,Kieru Mugiwara Ichimi! Arawareta Nazo no Kenshi!,2008-03-02,Canonico
347,5,1,347,Nokoru Kishidou! Nami o Mamoru Uragiri Zombie,2008-03-09,Canonico
348,5,1,348,Sora kara Sanjou! Kenkyou Hanauta wa Ano Otoko!,2008-03-16,Filler
349,5,1,349,Luffy Kinkyuujitai! Saikyou no Kage no Ikisaki,2008-03-23,Canonico
350,5,1,350,Majin to Yobareta Senshi!! Oz Fukkatsu no Toki,2008-03-30,Canonico
351,5,1,351,500-nenburi no Mezame!! Oars Kaigan!!,2008-04-06,Filler
352,5,1,352,Shinnen no Inochigoi!! Afro o Mamoru Brook,2008-04-13,Canonico
353,5,1,353,Otoko no Chikai wa Shinazu!! Tooi Sora de Matsu Tomo e,2008-04-20,Canonico
354,5,1,354,Kanarazu Ai ni Iku!! Brook to Yakusoku no Misaki,2008-04-27,Canonico
355,5,1,355,Meshi to Nami to Kage!! Luffy Ikari no Daihangeki,2008-05-04,Canonico
356,5,1,356,Usopp Saikyou? Negative wa Makasetoke,2008-05-11,Canonico
357,5,1,357,General Zombie Shunsatsu!! Oars wa Bouken Kibun!!,2008-05-18,Canonico
358,5,1,358,Honoo no Knight Sanji!! Keritsubuse Itsuwari no Kyoshiki,2008-05-25,Canonico
359,5,1,359,Suke Suke no Innen? Ubawareta Sanji no Yume,2008-06-01,Canonico
360,5,1,360,Tasukete Hero!? Teki wa Fujimi no Princess,2008-06-08,Canonico
361,5,1,361,Perona Kyoufu!? Uso no U wa Usopp no U,2008-06-15,Canonico
362,5,1,362,Yane ni Mau Zangeki!! Kecchaku Zoro Tai Ryuuma,2008-06-22,Canonico
363,5,1,363,Chopper Gekido!! Hogback Ma no Ijutsu,2008-06-29,Canonico
364,5,1,364,Oz Hoeru!! Detekoi Mugiwara no Ichimi,2008-07-06,Canonico
365,5,1,365,Teki wa Luffy!! Saikyou Zombie Tai Mugiwara no Ichimi,2008-07-13,Canonico
366,5,1,366,Taorero Absalom!! Nami Yuujou no Raigeki!!,2008-07-20,Canonico
367,5,1,367,Ubae Down!! Hissatsu Mugiwara Docking?,2008-07-27,Canonico
368,5,1,368,Ashioto Naki Shuurai!! Nazo no Boumonsha: Boukun Kuma,2008-08-03,Canonico
369,5,1,369,Oars Plus Moriah: Chikara to Zunou no Saikyou Gattai,2008-08-10,Canonico
370,5,1,370,Gyakuten e no Hisaku: Nightmare Luffy Kenzan,2008-08-17,Canonico
371,5,1,371,"Kaimetsu, Mugiwara Ichimi: Kagekage no Chikara Zenkai",2008-08-24,Canonico
372,5,1,372,Chouzetsu Battle Start! Luffy vs Luffy,2008-08-31,Canonico
373,5,1,373,"Kecchaku Semaru! Tatakikome, Todome no Ichigeki",2008-09-07,Canonico
374,5,1,374,Karada ga Kieru! Akumu no Shima ni Sasu Asahi!,2008-09-14,Canonico
375,5,1,375,Owaranai Kiki! Mugiwara Ichimi Massatsu Shirei,2008-09-21,Canonico
376,5,1,376,Subete o Hajiku: Kuma no Nikyunikyu no Chikara,2008-09-28,Canonico
377,5,1,377,Nakama no Itami wa Waga Itami: Zoro Kesshi no Tatakai,2008-10-05,Canonico
378,5,1,378,Tooi Hi no Yakusoku: Kaizoku no Uta to Chiisana Kujira,2008-10-12,Canonico
379,5,1,379,Brook no Kako: Youki na Nakama Kanashiki Wakare,2008-10-19,Filler
380,5,1,380,Binks no Sake: Kako to Genzai o Tsunagu Uta,2008-10-26,Canonico
381,5,1,381,Arata na Nakama! Ongakuka Hanauta no Brook,2008-11-02,Canonico
382,98,1,382,Noronoro no Kyoui: Gingitsune no Foxy Futatabi,2008-11-09,Canonico
383,98,1,383,Otakara Daisoudatsusen! Houkai! Spa Island Gou,2008-11-16,Canonico
384,98,1,384,Brook's Hard Struggle the Difficult Path to Becoming a True Crewmate?,2008-11-23,Canonico
385,98,1,385,Halfway Through the Grand Line Arrival! The Red Line,2009-01-18,Canonico
386,98,1,386,Hatred of the Straw Hat Crew Enter Iron Mask Duval,2009-01-25,Filler
387,98,1,387,The Fated Reunion! Save the Imprisoned Fishman,2009-02-01,Canonico
388,98,1,388,Tragedy! The Truth of the Unmasked Duval,2009-02-08,Canonico
389,98,1,389,Explosion! The Sunny's Super Secret Weapon Gaon Cannon,2009-02-15,Canonico
390,98,1,390,Gyojin-tou o Mezashite Jouriku: Sabaody Shotou,2009-02-22,Canonico
391,98,1,391,Bougyaku! Sabaody no Shihaisha Tenryuubito,2009-03-01,Filler
392,98,1,392,Arata na Rival Shuuketsu! 11-nin no Choushinsei,2009-03-08,Canonico
393,98,1,393,Hyouteki wa Camie!! Semaru Hitosaraiya no Mashu,2009-03-15,Canonico
394,98,1,394,Camie o Sukue: Shotou ni Nokoru Ankoku no Rekishi,2009-03-22,Canonico
395,98,1,395,Time Limit: Human Auction Kaimaku,2009-03-29,Canonico
396,98,1,396,Tekken Sakuretsu! Auction wo Buttsubuse,2009-04-05,Canonico
397,98,1,397,Dai Panic! Auction Kaijou no Shitou,2009-04-12,Filler
398,98,1,398,Taishou Kizaru Ugoku! Souzen Sabaody Shotou,2009-04-19,Canonico
399,98,1,399,Houimou o Toppa Seyo! Kaigun Tai Sannin no Senchou,2009-04-26,Canonico
400,98,1,400,Roger to Rayleigh: Kaizoku Ou to Sono Migiude,2009-05-03,Canonico
401,98,1,401,Kaihi Fukanou!? Taishou Kizaru no Kousoku no Keri,2009-05-10,Canonico
402,98,1,402,Attouteki! Kaigun no Sentou Heiki Pacifista,2009-05-17,Canonico
403,98,1,403,Saranaru Kyouteki Arawaru! Masakari Katsuida Sentoumaru,2009-05-24,Filler
404,98,1,404,Taishou Kizaru no Moukou: Mugiwara Ichimi Zettaizetsumei!,2009-05-31,Canonico
405,98,1,405,Kiesareta Nakama-tachi: Mugiwara Ichimi Saigo no Hi,2009-06-07,Canonico
406,99,1,406,Jidaigeki Tokubetsu-hen: Luffy-Oyabun Futatabi Kenzan,2009-06-14,Filler
407,99,1,407,Jidaigeki Tokubetsu-hen: Yabure! Thriller Shoukai no Wana,2009-06-21,Filler
408,100,1,408,Jouriku! Danshi Kinsei no Shima Amazon Lily,2009-06-28,Canonico
409,100,1,409,Isoge! Nakama-tachi no Moto e: Nyougashima no Bouken,2009-07-05,Canonico
410,100,1,410,Minna Meromero! Kaizoku Jotei Hancock,2009-07-12,Canonico
411,100,1,411,Senaka ni Kakusareta Himitsu: Souguu Luffy to Hebihime,2009-07-19,Canonico
412,100,1,412,Hijou no Sabaki! Ishi ni Sareta Margaret!!,2009-07-26,Canonico
413,100,1,413,Luffy Daikusen! Hebi Shimai no Haki no Chikara!!,2009-08-02,Canonico
414,100,1,414,Nouryoku Zenkai Battle!! Gomugomu Tai Hebihebi,2009-08-09,Canonico
415,100,1,415,Hancock no Kokuhaku: Shimai no Imawashiki Kako,2009-08-16,Canonico
416,100,1,416,Ace o Sukue! Arata na Mokutekichi wa Daikangoku,2009-08-23,Canonico
417,100,1,417,Koi wa Hurricane! Meromero Hancock,2009-08-30,Canonico
418,100,1,418,Nakama-tachi no Yukue: Tenkou no Kagaku to Karakurishima,2009-09-06,Canonico
419,100,1,419,Nakama-tachi no Yukue: Kyoudori no Shima to Momoiro no Rakuen!,2009-09-13,Canonico
420,100,1,420,Nakama-tachi no Yukue: Shima wo Tsunagu Hashi to Shokujin Shokubutsu,2009-09-20,Canonico
421,100,1,421,Nakama-tachi no Yukue: Negative Princess to Akuma Ou,2009-09-27,Canonico
422,101,1,422,Kesshi no Sennyuu! Kaitei Kangoku Impel Down Sennyuu!,2009-10-04,Canonico
423,101,1,423,Jigoku de Saikai!? Bara Bara no Mi no Jitsuryokusha!,2009-10-11,Canonico
424,101,1,424,Yabure! Guren Jigoku: Buggy no Dohade Daisakusen,2009-10-18,Canonico
425,101,1,425,Kangoku Saikyou no Otoko! Doku Ningen Magellan Toujou,2009-10-25,Canonico
426,101,1,426,Eiga Rendou Special: Ugokidasu Kinjishi no Yabou,2009-11-01,Filler
427,101,1,427,Eiga Rendou Special: Nerawareta Little East Blue,2009-11-08,Canonico
428,101,1,428,Eiga Rendou Special: Amigo Kaizokudan no Moukou,2009-11-15,Filler
429,101,1,429,Eiga Rendou Special: Kessen! Luffy Tai Largo,2009-11-22,Canonico
430,101,1,430,Toraware no Ouka Shichibukai! Kaikyou no Jinbei,2009-11-29,Canonico
431,101,1,431,Roubanchou Saldeath no Wana: Level 3 Kiga Jigoku,2009-12-06,Filler
432,101,1,432,Tokihanatareta Swan! Saikai! Bon Clay,2009-12-13,Canonico
433,101,1,433,Shochou Magellan Ugoku: Kansei! Mugiwara Houimou,2009-12-20,Canonico
434,101,1,434,Zensenryoku Shuuketsu! Level 4: Shounetsu Jigoku no Kessen,2009-12-27,Canonico
435,101,1,435,Magellan Tsuyoshi! Bon Clay Tekizen Toubou,2010-01-03,Canonico
436,101,1,436,Shiyuu Kessu! Sutemi no Luffy Saigo no Ichigeki,2010-01-10,Canonico
437,101,1,437,Dachi dakara: Bon Clay Kesshi no Kyuushutsugyou,2010-01-17,Canonico
438,101,1,438,Jigoku ni Rakuen! Impel Down Level Go ten Go,2010-01-24,Canonico
439,101,1,439,Luffy Chiryou Kaishi! Iwa-san Kiseki no Chikara,2010-01-31,Canonico
440,101,1,440,Kiseki wo Shinjite! Bon Clay Tamashii no Seien,2010-02-07,Canonico
441,101,1,441,Luffy Fukkatsu! Iwa-san Datsugoku Keikaku Shidou!!,2010-02-14,Canonico
442,101,1,442,Ace Gosou Kaishi: Saikasou Level 6 Koubou,2010-02-21,Canonico
443,101,1,443,Saikyou Team Kessei: Shinkan! Impel Down,2010-02-28,Canonico
444,101,1,444,Saranaru Konran! Kurohige Teach Shuurai!,2010-03-07,Canonico
445,101,1,445,Kiken na Deai! Kurohige to Ame no Shiryuu,2010-03-14,Canonico
446,101,1,446,Iji demo Taorenu! Honki no Hannyabal,2010-03-21,Canonico
447,101,1,447,Ikari no Jet Pistol: Luffy vs Kurohige,2010-03-28,Canonico
448,101,1,448,Magellan wo Tomero! Ivan-san Ougi Sakuretsu,2010-04-04,Canonico
449,101,1,449,Magellan no Kisaku! Habamareta Datsugoku Sakusen,2010-04-11,Canonico
450,101,1,450,Datsugoku Team Zettaizetsumei: Kinjite 'Venom Demon',2010-04-18,Canonico
451,101,1,451,Okose Saigo no Kiseki: Seigi no Mon wo Toppaseyo,2010-04-25,Canonico
452,101,1,452,Mezase Kaigun Honbu: Ace Kyuushutsu e no Funade,2010-05-02,Filler
453,101,1,453,Nakama-tachi no Yukue: Weatheria Report to Cyborg Animal,2010-05-09,Canonico
454,101,1,454,Nakama-tachi no Yukue: Kyochou no Hina to Momoiro no Taiketsu,2010-05-16,Canonico
455,101,1,455,Nakama-tachi no Yukue: Kakumeigun to Boushoku no Mori no Wana!,2010-05-23,Canonico
456,101,1,456,Nakama-tachi no Yukue: Kyodai na Bohyou to Pantsu no On,2010-05-30,Canonico
457,101,1,457,Marineford Chokuzen Kaisou Special: Kyoudai no Chikai!,2010-06-06,Canonico
458,101,1,458,Marineford Chokuzen Kaisou Special: Shuuketsu! San Taishou,2010-06-13,Canonico
459,6,1,459,Kessen no Toki Semaru! Kaigun Saikyou no Fujin Kansei!,2010-06-20,Canonico
460,6,1,460,Kyodai Kantai Arawaru: Shuurai! Shirohige Kaizoku-dan,2010-06-27,Canonico
461,6,1,461,Kessen no Makuake! Ace to Shirohige no Kako,2010-07-04,Canonico
462,6,1,462,Sekai wo Horobosu Chikara! Gura Gura no Mi no Nouryoku,2010-07-11,Canonico
463,6,1,463,Subete wo Yakitsukusu!! Taishou Akainu no Chikara!,2010-07-18,Canonico
464,6,1,464,Majin no Shison! Little Oars Jr. Bakushin!,2010-07-25,Canonico
465,6,1,465,Shousha dake ga Seigi: Hatsudou! Sengoku no Sakusen,2010-08-01,Canonico
466,6,1,466,Mugiwara Team Touchaku: Fuuunkyuu wo Tsugeru Senjou,2010-08-08,Canonico
467,6,1,467,Shindemo Tasukeru: Luffy VS Kaigun Battle Starts,2010-08-15,Canonico
468,6,1,468,Gekisen no Renzoku! Nouryokusha Gundan VS Nouryokusha Gundan,2010-08-22,Canonico
469,6,1,469,Kuma ni Okita Ihen Iva-san Ikari no Ichigeki,2010-08-29,Canonico
470,6,1,470,Kengou Mihawk: Luffy ni Semaru Kokutou no Zangeki,2010-09-05,Canonico
471,6,1,471,Senmetsu Sakusen Shidou: Pacifista Gundan no Iryoku,2010-09-12,Canonico
472,6,1,472,Akainu no Bouryaku! Otoshiirerareta Shirohige,2010-09-19,Canonico
473,6,1,473,Houi Sakusen Sadou! Shirohige Kaizoku-dan Zettaizetsumei!!,2010-09-26,Canonico
474,6,1,474,Shokei Shikkou Meirei Kudaru: Houiheki wo Toppaseyo!,2010-10-03,Canonico
475,6,1,475,Saishuu Kyokumen Totsunyuu! Shirohige Kishikaisei no Itte,2010-10-10,Canonico
476,6,1,476,Luffy Chikaratsuku! Oris Hiroba no Souryokusen!!,2010-10-17,Canonico
477,6,1,477,Inochi wo Kezuru Chikara: Tenshon Hormone Futatabi,2010-10-24,Canonico
478,6,1,478,Yakusoku no Tame ni!! Gekitotsu! Luffy to Coby,2010-10-31,Canonico
479,6,1,479,Shokeidai Mokuzen! Hirakareta Ace e no Michi!!,2010-11-07,Canonico
480,6,1,480,Sorezore no Eranda Michi: Luffy vs Garp!,2010-11-14,Canonico
481,6,1,481,Ace Kyuushutsu! Shirohige Saigo no Senchou Meirei!,2010-11-21,Canonico
482,6,1,482,Hi wo mo Yakitsukusu Chikara: Akainu Hijou no Tsuigeki,2010-11-28,Canonico
483,6,1,483,Kotae wo Sagashite: Hiken no Ace Senjou ni Shisu,2010-12-05,Filler
484,6,1,484,Kaigun Honbu Houkai! Shirohige Kotobanaki Ikari!,2010-12-12,Canonico
485,6,1,485,Kejime wo Tsukeru: Shirohige VS Kurohige Kaizoku-dan,2010-12-19,Canonico
486,6,1,486,Show no Kaimaku: Akasareta Kurohige no Takurami,2010-12-26,Canonico
487,6,1,487,Akainu no Shuunen! Luffy wo Osou Maguma no Kobushi,2011-01-02,Canonico
488,6,1,488,Hisshi no Sakebi: Unmei o Kaeru Yuuki Aru Suubyou,2011-01-09,Canonico
489,6,1,489,Shanks Kenzan! Choujou Sensou Tsui ni Shuuketsu,2011-01-16,Canonico
490,6,1,490,Gunyuukakkyosu! Atarashii Jidai no Hajimari!,2011-01-23,Canonico
491,6,1,491,Nyougashima Jouriku: Luffy o Semeru Kakoku na Genjitsu,2011-01-30,Canonico
492,6,1,492,"Saikyou Tag! Funtou, Luffy to Toriko!",2011-02-06,Canonico
493,6,1,493,Luffy to Ace: Kyoudai no Deai no Monogatari!,2011-02-13,Canonico
494,6,1,494,Sabo Toujou! Gray Terminal no Shounen,2011-02-20,Canonico
495,6,1,495,Ore wa Nigenai: Ace Kesshi no Kyuushutsu Sakusen,2011-02-27,Canonico
496,6,1,496,Itsuka Umi e! Sannin no Akudou Chikai no Sakazuki!,2011-03-06,Canonico
497,6,1,497,Dadan Ikka to no Wakare!? Kansei! Himitsu Kichi,2011-03-13,Filler
498,6,1,498,Luffy Deshiiri!? Kaizoku Ou to Tatakatta Otoko!,2011-03-20,Canonico
499,6,1,499,Ootora to no Kessen! Senchou ni Naru no wa Dare Da!,2011-03-27,Canonico
500,6,1,500,Ubawareta Jiyuu! Sankyoudai ni Semaru Kizoku no Wana,2011-04-03,Canonico
501,6,1,501,Hanatareta Honoo: Gray Terminal no Kiki,2011-04-10,Canonico
502,6,1,502,Jiyuu wa Doko ni Aru? Shounen no Kanashiki Funade,2011-04-17,Canonico
503,6,1,503,Yoroshiku Tanomu! Kyoudai kara Todoita Tegami!,2011-04-24,Canonico
504,6,1,504,Yakusoku o Hatasu Tame: Sorezore no Tabidachi!,2011-05-01,Canonico
505,6,1,505,Aitsura ni Aitee! Luffy Namida no Sakebi,2011-05-08,Canonico
506,6,1,506,Mugiwara no Ichimi Gekishin! Motarasareta Kyouhou,2011-05-15,Canonico
507,6,1,507,Meiou Rayleigh to no Saikai: Luffy Ketsudan no Toki,2011-05-22,Canonico
508,6,1,508,Senchou no Moto e: Sorajima no Datsugoku to Fuyujima no Jiken,2011-05-29,Canonico
509,6,1,509,Sesshoku! Daikengou Mihawk: Zoro Iji no Shitou,2011-06-05,Canonico
510,6,1,510,Sanji no Junan: Oukoku e to Kikan Shita Joou!,2011-06-12,Canonico
511,6,1,511,Masaka no Saijouriku! Luffy Marineford e!,2011-06-19,Canonico
512,6,1,512,Nakama ni Todoke: Kakemeguru Dai News!,2011-06-26,Canonico
513,6,1,513,Ugokidasu Kaizoku-tachi! Kyoutendouchi no Shinsekai,2011-07-03,Canonico
514,6,1,514,Jigoku o Ikinuke: Sanji Otoko o Kaketa Shoubu,2011-07-10,Canonico
515,6,1,515,Madamada Tsuyoku Naru! Zoro Senchou e no Chikai,2011-07-17,Canonico
516,6,1,516,Luffy Shugyou Kaishi: 2-nengo ni Yakusoku no Basho de,2011-07-24,Canonico
517,7,1,517,Shinshou Kaimaku: Saishuuketsu! Mugiwara no Ichimi,2011-10-02,Canonico
518,7,1,518,Isshokusokuhatsu! Luffy Tai Nise Luffy,2011-10-09,Canonico
519,7,1,519,Kaigun Shutsudou: Nerawareta Mugiwara no Ichimi,2011-10-16,Canonico
520,7,1,520,Oomono Shuuketsu: Nise Mugiwara Ichimi no Kyoui,2011-10-23,Canonico
521,7,1,521,Sentou Kaishi! Misero Shugyou no Seika!,2011-10-30,Canonico
522,7,1,522,Zen'in Shuugou: Luffy Shinsekai e no Funade,2011-11-06,Canonico
523,7,1,523,Kyougaku no Shinjitsu: Sunny-gou o Mamotta Otoko,2011-11-13,Canonico
524,7,1,524,Kaichuu no Shitou: Arawareta Oounabara no Akuma,2011-11-20,Filler
525,7,1,525,Shinkai de Sounan: Hagureta Mugiwara no Ichimi,2011-11-27,Canonico
526,7,1,526,Kaitei Kazan Funka! Nagasarete Gyojintou,2011-12-04,Canonico
527,7,1,527,Gyojintou Jouriku: Uruwashiki Ningyo-tachi,2011-12-11,Canonico
528,7,1,528,Koufun Bakuhatsu! Sanji Seimei no Kiki!,2011-12-18,Canonico
529,7,1,529,Gyojintou Metsubou!? Sharley no Yogen,2011-12-25,Canonico
530,7,1,530,Gyojintou no Ou: Kaishin Neptune!,2012-01-01,Canonico
531,7,1,531,Ryuuguujou! Tasuketa Same ni Tsurerarete,2012-01-08,Canonico
532,7,1,532,Yowamushi de Nakimushi! Koukakutou no Ningyo Hime,2012-01-15,Canonico
533,7,1,533,Kinkyuu Jitai Hassei: Senkyo Sareta Ryuuguujou,2012-01-22,Canonico
534,7,1,534,Ryuuguujou Gekishin! Shirahoshi Yuukai Jiken,2012-01-29,Canonico
535,7,1,535,Hody Shuurai: Fukushuu Keikaku no Hajimari,2012-02-05,Filler
536,7,1,536,Ryuuguujou no Kessen! Zoro Tai Hody,2012-02-12,Canonico
537,7,1,537,Shirahoshi o Mamore: Decken no Tsuigeki,2012-02-19,Canonico
538,7,1,538,Ichimi Haiboku!? Hody Ryuuguujou Seiatsu,2012-02-26,Canonico
539,7,1,539,Yomigaeru Innen! Nami to Gyojin Kaizokudan!,2012-03-04,Canonico
540,7,1,540,Dorei Kaihou no Eiyuu: Boukenka Tiger,2012-03-11,Filler
541,7,1,541,Kizaru Toujou! Tiger o Nerau Wana!,2012-03-18,Canonico
542,7,1,542,Team Kessei! Chopper o Sukue,2012-03-25,Canonico
543,7,1,543,Eiyuu no Saigo: Tiger Shougeki no Shinjitsu,2012-04-01,Canonico
544,7,1,544,Kaizokudan Bunretsu: Jinbe Tai Arlong,2012-04-08,Canonico
545,7,1,545,Yureru Gyojintou! Hyouchaku Shita Tenryuubito,2012-04-15,Canonico
546,7,1,546,Totsuzen no Higeki! Mirai o Tozasu Kyoudan,2012-04-22,Canonico
547,7,1,547,Futatabi Genzai e! Ugokidasu Hody,2012-04-29,Canonico
548,7,1,548,Oukoku Gekishin: Neptune Shokei Shirei,2012-05-06,Canonico
549,7,1,549,Shoujita Kiretsu! Luffy Tai Jinbe,2012-05-13,Canonico
550,7,1,550,Hody no Ihen: Kyouyaku no Shin no Chikara!,2012-05-20,Canonico
551,7,1,551,Kessen Hajimaru: Gyoncorde Hiroba!,2012-05-27,Canonico
552,7,1,552,Shougeki no Kokuhaku: Otohime Ansatsu no Shinjitsu,2012-06-03,Canonico
553,7,1,553,Shirahoshi no Namida! Luffy Tsui ni Toujou,2012-06-10,Filler
554,7,1,554,Dai Gekitotsu! Mugiwara Ichimi VS 10 Man no Teki,2012-06-17,Canonico
555,7,1,555,Oowaza Sakuretsu! Zoro Sanji Shutsugeki!,2012-06-24,Canonico
556,7,1,556,Hatsu Hirou! Sunny Gou no Himitsu Heiki!,2012-07-01,Canonico
557,7,1,557,Iron Pirate! Franky Shougun Toujou,2012-07-08,Filler
558,7,1,558,Noah Sekkin! Gyojintou Kaimetsu no Kiki!,2012-07-15,Canonico
559,7,1,559,Isoge Luffy! Shirahoshi Zettaizetsumei,2012-07-22,Canonico
560,7,1,560,Gekitou Kaishi! Luffy Tai Hody!,2012-07-29,Canonico
561,7,1,561,Dairansen! Ichimi Tai Shin Gyojin Kaizokudan!,2012-08-05,Canonico
562,7,1,562,Luffy Haiboku!? Hody Fukushuu no Toki,2012-08-12,Canonico
563,7,1,563,Shougeki no Jijitsu! Hody no Shoutai!,2012-08-19,Canonico
564,7,1,564,Zero ni! Luffy e no Atsuki Negai!,2012-08-26,Canonico
565,7,1,565,Luffy Konshin no Ichigeki! Red Hawk Sakuretsu,2012-09-02,Canonico
566,7,1,566,Tsui ni Kecchaku! Hody Saishuu Kessen,2012-09-09,Canonico
567,7,1,567,Tomare Noah! Kesshi no Elephant Gatling!,2012-09-16,Canonico
568,7,1,568,Mirai e! Taiyou e to Tsuzuku Michi!,2012-09-23,Canonico
569,7,1,569,Akasareta Himitsu: Kodai Heiki no Shinjitsu,2012-09-30,Filler
570,7,1,570,Ichimi Kyougaku! Aratanaru Kaigun Gensui!,2012-10-07,Canonico
571,7,1,571,Okashizuki! Yonkou Big Mom,2012-10-14,Canonico
572,7,1,572,Zento Tanan: Shin Sekai ni Machiukeru Wana,2012-10-21,Canonico
573,7,1,573,Tsui ni Shukkou! Sayonara Gyojin-tou,2012-10-28,Canonico
574,7,1,574,Shin Sekai e! Saikyou no Umi o Mezashite,2012-11-04,Canonico
575,102,1,575,Z no Yabou Hen: Chiisana Kyojin Lily!,2013-01-06,Filler
576,102,1,576,Z no Yabou Hen: Nazo no Saikyou Gundan Toujou!,2013-01-13,Filler
577,102,1,577,Z no Yabou Hen: Kesshi no Dai Dasshutsu Sakusen!,2013-01-20,Filler
578,102,1,578,Z no Yabou Hen: Luffy VS Shuzo!,2013-01-27,Filler
579,103,1,579,Jouriku! Moeru Shima Punk Hazard,2013-02-03,Canonico
580,103,1,580,Shakunetsu no Tatakai! Luffy Tai Kyodai Ryuu!,2013-02-10,Canonico
581,103,1,581,Ichimi Souzen! Shougeki no Kubi dake Samurai Toujou!,2013-02-17,Canonico
582,103,1,582,Kyougaku! Tsui ni Akasareru Shima no Himitsu,2013-02-24,Canonico
583,103,1,583,Kodomo-tachi o Sukue! Ichimi Sentou Kaishi,2013-03-03,Canonico
584,103,1,584,Kenjutsu Shoubu: Brook Tai Nazo no Doutai Samurai,2013-03-10,Canonico
585,103,1,585,Shichibukai! Trafalgar Law,2013-03-17,Canonico
586,103,1,586,Dai Pinch: Luffy Gokkan no Mizuumi ni Shizumu,2013-03-24,Canonico
587,103,1,587,Gekitotsu! Law VS Smoker Chuujou,2013-03-31,Canonico
588,103,1,588,2 Nenburi no Saikai! Luffy to Law,2013-04-07,Canonico
589,103,1,589,Sekai Saiaku Kyoufu no Kagakusha Caesar,2013-04-14,Canonico
590,103,1,590,Jijou Saikyou Colabo VS Umi no Taishokukan,2013-04-21,Filler
591,103,1,591,Chopper Gekido Master Hidounaru Jikken,2013-04-28,Canonico
592,103,1,592,Ichimi Massatsu! Densetsu no Koroshiya Raishuu!,2013-05-05,Canonico
593,103,1,593,Nami o Sukue! Luffy Yukiyama no Tatakai,2013-05-12,Canonico
594,103,1,594,Kessei! Luffy-Law Kaizoku Doumei!,2013-05-19,Canonico
595,103,1,595,Master o Toraero: Kaizoku Doumei Sakusen Kaishi!,2013-05-26,Canonico
596,103,1,596,Zenmetsu no Kiki: Shi no Monster Hirai,2013-06-02,Canonico
597,103,1,597,Dai-Gekisen: Caesar Shin no Nouryoku Hatsudou!,2013-06-09,Canonico
598,103,1,598,Honoo Kirisaku Samurai! Kitsunebi no Kin'emon!,2013-06-16,Canonico
599,103,1,599,Shougeki! Nazo no Otoko Vergo no Shoutai!,2013-06-23,Canonico
600,103,1,600,Kodomo-tachi o Mamore! Semaru Master no Ma no Te,2013-06-30,Canonico
601,103,1,601,Shin Sekai Gekishin: Caesar Akumu no Jikken,2013-07-07,Canonico
602,103,1,602,Shijou Saiaku no Satsuriku Heiki! Shinokuni,2013-07-14,Canonico
603,103,1,603,Hangeki Kaishi! Luffy-Law Daidasshutsu,2013-07-21,Canonico
604,103,1,604,Mezase R-tou! Kaizoku Doumei Kaishingeki!,2013-07-28,Canonico
605,103,1,605,Tashigi no Namida: G-5 Kesshi no Toppa Sakusen,2013-08-04,Canonico
606,103,1,606,Uragiri no Chuujou! Kichiku no Vergo,2013-08-11,Canonico
607,103,1,607,Hakunetsu no Gekisen: Luffy VS Caesar,2013-08-18,Canonico
608,103,1,608,Yami no Kuromaku! Doflamingo Ugoku!,2013-08-25,Canonico
609,103,1,609,Luffy Toushi!? Kyoufu no Yukionna Monet!,2013-09-01,Canonico
610,103,1,610,Butsukaru Kobushi! Futari no Chuujou no Tatakai,2013-09-08,Canonico
611,103,1,611,Chiisana Dragon! Momonosuke Arawaru,2013-09-15,Canonico
612,103,1,612,Fubuki no Shitou: Mugiwara no Ichimi Tai Yukionna,2013-09-22,Canonico
613,103,1,613,Ougi Sakuretsu! Zoro Saikyou no Ittou-ryuu!,2013-09-29,Canonico
614,103,1,614,Tomodachi o Mamoru! Mocha Inochi-gake no Tousou,2013-10-06,Canonico
615,103,1,615,Chahige Hitsuu! Luffy Ikari no Ichigeki,2013-10-13,Filler
616,103,1,616,Shougeki no Kecchaku! Smoker Tai Vergo!,2013-10-20,Canonico
617,103,1,617,Caesar Gekiha! Saikyou no Grizzly Magnum,2013-10-27,Canonico
618,103,1,618,Shuurai! Dressrosa kara no Shikaku,2013-11-03,Canonico
619,103,1,619,Ooabare! Muteki no Franky Shougun,2013-11-10,Canonico
620,103,1,620,Zettai Zetsumei! Punk Hazard Dai-Bakuhatsu,2013-11-17,Canonico
621,103,1,621,Caesar o Hokaku-seyo - General Canon Sakuretsu,2013-11-24,Filler
622,103,1,622,Kandou no Saikai! Momonosuke to Kin'emon,2013-12-01,Canonico
623,103,1,623,Sekibetsu no Toki - Punk Hazard Shukkou!,2013-12-08,Canonico
624,103,1,624,G-5 Kaimetsu! Doflamingo Kyuushuu!,2013-12-15,Canonico
625,103,1,625,Kinpaku! Aokiji tai Doflamingo,2013-12-22,Canonico
626,103,1,626,Kieta Caesar! Kaizoku Doumei Shutsugeki,2013-12-29,Canonico
627,103,1,627,Luffy Umi ni Shisu!? Kaizoku Doumei Houkai,2014-01-05,Canonico
628,103,1,628,Daigyakuten! Sakuretsu Luffy Ikari no Tekken,2014-01-12,Canonico
629,8,1,629,Gekishin! Shinsekai Ugokasu Dai News,2014-01-19,Canonico
630,8,1,630,Bouken! Ai to Jounetsu no Kuni Dressrosa,2014-01-26,Canonico
631,8,1,631,Nekkyou Uzumaku: Corrida Colosseum,2014-02-02,Canonico
632,8,1,632,Kiken na Koi: Odoriko Violet,2014-02-09,Canonico
633,8,1,633,Saikyou no Mumei Senshi! Lucy Toujou,2014-02-16,Canonico
634,8,1,634,Kaizoku Kikoushi Cavendish,2014-02-23,Canonico
635,8,1,635,Unmei no Saikai: Hyena no Bellamy,2014-03-02,Canonico
636,8,1,636,Choushinsei! Hitokui no Bartolomeo,2014-03-09,Canonico
637,8,1,637,Gun'yuu Kakkyo! Hakunetsu no B Block!,2014-03-16,Filler
638,8,1,638,Ichigeki Hissatsu! Kyoui no King Punch,2014-03-23,Canonico
639,8,1,639,Tougyo Shuurai! Shi no Tekkyou o Toppa Seyo,2014-03-30,Canonico
640,8,1,640,Bouken! Yousei no Shima Green Bit,2014-04-06,Canonico
641,8,1,641,Shirarezaru Sekai Tontatta Oukoku,2014-04-13,Canonico
642,8,1,642,Seiki no Bouryaku: Doflamingo Ugoku,2014-04-20,Canonico
643,8,1,643,Tenchi Yurugasu! Taishou Fujitora no Jitsuryoku,2014-04-27,Filler
644,8,1,644,Ikari no Ichigeki! Kyojin vs Lucy,2014-05-04,Canonico
645,8,1,645,Hakai-hou Sakuretsu! Lucy Kikiippatsu,2014-05-11,Canonico
646,8,1,646,Densetsu no Kaizoku - Don Chinjao!,2014-05-18,Canonico
647,8,1,647,Hikari to Kage - Dressrosa ni Hisomu Yami!,2014-05-25,Canonico
648,8,1,648,Shutsugeki - Densetsu no Hero Usoland,2014-06-01,Canonico
649,8,1,649,Gekisen Kecchaku! Lucy VS Chinjao!,2014-06-08,Canonico
650,8,1,650,Luffy to Shukumei no Ken Toushi Rebecca,2014-06-15,Filler
651,8,1,651,Mamorinuku! Rebecca to Omocha no Heitai,2014-06-22,Canonico
652,8,1,652,Saigo no Chou Gekisen Ku - D Block Kaisen,2014-06-29,Canonico
653,8,1,653,Kessen! Joura vs Mugiwara no Ichimi,2014-07-06,Canonico
654,8,1,654,Yoshiken! Hakuba no Cavendish,2014-07-13,Canonico
655,8,1,655,Dai Kessen! Sanji VS Doflamingo,2014-07-20,Canonico
656,8,1,656,Rebecca no Shi no Ken! Haisui no Kenbu,2014-07-27,Canonico
657,8,1,657,Saikyou no Senshi! Logan vs Rebecca,2014-08-03,Canonico
658,8,1,658,Shougeki! Omocha no Heitai no Shoutai!,2014-08-10,Canonico
659,8,1,659,Senritsu no Kako! Dressrosa no Himitsu,2014-08-17,Canonico
660,8,1,660,Akumu! Dressrosa Higeki no Ichiya,2014-08-24,Canonico
661,8,1,661,Shichibukai Taiketsu Law VS Doflamingo,2014-08-31,Canonico
662,8,1,662,Ryouyuu Aimamieru! Mugiwara to Ten Yasha,2014-09-07,Canonico
663,8,1,663,Luffy Kyougaku: Ace no Ishi o Tsugu Otoko,2014-09-14,Canonico
664,8,1,664,SOP Sakusen Kaishi: Usoland Totsugeki,2014-09-21,Canonico
665,8,1,665,Atsuki Omoi - Rebecca vs. Suleiman,2014-09-28,Canonico
666,8,1,666,Shousha Kettei!? D Block Shougeki no Ketsumatsu,2014-10-05,Canonico
667,8,1,667,Taishou no Ketsudan - Fujitora vs. Doflamingo,2014-10-12,Canonico
668,8,1,668,Kesshou Kaishi: Eiyuu Diamante Toujou,2014-10-19,Canonico
669,8,1,669,Ugoku Shiro! Saikou Kanbu Pica Shutsugen,2014-10-26,Filler
670,8,1,670,Ryuu no Tsume Sakuretsu! Lucy Kyoui no Ichigeki!,2014-11-02,Canonico
671,8,1,671,Tatou Sugar: Kodomo no Heitai Totsugeki!,2014-11-09,Canonico
672,8,1,672,Saigo no Hikari: Warera ga Taichou no Himitsu!,2014-11-16,Canonico
673,8,1,673,Panku Ningen: Gladius Dai Bakuhatsu!,2014-11-23,Canonico
674,8,1,674,Usotsuki Usoland Tousouchuu!,2014-11-30,Canonico
675,8,1,675,Unmei no Deai: Kyros to Riku Ou,2014-12-07,Canonico
676,8,1,676,Sakusen Shippai! Eiyuu Usoland Shisu!?,2014-12-14,Canonico
677,8,1,677,Densetsu Fukkatsu! Kyros Konshin no Ichigeki,2014-12-21,Canonico
678,8,1,678,Kaken Sakuretsu! Fukkatsu Meramera no Mi no Chikara,2014-12-28,Canonico
679,8,1,679,Sassou Toujou: Kakumeigun Sanbou Souchou Sabo!,2015-01-04,Canonico
680,8,1,680,Akuma no Wana: Dressrosa Senmetsu Sakusen,2015-01-11,Canonico
681,8,1,681,Go-oku no Otoko: Nerawareta Usoland!,2015-01-18,Canonico
682,8,1,682,Tekijin Toppa: Luffy Zoro Hangeki Kaishi,2015-01-25,Canonico
683,8,1,683,Daichi Meidou: Hakai Kami Kyoudai Pica Kourin,2015-02-01,Canonico
684,8,1,684,Daishuuketsu! Luffy to Kyouaku Senshi Gundan,2015-02-08,Canonico
685,8,1,685,Kaishingeki! Luffy Gundan vs Pica!,2015-02-15,Canonico
686,8,1,686,Shougeki Kokuhaku! Law Atsuki Tamashii no Chikai!,2015-02-22,Canonico
687,8,1,687,Daigekitotsu! Sanbou Souchou Sabo vs Taishou Fujitora,2015-03-01,Canonico
688,8,1,688,Zettaizetsumei: Wana ni Kakatta Luffy!,2015-03-08,Canonico
689,8,1,689,Daidasshutsu! Luffy Kishikaisei no Elephant Gun,2015-03-15,Canonico
690,8,1,690,Kyoudousensen: Luffy Shouri e no Toppakou,2015-03-22,Canonico
691,8,1,691,Futarime no Samurai: Yuudachi Kanjuurou Toujou,2015-03-29,Canonico
692,8,1,692,Funtou to no Pica: Zoro Ichi Todome no Ichigeki,2015-04-05,Canonico
693,8,1,693,Kobito no Hime: Toraware no Mansherry,2015-04-12,Canonico
694,8,1,694,Fujimi! Kyoufu no Atamawari Ningyou Gundan,2015-04-19,Canonico
695,8,1,695,Inochi Kakete! Luffy wa Shouri no Kirifuda,2015-04-26,Canonico
696,8,1,696,Namida no Saikai: Rebecca to Kyros,2015-05-03,Canonico
697,8,1,697,Ichigeki Hissatsu: Dressrosa o Sukuu Otoko,2015-05-10,Canonico
698,8,1,698,Ikari Bakuhatsu: Luffy Law Saikyou no Hisaku,2015-05-17,Canonico
699,8,1,699,Kedakaki Ichizoku! Doflamingo no Shoutai!,2015-05-24,Canonico
700,8,1,700,Kyuukyoku no Chikara: Op-Op no Jitsu no Himitsu!,2015-05-31,Canonico
701,8,1,701,Kanashiki Kioku: Shiroi Machi no Shounen Law!,2015-06-07,Canonico
702,8,1,702,Tenryuubito! Doffy no Souzetsu Naru Kako,2015-06-14,Canonico
703,8,1,703,Kunan no Michi: Law to Corazon Inochi no Tabi,2015-06-21,Canonico
704,8,1,704,Toki Sameru! Op-Op no Mi o Ubae!,2015-06-28,Canonico
705,8,1,705,Kakugo no Toki: Corazon Wakare no Egao!,2015-07-05,Canonico
706,8,1,706,Yuke Law: Yasashiki Otoko Saigo no Tatakai!,2015-07-12,Canonico
707,8,1,707,Jiyuu e! Law Injection Shot Sakuretsu,2015-07-19,Canonico
708,8,1,708,Atsuki Tatakai: Law vs Doflamingo,2015-07-26,Canonico
709,8,1,709,Kanbu Kessen: Hokori Takaki Hajrudin,2015-08-02,Canonico
710,8,1,710,Ai no Kessen: Shintouryou Sai tai Baby 5,2015-08-09,Canonico
711,8,1,711,Otoko no Iji: Bellamy Saigo no Totsugeki!,2015-08-16,Canonico
712,8,1,712,Shippuudotou: Hakuba tai Dellinger,2015-08-23,Canonico
713,8,1,713,Baribari: Homage Shinken Hatsudou!,2015-08-30,Filler
714,8,1,714,Iyashi no Hime: Mansherry o Sukue!,2015-09-06,Canonico
715,8,1,715,Otoko no Kettou: Senor Ai no Banka,2015-09-13,Canonico
716,8,1,716,Shi no Hoshikuzu: Diamante Moukou no Arashi,2015-09-20,Canonico
717,8,1,717,Trueno Bastardo: Kyros Ikari no Ichigeki,2015-09-27,Canonico
718,8,1,718,Daichi Oudan: Kyozou Pica Kishuu Sakusen!,2015-10-04,Canonico
719,8,1,719,Kuuchuu Kessen: Zoro Shin Hissastsu Ougi Sakuretsu!,2015-10-11,Canonico
720,8,1,720,Abayo! Bellamy Wakare no Ichigeki!,2015-10-18,Canonico
721,8,1,721,Law Shisu: Luffy Fundo no Moukougeki!,2015-10-25,Canonico
722,8,1,722,Shuunen no Yaiba: Gyakushuu no Gamma Knife!,2015-11-01,Canonico
723,8,1,723,Haki Gekitotsu: Luffy tai Doflamingo,2015-11-08,Canonico
724,8,1,724,Kougeki Funou: Trebol Shougeki no Himitsu,2015-11-15,Canonico
725,8,1,725,Ikari Bakuhatsu: Ore ga Zenbu Hikiukeru,2015-11-22,Canonico
726,8,1,726,Gear Fourth! Kyoui no Bounce Man!,2015-11-29,Canonico
727,8,1,727,Daigyakushuu! Doflamingo no Kakusei!,2015-12-06,Canonico
728,8,1,728,Luffy! Konshin no Leo Bazooka,2015-12-13,Canonico
729,8,1,729,Kaen Ryuuou: Luffy no Inochi o Mamorinuke,2015-12-20,Canonico
730,8,1,730,Kiseki no Namida: Mansherry no Tatakai!,2015-12-27,Canonico
731,8,1,731,Inochi no Kagiri: Shi no Tori Kago o Tomero!,2016-01-03,Canonico
732,8,1,732,Sei ka Shi ka: Unmei no Countdown,2016-01-10,Canonico
733,8,1,733,Ten o Utsu: Luffy Ikari no King Kong Gun,2016-01-17,Canonico
734,8,1,734,Jiyuu e! Yorokobi no Dressrosa!,2016-01-24,Canonico
735,8,1,735,Zendaimimon: Taishou Fujitora Shougeki no Ketsudan!,2016-01-31,Canonico
736,8,1,736,Gekishin Hashiru: Ugokidasu Saiaku no Sedai!,2016-02-07,Canonico
737,8,1,737,Densetsu Tanjou: Kakumei Senshi Sabo no Bouken!,2016-02-14,Filler
738,8,1,738,Kyoudai no Kizuna: Luffy Sabo Saikai Hiwa,2016-02-21,Canonico
739,8,1,739,Saikyou no Seibutsu: Yonkou - Hyakujuu no Kaidou,2016-02-28,Canonico
740,8,1,740,Fujitora Ugoku: Mugiwara no Ichimi Kanzen Houimou,2016-03-06,Canonico
741,8,1,741,Hijoujitai: Sarawareta Rebecca!,2016-03-13,Filler
742,8,1,742,Oyako no Kizuna: Kyros to Rebecca!,2016-03-20,Canonico
743,8,1,743,Otoko no Iji: Luffy tai Fujitora Makkou Shoubu,2016-03-27,Canonico
744,8,1,744,Nigeba Nashi: Taishou Fujitora Hijou no Tsuigeki!,2016-04-03,Canonico
745,8,1,745,Kobun no Sakazuki: Kessei! Mugiwara Daisendan!,2016-04-10,Canonico
746,8,1,746,Gun'yuukakyo: Arekuruu Shinsekai no Kaibutsu-tachi,2016-04-17,Canonico
747,104,1,747,Gin no Yousai: Luffy to Barto Daibouken,2016-06-26,Filler
748,104,1,748,Chika Meikyuu: Luffy tai Torokko Ningen,2016-07-03,Filler
749,104,1,749,Kengi Hakunetsu: Law Zoro Tsui ni Kenzan!,2016-07-10,Filler
750,104,1,750,Zettaizetsumei: Luffy Kyokugen no Shakunetsu Kessen,2016-07-17,Filler
751,105,1,751,"Bouken Kaimaku: Maboroshi no Shima ""Zou"" Touchaku!",2016-07-24,Canonico
752,105,1,752,Shin Shichi Bukai: Densetsu Shirohige no Musuko Toujou,2016-07-31,Canonico
753,105,1,753,Kesshi no Tozou: Kyozou no Se no Daibouken!,2016-08-07,Canonico
754,105,1,754,Sentou Kaishi: Luffy vs Mink-zoku!,2016-08-14,Canonico
755,105,1,755,Garchuu! Mugiwara no Ichimi Saishuuketsu,2016-08-21,Canonico
756,105,1,756,Hangeki Kaishi: Guruwara no Ichimi Daikatsuyaku!,2016-08-28,Canonico
757,105,1,757,Kyoui Shuurai: Hyakujuu Kaizokudan Jack!,2016-09-04,Canonico
758,105,1,758,Hiru no Ou: Inuarashi Koushaku Toujou!,2016-09-11,Filler
759,105,1,759,Yoru no Ou: Nekomamushi no Danna Kenzan,2016-09-18,Canonico
760,105,1,760,Shuto Kaimetsu: Guruware no Ichimi Jouriku!,2016-09-25,Canonico
761,105,1,761,Limit Semaru: Mink-zoku to Ichimi no Kizuna!,2016-10-02,Canonico
762,105,1,762,Akudou Kikyou: Yonkou Big Mom no Shikaku,2016-10-09,Canonico
763,105,1,763,Shissou no Shinjitsu: Sanji Kyougaku no Shoutaijou,2016-10-16,Canonico
764,105,1,764,Yarou Domo e: Sanji Wakare no Okitegami,2016-10-23,Canonico
765,105,1,765,Nekomamushi no Danna ni Ai ni Ikou,2016-10-30,Canonico
766,105,1,766,Luffy Ketsudan: Sanji Dattai no Kiki!,2016-11-06,Canonico
767,105,1,767,Isshokusokuhatsu: Inu to Neko to Samurai!,2016-11-13,Canonico
768,105,1,768,Sanninme! Ninja Kiri no Raizou Toujou,2016-11-20,Canonico
769,105,1,769,"Akai Ishi! ""One Piece"" e no Michishirube",2016-11-27,Canonico
770,105,1,770,Wano Kuni no Himitsu: Kouzuki-ke to Rekishi no Ponegliffs,2016-12-04,Canonico
771,105,1,771,Okoto no Chikai: Luffy to Kouzuki Momonosuke,2016-12-11,Canonico
772,105,1,772,Densetsu no Koukai: Inu to Neko to Kaizokuou!,2016-12-18,Canonico
773,105,1,773,Akumu Futatabi: Fujimi no Jack Kyoushuu,2016-12-25,Canonico
774,105,1,774,Zou Boueisen: Luffy to Zunesha!,2017-01-01,Canonico
775,105,1,775,Zunesha o Sukue: Mugiwara Rescue Daisakusen!,2017-01-08,Canonico
776,105,1,776,Wakare no Gezou: Sanji Dakkan no Funade!,2017-01-15,Canonico
777,105,1,777,Reverie e: Oujo Vivi to Shirahoshi-hime,2017-01-22,Canonico
778,105,1,778,Reverie e: Rebecca to Sakura Oukoku,2017-01-29,Canonico
779,105,1,779,Kaidou Futatabi: Kyoui Semaru Saiaku no Sedai!,2017-02-05,Canonico
780,106,1,780,Harapeko Sensen: Luffy to Kaigun Rookie!,2017-02-12,Filler
781,106,1,781,Shuunen no 3 Nin: Mugiwara Ichimi Dai Chase!,2017-02-19,Filler
782,106,1,782,Akuma no Kobushi: Kessen! Luffy tai Grant,2017-02-26,Filler
783,9,1,783,Sanji Kikyou: Big Mom no Nawabari e!,2017-03-05,Canonico
784,9,1,784,Rei to Yon: Souguu! Germa Double Six,2017-03-12,Canonico
785,9,1,785,Moudoku no Kiki: Luffy to Reiju!,2017-03-19,Canonico
786,9,1,786,Totto Land! Yonkou Big Mom Toujou,2017-03-26,Canonico
787,9,1,787,Yonkou no Musume: Sanji no Fiancee Purin,2017-04-02,Canonico
788,9,1,788,Dai Shingeki! Kui Wazurai no Mom,2017-04-09,Canonico
789,9,1,789,Shuto Houkai!? Big Mom to Jinbee,2017-04-16,Canonico
790,9,1,790,Yonkou No Shiro: Whole Cake Island Touchaku,2017-04-23,Canonico
791,9,1,791,Okashi na Mori: Luffy tai Luffy!?,2017-04-30,Canonico
792,9,1,792,Mom no Shikaku: Luffy to Yuuwaku no Mori!,2017-05-07,Canonico
793,9,1,793,Kaiyuu Kokka: Germa no Ou Judge,2017-05-14,Canonico
794,9,1,794,Oyako Taiketsu: Judge tai Sanji!,2017-05-21,Canonico
795,9,1,795,Kyoudai na Yabou: Big Mom to Caesar,2017-05-28,Canonico
796,9,1,796,Tamashii no Kuni: Mom no Osorubeki Nouryoku!,2017-06-04,Canonico
797,9,1,797,Daikanbu! Sanshousei Cracker Toujou!,2017-06-11,Canonico
798,9,1,798,8 Oku no Teki: Luffy tai Senshu no Cracker,2017-06-18,Canonico
799,9,1,799,Zenryoku Shoubu: Gear Fourth tai Bisbis no Chikara,2017-06-25,Canonico
800,9,1,800,Ichi to Ni: Shuuketsu! Vinsmoke-ke,2017-07-02,Canonico
801,9,1,801,Onjin no Inochi: Sanji to Owner Zeff,2017-07-09,Filler
802,9,1,802,Ikari no Sanji: Germa Double Six no Himitsu,2017-07-16,Canonico
803,9,1,803,Suteta Kako: Vinsmoke Sanji,2017-07-23,Canonico
804,9,1,804,East Blue e: Sanji Ketsui no Funade,2017-07-30,Canonico
805,9,1,805,Genkai Shoubu: Luffy to Mugen Biscuit,2017-08-06,Canonico
806,9,1,806,Manpuku no Chikara: Shin Gear Fourth Tan Man!,2017-08-13,Canonico
807,9,1,807,Kanashiki Kettou: Luffy tai Sanji (Zenpen),2017-08-20,Canonico
808,9,1,808,Kanashiki Kettou: Luffy tai Sanji (Kouhen),2017-08-27,Canonico
809,9,1,809,Fukushuu no Arashi: Ikari no Gundan Shuurai!,2017-09-03,Canonico
810,9,1,810,Bouken no Owari: Sanji Ketsui no Propose,2017-09-10,Filler
811,9,1,811,Koko de Matsu: Luffy tai Ikari no Gundan,2017-09-17,Canonico
812,9,1,812,Chateau Sennyuu: Ubae! Road Ponegliff,2017-09-24,Canonico
813,9,1,813,Innnen no Taimen: Luffy to Big Mom!,2017-10-01,Canonico
814,9,1,814,Tamashii no Sakebi: Brook & Pedro Dengeki Sakusen,2017-10-08,Canonico
815,9,1,815,Sayonara: Purin Namida no Ketsui,2017-10-15,Canonico
816,9,1,816,Hidari Me no Innen: Pedro tai Tamago-Danshaku,2017-10-22,Canonico
817,9,1,817,Shikemoku: Sanji no Kekkon Zen'ya,2017-10-29,Canonico
818,9,1,818,Fukutsu no Soul: Brook tai Big Mom,2017-11-05,Canonico
819,9,1,819,Sora no Negai: Germa no Shippaisaku Sanji,2017-11-12,Canonico
820,9,1,820,Sanji no Moto e: Luffy Gyakushuu no Dai Gekisou!,2017-11-19,Canonico
821,9,1,821,Chateau Douran: Luffy Yakusoku no Basho e,2017-11-26,Canonico
822,9,1,822,Wakare no Ketsui: Sanji to Mugiwara Bentou,2017-12-03,Canonico
823,9,1,823,Yonkou no Negaeri: Brook Kyuushutsu Daisakusen!,2017-12-10,Canonico
824,9,1,824,"The Rendezvous! Luffy, a One-on-One at His Limit!",2017-12-17,Canonico
825,9,1,825,A Liar! Luffy and Sanji!!,2017-12-24,Filler
826,9,1,826,Sanji Comes Back! Crash! The Tea Party from Hell!,2017-12-31,Canonico
827,9,1,827,A Secret Meeting! Luffy vs. the Fire Tank Pirates!,2018-01-07,Canonico
828,9,1,828,The Deadly Pact! Luffy & Bege's Allied Forces!,2018-01-14,Canonico
829,9,1,829,Luffy Engages in a Secret Maneuver! The Wedding Full of Conspiracies Starts Soon!,2018-01-21,Canonico
830,9,1,830,The Family Gets Together! The Hellish Tea Party Starts!,2018-01-28,Canonico
831,9,1,831,The Broken Couple! Sanji and Pudding Enter!,2018-02-04,Canonico
832,9,1,832,A Deadly Kiss! The Mission to Assassinate the Emperor Kicks Off!,2018-02-11,Canonico
833,9,1,833,Returning the Sake Cup! The Manly Jimbei Pays His Debt!,2018-02-18,Filler
834,9,1,834,The Mission Failed?! The Big Mom Pirates Strike Back!,2018-02-25,Canonico
835,9,1,835,"Run, Sanji! SOS! Germa 66!",2018-03-04,Canonico
836,9,1,836,Mom's Secret! The Giant's Island Elbaph and a Little Monster!,2018-03-11,Canonico
837,9,1,837,The Birth of Mom! The Day That Carmel Vanished!,2018-03-18,Canonico
838,9,1,838,The Launcher Blasts! The Moment of Big Mom's Assassination!,2018-03-25,Canonico
839,9,1,839,The Evil Army! Transform! Germa 66!,2018-04-01,Canonico
840,9,1,840,Cutting the Father-Son Relationship! Sanji and Judge!,2018-04-08,Filler
841,9,1,841,Escape From the Tea Party! Luffy vs. Big Mom!,2018-04-15,Canonico
842,9,1,842,"The Execution Begins! Luffy's Allied Forces Are Annihilated?!""",2018-04-22,Canonico
843,9,1,843,The Chateau Collapses! The Straw Hat's Great Escape Begins!,2018-04-29,Canonico
844,9,1,844,The Spear of Elbaph! Onslaught! The Flying Big Mom!,2018-05-06,Canonico
845,9,1,845,Pudding's Determination! Ablaze! The Seducing Woods!,2018-05-13,Canonico
846,9,1,846,A Lightning Counterattack! Nami and Zeus the Thundercloud!,2018-05-20,Canonico
847,9,1,847,A Coincidental Reunion! Sanji and the Lovestruck Evil Pudding!,2018-05-27,Canonico
848,9,1,848,Save the Sunny! Fighting Bravely! Chopper and Brook!,2018-06-03,Filler
849,9,1,849,"Before the Dawn! Pedro, the Captain of the Guardians!",2018-06-10,Canonico
850,9,1,850,"I'll Be Back! Luffy, Deadly Departure!",2018-06-17,Canonico
851,9,1,851,"The Man with a Bounty of Billion! The Strongest Sweet General, Katakuri!",2018-06-24,Canonico
852,9,1,852,A Hard Battle Starts! Luffy vs. Katakuri!,2018-07-01,Canonico
853,9,1,853,"The Green Room! An Invincible Helmsman, Jimbei!",2018-07-08,Canonico
854,9,1,854,The Threat of the Mole! Luffy's Silent Fight!,2018-07-15,Canonico
855,9,1,855,The End of the Deadly Battle?! Katakuri's Awakening in Anger!,2018-07-22,Canonico
856,9,1,856,The Forbidden Secret! Katakuri's Merienda!,2018-07-29,Canonico
857,9,1,857,Luffy Fights Back! The Invincible Katakuri's Weak Point!,2018-08-05,Canonico
858,9,1,858,Another Crisis! Gear Four vs. Unstoppable Donuts!,2018-08-12,Canonico
859,9,1,859,"The Rebellious Daughter, Chiffon! Sanji's Big Plan for Transporting the Cake!",2018-08-19,Canonico
860,9,1,860,A Man's Way of Life! Bege and Luffy's Determination as Captains,2018-08-26,Canonico
861,9,1,861,The Cake Sank?! Sanji and Bege's Getaway Battle!,2018-09-02,Canonico
862,9,1,862,Sulong! Carrot's Big Mystic Transformation!,2018-09-09,Canonico
863,9,1,863,Break Through! The Straw Hat's Mighty Sea Battle!,2018-09-16,Canonico
864,9,1,864,Finally Clash - Yonko VS Straw Hat Crew,2018-09-23,Canonico
865,9,1,865,Dark King's Direct Precepts! The Battle Against Katakuri Turns Around!,2018-09-30,Canonico
866,9,1,866,"Finally He Returns! Sanji, the Man Who'll Stop the Emperor of the Sea!",2018-10-07,Canonico
867,9,1,867,Lurking in the Darkness! An Assassin Targeting Luffy!,2018-10-14,Canonico
868,9,1,868,One Man's Determination! Katakuri's Deadly Big Fight!,2018-10-21,Canonico
869,9,1,869,Wake Up! The Color of Observation Able to Top the Strongest!,2018-10-28,Canonico
870,9,1,870,A Fist of Divine Speed! Another Gear Four Application Activated!,2018-11-04,Canonico
871,9,1,871,Finally Concluded - An Outcome of the Fierce Battle with Katakuri,2018-11-11,Canonico
872,9,1,872,A Desperate Situation! The Iron-Tight Entrapment of Luffy!,2018-11-18,Canonico
873,9,1,873,Pulling Back from the Brink! The Formidable Reinforcements - Germa!,2018-11-25,Filler
874,9,1,874,The Last Hope! The Sun Pirates Emerge!,2018-12-02,Canonico
875,9,1,875,A Fascinating Taste - Sanji's Cake of Happiness,2018-12-09,Canonico
876,9,1,876,"The Man of Humanity and Justice - Jinbe, a Desperate Massive Ocean Current",2018-12-16,Canonico
877,9,1,877,Time for Farewell! Pudding's One Last Request!,2018-12-23,Canonico
878,107,1,878,The World in Shock! The Fifth Emperor of the Sea Arrives!,2019-04-14,Canonico
879,107,1,879,To the Levely! Gathering of the Straw Hat Allies!,2019-04-21,Canonico
880,107,1,880,Sabo Goes into Action! All the Captains of the Revolutionary Army Appear!,2019-04-28,Canonico
881,107,1,881,Going into Action! The Implacable New Admiral of the Fleet - Sakazuki,2019-05-05,Canonico
882,107,1,882,The Paramount War! The Inherited Will of the King of the Pirates!,2019-05-12,Canonico
883,107,1,883,One Step Ahead of the Dream - Shirahoshi's Path to the Sun!,2019-05-19,Canonico
884,107,1,884,I Miss Him! Vivi and Rebecca's Sentiments!,2019-05-26,Canonico
885,107,1,885,In the Dark Recesses of the Holyland! A Mysterious Giant Straw Hat!,2019-06-02,Canonico
886,107,1,886,The Uproarious Holy Land - Princess Shirahoshi is being targeted!,2019-06-09,Canonico
887,107,1,887,On the Verge - The Two Yonko Targeting Luffy,2019-06-16,Canonico
888,107,1,888,Sabo Gets Angry - Tragedy of the Revolutionary Army Officer Kuma,2019-06-23,Canonico
889,107,1,889,"Finally, It Starts! The Conspiracy-filled Reverie!",2019-06-30,Canonico
890,107,1,890,Marco! The Keeper of Whitebeard's Last Memento!,2019-07-07,Filler
891,107,1,891,Climbing Up a Waterfall! A Great Journey Through the Land of Wano's Sea Zone!,2019-07-14,Canonico
892,10,1,892,Wano Country! To the Land of Dancing Sakura and Samurai,2019-07-21,Canonico
893,10,1,893,Otama Appears! Luffy vs. Kaido's Army!,2019-07-28,Canonico
894,10,1,894,He'll Come! The Legend of Ace in the Land of Wano!,2019-08-04,Canonico
895,10,1,895,"Side Story! The World's Greatest Bounty Hunter, Cidre!",2019-08-11,Canonico
896,10,1,896,Side Story! Clash! Luffy vs. the King of Carbonation!,2019-08-18,Canonico
897,10,1,897,"Save Otama! Straw Hat, Bounding through the Wasteland!",2019-08-25,Filler
898,10,1,898,The Headliner! Hawkings the Magician Appears!,2019-09-01,Canonico
899,10,1,899,Defeat is Inevitable! The Strawman's Fierce Attack!,2019-09-08,Canonico
900,10,1,900,The Greatest Day of My Life! Otama and Her Sweet Red-bean Soup!,2019-09-15,Canonico
901,10,1,901,Entering Enemy Territory! The Protagonists Spread into the Town of Bakura!,2019-09-22,Canonico
902,10,1,902,The Yokozuna Appears! The Invincible Urashima Goes After Okiku!,2019-09-29,Canonico
903,10,1,903,A Climactic Sumo Battle! Straw Hat vs. the Strongest Ever Yokozuna!,2019-10-06,Canonico
904,10,1,904,Luffy Rages! Rescue Otama from Danger!,2019-10-13,Canonico
905,10,1,905,Fighting for Otama! Fight against Holdem!,2019-10-20,Filler
906,10,1,906,Duel! The Magician and the Surgeon of Death!,2019-10-27,Canonico
907,10,1,907,Romance Dawn,2019-11-03,Canonico
908,10,1,908,The Coming of the Treasure Ship! Luffytaro Returns the Favor!,2019-11-10,Canonico
909,10,1,909,Nazo no Bohyo - Oden Joseki de no Saikai!,2019-11-17,Canonico
910,10,1,910,A Legendary Samurai! The Man Who Roger Admired!,2019-11-24,Canonico
911,10,1,911,Bringing Down the Emperor of the Sea! A Secret Raid Operation Begins!,2019-12-01,Canonico
912,10,1,912,"The Strongest Man in the World! Shutenmaru, the Thieves Brigade Chief!",2019-12-08,Canonico
913,10,1,913,Everyone is Annihilated! Kaido's Furious Blast Breath!,2019-12-15,Canonico
914,10,1,914,Finally Clashing! The Ferocious Luffy vs. Kaido!,2019-12-22,Canonico
915,10,1,915,Hakai-teki! Ichigeki Hissatsu no Raimei Hakke!,2019-12-29,Canonico
916,10,1,916,Iki-jigoku! Rufi Kutsujoku no Dai Tankutsu-jo,2020-01-05,Canonico
917,10,1,917,The Holyland in Tumult! Emperor of the Sea Blackbeard Cackles!,2020-01-12,Canonico
918,10,1,918,Ugokidasu - Dato Kaido Daikeikaku!,2020-01-19,Canonico
919,10,1,919,Rampage! The Prisoners - Luffy and Kid!,2020-01-26,Canonico
920,10,1,920,Dai Hyoban! Sanji no Ohako Soba!,2020-02-02,Canonico
921,10,1,921,Goka Kenran - Wano Kuni Ichi no Bijo: Komurasaki,2020-02-09,Canonico
922,10,1,922,A Tale of Chivalry! Zoro and Tonoyasu's Little Trip!,2020-02-16,Canonico
923,10,1,923,A State of Emergency! Big Mom Closes in!,2020-02-23,Canonico
924,10,1,924,The Capital in an Uproar! Another Assassin Targets Sanji!,2020-03-01,Canonico
925,10,1,925,Dashing! The Righteous Soba Mask!,2020-03-08,Canonico
926,10,1,926,Zettai Zetsumei - Kyoi no Orochi Oniwabanshu,2020-03-15,Canonico
927,10,1,927,Shura-jo! Osoreru Daija Shogun Orochi,2020-03-22,Canonico
928,10,1,928,The Flower Falls! The Final Moment of the Most Beautiful Woman in the Land of Wano!,2020-03-29,Canonico
929,10,1,929,The Bond Between Prisoners! Luffy and Old Man Hyo!,2020-04-05,Canonico
930,10,1,930,A Lead Performer! Queen the Plague Emerges!,2020-04-12,Canonico
931,10,1,931,Goes up. Luffy's Desperate Escape!,2020-04-19,Canonico
932,10,1,932,Dead or Alive! Queen's Sumo Inferno!,2020-04-26,Canonico
933,10,1,933,Gyukimaru! Zoro Fights a Duel on Bandit's Bridge,2020-05-03,Canonico
934,10,1,934,A Big Turnover! The Three-Sword Style Overcomes Danger!,2020-05-10,Canonico
935,10,1,935,"Zoro, Stunned! The Shocking Identity of the Mysterious Woman!",2020-05-17,Canonico
936,10,1,936,Get the Hang of It! The Land of Wano's Haki - Ryuo!,2020-05-24,Canonico
937,10,1,937,Tonoyasu! Ebisu's most beloved!,2020-05-31,Canonico
938,10,1,938,Shaking the nation. The identity of Ushimitsu Kozo,2020-06-07,Canonico
939,10,1,939,The Straw Hats are running! Save the captive Tonoyasu,2020-06-14,Canonico
940,10,1,940,Zoro's Fury! The Truth About the Smile!,2020-06-21,Canonico
941,10,1,941,Toko's Tears! Orochi's Pitiless Bullets!,2020-06-28,Canonico
942,10,1,942,The Straw Hats Step In! An Uproarious Deadly Battle at the Execution Ground!,2020-07-05,Canonico
943,10,1,943,Luffy's Determination! Win Through the Sumo Inferno!,2020-07-12,Canonico
944,10,1,944,The Coming of the Storm! Big Mom's Great Rampage!,2020-07-19,Canonico
945,10,1,945,A Grudge Over Oshiruko - Luffy Gets into a Desperate Situation,2020-07-26,Filler
946,10,1,946,Stop the Emperor of the Sea! Queen's Secret Plan!,2020-08-02,Canonico
947,10,1,947,The Ultimate Weapon! Excite Bullets Aimed at Luffy,2020-08-09,Canonico
948,10,1,948,Start Fighting Back! Luffy and the Red Scabbard Samurai!,2020-08-16,Canonico
949,10,1,949,We're Here to Win! Luffy's Desperate Scream!,2020-08-23,Canonico
950,10,1,950,Warriors' Dream! Luffy's Conquer of Udon!,2020-08-30,Filler
951,10,1,951,Orochi's Pursuers! Ninja Army Corps vs. Zoro,2020-09-06,Canonico
952,10,1,952,Tension Rises in Onigashima! Two Emperors of the Sea Meet?!,2020-09-13,Canonico
953,10,1,953,Hiyori's Confession! Reunion on Oihagi Bridge,2020-09-20,Filler
954,10,1,954,Its Name is Enma! Oden's Meito!,2020-09-27,Canonico
955,10,1,955,A New Alliance?! Kaido's Army Gathers,2020-10-04,Filler
956,10,1,956,Ticking Down to the Great Battle! The Straw Hats Go into Combat Mode!,2020-10-11,Canonico
957,10,1,957,Big News! The Warlords Attack Incident,2020-10-18,Canonico
958,10,1,958,The Legendary Battle! Garp and Roger,2020-10-25,Canonico
959,10,1,959,The Promised Port - Opening of Third Act of Wano Country!,2020-11-01,Canonico
960,10,1,960,The Greatest Samurai of Wano Country! Kozuki Oden Appears!,2020-11-08,Canonico
961,10,1,961,The Crying Apprentice! Oden and Kin'emon!,2020-11-15,Canonico
962,10,1,962,Changing Destiny - The Whitebeard Pirates Cast Ashore!,2020-11-22,Canonico
963,10,1,963,Oden's Determination! Whitebeard's Trials!,2020-11-29,Canonico
964,10,1,964,Whitebeard's Little Brother! Oden's Great Adventure!,2020-12-06,Canonico
965,10,1,965,Blades Crossed! Roger and Whitebeard!,2020-12-13,Canonico
966,10,1,966,Roger's Wish! A New Journey!,2020-12-20,Canonico
967,10,1,967,Devoting His Life! Roger's Adventure,2020-12-27,Canonico
968,10,1,968,The Pirate King is Born: Arriving at the Last Island!,2021-01-03,Canonico
969,10,1,969,To Wano Country! The Roger Pirates Disband,2021-01-10,Canonico
970,10,1,970,Sad News: The Opening of the Great Pirate Era,2021-01-17,Canonico
971,10,1,971,Raid! Oden and the Nine Red Scabbards,2021-01-24,Canonico
972,10,1,972,The Moment of Conclusion! Oden vs. Kaido!,2021-01-31,Canonico
973,10,1,973,Sentenced to Boil! Oden's Deadly Hour!,2021-02-07,Canonico
974,10,1,974,Oden Wouldn't Be Oden If It Wasn't Boiled!,2021-02-14,Canonico
975,10,1,975,The Castle on Fire! The Fate of the Kozuki Clan!,2021-02-21,Canonico
976,10,1,976,Back to the Present Day! 20 Years Later!,2021-02-28,Canonico
977,10,1,977,The Sea Is For Pirates! Raid! To Onigashima,2021-03-07,Canonico
978,10,1,978,The Worst Generation Charges in! The Battle of the Stormy Sea,2021-03-14,Canonico
979,10,1,979,Good Luck!? Leader Kin'emon's Plot,2021-03-21,Canonico
980,10,1,980,A Tearful Promise! The Kidnapped Momonosuke!,2021-03-28,Canonico
981,10,1,981,A New Member! Knight of the Sea Jinbe!,2021-04-04,Canonico
982,10,1,982,Kaido's Trump Card - Introducing the Tobi Roppo,2021-04-11,Filler
983,10,1,983,The Samurai Warriors' Earnestness! The Straw Hats Land at Onigashima,2021-04-18,Canonico
984,10,1,984,Luffy Goes Out of Control?! Sneaking into Kaido's Banquet,2021-04-25,Filler
985,10,1,985,Thinking of O-Tama - Luffy's Furious Strike,2021-05-02,Canonico
986,10,1,986,Fighting Music! The Ability to Attack Luffy!,2021-05-09,Canonico
987,10,1,987,The Failing Dream? The Plot to Lure Sanji!,2021-05-16,Canonico
988,10,1,988,Arrival of Reinforcements! Captain of the Whitebeard Pirates!,2021-05-23,Canonico
989,10,1,989,Oath of Man! Fierce Battle of the Brachiotank,2021-05-30,Canonico
990,10,1,990,Thunder Bagua! The Appearance of Kaido's Son,2021-06-06,Filler
991,10,1,991,Enemy or Ally? Luffy and Yamato!,2021-06-13,Canonico
992,10,1,992,Desire to be Oden! Yamato's Dream!,2021-06-20,Canonico
993,10,1,993,Explosive?! The Handcuffs that Shackle Yamato's Freedom!,2021-06-27,Canonico
994,10,1,994,The Scabbards Face-off - Kikunojo vs. Kanjuro,2021-07-04,Canonico
995,10,1,995,Raid! Inheriting Oden's Will,2021-07-11,Canonico
996,10,1,996,Onigashima in Tumult! Luffy's All-Out War Begins!,2021-07-18,Canonico
997,10,1,997,"The Battle Under the Moon! The Berserker, Sulong the Moon Lion!",2021-07-25,Canonico
998,10,1,998,Zeus' Treason?! The Cornered Nami!,2021-08-01,Canonico
999,10,1,999,I'll Protect You! Yamato Meets Momonosuke!,2021-08-08,Canonico
1000,10,1,1000,Overwhelming Strength! The Straw Hats Come Together!,2021-08-15,Canonico
1001,10,1,1001,A Risky Invitation! A Plot to Eliminate Queen!,2021-08-22,Canonico
1002,10,1,1002,A New Rivalry! Nami and Ulti!,2021-08-29,Canonico
1003,10,1,1003,"A Heroic Blade! Akazaya vs. Kaido, Again Once More!",2021-09-05,Canonico
1004,10,1,1004,An Inherited Technique! Unleashing Oden's Secret Swordplay!,2021-09-12,Canonico
1005,10,1,1005,The Power of Ice Oni! A New Version of the Plague Rounds!,2021-09-19,Canonico
1006,10,1,1006,I Won't Forgive Him! Chopper's Determination!,2021-09-26,Canonico
1007,10,1,1007,Zoro's Pursuit! Ice Oni Tag!,2021-10-03,Canonico
1008,10,1,1008,Nami Surrenders?! Ulti's Fierce Headbutt!,2021-10-10,Canonico
1009,10,1,1009,Sasaki's Onslaught! Armored Division vs. Yamato!,2021-10-17,Canonico
1010,10,1,1010,Eliminate the Ice Oni! Chopper's Fire Trick!,2021-10-24,Canonico
1011,10,1,1011,It's Not Okay! The Spider Lures Sanji!,2021-10-31,Canonico
1012,10,1,1012,A Turnaround Move! The Flames of Marco the Phoenix!,2021-11-07,Canonico
1013,10,1,1013,Yamato's Past! The Man Who Came for an Emperor of the Sea!,2021-11-14,Canonico
1014,10,1,1014,Marco's Tears! The Bond of the Whitebeard Pirates!,2021-11-21,Canonico
1015,10,1,1015,Straw Hat Luffy! The Man Who Will Become the King of the Pirates!,2021-11-28,Canonico
1016,10,1,1016,The Battle of the Monsters! The Three Stubborn Captains!,2021-12-05,Canonico
1017,10,1,1017,Barrage of Powerful Techniques! The Fierce Attacks of the Worst Generation!,2021-12-12,Canonico
1018,10,1,1018,Kaido Laughs! The Emperors of the Sea vs. the New Generation!,2021-12-19,Canonico
1019,10,1,1019,Otama's Secret Plan! Operation Kibi Dango!,2021-12-26,Canonico
1020,10,1,1020,Sanji's Scream! An SOS Echoes Over the Island!,2022-01-02,Canonico
1021,10,1,1021,Spank Strikes! Sanji's Woman-trouble!,2022-01-09,Canonico
1022,10,1,1022,"No Regrets! Luffy and Boss, a Master-Disciple Bond!",2022-01-16,Canonico
1023,10,1,1023,All Set! Chopperphage Nebulizer!,2022-01-23,Canonico
1024,10,1,1024,Oden Appears! The Confused Hearts of the Akazaya Members,2022-01-30,Canonico
1025,10,1,1025,The Worst Generation Gets Wiped Out?! The Emperors' Deadly Attack!,2022-02-06,Canonico
1026,10,1,1026,The Supernovas Strike Back! The Mission to Tear Apart the Emperors!,2022-02-13,Canonico
1027,10,1,1027,Defend Luffy! Zoro and Law's Sword Technique!,2022-02-20,Canonico
1028,10,1,1028,Surpass the Emperor of the Sea! Luffy Strikes Back with an Iron Fist!,2022-02-27,Filler
1029,10,1,1029,A Faint Memory! Luffy and Red-Haired's Daughter Uta!,2022-03-06,Canonico
1030,10,1,1030,The Oath of the New Era! Luffy and Uta!,2022-03-13,Canonico
1031,10,1,1031,Nami's Scream - The Desperate Death Race!,2022-03-20,Canonico
1032,10,1,1032,The Dawn of the Land of Wano - The All-Out Battle Heats Up!,2022-03-27,Canonico
1033,10,1,1033,The Conclusion! Luffy's Accelerating Fist of the Supreme King,2022-04-03,Canonico
1034,10,1,1034,Luffy Defeated! The Straw Hats in Jeopardy?!,2022-04-10,Canonico
1035,10,1,1035,The Animal Kingdom Pirates Trample Down! The End of the Kozuki Clan!,2022-04-17,Canonico
1036,10,1,1036,Fight Against the Dark Night - The Commander-in-Chief of Wano Country Sounds Off,2022-04-24,Canonico
1037,10,1,1037,Believe in Luffy! The Alliance's Counterattack Begins!,2022-05-01,Canonico
1038,10,1,1038,Nami's Lethal Attack! O-Tama's Desperate Challenge!,2022-05-08,Canonico
1039,10,1,1039,A Dramatic Increase of Allies! Straw Hats Fight Back!,2022-05-15,Canonico
1040,10,1,1040,A Helmsman's Pride - An Angry Jinbe!,2022-05-22,Canonico
1041,10,1,1041,Showdown Battles of the Monsters! Yamato and Franky,2022-05-29,Canonico
1042,10,1,1042,The Predator's Trap - Black Maria's Temptation,2022-06-05,Canonico
1043,10,1,1043,Slash the Nightmare - Brook Draws His Freezing Sword!,2022-06-12,Canonico
1044,10,1,1044,"Clutch! A Demon Incarnate, Robin!",2022-06-19,Canonico
1045,10,1,1045,A Spell! Kid and Zoro Facing Threats!,2022-06-26,Canonico
1046,10,1,1046,Taking a Chance! The Two Arms Go into Battle!,2022-07-03,Canonico
1047,10,1,1047,Rise to Dawn! The Peach Colored Dragon Rages!,2022-07-10,Canonico
1048,10,1,1048,For the Future! Yamato and the Great Swordsmen's Pledge!,2022-07-17,Canonico
1049,10,1,1049,Luffy Soars! Revenge Against the King of the Beasts!,2022-07-24,Canonico
1050,10,1,1050,Two Dragons Face Off! Momonosuke's Determination!,2022-07-31,Canonico
1051,10,1,1051,A Legend All Over Again! Luffy's Fist Roars in the Sky,2022-08-07,Canonico
1052,10,1,1052,The Situation Has Grown Tense! The End of Onigashima!,2022-08-14,Canonico
1053,10,1,1053,Sanji's Mutation - The Two Arms in Crisis!,2022-08-21,Canonico
1054,10,1,1054,Death to Your Partner! Killer's Deadly Gamble!,2022-08-28,Canonico
1055,10,1,1055,A Shadowy Figure Pulls the Strings! Onigashima in Flames,2022-09-04,Canonico
1056,10,1,1056,A Countercharge! Law and Kid's Return-Attack Combination,2022-09-11,Canonico
1057,10,1,1057,For Luffy - Sanji and Zoro's Oath,2022-09-18,Canonico
1058,10,1,1058,The Onslaught of Kazenbo: Orochi's Evil Clutches Close in,2022-09-25,Canonico
1059,10,1,1059,Zoro's Hardship - A Monster! King the Wildfire,2022-10-02,Canonico
1060,10,1,1060,Secrets of Enma! The Cursed Sword Entrusted to Zoro,2022-10-09,Canonico
1061,10,1,1061,The Strike of an Ifrit! Sanji vs. Queen,2022-10-16,Canonico
1062,10,1,1062,The Three-Sword Style of the Supreme King! Zoro vs. King,2022-10-23,Canonico
1063,10,1,1063,Luffy on the Move! The Turning Point of a New Era!,2022-10-30,Filler
1064,10,1,1064,Shuron Hakke! A Lawless Dragon Closing in on Luffy,2022-11-06,Canonico
1065,10,1,1065,"The Destruction of the Alliance?! Fire up, the Will of the New Generation!",2022-11-13,Canonico
1066,10,1,1066,The Top Billing is Coming! Deadly Attack of Shockwave and Magnetism,2022-11-20,Canonico
1067,10,1,1067,Towards A New Era! Conclusion! The Brats' Resolution,2022-11-27,Canonico
1068,10,1,1068,Moon Princess Echoes! The Final Phase of the Land of Wano,2022-12-04,Canonico
1069,10,1,1069,There is Only One Winner - Luffy vs. Kaido,2022-12-11,Canonico
1070,10,1,1070,Luffy is Defeated?! The Determination of Those Left Behind,2022-12-18,Canonico
1071,10,1,1071,Luffy's Peak: Attained! Gear Fifth,2022-12-25,Canonico
1072,10,1,1072,The Ridiculous Power! GEAR 5 in Full Play,2023-01-01,Canonico
1073,10,1,1073,No Way Out! A Hellish Scene on Onigasima,2023-01-08,Canonico
1074,10,1,1074,Believe in Momo - Luffy's Final Powerful Technique!,2023-01-15,Canonico
1075,10,1,1075,20 Years Worth of Prayers! Take Back Wano Country,2023-01-22,Canonico
1076,10,1,1076,The World That Luffy Wants,2023-01-29,Canonico
1077,10,1,1077,Closing the Curtain! Winner - Straw Hat Luffy!,2023-02-05,Canonico
1078,10,1,1078,"The Shogun of the Land of Wano, Kozuki Momonosuke",2023-02-12,Canonico
1079,10,1,1079,The Morning Arrives! Luffy and Everyone's Relaxation!,2023-02-19,Filler
1080,10,1,1080,The Festival Banquet! New Emperors of the Sea,2023-02-26,Canonico
1081,10,1,1081,The World Will Burn! The Onslaught of a Navy Admiral,2023-03-05,Canonico
1082,10,1,1082,The Coming of the New Era! The Red-Haired's Imperial Rage,2023-03-12,Canonico
1083,10,1,1083,"The World That Moves On! A New Organization, Cross Guild",2023-03-19,Filler
1084,10,1,1084,Time to Depart - The Land of Wano and the Straw Hats,2023-03-26,Canonico
1085,10,1,1085,The Last Curtain! Luffy and Momonosuke's Vow,2023-04-02,Canonico
1086,11,2,1,He Appears! Naruto Uzumaki,2002-10-03,Canonico
1087,11,2,2,My Name is Konohamaru!,2002-10-10,Canonico
1088,11,2,3,Shukuteki!? Sasuke to Sakura,2002-10-17,Canonico
1089,11,2,4,Shiren! Sabaibaru enshû,2002-10-24,Canonico
1090,11,2,5,Shikkaku? Kakashi no ketsuron,2002-10-31,Canonico
1091,11,2,6,Jûyô ninmu! Nami no kuni e chô shuppatsu!,2002-11-07,Canonico
1092,11,2,7,Kiri no asashin!,2002-11-14,Canonico
1093,11,2,8,Itami ni chikau ketsui,2002-11-21,Canonico
1094,11,2,9,Sharingan no Kakashi,2002-11-28,Canonico
1095,11,2,10,Chakura no mori,2002-12-05,Canonico
1096,11,2,11,Eiyû no ita kuni,2002-12-12,Canonico
1097,11,2,12,Kyôjô kessen! Zabuza futatabi!!,2002-12-19,Canonico
1098,11,2,13,Haku no hijutsu: Makyô hyôshô,2002-12-26,Canonico
1099,11,2,14,"Igaisei No.1, Naruto sansen!",2003-01-02,Canonico
1100,11,2,15,Shikai zero no tatakai Sharingan kuzushi,2003-01-09,Canonico
1101,11,2,16,Kaihôsareta fûin,2003-01-16,Canonico
1102,11,2,17,Shiroi kako: Himeta omoi,2003-01-23,Canonico
1103,11,2,18,Shinobi to iu na no dôgu,2003-01-30,Canonico
1104,11,2,19,The Demon in the Snow,2003-02-06,Canonico
1105,12,2,20,Shinshô totsunyû! Chûnin shiken dattebayo,2003-02-20,Canonico
1106,12,2,21,Nanore! Arawareta kyôteki tachi!!,2003-02-27,Canonico
1107,12,2,22,Kiai 120% nau de Rokku na chôsen-jô!,2003-03-06,Canonico
1108,12,2,23,Kechirase raibaru! Rûkî 9 zenin shûgô,2003-03-13,Canonico
1109,12,2,24,Ikinari shikkaku? Chô nankan no dai ichi shiken,2003-03-20,Canonico
1110,12,2,25,Deta toko shôbu! Funbari dokoro no 10 monme,2003-03-27,Canonico
1111,12,2,26,Zettai hikken! Shi no mori chokuzen rupo! Konoha no gakkyû shinbun da kore!,2003-04-03,Filler
1112,12,2,27,Daini shiken sutâto! Mawari wa min'na teki darake!,2003-04-10,Canonico
1113,12,2,28,Kû ka kuwareru ka! Esa ni natta Naruto,2003-04-17,Canonico
1114,12,2,29,Naruto hangeki! Nigenên dattebayo!,2003-04-24,Canonico
1115,12,2,30,Yomigaere Sharingan! Hissatsu: Katon - Ryûka no jutsu!,2003-05-01,Canonico
1116,12,2,31,Geki mayu puratonikku! Boku wa shinu made anata o mamoru!!,2003-05-08,Canonico
1117,12,2,32,Sakura saku! Ketsui no ushirosugata,2003-05-15,Canonico
1118,12,2,33,Muteki no fômêshon! InoShikaChô!!,2003-05-22,Canonico
1119,12,2,34,"Akamaru bikkuri! Gaara, kyôi no jitsuryoku",2003-05-29,Canonico
1120,12,2,35,Nozoki mi genkin! Maki mono no himitsu,2003-06-05,Canonico
1121,12,2,36,Bunshin taiketsu! Ore ga shuyaku dattebayo!,2003-06-12,Canonico
1122,12,2,37,Dai ni shiken toppa! Seizoroi rûkî nainu!,2003-06-19,Canonico
1123,12,2,38,Gôkaku-sha nibun no ichi!? Ikinari shiai dattebayo!!,2003-06-26,Canonico
1124,12,2,39,"Geji mayu jerashî! ""Shishi rendan"" tanjô!",2003-07-03,Canonico
1125,12,2,40,Isshoku sokuhatsu!! Kakashi VS Orochimaru,2003-07-10,Canonico
1126,12,2,41,Raibaru gekitotsu! Otome kokoro wa honki môdo,2003-07-17,Canonico
1127,12,2,42,Besuto batoru wa Shânnarô!!,2003-07-24,Filler
1128,12,2,43,Shikamaru tajitaji!? Kunoichi-tachi no atsuki tatakai,2003-07-31,Canonico
1129,12,2,44,Akamaru sansen!! Makeinu wa dotchi da?,2003-08-07,Canonico
1130,12,2,45,"Hinata sekimen! Kankyaku anguri, Naruto no okunote",2003-08-14,Canonico
1131,12,2,46,Byakugan kaigan!! Uchiki na Hinata no daitan ketsui!,2003-08-21,Canonico
1132,12,2,47,Akogare no hito no me no maede!!,2003-08-28,Canonico
1133,12,2,48,Gaara funsai!! Wakasa da! Pawâ da! Bakuhatsu da!,2003-09-04,Canonico
1134,12,2,49,"Nekketsu ochikobore! Tsuini sakuretsu, kindan no ôgi!",2003-09-11,Canonico
1135,12,2,50,Aa Rokku Rî! Kore ga otoko no ikizama yo!!,2003-09-18,Canonico
1136,12,2,51,Yami ni ugomeku kage Sasuke ni semaru kiki!,2003-09-25,Canonico
1137,12,2,52,Ebisu futatabi! Harenchi wa watashi ga yurushimasen zo!,2003-10-02,Canonico
1138,12,2,53,Aiya shibaraku! Ero-Sen'nin tôjô!,2003-10-09,Canonico
1139,12,2,54,Ero-Sen'nin jikiden kuchiyose no jutsu dattebayo!!,2003-10-16,Canonico
1140,12,2,55,Setsunai omoi negai o kometa ichirin,2003-10-23,Canonico
1141,12,2,56,Sei ka shi ka!? Menkyo kaiden wa inochi gake!,2003-10-30,Canonico
1142,12,2,57,Tonda! Haneta! Mogutta! Gama oyabun tôjô!!,2003-11-06,Canonico
1143,12,2,58,Shinobi yoru ma no te! Nerawareta byôshitsu,2003-11-13,Canonico
1144,12,2,59,Môretsu môtsui môdasshu honsen kaishi dattebayo,2003-11-20,Canonico
1145,12,2,60,Byakugan vs Kage bunshin! Ore wa zettê katsu!!,2003-11-27,Canonico
1146,12,2,61,Shikaku zero! Mouhitotsu no zettai bougyo,2003-12-04,Canonico
1147,12,2,62,Ochikobore no sokojikara!,2003-12-11,Canonico
1148,12,2,63,Shikkaku!? Kiken! Maedaoshi! Haran bukumi no daihonsen!,2003-12-18,Canonico
1149,12,2,64,Kumo wa ii naa... yaruki zero no otoko,2003-12-25,Canonico
1150,12,2,65,Gekitotsu! Konoha mai suna ugomeku toki,2004-01-01,Canonico
1151,12,2,66,"""1 jikan buchi nuki de Sasuke ga ô abare dattebayo supesharu"": Arashi o yobu otoko!! Sasuke no gejimayu-ryû taijutsu!",2004-01-08,Canonico
1152,12,2,67,"""1 jikan buchi nuki de Sasuke ga ô abare dattebayo supesharu"": Date ni okureta wake janai! Kyûkyoku ôgi - Chidori tanjô!!",2004-01-15,Canonico
1153,13,2,68,"""Konoha kuzushi"" shidô!",2004-01-28,Canonico
1154,13,2,69,Matte mashita! A ranku ninmu dattebayo!!,2004-02-04,Canonico
1155,13,2,70,Nigegoshi No.1 Mendokuse~ ga yarukkya nê!!,2004-02-11,Canonico
1156,13,2,71,"Kokon musô! ""Hokage"" toiu reberu no tatakai",2004-02-18,Canonico
1157,13,2,72,Hokage no ayamachi Kamen ni shita no sugao,2004-02-25,Canonico
1158,13,2,73,"Kinjutsu ôgi! ""Shiki fûjin""",2004-03-03,Canonico
1159,13,2,74,Kyôkaku! Gaara no shôtai,2004-03-10,Canonico
1160,13,2,75,Genkai o koete... Sasuke no ketsudan!!,2004-03-17,Canonico
1161,13,2,76,Tsukiyo no ansatsusha,2004-03-24,Canonico
1162,13,2,77,Hikari to yami Gaara to iu na,2004-03-31,Canonico
1163,13,2,78,Bakuhatsu! Korezo Naruto ninpouchô,2004-04-07,Canonico
1164,13,2,79,Rimitto bucchigiri!: Hikari to yami,2004-04-14,Canonico
1165,13,2,80,"Sandaime yo, towa ni......!!",2004-04-21,Canonico
1166,14,2,81,Asagiri no kikyou,2004-05-05,Canonico
1167,14,2,82,Sharingan vs Sharingan!!,2004-05-12,Canonico
1168,14,2,83,"Oo, nô! Jiraiya no jonan, Naruto no sainan",2004-05-19,Canonico
1169,14,2,84,Unare Chidori Hoero Sasuke,2004-05-26,Canonico
1170,14,2,85,"Orokanaru otouto yo urame, nikume!",2004-06-02,Canonico
1171,14,2,86,Shugyou kaishi Ore wa zettê tsuyokunaru!,2004-06-09,Canonico
1172,14,2,87,Konjou!!! Warero mizufuusen,2004-06-16,Canonico
1173,14,2,88,Konoha mâku to hitai ate,2004-06-23,Canonico
1174,14,2,89,Hamon,2004-06-30,Canonico
1175,14,2,90,Ikari bakuhatsu! Yurusanêttebayo,2004-07-07,Canonico
1176,14,2,91,Shodai Hokage no isan Shi o yobu kubikazari,2004-07-14,Canonico
1177,14,2,92,YES ka! NO ka! Tsunade no kaitô,2004-07-21,Canonico
1178,14,2,93,Kôshô ketsuretsu!!,2004-07-28,Canonico
1179,14,2,94,Kurae! Ikari no Rasengan,2004-08-04,Canonico
1180,14,2,95,The Fifth Hokage! A Life on the Line,2004-08-11,Canonico
1181,14,2,96,Sansukumi no tatakai,2004-08-18,Canonico
1182,14,2,97,Naruto no yukemuri chin dôchû,2004-08-25,Canonico
1183,14,2,98,Tsunade's Warning: Ninja No More!,2004-09-01,Canonico
1184,14,2,99,Hi no ishi o tsugumono,2004-09-08,Canonico
1185,14,2,100,Nekketsu shitei no kizuna ~ otoko ga nindô o tsuranuku toki ~,2004-09-15,Canonico
1186,108,2,101,"Mitai, shiritai, tashikametai Kakashi sensei no sugao",2004-09-22,Filler
1187,109,2,102,Iza shinninmu Giri to jinjou to chakoku o sukue!,2004-09-29,Filler
1188,109,2,103,Naruto gekichin!? Inbou uzumaku daiunabara,2004-10-06,Filler
1189,109,2,104,Hashire Idate! Arashi o yobu haran no Nagishima!!,2004-10-13,Filler
1190,109,2,105,Gôru chokuzen! Raimei todoroku daigekitou,2004-10-20,Filler
1191,109,2,106,Todokuka Idate! Shinnen no rasuto supâto,2004-10-27,Filler
1192,15,2,107,"Omae to tatakaitai! Tsui ni gekitotsu, Sasuke vs Naruto",2004-11-03,Canonico
1193,15,2,108,Mienai kiretsu,2004-11-10,Canonico
1194,15,2,109,Oto no sasoi,2004-11-17,Canonico
1195,15,2,110,Kessei! Teppeki no fômêshon,2004-11-24,Canonico
1196,15,2,111,Sesshoku Otoyoninshuu no jitsuryoku,2004-12-01,Canonico
1197,15,2,112,Ikinari nakamaware? Shikamaru shoutai pinchi,2004-12-08,Canonico
1198,15,2,113,Pawâ zenkai! Moero chouji,2004-12-15,Canonico
1199,15,2,114,Saraba tomo yo...! Sore demo ore wa shinjiteru,2004-12-22,Canonico
1200,15,2,115,Omae no aite wa kono ore da!,2004-12-29,Canonico
1201,15,2,116,Shikai 360 do Byakugan no shikaku,2005-01-05,Canonico
1202,15,2,117,Makerarenai riyuu,2005-01-12,Canonico
1203,15,2,118,Dakkan: Ma ni awanakatta utsuwa,2005-01-19,Canonico
1204,15,2,119,Shissaku! Aratanaru teki,2005-01-26,Canonico
1205,15,2,120,Unare! Hoero! Kyuukyoku no taggu,2005-02-02,Canonico
1206,15,2,121,Sorezore no tatakai,2005-02-09,Filler
1207,15,2,122,Feiku! Otoko Shikamaru Kishi kaisei no kake,2005-02-16,Canonico
1208,15,2,123,Konoha no aoki yajuu kenzan!,2005-02-23,Canonico
1209,15,2,124,Yajuu sakuretsu! Hajikero futtobe tsukinukero!,2005-03-02,Canonico
1210,15,2,125,Konoha doumeikoku Suna no shinobi,2005-03-09,Canonico
1211,15,2,126,Saikyou taiketsu! Gaara vs Kimimaro!!,2005-03-16,Canonico
1212,15,2,127,Shuunen no ichigeki! Sawarabi no mai,2005-03-23,Canonico
1213,15,2,128,Todokanai sakebi,2005-03-30,Canonico
1214,15,2,129,Itachi to Sasuke Toosugiru sonzai,2005-04-06,Canonico
1215,15,2,130,Chichi to ko Hibiwareta kamon,2005-04-13,Canonico
1216,15,2,131,Kaigen Mangekyou sharingan no himitsu,2005-04-20,Canonico
1217,15,2,132,Tomoyo!,2005-04-27,Canonico
1218,15,2,133,Namida no houkou! Omae wa ore no tomodachi da,2005-05-04,Canonico
1219,15,2,134,Namidaame no ketsumatsu,2005-05-11,Filler
1220,15,2,135,Mamorenakatta yakusoku,2005-05-18,Canonico
1221,16,2,136,Deep Cover?! A Super S-Ranked Mission,2005-05-25,Filler
1222,16,2,137,Bugaisha no machi Fuuma ichizoku no kage,2005-06-01,Filler
1223,16,2,138,Kiyoki uragiri Hakanaki negai,2005-06-08,Filler
1224,16,2,139,Kyoufu! Orochimaru no yakata,2005-06-15,Filler
1225,16,2,140,Futatsu no kodou Kabuto no wana,2005-06-22,Filler
1226,16,2,141,Sakura no ketsui,2005-06-29,Filler
1227,16,2,142,The Three Villains from the Maximum Security Prison,2005-07-06,Filler
1228,16,2,143,Hashire Tonton! Omae no hana ga tayori dattebayo,2005-07-13,Filler
1229,16,2,144,Shinsei sanningumi Futari to ippiki!,2005-07-20,Filler
1230,16,2,145,Sakuretsu! Nyû fômêshon inoshikachou,2005-07-27,Filler
1231,16,2,146,Nokosareta yabou Orochimaru no kage,2005-08-03,Filler
1232,16,2,147,Innen no taiketsu! Omae ni ore wa taosanee,2005-08-10,Filler
1233,16,2,148,The Search for the Rare Bikochu Beetle!,2005-08-17,Filler
1234,16,2,149,What's the Difference? Don't All Insects Look Alike?,2005-08-24,Filler
1235,16,2,150,A Battle of the Bugs! The Deceivers and the Deceived!,2005-08-31,Filler
1236,16,2,151,"Blaze Away, Byakugan! This Is My Ninja Way!",2005-09-07,Filler
1237,16,2,152,Sei aru mono e no sousoukyoku,2005-09-14,Filler
1238,16,2,153,Kokoro ni todoke! Ai no tekken,2005-09-21,Filler
1239,16,2,154,Byakugan no tenteki,2005-09-28,Filler
1240,16,2,155,Shinobi yoru an'un,2005-10-05,Filler
1241,16,2,156,Gyakushuu no raiga,2005-10-12,Filler
1242,16,2,157,Hashire!!! Seimei no karê,2005-10-19,Filler
1243,16,2,158,Follow My Lead! The Great Survival Challenge,2005-10-26,Filler
1244,16,2,159,The Bounty Hunter from the Wilderness,2005-11-02,Filler
1245,16,2,160,Eru ka erareru ka!? Okkêdera no kettou,2005-11-09,Filler
1246,16,2,161,Sankyaku kenzan Ao no Yajuu? Moujuu? ...Chinjuu?,2005-11-16,Filler
1247,16,2,162,Shiroki noroi no musha,2005-11-23,Filler
1248,16,2,163,Sakushi Koumei no omowaku,2005-11-30,Filler
1249,16,2,164,Ososugita suketto,2005-12-07,Filler
1250,16,2,165,Naruto shisu,2005-12-14,Filler
1251,16,2,166,Todomatta mama no jikan,2005-12-21,Filler
1252,16,2,167,Shirasagi no habataku jikan,2005-12-28,Filler
1253,16,2,168,Moero Zundou! Mazete nobashite yude agero!,2006-01-04,Filler
1254,16,2,169,Kioku Ushinawareta pêji,2006-01-11,Filler
1255,16,2,170,Shougeki Tozasareta doa,2006-01-18,Filler
1256,16,2,171,Sennyuu Shikumareta torappu,2006-01-25,Filler
1257,16,2,172,Zetsubou Hikisakareta hâto,2006-02-01,Filler
1258,16,2,173,Kaisen Tokihanatareta pawâ,2006-02-08,Filler
1259,16,2,174,Arienêttebayo! Serebu ninpou Kinton no jutsu,2006-02-15,Filler
1260,16,2,175,The Treasure Hunt Is On!,2006-02-22,Filler
1261,16,2,176,"Run, Dodge, Zigzag! Chase or Be Chased!",2006-03-01,Filler
1262,16,2,177,Oh!? Purîzu Misutâ Posutoman,2006-03-08,Filler
1263,16,2,178,Deai 'Hoshi' no na o motsu shounen,2006-03-15,Filler
1264,16,2,179,The Remembered Lullaby!,2006-03-22,Filler
1265,16,2,180,Hidden Jutsu! The Price of Ninja Art: Kujaku,2006-03-29,Filler
1266,16,2,181,Hoshikage: The Buried Truth,2006-04-05,Filler
1267,16,2,182,Reunion: The Remaining Time,2006-04-12,Filler
1268,16,2,183,The Star's Radiance,2006-04-19,Filler
1269,16,2,184,Kiba's Long Day,2006-04-26,Filler
1270,16,2,185,A Legend from the Hidden Leaf: The Onbaa!,2006-05-03,Filler
1271,16,2,186,Warau Shino,2006-05-10,Filler
1272,16,2,187,Open for Business! The Leaf Moving Service,2006-05-17,Filler
1273,16,2,188,Mystery of the Targeted Merchants,2006-05-24,Filler
1274,16,2,189,Limitless Supply of Ninja Tools,2006-05-31,Filler
1275,16,2,190,The Byakugan Sees the Blind Spot!,2006-06-07,Filler
1276,16,2,191,Shi no senkoku 'Kumori tokidoki hare',2006-06-14,Filler
1277,16,2,192,Ino Screams! Chubby Passion!,2006-06-21,Filler
1278,16,2,193,Viva Dojo Challenge! Youth Is All About Passion!,2006-06-28,Filler
1279,16,2,194,The Mysterious Curse of the Haunted Castle,2006-07-05,Filler
1280,16,2,195,"Daisan no choujuu, saidai no raibaru",2006-07-12,Filler
1281,16,2,196,Hot-Blooded Confrontation: Student vs. Sensei,2006-07-19,Filler
1282,16,2,197,Crisis: The Hidden Leaf 11 Gather!,2006-07-26,Filler
1283,16,2,198,The Anbu Gives Up? Naruto's Recollection,2006-08-02,Filler
1284,16,2,199,The Missed Target,2006-08-09,Filler
1285,16,2,200,The Powerful Helper,2006-08-16,Filler
1286,16,2,201,Tajuu torappu Hokai no kauntodaun,2006-08-23,Filler
1287,16,2,202,Honjitsu happyou! Ase to namida no besuto 5! Otanoshimi no bangai-hen mo aru-ttebayo supesharu,2006-08-30,Filler
1288,16,2,203,Kurenai no ketsudan Torinokosareta dai 8-han,2006-09-06,Filler
1289,16,2,204,Nerawareta Yakumo Fuuin sareta nouryoku,2006-09-13,Filler
1290,16,2,205,Kurenai no gokuhi ninmu: San-daime tono yakusoku,2006-09-20,Filler
1291,16,2,206,Genjutsu-ka genjitsu-ka Gokan wo seisuru mono,2006-09-27,Filler
1292,16,2,207,Fujirareta hazu no nouryoku,2006-10-04,Filler
1293,16,2,208,Meiki Kachou fuugetsu no omosa,2006-10-11,Filler
1294,16,2,209,Teki wa 'Shinobazu',2006-10-18,Filler
1295,16,2,210,Mayoi no mori,2006-10-25,Filler
1296,16,2,211,Honoo no kioku,2006-11-01,Filler
1297,16,2,212,Sorezore no michi,2006-11-08,Filler
1298,16,2,213,Ushinawareta kioku,2006-11-15,Filler
1299,16,2,214,Torimodoshita genjitsu,2006-11-22,Filler
1300,16,2,215,Keshisaritai kako,2006-11-29,Filler
1301,16,2,216,Kieta takumi Nerawareta Shukaku,2006-12-06,Filler
1302,16,2,217,Suna no doumeikoku Konoha no shinobi,2006-12-13,Filler
1303,16,2,218,Fuujiwareta suna Suiko no hangeki,2006-12-20,Filler
1304,16,2,219,Yomigaetta kyuukyoku heiki,2006-12-27,Filler
1305,16,2,220,Tabidachi,2007-01-03,Misto
1306,17,2,1,The Day I Became a Shinigami,2004-10-05,Canonico
1307,17,2,2,A Shinigami's Work,2004-10-12,Canonico
1308,17,2,3,"The Older Brother's Wish, the Younger Sister's Wish",2004-10-19,Canonico
1309,17,2,4,And Your Bird Can Speak,2004-10-26,Canonico
1310,17,2,5,Beat the Invisible Enemy!,2004-11-02,Canonico
1311,17,2,6,Fight to the Death! Ichigo vs. Ichigo,2004-11-09,Canonico
1312,17,2,7,Greetings from a Stuffed Toy,2004-11-16,Canonico
1313,17,2,8,"June 17, a Memory of Rain",2004-11-23,Canonico
1314,17,2,9,Unbeatable Enemy,2004-11-30,Canonico
1315,17,2,10,Assault on Trip at Sacred Ground!,2004-12-07,Canonico
1316,17,2,11,The Legendary Quincy,2004-12-14,Canonico
1317,17,2,12,A Gentle Right Arm,2004-12-21,Canonico
1318,17,2,13,Flower and Hollow,2004-12-28,Canonico
1319,17,2,14,"Back to Back, a Fight to the Death!",2005-01-04,Canonico
1320,17,2,15,Kon's Great Plan,2005-01-11,Canonico
1321,17,2,16,Encounter: Abarai Renji!,2005-01-18,Canonico
1322,17,2,17,Ichigo Dies!,2005-01-25,Canonico
1323,17,2,18,Torimodose! Shinigami no chikara!,2005-02-01,Canonico
1324,17,2,19,"Ichigo, Horô ni ochiru!",2005-02-08,Canonico
1325,17,2,20,Ichimaru Gin no kage,2005-02-15,Canonico
1326,18,2,21,Totsunyû! Shinigami no sekai,2005-03-01,Canonico
1327,18,2,22,Shinigami o nikumu otoko,2005-03-08,Canonico
1328,18,2,23,"Rukia shokei, 14-ka mae",2005-03-15,Canonico
1329,18,2,24,Kesshû! Gotei 13-tai,2005-03-22,Canonico
1330,18,2,25,Kyodai hôdan de chûô toppa?,2005-03-29,Canonico
1331,18,2,26,Kessei! Saiaku no taggu,2005-04-05,Canonico
1332,18,2,27,Hissatsu no ichigeki o hanate!,2005-04-12,Canonico
1333,18,2,28,Nerawareta Orihime,2005-04-19,Canonico
1334,18,2,29,Toppaseyo! Shinigami hôi-mô,2005-04-26,Canonico
1335,18,2,30,Tachihadakaru Renji,2005-05-03,Canonico
1336,18,2,31,Kiru tame no kakugo,2005-05-10,Canonico
1337,18,2,32,Hoshi to norainu,2005-05-17,Canonico
1338,18,2,33,Kiseki! Nazo no shin hîrô,2005-05-24,Canonico
1339,18,2,34,Yoake no sangeki,2005-05-31,Canonico
1340,18,2,35,Aizen ansatsu! Shinobiyoru yami,2005-06-07,Canonico
1341,18,2,36,"Zaraki Kenpachi, semaru!",2005-06-14,Canonico
1342,18,2,37,Ken no riyû,2005-06-21,Canonico
1343,18,2,38,Zettai zetsumei! Orareta Zangetsu,2005-06-28,Canonico
1344,18,2,39,Fujimi no otoko,2005-07-05,Canonico
1345,18,2,40,Ganju no mita Shinigami,2005-07-12,Canonico
1346,18,2,41,"Saikai, Ichigo to Rukia",2005-07-19,Canonico
1347,18,2,42,"Sunshin Yoruichi, mau!",2005-07-26,Canonico
1348,18,2,43,Hiretsuna Shinigami,2005-08-02,Canonico
1349,18,2,44,"Ishida, kyokugen no chikara!",2005-08-09,Canonico
1350,18,2,45,Genkai o koero!,2005-08-16,Canonico
1351,18,2,46,Jitsuroku! Shinigami no gakkô,2005-08-23,Canonico
1352,18,2,47,Adautsu monotachi,2005-08-30,Canonico
1353,18,2,48,"Hitsugaya, hoeru",2005-09-06,Canonico
1354,18,2,49,Rukia no akumu,2005-09-13,Canonico
1355,18,2,50,Yomigaeru shishi,2005-09-20,Canonico
1356,18,2,51,Shokei no asa,2005-09-27,Canonico
1357,18,2,52,"Renji, tamashî no chikai! Byakuya to no shitô",2005-10-04,Canonico
1358,18,2,53,"Ichimaru Gin no yûwaku, kuzusareta kakugo",2005-10-11,Canonico
1359,18,2,54,Hatasareru chikai! Rukia dakkan naruka!,2005-10-18,Canonico
1360,18,2,55,Saikyô no Shinigami! Kyûkyoku no shitei taiketsu,2005-10-25,Filler
1361,18,2,56,"Chôsoku no tatakai! Bu no megami, kessu",2005-11-01,Canonico
1362,18,2,57,"Senbonzakura, funsai! Ten wo tsuku Zangetsu",2005-11-08,Canonico
1363,18,2,58,"Kaihô! Kuroki yaiba, kiseki no chikara",2005-11-15,Canonico
1364,18,2,59,Shitô ketchaku! Shiroki hokori to kuroki omoi,2005-11-22,Canonico
1365,18,2,60,"Zetsubô no shinjitsu, furiushiro sareta kyôjin",2005-11-29,Canonico
1366,18,2,61,Aizen tatsu! Osorubeki yabô,2005-12-06,Filler
1367,18,2,62,Shûketsu seyo! Saikyô no Shinigami gundan,2005-12-13,Canonico
1368,18,2,63,"Rukia no ketsui, Ichigo no omoi",2005-12-20,Canonico
1369,19,2,64,"Shingakki, gense ni Renji ga yate kita!?",2006-01-17,Filler
1370,19,2,65,"Shinobi yoru kyôfu, 2-banme no giseisha",2006-01-24,Filler
1371,19,2,66,Toppa seyo! Meikyû ni hisomu wana,2006-01-31,Filler
1372,19,2,67,Shi no gêmu! Kieru kurasumeito,2006-02-07,Filler
1373,19,2,68,"Akuma no shôtai, akasa reta himitsu",2006-02-14,Filler
1374,19,2,69,So no na wa Baunto! Tamashî wo karu mono-tashi,2006-02-21,Filler
1375,19,2,70,Rukia no kikan! Daikô chîmu fukkatsu,2006-02-28,Filler
1376,19,2,71,Gekitotsu no toki! Kunishî ni semaru ma no te,2006-03-07,Filler
1377,19,2,72,Mizu no kôgeki! Tozasareta byôin kara no dasshutsu,2006-03-14,Filler
1378,19,2,73,Baunto shûketsu! Ugokidasu otoko,2006-03-21,Filler
1379,19,2,74,Eien o ikiru ichizoku no kioku,2006-03-28,Filler
1380,19,2,75,Jûichi-ban tai gekishin! Yomigaetta Shinigami,2006-04-04,Filler
1381,19,2,76,Chikara no gekitotsu! Furîdo VS Zangetsu,2006-04-11,Filler
1382,19,2,77,Kie nu on'nen! Kenpachi ga kitta Shinigami,2006-04-18,Filler
1383,19,2,78,Gotei jûsan-tai kyôgaku!! Rekishi ni umoreta shinjitsu,2006-04-25,Filler
1384,19,2,79,"Yoshino, shi o kaketa omoi",2006-05-02,Filler
1385,19,2,80,Kyôteki no kyûshû! Chîsana saishû bôei-sen!?,2006-05-09,Filler
1386,19,2,81,Hitsugaya ugoku! Osowareta machi,2006-05-16,Filler
1387,19,2,82,Ichigo VS Daruku! Shiroki yami no shutsugen,2006-05-23,Filler
1388,19,2,83,"Haîro no kage, dôru no himitsu",2006-05-30,Filler
1389,19,2,84,Daikô chîmu bunretsu? Uragitta Rukia,2006-06-06,Filler
1390,19,2,85,Namida no shitô! Rukia VS Orihime,2006-06-13,Filler
1391,19,2,86,Rangiku mau! Mienai teki o kire,2006-06-20,Filler
1392,19,2,87,Byakuya shôshû! Ugokidasu Gotei jusan-tai,2006-06-27,Filler
1393,19,2,88,Fuku-taichô zenmetsu!? Chika dôkutsu no wana,2006-07-04,Filler
1394,19,2,89,Saisen!? Ishida VS Nemu,2006-07-11,Filler
1395,19,2,90,"Abarai Renji, tamashî no bankai",2006-07-18,Filler
1396,19,2,91,"Shinigami to kuinshî, yomigaeru chikara",2006-07-25,Filler
1397,19,2,92,"Shinigami sekai e no totsunyû, futatabi",2006-08-01,Filler
1398,19,2,93,Baunto kyôshû! Gekishin no Gotei jûsan-tai,2006-08-08,Filler
1399,19,2,94,Hitsugaya no ketsui! Gekitotsu no toki semaru,2006-08-15,Filler
1400,19,2,95,Byakuya shutsujin! Kaze o saku sakura no mai,2006-08-22,Filler
1401,19,2,96,"Ichigo - Byakuya - Kariya, sankyoku no tatakai!",2006-08-29,Filler
1402,19,2,97,Hitsugaya shutsugeki! Mori nonaka no teki okire,2006-09-05,Filler
1403,19,2,98,Gekitotsu! Zaraki Kenpachi VS Ichinose Maki,2006-09-12,Filler
1404,19,2,99,Shinigami VS Shinigami! Bôsô suru chikara,2006-09-19,Filler
1405,19,2,100,Soi Fong shisu? Onmitsu kidô no saigo,2006-09-26,Filler
1406,19,2,101,Mayuri Bankai! Sawatari: Akuma no gekitotsu,2006-10-03,Filler
1407,19,2,102,Saigo no kuinshî! Bôhatsu suru chikara,2006-10-10,Filler
1408,19,2,103,"Ishida, genkai okoete ute!",2006-10-17,Filler
1409,19,2,104,Shitô Jû-ban-tai! Hyorinmaru o hanate,2006-10-24,Filler
1410,19,2,105,Kariya! Bakuhatsu eno kauntodaun,2006-10-31,Filler
1411,19,2,106,"Inochi to fukushû! Ishida, kyûkyoku no sentaku",2006-11-07,Filler
1412,19,2,107,Furi orosareta ha! Hametsu no shunkan,2006-11-14,Filler
1413,19,2,108,Dôkoku no baunto! Saigo no gekitotsu,2006-11-21,Filler
1414,19,2,109,"Ichigo to Rukia, kaiten suru omoi",2006-11-28,Filler
1415,20,2,110,Daikô-gyô saikai! Kyôfu no tenkôsei,2007-01-10,Canonico
1416,20,2,111,Kyôgaku! Oyaji tachi no shôtai,2007-01-17,Canonico
1417,20,2,112,"Tatakai no hajimari, kamen no gunzei to arankaru",2007-01-24,Canonico
1418,20,2,113,"Sekai hôkai eno jokyoku, Arankaru raishû",2007-01-31,Canonico
1419,20,2,114,"Saikai, Ichigo to Rukia to Shinigami tachi",2007-02-07,Canonico
1420,20,2,115,Tokumei! Yattekita Shinigami tachi,2007-02-14,Canonico
1421,20,2,116,"Ashiki hitomi, Aizen futatabi",2007-02-21,Canonico
1422,20,2,117,Rukia sentô kaishi! Kôritsuki shiroki ha,2007-02-28,Canonico
1423,20,2,118,Ikkaku bankai! Subete o kudaku chikara,2007-03-07,Canonico
1424,20,2,119,Zaraki-tai hiwa! Tsuiteru otoko-tachi,2007-03-14,Canonico
1425,20,2,120,Hitsugaya chiru! Kudaketa Hyorinmaru,2007-03-21,Canonico
1426,20,2,121,Clash! The Protector Vs. the Bearer,2007-03-28,Filler
1427,20,2,122,Vizard! The Power of the Awakened,2007-04-04,Canonico
1428,20,2,123,"Ichigo, Complete Hollowification?!",2007-04-11,Canonico
1429,20,2,124,Clash! The Black Bankai and the White Bankai,2007-04-18,Canonico
1430,20,2,125,Urgent Report! Aizen's Terrifying Plan!,2007-04-25,Canonico
1431,20,2,126,Uryu vs. Ryuken! Clash of the Parent-Child Quincies,2007-05-02,Canonico
1432,20,2,127,"Urahara's Decision, Orihime's Thoughts",2007-05-09,Canonico
1433,20,2,128,The Nightmare Arrancar! Team Hitsugaya Moves Out,2007-05-16,Canonico
1434,20,2,129,The Swooping Descent of the Dark Emissary! The Propagation of Malice,2007-05-23,Canonico
1435,20,2,130,The Invisible Enemy! Hitsugaya's Merciless Decision,2007-05-30,Canonico
1436,20,2,131,"Rangiku's Tears, the Sorrowful Parting of Brother and Sister",2007-06-06,Canonico
1437,20,2,132,"Hitsugaya, Karin and Soccer Ball",2007-06-13,Canonico
1438,20,2,133,Ikkaku's Hot-Blooded Kendo Tale,2007-06-20,Canonico
1439,20,2,134,"The Beautiful Patissier, Yumichika!",2007-06-27,Filler
1440,20,2,135,Kon Is Deceived! Rangiku on the Lookout..,2007-07-04,Canonico
1441,20,2,136,Civil War in Hueco Mondo! Ulquiorra's Death,2007-07-11,Filler
1442,20,2,137,"The Malicious Battle, Aizen's Trap",2007-07-18,Canonico
1443,20,2,138,Hueco Mondo Moves Again! Hitsugaya vs. Yammy,2007-07-25,Canonico
1444,20,2,139,"Ichigo vs. Grimmjow, the 11-second Battle",2007-08-01,Canonico
1445,20,2,140,"Ulquiorra's Scheme, the Moment When the Sun Sets",2007-08-08,Canonico
1446,20,2,141,"Goodbye..., Kurosaki-kun",2007-08-15,Canonico
1447,20,2,142,Strict Order! The Forbidden Rescue of Orihime Inoue,2007-08-22,Canonico
1448,20,2,143,Grimmjow Revived,2007-08-29,Canonico
1449,20,2,144,"Ishida and Chad, the Quickening of a New Power",2007-09-05,Canonico
1450,20,2,145,The Espada Gather! Aizen's Royal Assembly,2007-09-12,Canonico
1451,20,2,146,The Name Is Nel! The Appearance of the Strange Arrancar,2007-09-19,Canonico
1452,20,2,147,Forest of Menos! Search for the Missing Rukia,2007-09-26,Canonico
1453,20,2,148,"Ashido, the Soul Reaper Who Came from the Past",2007-10-03,Canonico
1454,20,2,149,"Through the Crumbling Forest, a Million Menos",2007-10-10,Canonico
1455,20,2,150,Oath! Back Here Alive Again,2007-10-17,Canonico
1456,20,2,151,The Raging Storm! Encounter with the Dancing Arrancar,2007-10-24,Canonico
1457,20,2,152,Ichigo Strikes Back! This Is My Bankai,2007-10-31,Canonico
1458,20,2,153,The Devilish Research! Szayel Aporro's Plan,2007-11-07,Canonico
1459,20,2,154,"Rukia to Kaien, kanashimi no saikai",2007-11-14,Canonico
1460,20,2,155,Rukia hangeki! Kesshi no kidou o hanate,2007-11-21,Canonico
1461,20,2,156,"Ishida & Pesche, the United Attack of Friendship",2007-11-28,Canonico
1462,20,2,157,"Ishida's Trump Card, Seele Schneider",2007-12-05,Canonico
1463,20,2,158,"Right Arm of the Giant, Left Arm of the Devil",2007-12-12,Canonico
1464,20,2,159,Yasutora Sado Dies! Orihime's Tears,2007-12-19,Canonico
1465,20,2,160,"Testament, Your Heart Is Right Here...",2007-12-26,Canonico
1466,20,2,161,"The Cruel Arrancar, Ulquiorra's Provocation",2008-01-02,Canonico
1467,20,2,162,"Szayel Aporro Laughs, the Net Trapping Renji Is Complete",2008-01-09,Canonico
1468,20,2,163,"Shinigami and Quincy, the Battle of Madness",2008-01-16,Canonico
1469,20,2,164,"Ishida's Strategy, the 20-second Offense and Defense",2008-01-23,Canonico
1470,20,2,165,Murderous Intent! The Joyful Grimmjow,2008-01-30,Canonico
1471,20,2,166,Desperate Effort vs. Desperate Effort! The Hollowized Ichigo,2008-02-06,Canonico
1472,20,2,167,"The Moment of Conclusion, the End of Grimmjow",2008-02-13,Canonico
1473,110,2,168,The New Captain Appears! His Name Is Shusuke Amagai,2008-02-20,Filler
1474,110,2,169,"New Development, the Dangerous Transfer Student Appears!",2008-02-27,Filler
1475,110,2,170,"Desperate Struggle Under the Moonlit Night, the Mysterious Assassin and Zanpakuto",2008-03-05,Filler
1476,110,2,171,The Profusion of Blooming Flowers,2008-03-12,Filler
1477,110,2,172,Kibune Goes to War! The Violent Wind That Rages,2008-03-19,Filler
1478,110,2,173,The Appearance of the Great Evil! The Darkness in the House of Kasumioji,2008-03-26,Filler
1479,110,2,174,Break the Mirror's Boundary! Ichigo's Captivity,2008-04-02,Filler
1480,110,2,175,"The Revenging Assassin, Ichigo Is Targeted",2008-04-09,Filler
1481,110,2,176,Mystery! The Sword-Consuming Assassin,2008-04-16,Filler
1482,110,2,177,The Reversal of Rukia! The Rampaging Blade,2008-04-23,Filler
1483,110,2,178,"The Nightmare Which Is Shown, Ichigo's Inside the Mirror",2008-04-30,Filler
1484,110,2,179,Confrontation?! Amagai vs. Gotei 13,2008-05-07,Filler
1485,110,2,180,"The Princess' Decision, the Sorrowful Bride",2008-05-14,Filler
1486,110,2,181,The 2nd Division Sorties! Ichigo Is Surrounded,2008-05-21,Filler
1487,110,2,182,"Amagai's True Strength, Zanpakuto Is released!",2008-05-28,Filler
1488,110,2,183,The Darkness Which Moves! Kibune's True Colors,2008-06-04,Filler
1489,110,2,184,"Kira and Kibune, Offense and Defense of the 3rd Division",2008-06-11,Filler
1490,110,2,185,Ice and Flame! Fierce Fight of Amagai vs. Hitsugaya,2008-06-18,Filler
1491,110,2,186,Sortie Orders! Suppress the House of Kasumioji,2008-06-25,Filler
1492,110,2,187,Ichigo Rages! The Assassin's Secret,2008-07-02,Filler
1493,110,2,188,Duel! Amagai vs. Ichigo,2008-07-09,Filler
1494,110,2,189,The Fallen Shinigami's Pride,2008-07-16,Filler
1495,111,2,190,"Hueco Mundo Chapter, Restart!",2008-07-23,Canonico
1496,111,2,191,"The Frightening Banquet, Szayel Aporro Theater",2008-07-30,Canonico
1497,111,2,192,"Nel's Secret, a Busty Beauty Joins the Battle!?",2008-08-06,Canonico
1498,111,2,193,"Irresistible, Puppet Show of Terror",2008-08-13,Canonico
1499,111,2,194,Nelliel's Past,2008-08-20,Canonico
1500,111,2,195,The Ultimate Union! Pesche's Seriousness,2008-08-27,Canonico
1501,111,2,196,Joining the Battle! The Strongest Shinigami Army Appears,2008-09-03,Canonico
1502,111,2,197,"Byakuya's Bankai, the Quiet Anger",2008-09-10,Canonico
1503,111,2,198,"The Two Scientists, Mayuri's Trap",2008-09-17,Canonico
1504,111,2,199,"Holy Birth, the Resurrected Szayel Aporro",2008-09-24,Canonico
1505,111,2,200,The Hardest Body!? Cut Down Nnoitra,2008-10-01,Filler
1506,111,2,201,Nnoitra Released! Multiplying Arms,2008-10-08,Canonico
1507,111,2,202,Fierce Fighting Conclusion! Who's the Strongest?,2008-10-15,Canonico
1508,111,2,203,Karakura Town Gathers! Aizen Versus the Soul Reapers,2008-10-22,Canonico
1509,111,2,204,Ichigo's Seppuku Persuasion Strategy,2008-10-29,Canonico
1510,111,2,205,Thump! A Kemari Tournament Filled with Hollows,2008-11-05,Canonico
1511,111,2,206,The Past Chapter Begins! The Truth from 110 Years Ago,2008-11-12,Canonico
1512,111,2,207,"12th Division's New Captain, Kisuke Urahara",2008-11-19,Canonico
1513,111,2,208,Aizen and the Genius Boy,2008-11-26,Canonico
1514,111,2,209,"Muguruma 9th Division, Moves Out",2008-12-03,Canonico
1515,111,2,210,Hiyori Dies? The Beginning of Tragedy,2008-12-10,Canonico
1516,111,2,211,Betrayal! Aizen's Secret Maneuvers,2008-12-17,Canonico
1517,111,2,212,Rescue Hirako! Aizen vs. Urahara,2008-12-24,Canonico
1518,111,2,213,"The Soul Burial Detective, Karakura Riser Is Born",2008-12-31,Filler
1519,111,2,214,Karakuraizâ saigo no hi,2009-01-07,Filler
1520,111,2,215,Defend Karakura Town! Entire Appearance of the Shinigami,2009-01-14,Canonico
1521,111,2,216,Elite! The Four Shinigami,2009-01-21,Canonico
1522,111,2,217,Beautiful Little Devil Charlotte,2009-01-28,Canonico
1523,111,2,218,"Kira, the Battle Within Despair",2009-02-04,Filler
1524,111,2,219,Hisagi's Shikai! The Name Is...,2009-02-11,Canonico
1525,111,2,220,Ikkaku Falls! The Shinigami's Crisis,2009-02-18,Canonico
1526,111,2,221,The Full Showdown! Shinigami vs. Espada,2009-02-25,Filler
1527,111,2,222,The Most Evil Tag!? Soifon & Omaeda,2009-03-04,Canonico
1528,111,2,223,A Miraculous Body! Ggio Releases,2009-03-11,Canonico
1529,111,2,224,3 vs. 1 Battle! Rangiku's Crisis,2009-03-18,Canonico
1530,111,2,225,All Lieutenants Annihilated! The Terrifying Demonic Beast,2009-03-25,Canonico
1531,111,2,226,Fierce Fighting Concludes? Towards a New Battle!,2009-04-01,Canonico
1532,111,2,227,Wonderful Error,2009-04-08,Filler
1533,111,2,228,Summer! Sea! Swimsuit Festival!!,2009-04-15,Canonico
1534,111,2,229,Cry of the Soul? The Rug Shinigami is Born!,2009-04-22,Canonico
1535,21,2,230,A New Enemy! The Materialization of Zanpakuto,2009-07-28,Filler
1536,21,2,231,"Byakuya, Disappearing with the Cherry Blossoms",2009-08-04,Filler
1537,21,2,232,Sode no Shirayuki vs. Rukia! Confused Heart,2009-08-11,Filler
1538,21,2,233,Zangetsu Becomes an Enemy,2009-08-18,Filler
1539,21,2,234,Renji Surprised?! The Two Zabimarus,2009-08-25,Filler
1540,21,2,235,Clash! Hisagi vs. Kazeshini,2009-09-01,Filler
1541,21,2,236,Release! The New Getsuga Tensho,2009-09-08,Filler
1542,21,2,237,"Soi Fon, Surrounding the Zanpakuto",2009-09-15,Filler
1543,21,2,238,Friendship? Hatred? Haineko & Tobiume,2009-09-22,Filler
1544,21,2,239,The Awakening Hyorinmaru! Hitsugaya's Fierce Fight,2009-09-29,Filler
1545,21,2,240,Byakuya's Betrayal,2009-10-06,Filler
1546,21,2,241,For the Sake of Pride! Byakuya vs. Renji,2009-10-13,Filler
1547,21,2,242,"Shinigami and Zanpakuto, Total Sortie",2009-10-20,Filler
1548,21,2,243,One-to-One Fight! Ichigo vs. Senbonzakura,2009-10-27,Filler
1549,21,2,244,The Long Awaited... Kenpachi Appears!,2009-11-03,Filler
1550,21,2,245,Pursue Byakuya! The Confused Gotei Divisions,2009-11-10,Filler
1551,21,2,246,Special Mission! Rescue Captain Commander Yamamoto!,2009-11-17,Filler
1552,21,2,247,Deceived Shinigami! The World Collapse Crisis,2009-11-24,Filler
1553,21,2,248,Dragon of Ice and Dragon of Flame! The Strongest Showdown!,2009-12-01,Filler
1554,21,2,249,Senbonzakura's Bankai! Offense and Defense of the Living World,2009-12-08,Filler
1555,21,2,250,"That Man, for the Sake of the Kuchiki",2009-12-15,Filler
1556,21,2,251,Dark History! The Worst Shinigami Is Born,2009-12-22,Filler
1557,21,2,252,"Byakuya, the Truth Behind His Betrayal",2009-12-29,Filler
1558,21,2,253,Muramasa's True Identity Revealed,2010-01-05,Filler
1559,21,2,254,"Byakuya and Renji, the 6th Division Returns",2010-01-12,Filler
1560,21,2,255,Final Chapter - Zanpakuto the Alternate Tale,2010-01-19,Filler
1561,21,2,256,The Angered Byakuya! The Collapse of the Kuchiki House,2010-01-26,Filler
1562,21,2,257,A New Enemy! The True Nature of the Sword Fiends,2010-02-02,Filler
1563,21,2,258,"Stray Snake, Tortured Monkey",2010-02-09,Filler
1564,21,2,259,Terror! The Monster That Lurks Underground,2010-02-16,Filler
1565,21,2,260,Conclusion!? Hisagi vs. Kazeshini,2010-02-23,Filler
1566,21,2,261,The Person with the Unknown Ability! Orihime Is Targeted,2010-03-02,Filler
1567,21,2,262,Haineko Cries! The Tragic Sword Fiend,2010-03-09,Filler
1568,21,2,263,Imprisonment?! Senbonzakura & Zabimaru,2010-03-16,Filler
1569,21,2,264,Battle of the Females? Katen Kyokotsu vs. Nanao!,2010-03-23,Filler
1570,21,2,265,Evolution?! The Menace of the Final Sword Fiend,2010-03-30,Filler
1571,22,2,266,"Ichigo vs. Ulquiorra, Restart",2010-04-13,Canonico
1572,22,2,267,Connected Hearts! The Left Fist of Certain Death,2010-04-20,Canonico
1573,22,2,268,"Hatred and Jealousy, Orihime's Dilemma",2010-04-27,Canonico
1574,22,2,269,"Ichigo and Uryu, Bonded Back to Back",2010-05-04,Canonico
1575,22,2,270,"Beginning of Despair... Ichigo, the Unreachable Blade",2010-05-11,Canonico
1576,22,2,271,"Ichigo Dies! Orihime, the Cry of Sorrow!",2010-05-18,Canonico
1577,22,2,272,"Ichigo vs. Ulquiorra, Conclusion!",2010-05-25,Canonico
1578,22,2,273,Fury of the Shark! Harribel's Release,2010-06-01,Canonico
1579,22,2,274,"Hitsugaya, the Desperate Hyoten Hyakkaso!",2010-06-08,Canonico
1580,22,2,275,"The Approaching Breath of Death, the King Who Rules Over Death!",2010-06-15,Canonico
1581,22,2,276,"One Hit Kill, Soifon, Bankai!",2010-06-22,Canonico
1582,22,2,277,Climax! Kyoraku vs. Starrk!,2010-06-29,Canonico
1583,22,2,278,The Nightmare Returns... Revival of the Espada,2010-07-06,Canonico
1584,22,2,279,Hirako and Aizen... The Reunion of Fate!,2010-07-13,Canonico
1585,22,2,280,"Hisagi and Tosen, the Moment of Parting",2010-07-20,Canonico
1586,22,2,281,"Crown of Lies, Barragan's Grudge",2010-07-27,Canonico
1587,22,2,282,"Power of the Soul! Los Lobos, Attack!",2010-08-03,Canonico
1588,22,2,283,"Starrk, the Lone Battle",2010-08-10,Canonico
1589,22,2,284,"Chain of Sacrifice, Harribel's Past",2010-08-17,Canonico
1590,22,2,285,The Hundred-Year Grudge! Hiyori's Revenge,2010-08-24,Canonico
1591,22,2,286,Ichigo's Return! Protect Karakura Town,2010-08-31,Filler
1592,22,2,287,Side Story! Ichigo and the Magic Lamp,2010-09-07,Canonico
1593,22,2,288,"The Final Trump Card! Ichigo, Towards the Decisive Battle",2010-09-14,Canonico
1594,22,2,289,Byakuya vs. Kenpachi?! The Melee Commences,2010-09-21,Canonico
1595,22,2,290,For the Sake of Justice?! The Man Who Deserted the Shinigami,2010-09-28,Canonico
1596,22,2,291,"Desperate Struggle with Aizen! Hirako, Shikai!",2010-10-05,Canonico
1597,22,2,292,All Out War! Aizen vs. Shinigami,2010-10-12,Filler
1598,22,2,293,"Hitsugaya, Enraged! Blade of Hatred!",2010-10-19,Canonico
1599,22,2,294,Impossible to Attack? The Sealed Genryusai!,2010-10-26,Canonico
1600,22,2,295,It's All a Trap... Engineered Bonds!,2010-11-02,Canonico
1601,22,2,296,The Shocking Truth... The Mysterious Power Within Ichigo!,2010-11-09,Canonico
1602,22,2,297,The Extending Blade?! Ichigo vs. Gin!,2010-11-16,Canonico
1603,22,2,298,Film! Festival! Shinigami Film Festival!,2010-11-23,Canonico
1604,22,2,299,Theatre Opening Commemoration! Hell Chapter: Prologue,2010-11-30,Canonico
1605,22,2,300,Urahara Appears! Stop Aizen!,2010-12-07,Canonico
1606,22,2,301,Ichigo Loses His Fighting Spirit!? Gin's Expectation!,2010-12-14,Canonico
1607,22,2,302,The Final Getsuga Tensho!? Ichigo's Training!,2010-12-21,Canonico
1608,22,2,303,Real World and Shinigami! The New Year Special,2010-12-28,Canonico
1609,22,2,304,Gaiden Again! This Time's Enemy Is a Monster?,2011-01-04,Canonico
1610,22,2,305,"Delusion Roars! Hisagi, Towards the Hot Springs Inn!",2011-01-11,Canonico
1611,22,2,306,For the Sake of Protecting! Ichigo vs. Tensa Zangetsu,2011-01-18,Canonico
1612,22,2,307,"Emergency Situation! Aizen, New Evolution!",2011-01-25,Canonico
1613,22,2,308,Sayonara... Rangiku,2011-02-01,Canonico
1614,22,2,309,"Fierce Fighting Conclusion! Release, the Final Getsuga Tensho!",2011-02-08,Canonico
1615,22,2,310,Ichigo's Resolution! The Price of the Fierce Battle,2011-02-15,Canonico
1616,22,2,311,The Soul Detective! Karakuraizer Takes Off Again!,2011-02-22,Filler
1617,22,2,312,Inaguration! The Brand New 2nd Division Captain,2011-03-01,Canonico
1618,22,2,313,The Man Who Risked His Life in the 11th Division,2011-03-08,Canonico
1619,22,2,314,Kon Saw It! The Secret of a Beautiful Office Lady,2011-03-15,Canonico
1620,22,2,315,Yachiru's Friend! The Shinigami of Justice Appears!,2011-03-22,Canonico
1621,22,2,316,Toshiro Hitsugaya's Holiday,2011-03-29,Canonico
1622,22,2,317,Unusual Incident in Seireitei?! Gotei 13 Invading Army Arc!,2011-04-05,Canonico
1623,22,2,318,Renji vs. Rukia?! Battle with Comrades!,2011-04-12,Filler
1624,22,2,319,Ichigo's Capture Net! Escape from Soul Society!,2011-04-19,Filler
1625,22,2,320,"Gotei 13, Gathering in the Real World!",2011-04-26,Canonico
1626,22,2,321,"Showdown of Mutual Self, Ikkaku vs. Ikkaku!",2011-05-03,Canonico
1627,22,2,322,Clash! Rukia vs. Rukia!,2011-05-10,Canonico
1628,22,2,323,Protect Ichigo! Nozomi's Determination,2011-05-17,Canonico
1629,22,2,324,Recapture Seireitei! The Captains Move!,2011-05-24,Canonico
1630,22,2,325,For the Sake of the Believers! Byakuya vs. Hitsugaya!,2011-05-31,Canonico
1631,22,2,326,"The Two Hinamori, Hitsugaya's Resolution",2011-06-07,Canonico
1632,22,2,327,Pride of the Kuchiki Family! Byakuya vs. Byakuya!,2011-06-14,Canonico
1633,22,2,328,"Defeat Kageroza! Shinigami, All-Out War!",2011-06-21,Canonico
1634,22,2,329,The Forbidden Research... Nozomi's Hidden Secret!,2011-06-28,Canonico
1635,22,2,330,I Want to Live... Nozomi's Zanpakuto,2011-07-05,Canonico
1636,22,2,331,For the Sake of Fighting! The Awakened Nozomi!,2011-07-12,Canonico
1637,22,2,332,"The Most Evil Reigai, Appears in the Real World!",2011-07-19,Canonico
1638,22,2,333,Destroy Nozomi?! Genrysai's Decision,2011-07-26,Canonico
1639,22,2,334,"The Depleting Reiatsu! Ichigo, Death Struggle of the Soul!",2011-08-02,Canonico
1640,22,2,335,Hiding in the Dangai? Another Ichigo?!,2011-08-09,Canonico
1641,22,2,336,"Pursue Kageroza! Technological Development Department, Infiltration!",2011-08-16,Canonico
1642,22,2,337,The Developer of the Modified Souls,2011-08-23,Canonico
1643,22,2,338,"Kon's Thoughts, Nozomi's Thoughts",2011-08-30,Canonico
1644,22,2,339,Protect Ichigo! The Bonds of Friends!,2011-09-06,Canonico
1645,22,2,340,Reigai vs. Original! The Fierce Fighting for Gambled Pride!,2011-09-13,Filler
1646,22,2,341,"Invading Army Arc, Final Conclusion!",2011-09-20,Canonico
1647,22,2,342,Thank You,2011-09-27,Canonico
1648,22,2,343,"3rd Year High School Student! Dressed Up, and a New Chapter Begins!",2011-10-04,Canonico
1649,22,2,344,"A Dispute in School?! Ichigo and Uryu, Fight Together!",2011-10-11,Canonico
1650,22,2,345,Uryu Is Attacked! A Threat Draws Near the Friends!,2011-10-18,Canonico
1651,22,2,346,The Man with the Fullbring Ability: Kugo Ginjo,2011-10-25,Canonico
1652,22,2,347,A Crisis Sneaking Up on the Kurosaki Family?! Ichigo's Confusion!,2011-11-01,Canonico
1653,22,2,348,"Power of the Substitute Badge, Ichigo's 'Pride'!",2011-11-08,Canonico
1654,22,2,349,Next Target! The Devil's Hand Aims at Orihime!,2011-11-15,Canonico
1655,22,2,350,The Man Who Killed the Shinigami Substitute?! Tsukishima Makes His Move,2011-11-22,Canonico
1656,22,2,351,Fullbring! The Detested Power!,2011-11-29,Canonico
1657,22,2,352,Tsukishima Attacks! The Training Has Been Thwarted,2011-12-06,Canonico
1658,22,2,353,"Ichigo, Mastering the Fullbring!",2011-12-13,Canonico
1659,22,2,354,Ichigo vs. Ginjo! To the Game's Space,2011-12-20,Canonico
1660,22,2,355,Shinigami at War! New Year in Seireitei Special!,2011-12-27,Canonico
1661,22,2,356,Friend or Foe?! Ginjo's True Intentions!,2012-01-03,Canonico
1662,22,2,357,"Tsukishima's Ability, the Danger Is Drawing Near!",2012-01-10,Canonico
1663,22,2,358,Clash!? Xcution Attacks Ginjo,2012-01-17,Canonico
1664,22,2,359,The Sorrowful Battle! Ichigo vs. Sado & Orihime,2012-01-24,Canonico
1665,22,2,360,Ichigo vs Uryu?! Who is the Traitor?!,2012-01-31,Canonico
1666,22,2,361,"A New Appearance! The Gotei 13, Arrives!",2012-02-07,Canonico
1667,22,2,362,Revival! Substitute Shinigami: Ichigo Kurosaki!,2012-02-14,Canonico
1668,22,2,363,Fierce Fight! Shinigami vs. XCUTION!,2012-02-21,Canonico
1669,22,2,364,Desperate Struggle!? Byakuya's Troubled Memories,2012-02-28,Canonico
1670,22,2,365,Ichigo vs. Ginjo! Secret of the Substitute Badge,2012-03-06,Filler
1671,22,2,366,"Changing History, Unchanging Heart",2012-03-13,Canonico
1672,23,1,1,Mini Gokuu wa Obotchama! Boku Gohan Desu.,1989-04-26,Canonico
1673,23,1,2,Shijou Saikyou no Senshi wa Gokuu no Ani Datta!,1989-05-03,Canonico
1674,23,1,3,Yatta! Kore ga Chijou Saikyou no Combo Da!,1989-05-10,Canonico
1675,23,1,4,Pikkolo no Kirifuda! Gohan wa Nakimushikun,1989-05-17,Canonico
1676,23,1,5,Gokuu Shisu! Last Chance wa Ichido Dake,1989-05-24,Canonico
1677,23,1,6,Enmasama mo Bikkuri: Ano Yo de Fight,1989-05-31,Canonico
1678,23,1,7,Kyouryuu to Survival! Gohan no Tsurai Shugyou,1989-06-07,Canonico
1679,23,1,8,Tsuki no Kagayaku Yoru ni Daihenshin! Gohan Power no Himitsu,1989-06-14,Canonico
1680,23,1,9,Gomen ne Robot-san Sabaku ni Kieta Namida.,1989-06-21,Canonico
1681,23,1,10,Naku na Gohan! Hajimete no Tatakai,1989-06-28,Canonico
1682,23,1,11,Uchuuichi no Kyousenshi Saiyajin Mezameru!,1989-07-05,Canonico
1683,23,1,12,Hebi no Michi de Inemuri Gokuu ga Okkochiru,1989-07-12,Canonico
1684,23,1,13,Te wo Dasu na! Enmasama no Himitsu no Kudamono,1989-07-19,Canonico
1685,23,1,14,Amai Yuuwaku! Hebihimesama no Omotenashi,1989-07-26,Canonico
1686,23,1,15,Pikkolo kara no Dasshutsu! Arashi wo Yobu Gohan,1989-08-02,Canonico
1687,23,1,16,Hashire Gohan! Chichi no Matsu Natsukashi no Paozu Yama,1989-08-09,Canonico
1688,23,1,17,Asu Naki Machi! Shouri e no Toui Michinori,1989-08-16,Canonico
1689,23,1,18,Shuuten Hebi no Michi! Omee Kaiousama ka?,1989-08-23,Canonico
1690,23,1,19,Juuryoku to no Tatakai! Baburusukun wo Tsukamaero,1989-08-30,Canonico
1691,23,1,20,Yomigaeru Saiyajin Densetsu! Gokuu no Roots,1989-09-06,Canonico
1692,23,1,21,Ide yo Shenron! Saiyajin Tsui ni Chikyuu Touchaku,1989-09-13,Canonico
1693,23,1,22,Nna Baka na! Tsuchi Kara Umareta Saibaiman,1989-09-20,Canonico
1694,23,1,23,Yamucha Shisu! Osorubeshi Saibaiman,1989-09-27,Canonico
1695,23,1,24,Sayonara Tensan! Chaozu no Sutemi no Senpou,1989-10-04,Canonico
1696,23,1,25,Tenshinhan Zekkyou!! Kore ga Saigo no Kikouhou Da,1989-10-11,Canonico
1697,23,1,26,Hitasura Matte Sanjikan! Dangan Hikou no Kintoun,1989-10-18,Canonico
1698,23,1,27,Boku ni Makasete! Gohan: Ikari no Daibakuhatsu,1989-10-25,Canonico
1699,23,1,28,Saiyajin no Moui! Kamisama mo Pikkolo mo Shinda,1989-11-01,Canonico
1700,23,1,29,Tousan Sugee ya! Kyuukyoku no Hissatsuwaza: Kaiouken,1989-11-08,Canonico
1701,23,1,30,Genkai wo Koeta Atsui Tatakai! Gokuu tai Vegeta,1989-11-15,Canonico
1702,23,1,31,Ima da Gokuu! Subete wo Kaketa Saigo no Oowaza,1989-11-22,Canonico
1703,23,1,32,Sentouryoku Juubai!! Vegeta Daihenshin,1989-11-29,Canonico
1704,23,1,33,Shinanaide Tousan!! Kore ga Gohan no Sokojikara,1989-12-06,Canonico
1705,23,1,34,Ute Kuririn! Negai wo Kometa Genkidama,1989-12-13,Canonico
1706,23,1,35,Kiseki wo Okose! Super Saiyajin Son Gohan,1989-12-20,Canonico
1707,24,1,36,Tobidase Uchuu e! Kibou no Hoshi wa Piccolo no Furusato,1990-02-07,Canonico
1708,24,1,37,Nazo no yunzabitto! Kami-Sama no uchûsen o sagase,1990-02-14,Canonico
1709,24,1,38,Namekku-sei iki hasshin! Gohan-tachi o matsu kyôfu,1990-02-21,Canonico
1710,24,1,39,Teki ka mikata ka? Nazo no kyodai uchûsen no kodomo-tachi,1990-02-28,Canonico
1711,24,1,40,Honto ni honto? Are ga kibô no Namekku-sei,1990-03-07,Filler
1712,24,1,41,Shinsetsu na uchû-jin ikinari atta Ûshinchuu,1990-03-14,Canonico
1713,24,1,42,Wasusei Furîza No. 79 Fukkatsu no Bejîta!!,1990-03-21,Canonico
1714,24,1,43,Sorotta zo Doragon Bôru! Pikkoro-san mo ikikaeru,1990-03-28,Canonico
1715,24,1,44,Arata na kyôteki! Uchû no teiyô Furîza,1990-04-04,Canonico
1716,24,1,45,Yabô no Bejîta! Uchû ichi no senshi wa ore da!!,1990-04-11,Canonico
1717,24,1,46,Gokû pawâ zenkai!! Ginga no hate made 6-kakan,1990-04-18,Canonico
1718,24,1,47,Ihyô o tsuita kôgeki!! Chôrô no nerai wa sukautâ,1990-04-25,Canonico
1719,24,1,48,Gohan ayaushi! Shi o yobu tsuisekisha Dodoria,1990-05-02,Canonico
1720,24,1,49,Bakushi Dodoria! Bejîta no osoru beki shôgekiha,1990-05-09,Canonico
1721,24,1,50,Moeru wakusei kara no dasshutsu!! Inochigake no Kamehameha,1990-05-16,Canonico
1722,24,1,51,Yûki hyakubai! Kaiô no moto ni shûketsu suru senshi-tachi,1990-05-23,Canonico
1723,24,1,52,Kike Gokû yo! Furîza ni wa te o dasu na,1990-05-30,Canonico
1724,24,1,53,Hotondo torihada! Bisenshi Zâbon no akuma no henshin,1990-06-06,Canonico
1725,24,1,54,Kibô no hoshi o mamore!! Kuririn kyôi no pâwa UP,1990-06-13,Canonico
1726,24,1,55,Shi no fuchi kara yomigaetta kiseki no otoko - Bejîta,1990-06-20,Canonico
1727,24,1,56,Dodekai sentô-ryoku!! Kudakechiru Furîza no inbô,1990-06-27,Canonico
1728,24,1,57,Genki ga modotta zo!! 100-bai chô jûryoku no naka no Gokû,1990-07-04,Canonico
1729,24,1,58,Furîza no himitsu heiki! Akuma no Ginyû tokusentai,1990-07-11,Filler
1730,24,1,59,Buruma ga abunai!! Sûshinchû wa Furîza no te ni,1990-07-18,Canonico
1731,24,1,60,Gekitotsu da!! Fukutsu no tôshi no Kaiô-Ken to Kamehameha,1990-07-25,Canonico
1732,24,1,61,Semaru chô kessen! Ginyû tokusentai tadaima sanjô!!,1990-08-01,Canonico
1733,24,1,62,Gokû ga dai sekkin! Furîza hôi mô o buchi yarube,1990-08-08,Canonico
1734,24,1,63,Chô majutsu ka torikku ka!? Mr. Gurudo ga okkota zo!,1990-08-15,Canonico
1735,24,1,64,Môi Rikûmu!! Warukute tsuyokute tondemonai yatsu,1990-08-22,Canonico
1736,24,1,65,"Shinu na Gohan! Gokû, tsui ni kessen-jô ni tôchaku da",1990-08-29,Canonico
1737,24,1,66,Keta hazure no tsuyo-sa!! Densetsu no Sûpâ Saija-jin Son Gokû,1990-09-05,Canonico
1738,24,1,67,Aka to ao no raitoningu bôru! Jîsu to bâta ga Gokû o osou,1990-09-12,Canonico
1739,24,1,68,Tsui ni chokusetsu taiketsu!! Ginyû taichô no odemashi da,1990-09-19,Filler
1740,24,1,69,"Susamajî hakuryoku!! Mita ka, Gokû no furu pâwâ",1990-09-26,Canonico
1741,24,1,70,Tatakai no yukue!? Sai chôrô ni semaru Furîza no ma no te,1990-10-03,Canonico
1742,24,1,71,Bikkuri!! Gokû ga Ginyû de Ginyû ga Gokû,1990-10-10,Canonico
1743,24,1,72,Ide yo Sûpâ Shenron!! Boku no negai o kanaetamae,1990-10-17,Canonico
1744,24,1,73,Yatsu wa ora ja ne~e! Gohan bibiru na chichi o ute!!,1990-10-24,Canonico
1745,24,1,74,Dai gosan!! Ginyû ga kaeru ni natchatta,1990-10-31,Canonico
1746,24,1,75,Nanatsu no tama o soroeshi mono yo... Sâ aikotoba o ie!,1990-11-07,Canonico
1747,24,1,76,Kami-Sama mo ikikaetta! Sûpâ Shenron de Pikkoro ga fukkatsu,1990-11-14,Canonico
1748,24,1,77,Saikyô senchi no tanjô ka!? Neiru to Pikkoro ga gattai,1990-11-21,Canonico
1749,24,1,78,Akumu no chô henshin!! Sentô-ryoku 100 man no Furîza,1990-11-28,Canonico
1750,24,1,79,Koko made ka!? Kyôaku chôzetsu pawâ ga Gohan o osou,1990-12-05,Canonico
1751,24,1,80,"Ikki ni keisei gyakuten!! Okurete kita senshi, Pikkoro",1990-12-12,Canonico
1752,24,1,81,Pikkoro no jishin! Furîza o taosu no wa ore da,1990-12-19,Canonico
1753,24,1,82,Shutsugeki da Gokû!! Gekido no Furîza ga dai 2 no henshin,1990-12-26,Canonico
1754,24,1,83,Kyôfu shiro!! Furîza wa 3-do no henshin de shôbu suru,1991-01-02,Canonico
1755,24,1,84,Dende no shi... Dete koi! Tobikiri Zenkai pâwâ,1991-01-09,Canonico
1756,24,1,85,"Machi ni matta ze, kono shunkan!!! Son Gokû ga fukkatsu da",1991-01-16,Canonico
1757,24,1,86,Munen...!! Hokori takaki Saiyajin - Bejîta shisu,1991-01-23,Canonico
1758,24,1,87,Chô kessen no makuake da!! Omee dake wa ora ga taosu,1991-01-30,Canonico
1759,24,1,88,Gekitotsu no 2 dai sûpâ pâwâ! Honki dôshi no nikudansen!!!,1991-02-06,Canonico
1760,24,1,89,Furîza kyôfu no sengen! Te o tsukawazu omae o taosu,1991-02-13,Canonico
1761,24,1,90,Hattari ja nê zo!! Daitan suteki na Yatsu - Son Gokû,1991-02-20,Canonico
1762,24,1,91,Ketchaku da!! Honô no keshin 20-ban Kaiô Ken no Kamehameha,1991-02-27,Canonico
1763,24,1,92,Chô tokudai no Genki-Dama Kore ga saigo no kirifuda da!!,1991-03-06,Canonico
1764,24,1,93,Chansu o ikase!! Pikkoro sutemi no engo shageki,1991-03-13,Canonico
1765,24,1,94,Genki-Dama no chô hakai-ryoku!! Ikinokotta no wa dare da!?,1991-03-20,Canonico
1766,24,1,95,Tsui ni henshin!! Densetsu no Sûpâ Saiya-jin: Son Gokû,1991-03-27,Canonico
1767,24,1,96,"Ikari bakuhatsu!! Gokû yo, min'na no kataki o utte kure",1991-04-03,Canonico
1768,24,1,97,Namekku-sei shômetsu ka!? Daichi o tsuranuku ma no senkô,1991-04-10,Canonico
1769,24,1,98,Katsu no wa ore da... Ikinokori o kaketa saishû kôgeki,1991-04-17,Canonico
1770,24,1,99,Shenron yo ushû o hashire!! Semaru Namekku-sei shômetsu no toki,1991-04-24,Canonico
1771,24,1,100,"Boku wa Son Gokû no musuko da!! Gohan, futatabi kessenjô e",1991-05-01,Canonico
1772,24,1,101,Ore wa Kono Hoshi ni Nokoru!! Shori e no Saigo no Negai,1991-05-08,Canonico
1773,24,1,102,Tokoton yarô ze!! Kieyuku hoshi ni nokotta futari,1991-05-15,Canonico
1774,24,1,103,Aware Furîza!! Furuedashitara tomoranai!!,1991-05-22,Canonico
1775,24,1,104,Gokû no shôri sengen da!! Furîza ga jimetsu suru toki...,1991-05-29,Canonico
1776,24,1,105,Furîza yabureru!! Subete no ikari o kometa ichigeki,1991-06-05,Canonico
1777,24,1,106,Namekku-sei dai bakuhatsu!! Uchû ni kieta Gokû,1991-06-12,Filler
1778,24,1,107,Ikite ita Son Gokû Z senchi ga zen'nin fukkatsu da!!,1991-06-19,Canonico
1779,25,1,108,Tenkai ga taihen da!! Gârikku Jr ga Kami ni naru!?,1991-09-18,Filler
1780,25,1,109,Kyôfu no kuroi kiri...!! Min'na mazoku ni natchatta,1991-09-25,Filler
1781,25,1,110,Tenkai ga senjô da!! Pikkoro ga mazoku ni gyakumodori...,1991-10-02,Filler
1782,25,1,111,Pikkoro to chokusetsu taiketsu! Tenkai ni ikari no Masenkô,1991-10-09,Filler
1783,25,1,112,Min'na no kokoro o torimodose!! Shinden ni nemuru chô shinzui,1991-10-16,Filler
1784,25,1,113,Asa made matenai!! Kami-Sama no kakugo o kimeta kesshikô,1991-10-23,Filler
1785,25,1,114,Chô kageki ni shôbu da!! Okite yaburi no Kami-Sama,1991-10-30,Filler
1786,25,1,115,Kîta ze chô-shinsui!! Sekai ga akumu kara sameta,1991-11-06,Filler
1787,25,1,116,Gohan ni isshun no shôki!! Ano Makyô-sei o ute...,1991-11-13,Filler
1788,25,1,117,Otoko da nê... Kuririn 101-kaime no puropôzu,1991-11-20,Filler
1789,26,1,118,Are ga chikyû da yo papa... Furîza oyako no gyakushû,1991-11-27,Canonico
1790,26,1,119,Furîza wa boku ga taosu... Gokû o matsu nazo no shônen,1991-12-04,Filler
1791,26,1,120,Furîza o ittô ryôdan!! Mô hitori no Sûpâ Saiya-jin,1991-12-11,Canonico
1792,26,1,121,Ossu!! Hisashiburi... Kaette kita Son Gokû,1991-12-18,Canonico
1793,26,1,122,Boku no chichi wa Bejîta desu... Nazo no shônen no kokuhaku,1991-12-25,Canonico
1794,26,1,123,"Gokû no shin hissatsuwaza!? Mite kure, ore no Shunkanidô",1992-01-01,Canonico
1795,26,1,124,Koete yaru... Gokû o!! Sentô minzoku Saiya-jin no Ô,1992-01-08,Canonico
1796,26,1,125,Menkyo kaiden? Gokû no arata naru shiren,1992-01-15,Canonico
1797,26,1,126,Kehai o motanu satsujinki Doitsu ga jinzôningen da!?,1992-01-22,Canonico
1798,26,1,127,Reiketsu 20-gô no akugyaku hidô!! Gokû · ikari no chô-henshin,1992-01-29,Canonico
1799,26,1,128,"Gokû, daburu shokku!! Yamai to teki no hasamiuchi",1992-02-05,Canonico
1800,26,1,129,Bejîta tsuyoshi!! Mezameru Sûpâ Saiya-jin no chi,1992-02-12,Canonico
1801,26,1,130,20-gô no futeki na warai... Dokutâ Gero no himitsu,1992-02-19,Filler
1802,26,1,131,Jijitsu wa mirai yori osoroshî!? Torankusu no giwaku,1992-02-26,Filler
1803,26,1,132,Tsuigeki!! Dokutâ Gero nazo no kenkyûjo o sagashidase,1992-03-04,Filler
1804,26,1,133,Soshite kyôfu ga genjitsu ni... Mezameru 17-gô to 18-gô!!,1992-03-11,Canonico
1805,26,1,134,Subete ga teokure ka!? Gokû o korosu saishû heiki,1992-03-18,Canonico
1806,26,1,135,Kawaî kao de chô pâwâ!? 18-gô ni shikaku nashi,1992-03-25,Canonico
1807,26,1,136,Darenimo yatsura o tomerarenai... Z Senshi zenmetsu ka!?,1992-04-01,Canonico
1808,26,1,137,Pikkoro no ketsui!! Totte oki no saigo no shudan,1992-04-08,Canonico
1809,26,1,138,Aruku chô hakai heiki!! Jinzôningen ga Gokû ni semaru,1992-04-15,Filler
1810,26,1,139,Fukitsu na yokan! Buruma ga shiraseta misuterî,1992-04-22,Canonico
1811,26,1,140,Jâku no tamago o hakken!! Kyôfu suru Torankusu,1992-04-29,Canonico
1812,26,1,141,Katsute nai teki ni mukete... Sûpâ Namekku-seijin tanjô!!,1992-05-06,Canonico
1813,26,1,142,Kamehameha!? Gokû no Ki o motsu monsutâ,1992-05-13,Canonico
1814,26,1,143,Zôo to hakai no seimei-tai!! Yatsu no na wa Jinzôningen Seru,1992-05-20,Canonico
1815,26,1,144,Pikkoro tsûkon no dai shippai! Seru ga machi ni hanatareta!,1992-05-27,Canonico
1816,26,1,145,Seru tanjô no himitsu! Kenkyûjo no chika ni nani ga aru!?,1992-06-03,Canonico
1817,26,1,146,Gokû tatakai e no mezame! Sûpa Saiya-jin o koero!!,1992-06-10,Canonico
1818,26,1,147,Shugyô o isoge Saiya-jin! Seishin to toki no heya de...,1992-06-17,Canonico
1819,26,1,148,Ten o saku gekiretsu kôdan!! Pikkoro VS Jinzôningen 17-gô,1992-06-24,Canonico
1820,26,1,149,Kono hi o matte ita!! Seru · kanzentai e no jokyoku,1992-07-01,Canonico
1821,26,1,150,Sutemi no hangeki oyobazu! Pikkoro moetsukiru!!,1992-07-08,Canonico
1822,26,1,151,Nokosareta yuîtsu no nozomi... Mugon no senshi 16-gô tatsu!!,1992-07-15,Canonico
1823,26,1,152,17-gô o nomikonda... Henshin Seru wa chô gurume,1992-07-22,Canonico
1824,26,1,153,Ashita wa omê o tatakinomesu!! Gokû no chôsenjô,1992-07-29,Canonico
1825,26,1,154,Subete ore ga katazukeru!! Shinsei Bejîta oyako shutsugen,1992-08-05,Canonico
1826,26,1,155,Ikinari zenkai!! Hikari kagayaku Bejîta no chô pâwâ,1992-08-12,Canonico
1827,26,1,156,Seru yo hizamazuke! Ore wa Sûpâ Bejîta da!!,1992-08-19,Canonico
1828,26,1,157,Kiken'na puraido!! Kanzentai Seru e no chôsen,1992-08-26,Canonico
1829,26,1,158,Ore nayanjau!! Kuririn no 18-gô hakai kôsaku,1992-09-02,Filler
1830,26,1,159,"Zen uchû ni shôgeki!! Seru, kanzentai e kyôi no shinka",1992-09-09,Canonico
1831,26,1,160,Sentô-ryoku mugendai!! Seru to iu na no hakaishin tanjô,1992-09-16,Canonico
1832,26,1,161,Sûpâ Bejîta ayaushi!! Kanzen muketsu no kyôfu ga semaru!!,1992-09-23,Canonico
1833,26,1,162,Sûpâ Saiya-jin no genkai toppa!! Arashi o yobu Torankusu,1992-09-30,Canonico
1834,26,1,163,Chichi o sukue!! Ten o mo kogasu Torankusu no ikari,1992-10-07,Canonico
1835,26,1,164,Zetsubô no mirai!! Jigoku o ikinuita otoko Torankusu,1992-10-14,Canonico
1836,26,1,165,"Sûpâ Torankusu ni jakuten!! Seru, shôgeki no bakudan hatsugen",1992-10-21,Canonico
1837,26,1,166,Gokû ni semaru daikessen!! Shin Tenka'ichi Budôkai no nazo,1992-10-28,Canonico
1838,26,1,167,Shichô-ritsu 100%!! Shi o yobe Seru Gêmu dokusen namahôsô,1992-11-04,Canonico
1839,26,1,168,Gokû to Gohan... Hîrô oyako kyûkyoku reberu appu,1992-11-11,Canonico
1840,26,1,169,Gokû no yoyû!? Yasunde matou Seru Gêmu,1992-11-18,Canonico
1841,26,1,170,Senshi no kyûsoku... Shôjo to uso to Gohan no ketsui,1992-11-25,Canonico
1842,26,1,171,Himerareta chikara!! Gohan ga akanbô datta koro,1992-12-02,Canonico
1843,26,1,172,"Kami-Sama o sagashidase!! Gokû, dai shunkanidô",1992-12-09,Canonico
1844,26,1,173,Dende no hatsu shigoto!! Doragon Bôru fukkatsu da,1992-12-16,Canonico
1845,26,1,174,Gokû ni nanmon!? Doragon Bôru o tori modose,1992-12-23,Canonico
1846,26,1,175,Seru ni idomo mono-tachi!! Kessen no makuake,1992-12-30,Canonico
1847,26,1,176,Chotto matta!! Satan gundan oabare,1993-01-06,Filler
1848,26,1,177,Shôbuda Gokû!! Chô kinpaku Seru Gêmu,1993-01-13,Filler
1849,26,1,178,Chikyû chokugeki!! Seru no tokudai Kamehameha,1993-01-20,Canonico
1850,26,1,179,"Haiboku ka shi ka!? Gokû, gyakuten no hisaku",1993-01-27,Canonico
1851,26,1,180,Shitô ni ketchaku!! Gokû no kôsan sengen!?,1993-02-03,Canonico
1852,26,1,181,Saikyô o tsugu mono... Sono na wa Gohan,1993-02-10,Canonico
1853,26,1,182,Ikare Gohan nemureru chikara o yobi okose,1993-02-17,Canonico
1854,26,1,183,Chitcha na kyôi!! Seru Junia raishû,1993-02-24,Canonico
1855,26,1,184,16-gô muzan!! Ugokidasu ikari no Sûpâ Gohan,1993-03-03,Canonico
1856,26,1,185,Fukiareru shin no chikara!! Seru Junia funsai,1993-03-10,Canonico
1857,26,1,186,Seru o KO!! Tatta 2-hatsu no chô tekken,1993-03-17,Filler
1858,26,1,187,Seru ni ihen!! Kuzusareta kansentai,1993-03-24,Canonico
1859,26,1,188,Bai bai min'na!! Gokû saigo no shinkanidô,1993-03-31,Canonico
1860,26,1,189,Hakuchû no akumu!! Kyôfu wa yori kanpeki ni,1993-04-07,Canonico
1861,26,1,190,Gokû kara Gohan e... Chichi no tamashî wa tsutawatta,1993-04-14,Canonico
1862,26,1,191,Tataki wa owatta... Arigatô Son Gokû,1993-04-21,Canonico
1863,26,1,192,Ora ano yo de shûgyô suru!! Egao no wakare,1993-04-28,Canonico
1864,26,1,193,Atarashî hibi... Tôsan! Boku ganbaru,1993-05-05,Canonico
1865,26,1,194,Môhitotsu no ketsumatsu!! Mirai wa ore ga mamoru,1993-05-12,Canonico
1866,112,1,195,Dai kangeki!! Ita zo! Ano yo no sugê yatsu,1993-07-28,Filler
1867,112,1,196,Anoyo ichi wa ora da!! Rekidai no yûsha dai shûgô,1993-08-04,Filler
1868,112,1,197,Dai Kaiô-sei nekkyô!! Makiokose Gokû senpû,1993-08-11,Filler
1869,112,1,198,Honô no kesshô!! Gokû ka Paikûhan ka!?,1993-08-18,Filler
1870,112,1,199,Nogasu na shôri!! Kimero chôsoku Kamehameha,1993-08-25,Filler
1871,27,1,200,Are kara 7-nen! Kyô kara boku wa kôkôsei,1993-09-01,Canonico
1872,27,1,201,Ai to seigi no Gurêto Saiyaman sanjô,1993-09-08,Canonico
1873,27,1,202,Gohan no hachamecha hatsu dêto!?,1993-09-15,Canonico
1874,27,1,203,"Gohan, kinkyû shutsudô! Bîderu o sukue!!",1993-09-22,Canonico
1875,27,1,204,Tônan jiken hassei!! Han'nin wa Saiyaman!?,1993-09-29,Canonico
1876,27,1,205,Gokû mo fukkatsu!? Tenka'ichi Budôkai shitsujô da!!,1993-10-06,Canonico
1877,27,1,206,Gohan mo bikkuri! Goten no bakuhatsu pawâ,1993-10-13,Canonico
1878,27,1,207,A tobeta!! Bîderu no bukujutsu nyûmon,1993-10-20,Canonico
1879,27,1,208,Okaeri Gokû! Zetto chîmu zen'in shûgô!!,1993-10-27,Canonico
1880,27,1,209,Ayaushi Saiyaman! Gekisha ni goyôjin!?,1993-11-03,Canonico
1881,27,1,210,Hanpa janai ze!! Chibi Torankusu,1993-11-10,Canonico
1882,27,1,211,"Boku no deban da!! Goten, kinchô no daîssen",1993-11-17,Canonico
1883,27,1,212,Ureshisa hyakumanbai! Shônen chanpion kettei!!,1993-11-24,Canonico
1884,27,1,213,Dô suru Satan!? Shijô saidai no pinchi,1993-12-01,Canonico
1885,27,1,214,Taisen aite kettei!! Hayaku yarô ze ikkaisen,1993-12-08,Canonico
1886,27,1,215,Dô shita Pikkoro!! Masa ka no fusenpai,1993-12-15,Canonico
1887,27,1,216,Fujimi de bukimi!? Supopobitchi no nazo,1993-12-22,Canonico
1888,27,1,217,Bîderu muzan!! Deru ka ikari no sûpâ Gohan,1993-12-29,Canonico
1889,27,1,218,Barechatta!! Saiyaman wa Son Gohan,1994-01-05,Canonico
1890,27,1,219,Ugomeku inbô!! Gohan no pawâ ga ubawareta,1994-01-12,Canonico
1891,27,1,220,Kuromaku tôjô!! Aku no madôshi Babidi,1994-01-19,Canonico
1892,27,1,221,Machiukeru wana!! Makai kara no chôsenjô,1994-01-26,Canonico
1893,27,1,222,Nameru na!! Bejîta ikari no shosen toppa,1994-02-02,Canonico
1894,27,1,223,Gokû pawâ zenkai!! Buttobe Yakon,1994-02-09,Canonico
1895,27,1,224,Dai gosan!! Satan VS 3-nin no chô senshi!?,1994-02-16,Canonico
1896,27,1,225,Tsuyoi ze chibikko!! 18-gô dai kusen!?,1994-02-23,Canonico
1897,27,1,226,Tachihadakaru Maô! Deban da Gohan!!,1994-03-02,Canonico
1898,27,1,227,Mitsukerareta jashin!! Dâbura no meian,1994-03-09,Canonico
1899,27,1,228,Hakai Ôji Bejîta fukkatsu!! Butô-kai ran'nyû,1994-03-16,Canonico
1900,27,1,229,Shukumei no chô taiketsu!! Gekitotsu Gokû VS Bejîta,1994-03-23,Canonico
1901,27,1,230,Mattero Babidi!! Yabô wa yurusanai,1994-03-30,Canonico
1902,27,1,231,Toketa fûin! Deru zo kyôaku Majin Bû!!,1994-04-06,Canonico
1903,27,1,232,Fukkatsu sasenai!! Teikô no Kamehameha,1994-04-13,Canonico
1904,27,1,233,Zetsubô e itchokusen!? Nageki no Kaiôshin,1994-04-20,Canonico
1905,27,1,234,Majin osorubeshi!! Gohan ni semaru shi no kyôfu,1994-04-27,Canonico
1906,27,1,235,Tabechauzo!! Harapeko Majin no chô nôryoku,1994-05-04,Canonico
1907,27,1,236,Senshi no ketsui!! Majin wa ore ga shimatsu suru,1994-05-11,Canonico
1908,27,1,237,Ai suru mono no tame ni... Bejîta chiru!!,1994-05-18,Canonico
1909,27,1,238,Akumu futatabi! Ikiteita Majin Bû,1994-05-25,Canonico
1910,27,1,239,Bîderu-tachi no funtô! Sagase Doragon Bôru,1994-06-01,Canonico
1911,27,1,240,Dekkai kibô!! Chibi-tachi no shin hissatsuwaza,1994-06-08,Canonico
1912,27,1,241,Goten Torankusu zensekai ni shimei tehai,1994-06-15,Canonico
1913,27,1,242,Gohan fukkatsu Kaiôshin no himitsu heiki!?,1994-06-22,Canonico
1914,27,1,243,Nuketaa~!! Densetsu no zetto sôdo,1994-06-29,Canonico
1915,27,1,244,Nerewareta nishi no miyako! Tomare Majin Bû!!,1994-07-06,Canonico
1916,27,1,245,Atto odoroku dai henshin!! Sûpâ Saiya-jin 3,1994-07-13,Canonico
1917,27,1,246,"Bai Bai, Babidi!! Majin Bû hangyaku",1994-07-20,Canonico
1918,27,1,247,Mecha kakko warui!? Tokkun henshin pôzu,1994-07-27,Canonico
1919,27,1,248,Jâ na min'na!! Gokû ano-yo ni kaeru,1994-08-03,Canonico
1920,27,1,249,Gohan wa dokoda!? Kaiôshin-kai no môtokkun,1994-08-10,Canonico
1921,27,1,250,Uso daro!? Zetto sôdo ga orechatta,1994-08-17,Canonico
1922,27,1,251,Gattai chôjin tanjô!! Sono na wa Gotenkusu,1994-08-24,Canonico
1923,27,1,252,Saishû heiki shidô!? Satan wa chikyû o sukû,1994-08-31,Canonico
1924,27,1,253,Korosu no yameta!! Majin Bû yoi ko sengen,1994-09-07,Canonico
1925,27,1,254,Nigero Satan!! Ikari no Majin Bû shutsugen,1994-09-14,Canonico
1926,27,1,255,Dotchi ga katsu no!? Zen'aku Bû-Bû taiketsu,1994-09-21,Canonico
1927,27,1,256,Matta nashi no hakyoku!! Chikyû jinrui zetsumetsu,1994-09-28,Canonico
1928,27,1,257,Tokkun seikô!! Kore de owari da Majin Bû,1994-10-05,Canonico
1929,27,1,258,Honki de ikuze!! Sûpâ Gotenkusu zenkai,1994-10-12,Canonico
1930,27,1,259,Yatta ze!! Obake de seikô Bû taiji!?,1994-10-19,Canonico
1931,27,1,260,Ijigen kara no dasshutsu!! Sûpâ Gotenkusu 3,1994-10-26,Canonico
1932,27,1,261,Norisugi!? Bû Bû Barêbôru,1994-11-02,Canonico
1933,27,1,262,Masani gurêto!! Shinsei Gohan chikyû e,1994-11-09,Canonico
1934,27,1,263,Bû o attô!! Gohan no mirakuru pawâ,1994-11-16,Canonico
1935,27,1,264,Yatta ka!? Majin Bû dai bakuhatsu,1994-11-23,Canonico
1936,27,1,265,Bû saiaku no hansoku!! Gotenkusu kyûshû!?,1994-11-30,Canonico
1937,27,1,266,Zen uchû no tame ni... Yomigaere Son Gokû,1994-12-07,Canonico
1938,27,1,267,Kiseki wa ishido... Naru ka Gohan to no chô gattai,1994-12-14,Canonico
1939,27,1,268,Gattai!! Bejîta no hokori to Gokû no ikari,1994-12-21,Canonico
1940,27,1,269,Sôzetsu pawâ!! Kyûkoku o koeru Bejitto,1994-12-28,Canonico
1941,27,1,270,Jigen ni keretsu!! Bû ga kirechatta!?,1995-01-04,Canonico
1942,27,1,271,Bû no oku no te!! Amedama ni natchae,1995-01-11,Canonico
1943,27,1,272,Hîrô sôshitsu!? Kyûshû sareta Bejitto,1995-01-18,Canonico
1944,27,1,273,Ma no meikyû!! Bû no onaka ni nani ga aru!?,1995-01-25,Canonico
1945,27,1,274,Akumu ka maboroshi ka!? Gokû to Gohan no oyako taiketsu,1995-02-01,Canonico
1946,27,1,275,Majin no himitsu!! Bû no naka ni 2-ri no Bû,1995-02-08,Canonico
1947,27,1,276,Deguchi wa doko da!? Kusureru Bû kara dasshutsu,1995-02-15,Canonico
1948,27,1,277,Chikyû shômetsu!! Bû jâku e no gyaku henshin,1995-02-22,Canonico
1949,27,1,278,Bû raishû!! Kaiôshin-kai de ketchaku da,1995-03-01,Canonico
1950,27,1,279,Mirai o tsukame!! Uchû o kaketa daikessen,1995-03-08,Canonico
1951,27,1,280,Bejîta datsubô!! Gokû omae ga No. 1 da,1995-03-15,Canonico
1952,27,1,281,Taenuke Bejîta!! Inochigake no 1-punkan,1995-03-22,Canonico
1953,27,1,282,Satan o ijimeru na!! Ganzo Bû fukkatsu,1995-03-29,Canonico
1954,27,1,283,Bejîta no hisaku!! Porunga to 2-tsu no negai,1995-04-05,Filler
1955,27,1,284,Saigo no kibô!! Tsukuru ze dekkai Genki-Dama,1995-04-12,Canonico
1956,27,1,285,Chô kangeki!! Dekita ze min'na no Genki-Dama,1995-04-19,Canonico
1957,27,1,286,Yappari saikyô Son Gokû!! Majin Bû shômetsu,1995-04-26,Canonico
1958,27,1,287,Modotta heiwa!! Seigi no mikata Majin Bû!?,1995-05-03,Canonico
1959,27,1,288,Ozoi ze Gokû! Min'na de pâti!!,1995-05-10,Canonico
1960,27,1,289,Gokû ojî-chan! Watashi ga Pan yo!!,1995-05-17,Canonico
1961,27,1,290,Oura wa Ûbu! Ima 10-sai de moto Majin!?,1995-05-24,Canonico
1962,27,1,291,Motto tsuyoku!! Gokû no yume wa chô dekkê,1995-05-31,Canonico
1963,28,3,1,Departure × and × Friends,2011-10-02,Canonico
1964,28,3,2,Test × of × Tests,2011-10-09,Canonico
1965,28,3,3,Rivals × for × Survival,2011-10-16,Canonico
1966,28,3,4,Hope × and × Ambition,2011-10-23,Canonico
1967,28,3,5,Hisoka × is × Sneaky,2011-10-30,Canonico
1968,28,3,6,A × Surprising × Challenge,2011-11-06,Canonico
1969,28,3,7,Showdown × on × the Airship,2011-11-13,Canonico
1970,28,3,8,Solution × Is × Majority Rules?,2011-11-20,Canonico
1971,28,3,9,Beware × of × Prisoners,2011-11-27,Canonico
1972,28,3,10,Trick × to the × Trick,2011-12-04,Canonico
1973,28,3,11,Trouble × with the × Gamble,2011-12-11,Canonico
1974,28,3,12,Last x Test of x Resolve!,2011-12-18,Canonico
1975,28,3,13,Letter × From × Gon,2011-12-25,Canonico
1976,28,3,14,Hit × the × Target,2012-01-01,Canonico
1977,28,3,15,Explosion × of × Deception,2012-01-08,Canonico
1978,28,3,16,Defeat × and × Disgrace,2012-01-15,Canonico
1979,28,3,17,Trap × in × the Hole,2012-01-22,Canonico
1980,28,3,18,Big × Time × Interview,2012-01-29,Canonico
1981,28,3,19,Can't Win × But × Can't Lose,2012-02-05,Canonico
1982,28,3,20,Baffling Turn × of × Events,2012-02-12,Canonico
1983,28,3,21,Some × Brother × Trouble,2012-02-19,Canonico
1984,28,3,22,A × Dangerous × Watchdog,2012-02-26,Canonico
1985,28,3,23,The × Guard's × Duty,2012-03-04,Canonico
1986,28,3,24,The × Zoldyck × Family,2012-03-11,Canonico
1987,28,3,25,Can't See × If × You're Blind,2012-03-18,Canonico
1988,28,3,26,Then × and × After,2012-03-25,Canonico
1989,29,3,27,Arrival × at × the Arena,2012-04-15,Canonico
1990,29,3,28,Nen × and × Nen,2012-04-22,Canonico
1991,29,3,29,Awakening × and × Potential,2012-04-29,Canonico
1992,29,3,30,Fierce × and × Ferocious,2012-05-06,Canonico
1993,29,3,31,Destiny × and × Tenacity,2012-05-13,Canonico
1994,29,3,32,A × Surprising × Win,2012-05-20,Canonico
1995,29,3,33,An × Empty × Threat,2012-05-27,Canonico
1996,29,3,34,Power × to × Avenge,2012-06-03,Canonico
1997,29,3,35,The × True × Pass,2012-06-10,Canonico
1998,29,3,36,A Big Debt × and × a Small Kick,2012-06-17,Canonico
1999,30,3,37,Ging × and × Gon,2012-06-24,Canonico
2000,30,3,38,Reply × from × Dad,2012-07-01,Canonico
2001,30,3,39,Wish × and × Promise,2012-07-08,Canonico
2002,30,3,40,Nen × Users × Unite?,2012-07-15,Canonico
2003,30,3,41,Gathering × of × Heroes,2012-07-22,Canonico
2004,30,3,42,Defend × and × Attack,2012-07-29,Canonico
2005,30,3,43,A × Shocking × Tragedy,2012-08-05,Canonico
2006,30,3,44,Buildup × to a × Fierce Battle,2012-08-12,Canonico
2007,30,3,45,Restraint × and × Vow,2012-08-19,Canonico
2008,30,3,46,Chasing × and × Waiting,2012-08-26,Canonico
2009,30,3,47,Condition × and × Condition,2012-09-02,Canonico
2010,30,3,48,Very × Sharp × Eye,2012-09-09,Canonico
2011,30,3,49,Pursuit × and × Analysis,2012-09-16,Canonico
2012,30,3,50,Ally × and × Sword,2012-09-23,Canonico
2013,30,3,51,A × Brutal × Battlefield,2012-09-30,Canonico
2014,30,3,52,Assault × and × Impact,2012-10-07,Canonico
2015,30,3,53,Fake × and × Psyche,2012-10-14,Canonico
2016,30,3,54,Fortunes × Aren't × Right?,2012-10-21,Canonico
2017,30,3,55,Allies × and × Lies,2012-10-28,Canonico
2018,30,3,56,Beloved × and × Beleaguered,2012-11-04,Canonico
2019,30,3,57,Initiative × and × Law,2012-11-11,Canonico
2020,30,3,58,Signal × to × Retreat,2012-11-18,Canonico
2021,31,3,59,Bid × and × Haste,2012-12-09,Canonico
2022,31,3,60,End × and × Beginning,2012-12-16,Canonico
2023,31,3,61,Invitation × and × Friend,2012-12-23,Canonico
2024,31,3,62,Reality? × and × Raw,2012-12-30,Canonico
2025,31,3,63,A × Hard × Master?,2013-01-06,Canonico
2026,31,3,64,Strengthen × and × Threaten,2013-01-13,Canonico
2027,31,3,65,Evil Fist × and × Rock-Paper-Scissors,2013-01-20,Canonico
2028,31,3,66,Strategy × and × Scheme,2013-01-27,Canonico
2029,31,3,67,15 × 15,2013-02-03,Canonico
2030,31,3,68,Pirates × and × Guesses,2013-02-10,Canonico
2031,31,3,69,A × Heated × Showdown,2013-02-17,Canonico
2032,31,3,70,Guts × and × Courage,2013-02-24,Canonico
2033,31,3,71,Bargain × and × Deal,2013-03-03,Canonico
2034,31,3,72,Chase × and × Chance,2013-03-10,Canonico
2035,31,3,73,Insanity × and × Sanity,2013-03-17,Canonico
2036,31,3,74,Victor × and × Loser,2013-03-24,Canonico
2037,31,3,75,Ging's Friends × and × True Friends,2013-03-31,Canonico
2038,32,3,76,Reunion × and × Understanding,2013-04-21,Canonico
2039,32,3,77,Unease × and × Sighting,2013-04-28,Canonico
2040,32,3,78,Very × Rapid × Reproduction,2013-05-05,Canonico
2041,32,3,79,No × Good × NGL,2013-05-12,Canonico
2042,32,3,80,Evil × and × Terrible,2013-05-19,Canonico
2043,32,3,81,The × Fight × Begins,2013-05-26,Canonico
2044,32,3,82,Kite × and × Slots,2013-06-02,Canonico
2045,32,3,83,Inspiration × to × Evolve,2013-06-09,Canonico
2046,32,3,84,A × Fated × Awakening,2013-06-16,Canonico
2047,32,3,85,Light × and × Darkness,2013-06-23,Canonico
2048,32,3,86,Promise × and × Reunion,2013-06-30,Canonico
2049,32,3,87,Duel × and × Escape,2013-07-07,Canonico
2050,32,3,88,Rock-Paper-Scissors × and × Weakness,2013-07-14,Canonico
2051,32,3,89,Compassion × and × Strength,2013-07-21,Canonico
2052,32,3,90,Interest × and × Curse,2013-07-28,Canonico
2053,32,3,91,The Strong × and × the Weak,2013-08-04,Canonico
2054,32,3,92,One Wish × and × Two Promises,2013-08-11,Canonico
2055,32,3,93,Date × with × Palm,2013-08-18,Canonico
2056,32,3,94,Friend × and × Journey,2013-08-25,Canonico
2057,32,3,95,Grudge × and × Dread,2013-09-01,Canonico
2058,32,3,96,A × Lawless × Home,2013-09-08,Canonico
2059,32,3,97,Carnage × and × Devastation,2013-09-15,Canonico
2060,32,3,98,Infiltration × and × Selection,2013-09-22,Canonico
2061,32,3,99,Combination × and × Evolution,2013-09-29,Canonico
2062,32,3,100,Tracking × and × Pursuit,2013-10-06,Canonico
2063,32,3,101,Ikalgo × and × Lightning,2013-10-13,Canonico
2064,32,3,102,Power × and × Games,2013-10-20,Canonico
2065,32,3,103,Check × and × Mate,2013-10-27,Canonico
2066,32,3,104,Doubt × and × Hesitation,2013-11-03,Canonico
2067,32,3,105,Resolve × and × Awakening,2013-11-10,Canonico
2068,32,3,106,Knov × and × Morel,2013-11-17,Canonico
2069,32,3,107,Return × and × Retire,2013-11-24,Canonico
2070,32,3,108,Gungi × of × Komugi,2013-12-01,Canonico
2071,32,3,109,Taking Stock × and × Taking Action,2013-12-08,Canonico
2072,32,3,110,Confusion × and × Expectation,2013-12-15,Canonico
2073,32,3,111,Charge × and × Invade,2013-12-22,Canonico
2074,32,3,112,Monster × and × Monster,2013-12-29,Canonico
2075,32,3,113,An × Indebted × Insect,2014-01-05,Canonico
2076,32,3,114,Divide × and × Conquer,2014-01-12,Canonico
2077,32,3,115,Duty × and × Question,2014-01-19,Canonico
2078,32,3,116,Revenge × and × Recovery,2014-01-26,Canonico
2079,32,3,117,Insult × and × Payback,2014-02-02,Canonico
2080,32,3,118,A × False × Rage,2014-02-09,Canonico
2081,32,3,119,Strong × or × Weak,2014-02-16,Canonico
2082,32,3,120,Fake × and × Real,2014-02-23,Canonico
2083,32,3,121,Defeat × and × Dignity,2014-03-02,Canonico
2084,32,3,122,Pose × and × Name,2014-03-09,Canonico
2085,32,3,123,Centipede × and × Memory,2014-03-16,Canonico
2086,32,3,124,Breakdown × and × Awakening,2014-03-23,Canonico
2087,32,3,125,Great Power × and × Ultimate Power,2014-03-30,Canonico
2088,32,3,126,Zero × and × Rose,2014-04-06,Canonico
2089,32,3,127,Hostility × and × Determination,2014-04-13,Canonico
2090,32,3,128,Unparalleled Joy × and × Unconditional Love,2014-04-20,Canonico
2091,32,3,129,Formidable Enemy × and × Clear Objective,2014-04-27,Canonico
2092,32,3,130,Magic × to × Destroy,2014-05-04,Canonico
2093,32,3,131,Anger × and × Light,2014-05-11,Canonico
2094,32,3,132,Flash × and × Start,2014-05-18,Canonico
2095,32,3,133,Deadline × to × Live,2014-05-25,Canonico
2096,32,3,134,The Word × Is × You,2014-06-01,Canonico
2097,32,3,135,This Person × and × This Moment,2014-06-08,Canonico
2098,32,3,136,Homecoming × and × Real Name,2014-06-15,Canonico
2099,33,3,137,Debate × Among × Zodiacs,2014-07-09,Canonico
2100,33,3,138,Plea X and X Favor,2014-07-16,Canonico
2101,33,3,139,Alluka X and X That Thing,2014-07-23,Canonico
2102,33,3,140,Join Battle X and X Open Battle,2014-07-30,Canonico
2103,33,3,141,Magician × and × Butler,2014-08-06,Canonico
2104,33,3,142,Needle × and × Debt,2014-08-13,Canonico
2105,33,3,143,Sin × and × Claw,2014-08-20,Canonico
2106,33,3,144,Approval × and × Coalition,2014-08-27,Canonico
2107,33,3,145,Defeat × and × Reunion,2014-09-03,Canonico
2108,33,3,146,Chairman × and × Release,2014-09-10,Canonico
2109,33,3,147,Salvation × and × Future,2014-09-17,Canonico
2110,33,3,148,Past X and X Future,2014-09-24,Canonico
2111,34,4,1,"To You, in 2000 Years: The Fall of Shiganshina, Part 1",2013-04-07,Canonico
2112,34,4,2,"That Day: The Fall of Shiganshina, Part 2",2013-04-14,Canonico
2113,34,4,3,"A Dim Light Amid Despair: Humanity's Comeback, Part 1",2013-04-21,Canonico
2114,34,4,4,"The Night of the Closing Ceremony: Humanity's Comeback, Part 2",2013-04-28,Canonico
2115,34,4,5,"First Battle: The Struggle for Trost, Part 1",2013-05-05,Canonico
2116,34,4,6,"The World the Girl Saw: The Struggle for Trost, Part 2",2013-05-12,Canonico
2117,34,4,7,"Small Blade: The Struggle for Trost, Part 3",2013-05-19,Canonico
2118,34,4,8,"I Can Hear His Heartbeat: The Struggle for Trost, Part 4",2013-05-26,Canonico
2119,34,4,9,"Whereabouts of His Left Arm: The Struggle for Trost, Part 5",2013-06-02,Canonico
2120,34,4,10,"Response: The Struggle for Trost, Part 6",2013-06-09,Canonico
2121,34,4,11,"Idol: The Struggle for Trost, Part 7",2013-06-16,Canonico
2122,34,4,12,"Wound: The Struggle for Trost, Part 8",2013-06-23,Canonico
2123,34,4,13,"Primal Desire: The Struggle for Trost, Part 9",2013-06-30,Canonico
2124,35,4,14,"Can't Look Into His Eyes Yet: Eve of The Counterattack, Part 1",2013-07-14,Canonico
2125,35,4,15,"Special Operations Squad: Eve of the Counterattack, Part 2",2013-07-21,Canonico
2126,35,4,16,"What Needs to Be Done Now: Eve of the Counterattack, Part 3",2013-07-28,Canonico
2127,35,4,17,"Female Titan: The 57th Expedition Beyond the Walls, Part 1",2013-08-04,Canonico
2128,35,4,18,"Forest of Giant Trees: The 57th Expedition Beyond the Walls, Part 2",2013-08-11,Canonico
2129,35,4,19,"Bite: The 57th Exterior Scouting Mission, Part 3",2013-08-18,Canonico
2130,35,4,20,"Erwin Smith: The 57th Expedition Beyond the Walls, Part 4",2013-08-25,Canonico
2131,35,4,21,"Crushing Blow: The 57th Exterior Scouting Mission, Part 5",2013-09-01,Canonico
2132,35,4,22,"The Defeated: The 57th Expedition Beyond the Walls, Part 6",2013-09-08,Canonico
2133,35,4,23,"Smile: Raid on Stohess District, Part 1",2013-09-15,Canonico
2134,35,4,24,"Mercy: Raid on Stohess District, Part 2",2013-09-22,Canonico
2135,35,4,25,"Wall: Raid on Stohess District, Part 3",2013-09-29,Canonico
2136,36,4,26,Beast Titan,2017-04-01,Canonico
2137,36,4,27,I'm Home,2017-04-08,Canonico
2138,36,4,28,Southwestward,2017-04-15,Canonico
2139,36,4,29,Soldier,2017-04-22,Canonico
2140,36,4,30,Historia,2017-04-29,Canonico
2141,36,4,31,Warrior,2017-05-06,Canonico
2142,36,4,32,Close Combat,2017-05-13,Canonico
2143,36,4,33,The Hunters,2017-05-20,Canonico
2144,36,4,34,Opening,2017-05-27,Canonico
2145,36,4,35,Children,2017-06-03,Canonico
2146,36,4,36,Charge,2017-06-10,Canonico
2147,36,4,37,Scream,2017-06-17,Canonico
2148,113,4,38,Smoke Signal,2018-07-23,Canonico
2149,113,4,39,Pain,2018-07-30,Canonico
2150,113,4,40,Old Story,2018-08-06,Canonico
2151,113,4,41,Trust,2018-08-13,Canonico
2152,113,4,42,Reply,2018-08-20,Canonico
2153,113,4,43,Sin,2018-08-27,Canonico
2154,113,4,44,Wish,2018-09-03,Canonico
2155,113,4,45,Outside the Walls of Orvud District,2018-09-10,Canonico
2156,113,4,46,Ruler of the Walls,2018-09-17,Canonico
2157,113,4,47,Friends,2018-09-24,Canonico
2158,113,4,48,Bystander,2018-10-01,Canonico
2159,113,4,49,Night of the Battle to Retake the Wall,2018-10-08,Canonico
2160,37,4,50,The Town Where Everything Began,2018-10-15,Canonico
2161,37,4,51,Thunder Spears,2018-10-22,Canonico
2162,37,4,52,Descent,2018-10-29,Canonico
2163,37,4,53,Perfect Game,2018-11-05,Canonico
2164,37,4,54,Hero,2018-11-12,Canonico
2165,37,4,55,Midnight Sun,2018-11-19,Canonico
2166,37,4,56,The Basement,2018-11-26,Canonico
2167,37,4,57,That Day,2018-12-03,Canonico
2168,37,4,58,Attack Titan,2018-12-10,Canonico
2169,37,4,59,The Other Side of the Wall,2018-12-17,Canonico
2170,38,4,60,The Other Side of the Sea,2020-12-07,Canonico
2171,38,4,61,Midnight Train,2020-12-14,Canonico
2172,38,4,62,The Door of Hope,2020-12-21,Canonico
2173,38,4,63,From One Hand to Another,2020-12-28,Canonico
2174,38,4,64,Declaration of War,2021-01-04,Canonico
2175,38,4,65,The War Hammer Titan,2021-01-11,Canonico
2176,38,4,66,Assault,2021-01-18,Canonico
2177,38,4,67,Assassin's Bullet,2021-01-25,Canonico
2178,38,4,68,Brave Volunteers,2021-02-01,Canonico
2179,38,4,69,A Sound Argument,2021-02-08,Canonico
2180,38,4,70,Deceiver,2021-02-15,Canonico
2181,38,4,71,Guides,2021-02-22,Canonico
2182,38,4,72,Children of the Forest,2021-03-01,Canonico
2183,38,4,73,Savagery,2021-03-08,Canonico
2184,38,4,74,Sole Salvation,2021-03-15,Canonico
2185,38,4,75,Above and Below,2021-03-22,Canonico
2186,38,4,76,Judgment,2021-03-29,Canonico
2187,38,4,77,Sneak Attack,2021-04-05,Canonico
2188,38,4,78,Two Brothers,2021-04-12,Canonico
2189,38,4,79,Memories of the Future,2021-04-19,Canonico
2190,38,4,80,"From You, 2000 Years Ago",2021-04-26,Canonico
2191,38,4,81,Thaw,2021-05-03,Canonico
2192,38,4,82,Sunset,2021-05-10,Canonico
2193,38,4,83,Pride,2021-05-17,Canonico
2194,38,4,84,Night of the End,2021-05-24,Canonico
2195,38,4,85,Traitor,2021-05-31,Canonico
2196,38,4,86,Retrospective,2021-06-07,Canonico
2197,38,4,87,The Dawn of Humanity,2021-06-14,Canonico
2198,38,4,88,The Final Chapters: Special 1,2021-06-21,Canonico
2199,38,4,89,The Final Chapters: Special 2,2021-06-28,Canonico
2200,39,5,1,Tragedy,2014-07-04,Canonico
2201,39,5,2,Incubation,2014-07-11,Canonico
2202,39,5,3,Dove,2014-07-18,Canonico
2203,39,5,4,Supper,2014-07-25,Canonico
2204,39,5,5,Scars,2014-08-01,Canonico
2205,39,5,6,Cloudburst,2014-08-08,Canonico
2206,39,5,7,Captivity,2014-08-15,Canonico
2207,39,5,8,Circular,2014-08-22,Canonico
2208,39,5,9,Birdcage,2014-08-29,Canonico
2209,39,5,10,Aogiri,2014-09-05,Canonico
2210,39,5,11,High Spirits,2014-09-12,Canonico
2211,39,5,12,Ghoul,2014-09-19,Canonico
2212,40,5,13,New Surge,2015-01-09,Misto
2213,40,5,14,Dancing Flowers,2015-01-16,Misto
2214,40,5,15,Hangman,2015-01-23,Misto
2215,40,5,16,Deeper Layers,2015-01-30,Misto
2216,40,5,17,Rift,2015-02-06,Misto
2217,40,5,18,Thousand Paths,2015-02-13,Misto
2218,40,5,19,Permeation,2015-02-20,Misto
2219,40,5,20,Old Nines,2015-02-27,Misto
2220,40,5,21,City in Waiting,2015-03-06,Misto
2221,40,5,22,Last Rain,2015-03-13,Misto
2222,40,5,23,Deluge of Flowers,2015-03-20,Misto
2223,40,5,24,Ken,2015-03-27,Misto
2224,41,5,25,Those Who Hunt: START,2018-04-03,Canonico
2225,41,5,26,Fragments: member,2018-04-10,Canonico
2226,41,5,27,Eve: fresh,2018-04-17,Canonico
2227,41,5,28,Auction: main,2018-04-24,Canonico
2228,41,5,29,Night of Scattering,2018-05-01,Canonico
2229,41,5,30,turn: In the End,2018-05-08,Canonico
2230,41,5,31,mind: Days of Recollections,2018-05-15,Canonico
2231,41,5,32,TAKe: One Who Writhes,2018-05-22,Canonico
2232,41,5,33,Departed Spirit,2018-05-29,Canonico
2233,41,5,34,think: Sway,2018-06-05,Canonico
2234,41,5,35,WritE: The Absent One,2018-06-12,Canonico
2235,41,5,36,Beautiful Dream: Daybreak,2018-06-19,Canonico
2236,42,5,37,And once again: Place,2018-10-09,Canonico
2237,42,5,38,White darkness,2018-10-16,Canonico
2238,42,5,39,Cross Play,2018-10-23,Canonico
2239,42,5,40,:Those Left Behind,2018-10-30,Canonico
2240,42,5,41,"Confluence, Confusion",2018-11-06,Canonico
2241,42,5,42,FACE: Effulgence,2018-11-13,Canonico
2242,42,5,43,Proof: Bonds,2018-11-20,Canonico
2243,42,5,44,incarnation: Awakened Child,2018-11-27,Canonico
2244,42,5,45,Recollection,2018-12-04,Canonico
2245,42,5,46,Call: The Far Side of Tragedy,2018-12-11,Canonico
2246,42,5,47,ACT: Encounters,2018-12-18,Canonico
2247,42,5,48,Finale,2018-12-25,Canonico
2248,43,3,1,Rebirth,2006-10-04,Canonico
2249,43,3,2,Confrontation,2006-10-11,Canonico
2250,43,3,3,Dealings,2006-10-18,Canonico
2251,43,3,4,Pursuit,2006-10-25,Canonico
2252,43,3,5,Tactics,2006-11-01,Canonico
2253,43,3,6,Unraveling,2006-11-08,Canonico
2254,43,3,7,Overcast,2006-11-15,Canonico
2255,43,3,8,Glare,2006-11-22,Canonico
2256,43,3,9,Encounter,2006-11-29,Canonico
2257,43,3,10,Doubt,2006-12-06,Canonico
2258,43,3,11,Assault,2006-12-13,Canonico
2259,43,3,12,Love,2006-12-20,Canonico
2260,43,3,13,Confession,2006-12-27,Canonico
2261,43,3,14,Friend,2007-01-03,Canonico
2262,43,3,15,Wager,2007-01-10,Canonico
2263,44,3,16,Decision,2007-01-24,Canonico
2264,44,3,17,Execution,2007-01-31,Canonico
2265,44,3,18,Ally,2007-02-07,Canonico
2266,44,3,19,Matsuda,2007-02-14,Canonico
2267,44,3,20,Makeshift,2007-02-21,Canonico
2268,44,3,21,Performance,2007-02-28,Canonico
2269,44,3,22,Guidance,2007-03-07,Canonico
2270,44,3,23,Frenzy,2007-03-14,Canonico
2271,44,3,24,Revival,2007-03-21,Canonico
2272,44,3,25,Silence,2007-03-28,Canonico
2273,45,3,26,Renewal,2007-04-11,Canonico
2274,45,3,27,Abduction,2007-04-18,Canonico
2275,45,3,28,Impatience,2007-04-25,Canonico
2276,45,3,29,Father,2007-05-02,Canonico
2277,45,3,30,Justice,2007-05-09,Canonico
2278,45,3,31,Transfer,2007-05-16,Canonico
2279,45,3,32,Selection,2007-05-23,Canonico
2280,45,3,33,Scorn,2007-05-30,Canonico
2281,45,3,34,Vigilance,2007-06-06,Canonico
2282,45,3,35,Malice,2007-06-13,Canonico
2283,45,3,36,1.28,2007-06-20,Canonico
2284,45,3,37,New World,2007-06-27,Canonico
2285,46,4,1,Hagane no renkinjutsushi,2009-04-05,Canonico
2286,46,4,2,Hajimari no hi,2009-04-12,Canonico
2287,46,4,3,Jakyô no machi,2009-04-19,Canonico
2288,46,4,4,An Alchemist's Distress,2009-04-26,Canonico
2289,46,4,5,Rain of Sorrow,2009-05-03,Canonico
2290,46,4,6,Kibou no michi,2009-05-10,Canonico
2291,46,4,7,Kakusareta shinjitsu,2009-05-17,Canonico
2292,46,4,8,Daigo kenkyuujo,2009-05-24,Canonico
2293,46,4,9,Tsukurareta omoi,2009-05-31,Canonico
2294,46,4,10,Sorezore no yukusaki,2009-06-07,Canonico
2295,46,4,11,Rasshubarê no kiseki,2009-06-14,Canonico
2296,47,4,12,"Ichi wa zen, Zen wa ichi",2009-06-21,Canonico
2297,47,4,13,Daburisu no kemono tachi,2009-06-28,Canonico
2298,47,4,14,Chika ni hisomu mono tachi,2009-07-05,Canonico
2299,47,4,15,Touhou no shisha,2009-07-12,Canonico
2300,47,4,16,Tomo no ashiato,2009-07-19,Canonico
2301,47,4,17,Reitetsu na honoo,2009-07-26,Canonico
2302,47,4,18,Chiisana ningen no gouman na tenohira,2009-08-02,Canonico
2303,47,4,19,Shinazaru mono no shi,2009-08-09,Canonico
2304,47,4,20,Bozen no chichi,2009-08-16,Canonico
2305,47,4,21,Gusha no zenshin,2009-08-23,Canonico
2306,47,4,22,Tooku no senaka,2009-08-30,Canonico
2307,47,4,23,Ikusaba no shoujo,2009-09-06,Canonico
2308,47,4,24,Hara no naka,2009-09-13,Canonico
2309,47,4,25,Yami no tobira,2009-09-20,Canonico
2310,47,4,26,Saikai,2009-09-27,Canonico
2311,47,4,27,Hazama no utage,2009-10-04,Canonico
2312,47,4,28,Otousama,2009-10-11,Canonico
2313,47,4,29,Gusha no agaki,2009-10-18,Canonico
2314,47,4,30,Ishuvâru senmetsusen,2009-10-25,Canonico
2315,47,4,31,520 senzu no yakusoku,2009-11-01,Canonico
2316,47,4,32,Daisoutou no musuko,2009-11-08,Canonico
2317,47,4,33,Burigguzu no hokuheki,2009-11-15,Canonico
2318,47,4,34,Koori no joou,2009-11-22,Canonico
2319,47,4,35,Kono kuni no katachi,2009-11-29,Canonico
2320,47,4,36,Kazoku no shouzou,2009-12-06,Canonico
2321,47,4,37,Hajimari no homunkurusu,2009-12-13,Canonico
2322,47,4,38,Bazukûru no gekitou,2009-12-20,Canonico
2323,47,4,39,Hakuchuu no yume,2009-12-27,Canonico
2324,47,4,40,Homunkurusu,2010-01-03,Canonico
2325,47,4,41,Naraku,2010-01-10,Canonico
2326,47,4,42,Hangeki no kizashi,2010-01-17,Canonico
2327,47,4,43,Ari no hitokami,2010-01-24,Canonico
2328,47,4,44,Barin barin no zenkai,2010-01-31,Canonico
2329,47,4,45,Yakusoku no hi,2010-02-07,Canonico
2330,48,4,46,Semaru kage,2010-02-21,Canonico
2331,48,4,47,Yami no shisha,2010-02-28,Canonico
2332,48,4,48,Chikadou no chikai,2010-03-07,Canonico
2333,48,4,49,Oyako no jou,2010-03-14,Canonico
2334,48,4,50,Sentoraru douran,2010-03-21,Canonico
2335,48,4,51,Fushi no gundan,2010-03-28,Canonico
2336,48,4,52,Minna no chikara,2010-04-04,Canonico
2337,48,4,53,Fukushuu no honoo,2010-04-11,Canonico
2338,48,4,54,Rekka no saki ni,2010-04-18,Canonico
2339,48,4,55,Otonatachi no ikizama,2010-04-25,Canonico
2340,48,4,56,Daisoutou no kikan,2010-05-02,Canonico
2341,48,4,57,Eien no itoma,2010-05-09,Canonico
2342,48,4,58,Hitobashira,2010-05-16,Canonico
2343,48,4,59,Ushinawareta hikari,2010-05-23,Canonico
2344,48,4,60,"Ten no hitomi, shi no tobira",2010-05-30,Canonico
2345,48,4,61,Kami o nomikomishi mono,2010-06-06,Canonico
2346,48,4,62,Seizetsunaru hangeki,2010-06-13,Canonico
2347,48,4,63,Tobira no mukougawa,2010-06-20,Canonico
2348,48,4,64,Tabiji no hate,2010-06-27,Canonico
2349,49,3,1,Hajime no ippo,2000-10-04,Canonico
2350,49,3,2,Doryoku no seika,2000-10-11,Canonico
2351,49,3,3,Ureshi namida,2000-10-18,Canonico
2352,49,3,4,Shado bokushingu,2000-10-25,Canonico
2353,49,3,5,Three months for the counter,2000-11-01,Canonico
2354,49,3,6,Saisen no gongu,2000-11-08,Canonico
2355,49,3,7,1 cm no hakairyoku,2000-11-15,Canonico
2356,49,3,8,Promise to Meet Again,2000-11-22,Canonico
2357,49,3,9,C Class License,2000-11-29,Canonico
2358,49,3,10,Debut Match!,2000-12-06,Canonico
2359,49,3,11,Obsession for Victory,2000-12-13,Canonico
2360,49,3,12,Becoming a Bully's Buddy,2000-12-20,Canonico
2361,49,3,13,The Eastern Japan Rookie Championship Tournament Begins,2000-12-27,Canonico
2362,49,3,14,Powerful Arms! Hooks vs. Uppercut!,2001-01-03,Canonico
2363,49,3,15,Test of Endurance,2001-01-10,Canonico
2364,49,3,16,Anticipating a Fierce Fight,2001-01-17,Canonico
2365,49,3,17,Ippo on the Beach,2001-01-24,Canonico
2366,49,3,18,Clinch,2001-01-31,Canonico
2367,49,3,19,Dream of a KO,2001-02-07,Canonico
2368,49,3,20,Shotgun's Menace,2001-02-14,Canonico
2369,49,3,21,The Way to Capture a Prodigy,2001-02-21,Canonico
2370,49,3,22,Forward! Forward!!,2001-02-28,Canonico
2371,49,3,23,The Other Semi-Final,2001-03-07,Canonico
2372,49,3,24,To the Promised Place...,2001-03-14,Canonico
2373,49,3,25,"Grudges, Sorrows & Dreams",2001-03-21,Canonico
2374,49,3,26,The Battle for Distance,2001-03-28,Canonico
2375,49,3,27,Death Match,2001-04-04,Canonico
2376,49,3,28,Victory or Defeat,2001-04-11,Canonico
2377,50,3,29,Rocky of Naniwa,2001-04-18,Canonico
2378,50,3,30,To Enemy Ground,2001-04-25,Canonico
2379,50,3,31,Traces of Intense Battles,2001-05-02,Canonico
2380,50,3,32,Throw Your Right!,2001-05-09,Canonico
2381,50,3,33,Smash Force,2001-05-16,Canonico
2382,50,3,34,The Rookie King,2001-05-23,Canonico
2383,50,3,35,The Counting Journey,2001-05-30,Canonico
2384,50,3,36,The Champ and I,2001-06-06,Canonico
2385,50,3,37,A Thing to Strive For,2001-06-13,Canonico
2386,50,3,38,Two Rookies of the Year,2001-06-20,Canonico
2387,50,3,39,Challenge in a Foreign Land,2001-06-27,Canonico
2388,50,3,40,A Counter to Surpass All Counters,2001-07-04,Canonico
2389,50,3,41,Barf-michi's Big Fight,2001-07-11,Canonico
2390,50,3,42,Sharing a Dream,2001-07-18,Canonico
2391,50,3,43,The Speed Star,2001-07-25,Canonico
2392,50,3,44,Blind Spot in the Ring,2001-08-01,Canonico
2393,50,3,45,The White Fangs of the Wolf,2001-08-08,Canonico
2394,50,3,46,Be the Gazelle,2001-08-15,Canonico
2395,50,3,47,The Fighting Spirit Within,2001-08-22,Canonico
2396,50,3,48,The Red Wolf,2001-08-29,Canonico
2397,50,3,49,The Courage to Believe,2001-09-05,Canonico
2398,50,3,50,Something to Convey,2001-09-12,Canonico
2399,50,3,51,The Group Date,2001-09-19,Canonico
2400,50,3,52,The Challenger (Recap),2001-09-26,Canonico
2401,50,3,53,So That I Can Be Myself,2001-10-03,Canonico
2402,50,3,54,Fists of the Champ,2001-10-10,Canonico
2403,50,3,55,The Japan Featherweight Title Match,2001-10-17,Canonico
2404,50,3,56,The Power That Stands in the Way,2001-10-24,Canonico
2405,50,3,57,Conclusion,2001-10-31,Canonico
2406,51,3,58,Heartbroken,2001-11-07,Canonico
2407,51,3,59,A Determined Gaze,2001-11-14,Canonico
2408,51,3,60,Rival,2001-11-21,Canonico
2409,51,3,61,Comeback Anxiety,2001-11-28,Canonico
2410,51,3,62,Revival,2001-12-05,Canonico
2411,51,3,63,Youth of Fire,2001-12-12,Canonico
2412,51,3,64,Hot Rod Era,2001-12-19,Canonico
2413,51,3,65,The Summer of the Kamogawa Corps,2001-12-26,Canonico
2414,51,3,66,Mr. Takamura's Tears,2002-01-02,Canonico
2415,51,3,67,The Kamogawa Gym Swings Into Action,2002-01-09,Canonico
2416,51,3,68,The Coach's Crisis,2002-01-16,Canonico
2417,51,3,69,The Trap of the Southpaw,2002-01-23,Canonico
2418,51,3,70,The Young Punk,2002-01-30,Canonico
2419,51,3,71,Time for the Showdown,2002-02-06,Canonico
2420,51,3,72,Lollapalooza,2002-02-13,Canonico
2421,51,3,73,Surpass That Moment,2002-02-20,Canonico
2422,51,3,74,Mixup,2002-02-27,Canonico
2423,51,3,75,A Step Further,2002-03-06,Canonico
2424,114,3,76,Boxer's Fist,2002-03-13,Canonico
2425,52,1,1,Shindara Odoroita!,1992-10-10,Canonico
2426,52,1,2,Reikai no Koenma! Fukkatsu e no Shiren,1992-10-17,Canonico
2427,52,1,3,Oitsumerareta Kuwabara! Otoko no chikai,1992-10-24,Canonico
2428,52,1,4,Atsuki Hono! Koibito no Kizuna,1992-10-31,Canonico
2429,52,1,5,Yusuke Fukkatsu! Aratanaru Shimei,1992-11-07,Canonico
2430,52,1,6,"Sanbiki no Yokai! Hiei, Kurama, Goki",1992-11-14,Canonico
2431,52,1,7,Kurama no Himitsu?! Haha To Ko no Kizuna,1992-11-21,Canonico
2432,52,1,8,Keiko Ayaushi! Jaganshi Hiei,1992-11-28,Canonico
2433,52,1,9,Genkai no Keishosha Tonamento Kaishi,1992-12-05,Canonico
2434,52,1,10,Kurayami no Shito! Kuwabara Reiki no Ken,1992-12-12,Canonico
2435,52,1,11,Yusuke Kurusen! Kizudarake Hangeki,1992-12-19,Canonico
2436,52,1,12,Rando Arawaru! Kuwabara Munen no Haiboku,1992-12-26,Canonico
2437,52,1,13,Yusuke vs. Rando Midariretobu Yojitsu,1993-01-02,Canonico
2438,52,1,14,Meikyujo no shi seiju! Reikai e no chosen,1993-01-09,Canonico
2439,52,1,15,Utsukushiki Bara no Mai! Karei Naru Kurama,1993-01-16,Canonico
2440,52,1,16,Tobi Yo Reiken! Kuwabara Otoko no Shobu,1993-01-23,Canonico
2441,52,1,17,Byakko Jigoku no Otakebi,1993-01-30,Canonico
2442,52,1,18,Hiei Shusen! Kirisaku Ken,1993-02-06,Canonico
2443,52,1,19,Saigo no Shiseiju Suzaku,1993-02-13,Canonico
2444,52,1,20,Okugi Gekitotsu! Shichi Nin no Suzaku,1993-02-20,Canonico
2445,52,1,21,Yusuke Inochi o Kaketa Hangeki,1993-02-27,Canonico
2446,52,1,22,Kanashimi Bishojo Yukina,1993-03-06,Canonico
2447,52,1,23,Yami no Shisha! Toguro Kyodai,1993-03-13,Canonico
2448,52,1,24,Osoroshiki Kyoteki! San Kishu,1993-03-20,Canonico
2449,52,1,25,Moero Kuwabara! Ai no Sokojikara,1993-03-27,Canonico
2450,53,1,26,Ankoku Bujutsukai e no Shotaisha,1993-04-10,Canonico
2451,53,1,27,Shi no Funede! Jigoku no Shima e,1993-04-17,Canonico
2452,53,1,28,Chiisana Kyoteki! Rinku no Higi,1993-04-24,Canonico
2453,53,1,29,Chi no Hana o Sakasu Kurama!,1993-05-01,Canonico
2454,53,1,30,Mikan no Oshigi Ensatsu Kokuryuha,1993-05-08,Canonico
2455,53,1,31,Yoidore Senshi! Chu no Suiken,1993-05-15,Canonico
2456,53,1,32,Naifu Ejji Desu Matchi,1993-05-22,Canonico
2457,53,1,33,Gekitotsu! Best 8 Dero,1993-05-29,Canonico
2458,53,1,34,Shoritsu Maru Ten Maru Go Pasento no Shito,1993-06-05,Canonico
2459,53,1,35,Fukumen no Shotai?! Utsukushiki Senshi,1993-06-12,Canonico
2460,53,1,36,Yabo o Funsai! Hikari no Senrei,1993-06-19,Canonico
2461,53,1,37,Yami no shinobu · masho tsukai chimu,1993-06-26,Canonico
2462,53,1,38,Kurama Muzan! Shi no Kesho,1993-07-03,Canonico
2463,53,1,39,Funsai! Yusuke Ikari no Tekken,1993-07-10,Canonico
2464,53,1,40,Kazetsukai Jin! Arashi no Kuchusen,1993-07-17,Canonico
2465,53,1,41,Reikodan! Igai Na Ketchaku?!,1993-07-24,Canonico
2466,53,1,42,Kesshi no Kuwabara! Ai no Totsugeki,1993-07-31,Canonico
2467,53,1,43,Fukumen Senshi no Kubishiki Sugao,1993-08-07,Canonico
2468,53,1,44,Genkai Kara no Saidai no Shiren,1993-08-14,Canonico
2469,53,1,45,Hiei Rensen! Gekite Kokuryuha!,1993-08-21,Canonico
2470,53,1,46,Senritsu! Kuromomotaro no Henshin,1993-08-28,Canonico
2471,53,1,47,Densetsu no Tosoku! Yoko Kurama,1993-09-04,Canonico
2472,53,1,48,Yami Aitemu · Shide no Hagoromo,1993-09-11,Canonico
2473,53,1,49,Sareta Chikara! Genkai no Shito,1993-09-18,Canonico
2474,53,1,50,Matoka · Suzuki no chosen!,1993-09-25,Canonico
2475,53,1,51,Shukumei no Taiketsu! Toguro no Kage,1993-10-02,Canonico
2476,53,1,52,Genkai Chiru! 50 Nen Me no Ketchaku,1993-10-09,Canonico
2477,53,1,53,Arashi no Mae! Kanashimi o Koete,1993-10-16,Canonico
2478,53,1,54,Haran no Kessho Sen Kaishi!,1993-10-23,Canonico
2479,53,1,55,Bakuretsu! Mezame Ta Yoko,1993-10-30,Canonico
2480,53,1,56,Kesshi no Kurama! Saigo no Te,1993-11-06,Canonico
2481,53,1,57,Kyo! Yoroi o Hazushi Ta Bui,1993-11-13,Canonico
2482,53,1,58,Kyukyoku Ougi! Hoero Kokuryuha,1993-11-20,Canonico
2483,53,1,59,Toguro Kei no Bukimi na Kage,1993-11-27,Canonico
2484,53,1,60,Ikari Bakuhatsu! Kuwabara no Hangeki,1993-12-04,Canonico
2485,53,1,61,Shukumei no Taiketsu! Arashi no Taisho Sen Kaishi,1993-12-11,Canonico
2486,53,1,62,Toguro Hyaku Pasento no Kyofu!,1993-12-18,Canonico
2487,53,1,63,Yusuke Jo! Genkai He no Kanashii Shiren,1993-12-25,Canonico
2488,53,1,64,Shito Ketchaku! Saigo no Furu Pawa,1994-01-01,Canonico
2489,53,1,65,Togi Jo Totomoni Kieru Yabo,1994-01-08,Canonico
2490,53,1,66,Toguro no Tsugunai. Ichiban no Nozomi,1994-01-15,Canonico
2491,54,1,67,Aratanaru Purorogu,1994-01-29,Canonico
2492,54,1,68,Yon Jigen Yashiki Ni Hisomu Wana,1994-02-05,Canonico
2493,54,1,69,Kinku no Pawa! Kurama no Zuno,1994-02-12,Canonico
2494,54,1,70,Osorubeki Shinjitsu! Arata Na Nazo,1994-02-19,Canonico
2495,54,1,71,Semari Kuru Kyofu! Makai no Tobira,1994-02-26,Canonico
2496,54,1,72,Makai no Shisha! Nananin no Teki,1994-03-05,Canonico
2497,54,1,73,Shinobiyoru Dokuta no Ma no Te,1994-03-12,Canonico
2498,54,1,74,Teritori o Uchi Yabure!!,1994-03-19,Canonico
2499,54,1,75,Shiman. U Ni Hisomu Wana,1994-03-26,Canonico
2500,54,1,76,Kuwabara Fukkatsu?! Mezame Ta Chikara,1994-04-02,Canonico
2501,54,1,77,Reikai Tantei no Kuroi Kako,1994-04-09,Canonico
2502,54,1,78,Shutsugeki! Daku Enjeru,1994-04-16,Canonico
2503,54,1,79,Yusuke Jo Gekisou! Kuwabara o Sukue!,1994-04-23,Canonico
2504,54,1,80,Hagiri no Hyoteki! Shi Mon Juji Madara,1994-04-30,Canonico
2505,54,1,81,Dokutsu no Naka no Gemu Warudo,1994-05-07,Canonico
2506,54,1,82,Gemu Masuta Kyoi no Jitsuryoku,1994-05-14,Canonico
2507,54,1,83,Nokosa Re Ta Shudan! Kurama no Ketsudan,1994-05-21,Canonico
2508,54,1,84,Kurama no ikari! Shoutai wa dareda?!,1994-05-28,Canonico
2509,54,1,85,Reikai Tantei. Shukumei no Ichi Ki Uchi,1994-06-04,Canonico
2510,54,1,86,Yusuke Jo Kusen! Ketteiteki Na Sa,1994-06-11,Canonico
2511,54,1,87,Koenma - Kakugo no Mafukan!,1994-06-18,Canonico
2512,54,1,88,Sensui - Tokihanata Re Ta Hijiri Hikari Ki,1994-06-25,Canonico
2513,54,1,89,Yokan! Subete ga tomarutoki,1994-07-02,Canonico
2514,54,1,90,Tomo no Ishi o Tsuge!,1994-07-09,Canonico
2515,54,1,91,Kakusei no Toki! Batoru Futatabi,1994-07-16,Canonico
2516,54,1,92,Kyukyoku no Tatakai! Mazoku no Akashi,1994-07-23,Canonico
2517,54,1,93,Ketchaku! Makai no Shito!,1994-07-30,Canonico
2518,54,1,94,Epirogu! Ashita e!,1994-08-06,Canonico
2519,55,1,95,Yusuke no Unmei. Kiken no Ashioto,1994-08-13,Canonico
2520,55,1,96,Yami no Homon Sha - Fukamaru Nazo,1994-08-20,Canonico
2521,55,1,97,Wakare - Sorezore no Tabidachi,1994-08-27,Canonico
2522,55,1,98,Makai he! Chichi to no Taimen,1994-09-03,Canonico
2523,55,1,99,Wasure e nu Kioku. Tanjo no Toki,1994-09-10,Canonico
2524,55,1,100,Akasareru Jagan no Himitsu,1994-09-17,Canonico
2525,55,1,101,Makai Tozoku - Sennen me no Saikai,1994-09-24,Canonico
2526,55,1,102,Yoko Henka! Shinobiyoru Satsui,1994-10-01,Canonico
2527,55,1,103,Inheritance,1994-10-08,Canonico
2528,55,1,104,Igai na Teian - Makai no Hendo,1994-10-15,Canonico
2529,55,1,105,Makai Taisen - Yosen Kaishi!,1994-10-22,Canonico
2530,55,1,106,Tatakau Oyako! Yomi to Shura,1994-10-29,Canonico
2531,55,1,107,Gekito! Yume ni Kake ta Otoko Tachi,1994-11-05,Canonico
2532,55,1,108,"Kurama, Kako to no Ketsubetsu",1994-11-12,Canonico
2533,55,1,109,Taiketsu! Hiei to Mukuro,1994-11-19,Canonico
2534,55,1,110,Ore no Chikara. Kore ga Subete Da!,1994-11-26,Canonico
2535,55,1,111,Ketchaku! Gekito no Hate Ni,1994-12-03,Canonico
2536,55,1,112,Foeba! YuYu Hakusho,1994-12-10,Canonico
2537,56,4,1,Ryomen Sukuna,2020-10-03,Canonico
2538,56,4,2,For Myself,2020-10-10,Canonico
2539,56,4,3,Girl of Steel,2020-10-17,Canonico
2540,56,4,4,Curse Womb Must Die,2020-10-24,Canonico
2541,56,4,5,Curse Womb Must Die -II-,2020-10-31,Canonico
2542,56,4,6,After Rain,2020-11-07,Canonico
2543,56,4,7,Assault,2020-11-14,Canonico
2544,56,4,8,Boredom,2020-11-21,Canonico
2545,56,4,9,Small Fry and Reverse Retribution,2020-11-28,Canonico
2546,56,4,10,Idle Transfiguration,2020-12-05,Canonico
2547,56,4,11,Narrow-minded,2020-12-12,Canonico
2548,56,4,12,"To You, Someday",2020-12-19,Canonico
2549,56,4,13,Tomorrow,2020-12-26,Canonico
2550,56,4,14,Kyoto Sister School Exchange Event: Group Battle 0,2021-01-02,Canonico
2551,56,4,15,Kyoto Sister School Exchange Event: Group Battle 1,2021-01-09,Canonico
2552,56,4,16,Kyoto Sister School Exchange Event: Group Battle 2,2021-01-16,Canonico
2553,56,4,17,Kyoto Sister School Exchange Event: Group Battle 3,2021-01-23,Canonico
2554,56,4,18,Sage,2021-01-30,Canonico
2555,56,4,19,Black Flash,2021-02-06,Canonico
2556,56,4,20,Nonstandard,2021-02-13,Canonico
2557,56,4,21,Jujutsu Koshien,2021-02-20,Canonico
2558,56,4,22,The Origin of Blind Obedience,2021-02-27,Canonico
2559,56,4,23,The Origin of Blind Obedience - 2 -,2021-03-06,Canonico
2560,56,4,24,Accomplices,2021-03-13,Canonico
2561,57,4,25,Hidden Inventory,2023-07-06,Canonico
2562,57,4,26,Hidden Inventory: Part 2,2023-07-13,Canonico
2563,57,4,27,Hidden Inventory: Part 3,2023-07-20,Canonico
2564,57,4,28,Hidden Inventory: Part 4,2023-07-27,Canonico
2565,57,4,29,Premature Death,2023-08-03,Canonico
2566,57,4,30,It's Like That,2023-08-10,Canonico
2567,57,4,31,Evening Festival,2023-08-17,Canonico
2568,57,4,32,The Shibuya Incident,2023-08-24,Canonico
2569,57,4,33,"Shibuya Incident - Gate, Open",2023-08-31,Canonico
2570,57,4,34,Pandemonium,2023-09-07,Canonico
2571,57,4,35,Seance,2023-09-14,Canonico
2572,57,4,36,Dull Knife,2023-09-21,Canonico
2573,57,4,37,Red Scale,2023-09-28,Canonico
2574,57,4,38,Fluctuations,2023-10-05,Canonico
2575,57,4,39,Fluctuations - Part 2,2023-10-12,Canonico
2576,57,4,40,Thunderclap,2023-10-19,Canonico
2577,57,4,41,Thunderclap - Part 2,2023-10-26,Canonico
2578,57,4,42,Right and Wrong,2023-11-02,Canonico
2579,57,4,43,Right and Wrong - Part 2,2023-11-09,Canonico
2580,57,4,44,Right and Wrong - Part 3,2023-11-16,Canonico
2581,57,4,45,Metamorphosis,2023-11-23,Canonico
2582,57,4,46,Metamorphosis - Part 2,2023-11-30,Canonico
2583,57,4,47,"Shibuya Incident - Gate, Close",2023-12-07,Canonico
2584,58,2,1,Stirrings of Destiny,2001-01-08,Canonico
2585,58,2,2,Those Who Squirm,2001-01-15,Canonico
2586,58,2,3,The Beast of Yasha Crag,2001-01-22,Canonico
2587,58,2,4,The Fang and the Tears,2001-01-29,Canonico
2588,58,2,5,A Warrior's Heart,2001-02-05,Canonico
2589,58,2,6,A Man's Stand,2001-02-12,Canonico
2590,58,2,7,Gripping Attack,2001-02-19,Canonico
2591,58,2,8,Demon,2001-02-26,Canonico
2592,58,2,9,The Division,2001-03-05,Canonico
2593,58,2,10,Battlefield,2001-03-12,Canonico
2594,58,2,11,Gaia,2001-03-19,Canonico
2595,58,2,12,Bite Marks,2001-03-26,Canonico
2596,58,2,13,The Midnight Hour,2001-04-02,Canonico
2597,58,2,14,Lullaby,2001-04-09,Canonico
2598,58,2,15,Reflections,2001-04-16,Canonico
2599,115,2,16,Coming Home,2001-04-23,Canonico
2600,115,2,17,Champion,2001-04-30,Canonico
2601,115,2,18,The Cord-Cutter,2001-05-07,Canonico
2602,115,2,19,The Right to Fight,2001-05-14,Canonico
2603,115,2,20,An Honorable Loss,2001-05-21,Canonico
2604,115,2,21,An Unlikely Challenger,2001-05-28,Canonico
2605,115,2,22,Head-On Collision,2001-06-04,Canonico
2606,115,2,23,Medical Miracle,2001-06-11,Canonico
2607,115,2,24,The King's Ransom,2001-06-18,Canonico
2608,59,2,25,Start,2001-07-09,Canonico
2609,59,2,26,Super A-Class Reserver,2001-07-16,Canonico
2610,59,2,27,The Ultimate Goal,2001-07-23,Canonico
2611,59,2,28,Here Comes the King,2001-07-30,Canonico
2612,59,2,29,The Right to Fight Him,2001-08-06,Canonico
2613,59,2,30,The Professionals,2001-08-13,Canonico
2614,59,2,31,The Surpasser,2001-08-20,Canonico
2615,59,2,32,The Reason Why He Can't Lose,2001-08-27,Canonico
2616,59,2,33,The Warrior vs. The Chivalrous,2001-09-03,Canonico
2617,59,2,34,The Fighter,2001-09-10,Canonico
2618,59,2,35,The Fang,2001-09-17,Canonico
2619,59,2,36,Extreme! Orochi Ryu,2001-09-24,Canonico
2620,59,2,37,All Out!,2001-10-01,Canonico
2621,59,2,38,Pro Wrestling Show,2001-10-08,Canonico
2622,59,2,39,Fate! Sonic Fists,2001-10-15,Canonico
2623,59,2,40,Men Who Threw Away Their Future,2001-10-22,Canonico
2624,59,2,41,"Doppo Orochi, Being Active!",2001-10-29,Canonico
2625,59,2,42,The Successor,2001-11-05,Canonico
2626,59,2,43,Tatsujin vs. Monster,2001-11-12,Canonico
2627,59,2,44,Fight for Victory,2001-11-19,Canonico
2628,59,2,45,Secret War in Vietnam,2001-11-26,Canonico
2629,59,2,46,The Evolved Genius,2001-12-03,Canonico
2630,59,2,47,Resolution,2001-12-10,Canonico
2631,59,2,48,Encounter,2001-12-17,Canonico
2632,60,2,1,Senritsu no Blue Eyes White Dragon,2000-04-18,Canonico
2633,60,2,2,Illusionist No-Face no Wana,2000-04-25,Canonico
2634,60,2,3,Ushinawareshi Exodia,2000-05-02,Canonico
2635,60,2,4,Insekuta Konbo,2000-05-09,Canonico
2636,60,2,5,Kyuukyoku Kanzentai: Great Moth,2000-05-16,Canonico
2637,60,2,6,Kareinaru Harpie Lady,2000-05-23,Filler
2638,60,2,7,Kaijin Leviathan,2000-05-30,Canonico
2639,60,2,8,Ubawareta Blue Eyes White Dragon,2000-06-06,Canonico
2640,60,2,9,Kishikaisei! Majikaru shiruku hatto,2000-06-13,Canonico
2641,60,2,10,Gyakushuu no buruaizu howaito doragon,2000-06-20,Canonico
2642,60,2,11,Yuujou Power! Barbarian Ichigou - Niigou,2000-06-27,Canonico
2643,60,2,12,Kuroki Honoo! Red Eyes Black Dragon,2000-07-04,Canonico
2644,60,2,13,Metamorph Pot no Wana! Honoo no Kenshi Ayaushi,2000-07-11,Canonico
2645,60,2,14,Shikkoku no Duel! Yami Kuramashi no Shiro,2000-07-18,Canonico
3022,70,5,167,Ultra Security House Unit,2022-03-09,Canonico
2646,60,2,15,Yami o Kirisake! Hikari no Gofuuken,2000-07-25,Canonico
2647,60,2,16,Gekitotsu! Blue Eyes vs Red Eyes,2000-08-01,Canonico
2648,60,2,17,Kyoufu! Living Dead no Yobigoe,2000-08-08,Canonico
2649,60,2,18,Migi Te ni Tate o Hidari Te ni Ken o,2000-08-15,Canonico
2650,60,2,19,Meikyuu no Tag Duel,2000-08-22,Canonico
2651,60,2,20,Sanshin Gattai! Gate Guardian,2000-08-29,Canonico
2652,60,2,21,Akuma Ryuu: Black Demons Dragon,2000-09-05,Canonico
2653,60,2,22,Shukumei no Duel! Yuugi vs Kaiba,2000-09-12,Canonico
2654,60,2,23,Saikyou! Karei! Blue Eyes Ultimate Dragon,2000-09-19,Canonico
2655,60,2,24,Kuriboh Zoushoku! Kyougaku no Ketsumatsu,2000-09-26,Canonico
2656,60,2,25,Namida no Duel! Friendship,2000-10-03,Canonico
2657,60,2,26,Mokuba o Sukue! Kaiba vs Pegasus,2000-10-10,Canonico
2658,60,2,27,Kaiba Chiru! Muteki no Toon World,2000-10-17,Canonico
2659,60,2,28,Kessen Zen'ya! Pegasus no Himitsu,2000-10-24,Canonico
2660,60,2,29,Zettaizetsumei! Yuuwaku no Shadow,2000-10-31,Canonico
2661,60,2,30,Densetsu no Saikyou Senshi Chaos Soldier Kourin,2000-11-07,Canonico
2662,60,2,31,Kyouaku: Heavy Metal Deck,2000-11-14,Canonico
2663,60,2,32,Toki o Koero! Red Eyes Black Metal Dragon,2000-11-21,Canonico
2664,60,2,33,Yuujou no Kesshousen! Yuugi vs Jounouchi (Zenpen),2000-11-28,Canonico
2665,60,2,34,Yuujou no Kesshousen! Yuugi vs Jounouchi (Kouhen),2000-12-05,Canonico
2666,60,2,35,Final Duel: Yuugi vs Pegasus,2000-12-12,Canonico
2667,60,2,36,Kouryoku Funou!? Muteki no Toon Gundan,2000-12-19,Canonico
2668,60,2,37,Hangeki Kaishi! Mind Shuffle,2000-12-26,Canonico
2669,60,2,38,Jagan Hatsudou! Sacrifice,2001-01-02,Canonico
2670,60,2,39,Hikari to Yami no Yuugou: Black Chaos Kourin,2001-01-09,Canonico
2671,60,2,40,King of Duelists,2001-01-16,Filler
2672,60,2,41,America kara Kita Shoujo,2001-01-23,Filler
2673,60,2,42,Hissatsu no Shadow Ghoul,2001-01-30,Canonico
2674,60,2,43,Big 5's Trap: Duel Monsters Quest,2001-02-06,Canonico
2675,60,2,44,DM Quest 2: The Legendary Hero - Yugi,2001-02-13,Canonico
2676,60,2,45,DM Quest 3: Master of Dragon Knight,2001-02-20,Canonico
2677,60,2,46,The Mysterious Transfer Student: Ryuji Otogi,2001-02-27,Canonico
2678,60,2,47,Showdown! Dungeon Dice Monsters,2001-03-06,Canonico
2679,60,2,48,Yugi's Tough Battle: God Orguss's Fierce Assault,2001-03-13,Canonico
2680,60,2,49,The Miracle Dimension: The Black Magician Is Summoned,2001-03-20,Canonico
2681,60,2,50,Challenge from the Past: The Terrifying Zera,2001-03-27,Canonico
2682,60,2,51,The Shattered Millennium Puzzle,2001-04-03,Canonico
2683,61,2,52,The Pharaoh's Lost Memories,2001-04-17,Canonico
2684,61,2,53,The Fiery Dance Battle,2001-04-24,Canonico
2685,61,2,54,This City Will Become Battle City,2001-05-01,Canonico
2686,61,2,55,Ghouls Attacks: Red-Eyes Black Dragon Targeted,2001-05-08,Canonico
2687,61,2,56,Clash! Battle City Begins,2001-05-15,Canonico
2688,61,2,57,Reversal: Chain Destruction,2001-05-22,Canonico
2689,61,2,58,Espar Roba: Terror of the Psychic Deck,2001-05-29,Canonico
2690,61,2,59,Gamble of Courage: The Spinning Roulette Spider,2001-06-05,Canonico
2691,61,2,60,The Black Magician Master: Pandora,2001-06-12,Canonico
2692,61,2,61,Soul of the Black Magic,2001-06-19,Canonico
2693,61,2,62,The Magician's Disciple: Black Magician Girl,2001-06-26,Canonico
2694,61,2,63,The Trap of Revenge: Rampage! Raraside,2001-07-03,Canonico
2695,61,2,64,The Steel Knight: Gearfried,2001-07-10,Canonico
2696,61,2,65,Marik Moves: God Combo,2001-07-17,Canonico
2697,61,2,66,Slifer the Sky Dragon,2001-07-24,Canonico
2698,61,2,67,Defeat God! The Ultimate Infinite Loop,2001-07-31,Canonico
2699,61,2,68,Invisible Enemy: Sea Stealth II,2001-08-07,Canonico
2700,61,2,69,The Legendary Fisherman,2001-08-14,Canonico
2701,61,2,70,The Mask's Cures: The High Altitude Duel,2001-08-21,Canonico
2702,61,2,71,Seal God Cards,2001-08-28,Canonico
2703,61,2,72,Unite!,2001-09-04,Canonico
2704,61,2,73,Obelisk the Tormentor,2001-09-11,Canonico
2705,61,2,74,Bonds,2001-09-18,Canonico
2706,61,2,75,A Cruel Duel: Yugi vs. Jonouchi,2001-09-25,Canonico
2707,61,2,76,Awaken! Red-Eyes Black Dragon of Friendship,2001-10-02,Canonico
2708,61,2,77,The Countdown to Despair,2001-10-09,Canonico
2709,61,2,78,Attack Me! The Fated Last Turn,2001-10-16,Canonico
2710,61,2,79,Ghost Deck vs. Occult Deck,2001-10-23,Canonico
2711,61,2,80,Ninja Master Magnum Enters,2001-10-30,Canonico
2712,61,2,81,Battle Ship Takes Off!,2001-11-06,Canonico
2713,61,2,82,First Duel in the Sky: Yugi vs. Dark Bakura,2001-11-13,Canonico
2714,61,2,83,The Death Calling: Oujia Board,2001-11-20,Canonico
2715,61,2,84,Shatter the Darkness: God's One Blow,2001-11-27,Canonico
2716,61,2,85,Hidden Power: The Mystery of the God Cards,2001-12-04,Canonico
2717,61,2,86,Jonouchi vs. Trap Deck,2001-12-11,Canonico
2718,61,2,87,The Spirit-Inheriting Card: Psycho Shocker Counterattacks!,2001-12-18,Canonico
2719,61,2,88,Summon the Winged Dragon of Ra,2001-12-25,Canonico
2720,61,2,89,Ra's Fury: Stand Up Jonouchi!,2002-01-01,Filler
2721,61,2,90,Mai vs. Marik: A Dark Duel,2002-01-08,Canonico
2722,61,2,91,Rob the God Card,2002-01-15,Canonico
2723,61,2,92,Mystery of the Hieratic Text,2002-01-22,Canonico
2724,61,2,93,Kaiba vs. the 8th Duelist,2002-01-29,Canonico
2725,61,2,94,An Attack That Changes the Future,2002-02-05,Canonico
2726,61,2,95,The Truth of the Ishtar Family Revealed,2002-02-12,Canonico
2727,61,2,96,Darkness vs. Darkness,2002-02-19,Canonico
2728,61,2,97,One Turn Kill,2002-02-26,Canonico
2729,62,2,98,The Unkown Challenger: The Giant Mobile Fortress Surfaces!,2002-03-12,Filler
2730,62,2,99,Deck Master Deep Sea Warrior,2002-03-19,Filler
2731,62,2,100,The Terrifying Regeneration Combo,2002-03-26,Filler
2732,62,2,101,The Rainbow Arch Strikes Back,2002-04-02,Filler
2733,62,2,102,Duel on Ice: Anzu Targeted,2002-04-09,Filler
2734,62,2,103,Shine! Wiseman's Jewel,2002-04-16,Filler
2735,62,2,104,Deck Master Judgeman's Judgement,2002-04-23,Filler
2736,62,2,105,Gamble to Victory,2002-04-30,Filler
2737,62,2,106,A Man's Path of Glory: Honda's Honorable Defeat,2002-05-07,Filler
2738,62,2,107,Saint Jannu's Trinity Attack,2002-05-14,Filler
2739,62,2,108,Kidnapped Mokuba: Kaiba vs. Psycho Shocker,2002-05-21,Filler
2740,62,2,109,Attack from Outer Space: Satellite Cannon,2002-05-28,Filler
2741,62,2,110,The Deepening Mystery: Noa's True Identity,2002-06-04,Filler
2742,62,2,111,Big 5's Counterattack,2002-06-11,Filler
2743,62,2,112,Target: Jonouchi - The Teamwork Play to Victory,2002-06-18,Filler
2744,62,2,113,Defeat It! Five God Dragon,2002-06-25,Filler
2745,62,2,114,Noa vs. Seto: The Duel of Heaven and Earth's Creation,2002-07-02,Filler
2746,62,2,115,The Invincible Deck Master: The Miracle Ark,2002-07-09,Filler
2747,62,2,116,Save Mokuba! The Fate's Seventh Turn,2002-07-16,Filler
2748,62,2,117,Change of Decks: Yugi vs. Noa,2002-07-23,Filler
2749,62,2,118,LP 10000 vs. 100!!,2002-07-30,Filler
2750,62,2,119,Darkness of the Kaiba Family,2002-08-06,Filler
2751,62,2,120,Exodia Necross,2002-08-13,Filler
2752,62,2,121,Escape!!,2002-08-20,Filler
2753,63,2,122,The Place of the Finals: Alcatraz,2002-08-27,Canonico
2754,63,2,123,Battle Royale!,2002-09-03,Canonico
2755,63,2,124,Their Respective Opponents,2002-09-10,Canonico
2756,63,2,125,The Dark Semi-Final Duel: Jonouchi vs. Marik,2002-09-17,Canonico
2757,63,2,126,Poet of Hell: Hellpoemer,2002-09-24,Canonico
2758,63,2,127,The Turning of Tide! Gilford the Lightning,2002-10-01,Canonico
2759,63,2,128,Jonouchi's Death,2002-10-08,Canonico
2760,63,2,129,Sky Coliseum: Yugi vs. Kaiba,2002-10-15,Canonico
2761,63,2,130,The Three God-Summoning Knights,2002-10-22,Canonico
2762,63,2,131,Clash! God vs. God,2002-10-29,Canonico
2763,63,2,132,The Inherited Destined Duel,2002-11-05,Canonico
2764,63,2,133,The Promise to a Friend: Red-Eyes Black Dragon,2002-11-12,Canonico
2765,63,2,134,Destroy the Hatred! Black Paladin,2002-11-19,Canonico
2766,63,2,135,The Mediocre's Road to Flame: Jonouchi vs. Kaiba,2002-11-26,Canonico
2767,63,2,136,Blue-Eyes White Dragon vs. Blue-Eyes White Dragon,2002-12-03,Canonico
2768,63,2,137,The Path to Becoming a True Duelist,2002-12-10,Canonico
2769,63,2,138,Final: Yugi vs. Marik,2002-12-17,Canonico
2770,63,2,139,Devil's Sanctuary Activates!,2002-12-24,Canonico
2771,63,2,140,The Immortal Wall: God Slime,2002-12-31,Canonico
2772,63,2,141,Obelisk's Anger: Soul Energy MAX,2003-01-07,Canonico
2773,63,2,142,Battle City Ends!,2003-01-14,Canonico
2774,63,2,143,The Destruction of Alcatraz,2003-01-21,Canonico
2775,63,2,144,A Sign,2003-01-28,Canonico
2776,64,2,145,The Pulsation of a New Darkness,2003-02-18,Filler
2777,64,2,146,The Seal of Orichalcos,2003-02-25,Filler
2778,64,2,147,Nameless Dragon: Timaeus,2003-03-04,Filler
2779,64,2,148,The Invitation from Pegasus,2003-03-11,Filler
2780,64,2,149,The Nightmare of Toon World,2003-03-18,Filler
2781,64,2,150,Awaken! Critias,2003-03-25,Filler
2782,64,2,151,An Unexpected Enemy,2003-04-01,Filler
2783,64,2,152,Mai Who Fall Into Darkness,2003-04-08,Filler
2784,64,2,153,Revive! The Third Dragon,2003-04-15,Filler
2785,64,2,154,The Miracle of Helmos,2003-04-22,Filler
2786,64,2,155,Target: Nameless Pharaoh,2003-04-29,Filler
2787,64,2,156,Yugi vs. Rafael: The Inpregnable Guardian Deck,2003-05-06,Filler
2788,64,2,157,The Truth of Doma,2003-05-13,Filler
2789,64,2,158,The Darkness Within Yugi: Timaeus Disappears,2003-05-20,Filler
2790,64,2,159,The Taken Soul,2003-05-27,Filler
2791,64,2,160,The Runaway Train Duel,2003-06-03,Filler
2792,64,2,161,Power-Up Deck! Haga & Ryuzaki,2003-06-10,Filler
2793,64,2,162,Timaeus Won't Activate,2003-06-17,Filler
2794,64,2,163,Confrontation! Two Yugis,2003-06-24,Filler
2795,64,2,164,Orichalcos Soldier,2003-07-01,Filler
2796,64,2,165,Valon Moves! The Mysterious Aromor Deck,2003-07-08,Filler
2797,64,2,166,The Revenging Amelda: The Duel in Sky,2003-07-15,Filler
2798,64,2,167,Sky Fortress Ziggurat,2003-07-22,Filler
2799,64,2,168,The Shadow of Dartz Creeps Near,2003-07-29,Filler
2800,64,2,169,Clash! Jonouchi vs. Valon,2003-08-05,Filler
2801,64,2,170,Fullarmor Gravitation,2003-08-12,Filler
2802,64,2,171,Reverberating Soul,2003-08-19,Filler
2803,64,2,172,The End of the Fierce Battle,2003-08-26,Filler
2804,64,2,173,A Bitter Victory,2003-09-02,Filler
2805,64,2,174,The Duel of Destiny! Yugi vs. Rafael,2003-09-09,Filler
2806,64,2,175,Invincible! Guardian Deathscythe,2003-09-16,Filler
2807,64,2,176,Destroy the Darkness of the Heart,2003-09-23,Filler
2808,64,2,177,To the Place of the Final Battle! Dartz vs. Yugi and Kaiba,2003-09-30,Filler
2809,64,2,178,The Tragedy of Atlantis,2003-10-07,Filler
2810,64,2,179,The Captive Mirror Knights,2003-10-14,Filler
2811,64,2,180,The Third Seal of Orichalcos,2003-10-21,Filler
2812,64,2,181,Revive! The Three Legendary Knights,2003-10-28,Filler
2813,64,2,182,Attack Power Infinite: Serpent God Ge,2003-11-04,Filler
2814,64,2,183,Battle of the Gods,2003-11-11,Filler
2815,64,2,184,Walk Into the Light,2003-11-18,Filler
2816,116,2,185,KC Grand Prix Opens,2003-12-24,Filler
2817,116,2,186,The Start of Conspiracy,2003-12-31,Filler
2818,116,2,187,Jonouchi vs. Mask the Rock,2004-01-07,Filler
2819,116,2,188,The Illusionary Ancient Dragon,2004-01-14,Filler
2820,116,2,189,Hot Battle! Rebecca vs. Vivian,2004-01-21,Filler
2821,116,2,190,Jonouchi vs. Sieg: A Beautiful Duel,2004-01-28,Filler
2822,116,2,191,The Goddesses of Monster Extermination,2004-02-04,Filler
2823,116,2,192,Genius Girl vs. Genius Boy,2004-02-11,Filler
2824,116,2,193,Leon in Fairyland,2004-02-18,Filler
2825,116,2,194,Kaiba Intrudes! The Grand Prix Final,2004-02-25,Filler
2826,116,2,195,Walkure vs. Blue-Eyes White Dragon,2004-03-03,Filler
2827,116,2,196,The Final Battle for Duel King: Yugi vs. Leon,2004-03-10,Filler
2828,116,2,197,The Stromberg Gold Castle,2004-03-17,Filler
2829,116,2,198,KC Grand Prix Ends,2004-03-24,Filler
2830,65,2,199,Ultimate Game,2004-03-31,Canonico
2831,65,2,200,The Dark Bakura on the Move,2004-04-07,Canonico
2832,65,2,201,The Door of Memory Opens,2004-04-14,Canonico
2833,65,2,202,Thief King Bakura Enters!,2004-04-21,Filler
2834,65,2,203,Mahado's Decision,2004-04-28,Canonico
2835,65,2,204,Battle to the Death! Mahado vs. Bakura,2004-05-05,Canonico
2836,65,2,205,Blue-Eyes Kisara,2004-05-12,Canonico
2837,65,2,206,The Secret of the Creation of the Millennium Items,2004-05-19,Canonico
2838,65,2,207,Wound Back Time,2004-05-26,Filler
2839,65,2,208,The Pharaoh Is Alive,2004-06-02,Canonico
2840,65,2,209,Village of Dead Spirits,2004-06-09,Canonico
2841,65,2,210,The End of Thief King Bakura,2004-06-16,Canonico
2842,65,2,211,A New Stage,2004-06-23,Canonico
2843,65,2,212,The Dark High Priest,2004-06-30,Canonico
2844,65,2,213,The Countdown of the Evil God Revival,2004-07-07,Canonico
2845,65,2,214,White Dragon,2004-07-14,Canonico
2846,65,2,215,The Great Evil God Zorc Revives,2004-07-21,Canonico
2847,65,2,216,The Legendary Guardian God: Exodia Revives!,2004-07-28,Canonico
2848,65,2,217,Summon! The Three Gods,2004-08-04,Filler
2849,65,2,218,Zorc vs. Blue-Eyes Ultimate Dragon,2004-08-11,Canonico
2850,65,2,219,In the Name of the Pharaoh!,2004-08-18,Canonico
2851,65,2,220,The Final Test,2004-08-25,Canonico
2852,65,2,221,The Destined Last Duel,2004-09-01,Canonico
2853,65,2,222,Defeat the Three Gods,2004-09-08,Canonico
2854,65,2,223,Strong Heart: Tender Heart,2004-09-15,Canonico
2855,65,2,224,The Story That Concludes in Light,2004-09-22,Canonico
2856,66,5,1,Dio the Invader,2012-10-06,Canonico
2857,66,5,2,Kako kara no tegami,2012-10-13,Canonico
2858,66,5,3,Dio to no seishun,2012-10-20,Canonico
2859,66,5,4,Hamon shissô ôbâdoraibu,2012-10-27,Canonico
2860,66,5,5,Ankoku no kishi-tachi,2012-11-03,Canonico
2861,66,5,6,Atashi no yûki,2012-11-10,Canonico
2862,66,5,7,Uketsugu mono,2012-11-17,Canonico
2863,66,5,8,Kessen JoJo & Dio,2012-11-24,Canonico
2864,66,5,9,Saigo no hamon,2012-12-01,Canonico
2865,66,5,10,Nyû Yôku no JoJo,2012-12-08,Canonico
2866,66,5,11,Gêmu no tatsujin,2012-12-15,Canonico
2867,66,5,12,Hashira no otoko,2012-12-22,Canonico
2868,66,5,13,JoJo vs. kyûkyoku seibutsu,2012-12-29,Canonico
2869,66,5,14,Taiko kara kita kyûkyoku senshi,2013-01-05,Canonico
2870,66,5,15,Hîrô no shikaku,2013-01-12,Canonico
2871,66,5,16,Hamon kyôshi Risa Risa,2013-01-19,Canonico
2872,66,5,17,Fukaku wana wo hare!,2013-01-26,Canonico
2873,66,5,18,Shutorohaimu tai no gyakushû,2013-02-02,Canonico
2874,66,5,19,Shi no gake e tsuppashire,2013-02-09,Canonico
2875,66,5,20,Shîzâ kodoku no seishun,2013-02-16,Canonico
2876,66,5,21,Hyaku tai ni no kakehiki,2013-02-23,Canonico
2877,66,5,22,Shin no kakutôsha,2013-03-02,Canonico
2878,66,5,23,Kaze ni kaeru senshi,2013-03-09,Canonico
2879,66,5,24,JoJo wo musubu kizuna,2013-03-16,Canonico
2880,66,5,25,Chô-seibutsu no tanjô!!,2013-03-23,Canonico
2881,66,5,26,Kami to natta otoko,2013-03-30,Canonico
2882,67,5,27,Akuryô ni toritsukareta otoko,2014-04-05,Canonico
2883,67,5,28,Sabaku no wa dare da!?,2014-04-12,Canonico
2884,67,5,29,Dio no jubaku,2014-04-19,Canonico
2885,67,5,30,Tawâ obu Gurê,2014-04-26,Canonico
2886,67,5,31,Shirubâ chariottsu,2014-05-03,Canonico
2887,67,5,32,Dâku burû mûn,2014-05-10,Canonico
2888,67,5,33,Sutorengusu,2014-05-17,Canonico
2889,67,5,34,Debiru,2014-05-24,Canonico
2890,67,5,35,Ierô Tenparansu,2014-05-31,Canonico
2891,67,5,36,Enperâ to Hangudoman sono 1,2014-06-07,Canonico
2892,67,5,37,Enperâ to Hangudoman sono 2,2014-06-14,Canonico
2893,67,5,38,Enpuresu,2014-06-21,Canonico
2894,67,5,39,Howîru obu fôchun,2014-06-28,Canonico
2895,67,5,40,Jasutisu sono 1,2014-07-05,Canonico
2896,67,5,41,Jasutisu sono 2,2014-07-12,Canonico
2897,67,5,42,Rabâzu sono 1,2014-07-19,Canonico
2898,67,5,43,Rabâzu sono 2,2014-07-26,Canonico
2899,67,5,44,San,2014-08-02,Canonico
2900,67,5,45,Desu Sâtîn sono 1,2014-08-09,Canonico
2901,67,5,46,Desu Sâtîn sono 2,2014-08-16,Canonico
2902,67,5,47,Jajjimento sono 1,2014-08-23,Canonico
2903,67,5,48,Jajjimento sono 2,2014-08-30,Canonico
2904,67,5,49,Hai Puriesutesu sono 1,2014-09-06,Canonico
2905,67,5,50,Hai Puriesutesu sono 2,2014-09-13,Canonico
2906,67,5,51,"Iggy the Fool and Geb's N'Doul, Part 1",2014-09-20,Canonico
2907,67,5,52,"Iggy the Fool and Geb's N'Doul, Part 2",2014-09-27,Canonico
2908,67,5,53,Kunumu-shin' no Oingo to 'Toto-shin' no Boingo,2014-10-04,Canonico
2909,67,5,54,Anubisu-shin' Sono 1,2014-10-11,Canonico
2910,67,5,55,Anubisu-shin' Sono 2,2014-10-18,Canonico
2911,67,5,56,Basuteto-joshin' no Maraia Sono 1,2014-10-25,Canonico
2912,67,5,57,"Bastet's Mariah, Part 2",2014-11-01,Canonico
2913,67,5,58,"Set's Alessi, Part 1",2014-11-08,Canonico
2914,67,5,59,"Set's Alessi, Part 2",2014-11-15,Canonico
2915,67,5,60,"D'Arby the Gambler, Part 1",2014-11-22,Canonico
2916,67,5,61,"D'Arby the Gambler, Part 2",2014-11-29,Canonico
2917,67,5,62,"Hol Horse and Boingo, Part 1",2014-12-06,Canonico
2918,67,5,63,"Hol Horse and Boingo, Part 2",2014-12-13,Canonico
2919,67,5,64,"The Guardian of Hell, Pet Shop, Part 1",2014-12-20,Canonico
2920,67,5,65,"The Guardian of Hell, Pet Shop, Part 2",2014-12-27,Canonico
2921,67,5,66,"D'Arby the Player, Part 1",2015-01-03,Canonico
2922,67,5,67,"D'Arby the Player, Part 2",2015-01-10,Canonico
2923,67,5,68,"The Miasma of the Void, Vanilla Ice, Part 1",2015-01-17,Canonico
2924,67,5,69,"The Miasma of the Void, Vanilla Ice, Part 2",2015-01-24,Canonico
2925,67,5,70,"The Miasma of the Void, Vanilla Ice, Part 3",2015-01-31,Canonico
2926,67,5,71,"Dio's World, Part 1",2015-02-07,Canonico
2927,67,5,72,"Dio's World, Part 2",2015-02-14,Canonico
2928,67,5,73,"Dio's World, Part 3",2015-02-21,Canonico
2929,67,5,74,"Long Journey, Farewell My Friends",2015-02-28,Canonico
2930,68,5,75,Jotaro Kujo! Meets Josuke Higashikata,2016-04-02,Canonico
2931,68,5,76,Josuke Higashikata! Meets Angelo,2016-04-09,Canonico
2932,68,5,77,The Nijimura Brothers' Part 1,2016-04-16,Canonico
2933,68,5,78,The Nijimura Brothers' Part 2,2016-04-23,Canonico
2934,68,5,79,The Nijimura Brothers' Part 3,2016-04-30,Canonico
2935,68,5,80,Koichi Hirose (Echoes),2016-05-07,Canonico
2936,68,5,81,Toshikazu Hazamada,2016-05-14,Canonico
2937,68,5,82,"Yukako Yamagishi Falls in Love, Part 1",2016-05-21,Canonico
2938,68,5,83,"Yukako Yamagishi Falls in Love, Part 2",2016-05-28,Canonico
2939,68,5,84,Let's Go Eat Some Italian Food,2016-06-04,Canonico
2940,68,5,85,"Red Hot Chili Pepper, Part 1",2016-06-11,Canonico
2941,68,5,86,"Red Hot Chili Pepper, Part 2",2016-06-18,Canonico
2942,68,5,87,We Picked Up Something Crazy!,2016-06-25,Canonico
2943,68,5,88,"Let's Go to the Manga Artist's House, Part 1",2016-07-02,Canonico
2944,68,5,89,"Let's Go to the Manga Artist's House, Part 2",2016-07-09,Canonico
2945,68,5,90,Let's Go Hunting!,2016-07-16,Canonico
2946,68,5,91,Rohan Kishibe's Adventure,2016-07-23,Canonico
2947,68,5,92,"Shigechi's Harvest, Part 1",2016-07-30,Canonico
2948,68,5,93,"Shigechi's Harvest, Part 2",2016-08-06,Canonico
2949,68,5,94,Yukako Yamagishi Dreams of Cinderella,2016-08-13,Canonico
2950,68,5,95,"Yoshikage Kira Just Wants to Live Quietly, Part 1",2016-08-20,Canonico
2951,68,5,96,"Yoshikage Kira Just Wants to Live Quietly, Part 2",2016-08-27,Canonico
2952,68,5,97,"Sheer Heart Attack, Part 1",2016-09-03,Canonico
2953,68,5,98,"Sheer Heart Attack, Part 2",2016-09-10,Canonico
2954,68,5,99,Atom Heart Father,2016-09-17,Canonico
2955,68,5,100,Janken Boy is Coming!,2016-09-24,Canonico
2956,68,5,101,I am an Alien,2016-10-01,Canonico
2957,68,5,102,"Highway Star, Part 1",2016-10-08,Canonico
2958,68,5,103,"Highway Star, Part 2",2016-10-15,Canonico
2959,68,5,104,The Cat Likes Yoshikage Kira,2016-10-22,Canonico
2960,68,5,105,"July 15th (Thurs), Part 1",2016-10-29,Canonico
2961,68,5,106,"July 15th (Thurs), Part 2",2016-11-05,Canonico
2962,68,5,107,"July 15th (Thurs), Part 3",2016-11-12,Canonico
2963,68,5,108,"July 15th (Thurs), Part 4",2016-11-19,Canonico
2964,68,5,109,"Another One Bites the Dust, Part 1",2016-11-26,Canonico
2965,68,5,110,"Another One Bites the Dust, Part 2",2016-12-03,Canonico
2966,68,5,111,"Crazy Diamond Is Unbreakable, Part 1",2016-12-10,Canonico
2967,68,5,112,"Crazy Diamond Is Unbreakable, Part 2",2016-12-17,Canonico
2968,68,5,113,"Goodbye, Morioh - The Heart of Gold",2016-12-24,Canonico
2969,69,5,114,Gold Experience,2018-10-06,Canonico
2970,69,5,115,Bucciarati Is Coming,2018-10-13,Canonico
2971,69,5,116,Meet the Gangster Behind the Wall,2018-10-20,Canonico
2972,69,5,117,Joining the Gang,2018-10-27,Canonico
2973,69,5,118,Find Polpo's Treasure,2018-11-03,Canonico
2974,69,5,119,Moody Blues' Attack,2018-11-10,Canonico
2975,69,5,120,"Sex Pistols Appears, Part 1",2018-11-17,Canonico
2976,69,5,121,"Sex Pistols Appears, Part 2",2018-11-24,Canonico
2977,69,5,122,The First Orders from the Boss,2018-12-01,Canonico
2978,69,5,123,Hitman Team,2018-12-08,Canonico
2979,69,5,124,Narancia's Aerosmith,2018-12-15,Canonico
2980,69,5,125,The Second Mission From the Boss,2018-12-22,Canonico
2981,69,5,126,Man in the Mirror and Purple Haze,2018-12-29,Canonico
2982,69,5,127,Express Train to Florence,2019-01-05,Canonico
2983,69,5,128,"The Grateful Dead, Part 1",2019-01-12,Canonico
2984,69,5,129,"The Grateful Dead, Part 2",2019-01-19,Canonico
2985,69,5,130,Baby Face,2019-01-26,Canonico
2986,69,5,131,Head to Venice!,2019-02-02,Canonico
2987,69,5,132,White Ice,2019-02-09,Canonico
2988,69,5,133,The Final Mission From The Boss,2019-02-16,Canonico
2989,69,5,134,The Mystery of King Crimson,2019-02-23,Canonico
2990,69,5,135,"The ""G"" in Guts",2019-03-02,Canonico
2991,69,5,136,Clash and Talking Heads,2019-03-09,Canonico
2992,69,5,137,Notorious B.I.G,2019-03-16,Canonico
2993,69,5,138,Spice Girl,2019-03-23,Canonico
2994,69,5,139,A Little Story From The Past ~My Name is Doppio~,2019-03-30,Canonico
2995,69,5,140,King Crimson vs. Metallica,2019-04-06,Canonico
2996,69,5,141,Beneath a Sky on the Verge of Falling,2019-04-13,Canonico
2997,69,5,142,Get to the Roman Colosseum!,2019-04-20,Canonico
2998,69,5,143,"Green Day and Oasis, Part 1",2019-04-27,Canonico
2999,69,5,144,"Green Day and Oasis, Part 2",2019-05-04,Canonico
3000,69,5,145,"Green Day and Oasis, Part 3",2019-05-11,Canonico
3001,69,5,146,His Name is Diavolo,2019-05-18,Canonico
3002,69,5,147,"The Requiem Quietly Plays, Part 1",2019-05-25,Canonico
3003,69,5,148,"The Requiem Quietly Plays, Part 2",2019-06-01,Canonico
3004,69,5,149,Diavolo Surfaces,2019-06-08,Canonico
3005,69,5,150,King of Kings,2019-06-15,Canonico
3006,69,5,151,Gold Experience Requiem,2019-06-22,Canonico
3007,69,5,152,Sleeping Slaves,2019-06-29,Canonico
3008,70,5,153,Stone Ocean,2021-12-01,Canonico
3009,70,5,154,Prisoner FE40536: Jolyne Cujoh,2021-12-08,Canonico
3010,70,5,155,"The Visitor, Part 1",2021-12-15,Canonico
3011,70,5,156,"The Visitor, Part 2",2021-12-22,Canonico
3012,70,5,157,Prisoner of Love,2021-12-29,Canonico
3013,70,5,158,Ermes's Stickers,2022-01-05,Canonico
3014,70,5,159,There's Six of Us!,2022-01-12,Canonico
3015,70,5,160,F.F.,2022-01-19,Canonico
3016,70,5,161,Debt Collector Mary Lynn Manson,2022-01-26,Canonico
3017,70,5,162,"Operation Savage Guardian (Head to the Courtyard!), Part 1",2022-02-02,Canonico
3018,70,5,163,"Operation Savage Guardian (Head to the Courtyard!), Part 2",2022-02-09,Canonico
3019,70,5,164,Torrential Downpour Warning,2022-02-16,Canonico
3020,70,5,165,Smack of Love and Revenge: Part 1,2022-02-23,Canonico
3021,70,5,166,Smack of Love and Revenge: Part 2,2022-03-02,Canonico
3023,70,5,168,The Secret of Guard Westwood,2022-03-16,Canonico
3024,70,5,169,Enter the Drake's Dream,2022-03-23,Canonico
3025,70,5,170,Enter the F.F.,2022-03-30,Canonico
3026,70,5,171,"Birth of the ""Green""",2022-04-06,Canonico
3027,70,5,172,F.F. - The Witness,2022-04-13,Canonico
3028,70,5,173,Awaken,2022-04-20,Canonico
3029,70,5,174,Time for Heaven! New Moon! New Priest!,2022-04-27,Canonico
3030,70,5,175,Lock of the Jail!,2022-05-04,Canonico
3031,70,5,176,Jailbreak...,2022-05-11,Canonico
3032,70,5,177,Bohemian Ecstatic: Part 1,2022-05-18,Canonico
3033,70,5,178,Bohemian Ecstatic: Part 2,2022-05-25,Canonico
3034,70,5,179,Sky Guy,2022-06-01,Canonico
3035,70,5,180,Heaven is at Hand: Three Days Until the New Moon,2022-06-08,Canonico
3036,70,5,181,Netherworld,2022-06-15,Canonico
3037,70,5,182,Heavy Forecast: Part 1,2022-06-22,Canonico
3038,70,5,183,Heavy Forecast: Part 2,2022-06-29,Canonico
3039,70,5,184,Heavy Forecast: Part 3,2022-07-06,Canonico
3040,70,5,185,Gravity of the New Moon,2022-07-13,Canonico
3041,70,5,186,See Moon: Part 1,2022-07-20,Canonico
3042,70,5,187,See Moon: Part 2,2022-07-27,Canonico
3043,70,5,188,Maiden Heaven: Part 1,2022-08-03,Canonico
3044,70,5,189,Maiden Heaven: Part 2,2022-08-10,Canonico
3045,70,5,190,It's a Wonderful World,2022-08-17,Canonico
3046,71,6,1,The Gifted Basketball Player Is Born!?,1993-10-16,Canonico
3047,71,6,2,Hanamichi vs. Rukawa,1993-10-23,Canonico
3048,71,6,3,Gorilla vs. Hanamichi! Big Showdown!!,1993-10-30,Canonico
3049,71,6,4,Basketball Player Hanamichi Joins the Team,1993-11-06,Canonico
3050,71,6,5,A Fruitless Afternoon,1993-11-13,Canonico
3051,71,6,6,Rukawa vs. Akagi: The Real Showdown,1993-11-20,Canonico
3052,71,6,7,Hanamichi Debut! Dunk Explosion,1993-11-27,Canonico
3053,71,6,8,Hanamichi's Crisis! The Judo-man's Trap,1993-12-04,Canonico
3054,71,6,9,I'm Going to Play Basketball,1993-12-11,Canonico
3055,71,6,10,The Commoner's Shoot Is Difficult,1993-12-18,Canonico
3056,71,6,11,Our Love's Special Secret Training,1993-12-25,Canonico
3057,71,6,12,Defeat Ryonan! The Fierce Training the Night Before the Match,1994-01-01,Canonico
3058,71,6,13,Shohoku vs Ryonan. Burning Captain!,1994-01-08,Canonico
3059,71,6,14,Super Basketball Match with Ryonan,1994-01-15,Canonico
3060,71,6,15,Hanamichi Nervously Steps Into the Spotlight,1994-01-22,Canonico
3061,71,6,16,Who Is This Guy? Taoka's Miscalculation,1994-01-29,Canonico
3062,71,6,17,The Rebound King Sakuragi Hanamichi's Distress,1994-02-05,Canonico
3063,71,6,18,Last 2 Minutes! I'll Be the One to Defeat Sendoh,1994-02-12,Canonico
3064,71,6,19,Time's Up! The Decisive Battle with Ryonan,1994-02-19,Canonico
3065,71,6,20,Basketball Shoes,1994-02-26,Canonico
3066,71,6,21,Enormous Trouble Makers! Hanamichi vs Miyagi,1994-03-05,Canonico
3067,71,6,22,History's Biggest Idiot Combination is Born,1994-03-12,Canonico
3068,71,6,23,Shohoku Basketball Club's Last Day,1994-03-19,Canonico
3069,71,6,24,The Battle for Justice! Sakuragi's Goon Squad Joins!,1994-03-26,Canonico
3070,71,6,25,The Man Who Aimed at National Championship,1994-04-02,Canonico
3071,71,6,26,"Mitsui, the Problems of the Past",1994-04-09,Canonico
3072,71,6,27,I Want to Play Basketball!,1994-04-16,Canonico
3073,72,6,28,The Beginning of Interhigh Preliminaries,1994-04-23,Canonico
3074,72,6,29,Hanamichi! Debut at an Official Game,1994-04-30,Canonico
3075,72,6,30,The Introspective Army's Big Counterattack,1994-05-07,Canonico
3076,72,6,31,Formidable Enemy Miuradai's Secret Weapon,1994-06-04,Canonico
3077,72,6,32,Genius Hanamichi! Certain Death Dunk,1994-06-11,Canonico
3078,72,6,33,Walkout King!? Hanamichi Sakuragi,1994-06-18,Canonico
3079,72,6,34,"Gorilla's Secret, Kill with Your Eyes!",1994-06-25,Canonico
3080,72,6,35,Hot Blooded Guys,1994-07-02,Canonico
3081,72,6,36,"A Well Seeded School, Enter Shoyo",1994-07-09,Canonico
3082,72,6,37,Hanamichi: First-time as Starter!,1994-07-16,Canonico
3083,72,6,38,Rukawa's Counterattack!,1994-07-23,Canonico
3084,72,6,39,Lightning Flash Ryota!,1994-07-30,Canonico
3085,72,6,40,Rebound King Hanamichi Sakuragi!,1994-08-06,Canonico
3086,72,6,41,Shoyo's Ace Fujima Enters the Court,1994-08-13,Canonico
3087,72,6,42,Shoyo Ace Fujima's Real Ability,1994-08-20,Canonico
3088,72,6,43,Has Mitsui Reached His Limit!?,1994-08-27,Canonico
3089,72,6,44,Mitsui! Stormy 3 Points,1994-09-03,Canonico
3090,72,6,45,Imminent Walkout!? Hanamichi's Pinch,1994-09-10,Canonico
3091,72,6,46,"Hanamichi, Hot Dunk",1994-09-17,Canonico
3092,72,6,47,Challenge from a Rival,1994-09-24,Canonico
3093,72,6,48,The Guy Who Pledged to Defeat Kainan,1994-10-01,Canonico
3094,72,6,49,"Takezono, Last Fight",1994-10-08,Canonico
3095,72,6,50,Challenge to the King,1994-10-15,Canonico
3096,72,6,51,Outside Calculation!? Hanamichi at His Best!,1994-10-22,Canonico
3097,72,6,52,Secret Weapon Against Sakuragi!,1994-10-29,Canonico
3098,72,6,53,The Gorilla's Injury! Desperate Situation!?,1994-11-05,Canonico
3099,72,6,54,King Kong's Younger Brother,1994-11-12,Canonico
3100,72,6,55,The Guy Who Dominates the Game,1994-11-19,Canonico
3101,72,6,56,"Ace Maki, Full Throttle",1994-11-26,Canonico
3102,72,6,57,"Anzai, Bet on Victory!",1994-12-03,Canonico
3103,72,6,58,Stubborn Guys!,1994-12-10,Canonico
3104,72,6,59,Last 10 Seconds! A Perfect Conclusion,1994-12-17,Canonico
3105,72,6,60,Shohoku on the Edge,1994-12-24,Canonico
3106,72,6,61,Baldy Strikes Back!,1994-12-31,Canonico
3107,72,6,62,Three-Day Super Training,1995-01-07,Canonico
3108,72,6,63,Battle of the Aces! Kainan vs Ryonan,1995-01-14,Canonico
3109,72,6,64,King Kainan Shows its Abilities!,1995-01-21,Canonico
3110,72,6,65,The Strongest Match! Sendoh vs Maki,1995-01-28,Canonico
3111,72,6,66,Sendoh's Bet,1995-02-04,Canonico
3112,72,6,67,The Final Battle! Shohoku vs Ryonan,1995-02-11,Canonico
3113,72,6,68,Savior!? Hanamichi Sakuragi,1995-02-18,Canonico
3114,72,6,69,Gorilla Goes Astray,1995-02-25,Canonico
3115,72,6,70,Gorilla Dunk II,1995-03-04,Canonico
3116,72,6,71,"Gorilla, Shout of Revival!",1995-03-11,Canonico
3117,72,6,72,The Greatest Shame of One's Life,1995-03-18,Canonico
3118,72,6,73,"Rukawa Kaede, Gambling on the 2nd Half",1995-03-25,Canonico
3119,72,6,74,The Most Dangerous Challenger!,1995-04-01,Canonico
3120,72,6,75,Fine Play,1995-04-08,Canonico
3121,72,6,76,The Feeling of Victory,1995-04-15,Canonico
3122,72,6,77,You Guys Are Strong!,1995-04-22,Canonico
3123,72,6,78,Uozumi Jun Revives,1995-04-29,Canonico
3124,72,6,79,Blue Waves - Ryonan Fights Back!,1995-05-06,Canonico
3125,72,6,80,Shohoku's Problems,1995-05-13,Canonico
3126,72,6,81,Sendoh on Fire! Shohoku Loses,1995-05-20,Canonico
3127,72,6,82,Amateur Sakuragi Hanamichi the Man,1995-05-27,Canonico
3128,72,6,83,Vice-Captain Kogure's Determination,1995-06-03,Canonico
3129,72,6,84,Win or Lose,1995-06-10,Canonico
3130,73,6,85,New Challenge: The National Championship!,1995-10-21,Misto
3131,73,6,86,Rukawa's Ambition,1995-10-28,Misto
3132,73,6,87,Japan's Number One High School Player,1995-11-04,Misto
3133,73,6,88,The Basketball Kingdom - America,1995-11-11,Misto
3134,73,6,89,Rukawa Kaede's Spirit,1995-11-18,Misto
3135,73,6,90,Shohoku's Real Ace,1995-11-25,Misto
3136,73,6,91,The Nationals are Dangerous!,1995-12-02,Misto
3137,73,6,92,Guys' Friendship? Sakuragi Gang,1995-12-09,Misto
3138,73,6,93,Going Toward 20000 Shoots,1995-12-16,Misto
3139,73,6,94,Shizuoka's Fierce Fight! Shohoku vs. Jousei,1995-12-23,Misto
3140,73,6,95,Hanamichi's Hottest Day,1995-12-30,Misto
3141,73,6,96,Basketball Shoes Part II,1996-01-06,Misto
3142,73,6,97,"Mixed Feelings, Uozumi Returns",1996-01-13,Misto
3143,73,6,98,Fierce Battle Begins! Shohoku vs. Shoyo/Ryonan,1996-01-20,Misto
3144,73,6,99,"Facing the Strongest Team, Shohoku in Danger!",1996-01-27,Misto
3145,73,6,100,"The Man of Miracles, Hanamichi Sakuragi!",1996-02-03,Misto
3146,73,6,101,The Glorious Slam Dunk!,1996-02-10,Misto
3147,74,6,1,Yomigaere! Eiyû densetsu,1986-10-11,Canonico
3148,74,6,2,Moero! Pegasus Ryuseiken,1986-10-18,Canonico
3149,74,6,3,Cygnus! Hyogen no senshi,1986-10-25,Canonico
3150,74,6,4,Doragon! Muteki no ken to tate,1986-11-01,Canonico
3151,74,6,5,Kiseki no fukkatsu! Yuyo no cosmo,1986-11-08,Canonico
3152,74,6,6,Fenikkusu! Jigoku o mita senshi,1986-11-15,Canonico
3153,74,6,7,Ubawa reta! Kogane seii,1986-11-22,Canonico
3154,74,6,8,Taose! Ankoku Phoenix gundan,1986-11-29,Canonico
3155,74,6,9,Kyoteki! Ankoku shiten oh arawaru,1986-12-06,Canonico
3156,74,6,10,Ayaushi shiryu! Cloth no hakaba,1986-12-13,Canonico
3157,74,6,11,Shito! Kyofu no kokushiken,1986-12-20,Canonico
3158,74,6,12,Tsukame! Yujo no Nebula Chain,1986-12-27,Canonico
3159,74,6,13,Moe agare! Honoo no ichigeki,1987-01-03,Canonico
3160,74,6,14,Yaburetari! Genmaken,1987-01-10,Canonico
3161,74,6,15,Ima akasu! Ikki no nazo,1987-01-17,Canonico
3162,74,6,16,Kyodai! Docrates no moshu,1987-01-24,Canonico
3163,74,6,17,Sukue! Saori no kiki,1987-01-31,Canonico
3164,74,6,18,Oo abare! Karibu no Ghosts Saints,1987-02-07,Canonico
3165,74,6,19,Seika shika! Makaito no kessen,1987-02-14,Canonico
3166,74,6,20,Honki de tatakae! Shaina no gyakushu,1987-02-21,Canonico
3167,74,6,21,Hijo! Aurora no taiketsu,1987-02-28,Canonico
3168,74,6,22,Honoo no fukkatsu! Fujimi no ikki,1987-03-07,Canonico
3169,75,6,23,Silver Saints! Hokori takaki shikaku,1987-03-21,Canonico
3170,75,6,24,Tobe Pegasus! Suisei no yo ni,1987-03-28,Canonico
3171,75,6,25,Tatakae! Atena no moto de,1987-04-04,Canonico
3172,75,6,26,Teki Ka Mikata Ka! Steels Saints,1987-04-11,Canonico
3173,75,6,27,Seiya ga ishi ni! Medusa no tate,1987-04-18,Canonico
3174,75,6,28,Dragon! Sutemi no ichigeki,1987-04-25,Canonico
3175,75,6,29,Yukai! Saori o osou karasu gundan,1987-05-02,Canonico
3176,75,6,30,Moeagare! Ai no Kosumo,1987-05-09,Canonico
3177,75,6,31,Genma! Seishi no deadline,1987-05-16,Canonico
3178,75,6,32,Dai bakuhatsu! Death Queen to,1987-05-23,Canonico
3179,75,6,33,Ryuko Gekitotsu! Hikari naki Dragon no namida,1987-05-30,Canonico
3180,75,6,34,Saraba tomo yo! Yasuraka ni nemure,1987-06-06,Canonico
3181,75,6,35,Kesshiko! Hirake Dragon no me yo,1987-06-13,Canonico
3182,75,6,36,Odoroki! Juni tai ni gold cloth,1987-06-20,Canonico
3183,75,6,37,Kamen ga sakebu! Aika shika?,1987-06-27,Canonico
3184,75,6,38,Geki totsu! Gold saint,1987-07-04,Canonico
3185,75,6,39,Kosoku! Mach o koeru kyoken,1987-07-11,Canonico
3186,75,6,40,Ikuzo! Oretachi no tabidachi,1987-07-18,Filler
3187,75,6,41,Sancturay daikessen! Atena saidai no kiki,1987-07-25,Canonico
3188,75,6,42,Kyukyoku no Cosmo! Seven senses,1987-08-01,Canonico
3189,75,6,43,Big bang! Kingyu kyu no battle,1987-08-08,Canonico
3190,75,6,44,Souji kyu! Hikari to yami no meikyu,1987-08-15,Canonico
3191,75,6,45,Kyofu! Ijigen e no Hyoryu,1987-08-22,Canonico
3192,75,6,46,Hoero! Kobo ittai no Nebula Chain,1987-08-29,Canonico
3193,75,6,47,Saraba Hyoga! Yusha yo nemure,1987-09-05,Canonico
3194,75,6,48,Dragon! Yomigaere shi no kuni kara,1987-09-12,Canonico
3195,75,6,49,Ai! Shunrei no inori,1987-09-19,Canonico
3196,75,6,50,Nobore ryu! Shiryu ikari no Cosmo,1987-09-26,Canonico
3197,75,6,51,Naze da! Kiba o muita ogon no shishi,1987-10-03,Canonico
3198,75,6,52,Ares! dentsetsu no maohken,1987-10-10,Canonico
3199,75,6,53,Otoko da! Cassios ai ni shisu,1987-10-17,Filler
3200,75,6,54,Ikki! Tsubasa o mogareta fushicho,1987-10-24,Canonico
3201,75,6,55,Yujo no kizuna! Atena no sakebi,1987-10-31,Canonico
3202,75,6,56,Shaka! Mottomo kami ni chikai otoko,1987-11-07,Canonico
3203,75,6,57,Mu no kyofu! Me o aketa Shaka,1987-11-14,Canonico
3204,75,6,58,Soretsu! Yujo ni chitta Ikki,1987-11-21,Canonico
3205,75,6,59,Yomigaere hakucho! Iki to shi to ai to,1987-11-28,Canonico
3206,75,6,60,Hyoga fukkatsu! Kono inochi kakete,1987-12-05,Filler
3207,75,6,61,Kofuku ka shi ka! Kono tsubasa aru kagiri,1987-12-12,Canonico
3208,75,6,62,Susume Hyoga! Hokori takaki yusha,1987-12-19,Canonico
3209,75,6,63,Hibike! Sanctuary no Gold Cloth,1987-12-26,Canonico
3210,75,6,64,Shonen yo! Kimi-tachi ni Atena o takusu,1988-01-02,Canonico
3211,75,6,65,Unaru seikan! Shura tai Dragon,1988-01-09,Canonico
3212,75,6,66,Aa Shiryu! Hoshi to natte kiyu,1988-01-16,Canonico
3213,75,6,67,Saraba! Waga shi yo waga tomo yo,1988-01-23,Canonico
3214,75,6,68,Bi no senshi! Aphrodite,1988-01-30,Canonico
3215,75,6,69,Demon rose! Amaki shi no kaori,1988-02-06,Filler
3216,75,6,70,Yasuraka ni! Shun saigo no hohoemi,1988-02-13,Canonico
3217,75,6,71,Kieru Hidokei!Kyoko no shotai,1988-02-20,Canonico
3218,75,6,72,Ike Seiya! Tomo no shi o koete,1988-02-27,Canonico
3219,75,6,73,Tsudoe tomo yo! Atena no moto ni,1988-03-05,Canonico
3220,76,6,74,Kyokuhoku no teki! Densetsu no god warriors,1988-04-23,Filler
3221,76,6,75,Hilda! Akuma ni miirareta megami,1988-04-30,Filler
3222,76,6,76,Kyojin Thor! Zoh no Cosmo,1988-05-07,Filler
3223,76,6,77,Kyosei no namida! Hilda no tame ni shisu,1988-05-14,Filler
3224,76,6,78,Kiba muku! Kita no ohkami Fenrir,1988-05-21,Filler
3225,76,6,79,Aware! No-zan gunroken no sadame,1988-05-28,Filler
3226,76,6,80,Hyogen Ni kiyu! Kanashiki to boe,1988-06-04,Filler
3227,76,6,81,Freya! Ai yueno shito,1988-06-11,Filler
3228,76,6,82,Mae hakucho! Hyochu no shakenetsu jigoku,1988-06-18,Filler
3229,76,6,83,Ayashi no tategoto! Shun o izanau shi no prelude,1988-06-25,Filler
3230,76,6,84,Shi no senkoku! Stringer requiem,1988-07-02,Filler
3231,76,6,85,Kanashimi no yusha! Itetsuita zoh,1988-07-09,Filler
3232,76,6,86,Fushicho! Shinku ni moeru tsubasa,1988-07-16,Filler
3233,76,6,87,Ma no amethyst! Saint no hakaba,1988-07-23,Filler
3234,76,6,88,Honoo no ken! Osorubeki yabô,1988-07-30,Filler
3235,76,6,89,Jaaku no ikenie! Seireitachi no mori,1988-08-06,Filler
3236,76,6,90,Furimuku na Seiya! Shoryu; no Cosmo,1988-08-13,Filler
3237,76,6,91,Moeyo Shun! Kuroi kiba ni kakusatera nazo,1988-08-20,Filler
3238,76,6,92,Uzumake! Shun kyokyoku no nebula storm,1988-08-27,Filler
3239,76,6,93,Bud! Shukumei no futagoboshi,1988-09-03,Filler
3240,76,6,94,Kyodai no kizuna! Syd yo sokoku ni nemure,1988-09-10,Filler
3241,76,6,95,Kedakaki yusha! Yomigaeru densetsu no kishi,1988-09-17,Filler
3242,76,6,96,Ryu tai ryu! Juman bun no ichibyou no shoki,1988-09-24,Filler
3243,76,6,97,Siren! Utsukushiki shi no shirabe,1988-10-01,Filler
3244,76,6,98,Kiseki no shutsugen! Odin robe,1988-10-08,Filler
3245,76,6,99,Atena yo! Kedakaki towa no inori,1988-10-15,Filler
3246,77,6,100,Kaiô Poseidon! Seisen futatabi,1988-11-19,Canonico
3247,77,6,101,Uchikudake Nanatsu no umi no Mammoth Pillar,1988-11-26,Canonico
3248,77,6,102,Shinpi no kagayaki! Kiniro no bronze cloth,1988-12-03,Canonico
3249,77,6,103,Ayaushi Shun! Osorubeki maju no kiba,1988-12-10,Canonico
3250,77,6,104,Maju shisu beshi! Fumetsu no gold chain,1988-12-17,Canonico
3251,77,6,105,Excalibur! Uwan ni yadoru Shura no tamashii,1988-12-24,Canonico
3252,77,6,106,Yume muzan! Saikai wa shi no nioi,1988-12-31,Canonico
3253,77,6,107,Kokoro no karyudo! Lyumnades mujou,1989-01-07,Canonico
3254,77,6,108,Isaac! Kori no kokoro wo motsu otoko,1989-01-14,Canonico
3255,77,6,109,Ganbare Kiki! Kanashiki shitou,1989-01-21,Canonico
3256,77,6,110,Kike! Utsukushiki Athena no utagoe,1989-01-28,Canonico
3257,77,6,111,Tomo yo! Shinu toki wa issho da!,1989-02-04,Canonico
3258,77,6,112,Futatsu no tamashii! KaiÔ Poseidon fukkatsu no nazo,1989-02-11,Canonico
3259,77,6,113,Kaioh Poseidon o ute! Kiniro no yami,1989-02-18,Canonico
3260,77,6,114,Kagayake yûjô no hoshi yo! Eien no shônen densetsu,1989-02-25,Canonico
3261,78,2,1,Asta and Yuno,2017-10-03,Canonico
3262,78,2,2,The Boys' Promise,2017-10-10,Canonico
3263,78,2,3,To the Royal Capital of the Clover Kingdom!,2017-10-17,Canonico
3264,78,2,4,The Magic Knights Entrance Exam,2017-10-24,Canonico
3265,78,2,5,The Path to the Wizard King,2017-10-31,Canonico
3266,78,2,6,The Black Bulls,2017-11-07,Canonico
3267,78,2,7,The Other New Recruit,2017-11-14,Canonico
3268,78,2,8,Go! Go! First Mission,2017-11-21,Canonico
3269,78,2,9,Beast,2017-11-28,Canonico
3270,78,2,10,Those Who Protect,2017-12-05,Canonico
3271,78,2,11,What Happened on a Certain Day in the Castle Town,2017-12-12,Canonico
3272,78,2,12,The Wizard King Saw,2017-12-19,Canonico
3273,78,2,13,"The Wizard King Saw, Continued",2017-12-26,Canonico
3274,78,2,14,Dungeon,2018-01-02,Canonico
3275,78,2,15,The Diamond Mage,2018-01-09,Canonico
3276,78,2,16,Friends,2018-01-16,Canonico
3277,78,2,17,Destroyer,2018-01-23,Canonico
3278,78,2,18,Memories of You,2018-01-30,Canonico
3279,78,2,19,Destruction and Salvation,2018-02-06,Canonico
3280,78,2,20,Assembly at the Royal Capital,2018-02-13,Canonico
3281,78,2,21,Capital Riot,2018-02-20,Canonico
3282,78,2,22,Wild Magic Dance,2018-02-27,Canonico
3283,78,2,23,The Crimson Lion King,2018-03-06,Canonico
3284,78,2,24,Blackout,2018-03-13,Canonico
3285,78,2,25,Adversity,2018-03-20,Canonico
3286,78,2,26,Wounded Beasts,2018-03-27,Canonico
3287,78,2,27,Light,2018-04-03,Canonico
3288,79,2,28,The One I've Set My Heart On,2018-04-17,Canonico
3289,79,2,29,Path,2018-04-24,Canonico
3290,79,2,30,The Mirror Mage,2018-05-01,Canonico
3291,79,2,31,Pursuit Over the Snow,2018-05-08,Canonico
3292,79,2,32,Three-Leaf Sprouts,2018-05-15,Canonico
3293,79,2,33,To Help Somebody Someday,2018-05-22,Canonico
3294,79,2,34,Light Magic vs. Dark Magic,2018-05-29,Canonico
3295,79,2,35,The Light of Judgment,2018-06-05,Canonico
3296,79,2,36,Three Eyes,2018-06-12,Canonico
3297,79,2,37,The One with No Magic,2018-06-19,Canonico
3298,79,2,38,The Magic Knights Captain Conference,2018-06-26,Canonico
3299,79,2,39,Three-Leaf Salute,2018-07-03,Canonico
3300,79,2,40,A Black Beach Story,2018-07-10,Canonico
3301,79,2,41,The Water Girl Grows Up,2018-07-17,Canonico
3302,79,2,42,The Underwater Temple,2018-07-24,Canonico
3303,79,2,43,Temple Battle Royale,2018-07-31,Canonico
3304,79,2,44,The Pointlessly Direct Fireball and the Wild Lightning,2018-08-07,Filler
3305,79,2,45,The Guy Who Doesn't Know When to Quit,2018-08-14,Canonico
3306,79,2,46,Awakening,2018-08-21,Canonico
3307,79,2,47,The Only Weapon,2018-08-28,Canonico
3308,79,2,48,Despair vs. Hope,2018-09-04,Canonico
3309,79,2,49,Beyond Limits,2018-09-11,Canonico
3310,79,2,50,"End of the Battle, End of Despair",2018-09-18,Canonico
3311,79,2,51,Proof of Rightness,2018-09-25,Canonico
3312,79,2,52,Whoever's Strongest Wins,2018-10-02,Canonico
3313,79,2,53,Behind the Mask,2018-10-09,Canonico
3314,79,2,54,Never Again,2018-10-16,Canonico
3315,79,2,55,The Man Named Fanzell,2018-10-23,Canonico
3316,79,2,56,The Man Named Fanzell Continued,2018-10-30,Canonico
3317,79,2,57,Infiltration,2018-11-06,Canonico
3318,79,2,58,Battlefield Decision,2018-11-13,Filler
3319,79,2,59,Flames of Hatred,2018-11-20,Canonico
3320,79,2,60,Defectors' Atonement,2018-11-27,Canonico
3321,79,2,61,The Promised World,2018-12-04,Canonico
3322,79,2,62,Those Who Boost Each Other Up,2018-12-11,Canonico
3323,79,2,63,Not in the Slightest,2018-12-18,Canonico
3324,79,2,64,The Red Thread of Fate,2018-12-25,Canonico
3325,79,2,65,I'm Home,2019-01-01,Canonico
3326,79,2,66,The Eye of the Midnight Sun's Secret,2019-01-08,Canonico
3327,79,2,67,A Fun Festival Double Date,2019-01-15,Canonico
3328,79,2,68,Battle to the Death?! Yami vs. Jack,2019-01-22,Canonico
3329,79,2,69,The Briar Maiden's Melancholy,2019-01-29,Canonico
3330,79,2,70,Two New Stars,2019-02-05,Canonico
3331,79,2,71,"The Uncrowned, Undefeated Lioness",2019-02-12,Canonico
3332,79,2,72,Saint Elmo's Fire,2019-02-19,Canonico
3333,80,2,73,The Royal Knights Selection Test,2019-03-05,Canonico
3334,80,2,74,Flower of Resolution,2019-03-12,Canonico
3335,80,2,75,Fierce Battle,2019-03-19,Canonico
3336,80,2,76,Magic Knight X,2019-03-26,Filler
3337,80,2,77,Bad Blood,2019-04-02,Filler
3338,80,2,78,Peasant Trap,2019-04-09,Canonico
3339,80,2,79,Mister Delinquent vs. Muscle Brains,2019-04-16,Canonico
3340,80,2,80,Special Little Brother vs. Failed Big Brother,2019-04-23,Canonico
3341,80,2,81,The Life of a Certain Man,2019-04-30,Canonico
3342,80,2,82,Petit Clover! The Nightmarish Charmy SP!,2019-05-07,Canonico
3343,80,2,83,Burn It into You,2019-05-14,Canonico
3344,80,2,84,The Victors,2019-05-21,Canonico
3345,80,2,85,Together in the Bath,2019-05-28,Filler
3346,80,2,86,Yami and Vangeance,2019-06-04,Filler
3347,80,2,87,Formation of the Royal Knights,2019-06-11,Canonico
3348,80,2,88,Storming the Eye of the Midnight Sun's Hideout!!!,2019-06-18,Canonico
3349,80,2,89,The Black Bulls' Hideout,2019-06-25,Canonico
3350,80,2,90,Crazy Magic Battle,2019-07-02,Canonico
3351,80,2,91,Mereoleona vs. Raia the Disloyal,2019-07-09,Canonico
3352,80,2,92,The Wizard King vs. the Leader of the Eye of the Midnight Sun,2019-07-16,Canonico
3353,80,2,93,Julius Novachrono,2019-07-23,Canonico
3354,80,2,94,New Future,2019-07-30,Canonico
3355,80,2,95,Reincarnation,2019-08-06,Filler
3356,80,2,96,The Black Bulls Captain vs. the Crimson Wild Rose,2019-08-13,Canonico
3357,80,2,97,Overwhelming Disadvantage,2019-08-20,Canonico
3358,80,2,98,The Sleeping Lion,2019-08-27,Canonico
3359,80,2,99,The Desperate Path Toward Survival,2019-09-03,Canonico
3360,80,2,100,We Won't Lose to You,2019-09-10,Canonico
3361,80,2,101,The Lives of the Village in the Sticks,2019-09-17,Canonico
3362,80,2,102,Two Miracles,2019-09-24,Canonico
3363,80,2,103,Release from Misfortune,2019-10-01,Canonico
3364,80,2,104,Lightning of Rage vs. Friends,2019-10-08,Canonico
3365,80,2,105,"Smiles, Tears",2019-10-15,Canonico
3366,80,2,106,"Path of Revenge, Path of Atonement",2019-10-22,Canonico
3367,80,2,107,The Battle for Clover Castle,2019-10-29,Canonico
3368,80,2,108,Battlefield Dancer,2019-11-05,Canonico
3369,80,2,109,Spatial Mage Brothers,2019-11-12,Canonico
3370,80,2,110,The Raging Bull Joins the Showdown!!,2019-11-19,Canonico
3371,80,2,111,The Eyes in the Mirror,2019-11-26,Canonico
3372,80,2,112,Humans Who Can Be Trusted,2019-12-03,Canonico
3373,80,2,113,Storming the Shadow Palace,2019-12-10,Canonico
3374,80,2,114,The Final Invaders,2019-12-17,Canonico
3375,80,2,115,Mastermind,2019-12-24,Canonico
3376,80,2,116,The Ultimate Natural Enemy,2019-12-31,Canonico
3377,80,2,117,Breaking the Seal,2020-01-07,Canonico
3378,80,2,118,A Reunion Across Time and Space,2020-01-14,Canonico
3379,80,2,119,The Final Attack,2020-01-21,Canonico
3380,80,2,120,Dawn,2020-01-28,Canonico
3381,80,2,121,Three Problems,2020-02-04,Canonico
3382,80,2,122,As Pitch Black as It Gets,2020-02-11,Canonico
3383,80,2,123,Nero Reminiscences... Part One,2020-02-18,Filler
3384,80,2,124,Nero Reminiscences... Part Two,2020-02-25,Canonico
3385,80,2,125,Return,2020-03-03,Canonico
3386,80,2,126,The Blue Rose's Confession,2020-03-10,Canonico
3387,80,2,127,Clues,2020-03-17,Canonico
3388,80,2,128,To the Heart Kingdom!,2020-03-24,Canonico
3389,80,2,129,Devil Megicula,2020-03-31,Canonico
3390,81,2,130,The New Magic Knight Captain Conference,2020-04-14,Misto
3391,81,2,131,A New Resolve,2020-04-21,Misto
3392,81,2,132,The Lion Awakens,2020-04-28,Misto
3393,81,2,133,"The Lion Awakens, Continued",2020-05-05,Misto
3394,81,2,134,Those Who Have Been Gathered,2020-05-12,Misto
3395,81,2,135,"The One Who Has My Heart, My Mind, and Soul",2020-05-19,Misto
3396,81,2,136,A Black Deep-Sea Story,2020-05-26,Misto
3397,81,2,137,"Charmy's Century of Hunger, Gordon's Millennium of Loneliness",2020-06-02,Misto
3398,81,2,138,In Zara's Footsteps,2020-06-09,Misto
3399,81,2,139,A Witch's Homecoming,2020-06-16,Misto
3400,81,2,140,A Favor for Julius,2020-06-23,Misto
3401,81,2,141,The Golden Family,2020-06-30,Misto
3402,81,2,142,Those Who Remain,2020-07-07,Misto
3403,81,2,143,The Tilted Scale,2020-07-14,Misto
3404,81,2,144,Those Who Wish To Destroy Devils,2020-07-21,Misto
3405,81,2,145,Rescue,2020-07-28,Misto
3406,81,2,146,Those Who Worship the Devil,2020-08-04,Misto
3407,81,2,147,Prepared to Die,2020-08-11,Misto
3408,81,2,148,Become the Light That Shines Through the Darkness,2020-08-18,Misto
3409,81,2,149,Two Things We Need to Find,2020-08-25,Misto
3410,81,2,150,The Challenge of the Maidens,2020-09-01,Misto
3411,81,2,151,Clash! The Battle of the Magic Knights Squad Captains,2020-09-08,Misto
3412,81,2,152,To Tomorrow!,2020-09-15,Misto
3413,81,2,153,The Chosen Ones,2020-09-22,Misto
3414,81,2,154,Vice-Captain Langris Vaude,2020-09-29,Misto
3415,81,2,155,The 5 Spirit Guardians,2020-10-06,Misto
3416,81,2,156,Awakening Powers,2020-10-13,Misto
3417,81,2,157,Five-Leaf Clover,2020-10-20,Misto
3418,81,2,158,The Beginning of Hope and Despair,2020-10-27,Misto
3419,81,2,159,Quiet Lakes and Forest Shadows,2020-11-03,Misto
3420,81,2,160,The Messenger from the Spade Kingdom,2020-11-10,Misto
3421,81,2,161,Zenon's Power,2020-11-17,Misto
3422,81,2,162,The Great War Breaks Out,2020-11-24,Misto
3423,81,2,163,Dante vs. the Captain of the Black Bulls,2020-12-01,Misto
3424,81,2,164,Battlefield: Heart Kingdom,2020-12-08,Misto
3425,81,2,165,Water Crusade,2020-12-15,Misto
3426,81,2,166,Captain Yami Sukehiro,2020-12-22,Misto
3427,81,2,167,Black Oath,2020-12-29,Misto
3428,81,2,168,Stirrings of the Strongest,2021-01-05,Misto
3429,81,2,169,The Devil-Binding Ritual,2021-01-12,Misto
3430,81,2,170,The Faraway Future,2021-01-19,Misto
3431,82,5,1,Turning Point,2011-04-06,Canonico
3432,82,5,2,Time Travel Paranoia,2011-04-13,Canonico
3433,82,5,3,Parallel World Paranoia,2011-04-20,Canonico
3434,82,5,4,Interpreter Rendezvous,2011-04-27,Canonico
3435,82,5,5,Starmine Rendezvous,2011-05-04,Canonico
3436,82,5,6,Butterfly Effect's Divergence,2011-05-11,Canonico
3437,82,5,7,Divergence Singularity,2011-05-18,Canonico
3438,82,5,8,Chaos Theory Homeostasis I,2011-05-25,Canonico
3439,82,5,9,Chaos Theory Homeostasis II,2011-06-01,Canonico
3440,82,5,10,Chaos Theory Homeostasis III,2011-06-08,Canonico
3441,82,5,11,Dogma in Event Horizon,2011-06-15,Canonico
3442,82,5,12,Dogma in Ergosphere,2011-06-22,Canonico
3443,83,5,13,Metaphysics Necrosis,2011-06-29,Canonico
3444,83,5,14,Physically Necrosis,2011-07-06,Canonico
3445,83,5,15,Missing Link Necrosis,2011-07-13,Canonico
3446,83,5,16,Sacrificial Necrosis,2011-07-20,Canonico
3447,83,5,17,Made in Complex,2011-07-27,Canonico
3448,83,5,18,Fractal Androgynous,2011-08-03,Canonico
3449,83,5,19,Endless Apoptosis,2011-08-10,Canonico
3450,83,5,20,Finalize Apoptosis,2011-08-17,Canonico
3451,83,5,21,Paradox Meltdown,2011-08-24,Canonico
3452,83,5,22,Being Meltdown,2011-08-31,Canonico
3453,83,5,23,Open the Steins Gate,2011-09-07,Canonico
3454,83,5,24,Achievement Point,2011-09-14,Canonico
3455,84,5,1,The World of Swords,2012-07-08,Canonico
3456,84,5,2,Beater,2012-07-15,Canonico
3457,84,5,3,The Red-Nosed Reindeer,2012-07-22,Canonico
3458,84,5,4,The Black Swordsman,2012-07-29,Canonico
3459,84,5,5,A Crime Within the Walls,2012-08-05,Canonico
3460,84,5,6,Illusionary Avenger,2012-08-12,Canonico
3461,84,5,7,The Warmth of the Heart,2012-08-19,Canonico
3462,84,5,8,Black and White Sword Dance,2012-08-26,Canonico
3463,84,5,9,The Blue-Eyed Demon,2012-09-02,Canonico
3464,84,5,10,Crimson Killing Intent,2012-09-09,Canonico
3465,84,5,11,The Morning Dew Girl,2012-09-16,Canonico
3466,84,5,12,Yui's Heart,2012-09-23,Canonico
3467,84,5,13,The Depths of Hell,2012-09-30,Canonico
3468,84,5,14,The End of the World,2012-10-07,Canonico
3469,85,5,15,Return,2012-10-14,Canonico
3470,85,5,16,The Land of Fairies,2012-10-21,Canonico
3471,85,5,17,The Captive Queen,2012-10-28,Canonico
3472,85,5,18,To the World Tree,2012-11-04,Canonico
3473,85,5,19,The Lugru Corridor,2012-11-11,Canonico
3474,85,5,20,General of the Blazing Flames,2012-11-18,Canonico
3475,85,5,21,The Truth About ALfheim,2012-11-25,Canonico
3476,85,5,22,Grand Quest,2012-12-02,Canonico
3477,85,5,23,Bonds,2012-12-09,Canonico
3478,85,5,24,Gilded Hero,2012-12-16,Canonico
3479,85,5,25,The World Seed,2012-12-23,Canonico
3480,86,5,26,Gun World,2014-07-05,Canonico
3481,86,5,27,Ice Sniper,2014-07-12,Canonico
3482,86,5,28,Memories of Blood,2014-07-19,Canonico
3483,86,5,29,GGO,2014-07-26,Canonico
3484,86,5,30,Gun and Sword,2014-08-02,Canonico
3485,86,5,31,Showdown in the Wilderness,2014-08-09,Canonico
3486,86,5,32,Crimson Memories,2014-08-16,Canonico
3487,86,5,33,Bullet of Bullets,2014-08-23,Canonico
3488,86,5,34,Death Gun,2014-08-30,Canonico
3489,86,5,35,Pursuer of Death,2014-09-06,Canonico
3490,86,5,36,The Meaning of Strength,2014-09-13,Canonico
3491,86,5,37,Bullet of a Phantom,2014-09-20,Canonico
3492,86,5,38,Phantom Bullet,2014-09-27,Canonico
3493,86,5,39,A Small Step,2014-10-04,Canonico
3494,86,5,40,The Queen of the Lake,2014-10-11,Canonico
3495,86,5,41,King of the Giants,2014-10-18,Canonico
3496,86,5,42,Excalibur,2014-10-25,Canonico
3497,86,5,43,The Forest House,2014-11-01,Canonico
3498,86,5,44,Absolute Sword,2014-11-08,Canonico
3499,86,5,45,Sleeping Knights,2014-11-15,Canonico
3500,86,5,46,Swordsman's Memorial,2014-11-22,Canonico
3501,86,5,47,Journey's End,2014-11-29,Canonico
3502,86,5,48,Beginning of a Dream,2014-12-06,Canonico
3503,86,5,49,Mother's Rosario,2014-12-13,Canonico
3504,87,5,50,Underworld,2018-10-07,Canonico
3505,87,5,51,The Demon Tree,2018-10-14,Canonico
3506,87,5,52,The End Mountains,2018-10-21,Canonico
3507,87,5,53,Departure,2018-10-28,Canonico
3508,87,5,54,Ocean Turtle,2018-11-04,Canonico
3509,87,5,55,Project Alicization,2018-11-11,Canonico
3510,87,5,56,Swordcraft Academy,2018-11-18,Canonico
3511,87,5,57,Swordsman's Pride,2018-11-25,Canonico
3512,87,5,58,Nobleman's Responsibilities,2018-12-02,Canonico
3513,87,5,59,Taboo Index,2018-12-09,Canonico
3514,87,5,60,Central Cathedral,2018-12-16,Canonico
3515,87,5,61,The Sage of the Library,2018-12-23,Canonico
3516,87,5,62,Ruler and Mediator,2018-12-30,Canonico
3517,87,5,63,The Crimson Knight,2019-01-06,Canonico
3518,87,5,64,The Relentless Knight,2019-01-13,Canonico
3519,87,5,65,The Osmanthus Knight,2019-01-20,Canonico
3520,87,5,66,Truce,2019-01-27,Canonico
3521,87,5,67,The Legendary Hero,2019-02-03,Canonico
3522,87,5,68,The Seal of the Right Eye,2019-02-10,Canonico
3523,87,5,69,Synthesis,2019-02-17,Canonico
3524,87,5,70,The 32nd Knight,2019-02-24,Canonico
3525,87,5,71,Titan of the Sword,2019-03-03,Canonico
3526,87,5,72,Administrator,2019-03-10,Canonico
3527,87,5,73,My Hero,2019-03-17,Canonico
3528,87,5,74,In the Far North,2019-03-24,Canonico
3529,87,5,75,Raids,2019-03-31,Canonico
3530,87,5,76,The Final Load Test,2019-04-07,Canonico
3531,87,5,77,Dark Territory,2019-04-14,Canonico
3532,87,5,78,The Night Before Battle,2019-04-21,Canonico
3533,87,5,79,Battle of the Knights,2019-04-28,Canonico
3534,87,5,80,Stigma of the Disqualified,2019-05-05,Canonico
3535,87,5,81,Blood & Life,2019-05-12,Canonico
3536,87,5,82,Sword and Fist,2019-05-19,Canonico
3537,87,5,83,"Stacia, Goddess of Creation",2019-05-26,Canonico
3538,87,5,84,Heartless Choice,2019-06-02,Canonico
3539,87,5,85,Ray of Light,2019-06-09,Canonico
3540,87,5,86,The Great War of the Underworld,2019-06-16,Canonico
3541,87,5,87,End to Eternity,2019-06-23,Canonico
3542,87,5,88,Instigation,2019-06-30,Canonico
3543,87,5,89,Code 871,2019-07-07,Canonico
3544,87,5,90,Prince of Hell,2019-07-14,Canonico
3545,87,5,91,Memories,2019-07-21,Canonico
3546,87,5,92,Awakening,2019-07-28,Canonico
3547,87,5,93,The Night-Sky Blade,2019-08-04,Canonico
3548,87,5,94,Beyond Time,2019-08-11,Canonico
3549,87,5,95,Alice,2019-08-18,Canonico
3550,87,5,96,New World,2019-08-25,Canonico
3551,88,1,1,121045,2019-01-11,Canonico
3552,88,1,2,131045,2019-01-18,Canonico
3553,88,1,3,181045,2019-01-25,Canonico
3554,88,1,4,291045,2019-02-01,Canonico
3555,88,1,5,301045,2019-02-08,Canonico
3556,88,1,6,311045,2019-02-15,Canonico
3557,88,1,7,011145,2019-02-22,Canonico
3558,88,1,8,021145,2019-03-01,Canonico
3559,88,1,9,031145,2019-03-08,Canonico
3560,88,1,10,130146,2019-03-15,Canonico
3561,88,1,11,140146,2019-03-22,Canonico
3562,88,1,12,150146,2019-03-29,Canonico
3563,89,1,13,Episode #2.1,2021-01-08,Misto
3564,89,1,14,Episode #2.2,2021-01-15,Misto
3565,89,1,15,Episode #2.3,2021-01-22,Misto
3566,89,1,16,Episode #2.4,2021-01-29,Misto
3567,89,1,17,Episode #2.5,2021-02-05,Misto
3568,89,1,18,Episode #2.6,2021-02-12,Misto
3569,89,1,19,Episode #2.7,2021-02-19,Misto
3570,89,1,20,Episode #2.8,2021-02-26,Misto
3571,89,1,21,Episode #2.9,2021-03-05,Misto
3572,89,1,22,Episode #2.10,2021-03-12,Misto
3573,89,1,23,Episode #2.11,2021-03-19,Misto
\.
INSERT INTO public.episodio (id_episodio, id_arco, id_emissora, numero_geral, titulo_episodio, data_exibicao, tipo_canonico) SELECT id_episodio, id_arco, id_emissora, numero_geral, titulo_episodio, data_exibicao, tipo_canonico FROM carga_episodio ON CONFLICT (id_episodio) DO UPDATE SET id_arco = excluded.id_arco, titulo_episodio = excluded.titulo_episodio, tipo_canonico = excluded.tipo_canonico;
CREATE TEMP TABLE carga_personagem ON COMMIT DROP AS SELECT id_personagem, id_anime, id_episodio_estreia, nome, faccao, id_episodio_apresentacao, id_personagem_original, observacao_estreia, fonte_estreia FROM public.personagem WITH NO DATA;
COPY carga_personagem FROM stdin WITH (FORMAT csv);
1,1,1,Monkey D. Luffy,Chapeus de Palha,,,,https://www.imdb.com/title/tt0947442/
2,1,1,Nami,Chapeus de Palha,,,,https://onepiece.fandom.com/wiki/Nami
3,1,1,Roronoa Zoro,Chapeus de Palha,2,,Breve aparição no fim do primeiro episódio. O 2 traz a apresentação central.,https://onepiece.fandom.com/wiki/Roronoa_Zoro
4,1,8,Usopp,Chapeus de Palha,9,,A estreia ocorre no fim do 8. O episódio 9 desenvolve a história de Usopp.,https://onepiece.fandom.com/wiki/Usopp/History
5,1,20,Sanji,Chapeus de Palha,,,,https://onepiece.fandom.com/wiki/Sanji
6,1,67,Nico Robin,Chapeus de Palha,,,,https://onepiece.fandom.com/wiki/Nico_Robin
7,1,81,Tony Tony Chopper,Chapeus de Palha,,,,https://onepiece.fandom.com/wiki/Tony_Tony_Chopper
8,1,91,Portgas D. Ace,Piratas do Barba Branca,,,,https://onepiece.fandom.com/es/wiki/Portgas_D._Ace
9,1,233,Franky,Chapeus de Palha,,,,https://onepiece.fandom.com/wiki/Franky/History/During_and_After_the_Timeskip
10,1,337,Brook,Chapeus de Palha,,,,https://onepiece.fandom.com/wiki/Brook
11,1,392,Trafalgar Law,Piratas Heart,,,,https://onepiece.fandom.com/wiki/Trafalgar_D._Water_Law
12,1,736,Kaido,Piratas das Feras,739,,Figura sombreada no 736 e apresentação completa no 739. Há representações anteriores ao se falar dos imperadores.,https://onepiece.fandom.com/wiki/Kaidou/History
13,2,1086,Naruto Uzumaki,Konoha,,,,https://naruto.fandom.com/wiki/Naruto_Uzumaki
14,2,1086,Sasuke Uchiha,Konoha,,,,https://naruto.fandom.com/wiki/Infobox%3ASasuke_Uchiha
15,2,1086,Sakura Haruno,Konoha,,,,https://naruto.fandom.com/wiki/Sakura_Haruno
16,2,1088,Kakashi Hatake,Konoha,,,,https://naruto.fandom.com/wiki/Kakashi_Hatake
17,2,1105,Gaara,Vila da Areia,,,,https://naruto.fandom.com/wiki/Gaara
18,2,1106,Rock Lee,Konoha,,,,https://naruto.fandom.com/wiki/Rock_Lee
19,2,1112,Orochimaru,Vila do Som,,,,https://naruto.fandom.com/wiki/Orochimaru
20,2,1137,Jiraiya,Sannin,,,,https://naruto.fandom.com/wiki/Jiraiya
21,2,1165,Itachi Uchiha,Akatsuki,,,,https://naruto.fandom.com/wiki/Itachi_Uchiha
22,2,1168,Tsunade,Sannin,,,,https://naruto.fandom.com/wiki/Tsunade
23,3,1306,Ichigo Kurosaki,Shinigami Substituto,,,,https://bleach.fandom.com/de/wiki/Ichigo_Kurosaki
24,3,1306,Rukia Kuchiki,Gotei 13,,,,https://bleach.fandom.com/wiki/Rukia_Kuchiki/Anime_Continuity
25,3,1312,Uryu Ishida,Quincy,,,,https://bleach.fandom.com/wiki/Ury%C5%AB_Ishida/Anime_Continuity
26,3,1320,Renji Abarai,Gotei 13,,,,https://bleach.fandom.com/wiki/Renji_Abarai
27,3,1320,Byakuya Kuchiki,Gotei 13,,,,https://bleach.fandom.com/wiki/Byakuya_Kuchiki
28,3,1328,Sosuke Aizen,Gotei 13,,,,https://bleachhd.fandom.com/wiki/S%C5%8Dsuke_Aizen
29,3,1325,Kenpachi Zaraki,Gotei 13,,,,https://anibase.net/en/character/ma0kj/Kenpachi-Zaraki
30,3,1418,Ulquiorra Cifer,Espada,,,,https://bleachhd.fandom.com/wiki/Ulquiorra_Cifer
31,3,1421,Grimmjow Jaegerjaquez,Espada,,,,https://bleachhd.fandom.com/wiki/Grimmjow_Jaegerjaquez
32,4,1672,Son Goku,Guerreiros Z,,,,https://www.imdb.com/title/tt0845124/
33,4,1672,Son Gohan,Guerreiros Z,,,,https://www.kanzenshuu.com/wiki/Gohan
34,4,1672,Piccolo,Guerreiros Z,,,,https://www.imdb.com/title/tt0845124/
35,4,1676,Vegeta,Saiyajins,,,,https://www.kanzenshuu.com/wiki/Vegeta
36,4,1715,Freeza,Exercito de Freeza,,,,https://www.kanzenshuu.com/wiki/Freeza
37,4,1790,Trunks do Futuro,Guerreiros Z,,,,https://www.kanzenshuu.com/wiki/Future_Trunks
38,4,1812,Cell,Androides,,,Distinguir vestígios e casca da aparição do personagem em forma imperfeita.,https://www.daizex.com/guides/transformations/cell/
39,4,1903,Majin Boo,Forca Majin,,,,https://www.crunchyroll.com/watch/GMKUXWQ09/buu-is-hatched
40,5,1963,Gon Freecss,Associacao Hunter,,,,https://hunterxhunter.fandom.com/wiki/Gon_Freecss
41,5,1963,Kurapika,Associacao Hunter,,,,https://hunterxhunter.fandom.com/wiki/Kurapika
42,5,1963,Leorio Paradinight,Associacao Hunter,,,,https://hunterxhunter.fandom.com/wiki/Episode_1_%282011%29
43,5,1965,Killua Zoldyck,Familia Zoldyck,,,,https://hunterxhunter.fandom.com/wiki/Killua_Zoldyck?file=HxH2011_EP40_Gon_and_Killua_on_their_way_to_Yorknew.png
44,5,1965,Hisoka Morow,Trupe Fantasma,,,,https://hunterxhunter.fandom.com/wiki/Hisoka_Morow
45,5,2003,Chrollo Lucilfer,Trupe Fantasma,,,,https://hunterxhunter.fandom.com/wiki/Chrollo_Lucilfer?file=HxH2011_EP57_Chrollo_captured_and_Kurapika_stating_his_demands.png
46,5,2040,Neferpitou,Formigas Quimera,2046,,Silhueta anterior ao nascimento. O cadastro usa a aparição efetiva.,https://daddyjim.com/hunter-x-hunter/character/Neferpitou
47,5,2046,Meruem,Formigas Quimera,2053,,Imagem antecipada no 84 e nascimento no 91.,https://hunterxhunter.fandom.com/wiki/Meruem
48,6,2111,Eren Yeager,Tropa de Exploracao,,,,https://attackontitan.fandom.com/wiki/Eren_Jaeger_%28Anime%29
49,6,2111,Mikasa Ackerman,Tropa de Exploracao,,,,https://attackontitan.fandom.com/wiki/Mikasa_Ackermann_%28Anime%29
50,6,2111,Armin Arlert,Tropa de Exploracao,,,,https://attackontitan.fandom.com/wiki/Armin_Arlelt_%28Anime%29
51,6,2112,Reiner Braun,Guerreiros de Marley,,,A segunda parte da Queda de Shiganshina é o episódio 2.,https://attackontitan.fandom.com/wiki/Reiner_Braun_%28Anime%29
52,6,2114,Levi Ackerman,Tropa de Exploracao,2119,,Aparição breve no 4 e apresentação desenvolvida no 9.,https://attackontitan.fandom.com/wiki/Levi_Ackermann_%28Anime%29
53,6,2111,Erwin Smith,Tropa de Exploracao,,,,https://attackontitan.fandom.com/wiki/Erwin_Smith_%28Anime%29
54,6,2136,Zeke Yeager,Guerreiros de Marley,2147,,Forma de Titã no 26 e forma humana no 37.,https://animesweet.com/anime/the-attack-of-the-giants-everything-we-know-about-zeke-from-the-anime/
55,7,2200,Ken Kaneki,Anteiku,,,,https://tokyoghoul.fandom.com/wiki/Episode_1
56,7,2200,Touka Kirishima,Anteiku,,,,https://tokyoghoul.fandom.com/wiki/Episode_1
57,7,2200,Rize Kamishiro,Ghoul Independente,,,,https://thetokyoghoul.fandom.com/wiki/Rize_Kamishiro
58,7,2208,Juzo Suzuya,CCG,,,,https://tokyoghoul.fandom.com/wiki/Juuzou_Suzuya
59,7,2208,Kishou Arima,CCG,,,Aparece em flashback no episódio 9.,https://tokyoghoul.fandom.com/wiki/Episode_9
60,7,2224,Haise Sasaki,Esquadrao Quinx,,55,Haise Sasaki é a identidade adotada por Ken Kaneki. O 25 abre :re e conta a introdução dessa identidade.,https://tokyoghoul.fandom.com/wiki/Ken_Kaneki
61,8,2248,Light Yagami,Kira,,,,https://www.imdb.com/title/tt0885243/
62,8,2248,Ryuk,Shinigami,,,,https://www.imdb.com/title/tt0885243/
63,8,2249,L Lawliet,Forca-Tarefa,,,Primeiro contato por comunicação mediada. Verificar convenção para presença física.,https://www.absoluteanime.com/death_note/l
64,8,2258,Misa Amane,Segundo Kira,,,,https://deathnote.fandom.com/wiki/Misa_Amane
65,8,2273,Near,SPK,2274,,Breve aparição no 26 e apresentação no 27.,https://www.absoluteanime.com/death_note/near
66,8,2273,Mello,Mafia,2274,,Breve aparição no 26 e apresentação no 27.,https://www.absoluteanime.com/death_note/mello
67,9,2285,Edward Elric,Alquimistas Federais,,,,https://www.tvmaze.com/characters/124364/fullmetal-alchemist-brotherhood-edward-elric
68,9,2285,Alphonse Elric,Alquimistas Federais,,,,https://www.tvmaze.com/characters/124363/fullmetal-alchemist-brotherhood-alphonse-elric
69,9,2285,Roy Mustang,Exercito de Amestris,,,,https://www.tvmaze.com/characters/124366/fullmetal-alchemist-brotherhood-roy-mustang
70,9,2286,Winry Rockbell,Resembool,,,,https://fullmetal-alchemist-database.fandom.com/wiki/Winry_Rockbell
71,9,,Scar,Ishvalianos,,,A presença no 4 está documentada. Há incerteza sobre aparições breves anteriores na adaptação de 2009.,https://daddyjim.com/fullmetal-alchemist/character/Scar
72,9,2299,Ling Yao,Xing,,,,https://fullmetal-alchemist-database.fandom.com/wiki/Ling_Yao
73,10,2349,Ippo Makunouchi,Ginasio Kamogawa,,,,https://www.absoluteanime.com/fighting_spirit/ippo
74,10,2349,Mamoru Takamura,Ginasio Kamogawa,,,,https://ippo.fandom.com/wiki/Episode_1_%28Season_1%29
75,10,2350,Genji Kamogawa,Ginasio Kamogawa,,,,https://ippo.fandom.com/wiki/Episode_2_%28Season_1%29
76,10,2350,Ichiro Miyata,Ginasio Kawahara,,,,https://ippo.fandom.com/wiki/Episode_2_%28Season_1%29
77,10,2357,Ryo Mashiba,Ginasio Toho,,,,https://ippo.fandom.com/wiki/Ry%C5%8D_Mashiba
78,10,2376,Takeshi Sendo,Ginasio Naniwa,,,,https://ippo.fandom.com/wiki/Takeshi_Send%C5%8D
79,11,2425,Yusuke Urameshi,Detetives Espirituais,,,,https://yuyuhakusho.fandom.com/wiki/Episode_1
80,11,2425,Kazuma Kuwabara,Detetives Espirituais,,,,https://yuyuhakusho.fandom.com/wiki/Episode_1
81,11,2430,Hiei,Makai,,,,https://daddyjim.com/yu-yu-hakusho/episode/Episode-6
82,11,2430,Kurama,Makai,,,,https://yuyuhakusho.fandom.com/wiki/Episode_6
83,11,2446,Toguro Caçula,Time Toguro,,,"A fonte identifica o irmão mais novo, Toguro caçula. O cadastro traz ‘Caculador’.",https://daddyjim.com/yu-yu-hakusho/character/Younger-Toguro
84,11,2491,Shinobu Sensui,Sete de Sensui,,,,https://yuyuhakusho.fandom.com/wiki/Episode_67
85,12,2537,Yuji Itadori,Escola Jujutsu Tokyo,,,,https://jujutsu-kaisen.fandom.com/wiki/Episode_1
86,12,2537,Megumi Fushiguro,Escola Jujutsu Tokyo,,,,https://jujutsu-kaisen.fandom.com/wiki/Episode_1
87,12,2537,Satoru Gojo,Escola Jujutsu Tokyo,,,,https://jujutsu-kaisen.fandom.com/wiki/Episode_1
88,12,2538,Nobara Kugisaki,Escola Jujutsu Tokyo,,,,https://www.jjk.guide/characters/nobara-kugisaki
89,12,2543,Mahito,Maldicoes,,,,https://www.jjk.guide/characters/mahito
90,12,2561,Suguru Geto,Usuarios de Maldicao,,,"No 5 aparece Kenjaku usando o corpo de Geto. Distinguir identidade e corpo, considerando apenas a série de TV.",https://jujutsu-kaisen.fandom.com/wiki/Kenjaku
91,13,2584,Baki Hanma,Lutadores Subterraneos,,,,https://daddyjim.com/baki/episode/Moving-Towards-Destiny
92,13,2590,Yujiro Hanma,Ogro,,,,https://bakithegrappler.fandom.com/wiki/Yujiro_Hanma
93,13,2585,Kaoru Hanayama,Yakuza,,,,https://baki.fandom.com/wiki/Those_Who_Squirm
94,13,2600,Doppo Orochi,Shinshinkai,,,,https://baki.fandom.com/wiki/The_Gathering
95,13,2608,Jack Hanma,Lutadores Subterraneos,,,"Episódio 1 do Torneio Máximo, equivalente ao episódio geral 25.",https://baki.fandom.com/wiki/Jack_Hanma
96,14,2632,Yugi Muto,Duelistas,,,,https://ftp.yugipedia.com/wiki/Yugi_Muto
97,14,2632,Seto Kaiba,KaibaCorp,,,,https://ftp.yugipedia.com/wiki/Kaiba_Seto
98,14,2632,Joey Wheeler,Duelistas,,,,https://ftp.yugipedia.com/wiki/Joey
99,14,2632,Maximillion Pegasus,Ilusoes Industriais,,,,https://ftp.yugipedia.com/wiki/Maximillion_J._Pegasus
100,14,2681,Marik Ishtar,Rare Hunters,,,,https://ftp.yugipedia.com/wiki/Marik_Ishtar
101,15,2856,Jonathan Joestar,Familia Joestar,,,,https://www.imdb.com/title/tt3277342/
102,15,2856,Dio Brando,Vampiros,,,,https://www.imdb.com/title/tt3277342/
103,15,2865,Joseph Joestar,Familia Joestar,,,,https://jojowiki.com/Joseph_Joestar/Infobox
104,15,2881,Jotaro Kujo,Crusaders,2882,,"Jotaro aparece brevemente ao fim do 26, antes do primeiro episódio de Stardust Crusaders.",https://jojowiki.com/Jotaro_Kujo
105,15,2930,Josuke Higashikata,Morioh,,,,https://www.imdb.com/title/tt5816152/
106,15,2969,Giorno Giovanna,Passione,,,,https://jojowiki.com/GW_Episode_1
107,15,3008,Jolyne Cujoh,Familia Joestar,,,,https://www.imdb.com/title/tt14391188/
108,16,3046,Hanamichi Sakuragi,Shohoku,,,,https://slamdunk.fandom.com/wiki/Hanamichi_Sakuragi
109,16,3046,Kaede Rukawa,Shohoku,,,,https://slamdunk.fandom.com/wiki/Kaede_Rukawa
110,16,3047,Takenori Akagi,Shohoku,,,,https://slamdunk.fandom.com/wiki/Takenori_Akagi
111,16,3065,Ryota Miyagi,Shohoku,,,,https://slamdunk.fandom.com/wiki/Ryota_Miyagi
112,16,3066,Hisashi Mitsui,Shohoku,,,,https://slamdunk.fandom.com/wiki/Hisashi_Mitsui
113,16,3058,Akira Sendoh,Ryonan,,,,https://slamdunk.fandom.com/wiki/Akira_Sendoh
114,17,3147,Seiya de Pegaso,Cavaleiros de Bronze,,,,https://www.cavzodiaco.com.br/animes/saga-do-santuario
115,17,3148,Shiryu de Dragao,Cavaleiros de Bronze,,,,https://www.saintseiyapedia.com/wiki/Shiry%C5%AB
116,17,3149,Hyoga de Cisne,Cavaleiros de Bronze,,,,https://saintseiyapedia.com/wiki/Hyoga
117,17,3148,Shun de Andromeda,Cavaleiros de Bronze,,,,https://saintseiyapedia.com/wiki/Shun
118,17,3151,Ikki de Fenix,Cavaleiros de Bronze,,,,https://www.saintseiyapedia.com/wiki/Ikki_du_Phoenix
119,17,,Saga de Gemeos,Cavaleiros de Ouro,,,A identidade de Saga sob o elmo do Grande Mestre e as diferenças de continuidade exigem definir a cena.,https://www.saintseiyapedia.com/wiki/Les_Popes_dans_l%27anime
120,18,3261,Asta,Touros Negros,,,,https://blackclover.fandom.com/wiki/Episode_1
121,18,3261,Yuno,Alvorecer Dourado,,,,https://blackclover.fandom.com/wiki/Episode_1
122,18,,Yami Sukehiro,Touros Negros,,,A ficha da franquia indica o 4. Há guias que listam participação anterior no anime.,https://blackclover.fandom.com/wiki/Yami_Sukehiro
123,18,3264,Noelle Silva,Touros Negros,,,,https://blackclover.fandom.com/wiki/Noelle_Silva
124,18,,Licht,Olho do Sol da Meia-Noite,,,Patry usa o nome de Licht. Identificar qual indivíduo foi codificado antes de atribuir a estreia.,https://blackclover.fandom.com/wiki/Licht
125,19,3431,Rintaro Okabe,Laboratorio de Gadgets,,,,https://steins-gate.fandom.com/wiki/Rintaro_Okabe
126,19,3431,Kurisu Makise,Laboratorio de Gadgets,,,,https://steins-gate.fandom.com/wiki/Kurisu_Makise
127,19,3431,Mayuri Shiina,Laboratorio de Gadgets,,,,https://steins-gate.fandom.com/wiki/Mayuri_Shiina?page=3
128,19,3431,Itaru Hashida,Laboratorio de Gadgets,,,,https://steins-gate.fandom.com/wiki/Itaru_Hashida
129,20,3455,Kirito,Aincrad,,,,https://swordartonline.fandom.com/wiki/Sword_Art_Online_Episode_01
130,20,3455,Asuna Yuuki,Cavaleiros do Juramento,3456,,Breve aparição no 1 e apresentação no 2.,https://newikis.com/en/Asuna_%28Sword_Art_Online%29
131,20,3480,Sinon,Gun Gale Online,,,T2E1 equivale ao episódio geral 26.,https://dengeki.fandom.com/wiki/Asada_Shino
132,20,3504,Eugeo,Underworld,,,Alicization E1 equivale ao episódio geral 50.,https://swordartonline.fandom.com/wiki/Eugeo
133,21,3551,Emma,Grace Field,,,,https://yakusokunoneverland.fandom.com/wiki/Emma_%28Anime%29
134,21,3551,Norman,Grace Field,,,,https://yakusokunoneverland.fandom.com/wiki/Norman_%28Anime%29
135,21,3551,Ray,Grace Field,,,,https://www.tvmaze.com/characters/900241/the-promised-neverland-ray
136,21,3551,Isabella,Grace Field,,,,https://www.tvmaze.com/characters/900245/the-promised-neverland-isabella
\.
INSERT INTO public.personagem (id_personagem, id_anime, id_episodio_estreia, nome, faccao, id_episodio_apresentacao, id_personagem_original, observacao_estreia, fonte_estreia) SELECT id_personagem, id_anime, id_episodio_estreia, nome, faccao, id_episodio_apresentacao, id_personagem_original, observacao_estreia, fonte_estreia FROM carga_personagem ON CONFLICT (id_personagem) DO UPDATE SET id_anime = excluded.id_anime, id_episodio_estreia = excluded.id_episodio_estreia, nome = excluded.nome, faccao = excluded.faccao, id_episodio_apresentacao = excluded.id_episodio_apresentacao, id_personagem_original = excluded.id_personagem_original, observacao_estreia = excluded.observacao_estreia, fonte_estreia = excluded.fonte_estreia;
CREATE TEMP TABLE carga_avaliacao_publico ON COMMIT DROP AS SELECT id_avaliacao, id_episodio, nota, num_votos, fonte, imdb_id_episodio, data_coleta FROM public.avaliacao_publico WITH NO DATA;
COPY carga_avaliacao_publico FROM stdin WITH (FORMAT csv);
1,1,8.4,43932,IMDb,tt0947442,2026-11-30
3,2,8.4,27103,IMDb,tt0947176,2026-11-30
5,3,8.0,9717,IMDb,tt0947175,2026-11-30
7,4,8.4,8471,IMDb,tt0947174,2026-11-30
9,5,7.5,6232,IMDb,tt0948320,2026-11-30
11,6,7.7,6143,IMDb,tt0949128,2026-11-30
13,7,7.5,5622,IMDb,tt0952145,2026-11-30
15,8,7.7,5367,IMDb,tt0952148,2026-11-30
17,9,7.1,4891,IMDb,tt0952146,2026-11-30
19,10,7.3,4604,IMDb,tt0952147,2026-11-30
21,11,7.2,4442,IMDb,tt0957058,2026-11-30
23,12,7.5,4294,IMDb,tt0957053,2026-11-30
25,13,7.5,4177,IMDb,tt0957059,2026-11-30
27,14,7.5,4095,IMDb,tt0957056,2026-11-30
29,15,7.4,4041,IMDb,tt0957055,2026-11-30
31,16,7.6,4006,IMDb,tt0957057,2026-11-30
33,17,8.1,4309,IMDb,tt0957054,2026-11-30
35,18,6.7,4053,IMDb,tt0960523,2026-11-30
37,19,8.9,6829,IMDb,tt0961581,2026-11-30
39,20,7.6,3913,IMDb,tt0961579,2026-11-30
41,21,7.6,3762,IMDb,tt0961572,2026-11-30
43,22,7.5,3659,IMDb,tt0961580,2026-11-30
45,23,7.8,3869,IMDb,tt0961576,2026-11-30
47,24,9.2,8163,IMDb,tt0961573,2026-11-30
49,25,7.5,3616,IMDb,tt0961578,2026-11-30
51,26,8.8,5422,IMDb,tt0961582,2026-11-30
53,27,7.5,3531,IMDb,tt0961577,2026-11-30
55,28,7.7,3476,IMDb,tt0961574,2026-11-30
57,29,7.9,3679,IMDb,tt0961575,2026-11-30
59,30,8.5,4609,IMDb,tt0963014,2026-11-30
61,31,7.5,3372,IMDb,tt0963015,2026-11-30
63,32,7.6,3313,IMDb,tt0963016,2026-11-30
65,33,7.8,3433,IMDb,tt0963615,2026-11-30
67,34,7.4,3404,IMDb,tt0964362,2026-11-30
69,35,8.2,3890,IMDb,tt0965145,2026-11-30
71,36,9.0,6245,IMDb,tt0965144,2026-11-30
73,37,9.4,8462,IMDb,tt0965142,2026-11-30
75,38,8.2,3904,IMDb,tt0965143,2026-11-30
77,39,8.1,3631,IMDb,tt0967036,2026-11-30
79,40,8.0,3562,IMDb,tt0967038,2026-11-30
81,41,8.1,3503,IMDb,tt0967037,2026-11-30
83,42,8.0,3473,IMDb,tt0967034,2026-11-30
85,43,8.7,4701,IMDb,tt0967040,2026-11-30
87,44,7.9,3514,IMDb,tt0967039,2026-11-30
89,45,7.8,3442,IMDb,tt0967033,2026-11-30
91,46,6.3,3240,IMDb,tt0967035,2026-11-30
93,47,6.1,3208,IMDb,tt0967042,2026-11-30
95,48,7.9,3518,IMDb,tt0967041,2026-11-30
97,49,8.1,3784,IMDb,tt0968127,2026-11-30
99,50,7.4,3279,IMDb,tt0968128,2026-11-30
101,51,6.9,2846,IMDb,tt0968125,2026-11-30
103,52,8.3,3390,IMDb,tt0968126,2026-11-30
105,53,8.5,3912,IMDb,tt0969499,2026-11-30
107,54,7.0,2315,IMDb,tt0970336,2026-11-30
109,55,6.7,2277,IMDb,tt0971061,2026-11-30
111,56,6.6,2213,IMDb,tt0971059,2026-11-30
113,57,6.5,2190,IMDb,tt0971060,2026-11-30
115,58,6.6,2159,IMDb,tt0971909,2026-11-30
117,59,6.8,2159,IMDb,tt0971910,2026-11-30
119,60,7.0,2159,IMDb,tt0971911,2026-11-30
121,61,7.5,2444,IMDb,tt0973526,2026-11-30
123,62,7.5,2593,IMDb,tt0975812,2026-11-30
125,63,7.5,2579,IMDb,tt0976906,2026-11-30
127,64,7.6,2492,IMDb,tt0976907,2026-11-30
129,65,8.2,2745,IMDb,tt0976911,2026-11-30
131,66,8.0,2650,IMDb,tt0976915,2026-11-30
133,67,7.9,2646,IMDb,tt0976910,2026-11-30
135,68,6.6,2428,IMDb,tt0976917,2026-11-30
137,69,6.8,2425,IMDb,tt0976909,2026-11-30
139,70,7.1,2404,IMDb,tt0976914,2026-11-30
141,71,7.3,2421,IMDb,tt0976912,2026-11-30
143,72,7.2,2365,IMDb,tt0976913,2026-11-30
145,73,7.4,2354,IMDb,tt0976908,2026-11-30
147,74,7.6,2390,IMDb,tt0976916,2026-11-30
149,75,7.5,2345,IMDb,tt0979320,2026-11-30
151,76,7.6,2329,IMDb,tt0980659,2026-11-30
153,77,7.5,2351,IMDb,tt0980660,2026-11-30
155,78,7.2,2327,IMDb,tt0980661,2026-11-30
157,79,7.5,2290,IMDb,tt0980658,2026-11-30
159,80,7.5,2299,IMDb,tt0980657,2026-11-30
161,81,7.4,2268,IMDb,tt0980662,2026-11-30
163,82,7.5,2273,IMDb,tt0982392,2026-11-30
165,83,8.1,2885,IMDb,tt0982399,2026-11-30
167,84,7.9,2461,IMDb,tt0982402,2026-11-30
169,85,8.6,3356,IMDb,tt0982394,2026-11-30
171,86,9.4,6416,IMDb,tt0982397,2026-11-30
173,87,8.1,2755,IMDb,tt0982405,2026-11-30
175,88,7.7,2316,IMDb,tt0982393,2026-11-30
177,89,7.8,2290,IMDb,tt0982406,2026-11-30
179,90,8.9,4386,IMDb,tt0982398,2026-11-30
181,91,7.8,2351,IMDb,tt0982395,2026-11-30
183,92,7.6,2250,IMDb,tt0982404,2026-11-30
185,93,7.2,2230,IMDb,tt0982391,2026-11-30
187,94,8.9,4721,IMDb,tt0982400,2026-11-30
189,95,8.2,2543,IMDb,tt0982389,2026-11-30
191,96,7.3,2227,IMDb,tt0982403,2026-11-30
193,97,7.2,2161,IMDb,tt0982390,2026-11-30
195,98,6.8,1989,IMDb,tt0982396,2026-11-30
197,99,6.8,1953,IMDb,tt0982401,2026-11-30
199,100,7.4,2203,IMDb,tt0983631,2026-11-30
201,101,6.7,1971,IMDb,tt0984619,2026-11-30
203,102,7.0,1860,IMDb,tt1015305,2026-11-30
205,103,7.2,2006,IMDb,tt0987431,2026-11-30
207,104,7.8,2186,IMDb,tt0987433,2026-11-30
209,105,7.7,1988,IMDb,tt0987440,2026-11-30
211,106,8.1,2092,IMDb,tt0987447,2026-11-30
213,107,8.1,2083,IMDb,tt0987436,2026-11-30
215,108,8.2,2111,IMDb,tt0987442,2026-11-30
217,109,8.4,2648,IMDb,tt0987443,2026-11-30
219,110,9.2,4909,IMDb,tt0987434,2026-11-30
221,111,7.8,2024,IMDb,tt0987444,2026-11-30
223,112,8.1,2104,IMDb,tt0987437,2026-11-30
225,113,7.6,1976,IMDb,tt0987430,2026-11-30
227,114,7.7,2066,IMDb,tt0987439,2026-11-30
229,115,8.0,2156,IMDb,tt0987445,2026-11-30
231,116,7.9,2061,IMDb,tt0987446,2026-11-30
233,117,7.8,2072,IMDb,tt0987435,2026-11-30
235,118,7.7,1966,IMDb,tt0987438,2026-11-30
237,119,9.2,5121,IMDb,tt0987432,2026-11-30
239,120,7.9,2049,IMDb,tt0987441,2026-11-30
241,121,8.4,2545,IMDb,tt0989332,2026-11-30
243,122,8.8,3427,IMDb,tt0990866,2026-11-30
245,123,8.2,2137,IMDb,tt0990867,2026-11-30
247,124,8.1,2065,IMDb,tt0992438,2026-11-30
249,125,9.0,4184,IMDb,tt0992435,2026-11-30
251,126,9.5,7612,IMDb,tt0992430,2026-11-30
253,127,8.2,2091,IMDb,tt0992426,2026-11-30
255,128,8.0,2087,IMDb,tt0992439,2026-11-30
257,129,9.2,4952,IMDb,tt0992428,2026-11-30
259,130,8.6,3045,IMDb,tt0992427,2026-11-30
261,131,7.1,1621,IMDb,tt0992436,2026-11-30
263,132,6.5,1585,IMDb,tt0992437,2026-11-30
265,133,6.7,1546,IMDb,tt0992433,2026-11-30
267,134,6.7,1540,IMDb,tt0992431,2026-11-30
269,135,6.8,1499,IMDb,tt0992432,2026-11-30
271,136,6.4,1513,IMDb,tt0992441,2026-11-30
273,137,6.5,1499,IMDb,tt0992429,2026-11-30
275,138,6.5,1498,IMDb,tt0992440,2026-11-30
277,139,6.6,1482,IMDb,tt0992434,2026-11-30
279,140,6.6,1467,IMDb,tt0993407,2026-11-30
281,141,6.5,1455,IMDb,tt0993404,2026-11-30
283,142,6.6,1448,IMDb,tt0993406,2026-11-30
285,143,7.3,1472,IMDb,tt0993405,2026-11-30
287,144,7.2,1805,IMDb,tt0995514,2026-11-30
289,145,7.5,1878,IMDb,tt0995512,2026-11-30
291,146,8.1,2110,IMDb,tt0995513,2026-11-30
293,147,7.7,1943,IMDb,tt0998824,2026-11-30
295,148,7.5,1798,IMDb,tt0998829,2026-11-30
297,149,7.3,1757,IMDb,tt0998826,2026-11-30
299,150,8.1,1927,IMDb,tt0998825,2026-11-30
301,151,9.4,5750,IMDb,tt0998828,2026-11-30
303,152,8.3,2009,IMDb,tt0998827,2026-11-30
305,153,7.7,1750,IMDb,tt0998830,2026-11-30
307,154,7.4,1729,IMDb,tt1005569,2026-11-30
309,155,7.4,1705,IMDb,tt1005566,2026-11-30
311,156,7.4,1690,IMDb,tt1005562,2026-11-30
313,157,7.3,1672,IMDb,tt1005560,2026-11-30
315,158,7.6,1704,IMDb,tt1005575,2026-11-30
317,159,7.5,1669,IMDb,tt1005567,2026-11-30
319,160,7.5,1663,IMDb,tt1005572,2026-11-30
321,161,7.3,1672,IMDb,tt1005571,2026-11-30
323,162,7.7,1659,IMDb,tt1005561,2026-11-30
325,163,7.6,1644,IMDb,tt1005564,2026-11-30
327,164,7.8,1694,IMDb,tt1005570,2026-11-30
329,165,7.5,1622,IMDb,tt1005565,2026-11-30
331,166,7.3,1654,IMDb,tt1005563,2026-11-30
333,167,7.4,1616,IMDb,tt1005568,2026-11-30
335,168,7.3,1648,IMDb,tt1005574,2026-11-30
337,169,7.7,1704,IMDb,tt1005573,2026-11-30
339,170,7.9,1749,IMDb,tt1008756,2026-11-30
341,171,7.6,1654,IMDb,tt1008761,2026-11-30
343,172,7.7,1661,IMDb,tt1008767,2026-11-30
345,173,7.8,1696,IMDb,tt1008769,2026-11-30
347,174,7.9,1748,IMDb,tt1008772,2026-11-30
349,175,7.6,1652,IMDb,tt1008753,2026-11-30
351,176,7.9,1732,IMDb,tt1008754,2026-11-30
353,177,7.8,1697,IMDb,tt1008774,2026-11-30
355,178,8.3,2186,IMDb,tt1008760,2026-11-30
357,179,8.1,1809,IMDb,tt1008771,2026-11-30
359,180,8.9,3566,IMDb,tt1008751,2026-11-30
361,181,8.2,1797,IMDb,tt1008445,2026-11-30
363,182,9.0,3742,IMDb,tt1008757,2026-11-30
365,183,9.0,3683,IMDb,tt1008765,2026-11-30
367,184,8.0,1756,IMDb,tt1008764,2026-11-30
369,185,8.7,3143,IMDb,tt1008773,2026-11-30
371,186,7.8,1652,IMDb,tt1008752,2026-11-30
373,187,7.7,1734,IMDb,tt1008759,2026-11-30
375,188,7.8,1760,IMDb,tt1008758,2026-11-30
377,189,9.1,3924,IMDb,tt1008755,2026-11-30
379,190,8.0,1738,IMDb,tt1008750,2026-11-30
381,191,8.2,1737,IMDb,tt1008763,2026-11-30
383,192,9.3,4395,IMDb,tt1008770,2026-11-30
385,193,8.0,1811,IMDb,tt1008768,2026-11-30
387,194,8.0,1722,IMDb,tt1008762,2026-11-30
389,195,7.7,1622,IMDb,tt1008766,2026-11-30
391,196,7.2,1386,IMDb,tt1010187,2026-11-30
393,197,7.3,1378,IMDb,tt1010190,2026-11-30
395,198,7.1,1363,IMDb,tt1010196,2026-11-30
397,199,7.4,1406,IMDb,tt1010192,2026-11-30
399,200,7.5,1389,IMDb,tt1010188,2026-11-30
401,201,7.3,1301,IMDb,tt1010195,2026-11-30
403,202,7.3,1308,IMDb,tt1010186,2026-11-30
405,203,7.0,1314,IMDb,tt1010194,2026-11-30
407,204,7.2,1293,IMDb,tt1010189,2026-11-30
409,205,7.2,1296,IMDb,tt1010193,2026-11-30
411,206,7.6,1345,IMDb,tt1010191,2026-11-30
413,207,7.2,1528,IMDb,tt1011804,2026-11-30
415,208,6.9,1519,IMDb,tt1011809,2026-11-30
417,209,7.0,1494,IMDb,tt1011807,2026-11-30
419,210,7.0,1491,IMDb,tt1011805,2026-11-30
421,211,7.1,1511,IMDb,tt1011808,2026-11-30
423,212,7.5,1501,IMDb,tt1011806,2026-11-30
425,213,6.9,1404,IMDb,tt1015304,2026-11-30
427,214,7.2,1386,IMDb,tt1015830,2026-11-30
429,215,6.6,1443,IMDb,tt1015837,2026-11-30
431,216,6.5,1431,IMDb,tt1015832,2026-11-30
433,217,6.8,1518,IMDb,tt1015831,2026-11-30
435,218,6.9,1514,IMDb,tt1015833,2026-11-30
437,219,7.2,1442,IMDb,tt1015835,2026-11-30
439,220,7.0,1313,IMDb,tt1015838,2026-11-30
441,221,6.8,1304,IMDb,tt1015836,2026-11-30
443,222,6.6,1208,IMDb,tt1015834,2026-11-30
445,223,6.9,1201,IMDb,tt1017187,2026-11-30
447,224,6.7,1193,IMDb,tt1017185,2026-11-30
449,225,6.3,1249,IMDb,tt1017183,2026-11-30
451,226,6.4,1298,IMDb,tt1017186,2026-11-30
453,227,8.9,3797,IMDb,tt1017178,2026-11-30
455,228,8.3,2023,IMDb,tt1017179,2026-11-30
457,229,7.6,1656,IMDb,tt1017180,2026-11-30
459,230,7.6,1589,IMDb,tt1017181,2026-11-30
461,231,7.6,1577,IMDb,tt1017182,2026-11-30
463,232,7.7,1571,IMDb,tt1017177,2026-11-30
465,233,8.0,1643,IMDb,tt1017184,2026-11-30
467,234,9.1,4050,IMDb,tt1021874,2026-11-30
469,235,9.5,5738,IMDb,tt1021873,2026-11-30
471,236,9.7,12314,IMDb,tt1023407,2026-11-30
473,237,7.7,1567,IMDb,tt1023409,2026-11-30
475,238,8.0,1625,IMDb,tt1023408,2026-11-30
477,239,7.8,1541,IMDb,tt1023410,2026-11-30
479,240,8.1,1683,IMDb,tt1026049,2026-11-30
481,241,7.7,1533,IMDb,tt1026051,2026-11-30
483,242,8.1,1648,IMDb,tt1026054,2026-11-30
485,243,9.1,3917,IMDb,tt1026050,2026-11-30
487,244,9.0,3528,IMDb,tt1026053,2026-11-30
489,245,8.6,2264,IMDb,tt1026052,2026-11-30
491,246,8.0,1638,IMDb,tt1030259,2026-11-30
493,247,8.2,1687,IMDb,tt1030265,2026-11-30
495,248,8.2,1670,IMDb,tt1030260,2026-11-30
497,249,8.2,1677,IMDb,tt1030263,2026-11-30
499,250,9.0,3623,IMDb,tt1030264,2026-11-30
501,251,8.9,3079,IMDb,tt1030268,2026-11-30
503,252,8.0,1629,IMDb,tt1030267,2026-11-30
505,253,7.8,1566,IMDb,tt1030262,2026-11-30
507,254,8.1,1660,IMDb,tt1030266,2026-11-30
509,255,7.9,1577,IMDb,tt1030258,2026-11-30
511,256,7.8,1515,IMDb,tt1030261,2026-11-30
513,257,8.0,1599,IMDb,tt1034343,2026-11-30
515,258,8.0,1629,IMDb,tt1036268,2026-11-30
517,259,7.3,1501,IMDb,tt1036269,2026-11-30
519,260,7.7,1526,IMDb,tt1036271,2026-11-30
521,261,7.9,1565,IMDb,tt1036270,2026-11-30
523,262,8.3,1914,IMDb,tt1037203,2026-11-30
525,263,8.0,1568,IMDb,tt1038853,2026-11-30
527,264,8.1,1611,IMDb,tt1038852,2026-11-30
529,265,7.8,1534,IMDb,tt1043240,2026-11-30
531,266,7.7,1504,IMDb,tt1043239,2026-11-30
533,267,7.9,1550,IMDb,tt1043241,2026-11-30
535,268,7.9,1556,IMDb,tt1043764,2026-11-30
537,269,8.0,1585,IMDb,tt1043779,2026-11-30
539,270,8.6,2684,IMDb,tt1043766,2026-11-30
541,271,8.1,1697,IMDb,tt1043765,2026-11-30
543,272,8.5,2270,IMDb,tt1043767,2026-11-30
545,273,9.3,4642,IMDb,tt1044628,2026-11-30
547,274,9.5,6551,IMDb,tt1044629,2026-11-30
549,275,9.0,3964,IMDb,tt1044631,2026-11-30
551,276,9.1,3970,IMDb,tt1044633,2026-11-30
553,277,9.5,5347,IMDb,tt1044634,2026-11-30
555,278,9.7,23201,IMDb,tt1044632,2026-11-30
557,279,6.2,1254,IMDb,tt1044630,2026-11-30
559,280,5.8,1264,IMDb,tt1046715,2026-11-30
561,281,6.0,1241,IMDb,tt1046718,2026-11-30
563,282,5.8,1231,IMDb,tt1046717,2026-11-30
565,283,5.8,1223,IMDb,tt1046716,2026-11-30
567,284,8.1,1664,IMDb,tt1046719,2026-11-30
569,285,7.8,1499,IMDb,tt1047276,2026-11-30
571,286,7.8,1510,IMDb,tt1047275,2026-11-30
573,287,7.8,1492,IMDb,tt1047273,2026-11-30
575,288,8.1,1539,IMDb,tt1047274,2026-11-30
577,289,8.0,1565,IMDb,tt1047279,2026-11-30
579,290,8.6,2495,IMDb,tt1047278,2026-11-30
581,291,5.8,1270,IMDb,tt1047272,2026-11-30
583,292,5.6,1333,IMDb,tt1047277,2026-11-30
585,293,7.9,1578,IMDb,tt1050069,2026-11-30
587,294,8.1,1610,IMDb,tt1051038,2026-11-30
589,295,7.7,1470,IMDb,tt1051034,2026-11-30
591,296,8.1,1602,IMDb,tt1051037,2026-11-30
593,297,8.2,1598,IMDb,tt1051036,2026-11-30
595,298,8.6,2383,IMDb,tt1051039,2026-11-30
597,299,8.3,1814,IMDb,tt1051035,2026-11-30
599,300,9.2,4178,IMDb,tt1051040,2026-11-30
601,301,9.2,3983,IMDb,tt1054350,2026-11-30
603,302,8.2,1682,IMDb,tt1054349,2026-11-30
605,303,5.8,1266,IMDb,tt1054351,2026-11-30
607,304,9.0,3779,IMDb,tt1054348,2026-11-30
609,305,8.9,3496,IMDb,tt1054353,2026-11-30
611,306,8.1,1577,IMDb,tt1054347,2026-11-30
613,307,8.3,1881,IMDb,tt1054354,2026-11-30
615,308,9.0,3709,IMDb,tt1054355,2026-11-30
617,309,9.7,24153,IMDb,tt1054352,2026-11-30
619,310,9.2,4038,IMDb,tt1054346,2026-11-30
621,311,9.0,3696,IMDb,tt1055052,2026-11-30
623,312,9.7,23742,IMDb,tt1055053,2026-11-30
625,313,8.7,2641,IMDb,tt1055051,2026-11-30
627,314,9.2,4052,IMDb,tt1055054,2026-11-30
629,315,8.4,1895,IMDb,tt1059029,2026-11-30
631,316,9.2,4171,IMDb,tt1065032,2026-11-30
633,317,6.3,1163,IMDb,tt1067877,2026-11-30
635,318,6.2,1222,IMDb,tt1067878,2026-11-30
637,319,6.7,1145,IMDb,tt1074020,2026-11-30
639,320,8.1,1594,IMDb,tt1099589,2026-11-30
641,321,7.9,1495,IMDb,tt1099590,2026-11-30
643,322,8.0,1517,IMDb,tt1099591,2026-11-30
645,323,8.5,1768,IMDb,tt1101407,2026-11-30
647,324,8.2,1655,IMDb,tt1101406,2026-11-30
649,325,9.3,4247,IMDb,tt1101408,2026-11-30
651,326,6.7,1058,IMDb,tt1120515,2026-11-30
653,327,6.3,1068,IMDb,tt1130438,2026-11-30
655,328,6.4,1058,IMDb,tt1130440,2026-11-30
657,329,6.5,1042,IMDb,tt1130439,2026-11-30
659,330,6.3,1024,IMDb,tt1141348,2026-11-30
661,331,6.4,1024,IMDb,tt1141346,2026-11-30
663,332,6.5,1019,IMDb,tt1141347,2026-11-30
665,333,6.3,1019,IMDb,tt1141349,2026-11-30
667,334,6.6,1008,IMDb,tt1141350,2026-11-30
669,335,6.6,1015,IMDb,tt1156416,2026-11-30
671,336,5.2,1352,IMDb,tt1156414,2026-11-30
673,337,8.2,1674,IMDb,tt1156415,2026-11-30
675,338,8.1,1525,IMDb,tt1171909,2026-11-30
677,339,7.5,1380,IMDb,tt1171047,2026-11-30
679,340,7.4,1362,IMDb,tt1171046,2026-11-30
681,341,7.6,1380,IMDb,tt1171045,2026-11-30
683,342,7.5,1378,IMDb,tt1184226,2026-11-30
685,343,7.6,1329,IMDb,tt1185554,2026-11-30
687,344,7.5,1364,IMDb,tt1185552,2026-11-30
689,345,6.9,1325,IMDb,tt1185553,2026-11-30
691,346,7.4,1304,IMDb,tt1185551,2026-11-30
693,347,7.3,1306,IMDb,tt1202683,2026-11-30
695,348,7.7,1329,IMDb,tt1205041,2026-11-30
697,349,7.8,1335,IMDb,tt1205042,2026-11-30
699,350,7.7,1315,IMDb,tt1204610,2026-11-30
701,351,7.5,1304,IMDb,tt1217503,2026-11-30
703,352,7.6,1309,IMDb,tt1217504,2026-11-30
705,353,8.3,1510,IMDb,tt1230398,2026-11-30
707,354,7.2,1317,IMDb,tt1230399,2026-11-30
709,355,7.6,1308,IMDb,tt1237221,2026-11-30
711,356,7.6,1307,IMDb,tt1239122,2026-11-30
713,357,7.8,1347,IMDb,tt1239123,2026-11-30
715,358,7.5,1302,IMDb,tt1245592,2026-11-30
717,359,7.5,1352,IMDb,tt1245590,2026-11-30
719,360,7.7,1329,IMDb,tt1245593,2026-11-30
721,361,7.8,1357,IMDb,tt1245591,2026-11-30
723,362,8.2,1535,IMDb,tt1262778,2026-11-30
725,363,7.6,1305,IMDb,tt1262776,2026-11-30
727,364,7.2,1300,IMDb,tt1262777,2026-11-30
729,365,7.5,1292,IMDb,tt1278287,2026-11-30
731,366,7.4,1292,IMDb,tt1278286,2026-11-30
733,367,8.0,1377,IMDb,tt1284570,2026-11-30
735,368,7.9,1388,IMDb,tt1284569,2026-11-30
737,369,8.1,1394,IMDb,tt1289319,2026-11-30
739,370,7.9,1375,IMDb,tt1292005,2026-11-30
741,371,8.0,1389,IMDb,tt1294961,2026-11-30
743,372,8.9,3337,IMDb,tt1294963,2026-11-30
745,373,8.9,3009,IMDb,tt1294962,2026-11-30
747,374,8.5,1937,IMDb,tt1303605,2026-11-30
749,375,8.2,1624,IMDb,tt1307845,2026-11-30
751,376,9.1,3703,IMDb,tt1311620,2026-11-30
753,377,9.7,68955,IMDb,tt1322867,2026-11-30
755,378,8.3,1754,IMDb,tt1326708,2026-11-30
757,379,8.2,1575,IMDb,tt1326707,2026-11-30
759,380,9.4,4532,IMDb,tt1334504,2026-11-30
761,381,8.3,1549,IMDb,tt1336960,2026-11-30
763,382,6.3,1039,IMDb,tt1336961,2026-11-30
765,383,6.3,1031,IMDb,tt1336962,2026-11-30
767,384,7.3,1145,IMDb,tt1346941,2026-11-30
769,385,7.5,1357,IMDb,tt1356387,2026-11-30
771,386,7.4,1327,IMDb,tt1361271,2026-11-30
773,387,7.3,1311,IMDb,tt1365416,2026-11-30
775,388,7.6,1331,IMDb,tt1365417,2026-11-30
777,389,7.7,1349,IMDb,tt1379629,2026-11-30
779,390,7.6,1440,IMDb,tt1384341,2026-11-30
781,391,7.9,1665,IMDb,tt1385405,2026-11-30
783,392,8.4,1910,IMDb,tt1392081,2026-11-30
785,393,8.2,1844,IMDb,tt1397486,2026-11-30
787,394,8.1,1710,IMDb,tt1397485,2026-11-30
789,395,8.3,1865,IMDb,tt1397487,2026-11-30
791,396,9.7,17966,IMDb,tt1411541,2026-11-30
793,397,9.3,4821,IMDb,tt1418092,2026-11-30
795,398,9.1,3659,IMDb,tt1418090,2026-11-30
797,399,9.1,3643,IMDb,tt1418091,2026-11-30
799,400,9.5,5142,IMDb,tt1418352,2026-11-30
801,401,9.1,3617,IMDb,tt1438166,2026-11-30
803,402,9.1,3694,IMDb,tt1438167,2026-11-30
805,403,9.2,3787,IMDb,tt1438165,2026-11-30
807,404,9.6,7830,IMDb,tt1438164,2026-11-30
809,405,9.8,59143,IMDb,tt1453919,2026-11-30
811,406,5.6,1190,IMDb,tt1453921,2026-11-30
813,407,5.5,1169,IMDb,tt1453922,2026-11-30
815,408,7.5,1469,IMDb,tt1453920,2026-11-30
817,409,7.6,1524,IMDb,tt1469232,2026-11-30
819,410,7.7,1524,IMDb,tt1472974,2026-11-30
821,411,7.8,1652,IMDb,tt1480284,2026-11-30
823,412,8.3,2110,IMDb,tt1486158,2026-11-30
825,413,8.9,3262,IMDb,tt1490497,2026-11-30
827,414,8.6,2287,IMDb,tt1501000,2026-11-30
829,415,8.9,3029,IMDb,tt1501285,2026-11-30
831,416,8.6,2208,IMDb,tt1505324,2026-11-30
833,417,8.5,2219,IMDb,tt1510258,2026-11-30
835,418,7.4,1303,IMDb,tt1510261,2026-11-30
837,419,6.9,1321,IMDb,tt1510260,2026-11-30
839,420,7.4,1283,IMDb,tt1510259,2026-11-30
841,421,7.5,1289,IMDb,tt1526575,2026-11-30
843,422,7.9,1359,IMDb,tt1526568,2026-11-30
845,423,7.9,1391,IMDb,tt1526570,2026-11-30
847,424,7.8,1320,IMDb,tt1526569,2026-11-30
849,425,7.7,1308,IMDb,tt1526576,2026-11-30
851,426,6.4,985,IMDb,tt1526574,2026-11-30
853,427,6.1,977,IMDb,tt1526573,2026-11-30
855,428,6.2,974,IMDb,tt1526572,2026-11-30
857,429,6.2,968,IMDb,tt1526571,2026-11-30
859,430,7.8,1316,IMDb,tt1567592,2026-11-30
861,431,7.6,1279,IMDb,tt1571558,2026-11-30
863,432,7.9,1394,IMDb,tt1571559,2026-11-30
865,433,8.0,1490,IMDb,tt1581261,2026-11-30
867,434,7.6,1334,IMDb,tt1585965,2026-11-30
869,435,8.1,1624,IMDb,tt1585968,2026-11-30
871,436,8.4,1772,IMDb,tt1585967,2026-11-30
873,437,8.1,1818,IMDb,tt1585966,2026-11-30
875,438,7.5,1332,IMDb,tt1603776,2026-11-30
877,439,7.2,1376,IMDb,tt1605591,2026-11-30
879,440,7.8,1434,IMDb,tt1610269,2026-11-30
881,441,7.9,1391,IMDb,tt1610270,2026-11-30
883,442,8.2,1453,IMDb,tt1618354,2026-11-30
885,443,8.2,1432,IMDb,tt1622958,2026-11-30
887,444,8.2,1500,IMDb,tt1622957,2026-11-30
889,445,7.7,1332,IMDb,tt1622956,2026-11-30
891,446,8.4,1729,IMDb,tt1634782,2026-11-30
893,447,9.0,3693,IMDb,tt1641378,2026-11-30
895,448,7.9,1559,IMDb,tt1641379,2026-11-30
897,449,8.2,1603,IMDb,tt1641781,2026-11-30
899,450,8.9,3026,IMDb,tt1656590,2026-11-30
901,451,9.4,4589,IMDb,tt1656588,2026-11-30
903,452,7.9,1477,IMDb,tt1656589,2026-11-30
905,453,7.0,1258,IMDb,tt1663968,2026-11-30
907,454,6.2,1339,IMDb,tt1667997,2026-11-30
909,455,7.0,1239,IMDb,tt1673345,2026-11-30
911,456,7.0,1254,IMDb,tt1673346,2026-11-30
913,457,6.7,1197,IMDb,tt1680665,2026-11-30
915,458,6.7,1305,IMDb,tt1688394,2026-11-30
917,459,9.3,4534,IMDb,tt1688397,2026-11-30
919,460,9.3,4423,IMDb,tt1688395,2026-11-30
921,461,9.4,4827,IMDb,tt1690915,2026-11-30
923,462,9.2,4186,IMDb,tt1712156,2026-11-30
925,463,9.3,4369,IMDb,tt1712154,2026-11-30
927,464,9.2,4137,IMDb,tt1712155,2026-11-30
929,465,9.4,4603,IMDb,tt1712157,2026-11-30
931,466,9.5,5695,IMDb,tt1726840,2026-11-30
933,467,9.4,4698,IMDb,tt1730291,2026-11-30
935,468,9.3,4214,IMDb,tt1738338,2026-11-30
937,469,9.1,4213,IMDb,tt1738339,2026-11-30
939,470,9.2,4168,IMDb,tt1753074,2026-11-30
941,471,9.2,3982,IMDb,tt1753073,2026-11-30
943,472,9.4,4403,IMDb,tt1789622,2026-11-30
945,473,9.2,4064,IMDb,tt1791426,2026-11-30
947,474,9.7,8434,IMDb,tt1799490,2026-11-30
949,475,9.3,4440,IMDb,tt1799492,2026-11-30
951,476,9.3,4182,IMDb,tt1799491,2026-11-30
953,477,9.2,3990,IMDb,tt1799493,2026-11-30
955,478,9.5,5057,IMDb,tt1799495,2026-11-30
957,479,9.3,4166,IMDb,tt1799494,2026-11-30
959,480,9.7,8525,IMDb,tt1799489,2026-11-30
961,481,9.7,9992,IMDb,tt1805117,2026-11-30
963,482,9.7,53480,IMDb,tt1806725,2026-11-30
965,483,9.7,62066,IMDb,tt1821284,2026-11-30
967,484,9.8,55205,IMDb,tt1824873,2026-11-30
969,485,9.8,63084,IMDb,tt1830404,2026-11-30
971,486,9.5,6405,IMDb,tt1842257,2026-11-30
973,487,9.3,4699,IMDb,tt1841452,2026-11-30
975,488,9.6,8608,IMDb,tt1848733,2026-11-30
977,489,9.6,8664,IMDb,tt1858363,2026-11-30
979,490,8.6,2755,IMDb,tt1869198,2026-11-30
981,491,8.7,2925,IMDb,tt1874353,2026-11-30
983,492,5.2,1330,IMDb,tt1926942,2026-11-30
985,493,8.2,2292,IMDb,tt1926941,2026-11-30
987,494,8.1,1985,IMDb,tt1934945,2026-11-30
989,495,7.8,1817,IMDb,tt1934946,2026-11-30
991,496,8.2,2027,IMDb,tt1934947,2026-11-30
993,497,7.9,1774,IMDb,tt1941349,2026-11-30
995,498,7.4,1555,IMDb,tt1941350,2026-11-30
997,499,7.4,1528,IMDb,tt1954051,2026-11-30
999,500,7.8,1648,IMDb,tt1961116,2026-11-30
1001,501,7.9,1666,IMDb,tt1961117,2026-11-30
1003,502,7.9,1693,IMDb,tt1964330,2026-11-30
1005,503,9.0,3297,IMDb,tt1971298,2026-11-30
1007,504,8.4,1973,IMDb,tt1977645,2026-11-30
1009,505,9.3,3780,IMDb,tt1984977,2026-11-30
1011,506,8.0,1672,IMDb,tt1988500,2026-11-30
1013,507,7.9,1621,IMDb,tt1995218,2026-11-30
1015,508,7.3,1350,IMDb,tt2011835,2026-11-30
1017,509,7.6,1349,IMDb,tt2022280,2026-11-30
1019,510,7.5,1336,IMDb,tt2022279,2026-11-30
1021,511,8.3,1624,IMDb,tt2042402,2026-11-30
1023,512,7.9,1509,IMDb,tt2042403,2026-11-30
1025,513,7.4,1320,IMDb,tt2048663,2026-11-30
1027,514,7.2,1291,IMDb,tt2055540,2026-11-30
1029,515,7.8,1355,IMDb,tt2063546,2026-11-30
1031,516,9.2,3671,IMDb,tt2081067,2026-11-30
1033,517,9.2,3868,IMDb,tt2081068,2026-11-30
1035,518,8.2,1799,IMDb,tt2081066,2026-11-30
1037,519,7.9,1603,IMDb,tt2093030,2026-11-30
1039,520,7.8,1482,IMDb,tt2093029,2026-11-30
1041,521,9.2,3770,IMDb,tt2175465,2026-11-30
1043,522,8.6,2195,IMDb,tt2192933,2026-11-30
1045,523,7.9,1677,IMDb,tt2235381,2026-11-30
1047,524,7.5,1214,IMDb,tt2240741,2026-11-30
1049,525,7.5,1185,IMDb,tt2240743,2026-11-30
1051,526,7.5,1167,IMDb,tt2246485,2026-11-30
1053,527,7.6,1186,IMDb,tt2261087,2026-11-30
1055,528,7.3,1194,IMDb,tt2261085,2026-11-30
1057,529,7.3,1365,IMDb,tt2264771,2026-11-30
1059,530,7.3,1170,IMDb,tt2202482,2026-11-30
1061,531,7.1,1164,IMDb,tt2293140,2026-11-30
1063,532,7.2,1173,IMDb,tt2293144,2026-11-30
1065,533,7.3,1148,IMDb,tt2293142,2026-11-30
1067,534,7.5,1136,IMDb,tt2223925,2026-11-30
1069,535,7.2,1138,IMDb,tt2293146,2026-11-30
1071,536,7.7,1171,IMDb,tt2293150,2026-11-30
1073,537,7.7,1159,IMDb,tt2293152,2026-11-30
1075,538,7.6,1136,IMDb,tt2293156,2026-11-30
1077,539,7.5,1151,IMDb,tt2293158,2026-11-30
1079,540,7.7,1172,IMDb,tt2325411,2026-11-30
1081,541,8.3,1606,IMDb,tt2293162,2026-11-30
1083,542,5.3,1003,IMDb,tt2293164,2026-11-30
1085,543,8.4,1713,IMDb,tt2293168,2026-11-30
1087,544,7.6,1172,IMDb,tt2293170,2026-11-30
1089,545,7.3,1188,IMDb,tt2293172,2026-11-30
1091,546,8.0,1277,IMDb,tt2293176,2026-11-30
1093,547,7.7,1146,IMDb,tt2293178,2026-11-30
1095,548,7.5,1130,IMDb,tt2293180,2026-11-30
1097,549,7.5,1130,IMDb,tt2293182,2026-11-30
1099,550,6.9,1169,IMDb,tt2293184,2026-11-30
1101,551,7.0,1130,IMDb,tt2293190,2026-11-30
1103,552,7.2,1130,IMDb,tt2293192,2026-11-30
1105,553,8.3,1529,IMDb,tt2293194,2026-11-30
1107,554,9.0,3208,IMDb,tt2293196,2026-11-30
1109,555,7.9,1251,IMDb,tt2293198,2026-11-30
1111,556,7.6,1138,IMDb,tt2293204,2026-11-30
1113,557,7.6,1118,IMDb,tt2307172,2026-11-30
1115,558,7.3,1117,IMDb,tt2307260,2026-11-30
1117,559,7.1,1113,IMDb,tt2320246,2026-11-30
1119,560,7.3,1126,IMDb,tt2320252,2026-11-30
1121,561,7.3,1113,IMDb,tt2320254,2026-11-30
1123,562,7.1,1118,IMDb,tt2407320,2026-11-30
1125,563,6.9,1160,IMDb,tt2407332,2026-11-30
1127,564,7.2,1128,IMDb,tt2407334,2026-11-30
1129,565,7.7,1315,IMDb,tt2407328,2026-11-30
1131,566,7.7,1256,IMDb,tt2517694,2026-11-30
1133,567,7.7,1273,IMDb,tt2517698,2026-11-30
1135,568,8.0,1490,IMDb,tt2517700,2026-11-30
1137,569,7.5,1234,IMDb,tt2517704,2026-11-30
1139,570,8.0,1341,IMDb,tt2517706,2026-11-30
1141,571,8.1,1311,IMDb,tt2517714,2026-11-30
1143,572,7.6,1125,IMDb,tt2517716,2026-11-30
1145,573,7.5,1130,IMDb,tt2517718,2026-11-30
1147,574,7.5,1123,IMDb,tt2517724,2026-11-30
1149,575,6.8,916,IMDb,tt2517726,2026-11-30
1151,576,6.8,892,IMDb,tt2517730,2026-11-30
1153,577,6.6,886,IMDb,tt2488760,2026-11-30
1155,578,6.6,915,IMDb,tt2519316,2026-11-30
1157,579,7.6,1184,IMDb,tt3164816,2026-11-30
1159,580,7.5,1139,IMDb,tt3164832,2026-11-30
1161,581,7.2,1119,IMDb,tt3164822,2026-11-30
1163,582,7.3,1122,IMDb,tt3164828,2026-11-30
1165,583,7.3,1105,IMDb,tt3183550,2026-11-30
1167,584,7.5,1095,IMDb,tt3183560,2026-11-30
1169,585,7.9,1185,IMDb,tt3183562,2026-11-30
1171,586,7.9,1183,IMDb,tt3183566,2026-11-30
1173,587,8.4,1389,IMDb,tt3183568,2026-11-30
1175,588,7.9,1148,IMDb,tt3183572,2026-11-30
1177,589,7.4,1077,IMDb,tt3183574,2026-11-30
1179,590,5.9,1753,IMDb,tt2893336,2026-11-30
1181,591,7.4,1088,IMDb,tt3183578,2026-11-30
1183,592,7.2,1075,IMDb,tt3183582,2026-11-30
1185,593,7.7,1076,IMDb,tt3183586,2026-11-30
1187,594,7.9,1153,IMDb,tt3183588,2026-11-30
1189,595,7.5,1072,IMDb,tt3183590,2026-11-30
1191,596,7.4,1061,IMDb,tt3183594,2026-11-30
1193,597,8.0,1123,IMDb,tt3183598,2026-11-30
1195,598,7.6,1062,IMDb,tt3183610,2026-11-30
1197,599,7.7,1079,IMDb,tt3183612,2026-11-30
1199,600,7.2,1078,IMDb,tt3183618,2026-11-30
1201,601,7.2,1059,IMDb,tt3207476,2026-11-30
1203,602,7.3,1063,IMDb,tt3207478,2026-11-30
1205,603,7.9,1097,IMDb,tt3207482,2026-11-30
1207,604,7.6,1057,IMDb,tt3207484,2026-11-30
1209,605,7.4,1083,IMDb,tt3207486,2026-11-30
1211,606,7.5,1060,IMDb,tt3207490,2026-11-30
1213,607,8.1,1166,IMDb,tt3207492,2026-11-30
1215,608,7.7,1086,IMDb,tt3207494,2026-11-30
1217,609,7.7,1078,IMDb,tt3207496,2026-11-30
1219,610,7.4,1076,IMDb,tt3207500,2026-11-30
1221,611,7.4,1064,IMDb,tt3207504,2026-11-30
1223,612,7.6,1181,IMDb,tt3207506,2026-11-30
1225,613,8.9,2907,IMDb,tt3207508,2026-11-30
1227,614,8.1,1341,IMDb,tt3207510,2026-11-30
1229,615,7.9,1273,IMDb,tt3207512,2026-11-30
1231,616,9.2,3316,IMDb,tt3232148,2026-11-30
1233,617,8.3,1333,IMDb,tt3239934,2026-11-30
1235,618,7.6,1077,IMDb,tt3256530,2026-11-30
1237,619,7.9,1115,IMDb,tt3256532,2026-11-30
1239,620,8.0,1188,IMDb,tt3256536,2026-11-30
1241,621,7.9,1144,IMDb,tt3320786,2026-11-30
1243,622,7.8,1107,IMDb,tt3328046,2026-11-30
1245,623,7.7,1092,IMDb,tt3328148,2026-11-30
1247,624,8.4,1725,IMDb,tt3328150,2026-11-30
1249,625,8.1,1463,IMDb,tt3386340,2026-11-30
1251,626,6.7,888,IMDb,tt3395452,2026-11-30
1253,627,6.6,928,IMDb,tt3395454,2026-11-30
1255,628,6.6,934,IMDb,tt3424902,2026-11-30
1257,629,8.2,1559,IMDb,tt3424904,2026-11-30
1259,630,7.8,1349,IMDb,tt3461094,2026-11-30
1261,631,8.0,1416,IMDb,tt3461096,2026-11-30
1263,632,7.7,1316,IMDb,tt3461104,2026-11-30
1265,633,7.7,1290,IMDb,tt3522668,2026-11-30
1267,634,7.9,1341,IMDb,tt3526596,2026-11-30
1269,635,7.8,1334,IMDb,tt3526598,2026-11-30
1271,636,7.8,1345,IMDb,tt3571486,2026-11-30
1273,637,7.8,1292,IMDb,tt3586910,2026-11-30
1275,638,8.0,1366,IMDb,tt3586916,2026-11-30
1277,639,7.7,1276,IMDb,tt3586924,2026-11-30
1279,640,7.4,1136,IMDb,tt3647742,2026-11-30
1281,641,7.5,1187,IMDb,tt3660966,2026-11-30
1283,642,8.4,1847,IMDb,tt3660976,2026-11-30
1285,643,8.4,1862,IMDb,tt3660982,2026-11-30
1287,644,7.9,1357,IMDb,tt3710728,2026-11-30
1289,645,7.6,1148,IMDb,tt3710730,2026-11-30
1291,646,9.0,3098,IMDb,tt3732112,2026-11-30
1293,647,7.7,1160,IMDb,tt3732114,2026-11-30
1295,648,7.6,1135,IMDb,tt3732116,2026-11-30
1297,649,8.4,1820,IMDb,tt3784574,2026-11-30
1299,650,8.0,1371,IMDb,tt3793750,2026-11-30
1301,651,8.2,1411,IMDb,tt3793752,2026-11-30
1303,652,7.6,1129,IMDb,tt3793760,2026-11-30
1305,653,7.4,1116,IMDb,tt3851126,2026-11-30
1307,654,7.9,1305,IMDb,tt3860858,2026-11-30
1309,655,8.5,1900,IMDb,tt3860860,2026-11-30
1311,656,7.7,1253,IMDb,tt3860862,2026-11-30
1313,657,7.6,1114,IMDb,tt3923032,2026-11-30
1315,658,7.9,1312,IMDb,tt3945260,2026-11-30
1317,659,8.3,1575,IMDb,tt3945264,2026-11-30
1319,660,8.4,1601,IMDb,tt3945262,2026-11-30
1321,661,9.2,3143,IMDb,tt4022280,2026-11-30
1323,662,9.2,3094,IMDb,tt4027082,2026-11-30
1325,663,9.5,5251,IMDb,tt4027084,2026-11-30
1327,664,7.6,1148,IMDb,tt4027088,2026-11-30
1329,665,7.5,1110,IMDb,tt4087918,2026-11-30
1331,666,7.7,1246,IMDb,tt4111088,2026-11-30
1333,667,7.9,1335,IMDb,tt4111090,2026-11-30
1335,668,7.8,1247,IMDb,tt4111094,2026-11-30
1337,669,7.6,1226,IMDb,tt4111096,2026-11-30
1339,670,7.9,1358,IMDb,tt4185176,2026-11-30
1341,671,7.6,1225,IMDb,tt4190760,2026-11-30
1343,672,7.9,1280,IMDb,tt4190762,2026-11-30
1345,673,7.7,1208,IMDb,tt4190764,2026-11-30
1347,674,8.0,1471,IMDb,tt4265648,2026-11-30
1349,675,8.4,1822,IMDb,tt4277068,2026-11-30
1351,676,8.7,2039,IMDb,tt4277070,2026-11-30
1353,677,9.3,3848,IMDb,tt4317148,2026-11-30
1355,678,9.4,3991,IMDb,tt4359248,2026-11-30
1357,679,8.6,1964,IMDb,tt4359252,2026-11-30
1359,680,8.7,1966,IMDb,tt4359254,2026-11-30
1361,681,8.2,1485,IMDb,tt4416190,2026-11-30
1363,682,7.7,1172,IMDb,tt4429484,2026-11-30
1365,683,8.0,1393,IMDb,tt4453514,2026-11-30
1367,684,7.8,1285,IMDb,tt4539342,2026-11-30
1369,685,8.0,1385,IMDb,tt4539346,2026-11-30
1371,686,7.9,1359,IMDb,tt4559752,2026-11-30
1373,687,8.6,1965,IMDb,tt4559754,2026-11-30
1375,688,7.7,1275,IMDb,tt4581698,2026-11-30
1377,689,7.9,1321,IMDb,tt4625638,2026-11-30
1379,690,7.5,1123,IMDb,tt4625640,2026-11-30
1381,691,7.5,1124,IMDb,tt4673882,2026-11-30
1383,692,8.1,1645,IMDb,tt4673888,2026-11-30
1385,693,7.3,1141,IMDb,tt4673900,2026-11-30
1387,694,7.2,1127,IMDb,tt4692308,2026-11-30
1389,695,8.1,1375,IMDb,tt4692312,2026-11-30
1391,696,8.5,1925,IMDb,tt4692314,2026-11-30
1393,697,9.1,3245,IMDb,tt4768016,2026-11-30
1395,698,9.3,4026,IMDb,tt4768018,2026-11-30
1397,699,9.2,3231,IMDb,tt4768024,2026-11-30
1399,700,8.9,2994,IMDb,tt4768038,2026-11-30
1401,701,9.3,3493,IMDb,tt4845782,2026-11-30
1403,702,9.3,3422,IMDb,tt4845784,2026-11-30
1405,703,9.4,3972,IMDb,tt4845792,2026-11-30
1407,704,9.3,3442,IMDb,tt4845794,2026-11-30
1409,705,9.4,4045,IMDb,tt4927308,2026-11-30
1411,706,9.7,15057,IMDb,tt4927314,2026-11-30
1413,707,8.4,1897,IMDb,tt4927318,2026-11-30
1415,708,9.1,3146,IMDb,tt4927320,2026-11-30
1417,709,7.8,1360,IMDb,tt5008594,2026-11-30
1419,710,8.2,1478,IMDb,tt5021128,2026-11-30
1421,711,7.8,1318,IMDb,tt5021132,2026-11-30
1423,712,8.2,1767,IMDb,tt5021134,2026-11-30
1425,713,8.6,2048,IMDb,tt5084370,2026-11-30
1427,714,7.6,1288,IMDb,tt5097830,2026-11-30
1429,715,9.2,3376,IMDb,tt5097834,2026-11-30
1431,716,8.9,2446,IMDb,tt5097844,2026-11-30
1433,717,8.7,2116,IMDb,tt5098326,2026-11-30
1435,718,8.3,1842,IMDb,tt5185940,2026-11-30
1437,719,9.5,5086,IMDb,tt5191382,2026-11-30
1439,720,9.0,2991,IMDb,tt5191384,2026-11-30
1441,721,9.1,2955,IMDb,tt5191394,2026-11-30
1443,722,9.3,3225,IMDb,tt5256704,2026-11-30
1445,723,9.6,6014,IMDb,tt5261554,2026-11-30
1447,724,9.1,2956,IMDb,tt5261558,2026-11-30
1449,725,9.4,4636,IMDb,tt5276048,2026-11-30
1451,726,9.7,24328,IMDb,tt5326246,2026-11-30
1453,727,8.9,2588,IMDb,tt5326252,2026-11-30
1455,728,9.3,3549,IMDb,tt5326256,2026-11-30
1457,729,8.7,2234,IMDb,tt5326268,2026-11-30
1459,730,7.8,1345,IMDb,tt5446554,2026-11-30
1461,731,7.7,1179,IMDb,tt5456994,2026-11-30
1463,732,8.1,1412,IMDb,tt5456996,2026-11-30
1465,733,9.5,4540,IMDb,tt5457002,2026-11-30
1467,734,7.7,1312,IMDb,tt5542688,2026-11-30
1469,735,8.4,1882,IMDb,tt5542692,2026-11-30
1471,736,9.1,3055,IMDb,tt5542696,2026-11-30
1473,737,8.7,2133,IMDb,tt5620774,2026-11-30
1475,738,9.1,3035,IMDb,tt5620780,2026-11-30
1477,739,9.2,3409,IMDb,tt5620782,2026-11-30
1479,740,7.8,1310,IMDb,tt5620790,2026-11-30
1481,741,7.7,1262,IMDb,tt5713490,2026-11-30
1483,742,7.8,1242,IMDb,tt5721750,2026-11-30
1485,743,9.1,2979,IMDb,tt5721754,2026-11-30
1487,744,9.3,3287,IMDb,tt5721756,2026-11-30
1489,745,9.2,3125,IMDb,tt5785298,2026-11-30
1491,746,8.8,2174,IMDb,tt5814288,2026-11-30
1493,747,6.4,890,IMDb,tt5814294,2026-11-30
1495,748,6.2,886,IMDb,tt5814298,2026-11-30
1497,749,6.2,866,IMDb,tt5872360,2026-11-30
1499,750,6.3,864,IMDb,tt5872364,2026-11-30
1501,751,7.1,1011,IMDb,tt5872366,2026-11-30
1503,752,7.6,1036,IMDb,tt5872370,2026-11-30
1505,753,7.4,1035,IMDb,tt5974144,2026-11-30
1507,754,7.5,1015,IMDb,tt5974146,2026-11-30
1509,755,7.6,1062,IMDb,tt5974154,2026-11-30
1511,756,7.5,1024,IMDb,tt6045346,2026-11-30
1513,757,7.5,1014,IMDb,tt6089402,2026-11-30
1515,758,7.4,1017,IMDb,tt6089406,2026-11-30
1517,759,7.7,1180,IMDb,tt6089412,2026-11-30
1519,760,7.7,1173,IMDb,tt6137030,2026-11-30
1521,761,7.6,1073,IMDb,tt6137036,2026-11-30
1523,762,7.9,1264,IMDb,tt6137050,2026-11-30
1525,763,8.4,1800,IMDb,tt6137052,2026-11-30
1527,764,8.6,1958,IMDb,tt6240342,2026-11-30
1529,765,7.3,1073,IMDb,tt6240350,2026-11-30
1531,766,7.6,1202,IMDb,tt6278094,2026-11-30
1533,767,9.2,3210,IMDb,tt6299816,2026-11-30
1535,768,7.8,1281,IMDb,tt6323758,2026-11-30
1537,769,8.7,2173,IMDb,tt6381252,2026-11-30
1539,770,9.1,2984,IMDb,tt6381258,2026-11-30
1541,771,8.2,1246,IMDb,tt6381264,2026-11-30
1543,772,8.0,1163,IMDb,tt6427244,2026-11-30
1545,773,8.0,1102,IMDb,tt6446554,2026-11-30
1547,774,8.2,1220,IMDb,tt6446566,2026-11-30
1549,775,7.2,1007,IMDb,tt6446584,2026-11-30
1551,776,7.5,1018,IMDb,tt6529904,2026-11-30
1553,777,7.0,1093,IMDb,tt6529910,2026-11-30
1555,778,7.1,1057,IMDb,tt6579678,2026-11-30
1557,779,7.7,1033,IMDb,tt6579680,2026-11-30
1559,780,6.8,881,IMDb,tt6669630,2026-11-30
1561,781,6.7,886,IMDb,tt6669634,2026-11-30
1563,782,7.0,879,IMDb,tt6729076,2026-11-30
1565,783,7.6,1255,IMDb,tt6759860,2026-11-30
1567,784,7.6,1253,IMDb,tt6759868,2026-11-30
1569,785,8.3,2026,IMDb,tt6787274,2026-11-30
1571,786,7.9,1335,IMDb,tt6812406,2026-11-30
1573,787,7.7,1243,IMDb,tt6839796,2026-11-30
1575,788,7.4,1199,IMDb,tt6888542,2026-11-30
1577,789,7.8,1252,IMDb,tt6888546,2026-11-30
1579,790,7.7,1239,IMDb,tt6888548,2026-11-30
1581,791,7.2,1098,IMDb,tt6888552,2026-11-30
1583,792,7.3,1079,IMDb,tt6971448,2026-11-30
1585,793,8.2,1331,IMDb,tt7033692,2026-11-30
1587,794,7.9,1306,IMDb,tt7033696,2026-11-30
1589,795,7.5,1207,IMDb,tt7033700,2026-11-30
1591,796,7.6,1200,IMDb,tt7033702,2026-11-30
1593,797,7.7,1239,IMDb,tt7146850,2026-11-30
1595,798,8.1,1715,IMDb,tt7146852,2026-11-30
1597,799,8.5,2037,IMDb,tt7146858,2026-11-30
1599,800,8.6,2010,IMDb,tt7146860,2026-11-30
1601,801,8.3,1807,IMDb,tt7251872,2026-11-30
1603,802,8.8,2601,IMDb,tt7329606,2026-11-30
1605,803,9.2,3203,IMDb,tt7329608,2026-11-30
1607,804,9.6,5709,IMDb,tt7329610,2026-11-30
1609,805,8.9,2853,IMDb,tt7329612,2026-11-30
1611,806,9.1,3285,IMDb,tt7406738,2026-11-30
1613,807,8.3,2460,IMDb,tt7406740,2026-11-30
1615,808,9.7,46555,IMDb,tt7453430,2026-11-30
1617,809,9.0,3211,IMDb,tt7453434,2026-11-30
1619,810,9.1,3027,IMDb,tt7516412,2026-11-30
1621,811,8.9,2828,IMDb,tt7570098,2026-11-30
1623,812,8.8,2698,IMDb,tt7602572,2026-11-30
1625,813,8.5,2076,IMDb,tt7870672,2026-11-30
1627,814,8.5,2070,IMDb,tt7653002,2026-11-30
1629,815,8.9,2760,IMDb,tt7704306,2026-11-30
1631,816,9.0,2943,IMDb,tt7704308,2026-11-30
1633,817,9.6,6986,IMDb,tt7704314,2026-11-30
1635,818,9.2,3177,IMDb,tt7759674,2026-11-30
1637,819,9.2,3232,IMDb,tt7759676,2026-11-30
1639,820,8.9,2955,IMDb,tt7831824,2026-11-30
1641,821,8.6,2185,IMDb,tt7863914,2026-11-30
1643,822,8.0,1565,IMDb,tt7869744,2026-11-30
1645,823,8.3,1905,IMDb,tt7901126,2026-11-30
1647,824,8.8,2295,IMDb,tt7933526,2026-11-30
1649,825,9.6,5381,IMDb,tt7993942,2026-11-30
1651,826,8.9,2757,IMDb,tt7993944,2026-11-30
1653,827,7.9,1521,IMDb,tt8079594,2026-11-30
1655,828,8.4,1998,IMDb,tt8099742,2026-11-30
1657,829,7.9,1404,IMDb,tt8191248,2026-11-30
1659,830,8.7,2249,IMDb,tt8191256,2026-11-30
1661,831,7.9,1409,IMDb,tt8238082,2026-11-30
1663,832,9.2,3205,IMDb,tt8285666,2026-11-30
1665,833,9.5,5374,IMDb,tt8285674,2026-11-30
1667,834,9.1,2944,IMDb,tt8349918,2026-11-30
1669,835,9.1,2886,IMDb,tt8349922,2026-11-30
1671,836,8.0,1480,IMDb,tt8466718,2026-11-30
1673,837,8.8,2621,IMDb,tt8466720,2026-11-30
1675,838,8.2,1437,IMDb,tt8466722,2026-11-30
1677,839,8.4,1914,IMDb,tt8513912,2026-11-30
1679,840,7.9,1360,IMDb,tt8513916,2026-11-30
1681,841,8.6,2008,IMDb,tt8573348,2026-11-30
1683,842,8.6,2010,IMDb,tt8573350,2026-11-30
1685,843,7.8,1319,IMDb,tt8664290,2026-11-30
1687,844,7.7,1275,IMDb,tt8664294,2026-11-30
1689,845,7.8,1312,IMDb,tt8705538,2026-11-30
1691,846,7.8,1303,IMDb,tt8705540,2026-11-30
1693,847,7.8,1314,IMDb,tt8773158,2026-11-30
1695,848,7.8,1345,IMDb,tt8773160,2026-11-30
1697,849,9.4,4292,IMDb,tt8799554,2026-11-30
1699,850,9.3,4087,IMDb,tt8832930,2026-11-30
1701,851,8.9,2839,IMDb,tt8912186,2026-11-30
1703,852,9.0,2988,IMDb,tt8912196,2026-11-30
1705,853,8.5,2113,IMDb,tt9004952,2026-11-30
1707,854,8.8,2662,IMDb,tt9063584,2026-11-30
1709,855,8.6,2112,IMDb,tt9063588,2026-11-30
1711,856,9.3,3824,IMDb,tt9063592,2026-11-30
1713,857,9.0,2949,IMDb,tt9162250,2026-11-30
1715,858,7.9,1501,IMDb,tt9162254,2026-11-30
1717,859,7.6,1166,IMDb,tt9194484,2026-11-30
1719,860,7.9,1307,IMDb,tt9233582,2026-11-30
1721,861,7.7,1188,IMDb,tt9289508,2026-11-30
1723,862,9.1,3251,IMDb,tt9289620,2026-11-30
1725,863,8.2,1403,IMDb,tt9300406,2026-11-30
1727,864,9.0,2927,IMDb,tt9319948,2026-11-30
1729,865,8.6,2050,IMDb,tt9403894,2026-11-30
1731,866,8.1,1525,IMDb,tt9445424,2026-11-30
1733,867,8.6,2266,IMDb,tt9485050,2026-11-30
1735,868,9.5,5546,IMDb,tt9560850,2026-11-30
1737,869,9.3,3917,IMDb,tt9603100,2026-11-30
1739,870,9.7,22730,IMDb,tt9632460,2026-11-30
1741,871,9.6,10813,IMDb,tt9632528,2026-11-30
1743,872,8.9,2901,IMDb,tt9710546,2026-11-30
1745,873,9.1,3098,IMDb,tt9772918,2026-11-30
1747,874,8.6,2148,IMDb,tt9796592,2026-11-30
1749,875,8.6,2169,IMDb,tt9796630,2026-11-30
1751,876,8.9,2906,IMDb,tt9875652,2026-11-30
1753,877,9.5,5260,IMDb,tt9915898,2026-11-30
1755,878,8.7,2458,IMDb,tt9915906,2026-11-30
1757,879,7.8,1208,IMDb,tt9915912,2026-11-30
1759,880,7.7,1197,IMDb,tt10180876,2026-11-30
1761,881,6.4,1323,IMDb,tt10241724,2026-11-30
1763,882,6.5,1214,IMDb,tt10241728,2026-11-30
1765,883,6.7,1199,IMDb,tt10241730,2026-11-30
1767,884,6.7,1219,IMDb,tt10322754,2026-11-30
1769,885,7.4,1377,IMDb,tt10322760,2026-11-30
1771,886,7.4,1250,IMDb,tt10322766,2026-11-30
1773,887,8.2,1935,IMDb,tt10322768,2026-11-30
1775,888,7.7,1241,IMDb,tt10322770,2026-11-30
1777,889,7.7,1266,IMDb,tt10497150,2026-11-30
1779,890,7.3,1267,IMDb,tt10544152,2026-11-30
1781,891,8.6,2451,IMDb,tt10544154,2026-11-30
1783,892,9.3,5237,IMDb,tt10544156,2026-11-30
1785,893,8.9,3261,IMDb,tt10636680,2026-11-30
1787,894,9.1,3370,IMDb,tt10636682,2026-11-30
1789,895,5.8,1094,IMDb,tt10712508,2026-11-30
1791,896,5.7,1106,IMDb,tt10712510,2026-11-30
1793,897,8.8,2922,IMDb,tt10753892,2026-11-30
1795,898,8.6,2283,IMDb,tt10783998,2026-11-30
1797,899,9.1,3526,IMDb,tt10882910,2026-11-30
1799,900,8.6,2220,IMDb,tt10892772,2026-11-30
1801,901,7.6,1415,IMDb,tt10892774,2026-11-30
1803,902,7.5,1382,IMDb,tt10935302,2026-11-30
1805,903,7.1,1355,IMDb,tt10961312,2026-11-30
1807,904,7.0,1310,IMDb,tt10997062,2026-11-30
1809,905,8.5,2152,IMDb,tt10997076,2026-11-30
1811,906,8.5,2148,IMDb,tt11079686,2026-11-30
1813,907,6.1,1109,IMDb,tt11115276,2026-11-30
1815,908,8.5,2191,IMDb,tt11152388,2026-11-30
1817,909,9.0,3082,IMDb,tt11152390,2026-11-30
1819,910,8.9,2967,IMDb,tt11296112,2026-11-30
1821,911,8.2,1923,IMDb,tt11296116,2026-11-30
1823,912,9.2,4069,IMDb,tt11296118,2026-11-30
1825,913,9.3,4035,IMDb,tt11296124,2026-11-30
1827,914,9.7,10969,IMDb,tt11411938,2026-11-30
1829,915,9.6,9072,IMDb,tt11411940,2026-11-30
1831,916,8.9,3177,IMDb,tt11411944,2026-11-30
1833,917,9.0,3577,IMDb,tt11559356,2026-11-30
1835,918,8.0,1866,IMDb,tt11559358,2026-11-30
1837,919,8.1,1887,IMDb,tt11638410,2026-11-30
1839,920,7.5,1537,IMDb,tt11638416,2026-11-30
1841,921,6.9,1568,IMDb,tt11638418,2026-11-30
1843,922,8.0,2005,IMDb,tt11760504,2026-11-30
1845,923,8.1,1964,IMDb,tt11802324,2026-11-30
1847,924,8.8,3163,IMDb,tt11849740,2026-11-30
1849,925,9.0,3304,IMDb,tt11973196,2026-11-30
1851,926,7.7,1496,IMDb,tt11973202,2026-11-30
1853,927,7.5,1350,IMDb,tt11973210,2026-11-30
1855,928,7.5,1334,IMDb,tt12111830,2026-11-30
1857,929,7.4,1325,IMDb,tt12163460,2026-11-30
1859,930,7.6,1402,IMDb,tt12174958,2026-11-30
1861,931,7.5,1337,IMDb,tt12653762,2026-11-30
1863,932,7.9,1541,IMDb,tt12661116,2026-11-30
1865,933,8.9,3260,IMDb,tt12734784,2026-11-30
1867,934,9.4,5131,IMDb,tt12773772,2026-11-30
1869,935,8.1,1634,IMDb,tt12780302,2026-11-30
1871,936,7.9,1539,IMDb,tt12821948,2026-11-30
1873,937,7.7,1480,IMDb,tt12913762,2026-11-30
1875,938,7.7,1354,IMDb,tt12967064,2026-11-30
1877,939,8.8,2897,IMDb,tt13020782,2026-11-30
1879,940,9.4,5053,IMDb,tt13021876,2026-11-30
1881,941,9.2,3441,IMDb,tt13045964,2026-11-30
1883,942,8.9,3063,IMDb,tt13084694,2026-11-30
1885,943,8.6,2251,IMDb,tt13136042,2026-11-30
1887,944,7.8,1563,IMDb,tt13179750,2026-11-30
1889,945,8.6,2358,IMDb,tt13216550,2026-11-30
1891,946,7.8,1526,IMDb,tt13262122,2026-11-30
1893,947,7.6,1511,IMDb,tt13302972,2026-11-30
1895,948,7.7,1547,IMDb,tt13344554,2026-11-30
1897,949,9.1,3460,IMDb,tt13425260,2026-11-30
1899,950,8.9,3210,IMDb,tt13425262,2026-11-30
1901,951,8.2,2139,IMDb,tt13472128,2026-11-30
1903,952,8.6,2458,IMDb,tt13551404,2026-11-30
1905,953,8.6,2541,IMDb,tt13555338,2026-11-30
1907,954,8.5,2434,IMDb,tt13598264,2026-11-30
1909,955,8.2,2310,IMDb,tt13646988,2026-11-30
1911,956,9.0,3743,IMDb,tt13701032,2026-11-30
1913,957,9.6,14243,IMDb,tt13701034,2026-11-30
1915,958,9.6,11178,IMDb,tt13810850,2026-11-30
1917,959,9.0,5502,IMDb,tt13810866,2026-11-30
1919,960,8.9,5771,IMDb,tt13810872,2026-11-30
1921,961,8.9,5309,IMDb,tt13810880,2026-11-30
1923,962,9.2,5884,IMDb,tt13942964,2026-11-30
1925,963,9.4,7318,IMDb,tt13942968,2026-11-30
1927,964,9.2,5636,IMDb,tt13942970,2026-11-30
1929,965,9.6,15318,IMDb,tt14045250,2026-11-30
1931,966,9.5,8761,IMDb,tt14132834,2026-11-30
1933,967,9.5,8274,IMDb,tt14132844,2026-11-30
1935,968,9.7,33589,IMDb,tt14180486,2026-11-30
1937,969,9.5,7363,IMDb,tt14387198,2026-11-30
1939,970,9.2,5173,IMDb,tt14440222,2026-11-30
1941,971,9.2,5125,IMDb,tt14442406,2026-11-30
1943,972,9.6,9374,IMDb,tt14442438,2026-11-30
1945,973,9.4,6317,IMDb,tt14442444,2026-11-30
1947,974,9.7,16143,IMDb,tt14571480,2026-11-30
1949,975,9.4,6048,IMDb,tt14571500,2026-11-30
1951,976,9.2,5160,IMDb,tt14571508,2026-11-30
1953,977,9.5,7514,IMDb,tt14571516,2026-11-30
1955,978,9.5,7911,IMDb,tt14778798,2026-11-30
1957,979,9.0,4762,IMDb,tt14879984,2026-11-30
1959,980,9.1,4538,IMDb,tt14935948,2026-11-30
1961,981,9.1,4870,IMDb,tt14941394,2026-11-30
1963,982,9.6,19477,IMDb,tt14984112,2026-11-30
1965,983,8.4,3316,IMDb,tt15024164,2026-11-30
1967,984,7.6,2745,IMDb,tt15024166,2026-11-30
1969,985,7.8,2539,IMDb,tt15112596,2026-11-30
1971,986,7.7,2406,IMDb,tt15116336,2026-11-30
1973,987,8.0,2655,IMDb,tt15192826,2026-11-30
1975,988,8.8,3694,IMDb,tt15192830,2026-11-30
1977,989,8.2,2697,IMDb,tt15192832,2026-11-30
1979,990,8.9,3787,IMDb,tt15192836,2026-11-30
1981,991,7.9,2623,IMDb,tt15355072,2026-11-30
1983,992,8.9,3865,IMDb,tt15428886,2026-11-30
1985,993,7.8,2492,IMDb,tt15452268,2026-11-30
1987,994,9.0,4413,IMDb,tt15500334,2026-11-30
1989,995,9.6,9073,IMDb,tt15566072,2026-11-30
1991,996,9.2,4421,IMDb,tt15717762,2026-11-30
1993,997,8.9,4000,IMDb,tt15758608,2026-11-30
1995,998,8.9,3972,IMDb,tt15858442,2026-11-30
1997,999,8.2,2882,IMDb,tt15989500,2026-11-30
1999,1000,9.5,8698,IMDb,tt16152400,2026-11-30
2001,1001,8.9,4419,IMDb,tt16253472,2026-11-30
2003,1002,7.8,2850,IMDb,tt16343158,2026-11-30
2005,1003,8.3,3623,IMDb,tt16409672,2026-11-30
2007,1004,8.8,5127,IMDb,tt16481334,2026-11-30
2009,1005,6.8,6527,IMDb,tt16987356,2026-11-30
2011,1006,6.9,5466,IMDb,tt17057722,2026-11-30
2013,1007,6.6,4238,IMDb,tt17323738,2026-11-30
2015,1008,7.4,3800,IMDb,tt17527372,2026-11-30
2017,1009,7.1,3346,IMDb,tt17888006,2026-11-30
2019,1010,8.1,3104,IMDb,tt18233460,2026-11-30
2021,1011,7.8,2674,IMDb,tt18285208,2026-11-30
2023,1012,7.7,2609,IMDb,tt18340636,2026-11-30
2025,1013,8.9,4200,IMDb,tt18482450,2026-11-30
2027,1014,8.4,3554,IMDb,tt19722088,2026-11-30
2029,1015,9.8,93025,IMDb,tt19811660,2026-11-30
2031,1016,9.3,6927,IMDb,tt20123178,2026-11-30
2033,1017,9.7,23890,IMDb,tt20236974,2026-11-30
2035,1018,9.1,4951,IMDb,tt20240964,2026-11-30
2037,1019,7.7,2318,IMDb,tt20240968,2026-11-30
2039,1020,7.6,2419,IMDb,tt20240972,2026-11-30
2041,1021,7.7,2322,IMDb,tt20603586,2026-11-30
2043,1022,7.8,2056,IMDb,tt21080704,2026-11-30
2045,1023,7.6,1967,IMDb,tt21211224,2026-11-30
2047,1024,7.8,2059,IMDb,tt21248864,2026-11-30
2049,1025,9.1,4302,IMDb,tt21301430,2026-11-30
2051,1026,9.6,7328,IMDb,tt21357656,2026-11-30
2053,1027,9.6,8235,IMDb,tt21405938,2026-11-30
2055,1028,9.7,12252,IMDb,tt21480058,2026-11-30
2057,1029,7.0,1894,IMDb,tt21626102,2026-11-30
2059,1030,7.5,1792,IMDb,tt21808640,2026-11-30
2061,1031,7.8,2016,IMDb,tt21859800,2026-11-30
2063,1032,7.7,1940,IMDb,tt21981660,2026-11-30
2065,1033,9.6,9562,IMDb,tt22050490,2026-11-30
2067,1034,7.7,1897,IMDb,tt22170812,2026-11-30
2069,1035,7.7,1913,IMDb,tt22405322,2026-11-30
2071,1036,9.0,4075,IMDb,tt22698148,2026-11-30
2073,1037,7.3,1833,IMDb,tt22812978,2026-11-30
2075,1038,8.4,2372,IMDb,tt23018866,2026-11-30
2077,1039,7.7,1981,IMDb,tt23144218,2026-11-30
2079,1040,8.5,2303,IMDb,tt23470588,2026-11-30
2081,1041,7.3,1862,IMDb,tt23650632,2026-11-30
2083,1042,7.1,1973,IMDb,tt23777620,2026-11-30
2085,1043,8.1,2179,IMDb,tt23853394,2026-11-30
2087,1044,9.4,5478,IMDb,tt24057288,2026-11-30
2089,1045,9.1,4070,IMDb,tt24247648,2026-11-30
2091,1046,9.4,9528,IMDb,tt24895396,2026-11-30
2093,1047,7.9,4206,IMDb,tt25970434,2026-11-30
2095,1048,9.1,6842,IMDb,tt26258362,2026-11-30
2097,1049,9.4,9380,IMDb,tt26448430,2026-11-30
2099,1050,8.2,3985,IMDb,tt26542293,2026-11-30
2101,1051,9.2,6977,IMDb,tt26659651,2026-11-30
2103,1052,8.1,3614,IMDb,tt26732391,2026-11-30
2105,1053,8.1,4220,IMDb,tt26765749,2026-11-30
2107,1054,8.9,4137,IMDb,tt26928373,2026-11-30
2109,1055,7.5,3358,IMDb,tt27201294,2026-11-30
2111,1056,8.8,4115,IMDb,tt27303977,2026-11-30
2113,1057,8.7,4088,IMDb,tt27418789,2026-11-30
2115,1058,7.6,3377,IMDb,tt27458432,2026-11-30
2117,1059,8.3,4199,IMDb,tt27542695,2026-11-30
2119,1060,9.2,8220,IMDb,tt27590650,2026-11-30
2121,1061,9.6,33713,IMDb,tt27647886,2026-11-30
2123,1062,9.7,105124,IMDb,tt27715317,2026-11-30
2125,1063,8.2,5410,IMDb,tt27830669,2026-11-30
2127,1064,8.8,5663,IMDb,tt27880449,2026-11-30
2129,1065,8.4,5107,IMDb,tt27953251,2026-11-30
2131,1066,9.7,18756,IMDb,tt28069649,2026-11-30
2133,1067,9.4,12151,IMDb,tt28220214,2026-11-30
2135,1068,9.0,10002,IMDb,tt28277911,2026-11-30
2137,1069,9.3,14075,IMDb,tt28345575,2026-11-30
2139,1070,9.4,25663,IMDb,tt28453133,2026-11-30
2141,1071,9.2,76738,IMDb,tt28475739,2026-11-30
2143,1072,9.4,34288,IMDb,tt28598913,2026-11-30
2145,1073,7.9,14052,IMDb,tt28638079,2026-11-30
2147,1074,9.5,59014,IMDb,tt28704920,2026-11-30
2149,1075,9.1,18584,IMDb,tt28970499,2026-11-30
2151,1076,9.6,25710,IMDb,tt29082210,2026-11-30
2153,1077,8.7,6372,IMDb,tt29123172,2026-11-30
2155,1078,8.8,4795,IMDb,tt29295465,2026-11-30
2157,1079,8.4,4157,IMDb,tt29418901,2026-11-30
2159,1080,9.0,5370,IMDb,tt29488634,2026-11-30
2161,1081,9.0,6455,IMDb,tt29612840,2026-11-30
2163,1082,8.5,6207,IMDb,tt29715977,2026-11-30
2165,1083,8.0,3843,IMDb,tt29885063,2026-11-30
2167,1084,7.9,3684,IMDb,tt29965047,2026-11-30
2169,1085,8.5,3890,IMDb,tt30136423,2026-11-30
2171,1086,7.9,4259,IMDb,tt0841699,2026-11-30
2173,1087,7.0,2995,IMDb,tt0845325,2026-11-30
2175,1088,7.2,2817,IMDb,tt0851300,2026-11-30
2177,1089,7.8,2694,IMDb,tt0851299,2026-11-30
2179,1090,8.1,2790,IMDb,tt0851298,2026-11-30
2181,1091,7.3,2488,IMDb,tt0852484,2026-11-30
2183,1092,7.7,2486,IMDb,tt0852485,2026-11-30
2185,1093,8.0,2530,IMDb,tt0852483,2026-11-30
2187,1094,7.9,2513,IMDb,tt0852487,2026-11-30
2189,1095,7.1,2273,IMDb,tt1302455,2026-11-30
2191,1096,7.1,2255,IMDb,tt0852482,2026-11-30
2193,1097,7.3,2228,IMDb,tt0852486,2026-11-30
2195,1098,7.7,2255,IMDb,tt0858970,2026-11-30
2197,1099,7.1,2205,IMDb,tt0858971,2026-11-30
2199,1100,7.6,2183,IMDb,tt0858973,2026-11-30
2201,1101,8.4,2484,IMDb,tt0858972,2026-11-30
2203,1102,8.2,2459,IMDb,tt0858975,2026-11-30
2205,1103,8.1,2288,IMDb,tt0858974,2026-11-30
2207,1104,9.2,4079,IMDb,tt0873734,2026-11-30
2209,1105,6.9,2071,IMDb,tt0874138,2026-11-30
2211,1106,7.2,2015,IMDb,tt0878183,2026-11-30
2213,1107,7.5,2012,IMDb,tt0886614,2026-11-30
2215,1108,7.2,1924,IMDb,tt0886613,2026-11-30
2217,1109,7.8,2040,IMDb,tt0886612,2026-11-30
2219,1110,7.9,2033,IMDb,tt0886608,2026-11-30
2221,1111,4.3,1716,IMDb,tt0886621,2026-11-30
2223,1112,7.3,1875,IMDb,tt0886606,2026-11-30
2225,1113,8.0,2012,IMDb,tt0886615,2026-11-30
2227,1114,8.2,2080,IMDb,tt0886617,2026-11-30
2229,1115,8.6,2277,IMDb,tt0886620,2026-11-30
2231,1116,7.6,1884,IMDb,tt0886610,2026-11-30
2233,1117,7.9,1993,IMDb,tt0886619,2026-11-30
2235,1118,8.3,2064,IMDb,tt0886616,2026-11-30
2237,1119,7.7,1873,IMDb,tt0886604,2026-11-30
2239,1120,7.0,1802,IMDb,tt0886618,2026-11-30
2241,1121,7.4,1802,IMDb,tt0886605,2026-11-30
2243,1122,6.8,1799,IMDb,tt0886607,2026-11-30
2245,1123,7.2,1771,IMDb,tt0886611,2026-11-30
2247,1124,7.8,1863,IMDb,tt0886609,2026-11-30
2249,1125,7.5,1821,IMDb,tt0889828,2026-11-30
2251,1126,6.5,1908,IMDb,tt0889829,2026-11-30
2253,1127,6.7,1901,IMDb,tt0889827,2026-11-30
2255,1128,7.4,1782,IMDb,tt0889830,2026-11-30
2257,1129,7.7,1862,IMDb,tt0898197,2026-11-30
2259,1130,7.9,1920,IMDb,tt0898201,2026-11-30
2261,1131,7.7,1889,IMDb,tt0898199,2026-11-30
2263,1132,8.2,2011,IMDb,tt0898198,2026-11-30
2265,1133,9.3,4706,IMDb,tt0898200,2026-11-30
2267,1134,9.0,3279,IMDb,tt0898202,2026-11-30
2269,1135,9.4,3945,IMDb,tt0898196,2026-11-30
2271,1136,7.2,1708,IMDb,tt0903090,2026-11-30
2273,1137,6.8,1714,IMDb,tt0903088,2026-11-30
2275,1138,7.4,1753,IMDb,tt0903087,2026-11-30
2277,1139,7.3,1666,IMDb,tt0903089,2026-11-30
2279,1140,7.0,1657,IMDb,tt1198373,2026-11-30
2281,1141,7.7,1765,IMDb,tt1209040,2026-11-30
2283,1142,7.6,1699,IMDb,tt1202656,2026-11-30
2285,1143,7.6,1694,IMDb,tt1302503,2026-11-30
2287,1144,6.8,1651,IMDb,tt1302484,2026-11-30
2289,1145,7.6,1709,IMDb,tt1308503,2026-11-30
2291,1146,7.9,1788,IMDb,tt1308518,2026-11-30
2293,1147,8.8,2503,IMDb,tt1308515,2026-11-30
2295,1148,7.3,1647,IMDb,tt1308519,2026-11-30
2297,1149,8.2,1900,IMDb,tt1308511,2026-11-30
2299,1150,7.1,1604,IMDb,tt1308505,2026-11-30
2301,1151,7.9,1787,IMDb,tt1308500,2026-11-30
2303,1152,8.3,1909,IMDb,tt1308504,2026-11-30
2305,1153,8.1,1747,IMDb,tt1308499,2026-11-30
2307,1154,7.9,1694,IMDb,tt1308513,2026-11-30
2309,1155,7.7,1628,IMDb,tt1308514,2026-11-30
2311,1156,8.5,1894,IMDb,tt1308510,2026-11-30
2313,1157,8.3,1777,IMDb,tt1308508,2026-11-30
2315,1158,8.0,1678,IMDb,tt1308509,2026-11-30
2317,1159,8.0,1663,IMDb,tt1308512,2026-11-30
2319,1160,8.0,1686,IMDb,tt1308506,2026-11-30
2321,1161,8.2,1799,IMDb,tt1308520,2026-11-30
2323,1162,8.1,1737,IMDb,tt1308507,2026-11-30
2325,1163,9.1,2700,IMDb,tt1308502,2026-11-30
2327,1164,9.2,2985,IMDb,tt1308516,2026-11-30
2329,1165,8.7,2068,IMDb,tt1308517,2026-11-30
2331,1166,8.0,1664,IMDb,tt1308501,2026-11-30
2333,1167,8.4,1985,IMDb,tt1299122,2026-11-30
2335,1168,7.7,1600,IMDb,tt1299120,2026-11-30
2337,1169,8.7,1974,IMDb,tt1299123,2026-11-30
2339,1170,8.1,1634,IMDb,tt1299121,2026-11-30
2341,1171,7.1,1505,IMDb,tt1304209,2026-11-30
2343,1172,7.2,1483,IMDb,tt1304210,2026-11-30
2345,1173,7.3,1467,IMDb,tt1304211,2026-11-30
2347,1174,7.2,1463,IMDb,tt1259446,2026-11-30
2349,1175,7.8,1518,IMDb,tt1302468,2026-11-30
2351,1176,7.6,1489,IMDb,tt1259447,2026-11-30
2353,1177,7.6,1487,IMDb,tt1304212,2026-11-30
2355,1178,8.1,1581,IMDb,tt1304213,2026-11-30
2357,1179,8.8,1936,IMDb,tt1304214,2026-11-30
2359,1180,8.4,1666,IMDb,tt1304215,2026-11-30
2361,1181,8.4,1709,IMDb,tt1304216,2026-11-30
2363,1182,6.2,1223,IMDb,tt1304217,2026-11-30
2365,1183,7.1,1413,IMDb,tt1304218,2026-11-30
2367,1184,6.7,1338,IMDb,tt1304219,2026-11-30
2369,1185,7.7,1505,IMDb,tt1302488,2026-11-30
2371,1186,7.4,1419,IMDb,tt1302482,2026-11-30
2373,1187,6.4,1064,IMDb,tt1302472,2026-11-30
2375,1188,6.3,1055,IMDb,tt1302487,2026-11-30
2377,1189,6.5,1044,IMDb,tt1302466,2026-11-30
2379,1190,6.7,1031,IMDb,tt1302465,2026-11-30
2381,1191,6.7,1045,IMDb,tt1302509,2026-11-30
2383,1192,8.2,1589,IMDb,tt1302491,2026-11-30
2385,1193,8.0,1488,IMDb,tt1302481,2026-11-30
2387,1194,8.2,1535,IMDb,tt1302492,2026-11-30
2389,1195,8.0,1487,IMDb,tt1302474,2026-11-30
2391,1196,7.7,1406,IMDb,tt1302500,2026-11-30
2393,1197,7.7,1405,IMDb,tt1302469,2026-11-30
2395,1198,7.7,1415,IMDb,tt1302493,2026-11-30
2397,1199,8.8,1918,IMDb,tt1302497,2026-11-30
2399,1200,7.8,1421,IMDb,tt1302490,2026-11-30
2401,1201,8.0,1464,IMDb,tt1302501,2026-11-30
2403,1202,8.8,2162,IMDb,tt1302480,2026-11-30
2405,1203,7.6,1375,IMDb,tt1302458,2026-11-30
2407,1204,7.6,1371,IMDb,tt1302505,2026-11-30
2409,1205,7.5,1374,IMDb,tt1302511,2026-11-30
2411,1206,7.5,1359,IMDb,tt1302507,2026-11-30
2413,1207,8.0,1426,IMDb,tt1302461,2026-11-30
2415,1208,8.1,1466,IMDb,tt1302478,2026-11-30
2417,1209,8.9,2110,IMDb,tt1302512,2026-11-30
2419,1210,8.5,1649,IMDb,tt1302477,2026-11-30
2421,1211,8.3,1507,IMDb,tt1302494,2026-11-30
2423,1212,8.3,1497,IMDb,tt1302506,2026-11-30
2425,1213,8.0,1474,IMDb,tt1302508,2026-11-30
2427,1214,8.1,1512,IMDb,tt1302471,2026-11-30
2429,1215,7.8,1437,IMDb,tt1302456,2026-11-30
2431,1216,8.1,1521,IMDb,tt1302473,2026-11-30
2433,1217,9.0,2473,IMDb,tt1302510,2026-11-30
2435,1218,9.5,4304,IMDb,tt1302485,2026-11-30
2437,1219,9.2,2765,IMDb,tt1302486,2026-11-30
2439,1220,8.2,1495,IMDb,tt1299119,2026-11-30
2441,1221,6.4,912,IMDb,tt1302499,2026-11-30
2443,1222,6.6,878,IMDb,tt1302453,2026-11-30
2445,1223,6.5,856,IMDb,tt1302475,2026-11-30
2447,1224,6.9,866,IMDb,tt1302479,2026-11-30
2449,1225,6.8,866,IMDb,tt1302462,2026-11-30
2451,1226,6.9,945,IMDb,tt1302495,2026-11-30
2453,1227,6.3,899,IMDb,tt1302463,2026-11-30
2455,1228,6.2,809,IMDb,tt1302467,2026-11-30
2457,1229,6.0,816,IMDb,tt1302504,2026-11-30
2459,1230,6.2,807,IMDb,tt1302496,2026-11-30
2461,1231,6.2,799,IMDb,tt1302489,2026-11-30
2463,1232,6.4,805,IMDb,tt1302470,2026-11-30
2465,1233,6.8,835,IMDb,tt1302457,2026-11-30
2467,1234,6.9,856,IMDb,tt1302460,2026-11-30
2469,1235,6.8,811,IMDb,tt1302459,2026-11-30
2471,1236,7.2,843,IMDb,tt1302483,2026-11-30
2473,1237,6.2,795,IMDb,tt1302498,2026-11-30
2475,1238,6.1,784,IMDb,tt1302476,2026-11-30
2477,1239,6.4,788,IMDb,tt1302454,2026-11-30
2479,1240,6.1,774,IMDb,tt1302502,2026-11-30
2481,1241,6.0,783,IMDb,tt1302464,2026-11-30
2483,1242,6.4,792,IMDb,tt1282123,2026-11-30
2485,1243,6.3,775,IMDb,tt1310192,2026-11-30
2487,1244,6.1,764,IMDb,tt1310206,2026-11-30
2489,1245,5.9,769,IMDb,tt1310182,2026-11-30
2491,1246,5.5,808,IMDb,tt1310200,2026-11-30
2493,1247,5.7,760,IMDb,tt1310203,2026-11-30
2495,1248,5.9,747,IMDb,tt1310199,2026-11-30
2497,1249,5.9,747,IMDb,tt1310197,2026-11-30
2499,1250,6.2,744,IMDb,tt1310194,2026-11-30
2501,1251,6.1,739,IMDb,tt1310207,2026-11-30
2503,1252,5.9,741,IMDb,tt1310202,2026-11-30
2505,1253,5.8,758,IMDb,tt1310193,2026-11-30
2507,1254,6.5,739,IMDb,tt1310189,2026-11-30
2509,1255,6.4,739,IMDb,tt1310205,2026-11-30
2511,1256,6.4,732,IMDb,tt1310201,2026-11-30
2513,1257,6.3,732,IMDb,tt1310209,2026-11-30
2515,1258,6.7,742,IMDb,tt1310188,2026-11-30
2517,1259,5.0,766,IMDb,tt1310180,2026-11-30
2519,1260,6.2,720,IMDb,tt1310190,2026-11-30
2521,1261,6.2,726,IMDb,tt1310204,2026-11-30
2523,1262,5.9,734,IMDb,tt1310196,2026-11-30
2525,1263,5.9,717,IMDb,tt1310181,2026-11-30
2527,1264,5.9,718,IMDb,tt1310195,2026-11-30
2529,1265,6.1,719,IMDb,tt1310183,2026-11-30
2531,1266,6.0,714,IMDb,tt1310185,2026-11-30
2533,1267,6.2,711,IMDb,tt1310198,2026-11-30
2535,1268,6.0,716,IMDb,tt1310184,2026-11-30
2537,1269,5.8,712,IMDb,tt1310186,2026-11-30
2539,1270,5.9,719,IMDb,tt1310191,2026-11-30
2541,1271,6.1,741,IMDb,tt1310208,2026-11-30
2543,1272,5.8,690,IMDb,tt1310187,2026-11-30
2545,1273,5.7,693,IMDb,tt1217863,2026-11-30
2547,1274,5.9,684,IMDb,tt1217860,2026-11-30
2549,1275,6.4,688,IMDb,tt1217859,2026-11-30
2551,1276,5.8,688,IMDb,tt1217867,2026-11-30
2553,1277,5.5,733,IMDb,tt1217864,2026-11-30
2555,1278,6.1,706,IMDb,tt1217858,2026-11-30
2557,1279,5.6,691,IMDb,tt1217865,2026-11-30
2559,1280,6.4,687,IMDb,tt1217862,2026-11-30
2561,1281,6.5,693,IMDb,tt1217866,2026-11-30
2563,1282,6.6,705,IMDb,tt1217861,2026-11-30
2565,1283,6.8,706,IMDb,tt1217857,2026-11-30
2567,1284,7.0,717,IMDb,tt1202557,2026-11-30
2569,1285,7.0,723,IMDb,tt0943075,2026-11-30
2571,1286,7.3,741,IMDb,tt0943082,2026-11-30
2573,1287,4.6,732,IMDb,tt0943080,2026-11-30
2575,1288,6.2,681,IMDb,tt0943078,2026-11-30
2577,1289,6.3,683,IMDb,tt0943079,2026-11-30
2579,1290,6.4,679,IMDb,tt0943077,2026-11-30
2581,1291,6.5,683,IMDb,tt0943076,2026-11-30
2583,1292,6.6,691,IMDb,tt0943074,2026-11-30
2585,1293,5.3,705,IMDb,tt1209039,2026-11-30
2587,1294,5.9,683,IMDb,tt1193920,2026-11-30
2589,1295,6.1,678,IMDb,tt1193919,2026-11-30
2591,1296,6.0,676,IMDb,tt1304201,2026-11-30
2593,1297,6.1,679,IMDb,tt1304202,2026-11-30
2595,1298,6.3,695,IMDb,tt1304203,2026-11-30
2597,1299,6.3,701,IMDb,tt1304204,2026-11-30
2599,1300,6.7,739,IMDb,tt1304205,2026-11-30
2601,1301,7.1,773,IMDb,tt1304206,2026-11-30
2603,1302,7.3,769,IMDb,tt1304207,2026-11-30
2605,1303,7.4,773,IMDb,tt1304208,2026-11-30
2607,1304,7.2,793,IMDb,tt0943083,2026-11-30
2609,1305,8.0,1345,IMDb,tt0943081,2026-11-30
2611,1306,7.7,3638,IMDb,tt0856437,2026-11-30
2613,1307,7.4,2775,IMDb,tt0856365,2026-11-30
2615,1308,7.7,2623,IMDb,tt0856445,2026-11-30
2617,1309,7.4,2402,IMDb,tt0856386,2026-11-30
2619,1310,7.7,2377,IMDb,tt0856378,2026-11-30
2621,1311,7.4,2228,IMDb,tt0856392,2026-11-30
2623,1312,7.5,2182,IMDb,tt0856398,2026-11-30
2625,1313,7.7,2166,IMDb,tt0856410,2026-11-30
2627,1314,8.2,2417,IMDb,tt0856452,2026-11-30
2629,1315,7.1,2130,IMDb,tt0856372,2026-11-30
2631,1316,7.4,2059,IMDb,tt0856441,2026-11-30
2633,1317,7.7,2063,IMDb,tt0856364,2026-11-30
2635,1318,7.4,2028,IMDb,tt0856393,2026-11-30
2637,1319,8.1,2212,IMDb,tt0856376,2026-11-30
2639,1320,7.1,1986,IMDb,tt0856411,2026-11-30
2641,1321,8.2,2414,IMDb,tt0856390,2026-11-30
2643,1322,8.6,2629,IMDb,tt0856405,2026-11-30
2645,1323,7.7,2032,IMDb,tt0856422,2026-11-30
2647,1324,8.6,2622,IMDb,tt0856404,2026-11-30
2649,1325,8.2,2408,IMDb,tt0856448,2026-11-30
2651,1326,7.8,1932,IMDb,tt0856391,2026-11-30
2653,1327,7.1,1787,IMDb,tt0856442,2026-11-30
2655,1328,7.4,1791,IMDb,tt0856447,2026-11-30
2657,1329,7.4,1785,IMDb,tt0856373,2026-11-30
2659,1330,7.4,1746,IMDb,tt0856837,2026-11-30
2661,1331,7.6,1766,IMDb,tt0856394,2026-11-30
2663,1332,7.8,1811,IMDb,tt0856423,2026-11-30
2665,1333,7.5,1700,IMDb,tt0857624,2026-11-30
2667,1334,7.6,1703,IMDb,tt0856380,2026-11-30
2669,1335,8.0,1879,IMDb,tt0856425,2026-11-30
2671,1336,8.7,2389,IMDb,tt0856446,2026-11-30
2673,1337,8.7,2405,IMDb,tt0856432,2026-11-30
2675,1338,5.7,1392,IMDb,tt0856413,2026-11-30
2677,1339,7.8,1808,IMDb,tt0856451,2026-11-30
2679,1340,7.9,1835,IMDb,tt0856370,2026-11-30
2681,1341,8.4,2187,IMDb,tt0856458,2026-11-30
2683,1342,7.9,1787,IMDb,tt0856421,2026-11-30
2685,1343,8.6,2284,IMDb,tt0856387,2026-11-30
2687,1344,9.2,3119,IMDb,tt0856443,2026-11-30
2689,1345,8.4,2170,IMDb,tt0856449,2026-11-30
2691,1346,8.9,2575,IMDb,tt0856427,2026-11-30
2693,1347,7.8,1711,IMDb,tt0856456,2026-11-30
2695,1348,8.2,1960,IMDb,tt0856439,2026-11-30
2697,1349,8.9,2507,IMDb,tt0825773,2026-11-30
2699,1350,7.6,1628,IMDb,tt0856417,2026-11-30
2701,1351,7.3,1570,IMDb,tt0856374,2026-11-30
2703,1352,8.2,1893,IMDb,tt0856434,2026-11-30
2705,1353,8.1,1848,IMDb,tt0856835,2026-11-30
2707,1354,7.8,1683,IMDb,tt0856429,2026-11-30
2709,1355,4.9,1280,IMDb,tt0856435,2026-11-30
2711,1356,7.8,1684,IMDb,tt0856414,2026-11-30
2713,1357,9.1,2594,IMDb,tt0856426,2026-11-30
2715,1358,8.6,2096,IMDb,tt0856408,2026-11-30
2717,1359,9.4,3511,IMDb,tt0856833,2026-11-30
2719,1360,8.3,1956,IMDb,tt0856450,2026-11-30
2721,1361,8.2,1964,IMDb,tt0856433,2026-11-30
2723,1362,8.3,2047,IMDb,tt0856416,2026-11-30
2725,1363,9.3,2925,IMDb,tt0856454,2026-11-30
2727,1364,9.5,4007,IMDb,tt0856383,2026-11-30
2729,1365,9.3,2865,IMDb,tt0856839,2026-11-30
2731,1366,9.3,2820,IMDb,tt0856367,2026-11-30
2733,1367,9.5,3710,IMDb,tt0856396,2026-11-30
2735,1368,7.8,1693,IMDb,tt0856428,2026-11-30
2737,1369,6.5,938,IMDb,tt0856836,2026-11-30
2739,1370,6.4,859,IMDb,tt0856385,2026-11-30
2741,1371,6.3,843,IMDb,tt0856379,2026-11-30
2743,1372,6.2,840,IMDb,tt0856395,2026-11-30
2745,1373,6.2,829,IMDb,tt0856438,2026-11-30
2747,1374,6.6,827,IMDb,tt0856375,2026-11-30
2749,1375,6.5,806,IMDb,tt0856430,2026-11-30
2751,1376,6.5,796,IMDb,tt0856444,2026-11-30
2753,1377,6.2,806,IMDb,tt0856455,2026-11-30
2755,1378,6.3,792,IMDb,tt0856397,2026-11-30
2757,1379,6.2,792,IMDb,tt0856412,2026-11-30
2759,1380,6.3,780,IMDb,tt0856389,2026-11-30
2761,1381,6.6,772,IMDb,tt0856384,2026-11-30
2763,1382,6.4,770,IMDb,tt0856840,2026-11-30
2765,1383,6.2,767,IMDb,tt0856440,2026-11-30
2767,1384,6.4,759,IMDb,tt0856457,2026-11-30
2769,1385,5.8,800,IMDb,tt0856371,2026-11-30
2771,1386,6.2,741,IMDb,tt0856834,2026-11-30
2773,1387,6.6,751,IMDb,tt0856406,2026-11-30
2775,1388,6.4,763,IMDb,tt0856399,2026-11-30
2777,1389,6.2,742,IMDb,tt0856388,2026-11-30
2779,1390,6.2,750,IMDb,tt0856377,2026-11-30
2781,1391,6.5,740,IMDb,tt0856838,2026-11-30
2783,1392,6.3,740,IMDb,tt0856381,2026-11-30
2785,1393,6.1,739,IMDb,tt0856369,2026-11-30
2787,1394,6.3,736,IMDb,tt0856424,2026-11-30
2789,1395,6.6,736,IMDb,tt0856366,2026-11-30
2791,1396,6.5,760,IMDb,tt0856431,2026-11-30
2793,1397,6.3,732,IMDb,tt0856409,2026-11-30
2795,1398,6.6,715,IMDb,tt0856436,2026-11-30
2797,1399,6.3,712,IMDb,tt0856403,2026-11-30
2799,1400,7.0,732,IMDb,tt0856382,2026-11-30
2801,1401,6.9,732,IMDb,tt0856407,2026-11-30
2803,1402,6.4,686,IMDb,tt0856400,2026-11-30
2805,1403,7.6,754,IMDb,tt0942928,2026-11-30
2807,1404,6.4,688,IMDb,tt1048389,2026-11-30
2809,1405,6.9,707,IMDb,tt1173783,2026-11-30
2811,1406,7.1,709,IMDb,tt1320573,2026-11-30
2813,1407,6.6,688,IMDb,tt1320575,2026-11-30
2815,1408,6.6,681,IMDb,tt1320571,2026-11-30
2817,1409,7.0,703,IMDb,tt1832584,2026-11-30
2819,1410,6.5,680,IMDb,tt1320572,2026-11-30
2821,1411,6.6,677,IMDb,tt1321541,2026-11-30
2823,1412,6.6,677,IMDb,tt1321538,2026-11-30
2825,1413,7.2,728,IMDb,tt1321539,2026-11-30
2827,1414,6.3,791,IMDb,tt0943170,2026-11-30
2829,1415,7.2,1293,IMDb,tt0942929,2026-11-30
2831,1416,7.5,1320,IMDb,tt0942931,2026-11-30
2833,1417,7.3,1273,IMDb,tt0942930,2026-11-30
2835,1418,7.4,1249,IMDb,tt0942927,2026-11-30
2837,1419,7.9,1393,IMDb,tt0942932,2026-11-30
2839,1420,7.6,1309,IMDb,tt1224382,2026-11-30
2841,1421,7.8,1497,IMDb,tt1224385,2026-11-30
2843,1422,7.6,1278,IMDb,tt1224383,2026-11-30
2845,1423,8.7,1874,IMDb,tt1224463,2026-11-30
2847,1424,8.3,1598,IMDb,tt1224384,2026-11-30
2849,1425,7.7,1320,IMDb,tt1224462,2026-11-30
2851,1426,8.3,1476,IMDb,tt1813851,2026-11-30
2853,1427,7.7,1286,IMDb,tt1097630,2026-11-30
2855,1428,8.0,1453,IMDb,tt1097621,2026-11-30
2857,1429,7.9,1434,IMDb,tt1097616,2026-11-30
2859,1430,7.9,1389,IMDb,tt1097629,2026-11-30
2861,1431,7.3,1177,IMDb,tt1813852,2026-11-30
2863,1432,7.2,1160,IMDb,tt1097628,2026-11-30
2865,1433,6.5,826,IMDb,tt1097626,2026-11-30
2867,1434,6.1,798,IMDb,tt1097627,2026-11-30
2869,1435,6.2,799,IMDb,tt1097625,2026-11-30
2871,1436,6.3,799,IMDb,tt1097623,2026-11-30
2873,1437,6.6,808,IMDb,tt1097618,2026-11-30
2875,1438,6.5,774,IMDb,tt1097622,2026-11-30
2877,1439,6.1,759,IMDb,tt1097624,2026-11-30
2879,1440,6.1,762,IMDb,tt1097695,2026-11-30
2881,1441,6.9,809,IMDb,tt1097615,2026-11-30
2883,1442,7.1,834,IMDb,tt1149653,2026-11-30
2885,1443,7.6,1240,IMDb,tt1097619,2026-11-30
2887,1444,8.7,1743,IMDb,tt1097620,2026-11-30
2889,1445,8.7,1680,IMDb,tt1097696,2026-11-30
2891,1446,8.3,1607,IMDb,tt1097617,2026-11-30
2893,1447,8.0,1346,IMDb,tt1149654,2026-11-30
2895,1448,7.9,1357,IMDb,tt1149655,2026-11-30
2897,1449,7.5,1164,IMDb,tt1149656,2026-11-30
2899,1450,7.2,1139,IMDb,tt1149657,2026-11-30
2901,1451,7.7,1279,IMDb,tt1450806,2026-11-30
2903,1452,7.1,895,IMDb,tt1149658,2026-11-30
2905,1453,7.1,870,IMDb,tt1149659,2026-11-30
2907,1454,7.2,861,IMDb,tt1149660,2026-11-30
2909,1455,7.3,1108,IMDb,tt1149661,2026-11-30
2911,1456,7.1,1122,IMDb,tt1149662,2026-11-30
2913,1457,7.9,1393,IMDb,tt1482523,2026-11-30
2915,1458,7.5,1280,IMDb,tt1482526,2026-11-30
2917,1459,7.9,1405,IMDb,tt1483049,2026-11-30
2919,1460,7.9,1333,IMDb,tt1483050,2026-11-30
2921,1461,7.0,1123,IMDb,tt1482524,2026-11-30
2923,1462,7.3,1114,IMDb,tt1482525,2026-11-30
2925,1463,7.6,1152,IMDb,tt1811518,2026-11-30
2927,1464,7.1,1116,IMDb,tt1811519,2026-11-30
2929,1465,7.9,1285,IMDb,tt1866374,2026-11-30
2931,1466,7.9,1277,IMDb,tt1865655,2026-11-30
2933,1467,8.7,1673,IMDb,tt1858864,2026-11-30
2935,1468,7.6,1160,IMDb,tt1879194,2026-11-30
2937,1469,8.3,1442,IMDb,tt1879195,2026-11-30
2939,1470,8.3,1482,IMDb,tt1879196,2026-11-30
2941,1471,9.4,3037,IMDb,tt1879197,2026-11-30
2943,1472,9.2,2265,IMDb,tt1855616,2026-11-30
2945,1473,6.5,664,IMDb,tt1746764,2026-11-30
2947,1474,6.2,613,IMDb,tt1762486,2026-11-30
2949,1475,5.9,615,IMDb,tt1762483,2026-11-30
2951,1476,6.0,592,IMDb,tt1762488,2026-11-30
2953,1477,6.0,601,IMDb,tt1762484,2026-11-30
2955,1478,6.0,591,IMDb,tt1762487,2026-11-30
2957,1479,6.1,583,IMDb,tt1762482,2026-11-30
2959,1480,5.8,598,IMDb,tt1762489,2026-11-30
2961,1481,6.1,581,IMDb,tt1748779,2026-11-30
2963,1482,6.5,579,IMDb,tt1746763,2026-11-30
2965,1483,6.5,584,IMDb,tt1761103,2026-11-30
2967,1484,6.5,587,IMDb,tt1761104,2026-11-30
2969,1485,6.0,581,IMDb,tt1769486,2026-11-30
2971,1486,6.3,581,IMDb,tt1770946,2026-11-30
2973,1487,6.5,579,IMDb,tt1770947,2026-11-30
2975,1488,6.2,583,IMDb,tt1770948,2026-11-30
2977,1489,6.5,581,IMDb,tt1770949,2026-11-30
2979,1490,6.5,585,IMDb,tt1640241,2026-11-30
2981,1491,6.3,584,IMDb,tt1789180,2026-11-30
2983,1492,6.4,584,IMDb,tt1789179,2026-11-30
2985,1493,7.0,617,IMDb,tt1789178,2026-11-30
2987,1494,6.9,620,IMDb,tt1789181,2026-11-30
2989,1495,6.8,1089,IMDb,tt1834994,2026-11-30
2991,1496,7.1,1090,IMDb,tt1836352,2026-11-30
2993,1497,8.2,1446,IMDb,tt1834993,2026-11-30
2995,1498,7.2,1147,IMDb,tt1832582,2026-11-30
2997,1499,8.2,1458,IMDb,tt1849953,2026-11-30
2999,1500,8.2,1407,IMDb,tt1849954,2026-11-30
3001,1501,8.8,1731,IMDb,tt1849263,2026-11-30
3003,1502,8.6,1568,IMDb,tt1855614,2026-11-30
3005,1503,8.0,1227,IMDb,tt1855615,2026-11-30
3007,1504,8.1,1239,IMDb,tt1855613,2026-11-30
3009,1505,8.6,1571,IMDb,tt1854658,2026-11-30
3011,1506,9.0,1902,IMDb,tt1865644,2026-11-30
3013,1507,9.1,1904,IMDb,tt1865645,2026-11-30
3015,1508,8.7,1600,IMDb,tt1865646,2026-11-30
3017,1509,4.9,738,IMDb,tt1865647,2026-11-30
3019,1510,5.1,711,IMDb,tt1865570,2026-11-30
3021,1511,8.0,1401,IMDb,tt1841031,2026-11-30
3023,1512,7.8,1325,IMDb,tt1841025,2026-11-30
3025,1513,8.1,1388,IMDb,tt1841026,2026-11-30
3027,1514,7.7,1214,IMDb,tt1841029,2026-11-30
3029,1515,8.2,1386,IMDb,tt1841028,2026-11-30
3031,1516,9.0,1835,IMDb,tt1841027,2026-11-30
3033,1517,9.3,2137,IMDb,tt1841030,2026-11-30
3035,1518,5.1,740,IMDb,tt1841990,2026-11-30
3037,1519,5.3,709,IMDb,tt1411305,2026-11-30
3039,1520,8.1,1366,IMDb,tt1489305,2026-11-30
3041,1521,7.6,1191,IMDb,tt1489306,2026-11-30
3043,1522,6.7,1112,IMDb,tt1489304,2026-11-30
3045,1523,7.6,1134,IMDb,tt1489309,2026-11-30
3047,1524,8.6,1593,IMDb,tt1489307,2026-11-30
3049,1525,7.7,1094,IMDb,tt1489308,2026-11-30
3051,1526,7.9,1336,IMDb,tt1489310,2026-11-30
3053,1527,6.7,1062,IMDb,tt1945348,2026-11-30
3055,1528,7.1,1040,IMDb,tt1945349,2026-11-30
3057,1529,7.4,1055,IMDb,tt1945350,2026-11-30
3059,1530,7.7,1078,IMDb,tt1945351,2026-11-30
3061,1531,8.7,1524,IMDb,tt1943125,2026-11-30
3063,1532,6.2,799,IMDb,tt1951651,2026-11-30
3065,1533,7.4,1317,IMDb,tt1951648,2026-11-30
3067,1534,5.8,693,IMDb,tt1951645,2026-11-30
3069,1535,7.2,662,IMDb,tt1321537,2026-11-30
3071,1536,6.7,600,IMDb,tt1865648,2026-11-30
3073,1537,6.8,607,IMDb,tt1865653,2026-11-30
3075,1538,7.2,601,IMDb,tt1865656,2026-11-30
3077,1539,6.9,597,IMDb,tt1865652,2026-11-30
3079,1540,7.3,606,IMDb,tt1865649,2026-11-30
3081,1541,7.4,611,IMDb,tt1865651,2026-11-30
3083,1542,6.7,567,IMDb,tt1865654,2026-11-30
3085,1543,6.6,569,IMDb,tt1865650,2026-11-30
3087,1544,7.1,587,IMDb,tt1866375,2026-11-30
3089,1545,6.8,585,IMDb,tt2127493,2026-11-30
3091,1546,6.7,576,IMDb,tt2127501,2026-11-30
3093,1547,6.8,578,IMDb,tt2127507,2026-11-30
3095,1548,6.8,571,IMDb,tt2127504,2026-11-30
3097,1549,7.2,579,IMDb,tt2127513,2026-11-30
3099,1550,6.8,571,IMDb,tt2127505,2026-11-30
3101,1551,6.4,562,IMDb,tt2127508,2026-11-30
3103,1552,6.8,571,IMDb,tt2127497,2026-11-30
3105,1553,6.7,568,IMDb,tt2127498,2026-11-30
3107,1554,6.7,569,IMDb,tt2127506,2026-11-30
3109,1555,6.6,563,IMDb,tt2127511,2026-11-30
3111,1556,6.6,563,IMDb,tt2127496,2026-11-30
3113,1557,7.2,591,IMDb,tt2127494,2026-11-30
3115,1558,6.7,559,IMDb,tt2127503,2026-11-30
3117,1559,6.4,557,IMDb,tt2127492,2026-11-30
3119,1560,6.7,568,IMDb,tt2127500,2026-11-30
3121,1561,6.0,565,IMDb,tt2127512,2026-11-30
3123,1562,5.7,576,IMDb,tt2127490,2026-11-30
3125,1563,5.5,576,IMDb,tt2127509,2026-11-30
3127,1564,5.5,573,IMDb,tt2127510,2026-11-30
3129,1565,6.2,569,IMDb,tt2127495,2026-11-30
3131,1566,5.4,573,IMDb,tt2127514,2026-11-30
3133,1567,5.5,575,IMDb,tt2127502,2026-11-30
3135,1568,6.0,576,IMDb,tt2299530,2026-11-30
3137,1569,5.5,579,IMDb,tt2127491,2026-11-30
3139,1570,5.6,587,IMDb,tt2127499,2026-11-30
3141,1571,6.8,1081,IMDb,tt1868265,2026-11-30
3143,1572,8.0,1521,IMDb,tt1883484,2026-11-30
3145,1573,8.2,1536,IMDb,tt1883485,2026-11-30
3147,1574,8.6,1625,IMDb,tt2372188,2026-11-30
3149,1575,9.4,2925,IMDb,tt2378648,2026-11-30
3151,1576,9.7,7309,IMDb,tt2378650,2026-11-30
3153,1577,9.4,3204,IMDb,tt2378654,2026-11-30
3155,1578,8.2,1463,IMDb,tt2378660,2026-11-30
3157,1579,7.9,1361,IMDb,tt2378664,2026-11-30
3159,1580,8.3,1443,IMDb,tt2378666,2026-11-30
3161,1581,7.7,1183,IMDb,tt2378724,2026-11-30
3163,1582,8.1,1325,IMDb,tt2378762,2026-11-30
3165,1583,8.8,1691,IMDb,tt2378764,2026-11-30
3167,1584,8.4,1477,IMDb,tt2378770,2026-11-30
3169,1585,8.0,1350,IMDb,tt2378772,2026-11-30
3171,1586,8.3,1427,IMDb,tt2378774,2026-11-30
3173,1587,7.9,1249,IMDb,tt2378778,2026-11-30
3175,1588,8.6,1585,IMDb,tt2378786,2026-11-30
3177,1589,7.4,1087,IMDb,tt2378790,2026-11-30
3179,1590,7.7,1099,IMDb,tt2714404,2026-11-30
3181,1591,7.6,1090,IMDb,tt1894675,2026-11-30
3183,1592,5.1,800,IMDb,tt1972899,2026-11-30
3185,1593,7.5,1068,IMDb,tt2763290,2026-11-30
3187,1594,7.9,1156,IMDb,tt2776432,2026-11-30
3189,1595,7.8,1136,IMDb,tt2776434,2026-11-30
3191,1596,8.6,1593,IMDb,tt1880469,2026-11-30
3193,1597,8.9,1959,IMDb,tt1975375,2026-11-30
3195,1598,9.6,3531,IMDb,tt2716954,2026-11-30
3197,1599,9.5,3126,IMDb,tt2716898,2026-11-30
3199,1600,6.7,1268,IMDb,tt2716938,2026-11-30
3201,1601,7.9,1288,IMDb,tt2849048,2026-11-30
3203,1602,8.5,1540,IMDb,tt2880210,2026-11-30
3205,1603,5.3,709,IMDb,tt2919282,2026-11-30
3207,1604,5.8,669,IMDb,tt2716936,2026-11-30
3209,1605,8.8,1694,IMDb,tt2023895,2026-11-30
3211,1606,8.6,1601,IMDb,tt2716902,2026-11-30
3213,1607,7.7,1172,IMDb,tt2986270,2026-11-30
3215,1608,5.7,689,IMDb,tt3001542,2026-11-30
3217,1609,5.3,685,IMDb,tt2716920,2026-11-30
3219,1610,5.8,693,IMDb,tt2716940,2026-11-30
3221,1611,7.2,1063,IMDb,tt2716930,2026-11-30
3223,1612,9.4,2737,IMDb,tt1921322,2026-11-30
3225,1613,9.6,3652,IMDb,tt1878038,2026-11-30
3227,1614,9.7,6229,IMDb,tt1849264,2026-11-30
3229,1615,8.3,1554,IMDb,tt1857989,2026-11-30
3231,1616,4.9,695,IMDb,tt3054562,2026-11-30
3233,1617,5.5,628,IMDb,tt3054558,2026-11-30
3235,1618,5.6,629,IMDb,tt3054544,2026-11-30
3237,1619,5.1,644,IMDb,tt1926428,2026-11-30
3239,1620,5.6,625,IMDb,tt3054568,2026-11-30
3241,1621,5.6,546,IMDb,tt3054570,2026-11-30
3243,1622,6.8,660,IMDb,tt1951650,2026-11-30
3245,1623,6.8,622,IMDb,tt1958189,2026-11-30
3247,1624,6.8,591,IMDb,tt1958188,2026-11-30
3249,1625,6.3,574,IMDb,tt1958187,2026-11-30
3251,1626,6.3,578,IMDb,tt1958190,2026-11-30
3253,1627,6.6,565,IMDb,tt1951644,2026-11-30
3255,1628,6.5,560,IMDb,tt1951646,2026-11-30
3257,1629,6.8,574,IMDb,tt1951647,2026-11-30
3259,1630,6.6,557,IMDb,tt1989752,2026-11-30
3261,1631,6.8,574,IMDb,tt1989756,2026-11-30
3263,1632,6.9,576,IMDb,tt1989754,2026-11-30
3265,1633,7.0,574,IMDb,tt1989751,2026-11-30
3267,1634,6.9,572,IMDb,tt1989755,2026-11-30
3269,1635,6.5,553,IMDb,tt1989753,2026-11-30
3271,1636,6.8,560,IMDb,tt2048030,2026-11-30
3273,1637,6.6,553,IMDb,tt2054910,2026-11-30
3275,1638,6.9,571,IMDb,tt2098031,2026-11-30
3277,1639,7.1,571,IMDb,tt3403382,2026-11-30
3279,1640,6.8,556,IMDb,tt3403394,2026-11-30
3281,1641,6.5,548,IMDb,tt3403400,2026-11-30
3283,1642,6.6,545,IMDb,tt3403398,2026-11-30
3285,1643,6.4,548,IMDb,tt3403408,2026-11-30
3287,1644,6.7,558,IMDb,tt3403410,2026-11-30
3289,1645,7.2,595,IMDb,tt3403414,2026-11-30
3291,1646,7.4,663,IMDb,tt3403416,2026-11-30
3293,1647,8.8,1724,IMDb,tt3403418,2026-11-30
3295,1648,7.2,1177,IMDb,tt2716916,2026-11-30
3297,1649,7.4,1103,IMDb,tt3403468,2026-11-30
3299,1650,7.4,1095,IMDb,tt3403478,2026-11-30
3301,1651,7.3,1078,IMDb,tt3403486,2026-11-30
3303,1652,7.3,1066,IMDb,tt3403492,2026-11-30
3305,1653,7.0,1091,IMDb,tt3403496,2026-11-30
3307,1654,7.2,1050,IMDb,tt3403504,2026-11-30
3309,1655,7.1,1043,IMDb,tt3403506,2026-11-30
3311,1656,7.2,1042,IMDb,tt3403510,2026-11-30
3313,1657,7.3,1061,IMDb,tt2716892,2026-11-30
3315,1658,7.7,1070,IMDb,tt3403516,2026-11-30
3317,1659,7.4,1047,IMDb,tt3403524,2026-11-30
3319,1660,5.7,770,IMDb,tt3403540,2026-11-30
3321,1661,7.7,1154,IMDb,tt3403542,2026-11-30
3323,1662,7.5,1104,IMDb,tt3403544,2026-11-30
3325,1663,8.6,1577,IMDb,tt3403548,2026-11-30
3327,1664,7.9,1184,IMDb,tt3403614,2026-11-30
3329,1665,8.4,1412,IMDb,tt2243767,2026-11-30
3331,1666,9.3,2292,IMDb,tt3403554,2026-11-30
3333,1667,8.3,1348,IMDb,tt2342519,2026-11-30
3335,1668,8.1,1399,IMDb,tt3403552,2026-11-30
3337,1669,7.7,1199,IMDb,tt2342517,2026-11-30
3339,1670,8.7,1702,IMDb,tt3403556,2026-11-30
3341,1671,9.2,2679,IMDb,tt2342515,2026-11-30
3343,1672,7.3,1164,IMDb,tt0845124,2026-11-30
3345,1673,7.8,1099,IMDb,tt0845125,2026-11-30
3347,1674,7.7,1070,IMDb,tt0845127,2026-11-30
3349,1675,8.1,1095,IMDb,tt0843686,2026-11-30
3351,1676,8.2,1087,IMDb,tt0847643,2026-11-30
3353,1677,7.5,1021,IMDb,tt0847644,2026-11-30
3355,1678,7.2,1048,IMDb,tt0847637,2026-11-30
3357,1679,7.3,1031,IMDb,tt0847635,2026-11-30
3359,1680,7.1,1028,IMDb,tt0847641,2026-11-30
3361,1681,7.0,1000,IMDb,tt0847636,2026-11-30
3363,1682,7.2,1005,IMDb,tt0847640,2026-11-30
3365,1683,6.9,972,IMDb,tt0847639,2026-11-30
3367,1684,6.9,971,IMDb,tt0847638,2026-11-30
3369,1685,6.9,977,IMDb,tt0847642,2026-11-30
3371,1686,6.7,964,IMDb,tt0849913,2026-11-30
3373,1687,6.6,956,IMDb,tt0849914,2026-11-30
3375,1688,7.2,966,IMDb,tt0849917,2026-11-30
3377,1689,7.5,973,IMDb,tt0849915,2026-11-30
3379,1690,7.4,965,IMDb,tt0849912,2026-11-30
3381,1691,7.6,960,IMDb,tt0849916,2026-11-30
3383,1692,7.5,954,IMDb,tt0852448,2026-11-30
3385,1693,7.6,960,IMDb,tt0851653,2026-11-30
3387,1694,8.0,974,IMDb,tt0851659,2026-11-30
3389,1695,8.2,984,IMDb,tt0851643,2026-11-30
3391,1696,8.1,974,IMDb,tt0851652,2026-11-30
3393,1697,7.4,942,IMDb,tt0851657,2026-11-30
3395,1698,8.2,969,IMDb,tt0851646,2026-11-30
3397,1699,8.7,1095,IMDb,tt0851656,2026-11-30
3399,1700,8.3,998,IMDb,tt0851658,2026-11-30
3401,1701,8.3,1062,IMDb,tt0851637,2026-11-30
3403,1702,8.6,1103,IMDb,tt0851647,2026-11-30
3405,1703,8.1,956,IMDb,tt0851640,2026-11-30
3407,1704,8.0,944,IMDb,tt0851641,2026-11-30
3409,1705,8.2,958,IMDb,tt0851644,2026-11-30
3411,1706,8.3,941,IMDb,tt0847263,2026-11-30
3413,1707,7.6,920,IMDb,tt0852449,2026-11-30
3415,1708,7.3,901,IMDb,tt0851655,2026-11-30
3417,1709,7.0,903,IMDb,tt0852450,2026-11-30
3419,1710,6.8,887,IMDb,tt0851642,2026-11-30
3421,1711,6.7,877,IMDb,tt0851649,2026-11-30
3423,1712,6.9,881,IMDb,tt0851654,2026-11-30
3425,1713,7.2,890,IMDb,tt0851648,2026-11-30
3427,1714,7.0,872,IMDb,tt0852447,2026-11-30
3429,1715,7.5,924,IMDb,tt0854746,2026-11-30
3431,1716,7.9,918,IMDb,tt0854748,2026-11-30
3433,1717,7.6,919,IMDb,tt0855021,2026-11-30
3435,1718,7.8,917,IMDb,tt0855017,2026-11-30
3437,1719,7.9,953,IMDb,tt0855019,2026-11-30
3439,1720,7.9,956,IMDb,tt0855018,2026-11-30
3441,1721,7.6,898,IMDb,tt0854757,2026-11-30
3443,1722,7.8,910,IMDb,tt0855044,2026-11-30
3445,1723,8.0,914,IMDb,tt0854754,2026-11-30
3447,1724,7.9,1028,IMDb,tt0855020,2026-11-30
3449,1725,7.8,892,IMDb,tt0854755,2026-11-30
3451,1726,7.7,888,IMDb,tt0854749,2026-11-30
3453,1727,7.9,895,IMDb,tt0854753,2026-11-30
3455,1728,8.0,909,IMDb,tt0856568,2026-11-30
3457,1729,7.7,863,IMDb,tt0856563,2026-11-30
3459,1730,7.0,866,IMDb,tt0856843,2026-11-30
3461,1731,6.9,863,IMDb,tt0856564,2026-11-30
3463,1732,7.7,871,IMDb,tt0856572,2026-11-30
3465,1733,7.7,865,IMDb,tt0856567,2026-11-30
3467,1734,7.7,882,IMDb,tt0856842,2026-11-30
3469,1735,7.9,918,IMDb,tt0856566,2026-11-30
3471,1736,8.0,890,IMDb,tt0856561,2026-11-30
3473,1737,8.4,927,IMDb,tt0856569,2026-11-30
3475,1738,8.0,906,IMDb,tt0856571,2026-11-30
3477,1739,7.8,873,IMDb,tt0856562,2026-11-30
3479,1740,7.9,870,IMDb,tt0856844,2026-11-30
3481,1741,7.9,869,IMDb,tt0856845,2026-11-30
3483,1742,7.6,855,IMDb,tt0857807,2026-11-30
3485,1743,7.6,867,IMDb,tt0857799,2026-11-30
3487,1744,8.1,895,IMDb,tt0857802,2026-11-30
3489,1745,7.8,876,IMDb,tt0857801,2026-11-30
3491,1746,7.7,869,IMDb,tt0857804,2026-11-30
3493,1747,8.0,875,IMDb,tt0857805,2026-11-30
3495,1748,7.9,873,IMDb,tt0857806,2026-11-30
3497,1749,8.0,914,IMDb,tt0857800,2026-11-30
3499,1750,8.0,872,IMDb,tt0857803,2026-11-30
3501,1751,7.9,873,IMDb,tt0857798,2026-11-30
3503,1752,8.0,885,IMDb,tt0868029,2026-11-30
3505,1753,7.9,883,IMDb,tt0868034,2026-11-30
3507,1754,8.0,883,IMDb,tt0868019,2026-11-30
3509,1755,7.8,877,IMDb,tt0868021,2026-11-30
3511,1756,7.9,886,IMDb,tt0868022,2026-11-30
3513,1757,8.4,957,IMDb,tt0868020,2026-11-30
3515,1758,7.8,887,IMDb,tt0868032,2026-11-30
3517,1759,7.8,883,IMDb,tt0868033,2026-11-30
3519,1760,7.6,881,IMDb,tt0868023,2026-11-30
3521,1761,7.6,878,IMDb,tt0868024,2026-11-30
3523,1762,7.7,882,IMDb,tt0868027,2026-11-30
3525,1763,7.8,877,IMDb,tt0868017,2026-11-30
3527,1764,7.6,879,IMDb,tt0868028,2026-11-30
3529,1765,8.0,885,IMDb,tt0868035,2026-11-30
3531,1766,8.9,1227,IMDb,tt0868031,2026-11-30
3533,1767,8.8,1171,IMDb,tt0868025,2026-11-30
3535,1768,8.2,926,IMDb,tt0868018,2026-11-30
3537,1769,8.0,892,IMDb,tt0868026,2026-11-30
3539,1770,7.9,887,IMDb,tt0868030,2026-11-30
3541,1771,7.8,874,IMDb,tt0976418,2026-11-30
3543,1772,8.1,890,IMDb,tt0976417,2026-11-30
3545,1773,7.7,867,IMDb,tt0976416,2026-11-30
3547,1774,8.0,885,IMDb,tt1161209,2026-11-30
3549,1775,8.2,891,IMDb,tt1161210,2026-11-30
3551,1776,7.6,915,IMDb,tt1161212,2026-11-30
3553,1777,7.7,872,IMDb,tt1161211,2026-11-30
3555,1778,7.9,866,IMDb,tt1161213,2026-11-30
3557,1779,7.0,831,IMDb,tt1161208,2026-11-30
3559,1780,7.1,820,IMDb,tt1237121,2026-11-30
3561,1781,6.9,818,IMDb,tt1237120,2026-11-30
3563,1782,7.0,821,IMDb,tt1237119,2026-11-30
3565,1783,7.0,815,IMDb,tt1237124,2026-11-30
3567,1784,7.0,809,IMDb,tt1237122,2026-11-30
3569,1785,6.9,798,IMDb,tt1237123,2026-11-30
3571,1786,6.9,810,IMDb,tt1342686,2026-11-30
3573,1787,7.1,799,IMDb,tt1342685,2026-11-30
3575,1788,6.6,799,IMDb,tt1342687,2026-11-30
3577,1789,7.7,853,IMDb,tt1371841,2026-11-30
3579,1790,8.1,856,IMDb,tt1371826,2026-11-30
3581,1791,8.7,974,IMDb,tt1371814,2026-11-30
3583,1792,8.4,886,IMDb,tt1371822,2026-11-30
3585,1793,8.4,880,IMDb,tt1371832,2026-11-30
3587,1794,7.6,817,IMDb,tt1371819,2026-11-30
3589,1795,7.4,803,IMDb,tt1371853,2026-11-30
3591,1796,7.2,809,IMDb,tt1371831,2026-11-30
3593,1797,7.9,839,IMDb,tt1371871,2026-11-30
3595,1798,7.8,826,IMDb,tt1371846,2026-11-30
3597,1799,7.8,847,IMDb,tt1371803,2026-11-30
3599,1800,8.2,831,IMDb,tt1371854,2026-11-30
3601,1801,8.2,822,IMDb,tt1371860,2026-11-30
3603,1802,7.9,805,IMDb,tt1371795,2026-11-30
3605,1803,7.6,803,IMDb,tt1371858,2026-11-30
3607,1804,7.5,801,IMDb,tt1371833,2026-11-30
3609,1805,7.5,829,IMDb,tt1371865,2026-11-30
3611,1806,7.7,799,IMDb,tt1371834,2026-11-30
3613,1807,7.5,802,IMDb,tt1371829,2026-11-30
3615,1808,7.2,800,IMDb,tt1371837,2026-11-30
3617,1809,7.0,821,IMDb,tt1371842,2026-11-30
3619,1810,7.3,804,IMDb,tt1371800,2026-11-30
3621,1811,7.5,800,IMDb,tt1371847,2026-11-30
3623,1812,7.5,822,IMDb,tt1371798,2026-11-30
3625,1813,7.7,798,IMDb,tt1371855,2026-11-30
3627,1814,7.9,801,IMDb,tt1371823,2026-11-30
3629,1815,7.5,788,IMDb,tt1371805,2026-11-30
3631,1816,7.5,785,IMDb,tt1371859,2026-11-30
3633,1817,7.2,785,IMDb,tt1371817,2026-11-30
3635,1818,7.7,800,IMDb,tt1371828,2026-11-30
3637,1819,7.9,800,IMDb,tt1371835,2026-11-30
3639,1820,7.8,808,IMDb,tt1371804,2026-11-30
3641,1821,7.7,799,IMDb,tt1371836,2026-11-30
3643,1822,7.6,788,IMDb,tt1371867,2026-11-30
3645,1823,7.8,790,IMDb,tt1371864,2026-11-30
3647,1824,7.9,808,IMDb,tt1371868,2026-11-30
3649,1825,7.5,790,IMDb,tt1371796,2026-11-30
3651,1826,7.7,788,IMDb,tt1371861,2026-11-30
3653,1827,7.6,786,IMDb,tt1371824,2026-11-30
3655,1828,7.7,790,IMDb,tt1371792,2026-11-30
3657,1829,7.5,809,IMDb,tt1371830,2026-11-30
3659,1830,7.7,813,IMDb,tt1371810,2026-11-30
3661,1831,7.7,824,IMDb,tt1371799,2026-11-30
3663,1832,7.1,831,IMDb,tt1371797,2026-11-30
3665,1833,7.5,830,IMDb,tt1371840,2026-11-30
3667,1834,7.2,823,IMDb,tt1371869,2026-11-30
3669,1835,7.2,819,IMDb,tt1371870,2026-11-30
3671,1836,7.4,828,IMDb,tt1371809,2026-11-30
3673,1837,7.1,824,IMDb,tt1371856,2026-11-30
3675,1838,6.9,794,IMDb,tt1371802,2026-11-30
3677,1839,7.3,810,IMDb,tt1371818,2026-11-30
3679,1840,7.5,802,IMDb,tt1371839,2026-11-30
3681,1841,6.8,802,IMDb,tt1371850,2026-11-30
3683,1842,7.0,788,IMDb,tt1371852,2026-11-30
3685,1843,6.9,815,IMDb,tt1371813,2026-11-30
3687,1844,7.2,795,IMDb,tt1371811,2026-11-30
3689,1845,6.9,791,IMDb,tt1371820,2026-11-30
3691,1846,6.9,820,IMDb,tt1371857,2026-11-30
3693,1847,6.7,809,IMDb,tt1371851,2026-11-30
3695,1848,7.6,844,IMDb,tt1371862,2026-11-30
3697,1849,7.8,824,IMDb,tt1371808,2026-11-30
3699,1850,7.8,847,IMDb,tt1371821,2026-11-30
3701,1851,7.6,826,IMDb,tt1371848,2026-11-30
3703,1852,7.5,827,IMDb,tt1371838,2026-11-30
3705,1853,7.3,829,IMDb,tt1371816,2026-11-30
3707,1854,7.9,821,IMDb,tt1371844,2026-11-30
3709,1855,8.1,852,IMDb,tt1371863,2026-11-30
3711,1856,8.2,860,IMDb,tt1371845,2026-11-30
3713,1857,8.1,823,IMDb,tt1371806,2026-11-30
3715,1858,8.1,812,IMDb,tt1371807,2026-11-30
3717,1859,8.3,843,IMDb,tt1371801,2026-11-30
3719,1860,7.4,812,IMDb,tt1371794,2026-11-30
3721,1861,7.1,815,IMDb,tt1371815,2026-11-30
3723,1862,7.8,835,IMDb,tt1371849,2026-11-30
3725,1863,7.9,807,IMDb,tt1371825,2026-11-30
3727,1864,7.6,794,IMDb,tt1371793,2026-11-30
3729,1865,8.1,833,IMDb,tt1371812,2026-11-30
3731,1866,7.6,808,IMDb,tt1371843,2026-11-30
3733,1867,7.3,769,IMDb,tt1371827,2026-11-30
3735,1868,7.3,788,IMDb,tt1371872,2026-11-30
3737,1869,7.4,765,IMDb,tt1371791,2026-11-30
3739,1870,7.8,792,IMDb,tt1371866,2026-11-30
3741,1871,7.3,794,IMDb,tt1376544,2026-11-30
3743,1872,7.0,787,IMDb,tt1376558,2026-11-30
3745,1873,6.5,774,IMDb,tt1376536,2026-11-30
3747,1874,6.8,772,IMDb,tt1376537,2026-11-30
3749,1875,6.6,776,IMDb,tt1376763,2026-11-30
3751,1876,7.0,778,IMDb,tt1376757,2026-11-30
3753,1877,7.2,781,IMDb,tt1376755,2026-11-30
3755,1878,7.4,767,IMDb,tt1376567,2026-11-30
3757,1879,7.7,776,IMDb,tt1376773,2026-11-30
3759,1880,7.4,772,IMDb,tt1376570,2026-11-30
3761,1881,7.1,767,IMDb,tt1376548,2026-11-30
3763,1882,7.3,770,IMDb,tt1376759,2026-11-30
3765,1883,7.3,769,IMDb,tt1376766,2026-11-30
3767,1884,7.2,775,IMDb,tt1376549,2026-11-30
3769,1885,7.3,768,IMDb,tt1376532,2026-11-30
3771,1886,7.5,771,IMDb,tt1376568,2026-11-30
3773,1887,7.5,804,IMDb,tt1376561,2026-11-30
3775,1888,7.8,790,IMDb,tt1376519,2026-11-30
3777,1889,7.3,773,IMDb,tt1376754,2026-11-30
3779,1890,7.7,779,IMDb,tt1376756,2026-11-30
3781,1891,7.7,784,IMDb,tt1376560,2026-11-30
3783,1892,7.7,783,IMDb,tt1376745,2026-11-30
3785,1893,7.7,795,IMDb,tt1376563,2026-11-30
3787,1894,7.6,789,IMDb,tt1376539,2026-11-30
3789,1895,7.1,784,IMDb,tt1376553,2026-11-30
3791,1896,7.3,782,IMDb,tt1376555,2026-11-30
3793,1897,7.3,782,IMDb,tt1376750,2026-11-30
3795,1898,7.5,785,IMDb,tt1376521,2026-11-30
3797,1899,8.0,798,IMDb,tt1376565,2026-11-30
3799,1900,8.0,807,IMDb,tt1376557,2026-11-30
3801,1901,8.0,805,IMDb,tt1376760,2026-11-30
3803,1902,7.9,796,IMDb,tt1376768,2026-11-30
3805,1903,7.7,776,IMDb,tt1376543,2026-11-30
3807,1904,7.7,774,IMDb,tt1376518,2026-11-30
3809,1905,7.6,775,IMDb,tt1376528,2026-11-30
3811,1906,7.8,792,IMDb,tt1376540,2026-11-30
3813,1907,7.9,794,IMDb,tt1376520,2026-11-30
3815,1908,9.2,1350,IMDb,tt1376533,2026-11-30
3817,1909,7.4,790,IMDb,tt1376767,2026-11-30
3819,1910,7.1,786,IMDb,tt1376562,2026-11-30
3821,1911,7.0,796,IMDb,tt1376531,2026-11-30
3823,1912,7.1,776,IMDb,tt1376541,2026-11-30
3825,1913,7.2,785,IMDb,tt1376535,2026-11-30
3827,1914,7.1,795,IMDb,tt1376559,2026-11-30
3829,1915,7.2,777,IMDb,tt1376774,2026-11-30
3831,1916,8.0,803,IMDb,tt1376524,2026-11-30
3833,1917,7.8,785,IMDb,tt1376749,2026-11-30
3835,1918,7.0,798,IMDb,tt1376523,2026-11-30
3837,1919,7.3,790,IMDb,tt1376554,2026-11-30
3839,1920,7.2,776,IMDb,tt1376776,2026-11-30
3841,1921,7.2,767,IMDb,tt1376770,2026-11-30
3843,1922,7.0,777,IMDb,tt1376746,2026-11-30
3845,1923,7.2,779,IMDb,tt1376764,2026-11-30
3847,1924,7.6,783,IMDb,tt1376545,2026-11-30
3849,1925,7.8,783,IMDb,tt1376552,2026-11-30
3851,1926,7.9,788,IMDb,tt1376514,2026-11-30
3853,1927,7.5,786,IMDb,tt1376530,2026-11-30
3855,1928,7.2,787,IMDb,tt1376769,2026-11-30
3857,1929,7.0,795,IMDb,tt1376522,2026-11-30
3859,1930,7.1,789,IMDb,tt1376747,2026-11-30
3861,1931,7.2,793,IMDb,tt1376752,2026-11-30
3863,1932,7.0,803,IMDb,tt1376525,2026-11-30
3865,1933,7.2,798,IMDb,tt1376517,2026-11-30
3867,1934,7.5,796,IMDb,tt1376526,2026-11-30
3869,1935,7.4,790,IMDb,tt1376546,2026-11-30
3871,1936,7.3,786,IMDb,tt1376748,2026-11-30
3873,1937,7.6,787,IMDb,tt1376534,2026-11-30
3875,1938,7.5,797,IMDb,tt1376778,2026-11-30
3877,1939,7.3,805,IMDb,tt1376547,2026-11-30
3879,1940,7.3,813,IMDb,tt1376566,2026-11-30
3881,1941,7.2,806,IMDb,tt1376513,2026-11-30
3883,1942,6.9,816,IMDb,tt1376556,2026-11-30
3885,1943,6.9,814,IMDb,tt1376772,2026-11-30
3887,1944,6.7,797,IMDb,tt1376775,2026-11-30
3889,1945,6.7,787,IMDb,tt1376538,2026-11-30
3891,1946,7.0,793,IMDb,tt1376516,2026-11-30
3893,1947,7.1,793,IMDb,tt1376777,2026-11-30
3895,1948,7.7,782,IMDb,tt1376529,2026-11-30
3897,1949,7.3,792,IMDb,tt1376527,2026-11-30
3899,1950,7.7,807,IMDb,tt1376761,2026-11-30
3901,1951,8.2,815,IMDb,tt1376771,2026-11-30
3903,1952,7.9,788,IMDb,tt1376551,2026-11-30
3905,1953,7.7,782,IMDb,tt1376751,2026-11-30
3907,1954,7.7,782,IMDb,tt1376564,2026-11-30
3909,1955,7.8,792,IMDb,tt1376515,2026-11-30
3911,1956,8.0,803,IMDb,tt1376765,2026-11-30
3913,1957,8.4,841,IMDb,tt1376762,2026-11-30
3915,1958,7.6,793,IMDb,tt1376550,2026-11-30
3917,1959,7.0,788,IMDb,tt1376569,2026-11-30
3919,1960,7.1,781,IMDb,tt1376542,2026-11-30
3921,1961,6.9,779,IMDb,tt1376758,2026-11-30
3923,1962,7.0,813,IMDb,tt1376753,2026-11-30
3925,1963,7.5,4606,IMDb,tt2103560,2026-11-30
3927,1964,7.6,3835,IMDb,tt2103563,2026-11-30
3929,1965,7.5,3645,IMDb,tt2103562,2026-11-30
3931,1966,7.8,3588,IMDb,tt2103561,2026-11-30
3933,1967,8.0,3601,IMDb,tt2108770,2026-11-30
3935,1968,7.2,3401,IMDb,tt2108769,2026-11-30
3937,1969,8.1,3540,IMDb,tt2112540,2026-11-30
3939,1970,7.5,3254,IMDb,tt2118257,2026-11-30
3941,1971,8.1,3394,IMDb,tt2127859,2026-11-30
3943,1972,7.7,3283,IMDb,tt2130736,2026-11-30
3945,1973,8.4,3640,IMDb,tt2135334,2026-11-30
3947,1974,7.6,3190,IMDb,tt2144725,2026-11-30
3949,1975,4.0,3013,IMDb,tt2203788,2026-11-30
3951,1976,7.3,3117,IMDb,tt2203792,2026-11-30
3953,1977,7.8,3112,IMDb,tt2203798,2026-11-30
3955,1978,8.7,3676,IMDb,tt2352006,2026-11-30
3957,1979,7.7,3051,IMDb,tt2352008,2026-11-30
3959,1980,7.8,3064,IMDb,tt2352012,2026-11-30
3961,1981,8.7,3655,IMDb,tt2352014,2026-11-30
3963,1982,8.9,4099,IMDb,tt2352016,2026-11-30
3965,1983,7.7,3000,IMDb,tt2352020,2026-11-30
3967,1984,7.4,2962,IMDb,tt2439680,2026-11-30
3969,1985,7.8,3051,IMDb,tt2439682,2026-11-30
3971,1986,8.1,3137,IMDb,tt2439684,2026-11-30
3973,1987,7.7,2947,IMDb,tt2506420,2026-11-30
3975,1988,4.0,2604,IMDb,tt2506422,2026-11-30
3977,1989,8.0,2939,IMDb,tt2506424,2026-11-30
3979,1990,7.8,2924,IMDb,tt2506428,2026-11-30
3981,1991,7.7,2850,IMDb,tt2506430,2026-11-30
3983,1992,7.8,2852,IMDb,tt2506432,2026-11-30
3985,1993,8.1,2971,IMDb,tt2677550,2026-11-30
3987,1994,8.7,3438,IMDb,tt2677554,2026-11-30
3989,1995,8.0,2909,IMDb,tt2677558,2026-11-30
3991,1996,8.4,2968,IMDb,tt2677562,2026-11-30
3993,1997,9.3,4616,IMDb,tt2677566,2026-11-30
3995,1998,9.0,4112,IMDb,tt2677570,2026-11-30
3997,1999,7.9,2954,IMDb,tt2856262,2026-11-30
3999,2000,7.5,2765,IMDb,tt2856270,2026-11-30
4001,2001,7.5,2775,IMDb,tt3068244,2026-11-30
4003,2002,7.6,2780,IMDb,tt3068264,2026-11-30
4005,2003,7.8,2815,IMDb,tt3068248,2026-11-30
4007,2004,7.7,2836,IMDb,tt3068236,2026-11-30
4009,2005,8.6,3194,IMDb,tt3068282,2026-11-30
4011,2006,9.1,4006,IMDb,tt3344590,2026-11-30
4013,2007,8.6,3107,IMDb,tt3344592,2026-11-30
4015,2008,8.0,2852,IMDb,tt3344598,2026-11-30
4017,2009,9.7,8879,IMDb,tt2414266,2026-11-30
4019,2010,7.2,2795,IMDb,tt2414252,2026-11-30
4021,2011,8.6,3117,IMDb,tt2414256,2026-11-30
4023,2012,8.5,3019,IMDb,tt2859310,2026-11-30
4025,2013,9.5,7253,IMDb,tt3055130,2026-11-30
4027,2014,9.4,5663,IMDb,tt3055128,2026-11-30
4029,2015,8.4,3080,IMDb,tt3055136,2026-11-30
4031,2016,8.2,2782,IMDb,tt3055138,2026-11-30
4033,2017,7.9,2737,IMDb,tt3055144,2026-11-30
4035,2018,8.3,2793,IMDb,tt3055146,2026-11-30
4037,2019,8.9,3279,IMDb,tt3055150,2026-11-30
4039,2020,9.1,3958,IMDb,tt3055152,2026-11-30
4041,2021,7.6,2549,IMDb,tt3055154,2026-11-30
4043,2022,7.6,2511,IMDb,tt3055158,2026-11-30
4045,2023,7.4,2517,IMDb,tt3055160,2026-11-30
4047,2024,7.4,2463,IMDb,tt3055162,2026-11-30
4049,2025,7.9,2544,IMDb,tt3055164,2026-11-30
4051,2026,7.5,2445,IMDb,tt3055166,2026-11-30
4053,2027,7.5,2430,IMDb,tt3055170,2026-11-30
4055,2028,7.4,2413,IMDb,tt3055178,2026-11-30
4057,2029,7.2,2432,IMDb,tt3055180,2026-11-30
4059,2030,7.9,2561,IMDb,tt3055174,2026-11-30
4061,2031,8.5,2830,IMDb,tt3055184,2026-11-30
4063,2032,9.1,3993,IMDb,tt3055176,2026-11-30
4065,2033,9.0,3531,IMDb,tt3055182,2026-11-30
4067,2034,7.3,2416,IMDb,tt3055186,2026-11-30
4069,2035,8.3,2595,IMDb,tt3055190,2026-11-30
4071,2036,8.9,3257,IMDb,tt3055194,2026-11-30
4073,2037,8.3,2571,IMDb,tt3055192,2026-11-30
4075,2038,7.5,2509,IMDb,tt2919438,2026-11-30
4077,2039,7.4,2432,IMDb,tt3055198,2026-11-30
4079,2040,7.2,2450,IMDb,tt3055200,2026-11-30
4081,2041,7.3,2397,IMDb,tt3055204,2026-11-30
4083,2042,8.4,2810,IMDb,tt3055202,2026-11-30
4085,2043,7.7,2412,IMDb,tt3055208,2026-11-30
4087,2044,8.3,2589,IMDb,tt3055210,2026-11-30
4089,2045,8.3,2514,IMDb,tt3055212,2026-11-30
4091,2046,8.3,2617,IMDb,tt3055214,2026-11-30
4093,2047,9.4,5750,IMDb,tt3055216,2026-11-30
4095,2048,7.7,2412,IMDb,tt3055218,2026-11-30
4097,2049,7.5,2360,IMDb,tt3055220,2026-11-30
4099,2050,7.6,2350,IMDb,tt3059298,2026-11-30
4101,2051,7.8,2354,IMDb,tt3099296,2026-11-30
4103,2052,7.6,2408,IMDb,tt3099302,2026-11-30
4105,2053,8.8,3179,IMDb,tt3119282,2026-11-30
4107,2054,7.8,2432,IMDb,tt3119286,2026-11-30
4109,2055,7.4,2400,IMDb,tt3119290,2026-11-30
4111,2056,8.3,2762,IMDb,tt3297428,2026-11-30
4113,2057,8.5,2731,IMDb,tt3344610,2026-11-30
4115,2058,8.3,2645,IMDb,tt3344614,2026-11-30
4117,2059,8.9,3442,IMDb,tt3344618,2026-11-30
4119,2060,7.3,2364,IMDb,tt3344628,2026-11-30
4121,2061,7.4,2330,IMDb,tt3344646,2026-11-30
4123,2062,7.8,2424,IMDb,tt3503268,2026-11-30
4125,2063,8.4,2775,IMDb,tt3523100,2026-11-30
4127,2064,7.7,2364,IMDb,tt3523102,2026-11-30
4129,2065,7.9,2406,IMDb,tt3523108,2026-11-30
4131,2066,8.1,2408,IMDb,tt3523110,2026-11-30
4133,2067,8.1,2489,IMDb,tt3523116,2026-11-30
4135,2068,8.3,2626,IMDb,tt3523118,2026-11-30
4137,2069,8.0,2438,IMDb,tt3523122,2026-11-30
4139,2070,9.0,3783,IMDb,tt3523124,2026-11-30
4141,2071,7.7,2333,IMDb,tt3523130,2026-11-30
4143,2072,7.6,2354,IMDb,tt3523136,2026-11-30
4145,2073,9.5,6838,IMDb,tt3523142,2026-11-30
4147,2074,9.5,5220,IMDb,tt3523146,2026-11-30
4149,2075,8.6,2781,IMDb,tt3523148,2026-11-30
4151,2076,8.4,2708,IMDb,tt3523152,2026-11-30
4153,2077,7.8,2564,IMDb,tt3523154,2026-11-30
4155,2078,9.5,6999,IMDb,tt3523158,2026-11-30
4157,2079,8.1,2570,IMDb,tt3533026,2026-11-30
4159,2080,8.6,2714,IMDb,tt3554072,2026-11-30
4161,2081,8.3,2886,IMDb,tt3565926,2026-11-30
4163,2082,8.1,2458,IMDb,tt3585266,2026-11-30
4165,2083,8.2,2485,IMDb,tt3599296,2026-11-30
4167,2084,8.9,3426,IMDb,tt3617832,2026-11-30
4169,2085,7.7,2521,IMDb,tt3627434,2026-11-30
4171,2086,8.4,2646,IMDb,tt3651438,2026-11-30
4173,2087,9.2,4388,IMDb,tt3673596,2026-11-30
4175,2088,9.9,20766,IMDb,tt3673600,2026-11-30
4177,2089,8.9,3124,IMDb,tt3685604,2026-11-30
4179,2090,7.1,2852,IMDb,tt3701846,2026-11-30
4181,2091,8.1,2526,IMDb,tt3716114,2026-11-30
4183,2092,8.9,3655,IMDb,tt3732454,2026-11-30
4185,2093,9.9,22608,IMDb,tt3748420,2026-11-30
4187,2094,7.9,2489,IMDb,tt3760818,2026-11-30
4189,2095,7.9,2458,IMDb,tt3773830,2026-11-30
4191,2096,9.1,4023,IMDb,tt3801282,2026-11-30
4193,2097,9.9,16200,IMDb,tt3827236,2026-11-30
4195,2098,8.9,3351,IMDb,tt3827256,2026-11-30
4197,2099,7.8,2350,IMDb,tt3827264,2026-11-30
4199,2100,8.6,2575,IMDb,tt3874210,2026-11-30
4201,2101,8.3,2473,IMDb,tt3876514,2026-11-30
4203,2102,8.6,2662,IMDb,tt3891730,2026-11-30
4205,2103,8.4,2466,IMDb,tt3908646,2026-11-30
4207,2104,8.1,2320,IMDb,tt3918476,2026-11-30
4209,2105,7.9,2330,IMDb,tt3956482,2026-11-30
4211,2106,7.5,2322,IMDb,tt3972250,2026-11-30
4213,2107,8.8,2858,IMDb,tt3986736,2026-11-30
4215,2108,9.2,3766,IMDb,tt4018496,2026-11-30
4217,2109,8.8,3167,IMDb,tt4026312,2026-11-30
4219,2110,9.4,6026,IMDb,tt4044600,2026-11-30
4221,2111,9.2,60326,IMDb,tt2825724,2026-11-30
4223,2112,8.5,43897,IMDb,tt2844574,2026-11-30
4225,2113,8.1,42167,IMDb,tt2858742,2026-11-30
4227,2114,8.6,39993,IMDb,tt2858740,2026-11-30
4229,2115,9.3,42686,IMDb,tt2879076,2026-11-30
4231,2116,8.9,40020,IMDb,tt2899140,2026-11-30
4233,2117,8.9,39070,IMDb,tt2928458,2026-11-30
4235,2118,9.2,39265,IMDb,tt2928456,2026-11-30
4237,2119,8.8,36806,IMDb,tt2955788,2026-11-30
4239,2120,8.3,36046,IMDb,tt2955786,2026-11-30
4241,2121,8.3,35423,IMDb,tt2990156,2026-11-30
4243,2122,8.3,35000,IMDb,tt3005840,2026-11-30
4245,2123,9.0,36620,IMDb,tt3034014,2026-11-30
4247,2124,8.5,34774,IMDb,tt3038178,2026-11-30
4249,2125,8.1,35936,IMDb,tt3069226,2026-11-30
4251,2126,8.2,34364,IMDb,tt3086098,2026-11-30
4253,2127,9.1,36726,IMDb,tt3104218,2026-11-30
4255,2128,8.9,34678,IMDb,tt3104224,2026-11-30
4257,2129,8.9,35046,IMDb,tt3122060,2026-11-30
4259,2130,9.1,35743,IMDb,tt3134450,2026-11-30
4261,2131,9.6,45303,IMDb,tt3148020,2026-11-30
4263,2132,9.1,36058,IMDb,tt3158344,2026-11-30
4265,2133,9.0,36211,IMDb,tt3174238,2026-11-30
4267,2134,9.2,35906,IMDb,tt3174242,2026-11-30
4269,2135,9.4,40579,IMDb,tt3174248,2026-11-30
4271,2136,9.2,37572,IMDb,tt4228718,2026-11-30
4273,2137,8.5,32672,IMDb,tt6723670,2026-11-30
4275,2138,8.6,32232,IMDb,tt6723672,2026-11-30
4277,2139,9.1,34356,IMDb,tt6723674,2026-11-30
4279,2140,9.1,34788,IMDb,tt6723678,2026-11-30
4281,2141,9.8,78511,IMDb,tt6723680,2026-11-30
4283,2142,9.6,43303,IMDb,tt6723686,2026-11-30
4285,2143,8.4,32067,IMDb,tt6723692,2026-11-30
4287,2144,8.6,32081,IMDb,tt6723698,2026-11-30
4289,2145,9.0,34446,IMDb,tt6723700,2026-11-30
4291,2146,9.6,41174,IMDb,tt6723708,2026-11-30
4293,2147,9.7,58175,IMDb,tt6723710,2026-11-30
4295,2148,8.8,36148,IMDb,tt7029252,2026-11-30
4297,2149,9.2,38667,IMDb,tt8517724,2026-11-30
4299,2150,8.7,33114,IMDb,tt8543946,2026-11-30
4301,2151,8.5,33087,IMDb,tt8543952,2026-11-30
4303,2152,9.0,34700,IMDb,tt8543956,2026-11-30
4305,2153,9.2,36434,IMDb,tt8543958,2026-11-30
4307,2154,9.5,41254,IMDb,tt8733180,2026-11-30
4309,2155,8.9,33885,IMDb,tt8733182,2026-11-30
4311,2156,9.3,35608,IMDb,tt8733184,2026-11-30
4313,2157,9.2,35273,IMDb,tt8733188,2026-11-30
4315,2158,9.1,35538,IMDb,tt8733190,2026-11-30
4317,2159,8.9,35495,IMDb,tt8733192,2026-11-30
4319,2160,9.6,47312,IMDb,tt9038682,2026-11-30
4321,2161,9.6,45762,IMDb,tt9790722,2026-11-30
4323,2162,9.6,47339,IMDb,tt9806162,2026-11-30
4325,2163,9.8,126849,IMDb,tt9898836,2026-11-30
4327,2164,9.8,173702,IMDb,tt9906260,2026-11-30
4329,2165,9.8,101699,IMDb,tt10023374,2026-11-30
4331,2166,9.2,42908,IMDb,tt10023452,2026-11-30
4333,2167,9.8,81091,IMDb,tt10034602,2026-11-30
4335,2168,9.7,54306,IMDb,tt10064964,2026-11-30
4337,2169,9.5,48072,IMDb,tt10064968,2026-11-30
4339,2170,9.2,57523,IMDb,tt10783086,2026-11-30
4341,2171,8.6,51147,IMDb,tt13586908,2026-11-30
4343,2172,9.2,52296,IMDb,tt13611850,2026-11-30
4345,2173,8.9,51487,IMDb,tt13605712,2026-11-30
4347,2174,9.8,109955,IMDb,tt13605714,2026-11-30
4349,2175,9.8,109833,IMDb,tt13819632,2026-11-30
4351,2176,9.8,136440,IMDb,tt13857684,2026-11-30
4353,2177,9.5,60304,IMDb,tt13907662,2026-11-30
4355,2178,8.9,48392,IMDb,tt13971296,2026-11-30
4357,2179,8.5,44345,IMDb,tt13989258,2026-11-30
4359,2180,8.8,42811,IMDb,tt13996128,2026-11-30
4361,2181,8.9,43903,IMDb,tt14026060,2026-11-30
4363,2182,9.6,54751,IMDb,tt14093766,2026-11-30
4365,2183,9.7,60531,IMDb,tt14132418,2026-11-30
4367,2184,9.5,51031,IMDb,tt14134628,2026-11-30
4369,2185,9.4,50299,IMDb,tt14134634,2026-11-30
4371,2186,9.1,59618,IMDb,tt14342824,2026-11-30
4373,2187,9.3,54728,IMDb,tt14551446,2026-11-30
4375,2188,9.8,102350,IMDb,tt17277218,2026-11-30
4377,2189,9.8,111763,IMDb,tt17505964,2026-11-30
4379,2190,9.8,108901,IMDb,tt17594170,2026-11-30
4381,2191,9.1,43092,IMDb,tt18211918,2026-11-30
4383,2192,8.5,35814,IMDb,tt18286830,2026-11-30
4385,2193,8.5,36223,IMDb,tt18327540,2026-11-30
4387,2194,8.6,36145,IMDb,tt18412610,2026-11-30
4389,2195,9.2,39427,IMDb,tt18484352,2026-11-30
4391,2196,9.5,46037,IMDb,tt18856536,2026-11-30
4393,2197,9.6,58070,IMDb,tt18953204,2026-11-30
4395,2198,9.5,74937,IMDb,tt21357640,2026-11-30
4397,2199,9.0,96172,IMDb,tt27048168,2026-11-30
4399,2200,8.3,2517,IMDb,tt3747640,2026-11-30
4401,2201,7.8,2023,IMDb,tt3867016,2026-11-30
4403,2202,7.4,1877,IMDb,tt3875484,2026-11-30
4405,2203,7.4,1817,IMDb,tt3897660,2026-11-30
4407,2204,8.1,1885,IMDb,tt3914172,2026-11-30
4409,2205,8.0,1801,IMDb,tt3953714,2026-11-30
4411,2206,7.7,1715,IMDb,tt3953712,2026-11-30
4413,2207,8.6,2111,IMDb,tt3958150,2026-11-30
4415,2208,7.4,1643,IMDb,tt3978474,2026-11-30
4417,2209,7.7,1671,IMDb,tt4019358,2026-11-30
4419,2210,8.2,1800,IMDb,tt4019364,2026-11-30
4421,2211,9.4,4293,IMDb,tt4052010,2026-11-30
4423,2212,8.1,1071,IMDb,tt4337454,2026-11-30
4425,2213,7.0,881,IMDb,tt4354560,2026-11-30
4427,2214,7.2,852,IMDb,tt4428326,2026-11-30
4429,2215,7.6,849,IMDb,tt4428388,2026-11-30
4431,2216,8.0,863,IMDb,tt4428394,2026-11-30
4433,2217,7.2,800,IMDb,tt4488786,2026-11-30
4435,2218,7.3,811,IMDb,tt4488784,2026-11-30
4437,2219,7.7,810,IMDb,tt4488782,2026-11-30
4439,2220,8.1,841,IMDb,tt4596434,2026-11-30
4441,2221,8.7,986,IMDb,tt4596438,2026-11-30
4443,2222,8.5,929,IMDb,tt4596440,2026-11-30
4445,2223,8.3,1095,IMDb,tt4596436,2026-11-30
4447,2224,7.1,673,IMDb,tt8216266,2026-11-30
4449,2225,7.5,643,IMDb,tt8248364,2026-11-30
4451,2226,6.7,577,IMDb,tt8252928,2026-11-30
4453,2227,7.2,552,IMDb,tt8252934,2026-11-30
4455,2228,7.5,544,IMDb,tt8315950,2026-11-30
4457,2229,8.2,668,IMDb,tt8356496,2026-11-30
4459,2230,7.0,523,IMDb,tt8398720,2026-11-30
4461,2231,6.7,507,IMDb,tt8418392,2026-11-30
4463,2232,7.0,504,IMDb,tt8450518,2026-11-30
4465,2233,7.2,509,IMDb,tt8482252,2026-11-30
4467,2234,7.7,529,IMDb,tt8514450,2026-11-30
4469,2235,8.4,691,IMDb,tt8528008,2026-11-30
4471,2236,7.3,535,IMDb,tt8558654,2026-11-30
4473,2237,8.0,565,IMDb,tt8994392,2026-11-30
4475,2238,7.0,486,IMDb,tt8994400,2026-11-30
4477,2239,7.3,490,IMDb,tt8994404,2026-11-30
4479,2240,7.4,481,IMDb,tt8994408,2026-11-30
4481,2241,7.1,463,IMDb,tt8994412,2026-11-30
4483,2242,8.0,597,IMDb,tt8994416,2026-11-30
4485,2243,8.1,514,IMDb,tt8994418,2026-11-30
4487,2244,7.2,457,IMDb,tt8994420,2026-11-30
4489,2245,7.1,451,IMDb,tt8994424,2026-11-30
4491,2246,7.3,464,IMDb,tt8994428,2026-11-30
4493,2247,7.6,605,IMDb,tt8994430,2026-11-30
4495,2248,8.4,12704,IMDb,tt0885243,2026-11-30
4497,2249,9.0,12529,IMDb,tt0900488,2026-11-30
4499,2250,8.4,9830,IMDb,tt0909466,2026-11-30
4501,2251,8.8,10110,IMDb,tt0901528,2026-11-30
4503,2252,8.5,9659,IMDb,tt0903684,2026-11-30
4505,2253,8.2,9211,IMDb,tt0905451,2026-11-30
4507,2254,9.2,12432,IMDb,tt0919367,2026-11-30
4509,2255,8.4,8864,IMDb,tt0919369,2026-11-30
4511,2256,8.6,9040,IMDb,tt0919370,2026-11-30
4513,2257,8.2,8581,IMDb,tt0919368,2026-11-30
4515,2258,8.7,9038,IMDb,tt0919371,2026-11-30
4517,2259,8.3,8380,IMDb,tt0924022,2026-11-30
4519,2260,8.3,8251,IMDb,tt0924023,2026-11-30
4521,2261,8.2,8152,IMDb,tt0947907,2026-11-30
4523,2262,8.9,9383,IMDb,tt0947906,2026-11-30
4525,2263,8.3,8102,IMDb,tt0950512,2026-11-30
4527,2264,8.0,8083,IMDb,tt0950513,2026-11-30
4529,2265,7.3,7883,IMDb,tt0954288,2026-11-30
4531,2266,7.6,7826,IMDb,tt0961420,2026-11-30
4533,2267,7.3,7711,IMDb,tt0966785,2026-11-30
4535,2268,7.8,7664,IMDb,tt0972446,2026-11-30
4537,2269,8.2,7736,IMDb,tt0972447,2026-11-30
4539,2270,8.9,8919,IMDb,tt0983351,2026-11-30
4541,2271,9.4,12569,IMDb,tt0990612,2026-11-30
4543,2272,9.6,18605,IMDb,tt0990611,2026-11-30
4545,2273,7.0,9381,IMDb,tt0990613,2026-11-30
4547,2274,7.2,7383,IMDb,tt1007230,2026-11-30
4549,2275,7.3,7278,IMDb,tt1010095,2026-11-30
4551,2276,8.0,9630,IMDb,tt1021402,2026-11-30
4553,2277,7.6,7056,IMDb,tt1021404,2026-11-30
4555,2278,7.6,7167,IMDb,tt1021403,2026-11-30
4557,2279,7.8,7201,IMDb,tt1029789,2026-11-30
4559,2280,7.1,7037,IMDb,tt1029788,2026-11-30
4561,2281,7.2,6929,IMDb,tt1043073,2026-11-30
4563,2282,8.0,7300,IMDb,tt1043074,2026-11-30
4565,2283,9.0,9978,IMDb,tt1044252,2026-11-30
4567,2284,8.8,12736,IMDb,tt1043075,2026-11-30
4569,2285,7.6,6301,IMDb,tt1413326,2026-11-30
4571,2286,8.4,5702,IMDb,tt1413327,2026-11-30
4573,2287,7.7,5075,IMDb,tt1415050,2026-11-30
4575,2288,9.3,8048,IMDb,tt1415049,2026-11-30
4577,2289,8.2,4721,IMDb,tt1415051,2026-11-30
4579,2290,7.6,4454,IMDb,tt1424977,2026-11-30
4581,2291,7.6,4313,IMDb,tt1429692,2026-11-30
4583,2292,8.0,4306,IMDb,tt1433389,2026-11-30
4585,2293,7.9,4374,IMDb,tt1434026,2026-11-30
4587,2294,9.0,5712,IMDb,tt1434025,2026-11-30
4589,2295,7.2,4144,IMDb,tt1434022,2026-11-30
4591,2296,8.3,4246,IMDb,tt1434023,2026-11-30
4593,2297,8.1,4083,IMDb,tt1434024,2026-11-30
4595,2298,9.0,4924,IMDb,tt1459319,2026-11-30
4597,2299,7.4,3881,IMDb,tt1461557,2026-11-30
4599,2300,7.9,3886,IMDb,tt1461558,2026-11-30
4601,2301,8.3,3935,IMDb,tt1461559,2026-11-30
4603,2302,8.2,3861,IMDb,tt1477737,2026-11-30
4605,2303,9.6,9235,IMDb,tt1484138,2026-11-30
4607,2304,8.4,3903,IMDb,tt1487438,2026-11-30
4609,2305,8.2,3746,IMDb,tt1491878,2026-11-30
4611,2306,9.0,4642,IMDb,tt1500794,2026-11-30
4613,2307,8.6,3896,IMDb,tt1505214,2026-11-30
4615,2308,8.6,3850,IMDb,tt1509989,2026-11-30
4617,2309,8.1,3657,IMDb,tt1513120,2026-11-30
4619,2310,9.2,5316,IMDb,tt1514922,2026-11-30
4621,2311,6.4,4248,IMDb,tt1521981,2026-11-30
4623,2312,8.5,3755,IMDb,tt1526676,2026-11-30
4625,2313,7.7,3506,IMDb,tt1530725,2026-11-30
4627,2314,8.0,3577,IMDb,tt1534640,2026-11-30
4629,2315,7.6,3425,IMDb,tt1539093,2026-11-30
4631,2316,7.3,3409,IMDb,tt1543387,2026-11-30
4633,2317,7.7,3394,IMDb,tt1547750,2026-11-30
4635,2318,7.7,3360,IMDb,tt1548830,2026-11-30
4637,2319,8.2,3432,IMDb,tt1554336,2026-11-30
4639,2320,8.3,3452,IMDb,tt1562664,2026-11-30
4641,2321,8.2,3409,IMDb,tt1566096,2026-11-30
4643,2322,7.8,3349,IMDb,tt1570817,2026-11-30
4645,2323,7.9,3374,IMDb,tt1571822,2026-11-30
4647,2324,9.2,4921,IMDb,tt1580981,2026-11-30
4649,2325,8.5,3582,IMDb,tt1585804,2026-11-30
4651,2326,8.1,3356,IMDb,tt1589090,2026-11-30
4653,2327,8.6,3574,IMDb,tt1593017,2026-11-30
4655,2328,8.2,3350,IMDb,tt1596850,2026-11-30
4657,2329,8.0,3366,IMDb,tt1600988,2026-11-30
4659,2330,8.1,3362,IMDb,tt1605239,2026-11-30
4661,2331,8.6,3504,IMDb,tt1608867,2026-11-30
4663,2332,8.7,3543,IMDb,tt1612914,2026-11-30
4665,2333,8.3,3408,IMDb,tt1616769,2026-11-30
4667,2334,8.6,3545,IMDb,tt1621686,2026-11-30
4669,2335,8.9,3684,IMDb,tt1626341,2026-11-30
4671,2336,8.8,3720,IMDb,tt1630401,2026-11-30
4673,2337,9.3,5275,IMDb,tt1634626,2026-11-30
4675,2338,9.5,6737,IMDb,tt1639964,2026-11-30
4677,2339,8.6,3612,IMDb,tt1643650,2026-11-30
4679,2340,8.9,3982,IMDb,tt1647872,2026-11-30
4681,2341,9.2,4388,IMDb,tt1651583,2026-11-30
4683,2342,9.0,4063,IMDb,tt1656322,2026-11-30
4685,2343,9.2,4346,IMDb,tt1659862,2026-11-30
4687,2344,9.4,5207,IMDb,tt1663961,2026-11-30
4689,2345,9.3,5144,IMDb,tt1667948,2026-11-30
4691,2346,9.7,6909,IMDb,tt1673082,2026-11-30
4693,2347,9.7,10142,IMDb,tt1675927,2026-11-30
4695,2348,9.4,6382,IMDb,tt1680453,2026-11-30
4697,2349,8.1,883,IMDb,tt1484155,2026-11-30
4699,2350,7.9,670,IMDb,tt1484154,2026-11-30
4701,2351,8.4,680,IMDb,tt1484157,2026-11-30
4703,2352,7.6,583,IMDb,tt1484156,2026-11-30
4705,2353,7.9,561,IMDb,tt1790187,2026-11-30
4707,2354,8.7,624,IMDb,tt1790189,2026-11-30
4709,2355,8.9,761,IMDb,tt1790188,2026-11-30
4711,2356,8.0,529,IMDb,tt4905470,2026-11-30
4713,2357,7.7,495,IMDb,tt4905476,2026-11-30
4715,2358,7.7,488,IMDb,tt4905478,2026-11-30
4717,2359,8.4,512,IMDb,tt4934814,2026-11-30
4719,2360,8.0,484,IMDb,tt4934820,2026-11-30
4721,2361,7.7,465,IMDb,tt4934926,2026-11-30
4723,2362,8.1,465,IMDb,tt4934928,2026-11-30
4725,2363,8.7,545,IMDb,tt4934930,2026-11-30
4727,2364,7.2,565,IMDb,tt4935352,2026-11-30
4729,2365,7.6,453,IMDb,tt4935356,2026-11-30
4731,2366,7.5,418,IMDb,tt4935358,2026-11-30
4733,2367,8.3,444,IMDb,tt4935360,2026-11-30
4735,2368,8.1,425,IMDb,tt3839766,2026-11-30
4737,2369,8.0,415,IMDb,tt4937334,2026-11-30
4739,2370,8.6,459,IMDb,tt4937336,2026-11-30
4741,2371,8.4,419,IMDb,tt4937338,2026-11-30
4743,2372,9.1,621,IMDb,tt4937340,2026-11-30
4745,2373,7.8,398,IMDb,tt4937342,2026-11-30
4747,2374,8.2,402,IMDb,tt4937346,2026-11-30
4749,2375,9.0,598,IMDb,tt4937348,2026-11-30
4751,2376,8.9,500,IMDb,tt4937350,2026-11-30
4753,2377,7.9,396,IMDb,tt4937352,2026-11-30
4755,2378,7.7,379,IMDb,tt4937354,2026-11-30
4757,2379,5.1,350,IMDb,tt4937356,2026-11-30
4759,2380,8.1,390,IMDb,tt4937358,2026-11-30
4761,2381,8.6,412,IMDb,tt4937360,2026-11-30
4763,2382,9.1,646,IMDb,tt4937362,2026-11-30
4765,2383,7.7,370,IMDb,tt4937382,2026-11-30
4767,2384,7.7,361,IMDb,tt4937380,2026-11-30
4769,2385,7.8,358,IMDb,tt4937394,2026-11-30
4771,2386,8.1,367,IMDb,tt4937392,2026-11-30
4773,2387,7.6,380,IMDb,tt4937400,2026-11-30
4775,2388,8.5,433,IMDb,tt4937402,2026-11-30
4777,2389,7.9,372,IMDb,tt4937414,2026-11-30
4779,2390,8.8,498,IMDb,tt4937418,2026-11-30
4781,2391,7.8,353,IMDb,tt4937416,2026-11-30
4783,2392,8.2,362,IMDb,tt4937424,2026-11-30
4785,2393,8.8,419,IMDb,tt4937422,2026-11-30
4787,2394,8.2,347,IMDb,tt4937426,2026-11-30
4789,2395,7.9,343,IMDb,tt4937428,2026-11-30
4791,2396,8.4,375,IMDb,tt4937430,2026-11-30
4793,2397,9.0,525,IMDb,tt4937432,2026-11-30
4795,2398,9.3,847,IMDb,tt4937434,2026-11-30
4797,2399,8.1,390,IMDb,tt4937436,2026-11-30
4799,2400,5.4,304,IMDb,tt4937442,2026-11-30
4801,2401,8.0,348,IMDb,tt4937438,2026-11-30
4803,2402,7.7,331,IMDb,tt4937440,2026-11-30
4805,2403,8.4,359,IMDb,tt4937448,2026-11-30
4807,2404,8.8,403,IMDb,tt4937450,2026-11-30
4809,2405,9.6,1510,IMDb,tt4937452,2026-11-30
4811,2406,8.5,378,IMDb,tt4937456,2026-11-30
4813,2407,8.2,344,IMDb,tt4937454,2026-11-30
4815,2408,8.9,787,IMDb,tt4937458,2026-11-30
4817,2409,7.5,329,IMDb,tt4937460,2026-11-30
4819,2410,9.0,460,IMDb,tt4937464,2026-11-30
4821,2411,8.1,355,IMDb,tt4937466,2026-11-30
4823,2412,8.2,353,IMDb,tt4937468,2026-11-30
4825,2413,7.8,327,IMDb,tt4937474,2026-11-30
4827,2414,8.2,364,IMDb,tt4937472,2026-11-30
4829,2415,8.0,322,IMDb,tt4937476,2026-11-30
4831,2416,8.6,372,IMDb,tt0795114,2026-11-30
4833,2417,8.7,366,IMDb,tt3204042,2026-11-30
4835,2418,8.1,334,IMDb,tt3204046,2026-11-30
4837,2419,9.3,604,IMDb,tt3204052,2026-11-30
4839,2420,9.3,1075,IMDb,tt3204056,2026-11-30
4841,2421,9.3,1045,IMDb,tt3204058,2026-11-30
4843,2422,9.6,1089,IMDb,tt3204062,2026-11-30
4845,2423,9.8,2506,IMDb,tt3204064,2026-11-30
4847,2424,8.8,414,IMDb,tt3204070,2026-11-30
4849,2425,8.1,775,IMDb,tt0836606,2026-11-30
4851,2426,7.5,583,IMDb,tt0836604,2026-11-30
4853,2427,7.7,572,IMDb,tt0836599,2026-11-30
4855,2428,7.3,528,IMDb,tt0836592,2026-11-30
4857,2429,7.6,509,IMDb,tt0836625,2026-11-30
4859,2430,7.3,479,IMDb,tt0836618,2026-11-30
4861,2431,7.6,467,IMDb,tt0836598,2026-11-30
4863,2432,7.7,476,IMDb,tt0836595,2026-11-30
4865,2433,7.5,439,IMDb,tt0836588,2026-11-30
4867,2434,7.7,434,IMDb,tt0836583,2026-11-30
4869,2435,7.6,426,IMDb,tt0836623,2026-11-30
4871,2436,7.6,428,IMDb,tt0836600,2026-11-30
4873,2437,7.7,423,IMDb,tt0836725,2026-11-30
4875,2438,7.3,407,IMDb,tt0836609,2026-11-30
4877,2439,7.5,400,IMDb,tt0836610,2026-11-30
4879,2440,7.6,389,IMDb,tt0836589,2026-11-30
4881,2441,7.7,396,IMDb,tt0836579,2026-11-30
4883,2442,7.3,414,IMDb,tt0836591,2026-11-30
4885,2443,7.3,388,IMDb,tt0836614,2026-11-30
4887,2444,7.3,379,IMDb,tt0836603,2026-11-30
4889,2445,7.5,376,IMDb,tt0836624,2026-11-30
4891,2446,7.4,361,IMDb,tt0836574,2026-11-30
4893,2447,7.4,359,IMDb,tt0836586,2026-11-30
4895,2448,7.5,367,IMDb,tt0836608,2026-11-30
4897,2449,8.0,382,IMDb,tt0836578,2026-11-30
4899,2450,7.4,360,IMDb,tt0836593,2026-11-30
4901,2451,7.3,340,IMDb,tt0836584,2026-11-30
4903,2452,7.3,341,IMDb,tt0836616,2026-11-30
4905,2453,7.7,359,IMDb,tt0836597,2026-11-30
4907,2454,8.0,338,IMDb,tt0836620,2026-11-30
4909,2455,7.5,338,IMDb,tt0836611,2026-11-30
4911,2456,7.7,359,IMDb,tt0836596,2026-11-30
4913,2457,7.2,309,IMDb,tt0836723,2026-11-30
4915,2458,7.1,308,IMDb,tt0836572,2026-11-30
4917,2459,7.7,333,IMDb,tt0836613,2026-11-30
4919,2460,7.5,331,IMDb,tt0836575,2026-11-30
4921,2461,8.3,448,IMDb,tt0836605,2026-11-30
4923,2462,8.5,385,IMDb,tt0836573,2026-11-30
4925,2463,7.6,301,IMDb,tt0836576,2026-11-30
4927,2464,7.7,299,IMDb,tt0836724,2026-11-30
4929,2465,7.6,300,IMDb,tt0836601,2026-11-30
4931,2466,7.9,304,IMDb,tt0836585,2026-11-30
4933,2467,7.5,291,IMDb,tt0836617,2026-11-30
4935,2468,7.8,302,IMDb,tt0836612,2026-11-30
4937,2469,7.4,301,IMDb,tt0836590,2026-11-30
4939,2470,7.9,299,IMDb,tt0836621,2026-11-30
4941,2471,8.0,318,IMDb,tt0836615,2026-11-30
4943,2472,7.6,292,IMDb,tt0836582,2026-11-30
4945,2473,7.8,292,IMDb,tt0836602,2026-11-30
4947,2474,8.0,285,IMDb,tt1929135,2026-11-30
4949,2475,7.4,286,IMDb,tt0836581,2026-11-30
4951,2476,8.7,384,IMDb,tt0836587,2026-11-30
4953,2477,7.5,292,IMDb,tt0836577,2026-11-30
4955,2478,7.2,287,IMDb,tt0836619,2026-11-30
4957,2479,7.7,299,IMDb,tt0837085,2026-11-30
4959,2480,8.3,335,IMDb,tt0837082,2026-11-30
4961,2481,8.0,291,IMDb,tt0837086,2026-11-30
4963,2482,8.8,422,IMDb,tt0837098,2026-11-30
4965,2483,8.1,286,IMDb,tt0837090,2026-11-30
4967,2484,7.9,292,IMDb,tt0837084,2026-11-30
4969,2485,8.1,301,IMDb,tt0837080,2026-11-30
4971,2486,8.3,338,IMDb,tt0837099,2026-11-30
4973,2487,8.4,352,IMDb,tt0837101,2026-11-30
4975,2488,8.8,435,IMDb,tt0837081,2026-11-30
4977,2489,8.0,277,IMDb,tt5516784,2026-11-30
4979,2490,8.0,299,IMDb,tt0837100,2026-11-30
4981,2491,6.9,278,IMDb,tt0837078,2026-11-30
4983,2492,6.6,274,IMDb,tt0837096,2026-11-30
4985,2493,7.2,277,IMDb,tt0837091,2026-11-30
4987,2494,7.2,263,IMDb,tt0837095,2026-11-30
4989,2495,6.9,258,IMDb,tt0837089,2026-11-30
4991,2496,7.2,266,IMDb,tt0837083,2026-11-30
4993,2497,8.3,311,IMDb,tt0837094,2026-11-30
4995,2498,8.0,272,IMDb,tt0837079,2026-11-30
4997,2499,6.8,258,IMDb,tt0837088,2026-11-30
4999,2500,7.3,262,IMDb,tt0837087,2026-11-30
5001,2501,7.3,255,IMDb,tt0837542,2026-11-30
5003,2502,7.2,256,IMDb,tt0837524,2026-11-30
5005,2503,6.9,258,IMDb,tt0837551,2026-11-30
5007,2504,7.3,260,IMDb,tt0837534,2026-11-30
5009,2505,6.7,253,IMDb,tt0837543,2026-11-30
5011,2506,6.7,256,IMDb,tt0837532,2026-11-30
5013,2507,7.4,269,IMDb,tt0837544,2026-11-30
5015,2508,8.2,271,IMDb,tt0837537,2026-11-30
5017,2509,7.5,256,IMDb,tt0837541,2026-11-30
5019,2510,7.9,254,IMDb,tt0837553,2026-11-30
5021,2511,7.8,256,IMDb,tt0837535,2026-11-30
5023,2512,7.5,253,IMDb,tt0837539,2026-11-30
5025,2513,8.2,276,IMDb,tt0837530,2026-11-30
5027,2514,7.8,254,IMDb,tt0837523,2026-11-30
5029,2515,7.9,263,IMDb,tt0837520,2026-11-30
5031,2516,8.2,270,IMDb,tt0837546,2026-11-30
5033,2517,8.2,283,IMDb,tt0837519,2026-11-30
5035,2518,7.2,251,IMDb,tt0837527,2026-11-30
5037,2519,7.2,247,IMDb,tt0837552,2026-11-30
5039,2520,7.1,250,IMDb,tt0837549,2026-11-30
5041,2521,7.5,260,IMDb,tt0837092,2026-11-30
5043,2522,7.5,247,IMDb,tt0837547,2026-11-30
5045,2523,8.1,264,IMDb,tt0837548,2026-11-30
5047,2524,8.6,329,IMDb,tt0837545,2026-11-30
5049,2525,7.8,243,IMDb,tt0837526,2026-11-30
5051,2526,7.7,248,IMDb,tt0837550,2026-11-30
5053,2527,7.4,250,IMDb,tt0837528,2026-11-30
5055,2528,7.2,249,IMDb,tt0837521,2026-11-30
5057,2529,7.2,243,IMDb,tt0837533,2026-11-30
5059,2530,7.0,245,IMDb,tt0837522,2026-11-30
5061,2531,7.1,242,IMDb,tt0837529,2026-11-30
5063,2532,7.7,249,IMDb,tt0837536,2026-11-30
5065,2533,7.6,252,IMDb,tt0837093,2026-11-30
5067,2534,7.9,267,IMDb,tt0837538,2026-11-30
5069,2535,7.8,257,IMDb,tt0752955,2026-11-30
5071,2536,8.3,333,IMDb,tt0837531,2026-11-30
5073,2537,8.0,12790,IMDb,tt12967596,2026-11-30
5075,2538,7.8,11535,IMDb,tt13220442,2026-11-30
5077,2539,7.5,10928,IMDb,tt13220444,2026-11-30
5079,2540,8.7,11958,IMDb,tt13220452,2026-11-30
5081,2541,8.2,10731,IMDb,tt13352292,2026-11-30
5083,2542,8.0,10393,IMDb,tt13361162,2026-11-30
5085,2543,9.2,13782,IMDb,tt13375940,2026-11-30
5087,2544,7.4,10240,IMDb,tt13375942,2026-11-30
5089,2545,7.8,9942,IMDb,tt13375944,2026-11-30
5091,2546,8.1,9862,IMDb,tt13587028,2026-11-30
5093,2547,8.3,9919,IMDb,tt13594214,2026-11-30
5095,2548,9.3,13820,IMDb,tt13625562,2026-11-30
5097,2549,9.2,12227,IMDb,tt13707046,2026-11-30
5099,2550,7.5,9632,IMDb,tt13847654,2026-11-30
5101,2551,7.9,9627,IMDb,tt13873752,2026-11-30
5103,2552,8.3,9840,IMDb,tt13944548,2026-11-30
5105,2553,8.5,10157,IMDb,tt14023258,2026-11-30
5107,2554,8.7,10554,IMDb,tt14030804,2026-11-30
5109,2555,9.3,14304,IMDb,tt14030806,2026-11-30
5111,2556,9.5,18481,IMDb,tt14134754,2026-11-30
5113,2557,7.3,9602,IMDb,tt14173780,2026-11-30
5115,2558,7.6,9297,IMDb,tt14180466,2026-11-30
5117,2559,8.9,11358,IMDb,tt14191372,2026-11-30
5119,2560,9.2,12968,IMDb,tt14217976,2026-11-30
5121,2561,8.0,12293,IMDb,tt21361588,2026-11-30
5123,2562,8.2,11698,IMDb,tt28351187,2026-11-30
5125,2563,9.6,19854,IMDb,tt28362335,2026-11-30
5127,2564,9.6,21262,IMDb,tt28372238,2026-11-30
5129,2565,9.1,13781,IMDb,tt28372281,2026-11-30
5131,2566,7.9,10744,IMDb,tt28372283,2026-11-30
5133,2567,8.6,11536,IMDb,tt28515475,2026-11-30
5135,2568,7.9,10656,IMDb,tt28515476,2026-11-30
5137,2569,9.6,21936,IMDb,tt28515477,2026-11-30
5139,2570,8.2,10482,IMDb,tt28515478,2026-11-30
5141,2571,8.5,10769,IMDb,tt28818926,2026-11-30
5143,2572,9.0,12473,IMDb,tt29421073,2026-11-30
5145,2573,9.5,17214,IMDb,tt29506350,2026-11-30
5147,2574,8.7,11590,IMDb,tt29549611,2026-11-30
5149,2575,9.6,18298,IMDb,tt29609729,2026-11-30
5151,2576,9.7,28194,IMDb,tt29621863,2026-11-30
5153,2577,9.7,27140,IMDb,tt29621867,2026-11-30
5155,2578,9.2,13510,IMDb,tt29626906,2026-11-30
5157,2579,9.1,12583,IMDb,tt29626907,2026-11-30
5159,2580,9.6,16225,IMDb,tt29626909,2026-11-30
5161,2581,9.6,18512,IMDb,tt29626913,2026-11-30
5163,2582,9.2,11986,IMDb,tt29626914,2026-11-30
5165,2583,8.6,10658,IMDb,tt29626915,2026-11-30
5167,2584,7.4,152,IMDb,tt1226376,2026-11-30
5169,2585,7.3,125,IMDb,tt1380311,2026-11-30
5171,2586,7.3,114,IMDb,tt1397286,2026-11-30
5173,2587,7.9,122,IMDb,tt1410413,2026-11-30
5175,2588,7.4,111,IMDb,tt1410411,2026-11-30
5177,2589,8.0,107,IMDb,tt1410410,2026-11-30
5179,2590,8.1,114,IMDb,tt1413107,2026-11-30
5181,2591,8.1,120,IMDb,tt1413105,2026-11-30
5183,2592,7.6,97,IMDb,tt1413110,2026-11-30
5185,2593,7.9,96,IMDb,tt1413104,2026-11-30
5187,2594,8.0,104,IMDb,tt1413106,2026-11-30
5189,2595,8.1,100,IMDb,tt1413609,2026-11-30
5191,2596,7.9,92,IMDb,tt1413610,2026-11-30
5193,2597,8.3,117,IMDb,tt1413611,2026-11-30
5195,2598,6.6,101,IMDb,tt1413612,2026-11-30
5197,2599,7.5,91,IMDb,tt1413613,2026-11-30
5199,2600,7.7,91,IMDb,tt1413614,2026-11-30
5201,2601,8.1,95,IMDb,tt1413615,2026-11-30
5203,2602,7.8,90,IMDb,tt1413616,2026-11-30
5205,2603,7.9,92,IMDb,tt1413103,2026-11-30
5207,2604,7.9,91,IMDb,tt1413109,2026-11-30
5209,2605,7.9,98,IMDb,tt1413108,2026-11-30
5211,2606,8.1,105,IMDb,tt1410412,2026-11-30
5213,2607,8.3,119,IMDb,tt1229025,2026-11-30
5215,2608,7.4,86,IMDb,tt1410600,2026-11-30
5217,2609,7.6,85,IMDb,tt1463563,2026-11-30
5219,2610,7.5,78,IMDb,tt1463569,2026-11-30
5221,2611,7.7,78,IMDb,tt1463562,2026-11-30
5223,2612,7.8,76,IMDb,tt1463567,2026-11-30
5225,2613,7.6,75,IMDb,tt1463565,2026-11-30
5227,2614,7.9,78,IMDb,tt1463568,2026-11-30
5229,2615,7.4,73,IMDb,tt1463566,2026-11-30
5231,2616,8.0,79,IMDb,tt1463570,2026-11-30
5233,2617,7.1,78,IMDb,tt1463564,2026-11-30
5235,2618,7.6,75,IMDb,tt1465651,2026-11-30
5237,2619,8.2,79,IMDb,tt1465642,2026-11-30
5239,2620,7.9,74,IMDb,tt1465640,2026-11-30
5241,2621,7.4,72,IMDb,tt1465646,2026-11-30
5243,2622,7.7,73,IMDb,tt1465643,2026-11-30
5245,2623,8.0,74,IMDb,tt1465645,2026-11-30
5247,2624,8.0,75,IMDb,tt1465641,2026-11-30
5249,2625,7.9,76,IMDb,tt1465652,2026-11-30
5251,2626,7.9,74,IMDb,tt1465649,2026-11-30
5253,2627,7.2,74,IMDb,tt1465644,2026-11-30
5255,2628,7.8,75,IMDb,tt1465648,2026-11-30
5257,2629,8.0,75,IMDb,tt1465650,2026-11-30
5259,2630,8.0,85,IMDb,tt1457923,2026-11-30
5261,2631,7.7,87,IMDb,tt1465647,2026-11-30
5263,2632,7.7,525,IMDb,tt0831812,2026-11-30
5265,2633,7.4,227,IMDb,tt0831813,2026-11-30
5267,2634,7.1,211,IMDb,tt0832209,2026-11-30
5269,2635,7.3,201,IMDb,tt0831807,2026-11-30
5271,2636,7.3,196,IMDb,tt0831814,2026-11-30
5273,2637,7.3,188,IMDb,tt0831809,2026-11-30
5275,2638,7.2,183,IMDb,tt0831810,2026-11-30
5277,2639,6.9,100,IMDb,tt0831811,2026-11-30
5279,2640,8.0,94,IMDb,tt0831808,2026-11-30
5281,2641,8.1,87,IMDb,tt0832192,2026-11-30
5283,2642,7.8,88,IMDb,tt0832208,2026-11-30
5285,2643,8.0,87,IMDb,tt0832191,2026-11-30
5287,2644,8.9,98,IMDb,tt0832212,2026-11-30
5289,2645,8.1,81,IMDb,tt0832201,2026-11-30
6043,3022,7.7,1656,IMDb,tt21955152,2026-11-30
5291,2646,8.0,81,IMDb,tt0832195,2026-11-30
5293,2647,7.9,81,IMDb,tt0832194,2026-11-30
5295,2648,8.0,78,IMDb,tt0832206,2026-11-30
5297,2649,8.0,81,IMDb,tt0832203,2026-11-30
5299,2650,8.1,86,IMDb,tt0832197,2026-11-30
5301,2651,8.0,85,IMDb,tt0832198,2026-11-30
5303,2652,8.3,84,IMDb,tt0832196,2026-11-30
5305,2653,8.6,86,IMDb,tt0832207,2026-11-30
5307,2654,8.7,86,IMDb,tt0832204,2026-11-30
5309,2655,8.6,84,IMDb,tt0832200,2026-11-30
5311,2656,6.6,83,IMDb,tt0832190,2026-11-30
5313,2657,8.9,86,IMDb,tt0832202,2026-11-30
5315,2658,8.7,77,IMDb,tt0832199,2026-11-30
5317,2659,7.5,83,IMDb,tt0832210,2026-11-30
5319,2660,8.0,78,IMDb,tt0832189,2026-11-30
5321,2661,8.3,77,IMDb,tt0832238,2026-11-30
5323,2662,8.0,76,IMDb,tt0832193,2026-11-30
5325,2663,8.2,76,IMDb,tt0832205,2026-11-30
5327,2664,8.2,79,IMDb,tt0833270,2026-11-30
5329,2665,8.4,79,IMDb,tt0833271,2026-11-30
5331,2666,8.7,85,IMDb,tt0833269,2026-11-30
5333,2667,8.6,81,IMDb,tt0833258,2026-11-30
5335,2668,8.8,80,IMDb,tt0833291,2026-11-30
5337,2669,8.8,76,IMDb,tt0833293,2026-11-30
5339,2670,8.6,80,IMDb,tt0833273,2026-11-30
5341,2671,8.1,84,IMDb,tt0833278,2026-11-30
5343,2672,6.6,80,IMDb,tt0833295,2026-11-30
5345,2673,6.8,78,IMDb,tt0833288,2026-11-30
5347,2674,7.2,71,IMDb,tt0833261,2026-11-30
5349,2675,7.3,70,IMDb,tt0833265,2026-11-30
5351,2676,7.6,71,IMDb,tt0833266,2026-11-30
5353,2677,7.2,65,IMDb,tt0833300,2026-11-30
5355,2678,7.1,70,IMDb,tt0833285,2026-11-30
5357,2679,7.2,68,IMDb,tt0833307,2026-11-30
5359,2680,7.2,72,IMDb,tt0833299,2026-11-30
5361,2681,7.9,75,IMDb,tt0833263,2026-11-30
5363,2682,8.1,71,IMDb,tt0833302,2026-11-30
5365,2683,8.4,69,IMDb,tt0833301,2026-11-30
5367,2684,7.1,71,IMDb,tt0833294,2026-11-30
5369,2685,8.8,74,IMDb,tt0833305,2026-11-30
5371,2686,8.0,67,IMDb,tt0833276,2026-11-30
5373,2687,8.5,72,IMDb,tt0833264,2026-11-30
5375,2688,8.1,75,IMDb,tt0833282,2026-11-30
5377,2689,7.6,70,IMDb,tt0833268,2026-11-30
5379,2690,7.8,71,IMDb,tt0833274,2026-11-30
5381,2691,8.6,74,IMDb,tt0833289,2026-11-30
5383,2692,8.5,70,IMDb,tt0833287,2026-11-30
5385,2693,8.9,71,IMDb,tt0833297,2026-11-30
5387,2694,7.9,72,IMDb,tt0833304,2026-11-30
5389,2695,7.9,70,IMDb,tt0833303,2026-11-30
5391,2696,8.0,66,IMDb,tt0833279,2026-11-30
5393,2697,8.2,68,IMDb,tt0833286,2026-11-30
5395,2698,8.7,68,IMDb,tt0833267,2026-11-30
5397,2699,7.8,71,IMDb,tt0833277,2026-11-30
5399,2700,7.9,71,IMDb,tt0833296,2026-11-30
5401,2701,7.7,46,IMDb,tt0833298,2026-11-30
5403,2702,8.4,46,IMDb,tt0833283,2026-11-30
5405,2703,7.8,44,IMDb,tt0833306,2026-11-30
5407,2704,7.8,48,IMDb,tt0833281,2026-11-30
5409,2705,6.7,45,IMDb,tt0833262,2026-11-30
5411,2706,8.5,44,IMDb,tt0833256,2026-11-30
5413,2707,9.0,55,IMDb,tt0833259,2026-11-30
5415,2708,8.4,43,IMDb,tt0833290,2026-11-30
5417,2709,8.6,46,IMDb,tt0833257,2026-11-30
5419,2710,8.5,74,IMDb,tt0833275,2026-11-30
5421,2711,7.0,69,IMDb,tt0833280,2026-11-30
5423,2712,7.1,44,IMDb,tt0833260,2026-11-30
5425,2713,9.0,54,IMDb,tt0833272,2026-11-30
5427,2714,8.4,53,IMDb,tt0833292,2026-11-30
5429,2715,8.5,51,IMDb,tt0833284,2026-11-30
5431,2716,7.9,46,IMDb,tt0833856,2026-11-30
5433,2717,8.3,45,IMDb,tt0833857,2026-11-30
5435,2718,8.9,44,IMDb,tt0833870,2026-11-30
5437,2719,8.5,46,IMDb,tt0833867,2026-11-30
5439,2720,8.2,43,IMDb,tt0833863,2026-11-30
5441,2721,8.6,44,IMDb,tt0833860,2026-11-30
5443,2722,8.5,47,IMDb,tt0833864,2026-11-30
5445,2723,8.4,45,IMDb,tt0833861,2026-11-30
5447,2724,7.9,45,IMDb,tt0833858,2026-11-30
5449,2725,8.9,49,IMDb,tt0833849,2026-11-30
5451,2726,8.4,44,IMDb,tt0833872,2026-11-30
5453,2727,8.8,57,IMDb,tt0833851,2026-11-30
5455,2728,8.9,55,IMDb,tt0833862,2026-11-30
5457,2729,7.8,44,IMDb,tt0833873,2026-11-30
5459,2730,7.4,46,IMDb,tt0833852,2026-11-30
5461,2731,7.5,38,IMDb,tt0833871,2026-11-30
5463,2732,7.8,39,IMDb,tt0833869,2026-11-30
5465,2733,7.5,35,IMDb,tt0833854,2026-11-30
5467,2734,7.7,34,IMDb,tt0833866,2026-11-30
5469,2735,7.6,33,IMDb,tt0833853,2026-11-30
5471,2736,7.7,32,IMDb,tt0833855,2026-11-30
5473,2737,7.3,36,IMDb,tt0833848,2026-11-30
5475,2738,7.5,32,IMDb,tt0833865,2026-11-30
5477,2739,7.6,35,IMDb,tt0833859,2026-11-30
5479,2740,7.5,35,IMDb,tt0833850,2026-11-30
5481,2741,7.4,32,IMDb,tt0833868,2026-11-30
5483,2742,7.9,32,IMDb,tt0834447,2026-11-30
5485,2743,8.0,32,IMDb,tt0834456,2026-11-30
5487,2744,8.2,33,IMDb,tt0834466,2026-11-30
5489,2745,8.1,33,IMDb,tt0834454,2026-11-30
5491,2746,7.8,31,IMDb,tt0834458,2026-11-30
5493,2747,8.3,33,IMDb,tt0834455,2026-11-30
5495,2748,7.9,32,IMDb,tt0834448,2026-11-30
5497,2749,8.1,33,IMDb,tt0834453,2026-11-30
5499,2750,7.3,32,IMDb,tt0834449,2026-11-30
5501,2751,8.0,32,IMDb,tt0834452,2026-11-30
5503,2752,7.8,32,IMDb,tt0834451,2026-11-30
5505,2753,7.1,38,IMDb,tt0834459,2026-11-30
5507,2754,7.5,37,IMDb,tt0834446,2026-11-30
5509,2755,8.0,38,IMDb,tt0834460,2026-11-30
5511,2756,7.9,37,IMDb,tt0834457,2026-11-30
5513,2757,8.1,35,IMDb,tt0834860,2026-11-30
5515,2758,8.2,36,IMDb,tt0834880,2026-11-30
5517,2759,8.5,36,IMDb,tt0834856,2026-11-30
5519,2760,9.1,53,IMDb,tt0834862,2026-11-30
5521,2761,8.7,46,IMDb,tt0834878,2026-11-30
5523,2762,8.7,41,IMDb,tt0834851,2026-11-30
5525,2763,8.2,43,IMDb,tt0834868,2026-11-30
5527,2764,8.1,40,IMDb,tt0834874,2026-11-30
5529,2765,9.1,45,IMDb,tt0834852,2026-11-30
5531,2766,7.5,43,IMDb,tt0834870,2026-11-30
5533,2767,8.0,42,IMDb,tt0834850,2026-11-30
5535,2768,7.5,40,IMDb,tt0834873,2026-11-30
5537,2769,8.6,47,IMDb,tt0834854,2026-11-30
5539,2770,8.6,43,IMDb,tt0834853,2026-11-30
5541,2771,8.5,43,IMDb,tt0834867,2026-11-30
5543,2772,8.5,41,IMDb,tt0834859,2026-11-30
5545,2773,8.9,44,IMDb,tt0834849,2026-11-30
5547,2774,7.3,36,IMDb,tt0834865,2026-11-30
5549,2775,5.9,42,IMDb,tt0834846,2026-11-30
5551,2776,7.8,48,IMDb,tt0834875,2026-11-30
5553,2777,8.2,46,IMDb,tt0834876,2026-11-30
5555,2778,8.1,37,IMDb,tt0834858,2026-11-30
5557,2779,8.3,36,IMDb,tt0834869,2026-11-30
5559,2780,8.3,36,IMDb,tt0834872,2026-11-30
5561,2781,8.5,37,IMDb,tt0834848,2026-11-30
5563,2782,8.5,32,IMDb,tt0834847,2026-11-30
5565,2783,8.7,33,IMDb,tt0834857,2026-11-30
5567,2784,8.8,33,IMDb,tt0834861,2026-11-30
5569,2785,8.7,32,IMDb,tt0834871,2026-11-30
5571,2786,8.3,36,IMDb,tt0834863,2026-11-30
5573,2787,8.7,38,IMDb,tt0834881,2026-11-30
5575,2788,8.6,39,IMDb,tt0834879,2026-11-30
5577,2789,9.0,38,IMDb,tt0834864,2026-11-30
5579,2790,8.3,38,IMDb,tt0834877,2026-11-30
5581,2791,8.7,38,IMDb,tt0835326,2026-11-30
5583,2792,8.6,36,IMDb,tt0835303,2026-11-30
5585,2793,8.7,43,IMDb,tt0835335,2026-11-30
5587,2794,8.8,39,IMDb,tt0835287,2026-11-30
5589,2795,8.2,31,IMDb,tt0835302,2026-11-30
5591,2796,8.1,31,IMDb,tt0835337,2026-11-30
5593,2797,8.2,32,IMDb,tt0835325,2026-11-30
5595,2798,8.6,33,IMDb,tt0835306,2026-11-30
5597,2799,8.2,30,IMDb,tt0835328,2026-11-30
5599,2800,8.5,31,IMDb,tt0835286,2026-11-30
5601,2801,8.5,31,IMDb,tt0835290,2026-11-30
5603,2802,9.0,33,IMDb,tt0835304,2026-11-30
5605,2803,8.7,31,IMDb,tt0835317,2026-11-30
5607,2804,8.5,37,IMDb,tt0835280,2026-11-30
5609,2805,8.7,32,IMDb,tt0835315,2026-11-30
5611,2806,8.5,31,IMDb,tt0835294,2026-11-30
5613,2807,8.9,32,IMDb,tt0835289,2026-11-30
5615,2808,8.7,32,IMDb,tt0835336,2026-11-30
5617,2809,8.8,32,IMDb,tt0835333,2026-11-30
5619,2810,8.7,31,IMDb,tt0835309,2026-11-30
5621,2811,8.9,31,IMDb,tt0835332,2026-11-30
5623,2812,8.9,36,IMDb,tt0835305,2026-11-30
5625,2813,9.0,32,IMDb,tt0835282,2026-11-30
5627,2814,8.9,37,IMDb,tt0835283,2026-11-30
5629,2815,8.1,38,IMDb,tt0835339,2026-11-30
5631,2816,7.3,36,IMDb,tt0835298,2026-11-30
5633,2817,7.5,32,IMDb,tt0835329,2026-11-30
5635,2818,7.4,33,IMDb,tt0835295,2026-11-30
5637,2819,8.0,30,IMDb,tt0835322,2026-11-30
5639,2820,8.0,31,IMDb,tt0835292,2026-11-30
5641,2821,7.3,33,IMDb,tt0835296,2026-11-30
5643,2822,7.9,29,IMDb,tt0835320,2026-11-30
5645,2823,7.2,34,IMDb,tt0835291,2026-11-30
5647,2824,7.4,32,IMDb,tt0835300,2026-11-30
5649,2825,7.4,33,IMDb,tt0835299,2026-11-30
5651,2826,8.4,30,IMDb,tt0835340,2026-11-30
5653,2827,8.1,31,IMDb,tt0835318,2026-11-30
5655,2828,7.4,34,IMDb,tt0835331,2026-11-30
5657,2829,7.4,35,IMDb,tt0835297,2026-11-30
5659,2830,9.1,40,IMDb,tt0836626,2026-11-30
5661,2831,8.7,35,IMDb,tt0835311,2026-11-30
5663,2832,8.2,35,IMDb,tt0835314,2026-11-30
5665,2833,8.4,36,IMDb,tt0835334,2026-11-30
5667,2834,8.1,35,IMDb,tt0835301,2026-11-30
5669,2835,8.1,35,IMDb,tt0835284,2026-11-30
5671,2836,8.1,34,IMDb,tt0835285,2026-11-30
5673,2837,8.3,36,IMDb,tt0835327,2026-11-30
5675,2838,8.3,35,IMDb,tt0835342,2026-11-30
5677,2839,8.1,35,IMDb,tt0835324,2026-11-30
5679,2840,8.3,36,IMDb,tt0835338,2026-11-30
5681,2841,8.8,35,IMDb,tt0835316,2026-11-30
5683,2842,8.8,34,IMDb,tt0835281,2026-11-30
5685,2843,8.1,34,IMDb,tt0835312,2026-11-30
5687,2844,8.3,35,IMDb,tt0835310,2026-11-30
5689,2845,8.7,34,IMDb,tt0835341,2026-11-30
5691,2846,8.8,34,IMDb,tt0835321,2026-11-30
5693,2847,8.6,34,IMDb,tt0835323,2026-11-30
5695,2848,9.0,35,IMDb,tt0835308,2026-11-30
5697,2849,9.1,39,IMDb,tt0835343,2026-11-30
5699,2850,9.2,41,IMDb,tt0835293,2026-11-30
5701,2851,9.2,41,IMDb,tt0835319,2026-11-30
5703,2852,9.2,46,IMDb,tt0835313,2026-11-30
5705,2853,9.3,49,IMDb,tt0835288,2026-11-30
5707,2854,9.4,57,IMDb,tt0835307,2026-11-30
5709,2855,9.6,81,IMDb,tt0835330,2026-11-30
5711,2856,7.5,4525,IMDb,tt3277342,2026-11-30
5713,2857,7.4,3802,IMDb,tt3634860,2026-11-30
5715,2858,8.0,3977,IMDb,tt3634886,2026-11-30
5717,2859,7.0,3447,IMDb,tt3634896,2026-11-30
5719,2860,7.0,3445,IMDb,tt3634954,2026-11-30
5721,2861,7.1,3200,IMDb,tt3634990,2026-11-30
5723,2862,7.4,3133,IMDb,tt3634996,2026-11-30
5725,2863,7.7,3157,IMDb,tt3635008,2026-11-30
5727,2864,8.7,4312,IMDb,tt3635044,2026-11-30
5729,2865,8.1,3359,IMDb,tt3635208,2026-11-30
5731,2866,8.0,3165,IMDb,tt3635230,2026-11-30
5733,2867,7.8,3063,IMDb,tt3635240,2026-11-30
5735,2868,8.1,3055,IMDb,tt3635268,2026-11-30
5737,2869,7.9,2991,IMDb,tt3635284,2026-11-30
5739,2870,8.1,2936,IMDb,tt3635294,2026-11-30
5741,2871,7.6,2682,IMDb,tt3635314,2026-11-30
5743,2872,8.1,2916,IMDb,tt3635326,2026-11-30
5745,2873,7.6,2688,IMDb,tt3635330,2026-11-30
5747,2874,7.8,2823,IMDb,tt3635334,2026-11-30
5749,2875,9.4,5648,IMDb,tt3635336,2026-11-30
5751,2876,7.7,2760,IMDb,tt3635350,2026-11-30
5753,2877,8.5,3172,IMDb,tt3635352,2026-11-30
5755,2878,8.8,3368,IMDb,tt3635356,2026-11-30
5757,2879,8.2,2916,IMDb,tt3635360,2026-11-30
5759,2880,8.7,3417,IMDb,tt3635404,2026-11-30
5761,2881,9.2,4700,IMDb,tt3635416,2026-11-30
5763,2882,8.1,3021,IMDb,tt3700148,2026-11-30
5765,2883,7.8,2611,IMDb,tt3700146,2026-11-30
5767,2884,7.6,2396,IMDb,tt3700144,2026-11-30
5769,2885,7.3,2353,IMDb,tt3700142,2026-11-30
5771,2886,7.7,2506,IMDb,tt3700140,2026-11-30
5773,2887,7.1,2308,IMDb,tt3865332,2026-11-30
5775,2888,7.1,2309,IMDb,tt3865330,2026-11-30
5777,2889,7.7,2402,IMDb,tt3865328,2026-11-30
5779,2890,8.0,2623,IMDb,tt3865326,2026-11-30
5781,2891,8.6,2929,IMDb,tt3865324,2026-11-30
5783,2892,8.8,3078,IMDb,tt3865322,2026-11-30
5785,2893,7.4,2258,IMDb,tt3865320,2026-11-30
5787,2894,7.0,2276,IMDb,tt3865318,2026-11-30
5789,2895,7.5,2218,IMDb,tt3865316,2026-11-30
5791,2896,7.9,2438,IMDb,tt3865314,2026-11-30
5793,2897,7.7,2329,IMDb,tt3865312,2026-11-30
5795,2898,8.1,2450,IMDb,tt4056898,2026-11-30
5797,2899,7.1,2260,IMDb,tt4056896,2026-11-30
5799,2900,8.0,2488,IMDb,tt4056894,2026-11-30
5801,2901,8.3,2575,IMDb,tt4056892,2026-11-30
5803,2902,7.8,2321,IMDb,tt4056890,2026-11-30
5805,2903,8.1,2525,IMDb,tt4056888,2026-11-30
5807,2904,7.2,2115,IMDb,tt4056886,2026-11-30
5809,2905,7.5,2140,IMDb,tt4056884,2026-11-30
5811,2906,7.6,2221,IMDb,tt4440662,2026-11-30
5813,2907,7.9,2351,IMDb,tt4440672,2026-11-30
5815,2908,8.1,2552,IMDb,tt4440682,2026-11-30
5817,2909,7.4,2118,IMDb,tt4607548,2026-11-30
5819,2910,7.8,2318,IMDb,tt4451800,2026-11-30
5821,2911,7.5,2114,IMDb,tt4451798,2026-11-30
5823,2912,8.3,2607,IMDb,tt4451794,2026-11-30
5825,2913,6.9,3109,IMDb,tt4451802,2026-11-30
5827,2914,7.2,2151,IMDb,tt4509390,2026-11-30
5829,2915,8.9,3774,IMDb,tt4524344,2026-11-30
5831,2916,9.4,4919,IMDb,tt4542564,2026-11-30
5833,2917,7.3,2156,IMDb,tt4559132,2026-11-30
5835,2918,7.4,2188,IMDb,tt4578958,2026-11-30
5837,2919,7.6,2306,IMDb,tt4596116,2026-11-30
5839,2920,8.2,2496,IMDb,tt4616208,2026-11-30
5841,2921,7.7,2330,IMDb,tt4634128,2026-11-30
5843,2922,8.1,2582,IMDb,tt4654884,2026-11-30
5845,2923,8.9,3844,IMDb,tt4671746,2026-11-30
5847,2924,9.5,4978,IMDb,tt4689272,2026-11-30
5849,2925,9.2,4057,IMDb,tt4702504,2026-11-30
5851,2926,9.2,4698,IMDb,tt4720184,2026-11-30
5853,2927,9.7,6301,IMDb,tt4744462,2026-11-30
5855,2928,9.7,6989,IMDb,tt4771558,2026-11-30
5857,2929,9.6,5591,IMDb,tt4789474,2026-11-30
5859,2930,7.9,2675,IMDb,tt5816152,2026-11-30
5861,2931,8.0,2365,IMDb,tt5820188,2026-11-30
5863,2932,7.6,2222,IMDb,tt5832082,2026-11-30
5865,2933,7.8,2256,IMDb,tt5835914,2026-11-30
5867,2934,8.3,2390,IMDb,tt5844748,2026-11-30
5869,2935,7.3,2037,IMDb,tt5852198,2026-11-30
5871,2936,7.1,1993,IMDb,tt5856888,2026-11-30
5873,2937,7.3,2013,IMDb,tt5858250,2026-11-30
5875,2938,7.7,2202,IMDb,tt5858254,2026-11-30
5877,2939,9.0,3649,IMDb,tt5858256,2026-11-30
5879,2940,7.8,2200,IMDb,tt5858260,2026-11-30
5881,2941,8.5,2517,IMDb,tt5858262,2026-11-30
5883,2942,7.5,2164,IMDb,tt5858266,2026-11-30
5885,2943,7.8,2220,IMDb,tt5858268,2026-11-30
5887,2944,8.5,2543,IMDb,tt5871194,2026-11-30
5889,2945,7.6,2231,IMDb,tt5886024,2026-11-30
5891,2946,8.8,2859,IMDb,tt5903518,2026-11-30
5893,2947,7.2,2010,IMDb,tt5922592,2026-11-30
5895,2948,7.5,1988,IMDb,tt5940192,2026-11-30
5897,2949,7.1,1998,IMDb,tt5960032,2026-11-30
5899,2950,9.0,3500,IMDb,tt5981678,2026-11-30
5901,2951,9.5,4115,IMDb,tt6006306,2026-11-30
5903,2952,9.1,3781,IMDb,tt6028568,2026-11-30
5905,2953,9.6,4757,IMDb,tt6048392,2026-11-30
5907,2954,7.7,2172,IMDb,tt6067930,2026-11-30
5909,2955,6.2,3297,IMDb,tt6088804,2026-11-30
5911,2956,7.5,2030,IMDb,tt6112464,2026-11-30
5913,2957,7.8,2230,IMDb,tt6132602,2026-11-30
5915,2958,8.0,2263,IMDb,tt6152618,2026-11-30
5917,2959,7.8,2184,IMDb,tt6172974,2026-11-30
5919,2960,7.4,1967,IMDb,tt6196056,2026-11-30
5921,2961,7.7,2143,IMDb,tt6217138,2026-11-30
5923,2962,8.0,2233,IMDb,tt6237534,2026-11-30
5925,2963,8.8,2788,IMDb,tt6257184,2026-11-30
5927,2964,9.4,4131,IMDb,tt6273932,2026-11-30
5929,2965,9.6,4914,IMDb,tt6293842,2026-11-30
5931,2966,9.3,4068,IMDb,tt6319414,2026-11-30
5933,2967,9.5,4177,IMDb,tt6342250,2026-11-30
5935,2968,9.6,6636,IMDb,tt6358554,2026-11-30
5937,2969,8.6,3009,IMDb,tt8591978,2026-11-30
5939,2970,8.8,2797,IMDb,tt9118580,2026-11-30
5941,2971,8.2,2424,IMDb,tt9122552,2026-11-30
5943,2972,8.8,2649,IMDb,tt9157794,2026-11-30
5945,2973,8.1,2252,IMDb,tt9189980,2026-11-30
5947,2974,8.3,2485,IMDb,tt9226198,2026-11-30
5949,2975,8.6,2743,IMDb,tt9256910,2026-11-30
5951,2976,8.5,2482,IMDb,tt9256914,2026-11-30
5953,2977,7.8,2179,IMDb,tt9328016,2026-11-30
5955,2978,8.5,2460,IMDb,tt9363242,2026-11-30
5957,2979,8.5,2459,IMDb,tt9399160,2026-11-30
5959,2980,8.3,2398,IMDb,tt9436562,2026-11-30
5961,2981,8.5,2439,IMDb,tt9475554,2026-11-30
5963,2982,8.1,2248,IMDb,tt9547796,2026-11-30
5965,2983,9.2,3147,IMDb,tt9586204,2026-11-30
5967,2984,9.4,3916,IMDb,tt9626360,2026-11-30
5969,2985,7.7,2137,IMDb,tt9664476,2026-11-30
5971,2986,8.5,2491,IMDb,tt9703258,2026-11-30
5973,2987,9.0,3101,IMDb,tt9748058,2026-11-30
5975,2988,9.5,3936,IMDb,tt9789130,2026-11-30
5977,2989,9.6,4668,IMDb,tt9828236,2026-11-30
5979,2990,7.6,2126,IMDb,tt9905108,2026-11-30
5981,2991,8.0,2137,IMDb,tt10025922,2026-11-30
5983,2992,8.1,2243,IMDb,tt10064484,2026-11-30
5985,2993,8.7,2462,IMDb,tt10100874,2026-11-30
5987,2994,9.1,3456,IMDb,tt10135060,2026-11-30
5989,2995,9.5,4417,IMDb,tt10171738,2026-11-30
5991,2996,9.7,5828,IMDb,tt10207534,2026-11-30
5993,2997,8.2,2219,IMDb,tt10278438,2026-11-30
5995,2998,8.6,2451,IMDb,tt10312778,2026-11-30
5997,2999,9.1,3130,IMDb,tt10348526,2026-11-30
5999,3000,8.7,2500,IMDb,tt10383062,2026-11-30
6001,3001,9.5,4004,IMDb,tt10451068,2026-11-30
6003,3002,9.0,3060,IMDb,tt10451076,2026-11-30
6005,3003,9.3,3568,IMDb,tt10486668,2026-11-30
6007,3004,9.2,3130,IMDb,tt10524284,2026-11-30
6009,3005,9.6,4675,IMDb,tt10558688,2026-11-30
6011,3006,9.1,3398,IMDb,tt10592196,2026-11-30
6013,3007,8.8,3390,IMDb,tt10595698,2026-11-30
6015,3008,8.2,2925,IMDb,tt14391188,2026-11-30
6017,3009,8.2,2478,IMDb,tt16291814,2026-11-30
6019,3010,8.6,2549,IMDb,tt16291876,2026-11-30
6021,3011,8.7,2560,IMDb,tt16291888,2026-11-30
6023,3012,9.3,3510,IMDb,tt16291910,2026-11-30
6025,3013,8.0,2347,IMDb,tt16291928,2026-11-30
6027,3014,8.0,2315,IMDb,tt16291952,2026-11-30
6029,3015,8.4,2422,IMDb,tt16291974,2026-11-30
6031,3016,8.4,2418,IMDb,tt16291990,2026-11-30
6033,3017,8.4,2410,IMDb,tt16292010,2026-11-30
6035,3018,8.7,2482,IMDb,tt16292012,2026-11-30
6037,3019,9.2,3129,IMDb,tt16292028,2026-11-30
6039,3020,7.6,1744,IMDb,tt21200836,2026-11-30
6041,3021,8.1,1755,IMDb,tt21955142,2026-11-30
6045,3023,7.8,1707,IMDb,tt21955156,2026-11-30
6047,3024,7.3,1646,IMDb,tt21955160,2026-11-30
6049,3025,7.3,1639,IMDb,tt21955162,2026-11-30
6051,3026,7.5,1623,IMDb,tt21955164,2026-11-30
6053,3027,7.9,1701,IMDb,tt21955166,2026-11-30
6055,3028,8.5,1742,IMDb,tt21955168,2026-11-30
6057,3029,9.3,2589,IMDb,tt21955172,2026-11-30
6059,3030,8.1,1697,IMDb,tt21955174,2026-11-30
6061,3031,8.2,1720,IMDb,tt21955178,2026-11-30
6063,3032,7.7,1731,IMDb,tt23875674,2026-11-30
6065,3033,7.8,1688,IMDb,tt23875676,2026-11-30
6067,3034,7.8,1693,IMDb,tt23875680,2026-11-30
6069,3035,7.9,1691,IMDb,tt23875682,2026-11-30
6071,3036,8.6,1858,IMDb,tt23875686,2026-11-30
6073,3037,8.2,1874,IMDb,tt23875690,2026-11-30
6075,3038,9.6,3457,IMDb,tt23875694,2026-11-30
6077,3039,9.5,3010,IMDb,tt23875696,2026-11-30
6079,3040,8.7,2088,IMDb,tt23875698,2026-11-30
6081,3041,9.0,2620,IMDb,tt23875704,2026-11-30
6083,3042,9.5,3215,IMDb,tt23875702,2026-11-30
6085,3043,9.6,3765,IMDb,tt23875708,2026-11-30
6087,3044,9.8,6099,IMDb,tt23875710,2026-11-30
6089,3045,9.8,7485,IMDb,tt23875712,2026-11-30
6091,3046,7.9,405,IMDb,tt1415133,2026-11-30
6093,3047,7.7,338,IMDb,tt1780491,2026-11-30
6095,3048,8.3,379,IMDb,tt1944833,2026-11-30
6097,3049,7.6,270,IMDb,tt4034364,2026-11-30
6099,3050,7.3,258,IMDb,tt4044492,2026-11-30
6101,3051,7.5,247,IMDb,tt4044496,2026-11-30
6103,3052,7.8,250,IMDb,tt4044502,2026-11-30
6105,3053,7.3,277,IMDb,tt4049824,2026-11-30
6107,3054,7.6,251,IMDb,tt4049828,2026-11-30
6109,3055,7.6,222,IMDb,tt4049830,2026-11-30
6111,3056,7.4,212,IMDb,tt4049834,2026-11-30
6113,3057,7.6,227,IMDb,tt4064774,2026-11-30
6115,3058,7.7,202,IMDb,tt4064776,2026-11-30
6117,3059,8.0,228,IMDb,tt4064778,2026-11-30
6119,3060,8.2,227,IMDb,tt4064780,2026-11-30
6121,3061,8.2,204,IMDb,tt4107800,2026-11-30
6123,3062,8.2,201,IMDb,tt4107812,2026-11-30
6125,3063,8.1,240,IMDb,tt4107814,2026-11-30
6127,3064,8.7,799,IMDb,tt4107816,2026-11-30
6129,3065,7.5,192,IMDb,tt4107818,2026-11-30
6131,3066,7.7,176,IMDb,tt10645280,2026-11-30
6133,3067,8.1,190,IMDb,tt10645400,2026-11-30
6135,3068,8.2,206,IMDb,tt10645450,2026-11-30
6137,3069,8.5,307,IMDb,tt10645458,2026-11-30
6139,3070,8.0,281,IMDb,tt10645470,2026-11-30
6141,3071,7.9,256,IMDb,tt10645476,2026-11-30
6143,3072,8.4,280,IMDb,tt10645482,2026-11-30
6145,3073,7.3,159,IMDb,tt10645490,2026-11-30
6147,3074,7.5,157,IMDb,tt10645500,2026-11-30
6149,3075,7.6,161,IMDb,tt10645508,2026-11-30
6151,3076,7.5,158,IMDb,tt10645532,2026-11-30
6153,3077,7.8,185,IMDb,tt10645540,2026-11-30
6155,3078,7.7,208,IMDb,tt10645586,2026-11-30
6157,3079,7.5,153,IMDb,tt10645594,2026-11-30
6159,3080,8.0,251,IMDb,tt10645622,2026-11-30
6161,3081,8.0,259,IMDb,tt10645646,2026-11-30
6163,3082,7.8,144,IMDb,tt10645648,2026-11-30
6165,3083,8.1,154,IMDb,tt10645650,2026-11-30
6167,3084,8.0,161,IMDb,tt10645652,2026-11-30
6169,3085,8.3,203,IMDb,tt10645656,2026-11-30
6171,3086,7.9,175,IMDb,tt10645666,2026-11-30
6173,3087,7.8,146,IMDb,tt10645680,2026-11-30
6175,3088,8.3,205,IMDb,tt10645688,2026-11-30
6177,3089,8.6,244,IMDb,tt10648140,2026-11-30
6179,3090,8.8,381,IMDb,tt10648148,2026-11-30
6181,3091,9.3,956,IMDb,tt10648152,2026-11-30
6183,3092,7.6,174,IMDb,tt10648156,2026-11-30
6185,3093,7.7,185,IMDb,tt10648184,2026-11-30
6187,3094,7.6,182,IMDb,tt10648186,2026-11-30
6189,3095,8.0,143,IMDb,tt10651330,2026-11-30
6191,3096,8.4,194,IMDb,tt10651332,2026-11-30
6193,3097,7.9,144,IMDb,tt10651336,2026-11-30
6195,3098,8.6,227,IMDb,tt10651338,2026-11-30
6197,3099,8.9,718,IMDb,tt10651340,2026-11-30
6199,3100,9.0,734,IMDb,tt10651344,2026-11-30
6201,3101,8.1,194,IMDb,tt10651346,2026-11-30
6203,3102,8.8,371,IMDb,tt10651348,2026-11-30
6205,3103,8.9,712,IMDb,tt10651364,2026-11-30
6207,3104,9.7,2050,IMDb,tt10651366,2026-11-30
6209,3105,8.1,250,IMDb,tt10651372,2026-11-30
6211,3106,8.1,188,IMDb,tt10651376,2026-11-30
6213,3107,7.8,139,IMDb,tt10651404,2026-11-30
6215,3108,7.9,137,IMDb,tt10651406,2026-11-30
6217,3109,7.8,125,IMDb,tt10651410,2026-11-30
6219,3110,8.0,129,IMDb,tt10651412,2026-11-30
6221,3111,8.1,159,IMDb,tt10651418,2026-11-30
6223,3112,8.0,202,IMDb,tt10651424,2026-11-30
6225,3113,8.5,215,IMDb,tt10651426,2026-11-30
6227,3114,8.1,157,IMDb,tt10651432,2026-11-30
6229,3115,8.3,211,IMDb,tt10651438,2026-11-30
6231,3116,8.2,204,IMDb,tt10651442,2026-11-30
6233,3117,8.0,134,IMDb,tt10651444,2026-11-30
6235,3118,7.8,137,IMDb,tt10651446,2026-11-30
6237,3119,8.2,185,IMDb,tt10651450,2026-11-30
6239,3120,8.5,228,IMDb,tt10651454,2026-11-30
6241,3121,8.3,238,IMDb,tt10651462,2026-11-30
6243,3122,8.2,137,IMDb,tt10651464,2026-11-30
6245,3123,7.9,165,IMDb,tt10651466,2026-11-30
6247,3124,7.9,134,IMDb,tt10651470,2026-11-30
6249,3125,8.2,210,IMDb,tt10651472,2026-11-30
6251,3126,8.1,166,IMDb,tt10651478,2026-11-30
6253,3127,8.8,336,IMDb,tt10651488,2026-11-30
6255,3128,8.8,226,IMDb,tt10651490,2026-11-30
6257,3129,9.4,950,IMDb,tt10651492,2026-11-30
6259,3130,7.5,148,IMDb,tt10651494,2026-11-30
6261,3131,7.1,128,IMDb,tt10651498,2026-11-30
6263,3132,7.7,131,IMDb,tt10651504,2026-11-30
6265,3133,8.6,237,IMDb,tt10652930,2026-11-30
6267,3134,7.7,138,IMDb,tt10652932,2026-11-30
6269,3135,7.9,164,IMDb,tt10652936,2026-11-30
6271,3136,8.2,199,IMDb,tt10652938,2026-11-30
6273,3137,7.9,194,IMDb,tt10652946,2026-11-30
6275,3138,8.1,196,IMDb,tt10652950,2026-11-30
6277,3139,8.2,204,IMDb,tt10652954,2026-11-30
6279,3140,8.1,204,IMDb,tt10652958,2026-11-30
6281,3141,8.0,189,IMDb,tt10652962,2026-11-30
6283,3142,8.1,192,IMDb,tt10652964,2026-11-30
6285,3143,8.3,238,IMDb,tt10652966,2026-11-30
6287,3144,8.1,219,IMDb,tt10652968,2026-11-30
6289,3145,8.4,267,IMDb,tt10652970,2026-11-30
6291,3146,9.2,898,IMDb,tt10652974,2026-11-30
6293,3147,7.6,409,IMDb,tt0987600,2026-11-30
6295,3148,7.3,338,IMDb,tt0987598,2026-11-30
6297,3149,7.4,324,IMDb,tt0987595,2026-11-30
6299,3150,8.0,318,IMDb,tt0987596,2026-11-30
6301,3151,8.1,300,IMDb,tt0987597,2026-11-30
6303,3152,7.7,286,IMDb,tt0987599,2026-11-30
6305,3153,7.7,270,IMDb,tt0988489,2026-11-30
6307,3154,7.5,267,IMDb,tt0988487,2026-11-30
6309,3155,7.4,261,IMDb,tt0988482,2026-11-30
6311,3156,7.6,251,IMDb,tt0988475,2026-11-30
6313,3157,7.7,247,IMDb,tt0988485,2026-11-30
6315,3158,7.9,242,IMDb,tt0988488,2026-11-30
6317,3159,7.8,247,IMDb,tt0988483,2026-11-30
6319,3160,7.9,237,IMDb,tt0988490,2026-11-30
6321,3161,8.0,237,IMDb,tt0988480,2026-11-30
6323,3162,7.5,224,IMDb,tt0988481,2026-11-30
6325,3163,7.5,222,IMDb,tt0988486,2026-11-30
6327,3164,7.0,223,IMDb,tt0988476,2026-11-30
6329,3165,7.2,218,IMDb,tt0988484,2026-11-30
6331,3166,7.3,215,IMDb,tt0988478,2026-11-30
6333,3167,7.7,217,IMDb,tt0988477,2026-11-30
6335,3168,7.6,215,IMDb,tt0988479,2026-11-30
6337,3169,7.5,215,IMDb,tt0992554,2026-11-30
6339,3170,8.0,224,IMDb,tt0992557,2026-11-30
6341,3171,7.9,215,IMDb,tt0992555,2026-11-30
6343,3172,7.3,212,IMDb,tt0992556,2026-11-30
6345,3173,7.8,210,IMDb,tt0992553,2026-11-30
6347,3174,8.2,220,IMDb,tt0992551,2026-11-30
6349,3175,7.4,211,IMDb,tt0992558,2026-11-30
6351,3176,7.5,217,IMDb,tt0992552,2026-11-30
6353,3177,7.7,208,IMDb,tt0997007,2026-11-30
6355,3178,7.3,200,IMDb,tt0997006,2026-11-30
6357,3179,7.4,197,IMDb,tt0996843,2026-11-30
6359,3180,7.6,194,IMDb,tt0996844,2026-11-30
6361,3181,7.2,196,IMDb,tt0996841,2026-11-30
6363,3182,7.6,202,IMDb,tt0997009,2026-11-30
6365,3183,8.3,212,IMDb,tt0996840,2026-11-30
6367,3184,8.4,208,IMDb,tt0996837,2026-11-30
6369,3185,8.1,202,IMDb,tt0996842,2026-11-30
6371,3186,7.2,197,IMDb,tt0996838,2026-11-30
6373,3187,7.7,194,IMDb,tt1005882,2026-11-30
6375,3188,7.8,192,IMDb,tt1006996,2026-11-30
6377,3189,7.9,191,IMDb,tt1006995,2026-11-30
6379,3190,7.6,190,IMDb,tt1008787,2026-11-30
6381,3191,7.8,198,IMDb,tt1008795,2026-11-30
6383,3192,7.8,200,IMDb,tt1008789,2026-11-30
6385,3193,8.1,206,IMDb,tt1008800,2026-11-30
6387,3194,7.6,198,IMDb,tt1008786,2026-11-30
6389,3195,7.8,193,IMDb,tt1008782,2026-11-30
6391,3196,8.1,196,IMDb,tt1008798,2026-11-30
6393,3197,7.8,190,IMDb,tt1008797,2026-11-30
6395,3198,7.6,191,IMDb,tt1008783,2026-11-30
6397,3199,8.3,203,IMDb,tt1008799,2026-11-30
6399,3200,7.6,186,IMDb,tt1008792,2026-11-30
6401,3201,7.2,188,IMDb,tt1008810,2026-11-30
6403,3202,8.3,210,IMDb,tt1008802,2026-11-30
6405,3203,8.5,225,IMDb,tt1008796,2026-11-30
6407,3204,8.4,210,IMDb,tt1008804,2026-11-30
6409,3205,7.8,189,IMDb,tt1008809,2026-11-30
6411,3206,7.8,192,IMDb,tt1008790,2026-11-30
6413,3207,7.8,187,IMDb,tt1008794,2026-11-30
6415,3208,7.8,189,IMDb,tt1008805,2026-11-30
6417,3209,7.6,185,IMDb,tt1008788,2026-11-30
6419,3210,7.5,185,IMDb,tt1008803,2026-11-30
6421,3211,8.0,196,IMDb,tt1008807,2026-11-30
6423,3212,8.6,219,IMDb,tt1008781,2026-11-30
6425,3213,8.5,224,IMDb,tt1008801,2026-11-30
6427,3214,7.6,196,IMDb,tt1008784,2026-11-30
6429,3215,7.7,197,IMDb,tt1008785,2026-11-30
6431,3216,8.3,204,IMDb,tt1008808,2026-11-30
6433,3217,8.3,200,IMDb,tt1008793,2026-11-30
6435,3218,8.7,239,IMDb,tt1008791,2026-11-30
6437,3219,8.5,208,IMDb,tt1008806,2026-11-30
6439,3220,7.4,195,IMDb,tt0997008,2026-11-30
6441,3221,7.2,178,IMDb,tt0998954,2026-11-30
6443,3222,7.2,172,IMDb,tt0998967,2026-11-30
6445,3223,7.6,171,IMDb,tt0998968,2026-11-30
6447,3224,7.3,170,IMDb,tt0998962,2026-11-30
6449,3225,7.4,168,IMDb,tt0998944,2026-11-30
6451,3226,7.5,166,IMDb,tt0998956,2026-11-30
6453,3227,7.5,166,IMDb,tt0998949,2026-11-30
6455,3228,7.7,166,IMDb,tt0998970,2026-11-30
6457,3229,7.4,169,IMDb,tt0998945,2026-11-30
6459,3230,7.6,168,IMDb,tt0998974,2026-11-30
6461,3231,7.9,169,IMDb,tt0998960,2026-11-30
6463,3232,7.7,168,IMDb,tt0998951,2026-11-30
6465,3233,7.5,168,IMDb,tt0998969,2026-11-30
6467,3234,7.6,166,IMDb,tt0998955,2026-11-30
6469,3235,7.4,164,IMDb,tt0998958,2026-11-30
6471,3236,7.6,165,IMDb,tt0998950,2026-11-30
6473,3237,7.5,162,IMDb,tt0998972,2026-11-30
6475,3238,7.5,161,IMDb,tt0998979,2026-11-30
6477,3239,7.6,165,IMDb,tt0998947,2026-11-30
6479,3240,7.7,166,IMDb,tt0998966,2026-11-30
6481,3241,7.6,162,IMDb,tt0998961,2026-11-30
6483,3242,8.0,165,IMDb,tt0998973,2026-11-30
6485,3243,8.3,168,IMDb,tt0998976,2026-11-30
6487,3244,7.6,166,IMDb,tt0998964,2026-11-30
6489,3245,7.2,164,IMDb,tt0998943,2026-11-30
6491,3246,7.4,168,IMDb,tt0996839,2026-11-30
6493,3247,7.4,163,IMDb,tt0998978,2026-11-30
6495,3248,7.6,163,IMDb,tt0998975,2026-11-30
6497,3249,7.6,162,IMDb,tt0998946,2026-11-30
6499,3250,7.5,156,IMDb,tt0998971,2026-11-30
6501,3251,7.7,157,IMDb,tt0998948,2026-11-30
6503,3252,7.7,155,IMDb,tt0998980,2026-11-30
6505,3253,7.5,155,IMDb,tt0998965,2026-11-30
6507,3254,7.6,154,IMDb,tt0998957,2026-11-30
6509,3255,7.6,153,IMDb,tt0998953,2026-11-30
6511,3256,7.6,154,IMDb,tt0998963,2026-11-30
6513,3257,7.8,155,IMDb,tt0998977,2026-11-30
6515,3258,7.7,154,IMDb,tt0998952,2026-11-30
6517,3259,8.1,156,IMDb,tt0998959,2026-11-30
6519,3260,8.2,166,IMDb,tt0990240,2026-11-30
6521,3261,7.6,4913,IMDb,tt7462664,2026-11-30
6523,3262,7.4,3350,IMDb,tt7462668,2026-11-30
6525,3263,7.0,2908,IMDb,tt7551020,2026-11-30
6527,3264,7.9,2920,IMDb,tt7595150,2026-11-30
6529,3265,7.9,2853,IMDb,tt7595146,2026-11-30
6531,3266,7.8,2672,IMDb,tt7606384,2026-11-30
6533,3267,7.5,2585,IMDb,tt7633298,2026-11-30
6535,3268,6.8,2505,IMDb,tt7659024,2026-11-30
6537,3269,7.6,2441,IMDb,tt7683648,2026-11-30
6539,3270,7.8,2410,IMDb,tt7715634,2026-11-30
6541,3271,6.9,2310,IMDb,tt7739812,2026-11-30
6543,3272,7.2,2267,IMDb,tt7767906,2026-11-30
6545,3273,7.3,2170,IMDb,tt7818398,2026-11-30
6547,3274,7.5,2251,IMDb,tt7862740,2026-11-30
6549,3275,7.8,2243,IMDb,tt7879168,2026-11-30
6551,3276,8.1,2273,IMDb,tt7916512,2026-11-30
6553,3277,8.5,2500,IMDb,tt7961332,2026-11-30
6555,3278,8.1,2251,IMDb,tt7993794,2026-11-30
6557,3279,7.8,2179,IMDb,tt8002504,2026-11-30
6559,3280,7.9,2228,IMDb,tt8040372,2026-11-30
6561,3281,8.1,2178,IMDb,tt8081160,2026-11-30
6563,3282,7.8,2112,IMDb,tt8113398,2026-11-30
6565,3283,7.9,2102,IMDb,tt8131734,2026-11-30
6567,3284,7.7,2058,IMDb,tt8174088,2026-11-30
6569,3285,8.3,2169,IMDb,tt8228584,2026-11-30
6571,3286,8.6,2315,IMDb,tt8278698,2026-11-30
6573,3287,7.8,2045,IMDb,tt8278700,2026-11-30
6575,3288,7.5,2040,IMDb,tt8313350,2026-11-30
6577,3289,5.3,1951,IMDb,tt8339736,2026-11-30
6579,3290,7.2,2020,IMDb,tt8357634,2026-11-30
6581,3291,7.2,2005,IMDb,tt8396164,2026-11-30
6583,3292,7.6,1979,IMDb,tt8435882,2026-11-30
6585,3293,8.3,2128,IMDb,tt8451494,2026-11-30
6587,3294,9.1,3021,IMDb,tt8480422,2026-11-30
6589,3295,9.2,3061,IMDb,tt8537568,2026-11-30
6591,3296,8.8,2409,IMDb,tt8556284,2026-11-30
6593,3297,9.0,2677,IMDb,tt8581854,2026-11-30
6595,3298,7.8,1990,IMDb,tt8644436,2026-11-30
6597,3299,7.7,1947,IMDb,tt8690622,2026-11-30
6599,3300,7.0,1917,IMDb,tt8690624,2026-11-30
6601,3301,7.3,1896,IMDb,tt8720288,2026-11-30
6603,3302,7.2,1886,IMDb,tt8748648,2026-11-30
6605,3303,7.6,1934,IMDb,tt8780232,2026-11-30
6607,3304,8.4,2146,IMDb,tt8807486,2026-11-30
6609,3305,8.2,2120,IMDb,tt8847392,2026-11-30
6611,3306,9.0,2640,IMDb,tt8881210,2026-11-30
6613,3307,8.7,2306,IMDb,tt8929726,2026-11-30
6615,3308,8.9,2486,IMDb,tt8976852,2026-11-30
6617,3309,9.6,4554,IMDb,tt9032188,2026-11-30
6619,3310,7.7,2041,IMDb,tt9032190,2026-11-30
6621,3311,7.5,1887,IMDb,tt9118272,2026-11-30
6623,3312,7.8,2166,IMDb,tt9150376,2026-11-30
6625,3313,8.0,1998,IMDb,tt9150382,2026-11-30
6627,3314,8.2,2105,IMDb,tt9150388,2026-11-30
6629,3315,6.7,1830,IMDb,tt9170250,2026-11-30
6631,3316,6.9,1810,IMDb,tt9204812,2026-11-30
6633,3317,7.5,1837,IMDb,tt9248580,2026-11-30
6635,3318,7.7,1822,IMDb,tt9286716,2026-11-30
6637,3319,8.5,2077,IMDb,tt9318504,2026-11-30
6639,3320,8.1,1864,IMDb,tt9541576,2026-11-30
6641,3321,8.3,1940,IMDb,tt9546750,2026-11-30
6643,3322,8.3,2052,IMDb,tt9736996,2026-11-30
6645,3323,9.3,3489,IMDb,tt10074930,2026-11-30
6647,3324,8.8,2420,IMDb,tt10074932,2026-11-30
6649,3325,7.7,1833,IMDb,tt10074934,2026-11-30
6651,3326,5.6,1695,IMDb,tt10074936,2026-11-30
6653,3327,7.2,1753,IMDb,tt10074938,2026-11-30
6655,3328,6.8,1642,IMDb,tt10074940,2026-11-30
6657,3329,7.2,1728,IMDb,tt10074942,2026-11-30
6659,3330,7.9,1885,IMDb,tt10074944,2026-11-30
6661,3331,7.9,1846,IMDb,tt10090840,2026-11-30
6663,3332,7.5,1798,IMDb,tt10090850,2026-11-30
6665,3333,7.5,1770,IMDb,tt10074812,2026-11-30
6667,3334,7.9,1810,IMDb,tt10125630,2026-11-30
6669,3335,7.8,1787,IMDb,tt10125634,2026-11-30
6671,3336,7.4,1756,IMDb,tt10042668,2026-11-30
6673,3337,8.1,1861,IMDb,tt10125638,2026-11-30
6675,3338,7.8,1796,IMDb,tt10125642,2026-11-30
6677,3339,7.8,1777,IMDb,tt10199064,2026-11-30
6679,3340,9.5,4111,IMDb,tt10199068,2026-11-30
6681,3341,8.6,2083,IMDb,tt10273670,2026-11-30
6683,3342,2.8,2298,IMDb,tt10273674,2026-11-30
6685,3343,8.9,2417,IMDb,tt10373690,2026-11-30
6687,3344,9.3,2870,IMDb,tt10373694,2026-11-30
6689,3345,7.1,1677,IMDb,tt10493898,2026-11-30
6691,3346,7.2,1655,IMDb,tt10493908,2026-11-30
6693,3347,7.5,1730,IMDb,tt10493924,2026-11-30
6695,3348,7.6,1731,IMDb,tt10521514,2026-11-30
6697,3349,7.7,1761,IMDb,tt10577700,2026-11-30
6699,3350,8.2,1916,IMDb,tt10577702,2026-11-30
6701,3351,9.3,2945,IMDb,tt10676738,2026-11-30
6703,3352,9.5,3452,IMDb,tt10676764,2026-11-30
6705,3353,9.8,7006,IMDb,tt10731706,2026-11-30
6707,3354,9.3,2708,IMDb,tt10731708,2026-11-30
6709,3355,8.3,1983,IMDb,tt10759868,2026-11-30
6711,3356,8.6,2005,IMDb,tt10800320,2026-11-30
6713,3357,8.4,1942,IMDb,tt10840004,2026-11-30
6715,3358,8.6,2021,IMDb,tt10944656,2026-11-30
6717,3359,9.1,2526,IMDb,tt10944664,2026-11-30
6719,3360,9.7,5755,IMDb,tt10944666,2026-11-30
6721,3361,8.2,1928,IMDb,tt10988092,2026-11-30
6723,3362,6.6,1719,IMDb,tt10988212,2026-11-30
6725,3363,7.6,2164,IMDb,tt11037126,2026-11-30
6727,3364,8.8,2448,IMDb,tt11052300,2026-11-30
6729,3365,8.0,2064,IMDb,tt11091198,2026-11-30
6731,3366,7.6,1963,IMDb,tt11127048,2026-11-30
6733,3367,8.2,2066,IMDb,tt11167228,2026-11-30
6735,3368,9.1,2988,IMDb,tt11201380,2026-11-30
6737,3369,8.4,2066,IMDb,tt11271960,2026-11-30
6739,3370,8.2,1975,IMDb,tt11271484,2026-11-30
6741,3371,8.1,2052,IMDb,tt11310118,2026-11-30
6743,3372,8.5,2095,IMDb,tt11375712,2026-11-30
6745,3373,9.0,2590,IMDb,tt11383130,2026-11-30
6747,3374,9.1,2640,IMDb,tt11422890,2026-11-30
6749,3375,9.6,4080,IMDb,tt11474208,2026-11-30
6751,3376,9.2,2803,IMDb,tt11492308,2026-11-30
6753,3377,9.5,3182,IMDb,tt11566578,2026-11-30
6755,3378,9.6,3563,IMDb,tt11566784,2026-11-30
6757,3379,9.7,6103,IMDb,tt11566794,2026-11-30
6759,3380,9.3,2807,IMDb,tt11566798,2026-11-30
6761,3381,8.5,2159,IMDb,tt11566808,2026-11-30
6763,3382,8.6,2215,IMDb,tt11566814,2026-11-30
6765,3383,4.5,1881,IMDb,tt11566822,2026-11-30
6767,3384,4.3,1868,IMDb,tt11566828,2026-11-30
6769,3385,6.6,1711,IMDb,tt11566856,2026-11-30
6771,3386,7.7,1927,IMDb,tt11566862,2026-11-30
6773,3387,7.6,1845,IMDb,tt11566868,2026-11-30
6775,3388,8.4,2020,IMDb,tt11566872,2026-11-30
6777,3389,8.2,1954,IMDb,tt11566874,2026-11-30
6779,3390,7.6,1738,IMDb,tt11566882,2026-11-30
6781,3391,7.2,1664,IMDb,tt11566884,2026-11-30
6783,3392,7.3,1676,IMDb,tt11566914,2026-11-30
6785,3393,7.3,1661,IMDb,tt11566918,2026-11-30
6787,3394,6.3,1612,IMDb,tt11566922,2026-11-30
6789,3395,7.1,1633,IMDb,tt11566926,2026-11-30
6791,3396,6.6,1654,IMDb,tt11566928,2026-11-30
6793,3397,6.1,1613,IMDb,tt11566934,2026-11-30
6795,3398,7.1,1685,IMDb,tt11566938,2026-11-30
6797,3399,6.4,1594,IMDb,tt11566940,2026-11-30
6799,3400,6.6,1576,IMDb,tt11566950,2026-11-30
6801,3401,6.8,1573,IMDb,tt11566954,2026-11-30
6803,3402,6.8,1499,IMDb,tt11566956,2026-11-30
6805,3403,6.7,1505,IMDb,tt11566958,2026-11-30
6807,3404,6.6,1501,IMDb,tt11566962,2026-11-30
6809,3405,7.3,1541,IMDb,tt11566972,2026-11-30
6811,3406,6.6,1505,IMDb,tt11566974,2026-11-30
6813,3407,6.3,1504,IMDb,tt11566980,2026-11-30
6815,3408,7.2,1552,IMDb,tt11566988,2026-11-30
6817,3409,6.2,1526,IMDb,tt11566992,2026-11-30
6819,3410,6.7,1589,IMDb,tt11566998,2026-11-30
6821,3411,9.2,3050,IMDb,tt11567004,2026-11-30
6823,3412,6.6,1592,IMDb,tt11567012,2026-11-30
6825,3413,7.2,1572,IMDb,tt11567018,2026-11-30
6827,3414,7.6,1673,IMDb,tt13436778,2026-11-30
6829,3415,7.5,2968,IMDb,tt13451776,2026-11-30
6831,3416,8.4,2986,IMDb,tt13581616,2026-11-30
6833,3417,7.1,2776,IMDb,tt13581650,2026-11-30
6835,3418,9.0,4208,IMDb,tt13611042,2026-11-30
6837,3419,7.2,2928,IMDb,tt13654314,2026-11-30
6839,3420,9.1,3992,IMDb,tt13654316,2026-11-30
6841,3421,9.5,4885,IMDb,tt13654318,2026-11-30
6843,3422,9.6,6517,IMDb,tt13891988,2026-11-30
6845,3423,9.5,5288,IMDb,tt13891992,2026-11-30
6847,3424,8.4,3573,IMDb,tt13892050,2026-11-30
6849,3425,8.9,4141,IMDb,tt13892048,2026-11-30
6851,3426,9.7,9759,IMDb,tt13976780,2026-11-30
6853,3427,9.8,12463,IMDb,tt13989180,2026-11-30
6855,3428,9.2,4522,IMDb,tt14014104,2026-11-30
6857,3429,9.2,4394,IMDb,tt14017094,2026-11-30
6859,3430,9.7,8943,IMDb,tt14017100,2026-11-30
6861,3431,7.5,3878,IMDb,tt2054520,2026-11-30
6863,3432,7.5,3372,IMDb,tt2055380,2026-11-30
6865,3433,7.6,3233,IMDb,tt2055378,2026-11-30
6867,3434,7.2,3144,IMDb,tt2055377,2026-11-30
6869,3435,8.0,3131,IMDb,tt2055379,2026-11-30
6871,3436,7.6,3039,IMDb,tt2054519,2026-11-30
6873,3437,8.3,3104,IMDb,tt2156191,2026-11-30
6875,3438,8.1,2967,IMDb,tt2161049,2026-11-30
6877,3439,8.3,3041,IMDb,tt2161051,2026-11-30
6879,3440,7.9,2955,IMDb,tt2156189,2026-11-30
6881,3441,8.3,3015,IMDb,tt2157965,2026-11-30
6883,3442,9.3,4250,IMDb,tt2157963,2026-11-30
6885,3443,9.2,3798,IMDb,tt2156199,2026-11-30
6887,3444,9.2,3660,IMDb,tt2157969,2026-11-30
6889,3445,8.4,3017,IMDb,tt2156201,2026-11-30
6891,3446,9.4,3992,IMDb,tt2156205,2026-11-30
6893,3447,8.5,3027,IMDb,tt2156197,2026-11-30
6895,3448,8.0,3018,IMDb,tt2156195,2026-11-30
6897,3449,8.7,3182,IMDb,tt2161047,2026-11-30
6899,3450,9.2,3647,IMDb,tt2156193,2026-11-30
6901,3451,8.9,3365,IMDb,tt2157967,2026-11-30
6903,3452,9.7,5917,IMDb,tt2157961,2026-11-30
6905,3453,9.5,4488,IMDb,tt2156203,2026-11-30
6907,3454,9.7,5795,IMDb,tt2157959,2026-11-30
6909,3455,8.1,1866,IMDb,tt2269322,2026-11-30
6911,3456,7.7,1581,IMDb,tt2300828,2026-11-30
6913,3457,7.9,1600,IMDb,tt2350352,2026-11-30
6915,3458,7.7,1439,IMDb,tt2358930,2026-11-30
6917,3459,7.3,1382,IMDb,tt2359114,2026-11-30
6919,3460,7.4,1349,IMDb,tt2358932,2026-11-30
6921,3461,7.6,1350,IMDb,tt2358956,2026-11-30
6923,3462,7.6,1316,IMDb,tt2358978,2026-11-30
6925,3463,8.5,1555,IMDb,tt2358966,2026-11-30
6927,3464,8.2,1446,IMDb,tt2378676,2026-11-30
6929,3465,7.2,1313,IMDb,tt2412866,2026-11-30
6931,3466,7.7,1314,IMDb,tt2416030,2026-11-30
6933,3467,7.9,1262,IMDb,tt2416032,2026-11-30
6935,3468,8.9,1966,IMDb,tt2416034,2026-11-30
6937,3469,7.2,1193,IMDb,tt2470636,2026-11-30
6939,3470,7.1,1131,IMDb,tt2470640,2026-11-30
6941,3471,7.0,1094,IMDb,tt2470646,2026-11-30
6943,3472,6.7,1098,IMDb,tt2483934,2026-11-30
6945,3473,7.0,1073,IMDb,tt2508620,2026-11-30
6947,3474,7.4,1088,IMDb,tt2508624,2026-11-30
6949,3475,6.7,1087,IMDb,tt2508626,2026-11-30
6951,3476,7.5,1088,IMDb,tt2508628,2026-11-30
6953,3477,7.6,1082,IMDb,tt2508630,2026-11-30
6955,3478,7.6,1149,IMDb,tt2599286,2026-11-30
6957,3479,7.6,1183,IMDb,tt2599288,2026-11-30
6959,3480,7.1,944,IMDb,tt3849226,2026-11-30
6961,3481,7.5,853,IMDb,tt3867034,2026-11-30
6963,3482,7.2,828,IMDb,tt3867036,2026-11-30
6965,3483,7.6,859,IMDb,tt3898612,2026-11-30
6967,3484,7.8,822,IMDb,tt3898614,2026-11-30
6969,3485,7.8,811,IMDb,tt3952038,2026-11-30
6971,3486,6.9,800,IMDb,tt3961716,2026-11-30
6973,3487,7.7,795,IMDb,tt3961688,2026-11-30
6975,3488,8.1,824,IMDb,tt3980654,2026-11-30
6977,3489,7.6,806,IMDb,tt4004586,2026-11-30
6979,3490,7.2,780,IMDb,tt4021082,2026-11-30
6981,3491,7.6,786,IMDb,tt4041930,2026-11-30
6983,3492,7.9,854,IMDb,tt4071016,2026-11-30
6985,3493,7.4,794,IMDb,tt4071020,2026-11-30
6987,3494,6.2,780,IMDb,tt4086822,2026-11-30
6989,3495,6.5,763,IMDb,tt4151772,2026-11-30
6991,3496,6.7,754,IMDb,tt4151774,2026-11-30
6993,3497,6.8,745,IMDb,tt4151780,2026-11-30
6995,3498,7.2,747,IMDb,tt4228600,2026-11-30
6997,3499,7.2,741,IMDb,tt4228602,2026-11-30
6999,3500,7.5,747,IMDb,tt4275960,2026-11-30
7001,3501,7.8,784,IMDb,tt4275966,2026-11-30
7003,3502,7.5,763,IMDb,tt4275970,2026-11-30
7005,3503,8.5,1077,IMDb,tt4286304,2026-11-30
7007,3504,7.9,879,IMDb,tt8565168,2026-11-30
7009,3505,7.7,683,IMDb,tt8994096,2026-11-30
7011,3506,7.7,664,IMDb,tt8994098,2026-11-30
7013,3507,8.2,688,IMDb,tt8994100,2026-11-30
7015,3508,7.4,642,IMDb,tt8994104,2026-11-30
7017,3509,7.4,689,IMDb,tt8994106,2026-11-30
7019,3510,7.7,623,IMDb,tt8994110,2026-11-30
7021,3511,7.8,631,IMDb,tt8994112,2026-11-30
7023,3512,7.5,617,IMDb,tt8994114,2026-11-30
7025,3513,8.8,935,IMDb,tt8994118,2026-11-30
7027,3514,7.5,613,IMDb,tt8994120,2026-11-30
7029,3515,8.0,621,IMDb,tt8994122,2026-11-30
7031,3516,7.4,612,IMDb,tt9466210,2026-11-30
7033,3517,7.9,620,IMDb,tt9466212,2026-11-30
7035,3518,8.2,637,IMDb,tt9466214,2026-11-30
7037,3519,8.2,634,IMDb,tt9466216,2026-11-30
7039,3520,7.9,614,IMDb,tt9466218,2026-11-30
7041,3521,8.2,641,IMDb,tt9466220,2026-11-30
7043,3522,8.0,626,IMDb,tt9466224,2026-11-30
7045,3523,7.6,599,IMDb,tt9466226,2026-11-30
7047,3524,8.0,620,IMDb,tt9466228,2026-11-30
7049,3525,7.8,620,IMDb,tt9466230,2026-11-30
7051,3526,7.8,633,IMDb,tt9466232,2026-11-30
7053,3527,8.6,869,IMDb,tt9769386,2026-11-30
7055,3528,8.0,699,IMDb,tt11008694,2026-11-30
7057,3529,7.8,625,IMDb,tt11075874,2026-11-30
7059,3530,7.6,604,IMDb,tt11075876,2026-11-30
7061,3531,7.8,612,IMDb,tt11075878,2026-11-30
7063,3532,7.8,603,IMDb,tt11198878,2026-11-30
7065,3533,8.5,693,IMDb,tt11198880,2026-11-30
7067,3534,8.1,599,IMDb,tt11248050,2026-11-30
7069,3535,8.3,605,IMDb,tt11248052,2026-11-30
7071,3536,8.7,725,IMDb,tt11323546,2026-11-30
7073,3537,8.1,626,IMDb,tt11323550,2026-11-30
7075,3538,8.2,614,IMDb,tt11323552,2026-11-30
7077,3539,8.4,669,IMDb,tt11323554,2026-11-30
7079,3540,7.8,607,IMDb,tt11886248,2026-11-30
7081,3541,8.8,818,IMDb,tt12692488,2026-11-30
7083,3542,7.8,559,IMDb,tt12692498,2026-11-30
7085,3543,7.5,554,IMDb,tt12771910,2026-11-30
7087,3544,7.9,579,IMDb,tt12801162,2026-11-30
7089,3545,8.6,712,IMDb,tt12801166,2026-11-30
7091,3546,8.3,638,IMDb,tt12898078,2026-11-30
7093,3547,8.4,664,IMDb,tt12941840,2026-11-30
7095,3548,7.4,542,IMDb,tt12993092,2026-11-30
7097,3549,7.6,541,IMDb,tt13034284,2026-11-30
7099,3550,7.7,580,IMDb,tt13034286,2026-11-30
7101,3551,9.1,3447,IMDb,tt9139770,2026-11-30
7103,3552,8.5,2493,IMDb,tt9378948,2026-11-30
7105,3553,8.3,2344,IMDb,tt9454480,2026-11-30
7107,3554,8.7,2393,IMDb,tt9454482,2026-11-30
7109,3555,8.6,2317,IMDb,tt9454484,2026-11-30
7111,3556,8.4,2253,IMDb,tt9454486,2026-11-30
7113,3557,8.2,2202,IMDb,tt9454488,2026-11-30
7115,3558,9.2,2602,IMDb,tt9454492,2026-11-30
7117,3559,8.9,2398,IMDb,tt9454496,2026-11-30
7119,3560,9.3,2769,IMDb,tt9454500,2026-11-30
7121,3561,9.5,3687,IMDb,tt9454502,2026-11-30
7123,3562,9.7,7446,IMDb,tt9583206,2026-11-30
7125,3563,8.2,2038,IMDb,tt10098602,2026-11-30
7127,3564,7.8,1658,IMDb,tt13796372,2026-11-30
7129,3565,7.5,1615,IMDb,tt13796506,2026-11-30
7131,3566,6.9,1587,IMDb,tt13796540,2026-11-30
7133,3567,6.4,1621,IMDb,tt13871954,2026-11-30
7135,3568,6.4,1370,IMDb,tt13940612,2026-11-30
7137,3569,6.5,1235,IMDb,tt13985246,2026-11-30
7139,3570,7.7,1450,IMDb,tt13985282,2026-11-30
7141,3571,6.1,1254,IMDb,tt14161104,2026-11-30
7143,3572,6.1,1402,IMDb,tt14161114,2026-11-30
7145,3573,2.8,3674,IMDb,tt14161118,2026-11-30
\.
DELETE FROM public.avaliacao_publico WHERE fonte = 'MyAnimeList';
INSERT INTO public.avaliacao_publico (id_avaliacao, id_episodio, nota, num_votos, fonte, imdb_id_episodio, data_coleta) SELECT id_avaliacao, id_episodio, nota, num_votos, fonte, imdb_id_episodio, data_coleta FROM carga_avaliacao_publico ON CONFLICT (id_avaliacao) DO UPDATE SET id_episodio = excluded.id_episodio, nota = excluded.nota, num_votos = excluded.num_votos, fonte = excluded.fonte, imdb_id_episodio = excluded.imdb_id_episodio, data_coleta = excluded.data_coleta;
CREATE OR REPLACE VIEW public.vw_dataset_analitico_arcos AS
SELECT a.titulo AS anime, es.nome AS estudio, ar.id_arco, ar.nome AS arco, ar.ordem_cronologica,
 ar.qtd_episodios AS duracao_episodios, extract(quarter from min(e.data_exibicao)) AS trimestre_estreia,
 round(100.0 * count(*) FILTER (WHERE e.tipo_canonico='Filler') / count(*),1) AS pct_fillers,
 sum(coalesce(p.n,0))::bigint AS novos_personagens,
 round(sum(coalesce(p.n,0))/nullif(ar.qtd_episodios,0),3) AS densidade_personagens_ep,
 round(avg(av.nota),2) AS nota_media_arco, round(avg(av.num_votos),0) AS media_votos_ep
FROM public.arco ar JOIN public.anime a USING(id_anime) JOIN public.estudio es USING(id_estudio)
JOIN public.episodio e USING(id_arco)
LEFT JOIN (SELECT id_episodio_estreia, count(*) AS n FROM public.personagem WHERE id_personagem_original IS NULL GROUP BY 1) p
 ON p.id_episodio_estreia=e.id_episodio
LEFT JOIN public.avaliacao_publico av ON av.id_episodio=e.id_episodio AND av.fonte='IMDb'
GROUP BY a.titulo,es.nome,ar.id_arco ORDER BY a.titulo,ar.ordem_cronologica;
SELECT setval(pg_get_serial_sequence('public.arco','id_arco'), max(id_arco)) FROM public.arco;
SELECT setval(pg_get_serial_sequence('public.avaliacao_publico','id_avaliacao'), max(id_avaliacao)) FROM public.avaliacao_publico;
SELECT setval(pg_get_serial_sequence('public.episodio','id_episodio'), max(id_episodio)) FROM public.episodio;
SELECT setval(pg_get_serial_sequence('public.personagem','id_personagem'), max(id_personagem)) FROM public.personagem;
SELECT setval(pg_get_serial_sequence('public.anime','id_anime'), max(id_anime)) FROM public.anime;
SELECT setval(pg_get_serial_sequence('public.emissora','id_emissora'), max(id_emissora)) FROM public.emissora;
SELECT setval(pg_get_serial_sequence('public.estudio','id_estudio'), max(id_estudio)) FROM public.estudio;
COMMIT;
