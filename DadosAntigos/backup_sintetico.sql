--
-- PostgreSQL database dump
--

\restrict 6bv1uVawzh4ItF2VMWmbDKRTeerPttsrrTwBb6dSRkAvhVCWvUXr9IqAufd0fCh

-- Dumped from database version 16.15 (Ubuntu 16.15-0ubuntu0.24.04.1)
-- Dumped by pg_dump version 16.15 (Ubuntu 16.15-0ubuntu0.24.04.1)

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- Name: anime; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.anime (
    id_anime integer NOT NULL,
    id_estudio integer NOT NULL,
    titulo character varying(150) NOT NULL,
    data_estreia date,
    data_encerramento date,
    material_origem character varying(50)
);


ALTER TABLE public.anime OWNER TO postgres;

--
-- Name: anime_id_anime_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.anime_id_anime_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.anime_id_anime_seq OWNER TO postgres;

--
-- Name: anime_id_anime_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.anime_id_anime_seq OWNED BY public.anime.id_anime;


--
-- Name: arco; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.arco (
    id_arco integer NOT NULL,
    id_anime integer NOT NULL,
    nome character varying(150) NOT NULL,
    tema_central character varying(200),
    ordem_cronologica integer,
    qtd_episodios integer,
    tempo_decorrido_dias integer
);


ALTER TABLE public.arco OWNER TO postgres;

--
-- Name: arco_id_arco_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.arco_id_arco_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.arco_id_arco_seq OWNER TO postgres;

--
-- Name: arco_id_arco_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.arco_id_arco_seq OWNED BY public.arco.id_arco;


--
-- Name: avaliacao_publico; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.avaliacao_publico (
    id_avaliacao integer NOT NULL,
    id_episodio integer NOT NULL,
    nota numeric(4,2),
    num_votos integer,
    fonte character varying(50),
    CONSTRAINT avaliacao_publico_nota_check CHECK (((nota >= (0)::numeric) AND (nota <= (10)::numeric)))
);


ALTER TABLE public.avaliacao_publico OWNER TO postgres;

--
-- Name: avaliacao_publico_id_avaliacao_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.avaliacao_publico_id_avaliacao_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.avaliacao_publico_id_avaliacao_seq OWNER TO postgres;

--
-- Name: avaliacao_publico_id_avaliacao_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.avaliacao_publico_id_avaliacao_seq OWNED BY public.avaliacao_publico.id_avaliacao;


--
-- Name: emissora; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.emissora (
    id_emissora integer NOT NULL,
    nome character varying(100) NOT NULL,
    horario_exibicao character varying(50)
);


ALTER TABLE public.emissora OWNER TO postgres;

--
-- Name: emissora_id_emissora_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.emissora_id_emissora_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.emissora_id_emissora_seq OWNER TO postgres;

--
-- Name: emissora_id_emissora_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.emissora_id_emissora_seq OWNED BY public.emissora.id_emissora;


--
-- Name: episodio; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.episodio (
    id_episodio integer NOT NULL,
    id_arco integer NOT NULL,
    id_emissora integer,
    numero_geral integer NOT NULL,
    titulo_episodio character varying(200),
    data_exibicao date,
    tipo_canonico character varying(20),
    id_personagem integer,
    id_anime integer,
    id_episodio_estreia integer,
    nome character varying(50),
    faccao character varying(50),
    CONSTRAINT episodio_tipo_canonico_check CHECK (((tipo_canonico)::text = ANY ((ARRAY['Canonico'::character varying, 'Filler'::character varying, 'Misto'::character varying])::text[])))
);


ALTER TABLE public.episodio OWNER TO postgres;

--
-- Name: episodio_id_episodio_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.episodio_id_episodio_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.episodio_id_episodio_seq OWNER TO postgres;

--
-- Name: episodio_id_episodio_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.episodio_id_episodio_seq OWNED BY public.episodio.id_episodio;


--
-- Name: estudio; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.estudio (
    id_estudio integer NOT NULL,
    nome character varying(100) NOT NULL
);


ALTER TABLE public.estudio OWNER TO postgres;

--
-- Name: estudio_id_estudio_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.estudio_id_estudio_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.estudio_id_estudio_seq OWNER TO postgres;

--
-- Name: estudio_id_estudio_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.estudio_id_estudio_seq OWNED BY public.estudio.id_estudio;


--
-- Name: personagem; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.personagem (
    id_personagem integer NOT NULL,
    id_anime integer NOT NULL,
    id_episodio_estreia integer,
    nome character varying(120) NOT NULL,
    faccao character varying(100)
);


ALTER TABLE public.personagem OWNER TO postgres;

--
-- Name: personagem_id_personagem_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.personagem_id_personagem_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.personagem_id_personagem_seq OWNER TO postgres;

--
-- Name: personagem_id_personagem_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.personagem_id_personagem_seq OWNED BY public.personagem.id_personagem;


--
-- Name: vw_dataset_analitico_arcos; Type: VIEW; Schema: public; Owner: postgres
--

CREATE VIEW public.vw_dataset_analitico_arcos AS
 SELECT a.titulo AS anime,
    es.nome AS estudio,
    ar.id_arco,
    ar.nome AS arco,
    ar.ordem_cronologica,
    ar.qtd_episodios AS duracao_episodios,
    EXTRACT(quarter FROM min(e.data_exibicao)) AS trimestre_estreia,
    round(((100.0 * (sum(
        CASE
            WHEN ((e.tipo_canonico)::text = 'Filler'::text) THEN 1
            ELSE 0
        END))::numeric) / (count(DISTINCT e.id_episodio))::numeric), 1) AS pct_fillers,
    count(DISTINCT p.id_personagem) AS novos_personagens,
    round(((count(DISTINCT p.id_personagem))::numeric / (NULLIF(ar.qtd_episodios, 0))::numeric), 3) AS densidade_personagens_ep,
    round(avg(av.nota), 2) AS nota_media_arco,
    round(avg(av.num_votos), 0) AS media_votos_ep
   FROM (((((public.anime a
     JOIN public.estudio es ON ((a.id_estudio = es.id_estudio)))
     JOIN public.arco ar ON ((a.id_anime = ar.id_anime)))
     JOIN public.episodio e ON ((ar.id_arco = e.id_arco)))
     LEFT JOIN public.personagem p ON ((e.id_episodio = p.id_episodio_estreia)))
     LEFT JOIN public.avaliacao_publico av ON ((e.id_episodio = av.id_episodio)))
  GROUP BY a.titulo, es.nome, ar.id_arco, ar.nome, ar.ordem_cronologica, ar.qtd_episodios
  ORDER BY a.titulo, ar.ordem_cronologica;


ALTER VIEW public.vw_dataset_analitico_arcos OWNER TO postgres;

--
-- Name: anime id_anime; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.anime ALTER COLUMN id_anime SET DEFAULT nextval('public.anime_id_anime_seq'::regclass);


--
-- Name: arco id_arco; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.arco ALTER COLUMN id_arco SET DEFAULT nextval('public.arco_id_arco_seq'::regclass);


--
-- Name: avaliacao_publico id_avaliacao; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.avaliacao_publico ALTER COLUMN id_avaliacao SET DEFAULT nextval('public.avaliacao_publico_id_avaliacao_seq'::regclass);


--
-- Name: emissora id_emissora; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.emissora ALTER COLUMN id_emissora SET DEFAULT nextval('public.emissora_id_emissora_seq'::regclass);


--
-- Name: episodio id_episodio; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.episodio ALTER COLUMN id_episodio SET DEFAULT nextval('public.episodio_id_episodio_seq'::regclass);


--
-- Name: estudio id_estudio; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.estudio ALTER COLUMN id_estudio SET DEFAULT nextval('public.estudio_id_estudio_seq'::regclass);


--
-- Name: personagem id_personagem; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.personagem ALTER COLUMN id_personagem SET DEFAULT nextval('public.personagem_id_personagem_seq'::regclass);


--
-- Data for Name: anime; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.anime (id_anime, id_estudio, titulo, data_estreia, data_encerramento, material_origem) FROM stdin;
1	1	One Piece	1999-10-20	\N	Manga
2	2	Naruto	2002-10-03	2007-02-08	Manga
3	2	Bleach	2004-10-05	2012-03-27	Manga
4	1	Dragon Ball Z	1989-04-26	1996-01-31	Manga
5	3	Hunter x Hunter (2011)	2011-10-02	2014-09-24	Manga
6	4	Attack on Titan	2013-04-07	2023-11-05	Manga
7	2	Tokyo Ghoul	2014-07-04	2018-12-25	Manga
8	3	Death Note	2006-10-04	2007-06-27	Manga
9	6	Fullmetal Alchemist: Brotherhood	2009-04-05	2010-07-04	Manga
10	3	Hajime no Ippo	2000-10-04	2002-03-27	Manga
11	2	Yu Yu Hakusho	1992-10-10	1994-12-17	Manga
12	5	Jujutsu Kaisen	2020-10-03	2023-12-28	Manga
13	9	Baki the Grappler	2001-01-08	2001-12-24	Manga
14	8	Yu-Gi-Oh! Duel Monsters	2000-04-18	2004-09-29	Manga
15	7	JoJos Bizarre Adventure	2012-10-06	2022-12-01	Manga
16	1	Slam Dunk	1993-10-16	1996-03-23	Manga
17	1	Cavaleiros do Zodiaco	1986-10-11	1989-04-01	Manga
18	2	Black Clover	2017-10-03	2021-03-30	Manga
19	10	Steins;Gate	2011-04-06	2011-09-14	Visual Novel
20	11	Sword Art Online	2012-07-08	2020-09-20	Light Novel
21	12	The Promised Neverland	2019-01-11	2021-03-26	Manga
\.


--
-- Data for Name: arco; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.arco (id_arco, id_anime, nome, tema_central, ordem_cronologica, qtd_episodios, tempo_decorrido_dias) FROM stdin;
1	1	East Blue	Formacao da tripulacao inicial	1	61	469
2	1	Alabasta	Guerra civil e organizacao Baroque Works	2	74	532
3	1	Skypiea	Exploracao da ilha do ceu e Enel	3	71	511
4	1	Water 7 e Enies Lobby	Resgate de Nico Robin e confronto com o Governo Mundial	4	119	868
5	1	Thriller Bark	Navio fantasma e Gecko Moria	5	59	434
6	1	Guerra de Marineford	Resgate de Ace e guerra contra a Marinha	6	132	952
7	1	Ilha dos Homens-Peixe	Reencontro apos timeskip e tensao racial	7	58	420
8	1	Dressrosa	Queda de Doflamingo e criacao da Grande Frota	8	172	1232
9	1	Whole Cake Island	Resgate de Sanji e territorio da Big Mom	9	131	938
10	1	Pais de Wano	Libertacao de Wano e queda de Kaido	10	208	1491
11	2	Pais das Ondas	Primeira missao de escolta e Zabuza	1	19	133
12	2	Exames Chunin	Torneio ninja e invasao de Orochimaru	2	48	343
13	2	Destruicao de Konoha	Batalha contra a Vila da Areia e do Som	3	13	91
14	2	Busca por Tsunade	Procura pela Quinta Hokage e Akatsuki	4	20	140
15	2	Resgate de Sasuke	Perseguicao ao Quarteto do Som	5	35	245
16	2	Missoes Pos-Sasuke (Filler)	Arcos originais do anime antes do Shippuden	6	85	595
17	3	Agente Shinigami	Ichigo recebe poderes e protege Karakura	1	20	140
18	3	Soul Society	Invasao para resgatar Rukia Kuchiki	2	43	301
19	3	Os Bounts (Filler)	Vampiros espirituais criados para o anime	3	46	322
20	3	Arrancar e Hueco Mundo	Guerra contra os Espadas de Aizen	4	120	868
21	3	Zanpakuto Rebeldes (Filler)	Materializacao e revolta das espadas	5	36	252
22	3	Batalha de Karakura e Fullbring	Derrota de Aizen e recuperacao de poderes	6	101	728
23	4	Saga Saiyajin	Chegada de Raditz, Nappa e Vegeta	1	35	252
24	4	Saga Freeza	Viagem a Namekusei e transformacao Super Saiyajin	2	72	525
25	4	Saga Garlic Jr. (Filler)	Ameaca da Agua Negra na Terra	3	10	70
26	4	Saga Androides e Cell	Viagem no tempo e Jogos de Cell	4	77	560
27	4	Saga Majin Boo	Torneio de artes marciais e despertar de Boo	5	97	707
28	5	Exame Hunter	Provas para obter a licenca Hunter	1	26	182
29	5	Torre Celestial	Aprendizado de Nen e lutas na arena	2	10	70
30	5	Yorknew City	Leilao subterraneo e Trupe Fantasma	3	22	154
31	5	Greed Island	Jogo de cartas criado por Ging Freecss	4	17	119
32	5	Formigas Quimera	Evolucao biologica e invasao ao palacio	5	61	427
33	5	Eleicao do Presidente	Sucessao de Netero e cura de Gon	6	12	84
34	6	Queda de Shiganshina e Trost	Invasao da Muralha Maria e poder de Eren	1	13	91
35	6	Tita Femea	Expedicao fora das muralhas e traicao	2	12	84
36	6	Choque de Titas	Segredos da Muralha Rose e identidade dos guerreiros	3	12	84
37	6	Retorno a Shiganshina	Golpe politico e batalha pelo porao	4	22	315
38	6	Marley e Guerra pelo Paraiso	Conflito global e o Estrondo	5	30	1050
39	7	Despertar Ghoul e Aogiri (Temp. 1)	Transformacao de Kaneki e cafeteria Anteiku	1	12	84
40	7	Rota A (Temp. 2)	Desvio original do anime na organizacao Aogiri	2	12	84
41	7	Esquadrao Quinx (:re Parte 1)	Identidade de Haise Sasaki na CCG	3	12	84
42	7	Guerra Final (:re Parte 2)	Conclusao acelerada da guerra entre humanos e ghouls	4	12	84
43	8	O Caderno e o Confronto com L	Jogo mental entre Light Yagami e L	1	15	105
44	8	Confinamento e Grupo Yotsuba	Perda de memoria e investigacao corporativa	2	10	70
45	8	Sucessores Near e Mello	Nova geracao da Wammy House contra Kira	3	12	84
46	9	Alquimista Federal e Laboratorio 5	Busca pela Pedra Filosofal e segredo de Ishval	1	14	98
47	9	Dublith, Briggs e Conspiracao	Encontro com Izumi, Lin Yao e fortaleza do Norte	2	31	217
48	9	Dia Prometido	Batalha final contra o Pai e os Homunculos	3	19	133
49	10	Estreia Profissional e Torneio de Novatos	Ippo descobre o boxe e enfrenta Mashiba	1	28	196
50	10	Torneio Classe A e Desafio ao Titulo	Lutas contra Volg, Date Eiji e preparo fisico	2	29	203
51	10	Cinturao Japones contra Sendo	Disputa pelo titulo nacional dos penas	3	19	133
52	11	Detetive Espiritual e Bestas Sagradas	Ressurreicao de Yusuke e primeiras missoes	1	25	175
53	11	Torneio das Trevas	Competicao mortal contra o Time Toguro	2	41	287
54	11	Capitulo Negro (Sensui)	Abertura do portal do Makai e territorios	3	28	196
55	11	Tres Reis do Makai	Guerra politica no mundo das trevas	4	18	126
56	12	Amaldicoados e Intercambio	Itadori ingere dedo de Sukuna e torneio entre escolas	1	24	168
57	12	Inventario Oculto e Incidente de Shibuya	Passado de Gojo e selamento em Shibuya	2	23	161
58	13	Treinamento Infantil e Saga Yasha	Preparacao extrema de Baki para superar Yujiro	1	24	168
59	13	Torneio Maximo Subterraneo	Campeonato sem regras na arena de Tokyo Dome	2	24	168
60	14	Reino dos Duelistas	Torneio na ilha de Pegasus para salvar o avo de Yugi	1	51	357
61	14	Cidade das Batalhas	Torneio de Kaiba e os Deuses Egipcios	2	46	322
62	14	Mundo Virtual de Noah (Filler)	Sequestro digital pela familia Kaiba	3	24	168
63	14	Finais da Cidade das Batalhas	Duelos na torre de Alcatraz contra Marik	4	23	161
64	14	Despertar dos Dragoes (Filler)	Organizacao Doma e o Selo de Orichalcos	5	40	280
65	14	Memorias do Farao	Viagem ao Egito Antigo e duelo cerimonial	6	40	280
66	15	Phantom Blood e Battle Tendency	Jonathan e Joseph Joestar contra Dio e Homens do Pilar	1	26	182
67	15	Stardust Crusaders	Jornada ao Egito e introducao dos Stands	2	48	336
68	15	Diamond is Unbreakable	Misterios na cidade de Morioh e Yoshikage Kira	3	39	273
69	15	Golden Wind	Ascensao de Giorno Giovanna na mafia italiana	4	39	273
70	15	Stone Ocean	Prisao Green Dolphin Street e reinicio do universo	5	38	266
71	16	Inicio no Shohoku e Jogos Treino	Sakuragi entra no time por Haruko e enfrenta Ryonan	1	30	210
72	16	Eliminatorias de Kanagawa	Disputa pela vaga nacional contra Shoyo, Kainan e Ryonan	2	54	378
73	16	Preparacao Nacional (Misto)	Treinos e jogos amistosos antes do Intercolegial	3	17	119
74	17	Guerra Galactica e Cavaleiros Negros	Torneio pela Armadura de Ouro de Sagitario	1	22	154
75	17	Cavaleiros de Prata e Doze Casas	Batalha no Santuario para salvar Atena	2	51	357
76	17	Saga de Asgard (Filler)	Guerreiros Deuses de Odin e Hilda de Polaris	3	26	182
77	17	Saga de Poseidon	Destruicao dos Pilares dos Sete Mares	4	15	105
78	18	Entrada nos Touros Negros e Masmorra	Asta sem magia recebe o grimorio de cinco folhas	1	27	189
79	18	Olho do Sol da Meia-Noite e Floresta das Bruxas	Confrontos contra Licht e evolucao dos esquadroes	2	45	315
80	18	Reencarnacao dos Elfos	Invasao ao Reino Clover e batalha contra Zagred	3	57	399
81	18	Treinamento Heart e Triade Negra	Preparacao contra o Reino Spade e ataque de Dante	4	41	287
82	19	Experimentos com o Micro-ondas Telefonico	Descoberta dos D-Mails e mudancas na linha temporal	1	12	84
83	19	Convergencia Alfa e Steins Gate	Tentativas de salvar Mayuri e Kurisu	2	12	84
84	20	Aincrad	Sobrevivencia no jogo mortal de realidade virtual	1	14	98
85	20	Fairy Dance	Resgate de Asuna no mundo ALfheim Online	2	11	77
86	20	Phantom Bullet e Mother Rosario	Investigacao em Gun Gale Online e Yuuki Konno	3	24	168
87	20	Alicization e Guerra do Submundo	Inteligencia artificial no Underworld	4	47	329
88	21	Fuga de Grace Field House (Temp. 1)	Criancas descobrem o segredo do orfanato e planejam fuga	1	12	84
89	21	Mundo Exterior e Corte de Arcos (Temp. 2)	Adaptacao apressada omitindo arcos principais do manga	2	11	77
\.


--
-- Data for Name: avaliacao_publico; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.avaliacao_publico (id_avaliacao, id_episodio, nota, num_votos, fonte) FROM stdin;
1	1	7.70	3044	IMDb
2	1	7.61	4245	MyAnimeList
3	2	8.52	2713	IMDb
4	2	8.39	3016	MyAnimeList
5	3	8.16	2606	IMDb
6	3	8.07	3544	MyAnimeList
7	4	7.89	3597	IMDb
8	4	7.68	3966	MyAnimeList
9	5	8.34	3158	IMDb
10	5	8.26	4682	MyAnimeList
11	6	7.77	2730	IMDb
12	6	7.55	3662	MyAnimeList
13	7	8.37	3503	IMDb
14	7	8.13	4383	MyAnimeList
15	8	8.46	3648	IMDb
16	8	8.24	4855	MyAnimeList
17	9	7.72	2961	IMDb
18	9	7.61	3351	MyAnimeList
19	10	7.77	3049	IMDb
20	10	7.59	3798	MyAnimeList
21	11	7.88	3029	IMDb
22	11	7.64	4117	MyAnimeList
23	12	7.84	3843	IMDb
24	12	7.76	4810	MyAnimeList
25	13	8.28	3540	IMDb
26	13	8.09	5087	MyAnimeList
27	14	7.90	2616	IMDb
28	14	7.79	3157	MyAnimeList
29	15	8.57	4102	IMDb
30	15	8.46	5587	MyAnimeList
31	16	8.54	3367	IMDb
32	16	8.44	4035	MyAnimeList
33	17	7.93	3588	IMDb
34	17	7.70	4520	MyAnimeList
35	18	8.62	3456	IMDb
36	18	8.55	3866	MyAnimeList
37	19	8.27	3954	IMDb
38	19	8.14	4449	MyAnimeList
39	20	8.62	3491	IMDb
40	20	8.38	5042	MyAnimeList
41	21	6.50	3828	IMDb
42	21	6.31	5033	MyAnimeList
43	22	8.28	2756	IMDb
44	22	8.14	3531	MyAnimeList
45	23	8.50	3023	IMDb
46	23	8.35	3541	MyAnimeList
47	24	8.50	3085	IMDb
48	24	8.32	4144	MyAnimeList
49	25	8.40	3509	IMDb
50	25	8.19	4604	MyAnimeList
51	26	6.50	3130	IMDb
52	26	6.45	4606	MyAnimeList
53	27	8.46	3101	IMDb
54	27	8.40	4500	MyAnimeList
55	28	7.76	3415	IMDb
56	28	7.70	4795	MyAnimeList
57	29	7.80	3396	IMDb
58	29	7.64	4095	MyAnimeList
59	30	8.08	2932	IMDb
60	30	7.92	4081	MyAnimeList
61	31	7.97	4311	IMDb
62	31	7.79	5497	MyAnimeList
63	32	7.79	2955	IMDb
64	32	7.67	3945	MyAnimeList
65	33	7.89	2684	IMDb
66	33	7.71	3198	MyAnimeList
67	34	8.49	2684	IMDb
68	34	8.39	3670	MyAnimeList
69	35	7.80	4206	IMDb
70	35	7.64	5421	MyAnimeList
71	36	8.44	2895	IMDb
72	36	8.37	3683	MyAnimeList
73	37	8.12	3843	IMDb
74	37	7.94	5740	MyAnimeList
75	38	8.06	3157	IMDb
76	38	7.84	3786	MyAnimeList
77	39	8.10	3302	IMDb
78	39	7.99	3962	MyAnimeList
79	40	8.10	4075	IMDb
80	40	7.94	4564	MyAnimeList
81	41	8.47	4265	IMDb
82	41	8.23	6139	MyAnimeList
83	42	8.14	2936	IMDb
84	42	8.01	3298	MyAnimeList
85	43	8.61	3026	IMDb
86	43	8.40	3879	MyAnimeList
87	44	8.58	4311	IMDb
88	44	8.42	5980	MyAnimeList
89	45	7.96	4264	IMDb
90	45	7.79	5615	MyAnimeList
91	46	7.73	3588	IMDb
92	46	7.58	5170	MyAnimeList
93	47	8.58	2700	IMDb
94	47	8.49	3612	MyAnimeList
95	48	7.90	2771	IMDb
96	48	7.67	3321	MyAnimeList
97	49	8.26	3297	IMDb
98	49	8.09	4316	MyAnimeList
99	50	7.87	3820	IMDb
100	50	7.77	4806	MyAnimeList
101	51	7.96	3116	IMDb
102	51	7.76	3518	MyAnimeList
103	52	8.62	4313	IMDb
104	52	8.56	5112	MyAnimeList
105	53	8.56	4110	IMDb
106	53	8.33	5128	MyAnimeList
107	54	8.46	3798	IMDb
108	54	8.29	5677	MyAnimeList
109	55	7.69	3998	IMDb
110	55	7.58	5458	MyAnimeList
111	56	7.81	2763	IMDb
112	56	7.74	3650	MyAnimeList
113	57	8.25	3822	IMDb
114	57	8.16	5173	MyAnimeList
115	58	8.14	4153	IMDb
116	58	7.92	4721	MyAnimeList
117	59	7.94	2566	IMDb
118	59	7.74	3476	MyAnimeList
119	60	8.76	3530	IMDb
120	60	8.62	3896	MyAnimeList
121	61	8.89	4150	IMDb
122	61	8.73	5950	MyAnimeList
123	62	8.02	3045	IMDb
124	62	7.91	4444	MyAnimeList
125	63	8.69	4530	IMDb
126	63	8.60	5435	MyAnimeList
127	64	8.61	4501	IMDb
128	64	8.48	6068	MyAnimeList
129	65	8.75	4464	IMDb
130	65	8.50	6358	MyAnimeList
131	66	7.90	4217	IMDb
132	66	7.78	6208	MyAnimeList
133	67	8.69	4360	IMDb
134	67	8.59	6169	MyAnimeList
135	68	8.70	4452	IMDb
136	68	8.61	6351	MyAnimeList
137	69	8.17	4331	IMDb
138	69	8.07	4805	MyAnimeList
139	70	8.19	4463	IMDb
140	70	7.95	5407	MyAnimeList
141	71	8.26	4688	IMDb
142	71	8.10	6918	MyAnimeList
143	72	8.79	3143	IMDb
144	72	8.55	3791	MyAnimeList
145	73	8.29	4202	IMDb
146	73	8.18	5641	MyAnimeList
147	74	8.24	3909	IMDb
148	74	8.14	5408	MyAnimeList
149	75	6.70	4581	IMDb
150	75	6.54	6357	MyAnimeList
151	76	8.51	3501	IMDb
152	76	8.45	4781	MyAnimeList
153	77	8.18	4432	IMDb
154	77	7.99	5407	MyAnimeList
155	78	8.26	3574	IMDb
156	78	8.15	4113	MyAnimeList
157	79	8.76	4103	IMDb
158	79	8.53	5523	MyAnimeList
159	80	8.40	2800	IMDb
160	80	8.29	3561	MyAnimeList
161	81	8.50	3695	IMDb
162	81	8.36	4380	MyAnimeList
163	82	8.73	4332	IMDb
164	82	8.65	4912	MyAnimeList
165	83	8.47	3445	IMDb
166	83	8.26	4824	MyAnimeList
167	84	8.09	3183	IMDb
168	84	8.04	3813	MyAnimeList
169	85	8.68	2940	IMDb
170	85	8.55	3974	MyAnimeList
171	86	8.53	3751	IMDb
172	86	8.43	5110	MyAnimeList
173	87	6.70	4245	IMDb
174	87	6.50	4850	MyAnimeList
175	88	8.05	4644	IMDb
176	88	7.90	5201	MyAnimeList
177	89	8.68	3678	IMDb
178	89	8.47	5027	MyAnimeList
179	90	8.44	4628	IMDb
180	90	8.21	6224	MyAnimeList
181	91	8.35	4398	IMDb
182	91	8.19	6416	MyAnimeList
183	92	8.33	3298	IMDb
184	92	8.23	4469	MyAnimeList
185	93	8.37	4006	IMDb
186	93	8.27	4530	MyAnimeList
187	94	8.14	3415	IMDb
188	94	7.98	3945	MyAnimeList
189	95	8.53	4159	IMDb
190	95	8.47	5252	MyAnimeList
191	96	8.27	3198	IMDb
192	96	8.14	4675	MyAnimeList
193	97	8.53	4449	IMDb
194	97	8.33	5570	MyAnimeList
195	98	6.70	3477	IMDb
196	98	6.50	5011	MyAnimeList
197	99	8.27	4238	IMDb
198	99	8.11	5684	MyAnimeList
199	100	8.09	3638	IMDb
200	100	8.03	4490	MyAnimeList
201	101	8.26	3117	IMDb
202	101	8.12	3587	MyAnimeList
203	102	7.91	3558	IMDb
204	102	7.75	3952	MyAnimeList
205	103	8.01	3688	IMDb
206	103	7.95	4616	MyAnimeList
207	104	8.19	4265	IMDb
208	104	8.06	5974	MyAnimeList
209	105	8.12	2957	IMDb
210	105	8.07	3890	MyAnimeList
211	106	8.21	4051	IMDb
212	106	8.00	5512	MyAnimeList
213	107	8.77	3183	IMDb
214	107	8.72	3695	MyAnimeList
215	108	8.51	3885	IMDb
216	108	8.42	5360	MyAnimeList
217	109	8.04	3968	IMDb
218	109	7.84	4546	MyAnimeList
219	110	8.79	3008	IMDb
220	110	8.73	3684	MyAnimeList
221	111	8.78	3563	IMDb
222	111	8.59	4027	MyAnimeList
223	112	8.47	2996	IMDb
224	112	8.27	4314	MyAnimeList
225	113	7.99	4693	IMDb
226	113	7.78	5814	MyAnimeList
227	114	8.23	3773	IMDb
228	114	8.11	5432	MyAnimeList
229	115	7.98	4649	IMDb
230	115	7.80	6654	MyAnimeList
231	116	8.29	4212	IMDb
232	116	8.05	5088	MyAnimeList
233	117	8.39	3730	IMDb
234	117	8.25	5193	MyAnimeList
235	118	8.68	4399	IMDb
236	118	8.61	6390	MyAnimeList
237	119	8.32	3974	IMDb
238	119	8.19	4417	MyAnimeList
239	120	8.05	3208	IMDb
240	120	7.84	3965	MyAnimeList
241	121	8.54	3331	IMDb
242	121	8.49	4927	MyAnimeList
243	122	8.56	3740	IMDb
244	122	8.36	5147	MyAnimeList
245	123	8.34	4326	IMDb
246	123	8.27	5142	MyAnimeList
247	124	8.17	3919	IMDb
248	124	8.03	5143	MyAnimeList
249	125	8.58	3436	IMDb
250	125	8.39	4151	MyAnimeList
251	126	7.99	3170	IMDb
252	126	7.92	4166	MyAnimeList
253	127	8.05	3216	IMDb
254	127	7.90	4469	MyAnimeList
255	128	8.37	3344	IMDb
256	128	8.30	3938	MyAnimeList
257	129	8.05	2827	IMDb
258	129	7.89	3419	MyAnimeList
259	130	8.40	4142	IMDb
260	130	8.32	5995	MyAnimeList
261	131	8.70	3905	IMDb
262	131	8.56	4983	MyAnimeList
263	132	7.93	4611	IMDb
264	132	7.78	6588	MyAnimeList
265	133	7.95	4011	IMDb
266	133	7.89	4651	MyAnimeList
267	134	8.55	4713	IMDb
268	134	8.48	6625	MyAnimeList
269	135	9.00	3234	IMDb
270	135	8.85	4140	MyAnimeList
271	136	8.29	4168	IMDb
272	136	8.18	5620	MyAnimeList
273	137	8.18	4095	IMDb
274	137	8.09	4850	MyAnimeList
275	138	7.63	2776	IMDb
276	138	7.56	3056	MyAnimeList
277	139	8.04	2976	IMDb
278	139	7.94	4115	MyAnimeList
279	140	7.91	3651	IMDb
280	140	7.68	5166	MyAnimeList
281	141	8.10	4071	IMDb
282	141	7.96	5364	MyAnimeList
283	142	8.33	3889	IMDb
284	142	8.27	4536	MyAnimeList
285	143	8.18	3450	IMDb
286	143	8.07	3966	MyAnimeList
287	144	8.14	4087	IMDb
288	144	7.99	5302	MyAnimeList
289	145	7.52	3216	IMDb
290	145	7.41	3859	MyAnimeList
291	146	8.38	3905	IMDb
292	146	8.21	5780	MyAnimeList
293	147	8.11	2939	IMDb
294	147	8.05	4121	MyAnimeList
295	148	8.09	4041	IMDb
296	148	8.00	5391	MyAnimeList
297	149	7.94	2635	IMDb
298	149	7.82	3249	MyAnimeList
299	150	8.29	3042	IMDb
300	150	8.10	3696	MyAnimeList
301	151	8.24	3417	IMDb
302	151	8.10	4188	MyAnimeList
303	152	8.39	3169	IMDb
304	152	8.24	4738	MyAnimeList
305	153	7.99	3184	IMDb
306	153	7.90	3963	MyAnimeList
307	154	8.07	3775	IMDb
308	154	7.98	4981	MyAnimeList
309	155	7.89	3670	IMDb
310	155	7.82	5465	MyAnimeList
311	156	7.70	2750	IMDb
312	156	7.54	3632	MyAnimeList
313	157	8.41	4036	IMDb
314	157	8.27	4629	MyAnimeList
315	158	7.95	3701	IMDb
316	158	7.80	4475	MyAnimeList
317	159	8.40	2895	IMDb
318	159	8.24	3628	MyAnimeList
319	160	7.96	3979	IMDb
320	160	7.74	4816	MyAnimeList
321	161	7.87	4072	IMDb
322	161	7.72	5815	MyAnimeList
323	162	7.76	3480	IMDb
324	162	7.51	4509	MyAnimeList
325	163	7.99	3068	IMDb
326	163	7.83	4041	MyAnimeList
327	164	7.78	2801	IMDb
328	164	7.59	3721	MyAnimeList
329	165	8.21	2554	IMDb
330	165	8.01	3529	MyAnimeList
331	166	7.84	3611	IMDb
332	166	7.63	5388	MyAnimeList
333	167	7.51	3336	IMDb
334	167	7.34	4830	MyAnimeList
335	168	7.89	3376	IMDb
336	168	7.75	4689	MyAnimeList
337	169	8.10	2743	IMDb
338	169	7.96	4080	MyAnimeList
339	170	8.13	3587	IMDb
340	170	7.91	5168	MyAnimeList
341	171	7.84	3019	IMDb
342	171	7.65	4237	MyAnimeList
343	172	7.51	2596	IMDb
344	172	7.33	3811	MyAnimeList
345	173	8.18	3219	IMDb
346	173	8.11	4356	MyAnimeList
347	174	7.90	3663	IMDb
348	174	7.67	4096	MyAnimeList
349	175	7.76	3119	IMDb
350	175	7.68	4093	MyAnimeList
351	176	8.22	2769	IMDb
352	176	8.15	4010	MyAnimeList
353	177	7.71	4036	IMDb
354	177	7.63	5184	MyAnimeList
355	178	7.72	2496	IMDb
356	178	7.51	3645	MyAnimeList
357	179	7.63	3233	IMDb
358	179	7.51	4316	MyAnimeList
359	180	7.88	2906	IMDb
360	180	7.66	3428	MyAnimeList
361	181	7.93	2884	IMDb
362	181	7.77	3835	MyAnimeList
363	182	7.76	4147	IMDb
364	182	7.58	5017	MyAnimeList
365	183	8.12	3749	IMDb
366	183	8.06	5033	MyAnimeList
367	184	8.33	2967	IMDb
368	184	8.12	3984	MyAnimeList
369	185	8.08	3538	IMDb
370	185	7.89	4912	MyAnimeList
371	186	8.27	3551	IMDb
372	186	8.04	4824	MyAnimeList
373	187	7.89	3468	IMDb
374	187	7.69	3939	MyAnimeList
375	188	8.18	2779	IMDb
376	188	8.10	3656	MyAnimeList
377	189	7.98	4037	IMDb
378	189	7.76	4855	MyAnimeList
379	190	7.93	3855	IMDb
380	190	7.73	4762	MyAnimeList
381	191	8.39	2719	IMDb
382	191	8.15	3926	MyAnimeList
383	192	8.40	4129	IMDb
384	192	8.19	5146	MyAnimeList
385	193	7.49	3394	IMDb
386	193	7.35	4646	MyAnimeList
387	194	8.03	3882	IMDb
388	194	7.79	4438	MyAnimeList
389	195	7.50	3987	IMDb
390	195	7.34	5845	MyAnimeList
391	196	7.54	3884	IMDb
392	196	7.31	4741	MyAnimeList
393	197	7.61	4093	IMDb
394	197	7.50	5308	MyAnimeList
395	198	8.31	2711	IMDb
396	198	8.17	3709	MyAnimeList
397	199	8.37	3194	IMDb
398	199	8.17	3710	MyAnimeList
399	200	7.57	3314	IMDb
400	200	7.44	4906	MyAnimeList
401	201	6.30	3111	IMDb
402	201	6.16	4604	MyAnimeList
403	202	7.57	3649	IMDb
404	202	7.41	5441	MyAnimeList
405	203	7.85	2803	IMDb
406	203	7.78	4034	MyAnimeList
407	204	8.10	3574	IMDb
408	204	7.93	3961	MyAnimeList
409	205	8.09	2694	IMDb
410	205	7.93	3037	MyAnimeList
411	206	8.05	2848	IMDb
412	206	7.83	3507	MyAnimeList
413	207	9.33	4328	IMDb
414	207	9.11	5011	MyAnimeList
415	208	8.72	4838	IMDb
416	208	8.54	5371	MyAnimeList
417	209	7.30	6666	IMDb
418	209	7.20	8195	MyAnimeList
419	210	8.53	6522	IMDb
420	210	8.37	9119	MyAnimeList
421	211	9.21	5844	IMDb
422	211	9.14	7606	MyAnimeList
423	212	8.52	6646	IMDb
424	212	8.30	8696	MyAnimeList
425	213	9.39	4500	IMDb
426	213	9.24	5672	MyAnimeList
427	214	8.94	7021	IMDb
428	214	8.88	7949	MyAnimeList
429	215	8.54	5136	IMDb
430	215	8.36	6776	MyAnimeList
431	216	9.41	5895	IMDb
432	216	9.27	7912	MyAnimeList
433	217	9.14	6852	IMDb
434	217	8.96	9644	MyAnimeList
435	218	8.68	5661	IMDb
436	218	8.58	6994	MyAnimeList
437	219	8.87	4602	IMDb
438	219	8.73	6286	MyAnimeList
439	220	8.62	7061	IMDb
440	220	8.56	10116	MyAnimeList
441	221	8.57	6514	IMDb
442	221	8.36	8615	MyAnimeList
443	222	9.01	5299	IMDb
444	222	8.94	6578	MyAnimeList
445	223	9.19	6898	IMDb
446	223	9.00	10259	MyAnimeList
447	224	8.81	6036	IMDb
448	224	8.72	8225	MyAnimeList
449	225	8.58	6830	IMDb
450	225	8.46	9596	MyAnimeList
451	226	9.24	6830	IMDb
452	226	9.00	9748	MyAnimeList
453	227	9.08	4397	IMDb
454	227	8.84	6295	MyAnimeList
455	228	8.65	6407	IMDb
456	228	8.54	7918	MyAnimeList
457	229	7.30	6903	IMDb
458	229	7.14	8699	MyAnimeList
459	230	9.08	4411	IMDb
460	230	8.88	5231	MyAnimeList
461	231	8.80	5419	IMDb
462	231	8.61	7644	MyAnimeList
463	232	8.56	4476	IMDb
464	232	8.48	6029	MyAnimeList
465	233	8.74	6285	IMDb
466	233	8.59	8024	MyAnimeList
467	234	9.19	4658	IMDb
468	234	9.05	5651	MyAnimeList
469	235	8.94	6301	IMDb
470	235	8.88	7927	MyAnimeList
471	236	8.49	5215	IMDb
472	236	8.40	6022	MyAnimeList
473	237	8.79	4342	IMDb
474	237	8.59	5081	MyAnimeList
475	238	9.14	5805	IMDb
476	238	8.92	8257	MyAnimeList
477	239	9.29	4445	IMDb
478	239	9.24	6527	MyAnimeList
479	240	9.02	6022	IMDb
480	240	8.83	7630	MyAnimeList
481	241	8.50	5284	IMDb
482	241	8.29	7118	MyAnimeList
483	242	9.34	4581	IMDb
484	242	9.12	5484	MyAnimeList
485	243	8.97	5495	IMDb
486	243	8.86	6790	MyAnimeList
487	244	8.64	5836	IMDb
488	244	8.57	7610	MyAnimeList
489	245	8.81	6480	IMDb
490	245	8.60	9240	MyAnimeList
491	246	8.62	4905	IMDb
492	246	8.45	6887	MyAnimeList
493	247	8.65	6615	IMDb
494	247	8.50	9272	MyAnimeList
495	248	8.90	7064	IMDb
496	248	8.74	9565	MyAnimeList
497	249	9.29	6182	IMDb
498	249	9.21	6969	MyAnimeList
499	250	8.76	5135	IMDb
500	250	8.70	6690	MyAnimeList
501	251	8.90	4488	IMDb
502	251	8.68	5074	MyAnimeList
503	252	9.28	6146	IMDb
504	252	9.13	7898	MyAnimeList
505	253	9.22	6980	IMDb
506	253	9.08	9939	MyAnimeList
507	254	8.78	5732	IMDb
508	254	8.70	6447	MyAnimeList
509	255	9.33	5340	IMDb
510	255	9.14	6951	MyAnimeList
511	256	8.71	5620	IMDb
512	256	8.57	7357	MyAnimeList
513	257	8.83	5160	IMDb
514	257	8.70	6374	MyAnimeList
515	258	9.22	6242	IMDb
516	258	9.16	7102	MyAnimeList
517	259	8.75	6469	IMDb
518	259	8.57	9461	MyAnimeList
519	260	8.79	6050	IMDb
520	260	8.71	7501	MyAnimeList
521	261	9.14	5484	IMDb
522	261	8.97	8090	MyAnimeList
523	262	8.83	6671	IMDb
524	262	8.62	9126	MyAnimeList
525	263	9.17	6355	IMDb
526	263	9.01	8632	MyAnimeList
527	264	8.82	5396	IMDb
528	264	8.73	6397	MyAnimeList
529	265	8.94	4992	IMDb
530	265	8.86	5645	MyAnimeList
531	266	8.58	6609	IMDb
532	266	8.36	9606	MyAnimeList
533	267	7.30	5320	IMDb
534	267	7.10	6130	MyAnimeList
535	268	8.63	6789	IMDb
536	268	8.43	9664	MyAnimeList
537	269	8.89	5540	IMDb
538	269	8.70	6620	MyAnimeList
539	270	8.75	6543	IMDb
540	270	8.61	8594	MyAnimeList
541	271	9.24	5712	IMDb
542	271	9.02	7123	MyAnimeList
543	272	9.41	5691	IMDb
544	272	9.30	7129	MyAnimeList
545	273	9.39	6746	IMDb
546	273	9.18	7794	MyAnimeList
547	274	9.08	6916	IMDb
548	274	8.92	7891	MyAnimeList
549	275	9.28	5166	IMDb
550	275	9.08	6246	MyAnimeList
551	276	8.62	5619	IMDb
552	276	8.38	6679	MyAnimeList
553	277	8.81	4399	IMDb
554	277	8.75	5722	MyAnimeList
555	278	9.41	5433	IMDb
556	278	9.35	7999	MyAnimeList
557	279	9.09	6670	IMDb
558	279	9.01	8102	MyAnimeList
559	280	9.13	4732	IMDb
560	280	8.94	6054	MyAnimeList
561	281	7.30	4555	IMDb
562	281	7.20	6531	MyAnimeList
563	282	9.16	5887	IMDb
564	282	9.09	7154	MyAnimeList
565	283	8.52	5566	IMDb
566	283	8.31	7140	MyAnimeList
567	284	9.33	6092	IMDb
568	284	9.28	7957	MyAnimeList
569	285	8.61	5594	IMDb
570	285	8.44	6691	MyAnimeList
571	286	9.10	4574	IMDb
572	286	8.86	5155	MyAnimeList
573	287	8.96	7255	IMDb
574	287	8.80	9113	MyAnimeList
575	288	9.08	7233	IMDb
576	288	8.98	8003	MyAnimeList
577	289	8.80	6496	IMDb
578	289	8.62	9150	MyAnimeList
579	290	8.79	4451	IMDb
580	290	8.63	6344	MyAnimeList
581	291	9.21	5699	IMDb
582	291	9.02	7709	MyAnimeList
583	292	8.54	6625	IMDb
584	292	8.40	8065	MyAnimeList
585	293	7.30	4912	IMDb
586	293	7.24	7237	MyAnimeList
587	294	9.41	5932	IMDb
588	294	9.31	8312	MyAnimeList
589	295	8.82	6639	IMDb
590	295	8.60	8184	MyAnimeList
591	296	8.83	6961	IMDb
592	296	8.63	10148	MyAnimeList
593	297	9.40	5793	IMDb
594	297	9.25	8514	MyAnimeList
595	298	9.23	6479	IMDb
596	298	9.16	8688	MyAnimeList
597	299	8.99	5273	IMDb
598	299	8.92	7194	MyAnimeList
599	300	9.05	5585	IMDb
600	300	8.86	6928	MyAnimeList
601	301	7.30	6904	IMDb
602	301	7.18	10350	MyAnimeList
603	302	9.40	7135	IMDb
604	302	9.33	9667	MyAnimeList
605	303	9.23	6337	IMDb
606	303	8.99	7332	MyAnimeList
607	304	9.21	4423	IMDb
608	304	9.15	6242	MyAnimeList
609	305	8.84	6004	IMDb
610	305	8.67	8235	MyAnimeList
611	306	8.83	6586	IMDb
612	306	8.67	8639	MyAnimeList
613	307	9.09	5061	IMDb
614	307	9.02	7056	MyAnimeList
615	308	8.84	5988	IMDb
616	308	8.74	7210	MyAnimeList
617	309	9.42	5168	IMDb
618	309	9.19	6700	MyAnimeList
619	310	9.28	5662	IMDb
620	310	9.05	7236	MyAnimeList
621	311	9.12	6831	IMDb
622	311	9.01	8463	MyAnimeList
623	312	7.30	5930	IMDb
624	312	7.07	8542	MyAnimeList
625	313	9.35	6213	IMDb
626	313	9.14	8098	MyAnimeList
627	314	8.67	4732	IMDb
628	314	8.46	5254	MyAnimeList
629	315	8.83	6706	IMDb
630	315	8.67	9018	MyAnimeList
631	316	8.77	7288	IMDb
632	316	8.58	9549	MyAnimeList
633	317	9.25	4539	IMDb
634	317	9.01	6159	MyAnimeList
635	318	9.12	5343	IMDb
636	318	8.89	7544	MyAnimeList
637	319	8.65	7189	IMDb
638	319	8.51	10526	MyAnimeList
639	320	7.30	4688	IMDb
640	320	7.22	5465	MyAnimeList
641	321	9.15	5347	IMDb
642	321	8.91	7795	MyAnimeList
643	322	8.72	6206	IMDb
644	322	8.56	7137	MyAnimeList
645	323	8.98	5812	IMDb
646	323	8.90	8582	MyAnimeList
647	324	9.48	6460	IMDb
648	324	9.31	9283	MyAnimeList
649	325	9.64	4404	IMDb
650	325	9.58	5974	MyAnimeList
651	326	8.19	4032	IMDb
652	326	8.06	5465	MyAnimeList
653	327	8.17	3165	IMDb
654	327	7.93	4092	MyAnimeList
655	328	8.22	3179	IMDb
656	328	8.16	3573	MyAnimeList
657	329	8.04	3010	IMDb
658	329	7.87	3687	MyAnimeList
659	330	8.27	4202	IMDb
660	330	8.02	4841	MyAnimeList
661	331	8.11	3219	IMDb
662	331	7.97	3885	MyAnimeList
663	332	7.67	3166	IMDb
664	332	7.54	4261	MyAnimeList
665	333	8.39	2929	IMDb
666	333	8.27	3898	MyAnimeList
667	334	8.30	3544	IMDb
668	334	8.15	4605	MyAnimeList
669	335	7.60	4355	IMDb
670	335	7.45	6474	MyAnimeList
671	336	7.91	2731	IMDb
672	336	7.76	3967	MyAnimeList
673	337	8.02	3614	IMDb
674	337	7.80	4598	MyAnimeList
675	338	8.26	4026	IMDb
676	338	8.14	5073	MyAnimeList
677	339	7.76	3644	IMDb
678	339	7.70	4743	MyAnimeList
679	340	7.84	4435	IMDb
680	340	7.65	5089	MyAnimeList
681	341	7.95	4082	IMDb
682	341	7.83	6023	MyAnimeList
683	342	7.77	3564	IMDb
684	342	7.62	3984	MyAnimeList
685	343	7.89	3499	IMDb
686	343	7.75	4697	MyAnimeList
687	344	7.89	3752	IMDb
688	344	7.81	5613	MyAnimeList
689	345	7.86	3250	IMDb
690	345	7.64	4267	MyAnimeList
691	346	7.86	4120	IMDb
692	346	7.74	5642	MyAnimeList
693	347	8.13	4086	IMDb
694	347	7.93	5619	MyAnimeList
695	348	6.40	3501	IMDb
696	348	6.16	4947	MyAnimeList
697	349	8.12	3949	IMDb
698	349	7.95	4613	MyAnimeList
699	350	8.16	4166	IMDb
700	350	8.08	5716	MyAnimeList
701	351	6.40	4360	IMDb
702	351	6.33	4829	MyAnimeList
703	352	7.72	3893	IMDb
704	352	7.59	5489	MyAnimeList
705	353	8.40	3975	IMDb
706	353	8.34	4592	MyAnimeList
707	354	7.89	3841	IMDb
708	354	7.73	4707	MyAnimeList
709	355	8.44	3261	IMDb
710	355	8.32	4594	MyAnimeList
711	356	8.18	3898	IMDb
712	356	8.01	4587	MyAnimeList
713	357	8.10	3048	IMDb
714	357	7.86	3715	MyAnimeList
715	358	7.77	3919	IMDb
716	358	7.66	4857	MyAnimeList
717	359	8.33	3136	IMDb
718	359	8.26	4298	MyAnimeList
719	360	8.50	4125	IMDb
720	360	8.26	5865	MyAnimeList
721	361	7.85	3936	IMDb
722	361	7.73	5026	MyAnimeList
723	362	8.03	3006	IMDb
724	362	7.87	4428	MyAnimeList
725	363	7.71	3757	IMDb
726	363	7.54	4497	MyAnimeList
727	364	8.08	3797	IMDb
728	364	8.02	4804	MyAnimeList
729	365	7.67	4038	IMDb
730	365	7.62	5330	MyAnimeList
731	366	7.96	4337	IMDb
732	366	7.73	5598	MyAnimeList
733	367	8.49	3222	IMDb
734	367	8.31	4714	MyAnimeList
735	368	8.12	3611	IMDb
736	368	7.93	5325	MyAnimeList
737	369	7.74	4241	IMDb
738	369	7.65	6225	MyAnimeList
739	370	7.95	3539	IMDb
740	370	7.71	5254	MyAnimeList
741	371	8.40	2656	IMDb
742	371	8.24	3035	MyAnimeList
743	372	7.85	4435	IMDb
744	372	7.69	5754	MyAnimeList
745	373	8.38	3489	IMDb
746	373	8.29	3995	MyAnimeList
747	374	8.01	3106	IMDb
748	374	7.92	4331	MyAnimeList
749	375	8.11	4014	IMDb
750	375	8.02	5790	MyAnimeList
751	376	8.36	3575	IMDb
752	376	8.29	4889	MyAnimeList
753	377	7.71	3227	IMDb
754	377	7.61	3886	MyAnimeList
755	378	8.29	4371	IMDb
756	378	8.18	6071	MyAnimeList
757	379	6.40	3826	IMDb
758	379	6.21	4303	MyAnimeList
759	380	7.87	3375	IMDb
760	380	7.72	4920	MyAnimeList
761	381	7.87	2853	IMDb
762	381	7.64	3474	MyAnimeList
763	382	7.79	2882	IMDb
764	382	7.71	4032	MyAnimeList
765	383	8.35	3636	IMDb
766	383	8.21	4781	MyAnimeList
767	384	8.17	3089	IMDb
768	384	7.97	4476	MyAnimeList
769	385	9.10	8072	IMDb
770	385	9.03	10700	MyAnimeList
771	386	7.50	7488	IMDb
772	386	7.35	9952	MyAnimeList
773	387	8.99	7386	IMDb
774	387	8.92	8731	MyAnimeList
775	388	8.77	7348	IMDb
776	388	8.56	9415	MyAnimeList
777	389	9.11	5655	IMDb
778	389	8.97	8045	MyAnimeList
779	390	9.05	8493	IMDb
780	390	8.85	11306	MyAnimeList
781	391	7.50	6728	IMDb
782	391	7.44	10076	MyAnimeList
783	392	8.74	8932	IMDb
784	392	8.68	11285	MyAnimeList
785	393	9.40	9098	IMDb
786	393	9.22	11537	MyAnimeList
787	394	9.04	8692	IMDb
788	394	8.81	10867	MyAnimeList
789	395	9.30	7456	IMDb
790	395	9.12	9238	MyAnimeList
791	396	9.19	7417	IMDb
792	396	8.99	8819	MyAnimeList
793	397	7.50	5525	IMDb
794	397	7.39	7565	MyAnimeList
795	398	9.18	8519	IMDb
796	398	9.08	10550	MyAnimeList
797	399	9.56	8151	IMDb
798	399	9.49	11605	MyAnimeList
799	400	9.40	8745	IMDb
800	400	9.35	10340	MyAnimeList
801	401	8.71	7675	IMDb
802	401	8.52	8591	MyAnimeList
803	402	9.06	6316	IMDb
804	402	8.97	9129	MyAnimeList
805	403	7.50	7324	IMDb
806	403	7.39	10446	MyAnimeList
807	404	8.98	7676	IMDb
808	404	8.80	9428	MyAnimeList
809	405	8.81	7909	IMDb
810	405	8.72	9650	MyAnimeList
811	406	7.50	8987	IMDb
812	406	7.27	13162	MyAnimeList
813	407	9.08	7293	IMDb
814	407	8.84	10769	MyAnimeList
815	408	9.42	6632	IMDb
816	408	9.29	7691	MyAnimeList
817	409	9.39	7210	IMDb
818	409	9.17	8798	MyAnimeList
819	410	9.44	8861	IMDb
820	410	9.28	13177	MyAnimeList
821	411	8.81	6348	IMDb
822	411	8.72	8624	MyAnimeList
823	412	9.48	5785	IMDb
824	412	9.29	6804	MyAnimeList
825	413	9.31	7694	IMDb
826	413	9.09	9042	MyAnimeList
827	414	9.36	7530	IMDb
828	414	9.21	10901	MyAnimeList
829	415	9.58	5497	IMDb
830	415	9.34	8162	MyAnimeList
831	416	9.62	7231	IMDb
832	416	9.52	9702	MyAnimeList
833	417	9.54	7504	IMDb
834	417	9.33	9396	MyAnimeList
835	418	9.02	6418	IMDb
836	418	8.87	8336	MyAnimeList
837	419	9.60	7195	IMDb
838	419	9.38	10545	MyAnimeList
839	420	9.07	7543	IMDb
840	420	8.98	8737	MyAnimeList
841	421	9.56	7605	IMDb
842	421	9.43	8829	MyAnimeList
843	422	9.04	8556	IMDb
844	422	8.89	11651	MyAnimeList
845	423	8.92	8512	IMDb
846	423	8.68	11548	MyAnimeList
847	424	8.84	8413	IMDb
848	424	8.76	11678	MyAnimeList
849	425	9.54	7467	IMDb
850	425	9.36	8389	MyAnimeList
851	426	7.50	8606	IMDb
852	426	7.26	11766	MyAnimeList
853	427	9.07	8591	IMDb
854	427	8.97	11880	MyAnimeList
855	428	7.50	7331	IMDb
856	428	7.38	9875	MyAnimeList
857	429	9.26	7247	IMDb
858	429	9.11	7990	MyAnimeList
859	430	8.69	7420	IMDb
860	430	8.59	11063	MyAnimeList
861	431	7.50	8481	IMDb
862	431	7.32	12063	MyAnimeList
863	432	8.78	5800	IMDb
864	432	8.70	6825	MyAnimeList
865	433	9.45	6439	IMDb
866	433	9.32	8043	MyAnimeList
867	434	9.21	9143	IMDb
868	434	9.11	12558	MyAnimeList
869	435	9.29	8649	IMDb
870	435	9.09	9837	MyAnimeList
871	436	9.20	5649	IMDb
872	436	9.15	6601	MyAnimeList
873	437	9.09	8373	IMDb
874	437	8.93	12083	MyAnimeList
875	438	9.18	5599	IMDb
876	438	9.09	8103	MyAnimeList
877	439	9.13	5614	IMDb
878	439	9.07	8253	MyAnimeList
879	440	9.21	5563	IMDb
880	440	8.97	6819	MyAnimeList
881	441	9.23	8253	IMDb
882	441	9.04	10393	MyAnimeList
883	442	8.83	6339	IMDb
884	442	8.61	7959	MyAnimeList
885	443	8.99	8265	IMDb
886	443	8.91	12359	MyAnimeList
887	444	9.15	9083	IMDb
888	444	9.09	11579	MyAnimeList
889	445	9.00	8316	IMDb
890	445	8.76	10467	MyAnimeList
891	446	8.71	6462	IMDb
892	446	8.46	8376	MyAnimeList
893	447	9.56	7055	IMDb
894	447	9.37	9624	MyAnimeList
895	448	9.26	8424	IMDb
896	448	9.07	9542	MyAnimeList
897	449	9.35	7810	IMDb
898	449	9.15	9580	MyAnimeList
899	450	8.68	6592	IMDb
900	450	8.56	7962	MyAnimeList
901	451	8.86	7118	IMDb
902	451	8.70	8991	MyAnimeList
903	452	7.50	6763	IMDb
904	452	7.43	9057	MyAnimeList
905	453	9.04	6531	IMDb
906	453	8.91	7405	MyAnimeList
907	454	9.53	9098	IMDb
908	454	9.37	10624	MyAnimeList
909	455	8.81	6566	IMDb
910	455	8.66	7388	MyAnimeList
911	456	9.08	7251	IMDb
912	456	9.01	8706	MyAnimeList
913	457	9.27	7660	IMDb
914	457	9.18	8753	MyAnimeList
915	458	9.57	6682	IMDb
916	458	9.40	9499	MyAnimeList
917	459	8.99	8489	IMDb
918	459	8.77	12645	MyAnimeList
919	460	8.98	8982	IMDb
920	460	8.89	11008	MyAnimeList
921	461	9.59	6530	IMDb
922	461	9.40	8465	MyAnimeList
923	462	8.91	6846	IMDb
924	462	8.70	8606	MyAnimeList
925	463	9.21	7654	IMDb
926	463	9.05	10506	MyAnimeList
927	464	9.58	7166	IMDb
928	464	9.39	9139	MyAnimeList
929	465	9.33	8502	IMDb
930	465	9.12	10743	MyAnimeList
931	466	9.28	6345	IMDb
932	466	9.10	8794	MyAnimeList
933	467	8.75	9145	IMDb
934	467	8.60	11525	MyAnimeList
935	468	9.55	8026	IMDb
936	468	9.39	11367	MyAnimeList
937	469	9.52	7448	IMDb
938	469	9.34	8445	MyAnimeList
939	470	9.30	6767	IMDb
940	470	9.12	7563	MyAnimeList
941	471	9.32	6934	IMDb
942	471	9.12	10305	MyAnimeList
943	472	8.69	6407	IMDb
944	472	8.54	8377	MyAnimeList
945	473	9.22	7107	IMDb
946	473	9.09	10013	MyAnimeList
947	474	9.15	6730	IMDb
948	474	9.10	7684	MyAnimeList
949	475	9.58	5874	IMDb
950	475	9.34	6794	MyAnimeList
951	476	9.11	6213	IMDb
952	476	8.96	8017	MyAnimeList
953	477	9.33	6632	IMDb
954	477	9.22	9444	MyAnimeList
955	478	9.48	7863	IMDb
956	478	9.29	9166	MyAnimeList
957	479	8.91	6092	IMDb
958	479	8.83	8065	MyAnimeList
959	480	8.90	6954	IMDb
960	480	8.81	9430	MyAnimeList
961	481	8.71	7736	IMDb
962	481	8.62	10342	MyAnimeList
963	482	9.34	6209	IMDb
964	482	9.14	8838	MyAnimeList
965	483	7.50	5820	IMDb
966	483	7.28	6837	MyAnimeList
967	484	9.11	6421	IMDb
968	484	8.89	8418	MyAnimeList
969	485	9.24	7726	IMDb
970	485	9.07	9573	MyAnimeList
971	486	9.26	8483	IMDb
972	486	9.07	10340	MyAnimeList
973	487	8.76	5940	IMDb
974	487	8.69	7259	MyAnimeList
975	488	9.33	7350	IMDb
976	488	9.20	8490	MyAnimeList
977	489	8.85	7816	IMDb
978	489	8.66	10614	MyAnimeList
979	490	9.20	7271	IMDb
980	490	9.12	8913	MyAnimeList
981	491	8.73	6782	IMDb
982	491	8.68	7830	MyAnimeList
983	492	9.59	7330	IMDb
984	492	9.44	10070	MyAnimeList
985	493	9.47	7267	IMDb
986	493	9.40	8083	MyAnimeList
987	494	8.95	6467	IMDb
988	494	8.79	7548	MyAnimeList
989	495	9.38	8304	IMDb
990	495	9.22	9510	MyAnimeList
991	496	9.41	8519	IMDb
992	496	9.29	12174	MyAnimeList
993	497	7.50	8128	IMDb
994	497	7.34	12158	MyAnimeList
995	498	9.46	8250	IMDb
996	498	9.35	12372	MyAnimeList
997	499	9.01	8494	IMDb
998	499	8.87	12720	MyAnimeList
999	500	8.90	8472	IMDb
1000	500	8.73	10507	MyAnimeList
1001	501	9.27	6060	IMDb
1002	501	9.19	7166	MyAnimeList
1003	502	8.74	6752	IMDb
1004	502	8.63	8882	MyAnimeList
1005	503	9.34	6522	IMDb
1006	503	9.24	9412	MyAnimeList
1007	504	9.32	5796	IMDb
1008	504	9.08	8197	MyAnimeList
1009	505	9.61	8682	IMDb
1010	505	9.53	12557	MyAnimeList
1011	506	9.35	8538	IMDb
1012	506	9.15	11701	MyAnimeList
1013	507	9.22	6445	IMDb
1014	507	9.09	8254	MyAnimeList
1015	508	9.51	5788	IMDb
1016	508	9.36	7010	MyAnimeList
1017	509	9.03	8993	IMDb
1018	509	8.91	9901	MyAnimeList
1019	510	9.37	8173	IMDb
1020	510	9.23	11161	MyAnimeList
1021	511	8.74	7438	IMDb
1022	511	8.65	9460	MyAnimeList
1023	512	8.93	8538	IMDb
1024	512	8.81	11365	MyAnimeList
1025	513	9.14	6725	IMDb
1026	513	8.95	7527	MyAnimeList
1027	514	9.42	7158	IMDb
1028	514	9.35	10329	MyAnimeList
1029	515	9.06	9023	IMDb
1030	515	8.97	12410	MyAnimeList
1031	516	9.67	6034	IMDb
1032	516	9.43	7298	MyAnimeList
1033	517	7.42	3616	IMDb
1034	517	7.19	4217	MyAnimeList
1035	518	7.47	4264	IMDb
1036	518	7.37	5808	MyAnimeList
1037	519	7.18	3824	IMDb
1038	519	7.10	4552	MyAnimeList
1039	520	7.19	4257	IMDb
1040	520	6.98	6365	MyAnimeList
1041	521	7.30	3020	IMDb
1042	521	7.17	4204	MyAnimeList
1043	522	7.47	4624	IMDb
1044	522	7.39	6516	MyAnimeList
1045	523	7.31	4846	IMDb
1046	523	7.23	6358	MyAnimeList
1047	524	6.00	4167	IMDb
1048	524	5.86	5787	MyAnimeList
1049	525	7.32	3695	IMDb
1050	525	7.13	5335	MyAnimeList
1051	526	7.27	4369	IMDb
1052	526	7.10	5477	MyAnimeList
1053	527	7.48	3156	IMDb
1054	527	7.37	3577	MyAnimeList
1055	528	7.74	4083	IMDb
1056	528	7.53	5618	MyAnimeList
1057	529	7.80	3477	IMDb
1058	529	7.65	4533	MyAnimeList
1059	530	7.46	2988	IMDb
1060	530	7.23	4427	MyAnimeList
1061	531	7.29	3869	IMDb
1062	531	7.12	5073	MyAnimeList
1063	532	8.11	4729	IMDb
1064	532	8.03	6830	MyAnimeList
1065	533	7.52	4232	IMDb
1066	533	7.32	6270	MyAnimeList
1067	534	7.20	3013	IMDb
1068	534	7.10	3362	MyAnimeList
1069	535	6.00	4442	IMDb
1070	535	5.85	6003	MyAnimeList
1071	536	7.57	4269	IMDb
1072	536	7.50	5612	MyAnimeList
1073	537	7.44	3493	IMDb
1074	537	7.29	4126	MyAnimeList
1075	538	7.68	3653	IMDb
1076	538	7.50	5237	MyAnimeList
1077	539	7.24	4263	IMDb
1078	539	7.04	6132	MyAnimeList
1079	540	6.00	3050	IMDb
1080	540	5.86	3908	MyAnimeList
1081	541	7.47	4348	IMDb
1082	541	7.27	4990	MyAnimeList
1083	542	7.84	3204	IMDb
1084	542	7.60	4194	MyAnimeList
1085	543	7.86	3210	IMDb
1086	543	7.78	4533	MyAnimeList
1087	544	8.01	4407	IMDb
1088	544	7.95	6270	MyAnimeList
1089	545	7.24	4290	IMDb
1090	545	7.07	4851	MyAnimeList
1091	546	7.52	3869	IMDb
1092	546	7.36	4824	MyAnimeList
1093	547	7.28	4016	IMDb
1094	547	7.09	4784	MyAnimeList
1095	548	7.22	4588	IMDb
1096	548	7.12	5912	MyAnimeList
1097	549	7.32	4723	IMDb
1098	549	7.10	6239	MyAnimeList
1099	550	7.88	3710	IMDb
1100	550	7.77	4698	MyAnimeList
1101	551	7.43	3034	IMDb
1102	551	7.31	3946	MyAnimeList
1103	552	7.35	4472	IMDb
1104	552	7.10	6625	MyAnimeList
1105	553	6.00	3800	IMDb
1106	553	5.89	5464	MyAnimeList
1107	554	7.70	2895	IMDb
1108	554	7.61	3837	MyAnimeList
1109	555	7.77	3798	IMDb
1110	555	7.60	4927	MyAnimeList
1111	556	7.36	4662	IMDb
1112	556	7.16	5585	MyAnimeList
1113	557	6.00	3691	IMDb
1114	557	5.90	4571	MyAnimeList
1115	558	8.00	4762	IMDb
1116	558	7.95	6490	MyAnimeList
1117	559	7.86	3085	IMDb
1118	559	7.70	3687	MyAnimeList
1119	560	7.24	4853	IMDb
1120	560	7.05	5518	MyAnimeList
1121	561	8.02	3909	IMDb
1122	561	7.83	4882	MyAnimeList
1123	562	7.26	3069	IMDb
1124	562	7.18	4382	MyAnimeList
1125	563	7.71	3741	IMDb
1126	563	7.47	4469	MyAnimeList
1127	564	7.48	4465	IMDb
1128	564	7.29	6224	MyAnimeList
1129	565	7.44	3027	IMDb
1130	565	7.35	4274	MyAnimeList
1131	566	7.33	3205	IMDb
1132	566	7.19	4046	MyAnimeList
1133	567	8.09	3291	IMDb
1134	567	7.98	3968	MyAnimeList
1135	568	7.33	4238	IMDb
1136	568	7.11	5843	MyAnimeList
1137	569	6.00	4535	IMDb
1138	569	5.88	5153	MyAnimeList
1139	570	7.51	3896	IMDb
1140	570	7.32	4691	MyAnimeList
1141	571	7.21	3680	IMDb
1142	571	7.07	5149	MyAnimeList
1143	572	7.61	4471	IMDb
1144	572	7.53	4939	MyAnimeList
1145	573	8.48	3138	IMDb
1146	573	8.27	3919	MyAnimeList
1147	574	8.17	4033	IMDb
1148	574	8.07	5747	MyAnimeList
1149	575	6.60	3425	IMDb
1150	575	6.37	4375	MyAnimeList
1151	576	8.63	5150	IMDb
1152	576	8.51	5752	MyAnimeList
1153	577	7.94	4574	IMDb
1154	577	7.73	5754	MyAnimeList
1155	578	6.60	4820	IMDb
1156	578	6.52	5715	MyAnimeList
1157	579	8.04	5272	IMDb
1158	579	7.98	7104	MyAnimeList
1159	580	8.06	4209	IMDb
1160	580	7.90	4732	MyAnimeList
1161	581	7.91	3729	IMDb
1162	581	7.68	4886	MyAnimeList
1163	582	8.53	5072	IMDb
1164	582	8.28	7165	MyAnimeList
1165	583	8.29	4372	IMDb
1166	583	8.06	5687	MyAnimeList
1167	584	7.95	3999	IMDb
1168	584	7.86	5831	MyAnimeList
1169	585	7.84	5515	IMDb
1170	585	7.68	7758	MyAnimeList
1171	586	8.70	3505	IMDb
1172	586	8.52	4229	MyAnimeList
1173	587	8.64	3406	IMDb
1174	587	8.39	4045	MyAnimeList
1175	588	8.53	4080	IMDb
1176	588	8.31	5867	MyAnimeList
1177	589	8.34	5098	IMDb
1178	589	8.15	7471	MyAnimeList
1179	590	6.60	4859	IMDb
1180	590	6.36	6440	MyAnimeList
1181	591	7.96	5507	IMDb
1182	591	7.73	7141	MyAnimeList
1183	592	8.24	3483	IMDb
1184	592	8.14	4136	MyAnimeList
1185	593	7.78	5349	IMDb
1186	593	7.69	6163	MyAnimeList
1187	594	8.64	5183	IMDb
1188	594	8.53	5746	MyAnimeList
1189	595	8.64	5026	IMDb
1190	595	8.42	7258	MyAnimeList
1191	596	8.13	5404	IMDb
1192	596	8.00	6162	MyAnimeList
1193	597	7.91	3635	IMDb
1194	597	7.67	5149	MyAnimeList
1195	598	8.39	3672	IMDb
1196	598	8.15	5057	MyAnimeList
1197	599	8.52	3783	IMDb
1198	599	8.35	4426	MyAnimeList
1199	600	8.43	3567	IMDb
1200	600	8.23	5277	MyAnimeList
1201	601	8.15	5522	IMDb
1202	601	7.91	6145	MyAnimeList
1203	602	8.65	5461	IMDb
1204	602	8.56	7242	MyAnimeList
1205	603	7.91	4960	IMDb
1206	603	7.81	7405	MyAnimeList
1207	604	8.61	3480	IMDb
1208	604	8.42	4717	MyAnimeList
1209	605	8.20	3878	IMDb
1210	605	8.10	4370	MyAnimeList
1211	606	7.88	3282	IMDb
1212	606	7.75	4571	MyAnimeList
1213	607	8.61	4391	IMDb
1214	607	8.48	5789	MyAnimeList
1215	608	8.23	5228	IMDb
1216	608	8.05	7187	MyAnimeList
1217	609	7.85	5187	IMDb
1218	609	7.74	6366	MyAnimeList
1219	610	7.85	3663	IMDb
1220	610	7.72	5101	MyAnimeList
1221	611	8.62	3489	IMDb
1222	611	8.45	4694	MyAnimeList
1223	612	7.81	5405	IMDb
1224	612	7.73	7869	MyAnimeList
1225	613	7.88	3743	IMDb
1226	613	7.79	5161	MyAnimeList
1227	614	8.47	3878	IMDb
1228	614	8.36	4634	MyAnimeList
1229	615	6.60	4569	IMDb
1230	615	6.38	5306	MyAnimeList
1231	616	8.18	3944	IMDb
1232	616	8.00	5285	MyAnimeList
1233	617	7.80	3665	IMDb
1234	617	7.69	4151	MyAnimeList
1235	618	8.07	4176	IMDb
1236	618	7.92	5697	MyAnimeList
1237	619	8.29	3696	IMDb
1238	619	8.06	4611	MyAnimeList
1239	620	8.03	4328	IMDb
1240	620	7.93	5225	MyAnimeList
1241	621	6.60	4976	IMDb
1242	621	6.42	5644	MyAnimeList
1243	622	8.29	5468	IMDb
1244	622	8.12	7225	MyAnimeList
1245	623	8.55	4224	IMDb
1246	623	8.39	6111	MyAnimeList
1247	624	8.61	4353	IMDb
1248	624	8.54	6360	MyAnimeList
1249	625	8.25	5310	IMDb
1250	625	8.04	7280	MyAnimeList
1251	626	7.89	4987	IMDb
1252	626	7.81	7449	MyAnimeList
1253	627	8.54	3564	IMDb
1254	627	8.41	5329	MyAnimeList
1255	628	8.72	4694	IMDb
1256	628	8.50	5647	MyAnimeList
1257	629	8.64	3431	IMDb
1258	629	8.51	4319	MyAnimeList
1259	630	8.04	4313	IMDb
1260	630	7.82	6101	MyAnimeList
1261	631	8.27	4226	IMDb
1262	631	8.14	4899	MyAnimeList
1263	632	8.49	5398	IMDb
1264	632	8.26	7152	MyAnimeList
1265	633	8.05	4487	IMDb
1266	633	7.93	5673	MyAnimeList
1267	634	8.24	4653	IMDb
1268	634	8.18	5630	MyAnimeList
1269	635	8.35	4844	IMDb
1270	635	8.29	7052	MyAnimeList
1271	636	8.00	4961	IMDb
1272	636	7.77	7237	MyAnimeList
1273	637	6.60	5123	IMDb
1274	637	6.49	6209	MyAnimeList
1275	638	8.43	3501	IMDb
1276	638	8.21	4039	MyAnimeList
1277	639	8.20	5142	IMDb
1278	639	8.10	6513	MyAnimeList
1279	640	7.96	3756	IMDb
1280	640	7.75	5244	MyAnimeList
1281	641	8.60	5131	IMDb
1282	641	8.45	5970	MyAnimeList
1283	642	8.26	3585	IMDb
1284	642	8.04	5204	MyAnimeList
1285	643	6.60	3714	IMDb
1286	643	6.38	5328	MyAnimeList
1287	644	8.21	5350	IMDb
1288	644	8.02	6471	MyAnimeList
1289	645	8.25	4712	IMDb
1290	645	8.18	5240	MyAnimeList
1291	646	8.34	3680	IMDb
1292	646	8.12	4911	MyAnimeList
1293	647	7.93	5297	IMDb
1294	647	7.73	7286	MyAnimeList
1295	648	8.14	3647	IMDb
1296	648	7.98	5419	MyAnimeList
1297	649	8.39	4808	IMDb
1298	649	8.29	6076	MyAnimeList
1299	650	6.60	5039	IMDb
1300	650	6.40	5560	MyAnimeList
1301	651	8.39	4635	IMDb
1302	651	8.34	5566	MyAnimeList
1303	652	8.07	5460	IMDb
1304	652	7.89	6931	MyAnimeList
1305	653	8.11	3848	IMDb
1306	653	7.97	5275	MyAnimeList
1307	654	8.15	3510	IMDb
1308	654	8.00	4790	MyAnimeList
1309	655	8.13	4739	IMDb
1310	655	7.96	5778	MyAnimeList
1311	656	7.84	5508	IMDb
1312	656	7.66	7956	MyAnimeList
1313	657	8.45	5292	IMDb
1314	657	8.34	6138	MyAnimeList
1315	658	8.63	5096	IMDb
1316	658	8.42	6828	MyAnimeList
1317	659	8.42	4906	IMDb
1318	659	8.24	7354	MyAnimeList
1319	660	8.17	4155	IMDb
1320	660	8.11	5747	MyAnimeList
1321	661	7.96	4918	IMDb
1322	661	7.87	6461	MyAnimeList
1323	662	8.63	4795	IMDb
1324	662	8.48	6896	MyAnimeList
1325	663	8.60	3688	IMDb
1326	663	8.53	4245	MyAnimeList
1327	664	8.54	5000	IMDb
1328	664	8.45	6859	MyAnimeList
1329	665	7.86	4081	IMDb
1330	665	7.66	4990	MyAnimeList
1331	666	8.09	3867	IMDb
1332	666	7.98	5570	MyAnimeList
1333	667	8.59	4595	IMDb
1334	667	8.35	5185	MyAnimeList
1335	668	8.25	5236	IMDb
1336	668	8.12	6384	MyAnimeList
1337	669	6.60	5206	IMDb
1338	669	6.52	6143	MyAnimeList
1339	670	8.32	5324	IMDb
1340	670	8.18	6530	MyAnimeList
1341	671	8.51	4379	IMDb
1342	671	8.33	5126	MyAnimeList
1343	672	7.78	3896	IMDb
1344	672	7.58	4548	MyAnimeList
1345	673	8.24	5001	IMDb
1346	673	8.17	6730	MyAnimeList
1347	674	8.16	5456	IMDb
1348	674	8.03	6083	MyAnimeList
1349	675	8.13	3311	IMDb
1350	675	8.02	4745	MyAnimeList
1351	676	8.42	4693	IMDb
1352	676	8.32	6464	MyAnimeList
1353	677	7.90	4144	IMDb
1354	677	7.73	4835	MyAnimeList
1355	678	8.06	3935	IMDb
1356	678	7.86	5267	MyAnimeList
1357	679	8.61	5524	IMDb
1358	679	8.49	8068	MyAnimeList
1359	680	7.96	5417	IMDb
1360	680	7.73	6832	MyAnimeList
1361	681	8.46	3575	IMDb
1362	681	8.26	4775	MyAnimeList
1363	682	8.12	4746	IMDb
1364	682	8.06	6884	MyAnimeList
1365	683	8.28	3389	IMDb
1366	683	8.03	4625	MyAnimeList
1367	684	7.80	4835	IMDb
1368	684	7.67	6053	MyAnimeList
1369	685	8.23	3625	IMDb
1370	685	8.04	4901	MyAnimeList
1371	686	8.40	4773	IMDb
1372	686	8.30	6406	MyAnimeList
1373	687	8.56	3516	IMDb
1374	687	8.37	4033	MyAnimeList
1375	688	7.88	3727	IMDb
1376	688	7.79	4491	MyAnimeList
1377	689	7.97	4866	IMDb
1378	689	7.86	5429	MyAnimeList
1379	690	7.98	5384	IMDb
1380	690	7.86	5928	MyAnimeList
1381	691	8.63	5163	IMDb
1382	691	8.45	5987	MyAnimeList
1383	692	8.26	4911	IMDb
1384	692	8.19	5904	MyAnimeList
1385	693	8.71	3947	IMDb
1386	693	8.57	4499	MyAnimeList
1387	694	7.82	3935	IMDb
1388	694	7.61	4820	MyAnimeList
1389	695	7.87	4989	IMDb
1390	695	7.81	7188	MyAnimeList
1391	696	7.94	4086	IMDb
1392	696	7.80	5510	MyAnimeList
1393	697	7.87	5117	IMDb
1394	697	7.78	6449	MyAnimeList
1395	698	8.04	4149	IMDb
1396	698	7.82	5891	MyAnimeList
1397	699	8.53	3534	IMDb
1398	699	8.34	3970	MyAnimeList
1399	700	7.93	4218	IMDb
1400	700	7.76	5993	MyAnimeList
1401	701	7.95	4136	IMDb
1402	701	7.83	4597	MyAnimeList
1403	702	8.57	5475	IMDb
1404	702	8.49	8038	MyAnimeList
1405	703	8.17	3383	IMDb
1406	703	8.07	4146	MyAnimeList
1407	704	8.42	5010	IMDb
1408	704	8.25	6643	MyAnimeList
1409	705	8.41	4042	IMDb
1410	705	8.26	5578	MyAnimeList
1411	706	8.40	3840	IMDb
1412	706	8.28	5262	MyAnimeList
1413	707	8.57	4539	IMDb
1414	707	8.32	5091	MyAnimeList
1415	708	7.93	5194	IMDb
1416	708	7.71	7519	MyAnimeList
1417	709	8.24	3823	IMDb
1418	709	8.00	4282	MyAnimeList
1419	710	8.38	4189	IMDb
1420	710	8.28	5377	MyAnimeList
1421	711	8.20	5211	IMDb
1422	711	8.06	5979	MyAnimeList
1423	712	8.39	3511	IMDb
1424	712	8.26	4644	MyAnimeList
1425	713	6.60	3484	IMDb
1426	713	6.43	4695	MyAnimeList
1427	714	8.26	3746	IMDb
1428	714	8.08	5544	MyAnimeList
1429	715	7.83	3782	IMDb
1430	715	7.69	5007	MyAnimeList
1431	716	8.22	4761	IMDb
1432	716	8.03	5454	MyAnimeList
1433	717	7.99	4049	IMDb
1434	717	7.77	6015	MyAnimeList
1435	718	8.27	4863	IMDb
1436	718	8.21	5668	MyAnimeList
1437	719	8.45	4907	IMDb
1438	719	8.38	6596	MyAnimeList
1439	720	8.65	4165	IMDb
1440	720	8.51	5883	MyAnimeList
1441	721	7.88	4214	IMDb
1442	721	7.64	6047	MyAnimeList
1443	722	8.51	4295	IMDb
1444	722	8.33	6367	MyAnimeList
1445	723	8.25	4475	IMDb
1446	723	8.19	6596	MyAnimeList
1447	724	8.23	4426	IMDb
1448	724	8.00	5182	MyAnimeList
1449	725	8.47	3569	IMDb
1450	725	8.34	4783	MyAnimeList
1451	726	8.25	4147	IMDb
1452	726	8.00	6081	MyAnimeList
1453	727	8.04	5452	IMDb
1454	727	7.80	6984	MyAnimeList
1455	728	8.17	4858	IMDb
1456	728	7.97	5924	MyAnimeList
1457	729	8.59	4885	IMDb
1458	729	8.35	6609	MyAnimeList
1459	730	8.37	3935	IMDb
1460	730	8.25	5386	MyAnimeList
1461	731	8.39	5441	IMDb
1462	731	8.24	7496	MyAnimeList
1463	732	7.89	4074	IMDb
1464	732	7.74	5411	MyAnimeList
1465	733	8.17	4966	IMDb
1466	733	7.95	6030	MyAnimeList
1467	734	8.54	4458	IMDb
1468	734	8.48	5162	MyAnimeList
1469	735	7.97	4971	IMDb
1470	735	7.89	6038	MyAnimeList
1471	736	8.57	4837	IMDb
1472	736	8.46	6778	MyAnimeList
1473	737	6.60	5115	IMDb
1474	737	6.53	7402	MyAnimeList
1475	738	8.59	4954	IMDb
1476	738	8.43	5920	MyAnimeList
1477	739	8.53	3928	IMDb
1478	739	8.35	5776	MyAnimeList
1479	740	8.68	5480	IMDb
1480	740	8.57	7238	MyAnimeList
1481	741	6.60	3846	IMDb
1482	741	6.43	5431	MyAnimeList
1483	742	8.56	5335	IMDb
1484	742	8.37	7250	MyAnimeList
1485	743	8.29	4640	IMDb
1486	743	8.08	6893	MyAnimeList
1487	744	7.95	4819	IMDb
1488	744	7.86	5635	MyAnimeList
1489	745	8.51	4246	IMDb
1490	745	8.35	4891	MyAnimeList
1491	746	8.40	4025	IMDb
1492	746	8.21	4676	MyAnimeList
1493	747	8.28	3725	IMDb
1494	747	8.04	5014	MyAnimeList
1495	748	8.44	5017	IMDb
1496	748	8.32	7092	MyAnimeList
1497	749	8.19	4055	IMDb
1498	749	8.13	5279	MyAnimeList
1499	750	8.48	3827	IMDb
1500	750	8.39	4536	MyAnimeList
1501	751	8.32	4140	IMDb
1502	751	8.12	5432	MyAnimeList
1503	752	8.75	6028	IMDb
1504	752	8.70	8243	MyAnimeList
1505	753	8.83	5118	IMDb
1506	753	8.66	7592	MyAnimeList
1507	754	8.28	5866	IMDb
1508	754	8.04	7358	MyAnimeList
1509	755	8.25	5855	IMDb
1510	755	8.04	7318	MyAnimeList
1511	756	8.40	3708	IMDb
1512	756	8.17	4364	MyAnimeList
1513	757	8.87	4014	IMDb
1514	757	8.63	5279	MyAnimeList
1515	758	6.80	3762	IMDb
1516	758	6.62	5302	MyAnimeList
1517	759	8.38	3857	IMDb
1518	759	8.22	5326	MyAnimeList
1519	760	8.71	5200	IMDb
1520	760	8.47	7273	MyAnimeList
1521	761	8.41	4420	IMDb
1522	761	8.34	4957	MyAnimeList
1523	762	8.50	5023	IMDb
1524	762	8.40	6044	MyAnimeList
1525	763	8.57	4671	IMDb
1526	763	8.52	6396	MyAnimeList
1527	764	8.58	5130	IMDb
1528	764	8.38	6844	MyAnimeList
1529	765	8.05	5896	IMDb
1530	765	7.98	8341	MyAnimeList
1531	766	8.06	5494	IMDb
1532	766	7.92	6911	MyAnimeList
1533	767	8.43	4920	IMDb
1534	767	8.35	6181	MyAnimeList
1535	768	8.49	5976	IMDb
1536	768	8.41	8192	MyAnimeList
1537	769	8.73	5405	IMDb
1538	769	8.61	7998	MyAnimeList
1539	770	8.50	3905	IMDb
1540	770	8.45	5227	MyAnimeList
1541	771	8.87	4354	IMDb
1542	771	8.67	6363	MyAnimeList
1543	772	8.37	5198	IMDb
1544	772	8.22	6052	MyAnimeList
1545	773	8.76	4080	IMDb
1546	773	8.67	5793	MyAnimeList
1547	774	8.78	5907	IMDb
1548	774	8.53	7587	MyAnimeList
1549	775	8.25	3766	IMDb
1550	775	8.18	5235	MyAnimeList
1551	776	8.29	3917	IMDb
1552	776	8.11	4465	MyAnimeList
1553	777	8.83	4386	IMDb
1554	777	8.69	5905	MyAnimeList
1555	778	8.53	4999	IMDb
1556	778	8.41	6131	MyAnimeList
1557	779	7.98	4209	IMDb
1558	779	7.89	5875	MyAnimeList
1559	780	8.77	3932	IMDb
1560	780	8.57	5705	MyAnimeList
1561	781	8.32	4356	IMDb
1562	781	8.16	5097	MyAnimeList
1563	782	8.77	5725	IMDb
1564	782	8.69	7530	MyAnimeList
1565	783	8.81	3789	IMDb
1566	783	8.74	4196	MyAnimeList
1567	784	8.01	5040	IMDb
1568	784	7.88	6733	MyAnimeList
1569	785	8.50	4945	IMDb
1570	785	8.25	6373	MyAnimeList
1571	786	8.32	4152	IMDb
1572	786	8.12	5784	MyAnimeList
1573	787	8.42	4863	IMDb
1574	787	8.29	6326	MyAnimeList
1575	788	8.78	5596	IMDb
1576	788	8.61	6526	MyAnimeList
1577	789	8.40	4043	IMDb
1578	789	8.16	5513	MyAnimeList
1579	790	8.67	4796	IMDb
1580	790	8.55	5695	MyAnimeList
1581	791	8.04	4514	IMDb
1582	791	7.98	5338	MyAnimeList
1583	792	8.32	4762	IMDb
1584	792	8.18	5326	MyAnimeList
1585	793	8.28	5341	IMDb
1586	793	8.13	7647	MyAnimeList
1587	794	8.23	4947	IMDb
1588	794	8.15	6735	MyAnimeList
1589	795	8.59	5667	IMDb
1590	795	8.44	7086	MyAnimeList
1591	796	8.47	4473	IMDb
1592	796	8.25	5791	MyAnimeList
1593	797	8.55	4842	IMDb
1594	797	8.47	5646	MyAnimeList
1595	798	8.58	4123	IMDb
1596	798	8.49	5132	MyAnimeList
1597	799	8.09	4170	IMDb
1598	799	7.88	5788	MyAnimeList
1599	800	8.43	4121	IMDb
1600	800	8.35	5906	MyAnimeList
1601	801	6.80	3706	IMDb
1602	801	6.64	4315	MyAnimeList
1603	802	8.02	5016	IMDb
1604	802	7.96	6035	MyAnimeList
1605	803	8.88	5083	IMDb
1606	803	8.72	5629	MyAnimeList
1607	804	8.60	4301	IMDb
1608	804	8.53	5503	MyAnimeList
1609	805	8.80	4022	IMDb
1610	805	8.58	5390	MyAnimeList
1611	806	8.75	4050	IMDb
1612	806	8.57	4883	MyAnimeList
1613	807	8.30	4722	IMDb
1614	807	8.13	5628	MyAnimeList
1615	808	8.08	4100	IMDb
1616	808	7.86	5337	MyAnimeList
1617	809	8.12	3838	IMDb
1618	809	7.97	5165	MyAnimeList
1619	810	6.80	5540	IMDb
1620	810	6.65	6354	MyAnimeList
1621	811	8.10	5093	IMDb
1622	811	7.88	7429	MyAnimeList
1623	812	8.59	4892	IMDb
1624	812	8.47	5466	MyAnimeList
1625	813	8.20	5585	IMDb
1626	813	7.99	6995	MyAnimeList
1627	814	8.68	5484	IMDb
1628	814	8.49	6246	MyAnimeList
1629	815	8.43	4175	IMDb
1630	815	8.21	5065	MyAnimeList
1631	816	8.36	4067	IMDb
1632	816	8.17	5757	MyAnimeList
1633	817	8.09	3617	IMDb
1634	817	7.91	4973	MyAnimeList
1635	818	8.32	3983	IMDb
1636	818	8.14	4785	MyAnimeList
1637	819	8.38	4504	IMDb
1638	819	8.27	6180	MyAnimeList
1639	820	8.37	5539	IMDb
1640	820	8.22	6913	MyAnimeList
1641	821	8.22	4358	IMDb
1642	821	8.10	6023	MyAnimeList
1643	822	8.78	5231	IMDb
1644	822	8.58	6688	MyAnimeList
1645	823	8.13	4130	IMDb
1646	823	8.00	5102	MyAnimeList
1647	824	8.64	5349	IMDb
1648	824	8.56	7947	MyAnimeList
1649	825	6.80	3825	IMDb
1650	825	6.72	5624	MyAnimeList
1651	826	8.04	4148	IMDb
1652	826	7.97	4625	MyAnimeList
1653	827	8.91	5119	IMDb
1654	827	8.76	7087	MyAnimeList
1655	828	8.87	5630	IMDb
1656	828	8.69	7181	MyAnimeList
1657	829	8.60	5589	IMDb
1658	829	8.49	6223	MyAnimeList
1659	830	8.46	4173	IMDb
1660	830	8.38	4650	MyAnimeList
1661	831	7.98	3989	IMDb
1662	831	7.73	5631	MyAnimeList
1663	832	8.35	5050	IMDb
1664	832	8.20	7043	MyAnimeList
1665	833	6.80	3823	IMDb
1666	833	6.69	5474	MyAnimeList
1667	834	8.31	5984	IMDb
1668	834	8.20	8033	MyAnimeList
1669	835	8.85	5022	IMDb
1670	835	8.75	6342	MyAnimeList
1671	836	8.05	4328	IMDb
1672	836	7.81	6150	MyAnimeList
1673	837	8.80	5612	IMDb
1674	837	8.64	7731	MyAnimeList
1675	838	8.51	5505	IMDb
1676	838	8.31	8172	MyAnimeList
1677	839	8.41	5052	IMDb
1678	839	8.35	5792	MyAnimeList
1679	840	6.80	5168	IMDb
1680	840	6.55	7084	MyAnimeList
1681	841	8.28	5964	IMDb
1682	841	8.13	6583	MyAnimeList
1683	842	8.21	3830	IMDb
1684	842	8.03	5470	MyAnimeList
1685	843	8.86	4779	IMDb
1686	843	8.74	6966	MyAnimeList
1687	844	8.87	5290	IMDb
1688	844	8.64	6874	MyAnimeList
1689	845	8.67	5760	IMDb
1690	845	8.58	6803	MyAnimeList
1691	846	8.56	3986	IMDb
1692	846	8.49	5851	MyAnimeList
1693	847	8.60	5119	IMDb
1694	847	8.40	6739	MyAnimeList
1695	848	6.80	4793	IMDb
1696	848	6.63	6216	MyAnimeList
1697	849	8.82	5750	IMDb
1698	849	8.67	8589	MyAnimeList
1699	850	8.24	4149	IMDb
1700	850	8.07	4653	MyAnimeList
1701	851	8.43	4938	IMDb
1702	851	8.28	6209	MyAnimeList
1703	852	8.14	6016	IMDb
1704	852	7.95	7724	MyAnimeList
1705	853	7.99	4121	IMDb
1706	853	7.82	5069	MyAnimeList
1707	854	8.22	4957	IMDb
1708	854	8.12	6387	MyAnimeList
1709	855	8.32	4834	IMDb
1710	855	8.23	6672	MyAnimeList
1711	856	8.78	4292	IMDb
1712	856	8.69	4946	MyAnimeList
1713	857	8.19	3847	IMDb
1714	857	8.09	4594	MyAnimeList
1715	858	8.34	3960	IMDb
1716	858	8.10	4592	MyAnimeList
1717	859	8.15	4836	IMDb
1718	859	7.90	6962	MyAnimeList
1719	860	8.66	5543	IMDb
1720	860	8.55	7343	MyAnimeList
1721	861	8.35	5309	IMDb
1722	861	8.29	7568	MyAnimeList
1723	862	8.57	4713	IMDb
1724	862	8.45	5864	MyAnimeList
1725	863	8.86	4237	IMDb
1726	863	8.81	4866	MyAnimeList
1727	864	8.89	4092	IMDb
1728	864	8.72	5563	MyAnimeList
1729	865	8.71	4478	IMDb
1730	865	8.53	5798	MyAnimeList
1731	866	8.82	4543	IMDb
1732	866	8.71	6145	MyAnimeList
1733	867	8.14	5599	IMDb
1734	867	8.02	7572	MyAnimeList
1735	868	8.78	3776	IMDb
1736	868	8.70	4498	MyAnimeList
1737	869	8.25	4261	IMDb
1738	869	8.07	5149	MyAnimeList
1739	870	8.79	4498	IMDb
1740	870	8.62	6684	MyAnimeList
1741	871	8.15	3657	IMDb
1742	871	7.95	4991	MyAnimeList
1743	872	8.64	3798	IMDb
1744	872	8.56	4334	MyAnimeList
1745	873	6.80	5774	IMDb
1746	873	6.64	6412	MyAnimeList
1747	874	8.70	3806	IMDb
1748	874	8.60	4422	MyAnimeList
1749	875	8.81	4365	IMDb
1750	875	8.71	5297	MyAnimeList
1751	876	8.48	5675	IMDb
1752	876	8.42	7748	MyAnimeList
1753	877	8.67	4778	IMDb
1754	877	8.43	6288	MyAnimeList
1755	878	8.80	9599	IMDb
1756	878	8.61	11238	MyAnimeList
1757	879	8.97	8277	IMDb
1758	879	8.81	10837	MyAnimeList
1759	880	8.67	7134	IMDb
1760	880	8.51	10143	MyAnimeList
1761	881	8.72	6788	IMDb
1762	881	8.61	7467	MyAnimeList
1763	882	9.18	7121	IMDb
1764	882	9.04	7856	MyAnimeList
1765	883	9.27	7649	IMDb
1766	883	9.22	9730	MyAnimeList
1767	884	8.60	5788	IMDb
1768	884	8.48	7320	MyAnimeList
1769	885	8.75	6406	IMDb
1770	885	8.55	8045	MyAnimeList
1771	886	8.63	7432	IMDb
1772	886	8.53	10448	MyAnimeList
1773	887	9.14	8471	IMDb
1774	887	9.03	11835	MyAnimeList
1775	888	8.77	9139	IMDb
1776	888	8.68	11111	MyAnimeList
1777	889	8.96	6837	IMDb
1778	889	8.79	8034	MyAnimeList
1779	890	7.20	5956	IMDb
1780	890	7.04	6994	MyAnimeList
1781	891	8.63	8592	IMDb
1782	891	8.43	10251	MyAnimeList
1783	892	8.84	7113	IMDb
1784	892	8.73	10098	MyAnimeList
1785	893	8.82	8894	IMDb
1786	893	8.70	12784	MyAnimeList
1787	894	8.43	8831	IMDb
1788	894	8.37	11374	MyAnimeList
1789	895	9.17	8996	IMDb
1790	895	8.95	10334	MyAnimeList
1791	896	8.61	8814	IMDb
1792	896	8.47	12295	MyAnimeList
1793	897	7.20	7584	IMDb
1794	897	7.00	9923	MyAnimeList
1795	898	8.82	8458	IMDb
1796	898	8.71	10396	MyAnimeList
1797	899	8.42	9472	IMDb
1798	899	8.27	11378	MyAnimeList
1799	900	8.57	9274	IMDb
1800	900	8.35	11009	MyAnimeList
1801	901	8.97	7045	IMDb
1802	901	8.89	8527	MyAnimeList
1803	902	9.12	5795	IMDb
1804	902	9.06	8190	MyAnimeList
1805	903	8.94	7230	IMDb
1806	903	8.87	8409	MyAnimeList
1807	904	8.96	9446	IMDb
1808	904	8.71	12752	MyAnimeList
1809	905	7.20	8312	IMDb
1810	905	7.01	11774	MyAnimeList
1811	906	8.60	9647	IMDb
1812	906	8.39	13531	MyAnimeList
1813	907	8.79	6524	IMDb
1814	907	8.60	8111	MyAnimeList
1815	908	9.22	7681	IMDb
1816	908	9.08	9354	MyAnimeList
1817	909	8.56	6499	IMDb
1818	909	8.44	9052	MyAnimeList
1819	910	9.16	9381	IMDb
1820	910	9.00	10577	MyAnimeList
1821	911	8.66	6802	IMDb
1822	911	8.54	7484	MyAnimeList
1823	912	8.74	6494	IMDb
1824	912	8.69	9369	MyAnimeList
1825	913	8.60	8615	IMDb
1826	913	8.42	11333	MyAnimeList
1827	914	8.87	7730	IMDb
1828	914	8.71	10398	MyAnimeList
1829	915	8.98	6197	IMDb
1830	915	8.83	6981	MyAnimeList
1831	916	8.50	9219	IMDb
1832	916	8.41	11930	MyAnimeList
1833	917	8.92	9071	IMDb
1834	917	8.74	11885	MyAnimeList
1835	918	8.62	7210	IMDb
1836	918	8.45	8135	MyAnimeList
1837	919	8.58	7705	IMDb
1838	919	8.35	8721	MyAnimeList
1839	920	8.44	7969	IMDb
1840	920	8.20	10091	MyAnimeList
1841	921	9.05	9021	IMDb
1842	921	8.95	10069	MyAnimeList
1843	922	8.67	9500	IMDb
1844	922	8.43	10819	MyAnimeList
1845	923	8.88	6510	IMDb
1846	923	8.72	7808	MyAnimeList
1847	924	8.55	8726	IMDb
1848	924	8.42	9966	MyAnimeList
1849	925	8.72	7576	IMDb
1850	925	8.54	11008	MyAnimeList
1851	926	8.55	7350	IMDb
1852	926	8.43	8550	MyAnimeList
1853	927	8.80	7155	IMDb
1854	927	8.69	10708	MyAnimeList
1855	928	8.73	8786	IMDb
1856	928	8.59	12215	MyAnimeList
1857	929	8.91	6607	IMDb
1858	929	8.71	9715	MyAnimeList
1859	930	9.28	7532	IMDb
1860	930	9.15	10473	MyAnimeList
1861	931	8.94	7809	IMDb
1862	931	8.69	9532	MyAnimeList
1863	932	8.59	9148	IMDb
1864	932	8.54	13070	MyAnimeList
1865	933	8.64	7952	IMDb
1866	933	8.48	11692	MyAnimeList
1867	934	8.42	7168	IMDb
1868	934	8.34	8937	MyAnimeList
1869	935	8.60	8971	IMDb
1870	935	8.53	11302	MyAnimeList
1871	936	9.07	8625	IMDb
1872	936	8.86	10084	MyAnimeList
1873	937	9.03	8041	IMDb
1874	937	8.80	10759	MyAnimeList
1875	938	9.07	8042	IMDb
1876	938	9.00	9026	MyAnimeList
1877	939	8.71	8995	IMDb
1878	939	8.58	13016	MyAnimeList
1879	940	8.59	8345	IMDb
1880	940	8.42	9217	MyAnimeList
1881	941	8.74	6966	IMDb
1882	941	8.68	9167	MyAnimeList
1883	942	8.85	6634	IMDb
1884	942	8.79	9238	MyAnimeList
1885	943	8.80	8116	IMDb
1886	943	8.65	9648	MyAnimeList
1887	944	8.75	6283	IMDb
1888	944	8.68	8347	MyAnimeList
1889	945	7.20	7340	IMDb
1890	945	7.13	9547	MyAnimeList
1891	946	8.50	6294	IMDb
1892	946	8.34	8151	MyAnimeList
1893	947	8.56	8199	IMDb
1894	947	8.36	9826	MyAnimeList
1895	948	9.11	7040	IMDb
1896	948	8.88	7996	MyAnimeList
1897	949	8.78	7139	IMDb
1898	949	8.67	9548	MyAnimeList
1899	950	7.20	6967	IMDb
1900	950	6.95	9380	MyAnimeList
1901	951	8.80	6337	IMDb
1902	951	8.74	9044	MyAnimeList
1903	952	8.73	8760	IMDb
1904	952	8.51	10029	MyAnimeList
1905	953	7.20	9517	IMDb
1906	953	6.96	13775	MyAnimeList
1907	954	8.39	8507	IMDb
1908	954	8.32	10889	MyAnimeList
1909	955	7.20	6587	IMDb
1910	955	7.04	7782	MyAnimeList
1911	956	8.62	7672	IMDb
1912	956	8.42	8872	MyAnimeList
1913	957	8.40	8068	IMDb
1914	957	8.22	9015	MyAnimeList
1915	958	8.65	8885	IMDb
1916	958	8.48	9962	MyAnimeList
1917	959	8.39	7299	IMDb
1918	959	8.29	10516	MyAnimeList
1919	960	9.19	5835	IMDb
1920	960	8.97	7934	MyAnimeList
1921	961	8.74	9627	IMDb
1922	961	8.67	11804	MyAnimeList
1923	962	8.88	6498	IMDb
1924	962	8.73	8338	MyAnimeList
1925	963	8.40	6739	IMDb
1926	963	8.24	8312	MyAnimeList
1927	964	8.53	7133	IMDb
1928	964	8.41	9630	MyAnimeList
1929	965	9.30	7744	IMDb
1930	965	9.09	10456	MyAnimeList
1931	966	9.22	8986	IMDb
1932	966	9.16	11879	MyAnimeList
1933	967	8.52	9312	IMDb
1934	967	8.34	10570	MyAnimeList
1935	968	9.28	8185	IMDb
1936	968	9.10	9748	MyAnimeList
1937	969	8.52	9603	IMDb
1938	969	8.29	11828	MyAnimeList
1939	970	8.57	6308	IMDb
1940	970	8.41	8957	MyAnimeList
1941	971	8.67	8552	IMDb
1942	971	8.52	9869	MyAnimeList
1943	972	9.30	6334	IMDb
1944	972	9.06	9290	MyAnimeList
1945	973	8.90	9516	IMDb
1946	973	8.83	11676	MyAnimeList
1947	974	9.06	8791	IMDb
1948	974	8.83	11126	MyAnimeList
1949	975	8.80	9457	IMDb
1950	975	8.57	13932	MyAnimeList
1951	976	9.11	6182	IMDb
1952	976	9.02	8685	MyAnimeList
1953	977	8.63	8005	IMDb
1954	977	8.53	9548	MyAnimeList
1955	978	8.72	8485	IMDb
1956	978	8.57	11038	MyAnimeList
1957	979	9.05	7240	IMDb
1958	979	8.83	9387	MyAnimeList
1959	980	8.56	5887	IMDb
1960	980	8.36	6511	MyAnimeList
1961	981	8.77	8699	IMDb
1962	981	8.52	12205	MyAnimeList
1963	982	7.20	9431	IMDb
1964	982	6.95	13645	MyAnimeList
1965	983	8.69	7571	IMDb
1966	983	8.59	9554	MyAnimeList
1967	984	7.20	8671	IMDb
1968	984	7.07	10623	MyAnimeList
1969	985	9.08	8111	IMDb
1970	985	8.92	11763	MyAnimeList
1971	986	8.87	7548	IMDb
1972	986	8.65	8430	MyAnimeList
1973	987	8.87	7326	IMDb
1974	987	8.67	9692	MyAnimeList
1975	988	8.97	5955	IMDb
1976	988	8.86	7498	MyAnimeList
1977	989	9.16	7586	IMDb
1978	989	9.03	10205	MyAnimeList
1979	990	7.20	7807	IMDb
1980	990	7.12	11179	MyAnimeList
1981	991	9.06	6208	IMDb
1982	991	8.85	9157	MyAnimeList
1983	992	8.51	7397	IMDb
1984	992	8.37	8665	MyAnimeList
1985	993	9.05	6559	IMDb
1986	993	8.91	7871	MyAnimeList
1987	994	9.23	8914	IMDb
1988	994	9.04	10245	MyAnimeList
1989	995	8.80	7197	IMDb
1990	995	8.65	9022	MyAnimeList
1991	996	8.86	9521	IMDb
1992	996	8.73	11922	MyAnimeList
1993	997	9.24	7999	IMDb
1994	997	9.06	9279	MyAnimeList
1995	998	8.55	8579	IMDb
1996	998	8.42	10499	MyAnimeList
1997	999	8.80	8240	IMDb
1998	999	8.73	9497	MyAnimeList
1999	1000	8.97	6762	IMDb
2000	1000	8.83	9751	MyAnimeList
2001	1001	8.39	9255	IMDb
2002	1001	8.29	12360	MyAnimeList
2003	1002	8.77	6074	IMDb
2004	1002	8.60	7275	MyAnimeList
2005	1003	8.96	7967	IMDb
2006	1003	8.74	8919	MyAnimeList
2007	1004	8.99	5905	IMDb
2008	1004	8.77	8070	MyAnimeList
2009	1005	8.66	9404	IMDb
2010	1005	8.60	11912	MyAnimeList
2011	1006	9.01	8179	IMDb
2012	1006	8.82	10943	MyAnimeList
2013	1007	8.55	7563	IMDb
2014	1007	8.38	11137	MyAnimeList
2015	1008	8.66	7219	IMDb
2016	1008	8.53	8136	MyAnimeList
2017	1009	8.90	6919	IMDb
2018	1009	8.82	9533	MyAnimeList
2019	1010	8.88	7837	IMDb
2020	1010	8.69	10539	MyAnimeList
2021	1011	9.07	8250	IMDb
2022	1011	8.82	10671	MyAnimeList
2023	1012	9.26	9665	IMDb
2024	1012	9.15	12985	MyAnimeList
2025	1013	8.87	9700	IMDb
2026	1013	8.75	11173	MyAnimeList
2027	1014	8.87	8262	IMDb
2028	1014	8.72	9682	MyAnimeList
2029	1015	9.05	9637	IMDb
2030	1015	9.00	10693	MyAnimeList
2031	1016	8.49	9118	IMDb
2032	1016	8.28	13673	MyAnimeList
2033	1017	8.69	7979	IMDb
2034	1017	8.51	8812	MyAnimeList
2035	1018	8.64	8889	IMDb
2036	1018	8.53	11579	MyAnimeList
2037	1019	8.39	8475	IMDb
2038	1019	8.27	11778	MyAnimeList
2039	1020	8.41	6455	IMDb
2040	1020	8.29	7973	MyAnimeList
2041	1021	9.24	8917	IMDb
2042	1021	9.06	11526	MyAnimeList
2043	1022	9.22	7886	IMDb
2044	1022	9.10	11147	MyAnimeList
2045	1023	9.08	9067	IMDb
2046	1023	8.97	12602	MyAnimeList
2047	1024	8.88	6584	IMDb
2048	1024	8.69	9348	MyAnimeList
2049	1025	8.71	9599	IMDb
2050	1025	8.60	10678	MyAnimeList
2051	1026	8.97	9095	IMDb
2052	1026	8.81	11421	MyAnimeList
2053	1027	9.19	8736	IMDb
2054	1027	9.00	10708	MyAnimeList
2055	1028	7.20	7398	IMDb
2056	1028	7.05	8841	MyAnimeList
2057	1029	9.27	6615	IMDb
2058	1029	9.16	7573	MyAnimeList
2059	1030	9.11	9376	IMDb
2060	1030	8.97	10407	MyAnimeList
2061	1031	8.85	6513	IMDb
2062	1031	8.62	9072	MyAnimeList
2063	1032	9.11	6327	IMDb
2064	1032	8.89	9040	MyAnimeList
2065	1033	9.02	6285	IMDb
2066	1033	8.83	8068	MyAnimeList
2067	1034	8.87	5776	IMDb
2068	1034	8.63	7940	MyAnimeList
2069	1035	8.46	7608	IMDb
2070	1035	8.40	9953	MyAnimeList
2071	1036	8.67	8047	IMDb
2072	1036	8.56	11723	MyAnimeList
2073	1037	8.56	6855	IMDb
2074	1037	8.45	8750	MyAnimeList
2075	1038	8.52	6843	IMDb
2076	1038	8.47	9232	MyAnimeList
2077	1039	8.57	7147	IMDb
2078	1039	8.46	8266	MyAnimeList
2079	1040	8.65	6729	IMDb
2080	1040	8.59	9052	MyAnimeList
2081	1041	8.80	6275	IMDb
2082	1041	8.66	8597	MyAnimeList
2083	1042	8.43	7448	IMDb
2084	1042	8.34	9968	MyAnimeList
2085	1043	9.17	8529	IMDb
2086	1043	9.00	10447	MyAnimeList
2087	1044	9.05	8416	IMDb
2088	1044	8.89	12535	MyAnimeList
2089	1045	8.82	6281	IMDb
2090	1045	8.61	9219	MyAnimeList
2091	1046	8.81	8470	IMDb
2092	1046	8.62	10893	MyAnimeList
2093	1047	8.59	9169	IMDb
2094	1047	8.42	13433	MyAnimeList
2095	1048	9.04	8394	IMDb
2096	1048	8.83	12196	MyAnimeList
2097	1049	8.41	7642	IMDb
2098	1049	8.29	9816	MyAnimeList
2099	1050	9.10	8153	IMDb
2100	1050	9.02	9303	MyAnimeList
2101	1051	9.13	7050	IMDb
2102	1051	8.95	9989	MyAnimeList
2103	1052	8.76	7397	IMDb
2104	1052	8.59	9757	MyAnimeList
2105	1053	8.74	7109	IMDb
2106	1053	8.53	9500	MyAnimeList
2107	1054	8.79	8877	IMDb
2108	1054	8.63	10603	MyAnimeList
2109	1055	8.45	9446	IMDb
2110	1055	8.29	12229	MyAnimeList
2111	1056	8.82	7958	IMDb
2112	1056	8.61	9314	MyAnimeList
2113	1057	8.45	6190	IMDb
2114	1057	8.24	8718	MyAnimeList
2115	1058	8.84	8374	IMDb
2116	1058	8.77	11948	MyAnimeList
2117	1059	9.23	8279	IMDb
2118	1059	9.18	9592	MyAnimeList
2119	1060	8.88	7304	IMDb
2120	1060	8.71	8606	MyAnimeList
2121	1061	8.68	8018	IMDb
2122	1061	8.45	9796	MyAnimeList
2123	1062	8.79	9651	IMDb
2124	1062	8.67	10960	MyAnimeList
2125	1063	7.20	9666	IMDb
2126	1063	7.07	11125	MyAnimeList
2127	1064	8.73	7933	IMDb
2128	1064	8.67	10958	MyAnimeList
2129	1065	8.72	9170	IMDb
2130	1065	8.50	10949	MyAnimeList
2131	1066	8.75	7019	IMDb
2132	1066	8.62	8792	MyAnimeList
2133	1067	9.00	7640	IMDb
2134	1067	8.91	9579	MyAnimeList
2135	1068	9.17	6370	IMDb
2136	1068	8.92	8714	MyAnimeList
2137	1069	8.45	5822	IMDb
2138	1069	8.26	7537	MyAnimeList
2139	1070	9.31	6095	IMDb
2140	1070	9.13	7718	MyAnimeList
2141	1071	9.12	8153	IMDb
2142	1071	8.98	9554	MyAnimeList
2143	1072	8.90	7542	IMDb
2144	1072	8.78	8856	MyAnimeList
2145	1073	8.92	9113	IMDb
2146	1073	8.82	11853	MyAnimeList
2147	1074	8.89	7213	IMDb
2148	1074	8.64	9573	MyAnimeList
2149	1075	8.49	7666	IMDb
2150	1075	8.30	8868	MyAnimeList
2151	1076	9.30	9655	IMDb
2152	1076	9.09	12416	MyAnimeList
2153	1077	9.22	6110	IMDb
2154	1077	9.08	8533	MyAnimeList
2155	1078	8.45	8269	IMDb
2156	1078	8.24	10129	MyAnimeList
2157	1079	7.20	7120	IMDb
2158	1079	6.99	9167	MyAnimeList
2159	1080	8.82	8665	IMDb
2160	1080	8.69	12860	MyAnimeList
2161	1081	8.65	5899	IMDb
2162	1081	8.42	8257	MyAnimeList
2163	1082	8.91	6003	IMDb
2164	1082	8.77	7009	MyAnimeList
2165	1083	7.20	9681	IMDb
2166	1083	6.99	13066	MyAnimeList
2167	1084	8.84	7762	IMDb
2168	1084	8.62	9400	MyAnimeList
2169	1085	9.02	9157	IMDb
2170	1085	8.97	10481	MyAnimeList
2171	1086	7.94	4614	IMDb
2172	1086	7.86	5899	MyAnimeList
2173	1087	8.54	3869	IMDb
2174	1087	8.35	5006	MyAnimeList
2175	1088	8.53	5223	IMDb
2176	1088	8.41	5921	MyAnimeList
2177	1089	7.92	5386	IMDb
2178	1089	7.84	6993	MyAnimeList
2179	1090	8.71	5017	IMDb
2180	1090	8.61	6402	MyAnimeList
2181	1091	8.38	3755	IMDb
2182	1091	8.18	4648	MyAnimeList
2183	1092	8.38	4983	IMDb
2184	1092	8.31	5815	MyAnimeList
2185	1093	8.15	3959	IMDb
2186	1093	7.95	5546	MyAnimeList
2187	1094	8.28	4136	IMDb
2188	1094	8.09	5334	MyAnimeList
2189	1095	7.92	5242	IMDb
2190	1095	7.87	7710	MyAnimeList
2191	1096	8.20	4810	IMDb
2192	1096	7.96	6604	MyAnimeList
2193	1097	7.82	5349	IMDb
2194	1097	7.64	7929	MyAnimeList
2195	1098	8.19	5350	IMDb
2196	1098	7.97	6601	MyAnimeList
2197	1099	8.03	3501	IMDb
2198	1099	7.85	4398	MyAnimeList
2199	1100	8.51	4969	IMDb
2200	1100	8.31	6636	MyAnimeList
2201	1101	7.96	4040	IMDb
2202	1101	7.77	4734	MyAnimeList
2203	1102	8.29	4797	IMDb
2204	1102	8.07	5299	MyAnimeList
2205	1103	8.25	3514	IMDb
2206	1103	8.11	4173	MyAnimeList
2207	1104	8.43	3715	IMDb
2208	1104	8.38	4223	MyAnimeList
2209	1105	8.90	6549	IMDb
2210	1105	8.66	8875	MyAnimeList
2211	1106	8.39	6609	IMDb
2212	1106	8.31	9005	MyAnimeList
2213	1107	8.81	6926	IMDb
2214	1107	8.58	9545	MyAnimeList
2215	1108	8.72	6837	IMDb
2216	1108	8.54	10044	MyAnimeList
2217	1109	8.68	6743	IMDb
2218	1109	8.48	8289	MyAnimeList
2219	1110	8.35	6382	IMDb
2220	1110	8.22	7869	MyAnimeList
2221	1111	7.10	6893	IMDb
2222	1111	7.00	8797	MyAnimeList
2223	1112	9.15	5905	IMDb
2224	1112	9.06	7657	MyAnimeList
2225	1113	9.00	4784	IMDb
2226	1113	8.82	7008	MyAnimeList
2227	1114	8.38	4368	IMDb
2228	1114	8.22	5242	MyAnimeList
2229	1115	9.12	4585	IMDb
2230	1115	8.94	6754	MyAnimeList
2231	1116	8.53	6162	IMDb
2232	1116	8.30	8194	MyAnimeList
2233	1117	9.16	5563	IMDb
2234	1117	9.02	7997	MyAnimeList
2235	1118	9.02	5704	IMDb
2236	1118	8.97	8451	MyAnimeList
2237	1119	8.73	5782	IMDb
2238	1119	8.49	7190	MyAnimeList
2239	1120	8.66	5968	IMDb
2240	1120	8.42	6781	MyAnimeList
2241	1121	9.18	4390	IMDb
2242	1121	9.04	6174	MyAnimeList
2243	1122	8.45	4272	IMDb
2244	1122	8.32	5025	MyAnimeList
2245	1123	9.12	5963	IMDb
2246	1123	9.00	6761	MyAnimeList
2247	1124	8.97	4560	IMDb
2248	1124	8.88	6328	MyAnimeList
2249	1125	8.74	4340	IMDb
2250	1125	8.58	5308	MyAnimeList
2251	1126	9.06	5445	IMDb
2252	1126	8.81	6070	MyAnimeList
2253	1127	7.10	6413	IMDb
2254	1127	7.04	7357	MyAnimeList
2255	1128	8.91	5470	IMDb
2256	1128	8.72	7929	MyAnimeList
2257	1129	8.82	6804	IMDb
2258	1129	8.76	7869	MyAnimeList
2259	1130	8.72	6785	IMDb
2260	1130	8.66	9366	MyAnimeList
2261	1131	8.44	4302	IMDb
2262	1131	8.33	6097	MyAnimeList
2263	1132	8.44	5850	IMDb
2264	1132	8.23	6683	MyAnimeList
2265	1133	9.03	4790	IMDb
2266	1133	8.82	6085	MyAnimeList
2267	1134	9.20	6100	IMDb
2268	1134	9.09	9091	MyAnimeList
2269	1135	8.41	6552	IMDb
2270	1135	8.20	9210	MyAnimeList
2271	1136	8.60	4505	IMDb
2272	1136	8.52	5703	MyAnimeList
2273	1137	8.80	5414	IMDb
2274	1137	8.56	6043	MyAnimeList
2275	1138	9.08	5911	IMDb
2276	1138	8.87	6539	MyAnimeList
2277	1139	8.29	4673	IMDb
2278	1139	8.22	6358	MyAnimeList
2279	1140	8.67	6469	IMDb
2280	1140	8.47	8907	MyAnimeList
2281	1141	8.88	5656	IMDb
2282	1141	8.75	8343	MyAnimeList
2283	1142	8.32	4674	IMDb
2284	1142	8.17	6918	MyAnimeList
2285	1143	9.02	5154	IMDb
2286	1143	8.97	6155	MyAnimeList
2287	1144	8.78	4433	IMDb
2288	1144	8.66	6225	MyAnimeList
2289	1145	8.49	6363	IMDb
2290	1145	8.31	7702	MyAnimeList
2291	1146	9.03	6119	IMDb
2292	1146	8.79	7892	MyAnimeList
2293	1147	8.91	4283	IMDb
2294	1147	8.73	5199	MyAnimeList
2295	1148	8.59	6462	IMDb
2296	1148	8.39	7220	MyAnimeList
2297	1149	9.15	4663	IMDb
2298	1149	8.94	6034	MyAnimeList
2299	1150	9.12	6223	IMDb
2300	1150	8.95	7656	MyAnimeList
2301	1151	9.30	5091	IMDb
2302	1151	9.09	6264	MyAnimeList
2303	1152	9.35	6647	IMDb
2304	1152	9.22	7898	MyAnimeList
2305	1153	8.62	5118	IMDb
2306	1153	8.39	5926	MyAnimeList
2307	1154	9.05	5041	IMDb
2308	1154	8.92	5820	MyAnimeList
2309	1155	8.86	5508	IMDb
2310	1155	8.61	6504	MyAnimeList
2311	1156	8.30	5667	IMDb
2312	1156	8.24	6543	MyAnimeList
2313	1157	8.98	5050	IMDb
2314	1157	8.90	6249	MyAnimeList
2315	1158	9.01	5433	IMDb
2316	1158	8.80	7362	MyAnimeList
2317	1159	8.75	4288	IMDb
2318	1159	8.51	6183	MyAnimeList
2319	1160	8.26	6102	IMDb
2320	1160	8.11	9142	MyAnimeList
2321	1161	8.74	6049	IMDb
2322	1161	8.63	8420	MyAnimeList
2323	1162	8.87	4491	IMDb
2324	1162	8.75	5981	MyAnimeList
2325	1163	9.02	5402	IMDb
2326	1163	8.94	7181	MyAnimeList
2327	1164	8.56	6427	IMDb
2328	1164	8.50	8279	MyAnimeList
2329	1165	9.28	3928	IMDb
2330	1165	9.12	5073	MyAnimeList
2331	1166	8.43	4881	IMDb
2332	1166	8.29	5838	MyAnimeList
2333	1167	8.20	3146	IMDb
2334	1167	8.00	4655	MyAnimeList
2335	1168	7.80	3754	IMDb
2336	1168	7.62	4265	MyAnimeList
2337	1169	8.13	3773	IMDb
2338	1169	7.94	5445	MyAnimeList
2339	1170	8.38	3172	IMDb
2340	1170	8.24	4468	MyAnimeList
2341	1171	8.50	3989	IMDb
2342	1171	8.29	4978	MyAnimeList
2343	1172	8.12	4478	IMDb
2344	1172	7.90	5052	MyAnimeList
2345	1173	8.52	3834	IMDb
2346	1173	8.46	4870	MyAnimeList
2347	1174	7.93	5149	IMDb
2348	1174	7.77	7300	MyAnimeList
2349	1175	8.42	3293	IMDb
2350	1175	8.19	4591	MyAnimeList
2351	1176	7.73	5147	IMDb
2352	1176	7.55	7489	MyAnimeList
2353	1177	7.78	3904	IMDb
2354	1177	7.61	4865	MyAnimeList
2355	1178	7.84	4318	IMDb
2356	1178	7.78	5974	MyAnimeList
2357	1179	7.87	5224	IMDb
2358	1179	7.77	5983	MyAnimeList
2359	1180	8.13	5134	IMDb
2360	1180	7.96	7617	MyAnimeList
2361	1181	7.88	4718	IMDb
2362	1181	7.78	5855	MyAnimeList
2363	1182	7.93	4579	IMDb
2364	1182	7.82	5152	MyAnimeList
2365	1183	8.00	4162	IMDb
2366	1183	7.84	4782	MyAnimeList
2367	1184	8.73	4574	IMDb
2368	1184	8.57	5566	MyAnimeList
2369	1185	8.64	4835	IMDb
2370	1185	8.40	6882	MyAnimeList
2371	1186	8.54	7614	IMDb
2372	1186	8.40	8619	MyAnimeList
2373	1187	8.75	7824	IMDb
2374	1187	8.68	9469	MyAnimeList
2375	1188	8.95	7559	IMDb
2376	1188	8.80	10211	MyAnimeList
2377	1189	9.39	6476	IMDb
2378	1189	9.31	8021	MyAnimeList
2379	1190	9.09	5665	IMDb
2380	1190	9.03	8206	MyAnimeList
2381	1191	9.37	6811	IMDb
2382	1191	9.24	8426	MyAnimeList
2383	1192	8.79	6645	IMDb
2384	1192	8.60	9547	MyAnimeList
2385	1193	8.77	5148	IMDb
2386	1193	8.56	6016	MyAnimeList
2387	1194	8.94	7869	IMDb
2388	1194	8.74	8804	MyAnimeList
2389	1195	8.91	5259	IMDb
2390	1195	8.68	7282	MyAnimeList
2391	1196	9.39	7443	IMDb
2392	1196	9.20	10171	MyAnimeList
2393	1197	8.70	4853	IMDb
2394	1197	8.59	5583	MyAnimeList
2395	1198	8.65	6545	IMDb
2396	1198	8.59	8029	MyAnimeList
2397	1199	8.83	6471	IMDb
2398	1199	8.75	7898	MyAnimeList
2399	1200	8.86	6340	IMDb
2400	1200	8.78	8135	MyAnimeList
2401	1201	8.48	7116	IMDb
2402	1201	8.23	8770	MyAnimeList
2403	1202	8.93	5660	IMDb
2404	1202	8.69	8446	MyAnimeList
2405	1203	8.62	6554	IMDb
2406	1203	8.39	8368	MyAnimeList
2407	1204	9.17	7641	IMDb
2408	1204	9.09	10089	MyAnimeList
2409	1205	8.86	7448	IMDb
2410	1205	8.72	8468	MyAnimeList
2411	1206	7.30	6801	IMDb
2412	1206	7.13	8085	MyAnimeList
2413	1207	8.74	4793	IMDb
2414	1207	8.58	6126	MyAnimeList
2415	1208	8.56	6380	IMDb
2416	1208	8.47	7828	MyAnimeList
2417	1209	9.37	7667	IMDb
2418	1209	9.25	8887	MyAnimeList
2419	1210	8.83	5929	IMDb
2420	1210	8.72	7355	MyAnimeList
2421	1211	9.30	5004	IMDb
2422	1211	9.10	6393	MyAnimeList
2423	1212	9.24	5656	IMDb
2424	1212	9.03	8416	MyAnimeList
2425	1213	9.32	5172	IMDb
2426	1213	9.15	5867	MyAnimeList
2427	1214	8.93	7535	IMDb
2428	1214	8.68	8487	MyAnimeList
2429	1215	9.19	5007	IMDb
2430	1215	9.06	7339	MyAnimeList
2431	1216	9.00	7024	IMDb
2432	1216	8.80	8111	MyAnimeList
2433	1217	8.84	6517	IMDb
2434	1217	8.78	9322	MyAnimeList
2435	1218	8.77	6534	IMDb
2436	1218	8.63	7257	MyAnimeList
2437	1219	7.30	5572	IMDb
2438	1219	7.06	7988	MyAnimeList
2439	1220	9.47	7616	IMDb
2440	1220	9.34	9876	MyAnimeList
2441	1221	6.03	1962	IMDb
2442	1221	5.96	2375	MyAnimeList
2443	1222	6.31	1757	IMDb
2444	1222	6.11	2341	MyAnimeList
2445	1223	5.91	2682	IMDb
2446	1223	5.73	3460	MyAnimeList
2447	1224	6.03	1818	IMDb
2448	1224	5.88	2418	MyAnimeList
2449	1225	6.17	1868	IMDb
2450	1225	6.11	2293	MyAnimeList
2451	1226	6.21	1836	IMDb
2452	1226	6.13	2219	MyAnimeList
2453	1227	5.77	2733	IMDb
2454	1227	5.65	3323	MyAnimeList
2455	1228	5.88	2761	IMDb
2456	1228	5.73	3883	MyAnimeList
2457	1229	5.55	1789	IMDb
2458	1229	5.35	2356	MyAnimeList
2459	1230	6.20	2634	IMDb
2460	1230	6.01	3214	MyAnimeList
2461	1231	6.02	2475	IMDb
2462	1231	5.95	3296	MyAnimeList
2463	1232	6.15	1694	IMDb
2464	1232	6.00	2116	MyAnimeList
2465	1233	5.84	2073	IMDb
2466	1233	5.61	2365	MyAnimeList
2467	1234	5.53	1935	IMDb
2468	1234	5.44	2822	MyAnimeList
2469	1235	5.96	2640	IMDb
2470	1235	5.80	3465	MyAnimeList
2471	1236	5.90	2553	IMDb
2472	1236	5.83	3278	MyAnimeList
2473	1237	5.45	2625	IMDb
2474	1237	5.22	3390	MyAnimeList
2475	1238	5.67	2098	IMDb
2476	1238	5.46	3054	MyAnimeList
2477	1239	5.94	2561	IMDb
2478	1239	5.82	3544	MyAnimeList
2479	1240	5.41	2620	IMDb
2480	1240	5.32	3779	MyAnimeList
2481	1241	5.51	1941	IMDb
2482	1241	5.43	2236	MyAnimeList
2483	1242	5.45	2477	IMDb
2484	1242	5.24	2801	MyAnimeList
2485	1243	6.11	2554	IMDb
2486	1243	6.05	2919	MyAnimeList
2487	1244	6.13	2273	IMDb
2488	1244	6.07	2608	MyAnimeList
2489	1245	5.62	1756	IMDb
2490	1245	5.44	2461	MyAnimeList
2491	1246	6.12	2742	IMDb
2492	1246	6.03	4004	MyAnimeList
2493	1247	5.55	2086	IMDb
2494	1247	5.48	3000	MyAnimeList
2495	1248	6.27	2775	IMDb
2496	1248	6.15	3230	MyAnimeList
2497	1249	5.85	2521	IMDb
2498	1249	5.75	3348	MyAnimeList
2499	1250	5.47	2347	IMDb
2500	1250	5.42	2785	MyAnimeList
2501	1251	5.56	2005	IMDb
2502	1251	5.33	2636	MyAnimeList
2503	1252	6.30	1793	IMDb
2504	1252	6.21	2333	MyAnimeList
2505	1253	6.05	2103	IMDb
2506	1253	5.88	2683	MyAnimeList
2507	1254	6.28	1888	IMDb
2508	1254	6.16	2363	MyAnimeList
2509	1255	5.58	1942	IMDb
2510	1255	5.51	2901	MyAnimeList
2511	1256	5.50	1807	IMDb
2512	1256	5.42	2538	MyAnimeList
2513	1257	6.04	2323	IMDb
2514	1257	5.98	2860	MyAnimeList
2515	1258	5.49	2007	IMDb
2516	1258	5.32	2458	MyAnimeList
2517	1259	6.30	2192	IMDb
2518	1259	6.14	2665	MyAnimeList
2519	1260	6.18	1898	IMDb
2520	1260	6.12	2726	MyAnimeList
2521	1261	5.83	2464	IMDb
2522	1261	5.74	3694	MyAnimeList
2523	1262	5.84	1801	IMDb
2524	1262	5.70	2455	MyAnimeList
2525	1263	5.46	1845	IMDb
2526	1263	5.33	2465	MyAnimeList
2527	1264	5.48	2748	IMDb
2528	1264	5.23	3093	MyAnimeList
2529	1265	6.30	2071	IMDb
2530	1265	6.13	3098	MyAnimeList
2531	1266	5.50	2648	IMDb
2532	1266	5.30	3207	MyAnimeList
2533	1267	6.05	2352	IMDb
2534	1267	5.95	3329	MyAnimeList
2535	1268	5.99	2142	IMDb
2536	1268	5.84	2872	MyAnimeList
2537	1269	5.76	2239	IMDb
2538	1269	5.65	3150	MyAnimeList
2539	1270	5.48	1969	IMDb
2540	1270	5.33	2660	MyAnimeList
2541	1271	5.51	1795	IMDb
2542	1271	5.45	2023	MyAnimeList
2543	1272	6.02	2802	IMDb
2544	1272	5.89	3843	MyAnimeList
2545	1273	5.52	2398	IMDb
2546	1273	5.45	2711	MyAnimeList
2547	1274	6.09	2566	IMDb
2548	1274	5.88	3029	MyAnimeList
2549	1275	6.00	2246	IMDb
2550	1275	5.90	2779	MyAnimeList
2551	1276	6.19	2311	IMDb
2552	1276	5.95	2571	MyAnimeList
2553	1277	5.78	2736	IMDb
2554	1277	5.65	3353	MyAnimeList
2555	1278	5.73	2210	IMDb
2556	1278	5.67	2923	MyAnimeList
2557	1279	6.19	2030	IMDb
2558	1279	6.00	2632	MyAnimeList
2559	1280	5.51	2506	IMDb
2560	1280	5.36	2866	MyAnimeList
2561	1281	6.01	2442	IMDb
2562	1281	5.82	3245	MyAnimeList
2563	1282	5.83	2666	IMDb
2564	1282	5.68	3349	MyAnimeList
2565	1283	5.85	2801	IMDb
2566	1283	5.68	3476	MyAnimeList
2567	1284	6.30	2050	IMDb
2568	1284	6.24	2291	MyAnimeList
2569	1285	6.17	2082	IMDb
2570	1285	5.97	2312	MyAnimeList
2571	1286	6.22	2074	IMDb
2572	1286	6.15	2567	MyAnimeList
2573	1287	5.72	2085	IMDb
2574	1287	5.54	2500	MyAnimeList
2575	1288	5.99	2364	IMDb
2576	1288	5.76	2662	MyAnimeList
2577	1289	5.67	2069	IMDb
2578	1289	5.62	2545	MyAnimeList
2579	1290	5.81	2677	IMDb
2580	1290	5.65	3909	MyAnimeList
2581	1291	5.63	2483	IMDb
2582	1291	5.46	3710	MyAnimeList
2583	1292	5.74	2130	IMDb
2584	1292	5.58	3031	MyAnimeList
2585	1293	5.47	2459	IMDb
2586	1293	5.35	3199	MyAnimeList
2587	1294	6.10	2072	IMDb
2588	1294	5.93	2580	MyAnimeList
2589	1295	5.79	2253	IMDb
2590	1295	5.57	3187	MyAnimeList
2591	1296	6.17	2298	IMDb
2592	1296	6.06	2571	MyAnimeList
2593	1297	6.32	2144	IMDb
2594	1297	6.22	2995	MyAnimeList
2595	1298	5.47	2655	IMDb
2596	1298	5.40	3278	MyAnimeList
2597	1299	5.44	2605	IMDb
2598	1299	5.29	3084	MyAnimeList
2599	1300	6.13	2432	IMDb
2600	1300	6.02	3457	MyAnimeList
2601	1301	5.79	2303	IMDb
2602	1301	5.70	2903	MyAnimeList
2603	1302	5.97	2203	IMDb
2604	1302	5.77	2582	MyAnimeList
2605	1303	5.40	2492	IMDb
2606	1303	5.18	3316	MyAnimeList
2607	1304	5.58	2791	IMDb
2608	1304	5.38	3591	MyAnimeList
2609	1305	6.26	2295	IMDb
2610	1305	6.09	3230	MyAnimeList
2611	1306	7.89	3778	IMDb
2612	1306	7.71	4945	MyAnimeList
2613	1307	7.82	2996	IMDb
2614	1307	7.74	4116	MyAnimeList
2615	1308	7.76	3534	IMDb
2616	1308	7.65	5060	MyAnimeList
2617	1309	7.54	3100	IMDb
2618	1309	7.41	4431	MyAnimeList
2619	1310	8.09	3199	IMDb
2620	1310	7.92	4038	MyAnimeList
2621	1311	7.59	3078	IMDb
2622	1311	7.49	4404	MyAnimeList
2623	1312	7.92	3766	IMDb
2624	1312	7.78	5117	MyAnimeList
2625	1313	7.51	3018	IMDb
2626	1313	7.43	3631	MyAnimeList
2627	1314	8.24	3951	IMDb
2628	1314	8.15	5693	MyAnimeList
2629	1315	8.39	3628	IMDb
2630	1315	8.34	5238	MyAnimeList
2631	1316	7.56	3844	IMDb
2632	1316	7.34	5613	MyAnimeList
2633	1317	7.86	3399	IMDb
2634	1317	7.68	3861	MyAnimeList
2635	1318	8.37	4074	IMDb
2636	1318	8.29	4663	MyAnimeList
2637	1319	8.17	4464	IMDb
2638	1319	8.02	6390	MyAnimeList
2639	1320	8.37	4462	IMDb
2640	1320	8.27	6486	MyAnimeList
2641	1321	7.70	2948	IMDb
2642	1321	7.49	3631	MyAnimeList
2643	1322	8.03	3449	IMDb
2644	1322	7.83	4119	MyAnimeList
2645	1323	7.88	2989	IMDb
2646	1323	7.79	4447	MyAnimeList
2647	1324	8.27	3195	IMDb
2648	1324	8.10	4141	MyAnimeList
2649	1325	8.21	4494	IMDb
2650	1325	8.10	5705	MyAnimeList
2651	1326	9.29	6546	IMDb
2652	1326	9.05	8151	MyAnimeList
2653	1327	9.15	4139	IMDb
2654	1327	8.91	5555	MyAnimeList
2655	1328	9.00	6719	IMDb
2656	1328	8.81	9510	MyAnimeList
2657	1329	8.90	4947	IMDb
2658	1329	8.66	6159	MyAnimeList
2659	1330	8.49	6511	IMDb
2660	1330	8.27	8173	MyAnimeList
2661	1331	8.75	6823	IMDb
2662	1331	8.65	7751	MyAnimeList
2663	1332	8.60	4670	IMDb
2664	1332	8.37	6847	MyAnimeList
2665	1333	9.21	6230	IMDb
2666	1333	9.08	6937	MyAnimeList
2667	1334	9.15	6718	IMDb
2668	1334	9.01	8499	MyAnimeList
2669	1335	9.05	6539	IMDb
2670	1335	8.84	9349	MyAnimeList
2671	1336	8.86	5066	IMDb
2672	1336	8.69	7220	MyAnimeList
2673	1337	8.81	4156	IMDb
2674	1337	8.75	5638	MyAnimeList
2675	1338	9.12	4461	IMDb
2676	1338	8.99	6028	MyAnimeList
2677	1339	8.46	4522	IMDb
2678	1339	8.31	6728	MyAnimeList
2679	1340	9.10	6455	IMDb
2680	1340	8.91	9147	MyAnimeList
2681	1341	8.83	6142	IMDb
2682	1341	8.73	8445	MyAnimeList
2683	1342	9.13	4637	IMDb
2684	1342	9.00	5438	MyAnimeList
2685	1343	9.27	6560	IMDb
2686	1343	9.18	9703	MyAnimeList
2687	1344	8.99	5837	IMDb
2688	1344	8.76	8695	MyAnimeList
2689	1345	9.04	4553	IMDb
2690	1345	8.91	5789	MyAnimeList
2691	1346	8.46	5112	IMDb
2692	1346	8.22	5863	MyAnimeList
2693	1347	8.79	6660	IMDb
2694	1347	8.65	9120	MyAnimeList
2695	1348	9.05	4614	IMDb
2696	1348	8.83	6518	MyAnimeList
2697	1349	8.84	4445	IMDb
2698	1349	8.62	5956	MyAnimeList
2699	1350	8.65	5979	IMDb
2700	1350	8.52	7553	MyAnimeList
2701	1351	8.65	4814	IMDb
2702	1351	8.48	7042	MyAnimeList
2703	1352	9.02	5365	IMDb
2704	1352	8.97	6187	MyAnimeList
2705	1353	9.03	6006	IMDb
2706	1353	8.84	8308	MyAnimeList
2707	1354	8.62	4347	IMDb
2708	1354	8.56	5360	MyAnimeList
2709	1355	9.23	6875	IMDb
2710	1355	8.99	10222	MyAnimeList
2711	1356	9.08	4207	IMDb
2712	1356	8.98	5670	MyAnimeList
2713	1357	8.75	5120	IMDb
2714	1357	8.51	6777	MyAnimeList
2715	1358	8.62	5493	IMDb
2716	1358	8.38	7971	MyAnimeList
2717	1359	8.68	5567	IMDb
2718	1359	8.60	6383	MyAnimeList
2719	1360	7.20	4438	IMDb
2720	1360	6.98	6363	MyAnimeList
2721	1361	9.25	4873	IMDb
2722	1361	9.02	6555	MyAnimeList
2723	1362	8.63	4957	IMDb
2724	1362	8.40	6078	MyAnimeList
2725	1363	9.10	4504	IMDb
2726	1363	8.88	6138	MyAnimeList
2727	1364	8.43	4496	IMDb
2728	1364	8.33	5010	MyAnimeList
2729	1365	9.04	5304	IMDb
2730	1365	8.79	7801	MyAnimeList
2731	1366	7.20	5080	IMDb
2732	1366	7.01	6573	MyAnimeList
2733	1367	9.56	6511	IMDb
2734	1367	9.49	7405	MyAnimeList
2735	1368	8.93	4552	IMDb
2736	1368	8.78	5503	MyAnimeList
2737	1369	6.02	2132	IMDb
2738	1369	5.85	3173	MyAnimeList
2739	1370	5.67	2116	IMDb
2740	1370	5.54	2392	MyAnimeList
2741	1371	5.90	2227	IMDb
2742	1371	5.67	2472	MyAnimeList
2743	1372	5.82	2231	IMDb
2744	1372	5.69	2980	MyAnimeList
2745	1373	6.07	2394	IMDb
2746	1373	5.99	2711	MyAnimeList
2747	1374	5.96	2209	IMDb
2748	1374	5.82	3273	MyAnimeList
2749	1375	5.74	1526	IMDb
2750	1375	5.50	2079	MyAnimeList
2751	1376	6.07	1859	IMDb
2752	1376	5.87	2590	MyAnimeList
2753	1377	6.08	2114	IMDb
2754	1377	5.99	2366	MyAnimeList
2755	1378	5.79	1857	IMDb
2756	1378	5.73	2095	MyAnimeList
2757	1379	6.07	1918	IMDb
2758	1379	5.94	2246	MyAnimeList
2759	1380	6.09	2424	IMDb
2760	1380	6.02	3492	MyAnimeList
2761	1381	5.33	2334	IMDb
2762	1381	5.22	3269	MyAnimeList
2763	1382	5.79	1646	IMDb
2764	1382	5.64	2095	MyAnimeList
2765	1383	5.94	1844	IMDb
2766	1383	5.75	2125	MyAnimeList
2767	1384	5.81	2389	IMDb
2768	1384	5.66	3095	MyAnimeList
2769	1385	6.01	2017	IMDb
2770	1385	5.85	2560	MyAnimeList
2771	1386	5.89	2367	IMDb
2772	1386	5.72	3014	MyAnimeList
2773	1387	5.58	1562	IMDb
2774	1387	5.46	2007	MyAnimeList
2775	1388	5.39	2237	IMDb
2776	1388	5.31	2903	MyAnimeList
2777	1389	5.77	2068	IMDb
2778	1389	5.66	2636	MyAnimeList
2779	1390	6.03	2019	IMDb
2780	1390	5.95	2324	MyAnimeList
2781	1391	6.03	2399	IMDb
2782	1391	5.88	2922	MyAnimeList
2783	1392	5.22	1599	IMDb
2784	1392	5.16	1827	MyAnimeList
2785	1393	5.58	1618	IMDb
2786	1393	5.40	2147	MyAnimeList
2787	1394	5.42	1786	IMDb
2788	1394	5.35	2324	MyAnimeList
2789	1395	5.29	2211	IMDb
2790	1395	5.20	2593	MyAnimeList
2791	1396	5.55	1607	IMDb
2792	1396	5.32	1959	MyAnimeList
2793	1397	5.73	1995	IMDb
2794	1397	5.55	2692	MyAnimeList
2795	1398	5.43	2530	IMDb
2796	1398	5.21	2972	MyAnimeList
2797	1399	5.35	2300	IMDb
2798	1399	5.18	3331	MyAnimeList
2799	1400	5.28	2078	IMDb
2800	1400	5.23	2382	MyAnimeList
2801	1401	5.34	2018	IMDb
2802	1401	5.15	2921	MyAnimeList
2803	1402	6.09	2148	IMDb
2804	1402	5.94	2894	MyAnimeList
2805	1403	6.10	1896	IMDb
2806	1403	5.92	2609	MyAnimeList
2807	1404	5.55	1836	IMDb
2808	1404	5.47	2029	MyAnimeList
2809	1405	5.29	1536	IMDb
2810	1405	5.05	2217	MyAnimeList
2811	1406	5.38	2197	IMDb
2812	1406	5.20	2799	MyAnimeList
2813	1407	5.77	2345	IMDb
2814	1407	5.68	2861	MyAnimeList
2815	1408	5.62	2015	IMDb
2816	1408	5.57	2350	MyAnimeList
2817	1409	5.32	2254	IMDb
2818	1409	5.08	2904	MyAnimeList
2819	1410	5.99	2131	IMDb
2820	1410	5.90	2829	MyAnimeList
2821	1411	5.96	1573	IMDb
2822	1411	5.91	2126	MyAnimeList
2823	1412	5.85	2543	IMDb
2824	1412	5.63	3547	MyAnimeList
2825	1413	5.74	2099	IMDb
2826	1413	5.63	2718	MyAnimeList
2827	1414	5.64	2137	IMDb
2828	1414	5.47	2930	MyAnimeList
2829	1415	8.44	5248	IMDb
2830	1415	8.28	6658	MyAnimeList
2831	1416	8.04	5680	IMDb
2832	1416	7.91	7323	MyAnimeList
2833	1417	8.86	4359	IMDb
2834	1417	8.67	4831	MyAnimeList
2835	1418	8.16	4352	IMDb
2836	1418	8.06	5169	MyAnimeList
2837	1419	8.30	4977	IMDb
2838	1419	8.08	6782	MyAnimeList
2839	1420	8.26	5241	IMDb
2840	1420	8.02	7511	MyAnimeList
2841	1421	8.67	5446	IMDb
2842	1421	8.46	7830	MyAnimeList
2843	1422	8.25	5333	IMDb
2844	1422	8.07	6141	MyAnimeList
2845	1423	8.55	3764	IMDb
2846	1423	8.42	5636	MyAnimeList
2847	1424	8.18	3633	IMDb
2848	1424	8.13	5276	MyAnimeList
2849	1425	8.13	5523	IMDb
2850	1425	7.90	6145	MyAnimeList
2851	1426	6.80	4562	IMDb
2852	1426	6.63	5238	MyAnimeList
2853	1427	8.22	4343	IMDb
2854	1427	8.10	4858	MyAnimeList
2855	1428	8.23	3885	IMDb
2856	1428	8.04	5074	MyAnimeList
2857	1429	8.64	5762	IMDb
2858	1429	8.50	7391	MyAnimeList
2859	1430	8.08	3776	IMDb
2860	1430	7.91	5334	MyAnimeList
2861	1431	8.75	3621	IMDb
2862	1431	8.68	4895	MyAnimeList
2863	1432	8.84	3900	IMDb
2864	1432	8.73	4978	MyAnimeList
2865	1433	8.67	3760	IMDb
2866	1433	8.49	4639	MyAnimeList
2867	1434	8.78	4582	IMDb
2868	1434	8.65	6449	MyAnimeList
2869	1435	8.74	4345	IMDb
2870	1435	8.59	4927	MyAnimeList
2871	1436	8.69	4392	IMDb
2872	1436	8.51	5097	MyAnimeList
2873	1437	8.38	4072	IMDb
2874	1437	8.17	5152	MyAnimeList
2875	1438	8.41	5582	IMDb
2876	1438	8.20	6947	MyAnimeList
2877	1439	6.80	3872	IMDb
2878	1439	6.75	5507	MyAnimeList
2879	1440	8.06	4281	IMDb
2880	1440	7.81	4990	MyAnimeList
2881	1441	6.80	5357	IMDb
2882	1441	6.62	7267	MyAnimeList
2883	1442	8.03	5048	IMDb
2884	1442	7.84	6886	MyAnimeList
2885	1443	8.26	4492	IMDb
2886	1443	8.07	5935	MyAnimeList
2887	1444	8.68	5720	IMDb
2888	1444	8.63	6932	MyAnimeList
2889	1445	8.85	5214	IMDb
2890	1445	8.71	6163	MyAnimeList
2891	1446	8.72	5097	IMDb
2892	1446	8.53	7416	MyAnimeList
2893	1447	8.36	3997	IMDb
2894	1447	8.25	4455	MyAnimeList
2895	1448	8.66	5310	IMDb
2896	1448	8.58	7947	MyAnimeList
2897	1449	8.07	4855	IMDb
2898	1449	7.92	6810	MyAnimeList
2899	1450	8.01	5447	IMDb
2900	1450	7.84	6517	MyAnimeList
2901	1451	8.66	5908	IMDb
2902	1451	8.59	6640	MyAnimeList
2903	1452	8.57	4377	IMDb
2904	1452	8.51	5954	MyAnimeList
2905	1453	8.26	5303	IMDb
2906	1453	8.12	7918	MyAnimeList
2907	1454	8.91	4888	IMDb
2908	1454	8.68	6604	MyAnimeList
2909	1455	8.54	4367	IMDb
2910	1455	8.43	6174	MyAnimeList
2911	1456	8.61	5248	IMDb
2912	1456	8.46	6292	MyAnimeList
2913	1457	8.53	5511	IMDb
2914	1457	8.41	6278	MyAnimeList
2915	1458	8.76	3718	IMDb
2916	1458	8.70	5411	MyAnimeList
2917	1459	8.40	4413	IMDb
2918	1459	8.24	5892	MyAnimeList
2919	1460	8.35	4158	IMDb
2920	1460	8.20	5278	MyAnimeList
2921	1461	8.86	4704	IMDb
2922	1461	8.62	6724	MyAnimeList
2923	1462	8.10	5240	IMDb
2924	1462	8.02	7240	MyAnimeList
2925	1463	8.09	4034	IMDb
2926	1463	7.95	5641	MyAnimeList
2927	1464	8.33	5823	IMDb
2928	1464	8.16	7357	MyAnimeList
2929	1465	8.52	3617	IMDb
2930	1465	8.44	4516	MyAnimeList
2931	1466	8.27	4695	IMDb
2932	1466	8.06	5431	MyAnimeList
2933	1467	8.03	5684	IMDb
2934	1467	7.80	6742	MyAnimeList
2935	1468	8.44	3816	IMDb
2936	1468	8.32	5526	MyAnimeList
2937	1469	8.52	4889	IMDb
2938	1469	8.29	6905	MyAnimeList
2939	1470	8.66	4985	IMDb
2940	1470	8.46	6489	MyAnimeList
2941	1471	8.40	4606	IMDb
2942	1471	8.18	5665	MyAnimeList
2943	1472	8.60	4511	IMDb
2944	1472	8.50	5675	MyAnimeList
2945	1473	8.88	5673	IMDb
2946	1473	8.68	7706	MyAnimeList
2947	1474	8.64	4904	IMDb
2948	1474	8.43	6782	MyAnimeList
2949	1475	8.10	4873	IMDb
2950	1475	8.01	6566	MyAnimeList
2951	1476	8.03	4899	IMDb
2952	1476	7.94	6321	MyAnimeList
2953	1477	8.09	5785	IMDb
2954	1477	8.00	6407	MyAnimeList
2955	1478	8.21	5227	IMDb
2956	1478	7.98	6678	MyAnimeList
2957	1479	8.55	4492	IMDb
2958	1479	8.49	6489	MyAnimeList
2959	1480	6.80	4577	IMDb
2960	1480	6.67	6608	MyAnimeList
2961	1481	8.22	3797	IMDb
2962	1481	8.15	4432	MyAnimeList
2963	1482	8.22	3736	IMDb
2964	1482	8.11	4718	MyAnimeList
2965	1483	8.56	4307	IMDb
2966	1483	8.50	4838	MyAnimeList
2967	1484	8.28	4519	IMDb
2968	1484	8.17	5649	MyAnimeList
2969	1485	8.09	4010	IMDb
2970	1485	7.89	5350	MyAnimeList
2971	1486	8.69	4451	IMDb
2972	1486	8.62	5004	MyAnimeList
2973	1487	8.36	4691	IMDb
2974	1487	8.23	5598	MyAnimeList
2975	1488	8.23	5851	IMDb
2976	1488	8.04	7012	MyAnimeList
2977	1489	8.72	4257	IMDb
2978	1489	8.59	4825	MyAnimeList
2979	1490	8.17	5862	IMDb
2980	1490	8.05	8758	MyAnimeList
2981	1491	8.49	4545	IMDb
2982	1491	8.26	5820	MyAnimeList
2983	1492	6.80	4644	IMDb
2984	1492	6.58	5645	MyAnimeList
2985	1493	7.98	5779	IMDb
2986	1493	7.83	7738	MyAnimeList
2987	1494	8.34	4370	IMDb
2988	1494	8.16	5829	MyAnimeList
2989	1495	8.02	5308	IMDb
2990	1495	7.86	6477	MyAnimeList
2991	1496	8.10	3857	IMDb
2992	1496	7.94	4673	MyAnimeList
2993	1497	8.55	5836	IMDb
2994	1497	8.44	8011	MyAnimeList
2995	1498	8.23	5341	IMDb
2996	1498	8.09	6400	MyAnimeList
2997	1499	8.30	4632	IMDb
2998	1499	8.13	5124	MyAnimeList
2999	1500	8.59	3524	IMDb
3000	1500	8.44	5147	MyAnimeList
3001	1501	8.37	5686	IMDb
3002	1501	8.18	7988	MyAnimeList
3003	1502	8.72	5090	IMDb
3004	1502	8.65	5662	MyAnimeList
3005	1503	8.61	5146	IMDb
3006	1503	8.49	7333	MyAnimeList
3007	1504	8.32	3948	IMDb
3008	1504	8.12	5443	MyAnimeList
3009	1505	6.80	4639	IMDb
3010	1505	6.56	5927	MyAnimeList
3011	1506	8.00	4200	IMDb
3012	1506	7.77	5221	MyAnimeList
3013	1507	8.56	4253	IMDb
3014	1507	8.37	5076	MyAnimeList
3015	1508	8.32	4199	IMDb
3016	1508	8.09	5806	MyAnimeList
3017	1509	8.16	5507	IMDb
3018	1509	8.03	7973	MyAnimeList
3019	1510	8.44	4855	IMDb
3020	1510	8.26	6439	MyAnimeList
3021	1511	8.51	3678	IMDb
3022	1511	8.43	4141	MyAnimeList
3023	1512	8.52	4071	IMDb
3024	1512	8.37	5751	MyAnimeList
3025	1513	8.62	5920	IMDb
3026	1513	8.43	7774	MyAnimeList
3027	1514	8.51	4618	IMDb
3028	1514	8.27	6263	MyAnimeList
3029	1515	8.03	5791	IMDb
3030	1515	7.89	8675	MyAnimeList
3031	1516	8.62	4649	IMDb
3032	1516	8.50	6525	MyAnimeList
3033	1517	8.19	4192	IMDb
3034	1517	8.06	5363	MyAnimeList
3035	1518	6.80	3990	IMDb
3036	1518	6.73	5301	MyAnimeList
3037	1519	6.80	5304	IMDb
3038	1519	6.55	6733	MyAnimeList
3039	1520	8.21	3918	IMDb
3040	1520	8.10	5290	MyAnimeList
3041	1521	8.43	5475	IMDb
3042	1521	8.26	7394	MyAnimeList
3043	1522	8.22	3780	IMDb
3044	1522	8.12	4673	MyAnimeList
3045	1523	6.80	4327	IMDb
3046	1523	6.59	6392	MyAnimeList
3047	1524	8.56	5369	IMDb
3048	1524	8.38	7149	MyAnimeList
3049	1525	8.04	3600	IMDb
3050	1525	7.93	5180	MyAnimeList
3051	1526	6.80	3828	IMDb
3052	1526	6.57	4887	MyAnimeList
3053	1527	8.57	3679	IMDb
3054	1527	8.38	4869	MyAnimeList
3055	1528	8.34	3751	IMDb
3056	1528	8.14	4475	MyAnimeList
3057	1529	8.60	3545	IMDb
3058	1529	8.47	5027	MyAnimeList
3059	1530	8.56	4341	IMDb
3060	1530	8.32	6134	MyAnimeList
3061	1531	8.29	3985	IMDb
3062	1531	8.22	5332	MyAnimeList
3063	1532	6.80	5430	IMDb
3064	1532	6.71	7218	MyAnimeList
3065	1533	8.60	4538	IMDb
3066	1533	8.41	5798	MyAnimeList
3067	1534	9.11	3666	IMDb
3068	1534	9.00	4671	MyAnimeList
3069	1535	6.98	2672	IMDb
3070	1535	6.87	3885	MyAnimeList
3071	1536	6.81	1938	IMDb
3072	1536	6.70	2397	MyAnimeList
3073	1537	6.43	1769	IMDb
3074	1537	6.26	2425	MyAnimeList
3075	1538	6.13	2373	IMDb
3076	1538	5.91	3425	MyAnimeList
3077	1539	6.48	1996	IMDb
3078	1539	6.39	2920	MyAnimeList
3079	1540	6.82	2173	IMDb
3080	1540	6.64	2994	MyAnimeList
3081	1541	7.00	2485	IMDb
3082	1541	6.88	3308	MyAnimeList
3083	1542	6.99	2505	IMDb
3084	1542	6.86	2918	MyAnimeList
3085	1543	6.51	2714	IMDb
3086	1543	6.45	3223	MyAnimeList
3087	1544	6.08	2029	IMDb
3088	1544	5.98	2738	MyAnimeList
3089	1545	6.30	2648	IMDb
3090	1545	6.06	3263	MyAnimeList
3091	1546	6.78	2008	IMDb
3092	1546	6.69	3003	MyAnimeList
3093	1547	6.42	1849	IMDb
3094	1547	6.36	2119	MyAnimeList
3095	1548	6.35	1995	IMDb
3096	1548	6.18	2805	MyAnimeList
3097	1549	6.12	1795	IMDb
3098	1549	6.03	2099	MyAnimeList
3099	1550	6.91	2629	IMDb
3100	1550	6.79	3475	MyAnimeList
3101	1551	6.25	1786	IMDb
3102	1551	6.03	2615	MyAnimeList
3103	1552	6.10	2579	IMDb
3104	1552	5.97	3649	MyAnimeList
3105	1553	6.18	2892	IMDb
3106	1553	6.07	3459	MyAnimeList
3107	1554	6.84	2559	IMDb
3108	1554	6.60	3815	MyAnimeList
3109	1555	7.02	2826	IMDb
3110	1555	6.79	3182	MyAnimeList
3111	1556	6.22	2878	IMDb
3112	1556	6.01	3386	MyAnimeList
3113	1557	6.44	2212	IMDb
3114	1557	6.27	3297	MyAnimeList
3115	1558	6.31	1815	IMDb
3116	1558	6.14	2133	MyAnimeList
3117	1559	6.58	2715	IMDb
3118	1559	6.46	3044	MyAnimeList
3119	1560	6.83	2816	IMDb
3120	1560	6.61	4188	MyAnimeList
3121	1561	6.91	2013	IMDb
3122	1561	6.84	2593	MyAnimeList
3123	1562	6.70	1838	IMDb
3124	1562	6.55	2574	MyAnimeList
3125	1563	6.69	2376	IMDb
3126	1563	6.54	3054	MyAnimeList
3127	1564	6.38	2212	IMDb
3128	1564	6.19	3066	MyAnimeList
3129	1565	6.55	2084	IMDb
3130	1565	6.42	3060	MyAnimeList
3131	1566	6.63	1804	IMDb
3132	1566	6.54	2130	MyAnimeList
3133	1567	6.89	2239	IMDb
3134	1567	6.78	3258	MyAnimeList
3135	1568	6.62	2891	IMDb
3136	1568	6.50	3816	MyAnimeList
3137	1569	6.21	1861	IMDb
3138	1569	6.07	2308	MyAnimeList
3139	1570	6.63	2322	IMDb
3140	1570	6.46	2949	MyAnimeList
3141	1571	8.26	5218	IMDb
3142	1571	8.15	6537	MyAnimeList
3143	1572	8.10	4850	IMDb
3144	1572	7.98	5494	MyAnimeList
3145	1573	8.36	4846	IMDb
3146	1573	8.15	7126	MyAnimeList
3147	1574	7.95	3448	IMDb
3148	1574	7.86	4064	MyAnimeList
3149	1575	8.16	5243	IMDb
3150	1575	7.97	6342	MyAnimeList
3151	1576	8.82	5666	IMDb
3152	1576	8.62	7909	MyAnimeList
3153	1577	7.89	4051	IMDb
3154	1577	7.68	5725	MyAnimeList
3155	1578	8.26	4699	IMDb
3156	1578	8.08	6056	MyAnimeList
3157	1579	8.60	3704	IMDb
3158	1579	8.47	4410	MyAnimeList
3159	1580	8.33	4551	IMDb
3160	1580	8.12	6385	MyAnimeList
3161	1581	8.31	5189	IMDb
3162	1581	8.20	6097	MyAnimeList
3163	1582	8.54	3844	IMDb
3164	1582	8.40	5087	MyAnimeList
3165	1583	8.42	3656	IMDb
3166	1583	8.18	4035	MyAnimeList
3167	1584	8.66	4144	IMDb
3168	1584	8.53	5695	MyAnimeList
3169	1585	8.61	4601	IMDb
3170	1585	8.49	5103	MyAnimeList
3171	1586	8.75	3715	IMDb
3172	1586	8.51	4577	MyAnimeList
3173	1587	8.45	4764	IMDb
3174	1587	8.23	7108	MyAnimeList
3175	1588	8.25	4594	IMDb
3176	1588	8.16	5253	MyAnimeList
3177	1589	8.30	5426	IMDb
3178	1589	8.23	6195	MyAnimeList
3179	1590	7.91	4951	IMDb
3180	1590	7.76	5815	MyAnimeList
3181	1591	6.70	5584	IMDb
3182	1591	6.59	6662	MyAnimeList
3183	1592	7.95	3492	IMDb
3184	1592	7.80	4081	MyAnimeList
3185	1593	8.27	3722	IMDb
3186	1593	8.20	4892	MyAnimeList
3187	1594	7.94	5566	IMDb
3188	1594	7.72	6411	MyAnimeList
3189	1595	8.29	4999	IMDb
3190	1595	8.15	6706	MyAnimeList
3191	1596	8.43	4520	IMDb
3192	1596	8.24	5469	MyAnimeList
3193	1597	6.70	3689	IMDb
3194	1597	6.64	4647	MyAnimeList
3195	1598	8.37	5462	IMDb
3196	1598	8.14	7013	MyAnimeList
3197	1599	8.57	4025	IMDb
3198	1599	8.34	5162	MyAnimeList
3199	1600	8.55	4047	IMDb
3200	1600	8.38	5762	MyAnimeList
3201	1601	8.11	5438	IMDb
3202	1601	7.91	6977	MyAnimeList
3203	1602	8.05	4673	IMDb
3204	1602	7.92	6907	MyAnimeList
3205	1603	8.70	3992	IMDb
3206	1603	8.52	4857	MyAnimeList
3207	1604	8.54	5028	IMDb
3208	1604	8.45	6523	MyAnimeList
3209	1605	8.40	5659	IMDb
3210	1605	8.33	6463	MyAnimeList
3211	1606	8.19	4401	IMDb
3212	1606	8.09	5731	MyAnimeList
3213	1607	7.95	4964	IMDb
3214	1607	7.75	6217	MyAnimeList
3215	1608	8.68	4276	IMDb
3216	1608	8.63	4899	MyAnimeList
3217	1609	8.19	5089	IMDb
3218	1609	8.04	5736	MyAnimeList
3219	1610	8.11	5554	IMDb
3220	1610	8.03	7932	MyAnimeList
3221	1611	8.04	3401	IMDb
3222	1611	7.97	4141	MyAnimeList
3223	1612	8.25	3539	IMDb
3224	1612	8.05	4851	MyAnimeList
3225	1613	8.22	3860	IMDb
3226	1613	8.16	5288	MyAnimeList
3227	1614	8.53	5292	IMDb
3228	1614	8.32	7178	MyAnimeList
3229	1615	8.72	4262	IMDb
3230	1615	8.61	4777	MyAnimeList
3231	1616	6.70	5144	IMDb
3232	1616	6.50	7569	MyAnimeList
3233	1617	8.10	3571	IMDb
3234	1617	7.97	5341	MyAnimeList
3235	1618	8.06	4905	IMDb
3236	1618	7.97	7126	MyAnimeList
3237	1619	8.66	3747	IMDb
3238	1619	8.58	4744	MyAnimeList
3239	1620	8.19	4658	IMDb
3240	1620	8.10	5509	MyAnimeList
3241	1621	8.76	3639	IMDb
3242	1621	8.67	4521	MyAnimeList
3243	1622	8.26	4090	IMDb
3244	1622	8.13	5249	MyAnimeList
3245	1623	6.70	5242	IMDb
3246	1623	6.52	6539	MyAnimeList
3247	1624	6.70	3864	IMDb
3248	1624	6.59	5176	MyAnimeList
3249	1625	7.98	4598	IMDb
3250	1625	7.73	6621	MyAnimeList
3251	1626	8.78	4745	IMDb
3252	1626	8.53	6541	MyAnimeList
3253	1627	8.79	4962	IMDb
3254	1627	8.67	6719	MyAnimeList
3255	1628	8.18	5327	IMDb
3256	1628	8.03	6573	MyAnimeList
3257	1629	8.43	4243	IMDb
3258	1629	8.25	5061	MyAnimeList
3259	1630	8.81	3897	IMDb
3260	1630	8.64	5684	MyAnimeList
3261	1631	8.57	5109	IMDb
3262	1631	8.40	5742	MyAnimeList
3263	1632	8.16	3710	IMDb
3264	1632	8.07	4137	MyAnimeList
3265	1633	8.44	5544	IMDb
3266	1633	8.24	6827	MyAnimeList
3267	1634	8.48	5116	IMDb
3268	1634	8.33	7628	MyAnimeList
3269	1635	8.15	3414	IMDb
3270	1635	7.93	4207	MyAnimeList
3271	1636	8.39	5454	IMDb
3272	1636	8.21	6541	MyAnimeList
3273	1637	8.56	4764	IMDb
3274	1637	8.43	5853	MyAnimeList
3275	1638	7.89	5369	IMDb
3276	1638	7.83	6319	MyAnimeList
3277	1639	8.01	3831	IMDb
3278	1639	7.94	5122	MyAnimeList
3279	1640	8.76	3905	IMDb
3280	1640	8.69	5427	MyAnimeList
3281	1641	8.56	3925	IMDb
3282	1641	8.47	4708	MyAnimeList
3283	1642	8.30	4828	IMDb
3284	1642	8.20	6819	MyAnimeList
3285	1643	8.79	4279	IMDb
3286	1643	8.71	5462	MyAnimeList
3287	1644	8.57	5116	IMDb
3288	1644	8.36	7251	MyAnimeList
3289	1645	6.70	4241	IMDb
3290	1645	6.48	5952	MyAnimeList
3291	1646	8.44	3712	IMDb
3292	1646	8.24	4465	MyAnimeList
3293	1647	8.31	4226	IMDb
3294	1647	8.14	4770	MyAnimeList
3295	1648	8.32	3717	IMDb
3296	1648	8.23	4107	MyAnimeList
3297	1649	8.56	4495	IMDb
3298	1649	8.32	6635	MyAnimeList
3299	1650	8.23	4490	IMDb
3300	1650	8.05	5995	MyAnimeList
3301	1651	7.92	5488	IMDb
3302	1651	7.79	7278	MyAnimeList
3303	1652	8.29	3949	IMDb
3304	1652	8.06	5484	MyAnimeList
3305	1653	8.34	4950	IMDb
3306	1653	8.15	6733	MyAnimeList
3307	1654	8.57	3919	IMDb
3308	1654	8.51	5585	MyAnimeList
3309	1655	8.52	4971	IMDb
3310	1655	8.34	5987	MyAnimeList
3311	1656	8.52	3947	IMDb
3312	1656	8.35	5844	MyAnimeList
3313	1657	7.89	5140	IMDb
3314	1657	7.71	7539	MyAnimeList
3315	1658	8.43	5441	IMDb
3316	1658	8.28	6396	MyAnimeList
3317	1659	8.66	3944	IMDb
3318	1659	8.55	5865	MyAnimeList
3319	1660	8.24	4071	IMDb
3320	1660	8.11	5905	MyAnimeList
3321	1661	7.96	4829	IMDb
3322	1661	7.75	5977	MyAnimeList
3323	1662	8.58	5508	IMDb
3324	1662	8.45	6737	MyAnimeList
3325	1663	8.65	3363	IMDb
3326	1663	8.59	4635	MyAnimeList
3327	1664	8.50	5053	IMDb
3328	1664	8.42	6315	MyAnimeList
3329	1665	8.07	3780	IMDb
3330	1665	7.83	4839	MyAnimeList
3331	1666	8.05	3496	IMDb
3332	1666	7.96	4907	MyAnimeList
3333	1667	8.73	4304	IMDb
3334	1667	8.55	5809	MyAnimeList
3335	1668	8.04	4037	IMDb
3336	1668	7.91	4887	MyAnimeList
3337	1669	8.43	4463	IMDb
3338	1669	8.25	5089	MyAnimeList
3339	1670	6.70	5096	IMDb
3340	1670	6.65	6792	MyAnimeList
3341	1671	8.35	4566	IMDb
3342	1671	8.30	6123	MyAnimeList
3343	1672	8.70	6038	IMDb
3344	1672	8.56	7455	MyAnimeList
3345	1673	8.33	5932	IMDb
3346	1673	8.08	8463	MyAnimeList
3347	1674	8.61	4637	IMDb
3348	1674	8.55	5761	MyAnimeList
3349	1675	8.07	4836	IMDb
3350	1675	7.88	6722	MyAnimeList
3351	1676	8.11	5202	IMDb
3352	1676	7.89	6303	MyAnimeList
3353	1677	8.75	4612	IMDb
3354	1677	8.58	6288	MyAnimeList
3355	1678	8.37	4155	IMDb
3356	1678	8.12	6161	MyAnimeList
3357	1679	8.00	4591	IMDb
3358	1679	7.94	6533	MyAnimeList
3359	1680	8.40	5215	IMDb
3360	1680	8.27	7014	MyAnimeList
3361	1681	8.38	6036	IMDb
3362	1681	8.14	9022	MyAnimeList
3363	1682	8.83	5537	IMDb
3364	1682	8.72	6522	MyAnimeList
3365	1683	8.47	5126	IMDb
3366	1683	8.25	6673	MyAnimeList
3367	1684	8.73	4442	IMDb
3368	1684	8.55	5861	MyAnimeList
3369	1685	8.14	4809	IMDb
3370	1685	8.07	6564	MyAnimeList
3371	1686	8.18	5585	IMDb
3372	1686	8.00	6343	MyAnimeList
3373	1687	8.65	4085	IMDb
3374	1687	8.41	5968	MyAnimeList
3375	1688	8.19	4331	IMDb
3376	1688	8.04	6318	MyAnimeList
3377	1689	8.11	5032	IMDb
3378	1689	7.91	5717	MyAnimeList
3379	1690	8.80	6037	IMDb
3380	1690	8.60	8091	MyAnimeList
3381	1691	8.33	5495	IMDb
3382	1691	8.13	6883	MyAnimeList
3383	1692	8.51	5846	IMDb
3384	1692	8.30	6953	MyAnimeList
3385	1693	8.06	3905	IMDb
3386	1693	7.86	5759	MyAnimeList
3387	1694	8.09	4610	IMDb
3388	1694	7.87	6830	MyAnimeList
3389	1695	7.98	3836	IMDb
3390	1695	7.82	5519	MyAnimeList
3391	1696	8.28	4603	IMDb
3392	1696	8.09	6529	MyAnimeList
3393	1697	8.55	4242	IMDb
3394	1697	8.42	5579	MyAnimeList
3395	1698	8.12	6065	IMDb
3396	1698	7.90	7884	MyAnimeList
3397	1699	8.55	4049	IMDb
3398	1699	8.37	5751	MyAnimeList
3399	1700	8.54	4461	IMDb
3400	1700	8.29	5127	MyAnimeList
3401	1701	8.64	4890	IMDb
3402	1701	8.42	6347	MyAnimeList
3403	1702	8.33	6162	IMDb
3404	1702	8.21	8818	MyAnimeList
3405	1703	8.67	5730	IMDb
3406	1703	8.48	6423	MyAnimeList
3407	1704	8.15	4913	IMDb
3408	1704	8.02	7338	MyAnimeList
3409	1705	9.16	6187	IMDb
3410	1705	9.00	7640	MyAnimeList
3411	1706	9.29	5597	IMDb
3412	1706	9.16	7338	MyAnimeList
3413	1707	8.83	4627	IMDb
3414	1707	8.61	5818	MyAnimeList
3415	1708	8.89	5707	IMDb
3416	1708	8.68	8217	MyAnimeList
3417	1709	8.61	4539	IMDb
3418	1709	8.53	6256	MyAnimeList
3419	1710	8.32	4691	IMDb
3420	1710	8.12	6539	MyAnimeList
3421	1711	7.00	6116	IMDb
3422	1711	6.83	8387	MyAnimeList
3423	1712	8.32	6745	IMDb
3424	1712	8.18	9690	MyAnimeList
3425	1713	8.27	6812	IMDb
3426	1713	8.18	7636	MyAnimeList
3427	1714	8.79	5744	IMDb
3428	1714	8.55	7758	MyAnimeList
3429	1715	8.21	4755	IMDb
3430	1715	8.06	6539	MyAnimeList
3431	1716	8.79	5132	IMDb
3432	1716	8.60	7277	MyAnimeList
3433	1717	8.91	6506	IMDb
3434	1717	8.73	7872	MyAnimeList
3435	1718	8.53	4416	IMDb
3436	1718	8.46	5721	MyAnimeList
3437	1719	8.66	4144	IMDb
3438	1719	8.50	5507	MyAnimeList
3439	1720	8.88	6308	IMDb
3440	1720	8.79	8160	MyAnimeList
3441	1721	8.59	5682	IMDb
3442	1721	8.52	6394	MyAnimeList
3443	1722	8.93	4598	IMDb
3444	1722	8.72	5094	MyAnimeList
3445	1723	8.68	6358	IMDb
3446	1723	8.53	8313	MyAnimeList
3447	1724	8.85	6296	IMDb
3448	1724	8.78	8821	MyAnimeList
3449	1725	9.02	4586	IMDb
3450	1725	8.85	5374	MyAnimeList
3451	1726	8.93	4425	IMDb
3452	1726	8.85	5232	MyAnimeList
3453	1727	8.71	6468	IMDb
3454	1727	8.65	9650	MyAnimeList
3455	1728	8.52	5607	IMDb
3456	1728	8.39	8287	MyAnimeList
3457	1729	7.00	4923	IMDb
3458	1729	6.76	6438	MyAnimeList
3459	1730	8.80	5328	IMDb
3460	1730	8.63	7342	MyAnimeList
3461	1731	9.11	5067	IMDb
3462	1731	8.95	5999	MyAnimeList
3463	1732	8.95	4745	IMDb
3464	1732	8.86	5788	MyAnimeList
3465	1733	9.08	5769	IMDb
3466	1733	8.99	7174	MyAnimeList
3467	1734	8.76	4288	IMDb
3468	1734	8.66	5371	MyAnimeList
3469	1735	8.56	4313	IMDb
3470	1735	8.46	5478	MyAnimeList
3471	1736	8.68	4277	IMDb
3472	1736	8.48	6407	MyAnimeList
3473	1737	8.36	5123	IMDb
3474	1737	8.18	7316	MyAnimeList
3475	1738	8.57	4510	IMDb
3476	1738	8.32	5743	MyAnimeList
3477	1739	7.00	5773	IMDb
3478	1739	6.93	6638	MyAnimeList
3479	1740	8.70	4265	IMDb
3480	1740	8.52	5310	MyAnimeList
3481	1741	8.44	6517	IMDb
3482	1741	8.34	7194	MyAnimeList
3483	1742	9.09	5142	IMDb
3484	1742	9.02	7560	MyAnimeList
3485	1743	8.86	4939	IMDb
3486	1743	8.65	6400	MyAnimeList
3487	1744	8.84	6507	IMDb
3488	1744	8.68	8738	MyAnimeList
3489	1745	8.34	6734	IMDb
3490	1745	8.21	8337	MyAnimeList
3491	1746	9.09	5571	IMDb
3492	1746	8.92	8021	MyAnimeList
3493	1747	8.30	4106	IMDb
3494	1747	8.15	4771	MyAnimeList
3495	1748	8.54	6142	IMDb
3496	1748	8.48	8538	MyAnimeList
3497	1749	8.85	4778	IMDb
3498	1749	8.68	6606	MyAnimeList
3499	1750	9.11	6319	IMDb
3500	1750	8.96	7648	MyAnimeList
3501	1751	9.07	6552	IMDb
3502	1751	8.86	8007	MyAnimeList
3503	1752	9.07	5220	IMDb
3504	1752	8.96	5930	MyAnimeList
3505	1753	8.87	6730	IMDb
3506	1753	8.79	7557	MyAnimeList
3507	1754	8.70	5462	IMDb
3508	1754	8.48	8110	MyAnimeList
3509	1755	8.66	6129	IMDb
3510	1755	8.51	8004	MyAnimeList
3511	1756	9.01	6037	IMDb
3512	1756	8.88	8128	MyAnimeList
3513	1757	8.88	6083	IMDb
3514	1757	8.69	8515	MyAnimeList
3515	1758	8.87	6747	IMDb
3516	1758	8.66	9797	MyAnimeList
3517	1759	8.75	5783	IMDb
3518	1759	8.51	7921	MyAnimeList
3519	1760	8.67	4711	IMDb
3520	1760	8.60	6763	MyAnimeList
3521	1761	9.08	5265	IMDb
3522	1761	8.95	6577	MyAnimeList
3523	1762	9.04	4780	IMDb
3524	1762	8.88	6723	MyAnimeList
3525	1763	8.46	4903	IMDb
3526	1763	8.37	6840	MyAnimeList
3527	1764	8.38	4935	IMDb
3528	1764	8.14	6697	MyAnimeList
3529	1765	8.21	5378	IMDb
3530	1765	8.04	6966	MyAnimeList
3531	1766	8.76	5001	IMDb
3532	1766	8.64	5511	MyAnimeList
3533	1767	8.35	5074	IMDb
3534	1767	8.28	6580	MyAnimeList
3535	1768	8.66	4511	IMDb
3536	1768	8.59	5841	MyAnimeList
3537	1769	8.80	4714	IMDb
3538	1769	8.67	5749	MyAnimeList
3539	1770	8.35	6356	IMDb
3540	1770	8.28	8106	MyAnimeList
3541	1771	8.33	5072	IMDb
3542	1771	8.19	6308	MyAnimeList
3543	1772	8.37	4611	IMDb
3544	1772	8.31	5799	MyAnimeList
3545	1773	9.03	4529	IMDb
3546	1773	8.94	5850	MyAnimeList
3547	1774	8.43	5261	IMDb
3548	1774	8.27	7470	MyAnimeList
3549	1775	8.49	6224	IMDb
3550	1775	8.26	8095	MyAnimeList
3551	1776	8.97	5170	IMDb
3552	1776	8.90	5910	MyAnimeList
3553	1777	7.00	4516	IMDb
3554	1777	6.85	6353	MyAnimeList
3555	1778	9.20	5039	IMDb
3556	1778	8.95	7029	MyAnimeList
3557	1779	6.09	2206	IMDb
3558	1779	5.94	3098	MyAnimeList
3559	1780	5.91	2032	IMDb
3560	1780	5.76	2437	MyAnimeList
3561	1781	6.40	2933	IMDb
3562	1781	6.15	3516	MyAnimeList
3563	1782	6.45	2090	IMDb
3564	1782	6.26	2976	MyAnimeList
3565	1783	6.34	2475	IMDb
3566	1783	6.25	3705	MyAnimeList
3567	1784	6.24	2642	IMDb
3568	1784	6.14	3046	MyAnimeList
3569	1785	5.72	3092	IMDb
3570	1785	5.48	3928	MyAnimeList
3571	1786	6.26	1955	IMDb
3572	1786	6.20	2469	MyAnimeList
3573	1787	5.97	2641	IMDb
3574	1787	5.87	3260	MyAnimeList
3575	1788	6.13	2484	IMDb
3576	1788	5.95	3034	MyAnimeList
3577	1789	8.54	5263	IMDb
3578	1789	8.41	6462	MyAnimeList
3579	1790	7.10	4359	IMDb
3580	1790	7.04	6093	MyAnimeList
3581	1791	8.72	6888	IMDb
3582	1791	8.65	8086	MyAnimeList
3583	1792	8.62	5127	IMDb
3584	1792	8.55	5667	MyAnimeList
3585	1793	9.09	5205	IMDb
3586	1793	8.89	6477	MyAnimeList
3587	1794	8.78	5323	IMDb
3588	1794	8.60	6302	MyAnimeList
3589	1795	9.11	4620	IMDb
3590	1795	8.91	5304	MyAnimeList
3591	1796	9.14	6147	IMDb
3592	1796	9.05	8494	MyAnimeList
3593	1797	8.35	5833	IMDb
3594	1797	8.23	8108	MyAnimeList
3595	1798	8.47	6341	IMDb
3596	1798	8.41	7461	MyAnimeList
3597	1799	8.52	6796	IMDb
3598	1799	8.30	9940	MyAnimeList
3599	1800	9.12	5547	IMDb
3600	1800	8.93	8122	MyAnimeList
3601	1801	7.10	5461	IMDb
3602	1801	6.86	7107	MyAnimeList
3603	1802	7.10	5986	IMDb
3604	1802	6.91	6893	MyAnimeList
3605	1803	7.10	5890	IMDb
3606	1803	6.89	8113	MyAnimeList
3607	1804	8.65	6235	IMDb
3608	1804	8.43	9281	MyAnimeList
3609	1805	8.99	5359	IMDb
3610	1805	8.78	6754	MyAnimeList
3611	1806	8.45	4706	IMDb
3612	1806	8.36	6488	MyAnimeList
3613	1807	9.02	5567	IMDb
3614	1807	8.83	7292	MyAnimeList
3615	1808	8.49	6304	IMDb
3616	1808	8.33	7365	MyAnimeList
3617	1809	7.10	4934	IMDb
3618	1809	7.04	5719	MyAnimeList
3619	1810	9.15	5028	IMDb
3620	1810	8.94	6822	MyAnimeList
3621	1811	9.05	5798	IMDb
3622	1811	9.00	7183	MyAnimeList
3623	1812	8.63	4482	IMDb
3624	1812	8.44	5914	MyAnimeList
3625	1813	8.66	6022	IMDb
3626	1813	8.55	6762	MyAnimeList
3627	1814	9.05	4879	IMDb
3628	1814	8.81	5711	MyAnimeList
3629	1815	8.79	7093	IMDb
3630	1815	8.58	10016	MyAnimeList
3631	1816	8.98	5353	IMDb
3632	1816	8.80	7751	MyAnimeList
3633	1817	8.80	6621	IMDb
3634	1817	8.71	7994	MyAnimeList
3635	1818	9.04	6434	IMDb
3636	1818	8.96	7673	MyAnimeList
3637	1819	8.63	6869	IMDb
3638	1819	8.56	8054	MyAnimeList
3639	1820	9.09	4790	IMDb
3640	1820	8.94	6666	MyAnimeList
3641	1821	8.30	4714	IMDb
3642	1821	8.21	5928	MyAnimeList
3643	1822	8.35	4450	IMDb
3644	1822	8.25	6513	MyAnimeList
3645	1823	8.37	5775	IMDb
3646	1823	8.17	8218	MyAnimeList
3647	1824	8.64	4300	IMDb
3648	1824	8.42	6043	MyAnimeList
3649	1825	8.32	4963	IMDb
3650	1825	8.25	5742	MyAnimeList
3651	1826	8.29	7056	IMDb
3652	1826	8.05	8061	MyAnimeList
3653	1827	8.60	6302	IMDb
3654	1827	8.51	8143	MyAnimeList
3655	1828	8.70	4715	IMDb
3656	1828	8.58	5477	MyAnimeList
3657	1829	7.10	6257	IMDb
3658	1829	6.92	7190	MyAnimeList
3659	1830	8.38	5104	IMDb
3660	1830	8.23	7322	MyAnimeList
3661	1831	9.14	4309	IMDb
3662	1831	9.00	4993	MyAnimeList
3663	1832	8.49	6802	IMDb
3664	1832	8.36	9887	MyAnimeList
3665	1833	8.39	4734	IMDb
3666	1833	8.32	5400	MyAnimeList
3667	1834	8.62	6034	IMDb
3668	1834	8.55	8865	MyAnimeList
3669	1835	9.12	6002	IMDb
3670	1835	9.03	7875	MyAnimeList
3671	1836	8.92	4677	IMDb
3672	1836	8.74	5708	MyAnimeList
3673	1837	8.61	4542	IMDb
3674	1837	8.38	6198	MyAnimeList
3675	1838	9.04	6313	IMDb
3676	1838	8.97	6949	MyAnimeList
3677	1839	8.42	6151	IMDb
3678	1839	8.31	7727	MyAnimeList
3679	1840	9.02	5634	IMDb
3680	1840	8.96	7499	MyAnimeList
3681	1841	8.54	4503	IMDb
3682	1841	8.29	5280	MyAnimeList
3683	1842	8.58	5475	IMDb
3684	1842	8.39	6929	MyAnimeList
3685	1843	8.59	6578	IMDb
3686	1843	8.41	7882	MyAnimeList
3687	1844	8.75	5795	IMDb
3688	1844	8.59	8278	MyAnimeList
3689	1845	8.83	5469	IMDb
3690	1845	8.66	7532	MyAnimeList
3691	1846	8.94	4925	IMDb
3692	1846	8.89	7375	MyAnimeList
3693	1847	7.10	5867	IMDb
3694	1847	6.86	8614	MyAnimeList
3695	1848	7.10	5258	IMDb
3696	1848	6.88	7606	MyAnimeList
3697	1849	8.56	4660	IMDb
3698	1849	8.34	6937	MyAnimeList
3699	1850	8.51	6653	IMDb
3700	1850	8.45	7685	MyAnimeList
3701	1851	8.94	5340	IMDb
3702	1851	8.88	7935	MyAnimeList
3703	1852	8.94	6171	IMDb
3704	1852	8.88	8855	MyAnimeList
3705	1853	8.31	5304	IMDb
3706	1853	8.24	5997	MyAnimeList
3707	1854	9.04	4676	IMDb
3708	1854	8.95	6534	MyAnimeList
3709	1855	8.94	5113	IMDb
3710	1855	8.81	6314	MyAnimeList
3711	1856	8.93	5075	IMDb
3712	1856	8.85	7371	MyAnimeList
3713	1857	7.10	6429	IMDb
3714	1857	6.95	7099	MyAnimeList
3715	1858	8.92	6793	IMDb
3716	1858	8.76	9726	MyAnimeList
3717	1859	8.75	6307	IMDb
3718	1859	8.62	7333	MyAnimeList
3719	1860	8.77	7090	IMDb
3720	1860	8.69	8399	MyAnimeList
3721	1861	8.49	4775	IMDb
3722	1861	8.29	6320	MyAnimeList
3723	1862	9.05	5605	IMDb
3724	1862	8.94	7604	MyAnimeList
3725	1863	8.43	6581	IMDb
3726	1863	8.25	7751	MyAnimeList
3727	1864	8.73	5998	IMDb
3728	1864	8.51	6665	MyAnimeList
3729	1865	9.17	4430	IMDb
3730	1865	9.00	6213	MyAnimeList
3731	1866	8.40	5410	IMDb
3732	1866	8.34	6533	MyAnimeList
3733	1867	8.41	5217	IMDb
3734	1867	8.20	5834	MyAnimeList
3735	1868	8.77	3781	IMDb
3736	1868	8.65	4586	MyAnimeList
3737	1869	8.06	5703	IMDb
3738	1869	7.86	8494	MyAnimeList
3739	1870	7.97	4812	IMDb
3740	1870	7.77	5487	MyAnimeList
3741	1871	8.02	5277	IMDb
3742	1871	7.89	7042	MyAnimeList
3743	1872	8.15	4151	IMDb
3744	1872	8.01	6035	MyAnimeList
3745	1873	8.56	6046	IMDb
3746	1873	8.35	8232	MyAnimeList
3747	1874	8.03	6251	IMDb
3748	1874	7.88	8698	MyAnimeList
3749	1875	8.75	4642	IMDb
3750	1875	8.54	5735	MyAnimeList
3751	1876	8.68	4873	IMDb
3752	1876	8.45	6869	MyAnimeList
3753	1877	8.08	5337	IMDb
3754	1877	8.02	6196	MyAnimeList
3755	1878	8.35	5840	IMDb
3756	1878	8.27	8457	MyAnimeList
3757	1879	8.79	5780	IMDb
3758	1879	8.72	6575	MyAnimeList
3759	1880	8.76	4177	IMDb
3760	1880	8.65	5201	MyAnimeList
3761	1881	8.05	5755	IMDb
3762	1881	7.95	7419	MyAnimeList
3763	1882	8.70	5441	IMDb
3764	1882	8.62	6254	MyAnimeList
3765	1883	7.92	5980	IMDb
3766	1883	7.79	8627	MyAnimeList
3767	1884	8.00	4708	IMDb
3768	1884	7.78	6971	MyAnimeList
3769	1885	8.52	5067	IMDb
3770	1885	8.42	7348	MyAnimeList
3771	1886	8.46	5424	IMDb
3772	1886	8.26	6497	MyAnimeList
3773	1887	7.89	5965	IMDb
3774	1887	7.78	6938	MyAnimeList
3775	1888	7.95	4763	IMDb
3776	1888	7.81	5417	MyAnimeList
3777	1889	8.48	6086	IMDb
3778	1889	8.34	6903	MyAnimeList
3779	1890	8.74	6144	IMDb
3780	1890	8.54	7248	MyAnimeList
3781	1891	8.18	6335	IMDb
3782	1891	8.03	8748	MyAnimeList
3783	1892	8.14	3858	IMDb
3784	1892	8.06	4969	MyAnimeList
3785	1893	8.18	3840	IMDb
3786	1893	8.01	4808	MyAnimeList
3787	1894	8.22	4871	IMDb
3788	1894	8.08	5463	MyAnimeList
3789	1895	8.78	5527	IMDb
3790	1895	8.68	7485	MyAnimeList
3791	1896	7.95	4807	IMDb
3792	1896	7.84	6657	MyAnimeList
3793	1897	8.37	5491	IMDb
3794	1897	8.27	7864	MyAnimeList
3795	1898	8.73	4644	IMDb
3796	1898	8.53	5414	MyAnimeList
3797	1899	8.27	4989	IMDb
3798	1899	8.08	5808	MyAnimeList
3799	1900	8.21	5551	IMDb
3800	1900	8.08	6128	MyAnimeList
3801	1901	8.44	3961	IMDb
3802	1901	8.26	5333	MyAnimeList
3803	1902	8.81	6187	IMDb
3804	1902	8.61	8628	MyAnimeList
3805	1903	8.02	4945	IMDb
3806	1903	7.94	7149	MyAnimeList
3807	1904	8.79	4810	IMDb
3808	1904	8.64	5298	MyAnimeList
3809	1905	8.66	4084	IMDb
3810	1905	8.52	6076	MyAnimeList
3811	1906	8.09	6290	IMDb
3812	1906	7.96	8292	MyAnimeList
3813	1907	8.23	4659	IMDb
3814	1907	7.99	6935	MyAnimeList
3815	1908	7.89	5863	IMDb
3816	1908	7.84	8552	MyAnimeList
3817	1909	8.70	5567	IMDb
3818	1909	8.52	7139	MyAnimeList
3819	1910	8.21	5162	IMDb
3820	1910	8.06	7257	MyAnimeList
3821	1911	8.05	4867	IMDb
3822	1911	7.96	6511	MyAnimeList
3823	1912	8.24	5944	IMDb
3824	1912	8.05	7578	MyAnimeList
3825	1913	8.46	6151	IMDb
3826	1913	8.24	9215	MyAnimeList
3827	1914	7.98	5439	IMDb
3828	1914	7.81	6877	MyAnimeList
3829	1915	8.59	6156	IMDb
3830	1915	8.52	7865	MyAnimeList
3831	1916	7.91	4509	IMDb
3832	1916	7.78	5361	MyAnimeList
3833	1917	8.24	4265	IMDb
3834	1917	8.10	4903	MyAnimeList
3835	1918	8.74	4827	IMDb
3836	1918	8.53	6668	MyAnimeList
3837	1919	7.89	4728	IMDb
3838	1919	7.80	5737	MyAnimeList
3839	1920	8.13	5927	IMDb
3840	1920	7.92	7502	MyAnimeList
3841	1921	8.73	4831	IMDb
3842	1921	8.68	5610	MyAnimeList
3843	1922	8.65	5879	IMDb
3844	1922	8.48	7254	MyAnimeList
3845	1923	8.81	4385	IMDb
3846	1923	8.57	5161	MyAnimeList
3847	1924	8.66	5831	IMDb
3848	1924	8.49	6714	MyAnimeList
3849	1925	8.80	4209	IMDb
3850	1925	8.57	5500	MyAnimeList
3851	1926	7.97	5831	IMDb
3852	1926	7.82	7886	MyAnimeList
3853	1927	8.67	5381	IMDb
3854	1927	8.57	7109	MyAnimeList
3855	1928	8.07	4001	IMDb
3856	1928	7.93	5407	MyAnimeList
3857	1929	7.91	5589	IMDb
3858	1929	7.68	6324	MyAnimeList
3859	1930	8.58	4097	IMDb
3860	1930	8.44	5541	MyAnimeList
3861	1931	8.11	6081	IMDb
3862	1931	8.00	7991	MyAnimeList
3863	1932	8.61	5791	IMDb
3864	1932	8.41	7897	MyAnimeList
3865	1933	8.76	5381	IMDb
3866	1933	8.58	7166	MyAnimeList
3867	1934	8.31	5300	IMDb
3868	1934	8.24	6428	MyAnimeList
3869	1935	7.97	5037	IMDb
3870	1935	7.85	7229	MyAnimeList
3871	1936	8.34	3816	IMDb
3872	1936	8.28	5661	MyAnimeList
3873	1937	8.53	4730	IMDb
3874	1937	8.42	6921	MyAnimeList
3875	1938	8.05	3786	IMDb
3876	1938	7.96	5023	MyAnimeList
3877	1939	7.91	6282	IMDb
3878	1939	7.66	8126	MyAnimeList
3879	1940	8.39	4169	IMDb
3880	1940	8.19	6131	MyAnimeList
3881	1941	7.91	3819	IMDb
3882	1941	7.76	4433	MyAnimeList
3883	1942	7.99	4320	IMDb
3884	1942	7.87	5131	MyAnimeList
3885	1943	8.76	4451	IMDb
3886	1943	8.61	6593	MyAnimeList
3887	1944	8.40	4520	IMDb
3888	1944	8.20	5868	MyAnimeList
3889	1945	8.26	4259	IMDb
3890	1945	8.18	5855	MyAnimeList
3891	1946	8.14	4775	IMDb
3892	1946	7.97	6716	MyAnimeList
3893	1947	8.63	6225	IMDb
3894	1947	8.48	9045	MyAnimeList
3895	1948	8.58	5869	IMDb
3896	1948	8.41	7881	MyAnimeList
3897	1949	8.41	4726	IMDb
3898	1949	8.23	5320	MyAnimeList
3899	1950	7.91	5081	IMDb
3900	1950	7.74	6185	MyAnimeList
3901	1951	8.49	6254	IMDb
3902	1951	8.37	6954	MyAnimeList
3903	1952	8.18	5804	IMDb
3904	1952	8.06	6553	MyAnimeList
3905	1953	8.23	5775	IMDb
3906	1953	8.16	7088	MyAnimeList
3907	1954	6.70	4610	IMDb
3908	1954	6.56	6537	MyAnimeList
3909	1955	8.41	4756	IMDb
3910	1955	8.24	6234	MyAnimeList
3911	1956	8.14	5331	IMDb
3912	1956	7.91	7697	MyAnimeList
3913	1957	8.72	4850	IMDb
3914	1957	8.52	5951	MyAnimeList
3915	1958	8.07	5835	IMDb
3916	1958	7.92	8729	MyAnimeList
3917	1959	8.00	4202	IMDb
3918	1959	7.88	5265	MyAnimeList
3919	1960	8.15	5423	IMDb
3920	1960	7.93	8108	MyAnimeList
3921	1961	8.53	5935	IMDb
3922	1961	8.40	8655	MyAnimeList
3923	1962	8.30	5426	IMDb
3924	1962	8.24	6175	MyAnimeList
3925	1963	8.63	5869	IMDb
3926	1963	8.53	8225	MyAnimeList
3927	1964	8.26	5419	IMDb
3928	1964	8.15	7288	MyAnimeList
3929	1965	8.25	5796	IMDb
3930	1965	8.11	8343	MyAnimeList
3931	1966	8.79	4247	IMDb
3932	1966	8.67	5721	MyAnimeList
3933	1967	7.91	4048	IMDb
3934	1967	7.86	4623	MyAnimeList
3935	1968	8.18	5773	IMDb
3936	1968	8.04	6743	MyAnimeList
3937	1969	8.06	6351	IMDb
3938	1969	7.94	9279	MyAnimeList
3939	1970	8.81	6437	IMDb
3940	1970	8.59	7749	MyAnimeList
3941	1971	8.62	4218	IMDb
3942	1971	8.38	4766	MyAnimeList
3943	1972	8.19	5571	IMDb
3944	1972	7.98	6729	MyAnimeList
3945	1973	8.04	4291	IMDb
3946	1973	7.90	4936	MyAnimeList
3947	1974	8.69	5949	IMDb
3948	1974	8.46	8842	MyAnimeList
3949	1975	8.27	5124	IMDb
3950	1975	8.20	6717	MyAnimeList
3951	1976	8.42	5702	IMDb
3952	1976	8.17	7006	MyAnimeList
3953	1977	8.57	4528	IMDb
3954	1977	8.47	5517	MyAnimeList
3955	1978	7.96	5425	IMDb
3956	1978	7.74	7398	MyAnimeList
3957	1979	8.57	4474	IMDb
3958	1979	8.50	6660	MyAnimeList
3959	1980	7.94	3955	IMDb
3960	1980	7.85	5645	MyAnimeList
3961	1981	8.06	4201	IMDb
3962	1981	7.97	5613	MyAnimeList
3963	1982	8.38	6233	IMDb
3964	1982	8.18	7633	MyAnimeList
3965	1983	8.31	4335	IMDb
3966	1983	8.16	6353	MyAnimeList
3967	1984	8.09	4900	IMDb
3968	1984	7.84	7091	MyAnimeList
3969	1985	8.36	6022	IMDb
3970	1985	8.27	7293	MyAnimeList
3971	1986	8.03	4747	IMDb
3972	1986	7.81	6452	MyAnimeList
3973	1987	8.40	6281	IMDb
3974	1987	8.20	7513	MyAnimeList
3975	1988	9.10	4424	IMDb
3976	1988	9.04	6037	MyAnimeList
3977	1989	8.51	4824	IMDb
3978	1989	8.27	5468	MyAnimeList
3979	1990	8.49	4502	IMDb
3980	1990	8.34	5866	MyAnimeList
3981	1991	8.13	4844	IMDb
3982	1991	8.06	6585	MyAnimeList
3983	1992	8.77	5265	IMDb
3984	1992	8.66	6639	MyAnimeList
3985	1993	8.64	5565	IMDb
3986	1993	8.49	7086	MyAnimeList
3987	1994	8.72	5892	IMDb
3988	1994	8.48	6998	MyAnimeList
3989	1995	8.13	4180	IMDb
3990	1995	8.03	4708	MyAnimeList
3991	1996	8.17	4715	IMDb
3992	1996	8.00	6536	MyAnimeList
3993	1997	8.83	4364	IMDb
3994	1997	8.63	6335	MyAnimeList
3995	1998	8.71	4657	IMDb
3996	1998	8.50	5770	MyAnimeList
3997	1999	8.95	7219	IMDb
3998	1999	8.75	8213	MyAnimeList
3999	2000	9.15	7585	IMDb
4000	2000	9.00	9269	MyAnimeList
4001	2001	9.53	5959	IMDb
4002	2001	9.42	6720	MyAnimeList
4003	2002	8.86	8287	IMDb
4004	2002	8.78	9157	MyAnimeList
4005	2003	9.13	6295	IMDb
4006	2003	9.04	7588	MyAnimeList
4007	2004	8.75	7510	IMDb
4008	2004	8.53	10045	MyAnimeList
4009	2005	9.59	7172	IMDb
4010	2005	9.44	8599	MyAnimeList
4011	2006	8.78	8002	IMDb
4012	2006	8.62	11972	MyAnimeList
4013	2007	9.47	6968	IMDb
4014	2007	9.39	8073	MyAnimeList
4015	2008	8.77	6192	IMDb
4016	2008	8.57	7932	MyAnimeList
4017	2009	9.37	8604	IMDb
4018	2009	9.27	11138	MyAnimeList
4019	2010	9.02	5167	IMDb
4020	2010	8.90	7151	MyAnimeList
4021	2011	9.52	7846	IMDb
4022	2011	9.30	11461	MyAnimeList
4023	2012	9.24	5516	IMDb
4024	2012	9.05	7674	MyAnimeList
4025	2013	8.70	8564	IMDb
4026	2013	8.48	11679	MyAnimeList
4027	2014	8.81	6872	IMDb
4028	2014	8.71	9596	MyAnimeList
4029	2015	9.59	6385	IMDb
4030	2015	9.39	7518	MyAnimeList
4031	2016	9.58	7368	IMDb
4032	2016	9.34	10689	MyAnimeList
4033	2017	9.32	8285	IMDb
4034	2017	9.18	12289	MyAnimeList
4035	2018	9.18	6053	IMDb
4036	2018	8.99	8808	MyAnimeList
4037	2019	9.43	6588	IMDb
4038	2019	9.18	8061	MyAnimeList
4039	2020	9.10	6950	IMDb
4040	2020	8.98	9347	MyAnimeList
4041	2021	8.39	5251	IMDb
4042	2021	8.15	7440	MyAnimeList
4043	2022	8.25	6666	IMDb
4044	2022	8.10	9160	MyAnimeList
4045	2023	8.42	4413	IMDb
4046	2023	8.18	5955	MyAnimeList
4047	2024	8.60	4835	IMDb
4048	2024	8.49	6865	MyAnimeList
4049	2025	7.99	4112	IMDb
4050	2025	7.88	5498	MyAnimeList
4051	2026	8.03	4841	IMDb
4052	2026	7.89	6603	MyAnimeList
4053	2027	7.98	4691	IMDb
4054	2027	7.86	5691	MyAnimeList
4055	2028	8.79	5829	IMDb
4056	2028	8.59	6773	MyAnimeList
4057	2029	8.06	4744	IMDb
4058	2029	7.81	5591	MyAnimeList
4059	2030	8.53	4221	IMDb
4060	2030	8.44	5442	MyAnimeList
4061	2031	8.31	6232	IMDb
4062	2031	8.13	7908	MyAnimeList
4063	2032	8.89	4269	IMDb
4064	2032	8.79	5211	MyAnimeList
4065	2033	8.27	5550	IMDb
4066	2033	8.08	6820	MyAnimeList
4067	2034	8.52	5879	IMDb
4068	2034	8.43	6785	MyAnimeList
4069	2035	8.50	4827	IMDb
4070	2035	8.43	6403	MyAnimeList
4071	2036	8.95	5501	IMDb
4072	2036	8.82	7978	MyAnimeList
4073	2037	8.77	4381	IMDb
4074	2037	8.63	5368	MyAnimeList
4075	2038	9.66	9297	IMDb
4076	2038	9.52	11817	MyAnimeList
4077	2039	9.18	8000	IMDb
4078	2039	9.12	10588	MyAnimeList
4079	2040	9.68	8045	IMDb
4080	2040	9.48	10829	MyAnimeList
4081	2041	9.06	7280	IMDb
4082	2041	8.91	8378	MyAnimeList
4083	2042	9.29	8666	IMDb
4084	2042	9.18	12150	MyAnimeList
4085	2043	9.15	7968	IMDb
4086	2043	9.10	11338	MyAnimeList
4087	2044	9.60	8214	IMDb
4088	2044	9.54	9215	MyAnimeList
4089	2045	9.56	9027	IMDb
4090	2045	9.44	10281	MyAnimeList
4091	2046	9.05	8305	IMDb
4092	2046	8.93	9337	MyAnimeList
4093	2047	9.48	9133	IMDb
4094	2047	9.28	10239	MyAnimeList
4095	2048	8.97	6858	IMDb
4096	2048	8.77	8902	MyAnimeList
4097	2049	8.99	9138	IMDb
4098	2049	8.77	11151	MyAnimeList
4099	2050	9.07	10483	IMDb
4100	2050	9.02	13564	MyAnimeList
4101	2051	9.43	6732	IMDb
4102	2051	9.38	9031	MyAnimeList
4103	2052	8.89	6655	IMDb
4104	2052	8.80	8581	MyAnimeList
4105	2053	9.56	8143	IMDb
4106	2053	9.50	9354	MyAnimeList
4107	2054	9.16	10455	IMDb
4108	2054	8.95	15020	MyAnimeList
4109	2055	9.29	9765	IMDb
4110	2055	9.10	14097	MyAnimeList
4111	2056	9.36	8094	IMDb
4112	2056	9.18	9501	MyAnimeList
4113	2057	9.55	9060	IMDb
4114	2057	9.47	12653	MyAnimeList
4115	2058	9.29	8282	IMDb
4116	2058	9.18	11321	MyAnimeList
4117	2059	9.68	8354	IMDb
4118	2059	9.50	10496	MyAnimeList
4119	2060	9.44	6700	IMDb
4120	2060	9.31	8508	MyAnimeList
4121	2061	8.81	8200	IMDb
4122	2061	8.65	9056	MyAnimeList
4123	2062	9.06	9007	IMDb
4124	2062	8.83	12140	MyAnimeList
4125	2063	8.82	10131	IMDb
4126	2063	8.58	13040	MyAnimeList
4127	2064	9.46	7427	IMDb
4128	2064	9.21	9232	MyAnimeList
4129	2065	9.58	8398	IMDb
4130	2065	9.46	11610	MyAnimeList
4131	2066	9.15	6509	IMDb
4132	2066	8.97	8076	MyAnimeList
4133	2067	9.46	7695	IMDb
4134	2067	9.27	10885	MyAnimeList
4135	2068	9.04	9511	IMDb
4136	2068	8.93	11960	MyAnimeList
4137	2069	9.64	9007	IMDb
4138	2069	9.51	11607	MyAnimeList
4139	2070	9.40	8711	IMDb
4140	2070	9.16	12283	MyAnimeList
4141	2071	9.27	6795	IMDb
4142	2071	9.16	10070	MyAnimeList
4143	2072	9.11	8888	IMDb
4144	2072	8.98	9936	MyAnimeList
4145	2073	9.58	6922	IMDb
4146	2073	9.51	7908	MyAnimeList
4147	2074	9.66	8283	IMDb
4148	2074	9.46	12362	MyAnimeList
4149	2075	9.54	9383	IMDb
4150	2075	9.44	13698	MyAnimeList
4151	2076	8.94	10068	IMDb
4152	2076	8.74	12766	MyAnimeList
4153	2077	8.84	8865	IMDb
4154	2077	8.77	12754	MyAnimeList
4155	2078	8.85	9514	IMDb
4156	2078	8.68	13664	MyAnimeList
4157	2079	9.65	7617	IMDb
4158	2079	9.46	9529	MyAnimeList
4159	2080	9.71	8701	IMDb
4160	2080	9.62	10449	MyAnimeList
4161	2081	9.19	7467	IMDb
4162	2081	9.10	8697	MyAnimeList
4163	2082	9.55	9709	IMDb
4164	2082	9.46	12940	MyAnimeList
4165	2083	9.37	9108	IMDb
4166	2083	9.28	12969	MyAnimeList
4167	2084	9.62	7782	IMDb
4168	2084	9.49	10261	MyAnimeList
4169	2085	8.85	7034	IMDb
4170	2085	8.65	10300	MyAnimeList
4171	2086	9.38	8368	IMDb
4172	2086	9.16	11113	MyAnimeList
4173	2087	9.23	7750	IMDb
4174	2087	9.06	10256	MyAnimeList
4175	2088	8.91	6528	IMDb
4176	2088	8.77	8162	MyAnimeList
4177	2089	8.85	6575	IMDb
4178	2089	8.64	8016	MyAnimeList
4179	2090	8.89	7229	IMDb
4180	2090	8.72	8908	MyAnimeList
4181	2091	8.99	10275	IMDb
4182	2091	8.76	12335	MyAnimeList
4183	2092	9.44	6531	IMDb
4184	2092	9.22	9713	MyAnimeList
4185	2093	8.85	8708	IMDb
4186	2093	8.63	12824	MyAnimeList
4187	2094	9.25	7952	IMDb
4188	2094	9.19	10965	MyAnimeList
4189	2095	8.88	8260	IMDb
4190	2095	8.65	9955	MyAnimeList
4191	2096	8.81	7690	IMDb
4192	2096	8.71	9488	MyAnimeList
4193	2097	9.88	6837	IMDb
4194	2097	9.72	9527	MyAnimeList
4195	2098	9.90	9085	IMDb
4196	2098	9.67	10849	MyAnimeList
4197	2099	8.45	7664	IMDb
4198	2099	8.22	10585	MyAnimeList
4199	2100	9.10	4752	IMDb
4200	2100	8.85	7032	MyAnimeList
4201	2101	8.94	6593	IMDb
4202	2101	8.87	8706	MyAnimeList
4203	2102	9.27	5502	IMDb
4204	2102	9.21	6130	MyAnimeList
4205	2103	8.86	6714	IMDb
4206	2103	8.72	8200	MyAnimeList
4207	2104	9.18	7738	IMDb
4208	2104	9.13	8683	MyAnimeList
4209	2105	9.11	7228	IMDb
4210	2105	8.95	10438	MyAnimeList
4211	2106	9.02	6993	IMDb
4212	2106	8.86	7838	MyAnimeList
4213	2107	9.10	6858	IMDb
4214	2107	8.96	8714	MyAnimeList
4215	2108	8.51	6037	IMDb
4216	2108	8.28	9013	MyAnimeList
4217	2109	9.11	5257	IMDb
4218	2109	8.97	5904	MyAnimeList
4219	2110	8.98	6517	IMDb
4220	2110	8.88	9117	MyAnimeList
4221	2111	9.22	14834	IMDb
4222	2111	9.06	22197	MyAnimeList
4223	2112	8.39	14350	IMDb
4224	2112	8.18	16224	MyAnimeList
4225	2113	8.50	10791	IMDb
4226	2113	8.44	13379	MyAnimeList
4227	2114	9.00	11212	IMDb
4228	2114	8.89	15051	MyAnimeList
4229	2115	8.83	10407	IMDb
4230	2115	8.76	12489	MyAnimeList
4231	2116	8.89	12866	IMDb
4232	2116	8.69	15989	MyAnimeList
4233	2117	9.24	11053	IMDb
4234	2117	9.05	16320	MyAnimeList
4235	2118	9.11	11531	IMDb
4236	2118	8.93	15114	MyAnimeList
4237	2119	8.63	14205	IMDb
4238	2119	8.48	15932	MyAnimeList
4239	2120	9.23	14256	IMDb
4240	2120	9.06	17277	MyAnimeList
4241	2121	8.57	10505	IMDb
4242	2121	8.32	12524	MyAnimeList
4243	2122	9.46	10991	IMDb
4244	2122	9.34	15679	MyAnimeList
4245	2123	8.89	16054	IMDb
4246	2123	8.70	21832	MyAnimeList
4247	2124	8.91	9922	IMDb
4248	2124	8.76	11048	MyAnimeList
4249	2125	8.74	11629	IMDb
4250	2125	8.52	13184	MyAnimeList
4251	2126	8.74	13056	IMDb
4252	2126	8.59	18867	MyAnimeList
4253	2127	8.84	9480	IMDb
4254	2127	8.75	11127	MyAnimeList
4255	2128	8.89	9530	IMDb
4256	2128	8.78	12547	MyAnimeList
4257	2129	8.81	9364	IMDb
4258	2129	8.64	13645	MyAnimeList
4259	2130	9.35	14939	IMDb
4260	2130	9.14	19964	MyAnimeList
4261	2131	9.19	11356	IMDb
4262	2131	8.97	14463	MyAnimeList
4263	2132	8.88	13812	IMDb
4264	2132	8.68	15508	MyAnimeList
4265	2133	8.58	11654	IMDb
4266	2133	8.39	15979	MyAnimeList
4267	2134	9.67	15132	IMDb
4268	2134	9.53	20111	MyAnimeList
4269	2135	9.39	12482	IMDb
4270	2135	9.31	15633	MyAnimeList
4271	2136	9.38	18319	IMDb
4272	2136	9.30	20262	MyAnimeList
4273	2137	9.43	18522	IMDb
4274	2137	9.36	22225	MyAnimeList
4275	2138	9.19	13798	IMDb
4276	2138	9.06	18575	MyAnimeList
4277	2139	9.02	16276	IMDb
4278	2139	8.81	23178	MyAnimeList
4279	2140	9.25	12157	IMDb
4280	2140	9.09	14933	MyAnimeList
4281	2141	8.93	12576	IMDb
4282	2141	8.79	16046	MyAnimeList
4283	2142	9.12	18637	IMDb
4284	2142	8.97	26794	MyAnimeList
4285	2143	8.88	11651	IMDb
4286	2143	8.64	14104	MyAnimeList
4287	2144	9.25	13618	IMDb
4288	2144	9.19	15959	MyAnimeList
4289	2145	9.40	13326	IMDb
4290	2145	9.18	15336	MyAnimeList
4291	2146	9.65	12331	IMDb
4292	2146	9.48	13808	MyAnimeList
4293	2147	9.17	11496	IMDb
4294	2147	8.98	16602	MyAnimeList
4295	2148	9.53	15226	IMDb
4296	2148	9.34	17118	MyAnimeList
4297	2149	9.65	17435	IMDb
4298	2149	9.55	23909	MyAnimeList
4299	2150	9.79	18395	IMDb
4300	2150	9.60	24653	MyAnimeList
4301	2151	9.31	15588	IMDb
4302	2151	9.17	20333	MyAnimeList
4303	2152	9.20	18114	IMDb
4304	2152	9.08	25886	MyAnimeList
4305	2153	9.37	21331	IMDb
4306	2153	9.14	24684	MyAnimeList
4307	2154	9.29	22819	IMDb
4308	2154	9.17	28826	MyAnimeList
4309	2155	9.59	19589	IMDb
4310	2155	9.35	26420	MyAnimeList
4311	2156	9.13	15253	IMDb
4312	2156	8.89	22341	MyAnimeList
4313	2157	9.00	20996	IMDb
4314	2157	8.79	27385	MyAnimeList
4315	2158	9.71	19970	IMDb
4316	2158	9.54	24715	MyAnimeList
4317	2159	9.18	23252	IMDb
4318	2159	9.12	32331	MyAnimeList
4319	2160	9.34	24952	IMDb
4320	2160	9.27	28218	MyAnimeList
4321	2161	9.86	17085	IMDb
4322	2161	9.71	22719	MyAnimeList
4323	2162	9.50	19053	IMDb
4324	2162	9.30	27417	MyAnimeList
4325	2163	9.48	15323	IMDb
4326	2163	9.34	20069	MyAnimeList
4327	2164	9.39	17538	IMDb
4328	2164	9.17	21347	MyAnimeList
4329	2165	9.21	17273	IMDb
4330	2165	9.01	21501	MyAnimeList
4331	2166	9.41	22412	IMDb
4332	2166	9.34	26814	MyAnimeList
4333	2167	9.67	23756	IMDb
4334	2167	9.55	29476	MyAnimeList
4335	2168	9.84	24106	IMDb
4336	2168	9.66	32352	MyAnimeList
4337	2169	9.78	19061	IMDb
4338	2169	9.62	27270	MyAnimeList
4339	2170	9.00	23009	IMDb
4340	2170	8.79	29061	MyAnimeList
4341	2171	9.43	18395	IMDb
4342	2171	9.33	22345	MyAnimeList
4343	2172	9.18	17741	IMDb
4344	2172	9.05	26492	MyAnimeList
4345	2173	9.42	24106	IMDb
4346	2173	9.22	35193	MyAnimeList
4347	2174	9.70	16979	IMDb
4348	2174	9.63	20465	MyAnimeList
4349	2175	9.40	27542	IMDb
4350	2175	9.20	31688	MyAnimeList
4351	2176	8.91	21782	IMDb
4352	2176	8.72	32585	MyAnimeList
4353	2177	9.00	26812	IMDb
4354	2177	8.77	39191	MyAnimeList
4355	2178	9.21	21446	IMDb
4356	2178	9.05	29698	MyAnimeList
4357	2179	8.99	27165	IMDb
4358	2179	8.76	36308	MyAnimeList
4359	2180	9.46	28282	IMDb
4360	2180	9.40	39467	MyAnimeList
4361	2181	9.21	21984	IMDb
4362	2181	9.08	28137	MyAnimeList
4363	2182	9.66	20141	IMDb
4364	2182	9.51	23239	MyAnimeList
4365	2183	9.05	25646	IMDb
4366	2183	8.82	37818	MyAnimeList
4367	2184	8.96	27144	IMDb
4368	2184	8.79	33874	MyAnimeList
4369	2185	9.49	21181	IMDb
4370	2185	9.35	27608	MyAnimeList
4371	2186	9.43	27712	IMDb
4372	2186	9.36	33779	MyAnimeList
4373	2187	9.20	23315	IMDb
4374	2187	8.97	31053	MyAnimeList
4375	2188	9.67	21728	IMDb
4376	2188	9.56	26669	MyAnimeList
4377	2189	9.05	18453	IMDb
4378	2189	8.84	25720	MyAnimeList
4379	2190	9.81	19233	IMDb
4380	2190	9.66	25580	MyAnimeList
4381	2191	9.46	17948	IMDb
4382	2191	9.35	20593	MyAnimeList
4383	2192	9.14	21869	IMDb
4384	2192	8.91	26579	MyAnimeList
4385	2193	9.74	28220	IMDb
4386	2193	9.54	41477	MyAnimeList
4387	2194	9.51	18428	IMDb
4388	2194	9.42	26453	MyAnimeList
4389	2195	9.59	17115	IMDb
4390	2195	9.36	25397	MyAnimeList
4391	2196	9.39	26028	IMDb
4392	2196	9.34	37298	MyAnimeList
4393	2197	8.90	19146	IMDb
4394	2197	8.66	25434	MyAnimeList
4395	2198	9.90	22816	IMDb
4396	2198	9.68	27789	MyAnimeList
4397	2199	9.36	24958	IMDb
4398	2199	9.14	31890	MyAnimeList
4399	2200	8.39	8029	IMDb
4400	2200	8.17	12021	MyAnimeList
4401	2201	8.67	7344	IMDb
4402	2201	8.55	8310	MyAnimeList
4403	2202	8.73	10200	IMDb
4404	2202	8.61	13288	MyAnimeList
4405	2203	8.24	9748	IMDb
4406	2203	8.09	13752	MyAnimeList
4407	2204	8.64	8271	IMDb
4408	2204	8.41	10531	MyAnimeList
4409	2205	8.86	10512	IMDb
4410	2205	8.75	15101	MyAnimeList
4411	2206	8.60	10902	IMDb
4412	2206	8.54	14759	MyAnimeList
4413	2207	7.99	7439	IMDb
4414	2207	7.86	10989	MyAnimeList
4415	2208	8.61	8040	IMDb
4416	2208	8.53	11461	MyAnimeList
4417	2209	8.67	8121	IMDb
4418	2209	8.58	11778	MyAnimeList
4419	2210	9.25	10807	IMDb
4420	2210	9.05	11901	MyAnimeList
4421	2211	8.42	9407	IMDb
4422	2211	8.33	11017	MyAnimeList
4423	2212	6.87	4912	IMDb
4424	2212	6.74	6550	MyAnimeList
4425	2213	7.08	5544	IMDb
4426	2213	6.90	6497	MyAnimeList
4427	2214	6.76	4823	IMDb
4428	2214	6.65	6241	MyAnimeList
4429	2215	7.23	5281	IMDb
4430	2215	7.11	6825	MyAnimeList
4431	2216	6.57	4481	IMDb
4432	2216	6.34	6282	MyAnimeList
4433	2217	6.75	6932	IMDb
4434	2217	6.63	9461	MyAnimeList
4435	2218	6.59	5489	IMDb
4436	2218	6.48	6287	MyAnimeList
4437	2219	7.14	6175	IMDb
4438	2219	6.94	7987	MyAnimeList
4439	2220	7.24	5559	IMDb
4440	2220	7.11	6637	MyAnimeList
4441	2221	6.75	5611	IMDb
4442	2221	6.52	7929	MyAnimeList
4443	2222	6.54	6367	IMDb
4444	2222	6.44	7812	MyAnimeList
4445	2223	6.85	5423	IMDb
4446	2223	6.72	7944	MyAnimeList
4447	2224	6.03	4561	IMDb
4448	2224	5.91	6510	MyAnimeList
4449	2225	6.07	3896	IMDb
4450	2225	5.91	4545	MyAnimeList
4451	2226	5.97	4346	IMDb
4452	2226	5.73	5846	MyAnimeList
4453	2227	6.09	4304	IMDb
4454	2227	6.04	5977	MyAnimeList
4455	2228	6.53	3228	IMDb
4456	2228	6.34	4728	MyAnimeList
4457	2229	6.50	4195	IMDb
4458	2229	6.32	5484	MyAnimeList
4459	2230	6.12	3454	IMDb
4460	2230	6.04	4539	MyAnimeList
4461	2231	6.59	3519	IMDb
4462	2231	6.38	5152	MyAnimeList
4463	2232	6.09	3490	IMDb
4464	2232	5.89	5151	MyAnimeList
4465	2233	5.81	3081	IMDb
4466	2233	5.57	3515	MyAnimeList
4467	2234	6.53	4053	IMDb
4468	2234	6.45	4947	MyAnimeList
4469	2235	6.38	4654	IMDb
4470	2235	6.28	5626	MyAnimeList
4471	2236	5.40	4186	IMDb
4472	2236	5.22	4824	MyAnimeList
4473	2237	5.98	3224	IMDb
4474	2237	5.91	3641	MyAnimeList
4475	2238	5.96	4145	IMDb
4476	2238	5.83	4583	MyAnimeList
4477	2239	6.06	3851	IMDb
4478	2239	5.98	5369	MyAnimeList
4479	2240	6.03	3083	IMDb
4480	2240	5.86	3776	MyAnimeList
4481	2241	5.58	3678	IMDb
4482	2241	5.53	4448	MyAnimeList
4483	2242	5.47	3214	IMDb
4484	2242	5.29	4141	MyAnimeList
4485	2243	5.55	2894	IMDb
4486	2243	5.31	3832	MyAnimeList
4487	2244	5.73	4417	IMDb
4488	2244	5.57	5290	MyAnimeList
4489	2245	5.30	3649	IMDb
4490	2245	5.17	4557	MyAnimeList
4491	2246	6.17	2922	IMDb
4492	2246	6.08	4354	MyAnimeList
4493	2247	6.03	3154	IMDb
4494	2247	5.91	4179	MyAnimeList
4495	2248	9.18	11007	IMDb
4496	2248	8.97	16404	MyAnimeList
4497	2249	8.67	10002	IMDb
4498	2249	8.45	12961	MyAnimeList
4499	2250	8.81	9830	IMDb
4500	2250	8.64	12674	MyAnimeList
4501	2251	9.26	12450	IMDb
4502	2251	9.16	17516	MyAnimeList
4503	2252	8.82	10878	IMDb
4504	2252	8.70	12621	MyAnimeList
4505	2253	8.88	12442	IMDb
4506	2253	8.75	13713	MyAnimeList
4507	2254	9.23	13611	IMDb
4508	2254	9.02	17942	MyAnimeList
4509	2255	8.87	12976	IMDb
4510	2255	8.76	17952	MyAnimeList
4511	2256	9.06	14249	IMDb
4512	2256	8.81	16138	MyAnimeList
4513	2257	8.68	13267	IMDb
4514	2257	8.55	18610	MyAnimeList
4515	2258	8.73	13568	IMDb
4516	2258	8.65	17299	MyAnimeList
4517	2259	9.49	9200	IMDb
4518	2259	9.36	10748	MyAnimeList
4519	2260	9.33	11961	IMDb
4520	2260	9.13	15774	MyAnimeList
4521	2261	9.34	10787	IMDb
4522	2261	9.20	13135	MyAnimeList
4523	2262	9.83	13128	IMDb
4524	2262	9.68	17670	MyAnimeList
4525	2263	8.63	11344	IMDb
4526	2263	8.55	14852	MyAnimeList
4527	2264	8.47	11149	IMDb
4528	2264	8.28	14580	MyAnimeList
4529	2265	8.52	10334	IMDb
4530	2265	8.28	15199	MyAnimeList
4531	2266	8.96	12434	IMDb
4532	2266	8.88	16285	MyAnimeList
4533	2267	9.06	7892	IMDb
4534	2267	8.93	9155	MyAnimeList
4535	2268	8.34	13105	IMDb
4536	2268	8.23	15399	MyAnimeList
4537	2269	8.93	10738	IMDb
4538	2269	8.81	12074	MyAnimeList
4539	2270	8.72	8683	IMDb
4540	2270	8.60	11493	MyAnimeList
4541	2271	8.87	11229	IMDb
4542	2271	8.63	13585	MyAnimeList
4543	2272	9.43	12519	IMDb
4544	2272	9.26	15301	MyAnimeList
4545	2273	8.37	9298	IMDb
4546	2273	8.27	12239	MyAnimeList
4547	2274	8.40	7667	IMDb
4548	2274	8.32	10674	MyAnimeList
4549	2275	8.04	8596	IMDb
4550	2275	7.97	12195	MyAnimeList
4551	2276	8.33	11114	IMDb
4552	2276	8.21	15657	MyAnimeList
4553	2277	8.34	8667	IMDb
4554	2277	8.13	12554	MyAnimeList
4555	2278	8.41	9649	IMDb
4556	2278	8.33	13637	MyAnimeList
4557	2279	8.71	7737	IMDb
4558	2279	8.50	8964	MyAnimeList
4559	2280	7.93	11657	IMDb
4560	2280	7.82	17000	MyAnimeList
4561	2281	7.83	9841	IMDb
4562	2281	7.69	13442	MyAnimeList
4563	2282	8.09	9784	IMDb
4564	2282	8.02	12954	MyAnimeList
4565	2283	8.51	9209	IMDb
4566	2283	8.37	11278	MyAnimeList
4567	2284	8.65	9936	IMDb
4568	2284	8.42	14276	MyAnimeList
4569	2285	9.08	9768	IMDb
4570	2285	8.86	13524	MyAnimeList
4571	2286	8.97	8201	IMDb
4572	2286	8.82	11609	MyAnimeList
4573	2287	8.82	8190	IMDb
4574	2287	8.68	10149	MyAnimeList
4575	2288	8.20	7408	IMDb
4576	2288	8.06	10134	MyAnimeList
4577	2289	8.86	6790	IMDb
4578	2289	8.70	10179	MyAnimeList
4579	2290	9.06	7476	IMDb
4580	2290	8.97	10459	MyAnimeList
4581	2291	8.19	7719	IMDb
4582	2291	8.03	8508	MyAnimeList
4583	2292	8.47	6303	IMDb
4584	2292	8.35	7573	MyAnimeList
4585	2293	9.05	8389	IMDb
4586	2293	8.99	10150	MyAnimeList
4587	2294	8.63	6098	IMDb
4588	2294	8.44	7325	MyAnimeList
4589	2295	8.77	9872	IMDb
4590	2295	8.56	14267	MyAnimeList
4591	2296	9.05	9978	IMDb
4592	2296	8.87	12932	MyAnimeList
4593	2297	9.01	9480	IMDb
4594	2297	8.81	13489	MyAnimeList
4595	2298	8.60	6037	IMDb
4596	2298	8.37	7010	MyAnimeList
4597	2299	9.27	10487	IMDb
4598	2299	9.19	13295	MyAnimeList
4599	2300	9.38	6812	IMDb
4600	2300	9.20	7663	MyAnimeList
4601	2301	8.67	9013	IMDb
4602	2301	8.42	10614	MyAnimeList
4603	2302	9.16	6635	IMDb
4604	2302	8.94	9549	MyAnimeList
4605	2303	8.88	9758	IMDb
4606	2303	8.65	13024	MyAnimeList
4607	2304	9.47	8888	IMDb
4608	2304	9.23	11210	MyAnimeList
4609	2305	9.37	9580	IMDb
4610	2305	9.31	13699	MyAnimeList
4611	2306	9.05	9847	IMDb
4612	2306	8.98	12578	MyAnimeList
4613	2307	8.84	7456	IMDb
4614	2307	8.69	8717	MyAnimeList
4615	2308	9.28	10338	IMDb
4616	2308	9.23	12503	MyAnimeList
4617	2309	8.91	8099	IMDb
4618	2309	8.75	11164	MyAnimeList
4619	2310	9.11	8648	IMDb
4620	2310	9.04	9826	MyAnimeList
4621	2311	9.27	7397	IMDb
4622	2311	9.10	10994	MyAnimeList
4623	2312	9.30	10117	IMDb
4624	2312	9.21	12644	MyAnimeList
4625	2313	8.66	9826	IMDb
4626	2313	8.56	14099	MyAnimeList
4627	2314	9.18	10625	IMDb
4628	2314	9.09	14899	MyAnimeList
4629	2315	8.70	6800	IMDb
4630	2315	8.51	7964	MyAnimeList
4631	2316	8.71	7983	IMDb
4632	2316	8.61	9382	MyAnimeList
4633	2317	9.41	7358	IMDb
4634	2317	9.30	10146	MyAnimeList
4635	2318	8.83	8769	IMDb
4636	2318	8.66	10869	MyAnimeList
4637	2319	9.18	8588	IMDb
4638	2319	9.00	12303	MyAnimeList
4639	2320	8.61	10324	IMDb
4640	2320	8.48	13577	MyAnimeList
4641	2321	8.78	9726	IMDb
4642	2321	8.66	13853	MyAnimeList
4643	2322	9.33	7495	IMDb
4644	2322	9.14	9754	MyAnimeList
4645	2323	9.36	10142	IMDb
4646	2323	9.29	14293	MyAnimeList
4647	2324	8.82	8669	IMDb
4648	2324	8.76	9935	MyAnimeList
4649	2325	9.20	7400	IMDb
4650	2325	9.12	9876	MyAnimeList
4651	2326	8.93	8264	IMDb
4652	2326	8.76	9202	MyAnimeList
4653	2327	9.24	9398	IMDb
4654	2327	9.02	10367	MyAnimeList
4655	2328	9.36	8069	IMDb
4656	2328	9.18	9199	MyAnimeList
4657	2329	9.82	7941	IMDb
4658	2329	9.68	9326	MyAnimeList
4659	2330	9.10	14318	IMDb
4660	2330	8.96	19048	MyAnimeList
4661	2331	9.49	11725	IMDb
4662	2331	9.27	14082	MyAnimeList
4663	2332	9.43	11337	IMDb
4664	2332	9.24	13831	MyAnimeList
4665	2333	9.90	14749	IMDb
4666	2333	9.70	21538	MyAnimeList
4667	2334	9.56	11862	IMDb
4668	2334	9.36	17574	MyAnimeList
4669	2335	9.46	9380	IMDb
4670	2335	9.31	13778	MyAnimeList
4671	2336	9.90	15305	IMDb
4672	2336	9.66	18050	MyAnimeList
4673	2337	9.90	13955	IMDb
4674	2337	9.82	17210	MyAnimeList
4675	2338	9.90	15337	IMDb
4676	2338	9.79	21568	MyAnimeList
4677	2339	9.83	12101	IMDb
4678	2339	9.75	13315	MyAnimeList
4679	2340	9.22	14784	IMDb
4680	2340	9.11	16737	MyAnimeList
4681	2341	9.30	10486	IMDb
4682	2341	9.23	12561	MyAnimeList
4683	2342	9.72	14548	IMDb
4684	2342	9.60	18780	MyAnimeList
4685	2343	9.40	12177	IMDb
4686	2343	9.21	16798	MyAnimeList
4687	2344	9.90	13427	IMDb
4688	2344	9.68	18562	MyAnimeList
4689	2345	9.80	9806	IMDb
4690	2345	9.72	13779	MyAnimeList
4691	2346	9.21	14090	IMDb
4692	2346	8.98	20119	MyAnimeList
4693	2347	9.90	11885	IMDb
4694	2347	9.77	13414	MyAnimeList
4695	2348	9.90	13883	IMDb
4696	2348	9.73	16502	MyAnimeList
4697	2349	8.55	3422	IMDb
4698	2349	8.43	4229	MyAnimeList
4699	2350	8.75	3180	IMDb
4700	2350	8.55	4661	MyAnimeList
4701	2351	8.59	2452	IMDb
4702	2351	8.50	2904	MyAnimeList
4703	2352	8.39	2762	IMDb
4704	2352	8.21	3508	MyAnimeList
4705	2353	8.25	2835	IMDb
4706	2353	8.04	3157	MyAnimeList
4707	2354	8.88	2889	IMDb
4708	2354	8.80	3966	MyAnimeList
4709	2355	8.76	2955	IMDb
4710	2355	8.69	4061	MyAnimeList
4711	2356	8.08	3568	IMDb
4712	2356	7.87	3942	MyAnimeList
4713	2357	8.28	3125	IMDb
4714	2357	8.15	4005	MyAnimeList
4715	2358	8.44	3718	IMDb
4716	2358	8.31	5236	MyAnimeList
4717	2359	8.26	2638	IMDb
4718	2359	8.08	3538	MyAnimeList
4719	2360	8.73	2933	IMDb
4720	2360	8.61	3781	MyAnimeList
4721	2361	8.29	3063	IMDb
4722	2361	8.17	4331	MyAnimeList
4723	2362	8.90	3058	IMDb
4724	2362	8.77	4189	MyAnimeList
4725	2363	8.12	2759	IMDb
4726	2363	7.88	3686	MyAnimeList
4727	2364	8.17	3491	IMDb
4728	2364	7.97	4475	MyAnimeList
4729	2365	8.03	2673	IMDb
4730	2365	7.96	3463	MyAnimeList
4731	2366	8.33	3609	IMDb
4732	2366	8.14	4334	MyAnimeList
4733	2367	8.30	2696	IMDb
4734	2367	8.09	3550	MyAnimeList
4735	2368	8.15	2789	IMDb
4736	2368	8.10	3430	MyAnimeList
4737	2369	8.58	3157	IMDb
4738	2369	8.46	3518	MyAnimeList
4739	2370	8.67	2622	IMDb
4740	2370	8.60	2983	MyAnimeList
4741	2371	8.66	3214	IMDb
4742	2371	8.52	3888	MyAnimeList
4743	2372	8.89	3301	IMDb
4744	2372	8.79	4721	MyAnimeList
4745	2373	8.76	3368	IMDb
4746	2373	8.61	4322	MyAnimeList
4747	2374	8.05	2814	IMDb
4748	2374	7.97	4194	MyAnimeList
4749	2375	8.96	3598	IMDb
4750	2375	8.83	5368	MyAnimeList
4751	2376	8.43	3668	IMDb
4752	2376	8.23	4654	MyAnimeList
4753	2377	8.30	4100	IMDb
4754	2377	8.20	5580	MyAnimeList
4755	2378	9.11	3906	IMDb
4756	2378	8.97	4478	MyAnimeList
4757	2379	8.46	2924	IMDb
4758	2379	8.35	3817	MyAnimeList
4759	2380	9.08	2895	IMDb
4760	2380	8.87	3617	MyAnimeList
4761	2381	8.72	3777	IMDb
4762	2381	8.58	5283	MyAnimeList
4763	2382	9.01	2952	IMDb
4764	2382	8.83	3961	MyAnimeList
4765	2383	9.14	3636	IMDb
4766	2383	9.04	4591	MyAnimeList
4767	2384	8.30	3186	IMDb
4768	2384	8.22	3844	MyAnimeList
4769	2385	8.84	4143	IMDb
4770	2385	8.73	4924	MyAnimeList
4771	2386	8.30	3033	IMDb
4772	2386	8.24	3685	MyAnimeList
4773	2387	8.95	3889	IMDb
4774	2387	8.78	5265	MyAnimeList
4775	2388	8.59	3143	IMDb
4776	2388	8.35	3473	MyAnimeList
4777	2389	8.60	3070	IMDb
4778	2389	8.46	3944	MyAnimeList
4779	2390	8.98	2839	IMDb
4780	2390	8.79	3887	MyAnimeList
4781	2391	8.52	2535	IMDb
4782	2391	8.30	3769	MyAnimeList
4783	2392	8.87	3437	IMDb
4784	2392	8.75	4066	MyAnimeList
4785	2393	9.21	3109	IMDb
4786	2393	9.10	3812	MyAnimeList
4787	2394	8.91	2530	IMDb
4788	2394	8.74	2951	MyAnimeList
4789	2395	8.61	3215	IMDb
4790	2395	8.36	3566	MyAnimeList
4791	2396	9.19	3428	IMDb
4792	2396	9.04	4092	MyAnimeList
4793	2397	9.15	2704	IMDb
4794	2397	8.98	3893	MyAnimeList
4795	2398	8.37	2852	IMDb
4796	2398	8.12	3788	MyAnimeList
4797	2399	8.45	2751	IMDb
4798	2399	8.24	3834	MyAnimeList
4799	2400	8.66	3176	IMDb
4800	2400	8.46	4024	MyAnimeList
4801	2401	8.84	3024	IMDb
4802	2401	8.72	3454	MyAnimeList
4803	2402	9.11	4117	IMDb
4804	2402	8.91	5052	MyAnimeList
4805	2403	8.78	3148	IMDb
4806	2403	8.56	4085	MyAnimeList
4807	2404	9.10	3888	IMDb
4808	2404	8.96	5713	MyAnimeList
4809	2405	8.83	2971	IMDb
4810	2405	8.67	3665	MyAnimeList
4811	2406	9.12	3489	IMDb
4812	2406	8.89	4372	MyAnimeList
4813	2407	9.29	5209	IMDb
4814	2407	9.16	7055	MyAnimeList
4815	2408	9.26	3417	IMDb
4816	2408	9.09	5124	MyAnimeList
4817	2409	9.24	4690	IMDb
4818	2409	9.00	5768	MyAnimeList
4819	2410	8.91	4341	IMDb
4820	2410	8.77	4933	MyAnimeList
4821	2411	9.03	4713	IMDb
4822	2411	8.80	6417	MyAnimeList
4823	2412	9.20	4972	IMDb
4824	2412	8.98	5790	MyAnimeList
4825	2413	9.03	4996	IMDb
4826	2413	8.94	7368	MyAnimeList
4827	2414	9.55	3812	IMDb
4828	2414	9.44	5557	MyAnimeList
4829	2415	8.87	4109	IMDb
4830	2415	8.77	5511	MyAnimeList
4831	2416	9.61	4829	IMDb
4832	2416	9.37	6278	MyAnimeList
4833	2417	8.78	4415	IMDb
4834	2417	8.66	6481	MyAnimeList
4835	2418	8.83	4111	IMDb
4836	2418	8.59	4533	MyAnimeList
4837	2419	8.71	4571	IMDb
4838	2419	8.49	6848	MyAnimeList
4839	2420	9.49	3270	IMDb
4840	2420	9.36	3937	MyAnimeList
4841	2421	9.35	3379	IMDb
4842	2421	9.14	4591	MyAnimeList
4843	2422	9.18	3170	IMDb
4844	2422	9.03	4407	MyAnimeList
4845	2423	9.34	3974	IMDb
4846	2423	9.13	5593	MyAnimeList
4847	2424	9.40	4657	IMDb
4848	2424	9.25	6332	MyAnimeList
4849	2425	8.08	2517	IMDb
4850	2425	8.00	3032	MyAnimeList
4851	2426	8.46	3521	IMDb
4852	2426	8.39	4111	MyAnimeList
4853	2427	8.07	2862	IMDb
4854	2427	7.84	4058	MyAnimeList
4855	2428	7.88	2474	IMDb
4856	2428	7.70	2794	MyAnimeList
4857	2429	8.53	3104	IMDb
4858	2429	8.43	3737	MyAnimeList
4859	2430	7.96	3029	IMDb
4860	2430	7.75	4179	MyAnimeList
4861	2431	8.21	3268	IMDb
4862	2431	8.01	3788	MyAnimeList
4863	2432	7.95	2672	IMDb
4864	2432	7.83	3326	MyAnimeList
4865	2433	7.95	3826	IMDb
4866	2433	7.87	5178	MyAnimeList
4867	2434	8.13	3021	IMDb
4868	2434	8.02	4221	MyAnimeList
4869	2435	8.33	2553	IMDb
4870	2435	8.22	3200	MyAnimeList
4871	2436	8.28	2364	IMDb
4872	2436	8.19	2886	MyAnimeList
4873	2437	8.23	2733	IMDb
4874	2437	8.04	3821	MyAnimeList
4875	2438	8.62	2967	IMDb
4876	2438	8.45	3465	MyAnimeList
4877	2439	8.00	2568	IMDb
4878	2439	7.78	3147	MyAnimeList
4879	2440	8.03	3700	IMDb
4880	2440	7.88	4320	MyAnimeList
4881	2441	8.17	2599	IMDb
4882	2441	7.94	2873	MyAnimeList
4883	2442	8.57	2866	IMDb
4884	2442	8.46	3409	MyAnimeList
4885	2443	7.94	3560	IMDb
4886	2443	7.73	4841	MyAnimeList
4887	2444	8.02	3052	IMDb
4888	2444	7.79	4463	MyAnimeList
4889	2445	8.47	3668	IMDb
4890	2445	8.26	4803	MyAnimeList
4891	2446	7.89	2643	IMDb
4892	2446	7.71	3328	MyAnimeList
4893	2447	7.77	2845	IMDb
4894	2447	7.71	3759	MyAnimeList
4895	2448	8.56	3502	IMDb
4896	2448	8.34	5211	MyAnimeList
4897	2449	8.11	3223	IMDb
4898	2449	8.01	3875	MyAnimeList
4899	2450	9.28	5071	IMDb
4900	2450	9.10	6075	MyAnimeList
4901	2451	9.23	4518	IMDb
4902	2451	9.17	6070	MyAnimeList
4903	2452	9.10	3656	IMDb
4904	2452	9.01	5236	MyAnimeList
4905	2453	8.64	5575	IMDb
4906	2453	8.49	6268	MyAnimeList
4907	2454	8.79	4825	IMDb
4908	2454	8.62	6203	MyAnimeList
4909	2455	9.08	5288	IMDb
4910	2455	8.97	7157	MyAnimeList
4911	2456	8.76	3715	IMDb
4912	2456	8.69	4379	MyAnimeList
4913	2457	9.09	3948	IMDb
4914	2457	8.94	5241	MyAnimeList
4915	2458	9.13	5476	IMDb
4916	2458	9.06	7965	MyAnimeList
4917	2459	9.31	3900	IMDb
4918	2459	9.10	5248	MyAnimeList
4919	2460	9.01	3441	IMDb
4920	2460	8.81	4612	MyAnimeList
4921	2461	9.04	3857	IMDb
4922	2461	8.89	5036	MyAnimeList
4923	2462	9.47	4148	IMDb
4924	2462	9.25	4975	MyAnimeList
4925	2463	8.84	4767	IMDb
4926	2463	8.73	6082	MyAnimeList
4927	2464	9.50	5676	IMDb
4928	2464	9.35	6968	MyAnimeList
4929	2465	9.50	4552	IMDb
4930	2465	9.42	5126	MyAnimeList
4931	2466	8.99	4160	IMDb
4932	2466	8.75	5313	MyAnimeList
4933	2467	9.18	4713	IMDb
4934	2467	9.09	6652	MyAnimeList
4935	2468	9.30	3944	IMDb
4936	2468	9.15	4843	MyAnimeList
4937	2469	9.08	3683	IMDb
4938	2469	8.97	4949	MyAnimeList
4939	2470	9.12	3805	IMDb
4940	2470	9.04	5351	MyAnimeList
4941	2471	9.32	5455	IMDb
4942	2471	9.15	6343	MyAnimeList
4943	2472	9.48	5760	IMDb
4944	2472	9.30	8153	MyAnimeList
4945	2473	9.31	4077	IMDb
4946	2473	9.07	5254	MyAnimeList
4947	2474	9.38	4158	IMDb
4948	2474	9.30	5128	MyAnimeList
4949	2475	8.91	5202	IMDb
4950	2475	8.77	6607	MyAnimeList
4951	2476	8.95	4426	IMDb
4952	2476	8.75	5583	MyAnimeList
4953	2477	9.49	4276	IMDb
4954	2477	9.28	6371	MyAnimeList
4955	2478	9.30	3486	IMDb
4956	2478	9.11	4125	MyAnimeList
4957	2479	9.25	4137	IMDb
4958	2479	9.13	5083	MyAnimeList
4959	2480	9.32	4210	IMDb
4960	2480	9.16	4966	MyAnimeList
4961	2481	8.78	4629	IMDb
4962	2481	8.56	5289	MyAnimeList
4963	2482	8.81	4209	IMDb
4964	2482	8.66	5844	MyAnimeList
4965	2483	9.02	5736	IMDb
4966	2483	8.96	7822	MyAnimeList
4967	2484	9.23	5589	IMDb
4968	2484	9.08	6774	MyAnimeList
4969	2485	9.15	4326	IMDb
4970	2485	9.08	5865	MyAnimeList
4971	2486	8.84	4313	IMDb
4972	2486	8.61	4935	MyAnimeList
4973	2487	8.71	5213	IMDb
4974	2487	8.60	7350	MyAnimeList
4975	2488	8.97	3798	IMDb
4976	2488	8.89	4631	MyAnimeList
4977	2489	9.15	3648	IMDb
4978	2489	9.05	4848	MyAnimeList
4979	2490	9.68	4056	IMDb
4980	2490	9.52	4934	MyAnimeList
4981	2491	8.20	4286	IMDb
4982	2491	8.14	6061	MyAnimeList
4983	2492	8.85	3404	IMDb
4984	2492	8.63	4976	MyAnimeList
4985	2493	8.60	4502	IMDb
4986	2493	8.51	5795	MyAnimeList
4987	2494	8.61	3441	IMDb
4988	2494	8.42	4754	MyAnimeList
4989	2495	8.42	4239	IMDb
4990	2495	8.37	4864	MyAnimeList
4991	2496	8.57	3562	IMDb
4992	2496	8.42	3986	MyAnimeList
4993	2497	8.68	4557	IMDb
4994	2497	8.53	5042	MyAnimeList
4995	2498	8.59	2861	IMDb
4996	2498	8.44	4060	MyAnimeList
4997	2499	8.92	3747	IMDb
4998	2499	8.76	5072	MyAnimeList
4999	2500	8.87	3888	IMDb
5000	2500	8.63	5490	MyAnimeList
5001	2501	8.68	4337	IMDb
5002	2501	8.46	4922	MyAnimeList
5003	2502	9.05	3974	IMDb
5004	2502	8.80	5566	MyAnimeList
5005	2503	8.90	3629	IMDb
5006	2503	8.79	4646	MyAnimeList
5007	2504	9.01	4222	IMDb
5008	2504	8.83	4767	MyAnimeList
5009	2505	8.79	3454	IMDb
5010	2505	8.63	4756	MyAnimeList
5011	2506	8.95	3632	IMDb
5012	2506	8.90	4830	MyAnimeList
5013	2507	8.19	4394	IMDb
5014	2507	8.14	5229	MyAnimeList
5015	2508	8.58	3298	IMDb
5016	2508	8.49	4517	MyAnimeList
5017	2509	8.49	3681	IMDb
5018	2509	8.31	5182	MyAnimeList
5019	2510	8.72	3482	IMDb
5020	2510	8.49	5038	MyAnimeList
5021	2511	8.32	4288	IMDb
5022	2511	8.23	5028	MyAnimeList
5023	2512	8.20	3958	IMDb
5024	2512	7.98	5587	MyAnimeList
5025	2513	8.69	4637	IMDb
5026	2513	8.57	5685	MyAnimeList
5027	2514	8.40	3201	IMDb
5028	2514	8.29	4064	MyAnimeList
5029	2515	8.43	4602	IMDb
5030	2515	8.34	5716	MyAnimeList
5031	2516	8.31	4530	IMDb
5032	2516	8.17	6494	MyAnimeList
5033	2517	8.91	3654	IMDb
5034	2517	8.71	5100	MyAnimeList
5035	2518	8.92	3660	IMDb
5036	2518	8.79	4327	MyAnimeList
5037	2519	8.14	3868	IMDb
5038	2519	8.07	4525	MyAnimeList
5039	2520	8.64	3715	IMDb
5040	2520	8.57	5210	MyAnimeList
5041	2521	7.89	3313	IMDb
5042	2521	7.72	4637	MyAnimeList
5043	2522	8.08	2805	IMDb
5044	2522	7.83	3982	MyAnimeList
5045	2523	8.12	2915	IMDb
5046	2523	8.05	3739	MyAnimeList
5047	2524	7.79	3849	IMDb
5048	2524	7.66	5554	MyAnimeList
5049	2525	8.11	4092	IMDb
5050	2525	7.89	5211	MyAnimeList
5051	2526	8.58	2992	IMDb
5052	2526	8.33	3392	MyAnimeList
5053	2527	8.38	3144	IMDb
5054	2527	8.24	4654	MyAnimeList
5055	2528	8.04	3583	IMDb
5056	2528	7.93	4143	MyAnimeList
5057	2529	8.01	3442	IMDb
5058	2529	7.93	4000	MyAnimeList
5059	2530	8.43	3779	IMDb
5060	2530	8.37	5369	MyAnimeList
5061	2531	8.59	3606	IMDb
5062	2531	8.47	4565	MyAnimeList
5063	2532	7.93	2773	IMDb
5064	2532	7.69	4121	MyAnimeList
5065	2533	8.48	3861	IMDb
5066	2533	8.39	5604	MyAnimeList
5067	2534	7.88	2756	IMDb
5068	2534	7.73	3369	MyAnimeList
5069	2535	8.75	4029	IMDb
5070	2535	8.65	4949	MyAnimeList
5071	2536	8.90	3045	IMDb
5072	2536	8.67	3391	MyAnimeList
5073	2537	9.00	12243	IMDb
5074	2537	8.94	15313	MyAnimeList
5075	2538	8.74	10235	IMDb
5076	2538	8.66	11319	MyAnimeList
5077	2539	9.02	7996	IMDb
5078	2539	8.77	9155	MyAnimeList
5079	2540	8.63	12604	IMDb
5080	2540	8.41	16570	MyAnimeList
5081	2541	8.31	10638	IMDb
5082	2541	8.13	13027	MyAnimeList
5083	2542	8.62	12187	IMDb
5084	2542	8.54	16605	MyAnimeList
5085	2543	8.52	10692	IMDb
5086	2543	8.33	13804	MyAnimeList
5087	2544	8.88	11924	IMDb
5088	2544	8.79	14162	MyAnimeList
5089	2545	8.30	12391	IMDb
5090	2545	8.20	14037	MyAnimeList
5091	2546	8.27	9607	IMDb
5092	2546	8.04	10972	MyAnimeList
5093	2547	8.39	8474	IMDb
5094	2547	8.21	10435	MyAnimeList
5095	2548	9.10	10975	IMDb
5096	2548	8.95	14606	MyAnimeList
5097	2549	9.01	11448	IMDb
5098	2549	8.93	14525	MyAnimeList
5099	2550	8.80	10515	IMDb
5100	2550	8.56	11710	MyAnimeList
5101	2551	9.03	9510	IMDb
5102	2551	8.97	11213	MyAnimeList
5103	2552	8.35	8259	IMDb
5104	2552	8.29	11710	MyAnimeList
5105	2553	8.33	9187	IMDb
5106	2553	8.17	11883	MyAnimeList
5107	2554	8.50	10770	IMDb
5108	2554	8.29	14333	MyAnimeList
5109	2555	8.60	8630	IMDb
5110	2555	8.43	11377	MyAnimeList
5111	2556	8.29	8964	IMDb
5112	2556	8.09	13173	MyAnimeList
5113	2557	8.50	12134	IMDb
5114	2557	8.40	17264	MyAnimeList
5115	2558	8.64	10357	IMDb
5116	2558	8.46	14160	MyAnimeList
5117	2559	8.88	10203	IMDb
5118	2559	8.82	12714	MyAnimeList
5119	2560	9.16	12507	IMDb
5120	2560	9.08	14893	MyAnimeList
5121	2561	9.21	12744	IMDb
5122	2561	9.05	15525	MyAnimeList
5123	2562	9.60	14339	IMDb
5124	2562	9.46	21418	MyAnimeList
5125	2563	8.86	18897	IMDb
5126	2563	8.71	23791	MyAnimeList
5127	2564	9.66	19968	IMDb
5128	2564	9.57	28674	MyAnimeList
5129	2565	8.99	11976	IMDb
5130	2565	8.79	14869	MyAnimeList
5131	2566	9.34	13075	IMDb
5132	2566	9.12	17128	MyAnimeList
5133	2567	9.53	14792	IMDb
5134	2567	9.43	21875	MyAnimeList
5135	2568	9.28	14888	IMDb
5136	2568	9.21	17363	MyAnimeList
5137	2569	9.38	16872	IMDb
5138	2569	9.16	23628	MyAnimeList
5139	2570	8.92	19509	IMDb
5140	2570	8.75	28157	MyAnimeList
5141	2571	9.04	19646	IMDb
5142	2571	8.80	23940	MyAnimeList
5143	2572	9.63	19752	IMDb
5144	2572	9.40	25424	MyAnimeList
5145	2573	8.91	19476	IMDb
5146	2573	8.86	23381	MyAnimeList
5147	2574	9.30	14376	IMDb
5148	2574	9.07	19339	MyAnimeList
5149	2575	9.68	12322	IMDb
5150	2575	9.55	14262	MyAnimeList
5151	2576	9.55	18063	IMDb
5152	2576	9.34	26739	MyAnimeList
5153	2577	9.01	18240	IMDb
5154	2577	8.83	22916	MyAnimeList
5155	2578	8.96	18631	IMDb
5156	2578	8.90	27673	MyAnimeList
5157	2579	9.04	19106	IMDb
5158	2579	8.97	26669	MyAnimeList
5159	2580	9.67	13076	IMDb
5160	2580	9.53	17899	MyAnimeList
5161	2581	9.49	11927	IMDb
5162	2581	9.42	14604	MyAnimeList
5163	2582	9.26	16956	IMDb
5164	2582	9.12	23130	MyAnimeList
5165	2583	9.44	12856	IMDb
5166	2583	9.24	16478	MyAnimeList
5167	2584	6.95	1873	IMDb
5168	2584	6.72	2316	MyAnimeList
5169	2585	7.14	1880	IMDb
5170	2585	7.01	2738	MyAnimeList
5171	2586	6.99	1479	IMDb
5172	2586	6.82	2145	MyAnimeList
5173	2587	7.53	1731	IMDb
5174	2587	7.33	2059	MyAnimeList
5175	2588	6.98	1888	IMDb
5176	2588	6.81	2529	MyAnimeList
5177	2589	7.22	1789	IMDb
5178	2589	7.04	2566	MyAnimeList
5179	2590	7.79	1444	IMDb
5180	2590	7.61	2088	MyAnimeList
5181	2591	7.14	1677	IMDb
5182	2591	7.03	2013	MyAnimeList
5183	2592	7.36	1443	IMDb
5184	2592	7.14	2154	MyAnimeList
5185	2593	6.96	1197	IMDb
5186	2593	6.75	1432	MyAnimeList
5187	2594	7.35	1575	IMDb
5188	2594	7.17	1797	MyAnimeList
5189	2595	7.61	1665	IMDb
5190	2595	7.45	2389	MyAnimeList
5191	2596	7.23	1519	IMDb
5192	2596	6.99	1903	MyAnimeList
5193	2597	7.45	1574	IMDb
5194	2597	7.24	2332	MyAnimeList
5195	2598	7.42	1210	IMDb
5196	2598	7.22	1505	MyAnimeList
5197	2599	7.51	1815	IMDb
5198	2599	7.38	2282	MyAnimeList
5199	2600	7.58	1387	IMDb
5200	2600	7.37	1998	MyAnimeList
5201	2601	7.42	1522	IMDb
5202	2601	7.18	2169	MyAnimeList
5203	2602	7.47	1718	IMDb
5204	2602	7.29	1907	MyAnimeList
5205	2603	7.41	1138	IMDb
5206	2603	7.17	1296	MyAnimeList
5207	2604	7.75	1737	IMDb
5208	2604	7.55	2500	MyAnimeList
5209	2605	7.12	1750	IMDb
5210	2605	7.00	2606	MyAnimeList
5211	2606	7.49	1463	IMDb
5212	2606	7.43	1877	MyAnimeList
5213	2607	8.19	1322	IMDb
5214	2607	7.98	1564	MyAnimeList
5215	2608	8.10	1926	IMDb
5216	2608	7.99	2427	MyAnimeList
5217	2609	7.71	2184	IMDb
5218	2609	7.49	3150	MyAnimeList
5219	2610	7.69	1993	IMDb
5220	2610	7.49	2858	MyAnimeList
5221	2611	7.59	2197	IMDb
5222	2611	7.52	3051	MyAnimeList
5223	2612	7.98	1701	IMDb
5224	2612	7.83	1997	MyAnimeList
5225	2613	7.74	1654	IMDb
5226	2613	7.55	2051	MyAnimeList
5227	2614	8.14	2262	IMDb
5228	2614	7.94	3356	MyAnimeList
5229	2615	7.68	1507	IMDb
5230	2615	7.51	2205	MyAnimeList
5231	2616	8.04	1939	IMDb
5232	2616	7.84	2550	MyAnimeList
5233	2617	7.75	2069	IMDb
5234	2617	7.66	2350	MyAnimeList
5235	2618	7.94	2244	IMDb
5236	2618	7.81	2704	MyAnimeList
5237	2619	8.05	1912	IMDb
5238	2619	7.92	2807	MyAnimeList
5239	2620	7.48	2320	IMDb
5240	2620	7.27	3375	MyAnimeList
5241	2621	7.66	1948	IMDb
5242	2621	7.59	2921	MyAnimeList
5243	2622	7.80	1439	IMDb
5244	2622	7.64	1967	MyAnimeList
5245	2623	7.64	1875	IMDb
5246	2623	7.42	2799	MyAnimeList
5247	2624	7.61	1617	IMDb
5248	2624	7.43	1918	MyAnimeList
5249	2625	7.39	1634	IMDb
5250	2625	7.34	2197	MyAnimeList
5251	2626	8.17	1798	IMDb
5252	2626	8.01	2386	MyAnimeList
5253	2627	7.77	2216	IMDb
5254	2627	7.60	2993	MyAnimeList
5255	2628	8.22	2342	IMDb
5256	2628	8.02	3238	MyAnimeList
5257	2629	8.30	2173	IMDb
5258	2629	8.20	2712	MyAnimeList
5259	2630	8.61	2301	IMDb
5260	2630	8.50	2859	MyAnimeList
5261	2631	8.66	1529	IMDb
5262	2631	8.44	2285	MyAnimeList
5263	2632	7.89	1915	IMDb
5264	2632	7.64	2707	MyAnimeList
5265	2633	7.83	2139	IMDb
5266	2633	7.62	2869	MyAnimeList
5267	2634	8.05	2540	IMDb
5268	2634	7.89	3794	MyAnimeList
5269	2635	7.92	1824	IMDb
5270	2635	7.75	2369	MyAnimeList
5271	2636	8.28	1967	IMDb
5272	2636	8.12	2603	MyAnimeList
5273	2637	6.20	2180	IMDb
5274	2637	5.98	2526	MyAnimeList
5275	2638	7.44	2629	IMDb
5276	2638	7.28	3888	MyAnimeList
5277	2639	8.05	2353	IMDb
5278	2639	7.86	3475	MyAnimeList
5279	2640	7.58	2307	IMDb
5280	2640	7.42	3160	MyAnimeList
5281	2641	7.92	2819	IMDb
5282	2641	7.68	3263	MyAnimeList
5283	2642	8.02	2140	IMDb
5284	2642	7.97	2875	MyAnimeList
5285	2643	7.72	1904	IMDb
5286	2643	7.47	2561	MyAnimeList
5287	2644	8.07	2646	IMDb
5288	2644	7.97	3547	MyAnimeList
5289	2645	7.55	1979	IMDb
5290	2645	7.37	2568	MyAnimeList
5291	2646	7.46	2904	IMDb
5292	2646	7.30	4296	MyAnimeList
5293	2647	7.76	2602	IMDb
5294	2647	7.68	3219	MyAnimeList
5295	2648	7.71	2615	IMDb
5296	2648	7.48	3399	MyAnimeList
5297	2649	7.76	2034	IMDb
5298	2649	7.51	2752	MyAnimeList
5299	2650	8.09	2393	IMDb
5300	2650	8.04	3212	MyAnimeList
5301	2651	7.44	2211	IMDb
5302	2651	7.36	3284	MyAnimeList
5303	2652	7.38	2225	IMDb
5304	2652	7.32	3253	MyAnimeList
5305	2653	8.19	2916	IMDb
5306	2653	8.10	3931	MyAnimeList
5307	2654	7.59	2177	IMDb
5308	2654	7.37	3189	MyAnimeList
5309	2655	7.92	2838	IMDb
5310	2655	7.73	4120	MyAnimeList
5311	2656	7.52	2750	IMDb
5312	2656	7.46	3067	MyAnimeList
5313	2657	8.28	2898	IMDb
5314	2657	8.07	3549	MyAnimeList
5315	2658	7.71	1978	IMDb
5316	2658	7.56	2888	MyAnimeList
5317	2659	7.95	2966	IMDb
5318	2659	7.72	4375	MyAnimeList
5319	2660	7.90	2230	IMDb
5320	2660	7.76	2556	MyAnimeList
5321	2661	7.70	2202	IMDb
5322	2661	7.60	3142	MyAnimeList
5323	2662	7.76	2193	IMDb
5324	2662	7.53	3220	MyAnimeList
5325	2663	8.24	2616	IMDb
5326	2663	8.02	2980	MyAnimeList
5327	2664	8.00	2147	IMDb
5328	2664	7.84	2855	MyAnimeList
5329	2665	7.75	2421	IMDb
5330	2665	7.66	2973	MyAnimeList
5331	2666	7.57	2902	IMDb
5332	2666	7.43	3697	MyAnimeList
5333	2667	7.40	1886	IMDb
5334	2667	7.24	2534	MyAnimeList
5335	2668	8.31	2692	IMDb
5336	2668	8.11	3713	MyAnimeList
5337	2669	7.42	2905	IMDb
5338	2669	7.31	3878	MyAnimeList
5339	2670	7.89	2535	IMDb
5340	2670	7.69	3330	MyAnimeList
5341	2671	6.20	2126	IMDb
5342	2671	6.11	3158	MyAnimeList
5343	2672	6.20	2758	IMDb
5344	2672	5.98	3848	MyAnimeList
5345	2673	7.55	2208	IMDb
5346	2673	7.36	3233	MyAnimeList
5347	2674	8.27	2839	IMDb
5348	2674	8.08	3205	MyAnimeList
5349	2675	7.57	2534	IMDb
5350	2675	7.52	3722	MyAnimeList
5351	2676	8.03	2878	IMDb
5352	2676	7.98	3442	MyAnimeList
5353	2677	8.16	2951	IMDb
5354	2677	7.91	4221	MyAnimeList
5355	2678	8.17	1814	IMDb
5356	2678	8.09	2174	MyAnimeList
5357	2679	8.21	2271	IMDb
5358	2679	8.05	3282	MyAnimeList
5359	2680	7.57	2823	IMDb
5360	2680	7.37	3413	MyAnimeList
5361	2681	8.15	2260	IMDb
5362	2681	8.04	3300	MyAnimeList
5363	2682	8.22	2486	IMDb
5364	2682	8.04	3127	MyAnimeList
5365	2683	8.30	3028	IMDb
5366	2683	8.21	4103	MyAnimeList
5367	2684	8.73	2778	IMDb
5368	2684	8.64	3419	MyAnimeList
5369	2685	8.12	3053	IMDb
5370	2685	7.88	3844	MyAnimeList
5371	2686	8.15	2895	IMDb
5372	2686	8.08	3322	MyAnimeList
5373	2687	8.71	3438	IMDb
5374	2687	8.55	4466	MyAnimeList
5375	2688	8.82	2750	IMDb
5376	2688	8.75	3276	MyAnimeList
5377	2689	8.05	3170	IMDb
5378	2689	7.84	3793	MyAnimeList
5379	2690	8.29	2284	IMDb
5380	2690	8.12	2549	MyAnimeList
5381	2691	8.60	2350	IMDb
5382	2691	8.51	2883	MyAnimeList
5383	2692	8.77	2568	IMDb
5384	2692	8.53	3771	MyAnimeList
5385	2693	8.07	3001	IMDb
5386	2693	7.94	3484	MyAnimeList
5387	2694	7.94	2343	IMDb
5388	2694	7.85	3193	MyAnimeList
5389	2695	8.70	2179	IMDb
5390	2695	8.60	2857	MyAnimeList
5391	2696	8.01	3458	IMDb
5392	2696	7.95	4750	MyAnimeList
5393	2697	8.38	2964	IMDb
5394	2697	8.30	4366	MyAnimeList
5395	2698	8.01	2228	IMDb
5396	2698	7.91	2790	MyAnimeList
5397	2699	8.64	3179	IMDb
5398	2699	8.57	3782	MyAnimeList
5399	2700	8.41	2185	IMDb
5400	2700	8.23	3199	MyAnimeList
5401	2701	8.49	2483	IMDb
5402	2701	8.32	3177	MyAnimeList
5403	2702	8.52	2956	IMDb
5404	2702	8.40	4419	MyAnimeList
5405	2703	8.74	2298	IMDb
5406	2703	8.58	2858	MyAnimeList
5407	2704	8.48	2329	IMDb
5408	2704	8.24	3492	MyAnimeList
5409	2705	8.23	2109	IMDb
5410	2705	8.02	2441	MyAnimeList
5411	2706	8.55	2854	IMDb
5412	2706	8.45	3598	MyAnimeList
5413	2707	8.21	3426	IMDb
5414	2707	8.08	4341	MyAnimeList
5415	2708	8.30	2635	IMDb
5416	2708	8.18	3242	MyAnimeList
5417	2709	8.56	2374	IMDb
5418	2709	8.47	2792	MyAnimeList
5419	2710	8.70	3022	IMDb
5420	2710	8.53	4412	MyAnimeList
5421	2711	8.60	2663	IMDb
5422	2711	8.42	3156	MyAnimeList
5423	2712	7.98	3012	IMDb
5424	2712	7.87	4316	MyAnimeList
5425	2713	8.47	2152	IMDb
5426	2713	8.38	2842	MyAnimeList
5427	2714	8.24	2820	IMDb
5428	2714	8.15	3601	MyAnimeList
5429	2715	8.24	3033	IMDb
5430	2715	8.14	4241	MyAnimeList
5431	2716	8.03	2654	IMDb
5432	2716	7.82	3129	MyAnimeList
5433	2717	8.32	3321	IMDb
5434	2717	8.24	4890	MyAnimeList
5435	2718	8.76	2955	IMDb
5436	2718	8.56	4285	MyAnimeList
5437	2719	8.62	2202	IMDb
5438	2719	8.57	3181	MyAnimeList
5439	2720	6.70	3299	IMDb
5440	2720	6.59	4818	MyAnimeList
5441	2721	8.02	2384	IMDb
5442	2721	7.80	2968	MyAnimeList
5443	2722	8.43	3264	IMDb
5444	2722	8.28	4509	MyAnimeList
5445	2723	7.98	2883	IMDb
5446	2723	7.75	3346	MyAnimeList
5447	2724	8.38	2964	IMDb
5448	2724	8.30	3915	MyAnimeList
5449	2725	8.80	3066	IMDb
5450	2725	8.57	4569	MyAnimeList
5451	2726	8.02	2716	IMDb
5452	2726	7.82	3134	MyAnimeList
5453	2727	8.62	2323	IMDb
5454	2727	8.57	3194	MyAnimeList
5455	2728	9.14	2916	IMDb
5456	2728	9.05	4250	MyAnimeList
5457	2729	6.89	1980	IMDb
5458	2729	6.73	2879	MyAnimeList
5459	2730	6.91	1931	IMDb
5460	2730	6.85	2228	MyAnimeList
5461	2731	6.26	1524	IMDb
5462	2731	6.18	2281	MyAnimeList
5463	2732	6.72	1751	IMDb
5464	2732	6.48	2150	MyAnimeList
5465	2733	6.65	1982	IMDb
5466	2733	6.58	2658	MyAnimeList
5467	2734	6.73	1213	IMDb
5468	2734	6.50	1536	MyAnimeList
5469	2735	6.14	1902	IMDb
5470	2735	6.05	2305	MyAnimeList
5471	2736	6.47	1955	IMDb
5472	2736	6.32	2858	MyAnimeList
5473	2737	6.03	1397	IMDb
5474	2737	5.92	1787	MyAnimeList
5475	2738	6.39	1233	IMDb
5476	2738	6.19	1731	MyAnimeList
5477	2739	6.41	1266	IMDb
5478	2739	6.25	1458	MyAnimeList
5479	2740	6.90	1714	IMDb
5480	2740	6.70	1898	MyAnimeList
5481	2741	6.34	1946	IMDb
5482	2741	6.21	2168	MyAnimeList
5483	2742	6.61	1774	IMDb
5484	2742	6.49	2521	MyAnimeList
5485	2743	6.78	1846	IMDb
5486	2743	6.65	2283	MyAnimeList
5487	2744	6.87	1793	IMDb
5488	2744	6.71	2322	MyAnimeList
5489	2745	6.23	1953	IMDb
5490	2745	6.00	2214	MyAnimeList
5491	2746	6.61	1462	IMDb
5492	2746	6.46	1674	MyAnimeList
5493	2747	6.74	1865	IMDb
5494	2747	6.67	2107	MyAnimeList
5495	2748	6.33	1327	IMDb
5496	2748	6.12	1873	MyAnimeList
5497	2749	6.79	1207	IMDb
5498	2749	6.74	1717	MyAnimeList
5499	2750	6.80	1709	IMDb
5500	2750	6.72	2307	MyAnimeList
5501	2751	6.80	1580	IMDb
5502	2751	6.58	2234	MyAnimeList
5503	2752	6.08	1300	IMDb
5504	2752	5.89	1533	MyAnimeList
5505	2753	8.78	2364	IMDb
5506	2753	8.71	3500	MyAnimeList
5507	2754	8.08	3459	IMDb
5508	2754	7.98	3874	MyAnimeList
5509	2755	8.15	2733	IMDb
5510	2755	7.99	3526	MyAnimeList
5511	2756	8.27	3761	IMDb
5512	2756	8.10	4417	MyAnimeList
5513	2757	8.35	3281	IMDb
5514	2757	8.13	3689	MyAnimeList
5515	2758	8.25	2249	IMDb
5516	2758	8.16	2651	MyAnimeList
5517	2759	8.22	3074	IMDb
5518	2759	7.98	4242	MyAnimeList
5519	2760	8.74	2356	IMDb
5520	2760	8.65	2894	MyAnimeList
5521	2761	9.01	2490	IMDb
5522	2761	8.83	3328	MyAnimeList
5523	2762	8.65	3020	IMDb
5524	2762	8.54	3837	MyAnimeList
5525	2763	8.86	3372	IMDb
5526	2763	8.70	4592	MyAnimeList
5527	2764	8.99	2627	IMDb
5528	2764	8.79	2957	MyAnimeList
5529	2765	8.14	2770	IMDb
5530	2765	7.94	3733	MyAnimeList
5531	2766	8.85	2363	IMDb
5532	2766	8.65	3276	MyAnimeList
5533	2767	8.09	3386	IMDb
5534	2767	8.02	4521	MyAnimeList
5535	2768	8.94	2796	IMDb
5536	2768	8.75	3834	MyAnimeList
5537	2769	8.14	2644	IMDb
5538	2769	7.92	3385	MyAnimeList
5539	2770	8.78	2979	IMDb
5540	2770	8.63	4186	MyAnimeList
5541	2771	8.37	3778	IMDb
5542	2771	8.28	5043	MyAnimeList
5543	2772	8.12	2783	IMDb
5544	2772	7.98	3575	MyAnimeList
5545	2773	8.95	3543	IMDb
5546	2773	8.71	4554	MyAnimeList
5547	2774	9.31	2936	IMDb
5548	2774	9.23	4111	MyAnimeList
5549	2775	8.85	2277	IMDb
5550	2775	8.77	2793	MyAnimeList
5551	2776	7.61	2065	IMDb
5552	2776	7.48	2283	MyAnimeList
5553	2777	7.42	2095	IMDb
5554	2777	7.34	2801	MyAnimeList
5555	2778	6.85	1533	IMDb
5556	2778	6.72	1778	MyAnimeList
5557	2779	7.00	1461	IMDb
5558	2779	6.87	1784	MyAnimeList
5559	2780	7.58	1983	IMDb
5560	2780	7.48	2567	MyAnimeList
5561	2781	7.36	1868	IMDb
5562	2781	7.12	2174	MyAnimeList
5563	2782	7.59	1499	IMDb
5564	2782	7.35	1689	MyAnimeList
5565	2783	6.98	1911	IMDb
5566	2783	6.87	2281	MyAnimeList
5567	2784	7.57	2235	IMDb
5568	2784	7.44	2470	MyAnimeList
5569	2785	6.97	1597	IMDb
5570	2785	6.79	2193	MyAnimeList
5571	2786	7.08	1560	IMDb
5572	2786	7.00	1891	MyAnimeList
5573	2787	7.36	2239	IMDb
5574	2787	7.14	2793	MyAnimeList
5575	2788	7.59	1502	IMDb
5576	2788	7.45	1902	MyAnimeList
5577	2789	6.88	1762	IMDb
5578	2789	6.78	2552	MyAnimeList
5579	2790	6.97	2346	IMDb
5580	2790	6.73	3318	MyAnimeList
5581	2791	7.20	2011	IMDb
5582	2791	7.08	2368	MyAnimeList
5583	2792	6.80	1758	IMDb
5584	2792	6.62	2616	MyAnimeList
5585	2793	6.90	2026	IMDb
5586	2793	6.80	2892	MyAnimeList
5587	2794	7.14	1905	IMDb
5588	2794	7.09	2484	MyAnimeList
5589	2795	6.77	2182	IMDb
5590	2795	6.60	2471	MyAnimeList
5591	2796	7.14	2036	IMDb
5592	2796	6.91	3020	MyAnimeList
5593	2797	6.93	1884	IMDb
5594	2797	6.72	2668	MyAnimeList
5595	2798	6.94	1581	IMDb
5596	2798	6.72	1776	MyAnimeList
5597	2799	6.91	2066	IMDb
5598	2799	6.79	2954	MyAnimeList
5599	2800	7.13	1584	IMDb
5600	2800	7.03	1945	MyAnimeList
5601	2801	7.61	2038	IMDb
5602	2801	7.45	2913	MyAnimeList
5603	2802	7.29	2388	IMDb
5604	2802	7.12	2741	MyAnimeList
5605	2803	7.37	2168	IMDb
5606	2803	7.28	3077	MyAnimeList
5607	2804	6.95	2222	IMDb
5608	2804	6.82	3171	MyAnimeList
5609	2805	6.69	1698	IMDb
5610	2805	6.61	1884	MyAnimeList
5611	2806	7.29	2194	IMDb
5612	2806	7.22	2821	MyAnimeList
5613	2807	7.54	1586	IMDb
5614	2807	7.36	2096	MyAnimeList
5615	2808	7.24	2190	IMDb
5616	2808	7.17	2648	MyAnimeList
5617	2809	6.94	2139	IMDb
5618	2809	6.80	2492	MyAnimeList
5619	2810	6.80	2386	IMDb
5620	2810	6.73	3452	MyAnimeList
5621	2811	7.20	1805	IMDb
5622	2811	7.09	2505	MyAnimeList
5623	2812	7.20	2062	IMDb
5624	2812	7.02	2594	MyAnimeList
5625	2813	6.99	2267	IMDb
5626	2813	6.93	2750	MyAnimeList
5627	2814	7.21	2002	IMDb
5628	2814	6.98	2246	MyAnimeList
5629	2815	7.35	1570	IMDb
5630	2815	7.29	1769	MyAnimeList
5631	2816	8.47	3292	IMDb
5632	2816	8.37	4614	MyAnimeList
5633	2817	8.30	2567	IMDb
5634	2817	8.10	3329	MyAnimeList
5635	2818	8.47	2882	IMDb
5636	2818	8.34	3348	MyAnimeList
5637	2819	8.75	2616	IMDb
5638	2819	8.68	3831	MyAnimeList
5639	2820	8.20	2886	IMDb
5640	2820	8.04	3235	MyAnimeList
5641	2821	8.19	2058	IMDb
5642	2821	8.10	2455	MyAnimeList
5643	2822	8.80	2688	IMDb
5644	2822	8.69	3769	MyAnimeList
5645	2823	8.00	3052	IMDb
5646	2823	7.85	4174	MyAnimeList
5647	2824	8.50	2055	IMDb
5648	2824	8.33	2432	MyAnimeList
5649	2825	7.99	2965	IMDb
5650	2825	7.82	3698	MyAnimeList
5651	2826	8.13	2292	IMDb
5652	2826	7.97	3360	MyAnimeList
5653	2827	8.24	2764	IMDb
5654	2827	8.09	3217	MyAnimeList
5655	2828	8.55	2459	IMDb
5656	2828	8.43	2960	MyAnimeList
5657	2829	8.25	2039	IMDb
5658	2829	8.08	2774	MyAnimeList
5659	2830	8.36	2254	IMDb
5660	2830	8.30	3204	MyAnimeList
5661	2831	8.80	2275	IMDb
5662	2831	8.64	3182	MyAnimeList
5663	2832	8.61	3219	IMDb
5664	2832	8.40	4005	MyAnimeList
5665	2833	6.80	2860	IMDb
5666	2833	6.64	4157	MyAnimeList
5667	2834	8.46	2426	IMDb
5668	2834	8.37	2844	MyAnimeList
5669	2835	8.45	2989	IMDb
5670	2835	8.26	3835	MyAnimeList
5671	2836	8.69	3266	IMDb
5672	2836	8.54	4372	MyAnimeList
5673	2837	8.61	3289	IMDb
5674	2837	8.54	3759	MyAnimeList
5675	2838	6.80	2042	IMDb
5676	2838	6.74	2255	MyAnimeList
5677	2839	7.98	2611	IMDb
5678	2839	7.78	3875	MyAnimeList
5679	2840	8.33	2887	IMDb
5680	2840	8.09	4032	MyAnimeList
5681	2841	8.24	2898	IMDb
5682	2841	8.13	3228	MyAnimeList
5683	2842	8.11	2628	IMDb
5684	2842	7.87	3924	MyAnimeList
5685	2843	8.09	2875	IMDb
5686	2843	7.85	4074	MyAnimeList
5687	2844	8.86	2240	IMDb
5688	2844	8.79	3113	MyAnimeList
5689	2845	8.81	2955	IMDb
5690	2845	8.71	3277	MyAnimeList
5691	2846	8.04	2951	IMDb
5692	2846	7.95	3715	MyAnimeList
5693	2847	8.01	2594	IMDb
5694	2847	7.87	3035	MyAnimeList
5695	2848	6.80	3233	IMDb
5696	2848	6.62	4797	MyAnimeList
5697	2849	8.65	2988	IMDb
5698	2849	8.56	3606	MyAnimeList
5699	2850	8.89	2258	IMDb
5700	2850	8.70	3215	MyAnimeList
5701	2851	8.02	2774	IMDb
5702	2851	7.80	3671	MyAnimeList
5703	2852	8.72	2983	IMDb
5704	2852	8.52	3623	MyAnimeList
5705	2853	8.33	3128	IMDb
5706	2853	8.17	3907	MyAnimeList
5707	2854	9.04	2743	IMDb
5708	2854	8.93	3718	MyAnimeList
5709	2855	8.91	2511	IMDb
5710	2855	8.66	3532	MyAnimeList
5711	2856	8.12	6083	IMDb
5712	2856	7.89	8335	MyAnimeList
5713	2857	8.36	6909	IMDb
5714	2857	8.29	8299	MyAnimeList
5715	2858	8.11	6804	IMDb
5716	2858	7.93	8711	MyAnimeList
5717	2859	8.49	6105	IMDb
5718	2859	8.26	7554	MyAnimeList
5719	2860	8.84	6970	IMDb
5720	2860	8.76	8619	MyAnimeList
5721	2861	8.57	6290	IMDb
5722	2861	8.35	8362	MyAnimeList
5723	2862	8.90	6425	IMDb
5724	2862	8.69	8086	MyAnimeList
5725	2863	8.75	6678	IMDb
5726	2863	8.50	8798	MyAnimeList
5727	2864	8.47	5805	IMDb
5728	2864	8.37	7663	MyAnimeList
5729	2865	8.87	6275	IMDb
5730	2865	8.68	8879	MyAnimeList
5731	2866	8.44	5090	IMDb
5732	2866	8.22	6359	MyAnimeList
5733	2867	8.86	5656	IMDb
5734	2867	8.65	6717	MyAnimeList
5735	2868	8.31	5326	IMDb
5736	2868	8.11	6085	MyAnimeList
5737	2869	8.58	5457	IMDb
5738	2869	8.36	7956	MyAnimeList
5739	2870	8.16	4161	IMDb
5740	2870	7.95	5416	MyAnimeList
5741	2871	8.08	4572	IMDb
5742	2871	8.02	6766	MyAnimeList
5743	2872	8.21	5321	IMDb
5744	2872	7.99	7006	MyAnimeList
5745	2873	8.07	6489	IMDb
5746	2873	8.02	7218	MyAnimeList
5747	2874	8.09	4691	IMDb
5748	2874	7.88	5293	MyAnimeList
5749	2875	8.22	6879	IMDb
5750	2875	8.09	8550	MyAnimeList
5751	2876	8.36	6155	IMDb
5752	2876	8.25	7725	MyAnimeList
5753	2877	8.18	5385	IMDb
5754	2877	8.01	6954	MyAnimeList
5755	2878	8.56	4279	IMDb
5756	2878	8.41	4760	MyAnimeList
5757	2879	8.28	4248	IMDb
5758	2879	8.09	6136	MyAnimeList
5759	2880	8.72	5701	IMDb
5760	2880	8.65	7841	MyAnimeList
5761	2881	8.94	5164	IMDb
5762	2881	8.70	6693	MyAnimeList
5763	2882	8.21	5009	IMDb
5764	2882	8.06	7324	MyAnimeList
5765	2883	8.63	6704	IMDb
5766	2883	8.56	9316	MyAnimeList
5767	2884	8.85	7974	IMDb
5768	2884	8.71	11160	MyAnimeList
5769	2885	8.41	8181	IMDb
5770	2885	8.35	10012	MyAnimeList
5771	2886	8.91	7747	IMDb
5772	2886	8.82	9794	MyAnimeList
5773	2887	8.19	5310	IMDb
5774	2887	7.97	7499	MyAnimeList
5775	2888	9.06	6371	IMDb
5776	2888	8.91	8188	MyAnimeList
5777	2889	8.84	6182	IMDb
5778	2889	8.61	8416	MyAnimeList
5779	2890	8.23	6844	IMDb
5780	2890	8.04	8872	MyAnimeList
5781	2891	9.03	5864	IMDb
5782	2891	8.95	7131	MyAnimeList
5783	2892	8.49	5247	IMDb
5784	2892	8.41	7529	MyAnimeList
5785	2893	8.37	6511	IMDb
5786	2893	8.32	9182	MyAnimeList
5787	2894	8.94	7917	IMDb
5788	2894	8.74	8847	MyAnimeList
5789	2895	8.35	6020	IMDb
5790	2895	8.16	8658	MyAnimeList
5791	2896	8.40	6371	IMDb
5792	2896	8.21	9331	MyAnimeList
5793	2897	8.28	5347	IMDb
5794	2897	8.08	7906	MyAnimeList
5795	2898	8.71	6349	IMDb
5796	2898	8.59	8758	MyAnimeList
5797	2899	8.20	6641	IMDb
5798	2899	8.01	8991	MyAnimeList
5799	2900	8.28	6469	IMDb
5800	2900	8.17	8557	MyAnimeList
5801	2901	8.58	5098	IMDb
5802	2901	8.48	7542	MyAnimeList
5803	2902	8.52	6226	IMDb
5804	2902	8.29	9106	MyAnimeList
5805	2903	9.00	5285	IMDb
5806	2903	8.92	7019	MyAnimeList
5807	2904	8.80	6376	IMDb
5808	2904	8.55	7965	MyAnimeList
5809	2905	8.43	5104	IMDb
5810	2905	8.22	5993	MyAnimeList
5811	2906	8.57	6757	IMDb
5812	2906	8.47	7831	MyAnimeList
5813	2907	8.31	7233	IMDb
5814	2907	8.26	8129	MyAnimeList
5815	2908	8.92	5258	IMDb
5816	2908	8.74	7015	MyAnimeList
5817	2909	8.19	7833	IMDb
5818	2909	8.11	11501	MyAnimeList
5819	2910	8.99	7568	IMDb
5820	2910	8.90	9761	MyAnimeList
5821	2911	8.63	5212	IMDb
5822	2911	8.50	7053	MyAnimeList
5823	2912	8.69	7576	IMDb
5824	2912	8.61	8718	MyAnimeList
5825	2913	8.66	7769	IMDb
5826	2913	8.60	10141	MyAnimeList
5827	2914	9.11	6779	IMDb
5828	2914	9.01	9499	MyAnimeList
5829	2915	8.97	6093	IMDb
5830	2915	8.87	7341	MyAnimeList
5831	2916	8.24	6328	IMDb
5832	2916	8.02	8936	MyAnimeList
5833	2917	8.21	7133	IMDb
5834	2917	7.97	8961	MyAnimeList
5835	2918	8.75	7788	IMDb
5836	2918	8.55	8963	MyAnimeList
5837	2919	8.76	7532	IMDb
5838	2919	8.53	10231	MyAnimeList
5839	2920	8.89	5407	IMDb
5840	2920	8.72	6569	MyAnimeList
5841	2921	8.91	6331	IMDb
5842	2921	8.85	7132	MyAnimeList
5843	2922	8.26	7871	IMDb
5844	2922	8.18	10677	MyAnimeList
5845	2923	8.53	6199	IMDb
5846	2923	8.39	8819	MyAnimeList
5847	2924	9.04	5898	IMDb
5848	2924	8.88	7259	MyAnimeList
5849	2925	8.47	8062	IMDb
5850	2925	8.32	10113	MyAnimeList
5851	2926	9.00	7189	IMDb
5852	2926	8.81	10563	MyAnimeList
5853	2927	8.75	7097	IMDb
5854	2927	8.59	9139	MyAnimeList
5855	2928	8.65	6522	IMDb
5856	2928	8.53	8522	MyAnimeList
5857	2929	9.15	5724	IMDb
5858	2929	9.05	6917	MyAnimeList
5859	2930	8.55	6386	IMDb
5860	2930	8.44	9338	MyAnimeList
5861	2931	9.13	6556	IMDb
5862	2931	9.01	8014	MyAnimeList
5863	2932	9.06	6399	IMDb
5864	2932	8.93	7714	MyAnimeList
5865	2933	8.68	6858	IMDb
5866	2933	8.48	9986	MyAnimeList
5867	2934	8.41	7218	IMDb
5868	2934	8.30	9923	MyAnimeList
5869	2935	8.62	6481	IMDb
5870	2935	8.51	9197	MyAnimeList
5871	2936	8.83	5282	IMDb
5872	2936	8.64	7661	MyAnimeList
5873	2937	8.88	5387	IMDb
5874	2937	8.67	7715	MyAnimeList
5875	2938	8.45	6821	IMDb
5876	2938	8.30	8173	MyAnimeList
5877	2939	8.74	5598	IMDb
5878	2939	8.58	7361	MyAnimeList
5879	2940	8.42	6686	IMDb
5880	2940	8.32	9939	MyAnimeList
5881	2941	9.04	7912	IMDb
5882	2941	8.99	9301	MyAnimeList
5883	2942	9.16	7730	IMDb
5884	2942	9.02	11566	MyAnimeList
5885	2943	8.83	5619	IMDb
5886	2943	8.67	6628	MyAnimeList
5887	2944	8.33	6107	IMDb
5888	2944	8.08	8171	MyAnimeList
5889	2945	8.73	5975	IMDb
5890	2945	8.66	7005	MyAnimeList
5891	2946	8.62	7320	IMDb
5892	2946	8.56	10532	MyAnimeList
5893	2947	8.54	6499	IMDb
5894	2947	8.44	9186	MyAnimeList
5895	2948	9.15	6948	IMDb
5896	2948	9.06	10119	MyAnimeList
5897	2949	8.81	4751	IMDb
5898	2949	8.69	6412	MyAnimeList
5899	2950	8.54	6114	IMDb
5900	2950	8.44	8237	MyAnimeList
5901	2951	8.82	5585	IMDb
5902	2951	8.66	8021	MyAnimeList
5903	2952	8.42	6516	IMDb
5904	2952	8.31	7740	MyAnimeList
5905	2953	9.04	7397	IMDb
5906	2953	8.95	9960	MyAnimeList
5907	2954	9.18	5015	IMDb
5908	2954	8.98	7479	MyAnimeList
5909	2955	8.53	6297	IMDb
5910	2955	8.46	9056	MyAnimeList
5911	2956	8.49	6211	IMDb
5912	2956	8.41	7263	MyAnimeList
5913	2957	8.49	5068	IMDb
5914	2957	8.39	6200	MyAnimeList
5915	2958	8.82	6666	IMDb
5916	2958	8.69	7901	MyAnimeList
5917	2959	8.37	4986	IMDb
5918	2959	8.18	6367	MyAnimeList
5919	2960	8.97	5967	IMDb
5920	2960	8.80	7471	MyAnimeList
5921	2961	8.79	5601	IMDb
5922	2961	8.56	7262	MyAnimeList
5923	2962	9.02	6420	IMDb
5924	2962	8.91	8343	MyAnimeList
5925	2963	8.86	7440	IMDb
5926	2963	8.69	9293	MyAnimeList
5927	2964	8.94	6670	IMDb
5928	2964	8.75	8344	MyAnimeList
5929	2965	9.02	5392	IMDb
5930	2965	8.91	6804	MyAnimeList
5931	2966	8.51	5663	IMDb
5932	2966	8.41	7589	MyAnimeList
5933	2967	9.10	4798	IMDb
5934	2967	8.86	5746	MyAnimeList
5935	2968	9.32	6187	IMDb
5936	2968	9.11	7768	MyAnimeList
5937	2969	8.70	6561	IMDb
5938	2969	8.55	9117	MyAnimeList
5939	2970	9.23	5519	IMDb
5940	2970	9.13	6575	MyAnimeList
5941	2971	8.72	8764	IMDb
5942	2971	8.57	10231	MyAnimeList
5943	2972	9.18	7505	IMDb
5944	2972	9.01	10687	MyAnimeList
5945	2973	9.18	8700	IMDb
5946	2973	9.06	12217	MyAnimeList
5947	2974	8.46	8474	IMDb
5948	2974	8.39	11678	MyAnimeList
5949	2975	8.43	5483	IMDb
5950	2975	8.19	7025	MyAnimeList
5951	2976	8.66	8269	IMDb
5952	2976	8.55	12125	MyAnimeList
5953	2977	8.60	6313	IMDb
5954	2977	8.45	7529	MyAnimeList
5955	2978	8.47	5386	IMDb
5956	2978	8.29	7614	MyAnimeList
5957	2979	9.28	8565	IMDb
5958	2979	9.19	11298	MyAnimeList
5959	2980	9.27	8399	IMDb
5960	2980	9.17	11952	MyAnimeList
5961	2981	8.56	7747	IMDb
5962	2981	8.50	8836	MyAnimeList
5963	2982	9.15	5838	IMDb
5964	2982	9.08	7501	MyAnimeList
5965	2983	9.10	7785	IMDb
5966	2983	9.02	11466	MyAnimeList
5967	2984	8.61	5231	IMDb
5968	2984	8.39	7357	MyAnimeList
5969	2985	8.86	5274	IMDb
5970	2985	8.71	5921	MyAnimeList
5971	2986	8.51	5372	IMDb
5972	2986	8.43	6193	MyAnimeList
5973	2987	9.19	8182	IMDb
5974	2987	9.03	9914	MyAnimeList
5975	2988	8.61	5826	IMDb
5976	2988	8.54	6987	MyAnimeList
5977	2989	8.98	7897	IMDb
5978	2989	8.92	9878	MyAnimeList
5979	2990	8.38	6847	IMDb
5980	2990	8.17	9387	MyAnimeList
5981	2991	8.75	7135	IMDb
5982	2991	8.62	9346	MyAnimeList
5983	2992	9.28	8572	IMDb
5984	2992	9.16	11505	MyAnimeList
5985	2993	9.06	7878	IMDb
5986	2993	8.86	10315	MyAnimeList
5987	2994	8.76	6998	IMDb
5988	2994	8.61	9950	MyAnimeList
5989	2995	8.57	7344	IMDb
5990	2995	8.45	8955	MyAnimeList
5991	2996	8.95	6674	IMDb
5992	2996	8.82	8338	MyAnimeList
5993	2997	8.68	5910	IMDb
5994	2997	8.63	7530	MyAnimeList
5995	2998	8.98	5726	IMDb
5996	2998	8.76	8109	MyAnimeList
5997	2999	9.08	7520	IMDb
5998	2999	8.97	9007	MyAnimeList
5999	3000	8.40	6011	IMDb
6000	3000	8.26	7782	MyAnimeList
6001	3001	8.82	6863	IMDb
6002	3001	8.59	8821	MyAnimeList
6003	3002	8.77	5383	IMDb
6004	3002	8.53	7852	MyAnimeList
6005	3003	9.25	6256	IMDb
6006	3003	9.19	8045	MyAnimeList
6007	3004	8.74	7536	IMDb
6008	3004	8.60	10092	MyAnimeList
6009	3005	8.71	7032	IMDb
6010	3005	8.56	10362	MyAnimeList
6011	3006	9.58	6914	IMDb
6012	3006	9.46	8140	MyAnimeList
6013	3007	9.63	5793	IMDb
6014	3007	9.38	6710	MyAnimeList
6015	3008	8.75	5120	IMDb
6016	3008	8.70	6079	MyAnimeList
6017	3009	8.57	4391	IMDb
6018	3009	8.44	6232	MyAnimeList
6019	3010	8.51	6166	IMDb
6020	3010	8.40	6908	MyAnimeList
6021	3011	8.57	4686	IMDb
6022	3011	8.43	6068	MyAnimeList
6023	3012	8.80	4427	IMDb
6024	3012	8.59	6160	MyAnimeList
6025	3013	8.61	4519	IMDb
6026	3013	8.37	6657	MyAnimeList
6027	3014	8.44	6282	IMDb
6028	3014	8.30	8725	MyAnimeList
6029	3015	8.33	4742	IMDb
6030	3015	8.10	5392	MyAnimeList
6031	3016	8.44	5491	IMDb
6032	3016	8.38	6705	MyAnimeList
6033	3017	8.98	4897	IMDb
6034	3017	8.82	6204	MyAnimeList
6035	3018	8.86	4770	IMDb
6036	3018	8.70	5733	MyAnimeList
6037	3019	8.94	4321	IMDb
6038	3019	8.88	6237	MyAnimeList
6039	3020	8.33	5753	IMDb
6040	3020	8.27	7405	MyAnimeList
6041	3021	9.00	7066	IMDb
6042	3021	8.85	7998	MyAnimeList
6043	3022	8.51	6991	IMDb
6044	3022	8.34	10429	MyAnimeList
6045	3023	8.88	7158	IMDb
6046	3023	8.78	9473	MyAnimeList
6047	3024	8.92	6738	IMDb
6048	3024	8.80	9203	MyAnimeList
6049	3025	8.58	6303	IMDb
6050	3025	8.36	8420	MyAnimeList
6051	3026	8.72	6714	IMDb
6052	3026	8.51	8044	MyAnimeList
6053	3027	8.85	5608	IMDb
6054	3027	8.75	8277	MyAnimeList
6055	3028	8.36	7209	IMDb
6056	3028	8.11	8077	MyAnimeList
6057	3029	8.64	6700	IMDb
6058	3029	8.54	9578	MyAnimeList
6059	3030	8.60	6828	IMDb
6060	3030	8.51	10122	MyAnimeList
6061	3031	8.52	4775	IMDb
6062	3031	8.45	6288	MyAnimeList
6063	3032	8.42	6525	IMDb
6064	3032	8.29	8041	MyAnimeList
6065	3033	8.16	4802	IMDb
6066	3033	8.01	7065	MyAnimeList
6067	3034	8.14	5252	IMDb
6068	3034	7.91	6692	MyAnimeList
6069	3035	8.85	4777	IMDb
6070	3035	8.71	5313	MyAnimeList
6071	3036	8.96	4671	IMDb
6072	3036	8.86	6780	MyAnimeList
6073	3037	8.54	7166	IMDb
6074	3037	8.37	9044	MyAnimeList
6075	3038	8.88	5170	IMDb
6076	3038	8.71	6028	MyAnimeList
6077	3039	8.23	5291	IMDb
6078	3039	8.10	5995	MyAnimeList
6079	3040	8.16	6684	IMDb
6080	3040	8.11	8797	MyAnimeList
6081	3041	8.54	4594	IMDb
6082	3041	8.30	6538	MyAnimeList
6083	3042	8.69	7265	IMDb
6084	3042	8.64	8507	MyAnimeList
6085	3043	8.21	7241	IMDb
6086	3043	8.09	9951	MyAnimeList
6087	3044	9.24	5381	IMDb
6088	3044	9.08	6006	MyAnimeList
6089	3045	9.30	5300	IMDb
6090	3045	9.24	7065	MyAnimeList
6091	3046	8.71	2389	IMDb
6092	3046	8.50	2811	MyAnimeList
6093	3047	7.94	2131	IMDb
6094	3047	7.69	2435	MyAnimeList
6095	3048	8.34	2390	IMDb
6096	3048	8.18	3424	MyAnimeList
6097	3049	8.05	1755	IMDb
6098	3049	7.88	2113	MyAnimeList
6099	3050	8.38	2488	IMDb
6100	3050	8.31	3340	MyAnimeList
6101	3051	8.43	1716	IMDb
6102	3051	8.21	2344	MyAnimeList
6103	3052	8.43	2615	IMDb
6104	3052	8.31	3408	MyAnimeList
6105	3053	8.06	2495	IMDb
6106	3053	7.93	3549	MyAnimeList
6107	3054	8.00	2817	IMDb
6108	3054	7.89	3466	MyAnimeList
6109	3055	8.01	1851	IMDb
6110	3055	7.93	2094	MyAnimeList
6111	3056	8.33	1815	IMDb
6112	3056	8.26	2322	MyAnimeList
6113	3057	7.92	1764	IMDb
6114	3057	7.72	2425	MyAnimeList
6115	3058	8.32	2510	IMDb
6116	3058	8.18	2884	MyAnimeList
6117	3059	8.39	2768	IMDb
6118	3059	8.23	3695	MyAnimeList
6119	3060	8.66	1922	IMDb
6120	3060	8.52	2140	MyAnimeList
6121	3061	7.93	1901	IMDb
6122	3061	7.87	2114	MyAnimeList
6123	3062	8.58	1971	IMDb
6124	3062	8.49	2560	MyAnimeList
6125	3063	8.40	2139	IMDb
6126	3063	8.21	2629	MyAnimeList
6127	3064	7.90	2057	IMDb
6128	3064	7.66	2610	MyAnimeList
6129	3065	8.08	2737	IMDb
6130	3065	7.92	3776	MyAnimeList
6131	3066	7.79	2584	IMDb
6132	3066	7.55	3272	MyAnimeList
6133	3067	8.24	2821	IMDb
6134	3067	8.16	4100	MyAnimeList
6135	3068	8.01	2377	IMDb
6136	3068	7.77	3477	MyAnimeList
6137	3069	8.46	2162	IMDb
6138	3069	8.26	2924	MyAnimeList
6139	3070	8.45	2604	IMDb
6140	3070	8.33	2867	MyAnimeList
6141	3071	8.23	2632	IMDb
6142	3071	8.08	3117	MyAnimeList
6143	3072	8.09	2440	IMDb
6144	3072	7.89	3176	MyAnimeList
6145	3073	8.28	2707	IMDb
6146	3073	8.03	3640	MyAnimeList
6147	3074	8.74	2182	IMDb
6148	3074	8.50	3098	MyAnimeList
6149	3075	8.59	2510	IMDb
6150	3075	8.43	3301	MyAnimeList
6151	3076	8.99	2143	IMDb
6152	3076	8.87	2706	MyAnimeList
6153	3077	8.87	3212	IMDb
6154	3077	8.73	4661	MyAnimeList
6155	3078	9.15	3387	IMDb
6156	3078	8.98	4038	MyAnimeList
6157	3079	8.58	2924	IMDb
6158	3079	8.44	3567	MyAnimeList
6159	3080	8.89	2135	IMDb
6160	3080	8.79	3120	MyAnimeList
6161	3081	8.52	2459	IMDb
6162	3081	8.36	2744	MyAnimeList
6163	3082	9.17	2722	IMDb
6164	3082	9.04	3462	MyAnimeList
6165	3083	9.18	3227	IMDb
6166	3083	9.08	4600	MyAnimeList
6167	3084	8.79	2675	IMDb
6168	3084	8.64	3961	MyAnimeList
6169	3085	9.03	2995	IMDb
6170	3085	8.92	4013	MyAnimeList
6171	3086	8.33	3494	IMDb
6172	3086	8.24	4767	MyAnimeList
6173	3087	8.55	2245	IMDb
6174	3087	8.45	3357	MyAnimeList
6175	3088	8.81	2549	IMDb
6176	3088	8.65	3008	MyAnimeList
6177	3089	8.92	2193	IMDb
6178	3089	8.74	3242	MyAnimeList
6179	3090	8.30	2265	IMDb
6180	3090	8.10	2725	MyAnimeList
6181	3091	8.90	3040	IMDb
6182	3091	8.77	4445	MyAnimeList
6183	3092	8.47	2314	IMDb
6184	3092	8.40	3407	MyAnimeList
6185	3093	8.57	2855	IMDb
6186	3093	8.41	3218	MyAnimeList
6187	3094	9.20	3328	IMDb
6188	3094	8.98	3665	MyAnimeList
6189	3095	8.51	3193	IMDb
6190	3095	8.30	4718	MyAnimeList
6191	3096	9.19	2242	IMDb
6192	3096	9.05	2575	MyAnimeList
6193	3097	9.00	3194	IMDb
6194	3097	8.86	3669	MyAnimeList
6195	3098	8.91	2477	IMDb
6196	3098	8.84	3506	MyAnimeList
6197	3099	8.61	2634	IMDb
6198	3099	8.52	3892	MyAnimeList
6199	3100	8.96	3382	IMDb
6200	3100	8.79	5031	MyAnimeList
6201	3101	9.00	3498	IMDb
6202	3101	8.92	4326	MyAnimeList
6203	3102	8.77	3066	IMDb
6204	3102	8.68	4588	MyAnimeList
6205	3103	8.99	2582	IMDb
6206	3103	8.87	3242	MyAnimeList
6207	3104	8.99	2228	IMDb
6208	3104	8.84	3174	MyAnimeList
6209	3105	8.48	2351	IMDb
6210	3105	8.30	3313	MyAnimeList
6211	3106	8.98	2175	IMDb
6212	3106	8.73	2589	MyAnimeList
6213	3107	8.90	3385	IMDb
6214	3107	8.75	4767	MyAnimeList
6215	3108	8.64	2998	IMDb
6216	3108	8.55	3348	MyAnimeList
6217	3109	8.71	2085	IMDb
6218	3109	8.59	3117	MyAnimeList
6219	3110	9.16	3007	IMDb
6220	3110	9.03	4315	MyAnimeList
6221	3111	9.19	3312	IMDb
6222	3111	9.12	4760	MyAnimeList
6223	3112	8.84	2882	IMDb
6224	3112	8.77	3326	MyAnimeList
6225	3113	8.74	3504	IMDb
6226	3113	8.54	4331	MyAnimeList
6227	3114	8.87	2126	IMDb
6228	3114	8.65	2608	MyAnimeList
6229	3115	8.57	3255	IMDb
6230	3115	8.46	4698	MyAnimeList
6231	3116	8.33	2509	IMDb
6232	3116	8.09	2897	MyAnimeList
6233	3117	8.52	2622	IMDb
6234	3117	8.44	3240	MyAnimeList
6235	3118	8.67	2186	IMDb
6236	3118	8.51	2470	MyAnimeList
6237	3119	8.57	2508	IMDb
6238	3119	8.52	3743	MyAnimeList
6239	3120	8.59	3097	IMDb
6240	3120	8.37	4560	MyAnimeList
6241	3121	8.85	3297	IMDb
6242	3121	8.73	3752	MyAnimeList
6243	3122	8.53	2557	IMDb
6244	3122	8.30	2999	MyAnimeList
6245	3123	8.48	3224	IMDb
6246	3123	8.38	3902	MyAnimeList
6247	3124	9.07	2866	IMDb
6248	3124	8.91	4137	MyAnimeList
6249	3125	9.04	2864	IMDb
6250	3125	8.87	3941	MyAnimeList
6251	3126	8.56	2869	IMDb
6252	3126	8.45	4183	MyAnimeList
6253	3127	8.99	2138	IMDb
6254	3127	8.76	2711	MyAnimeList
6255	3128	9.28	2464	IMDb
6256	3128	9.22	2778	MyAnimeList
6257	3129	9.55	2921	IMDb
6258	3129	9.48	3770	MyAnimeList
6259	3130	7.62	1797	IMDb
6260	3130	7.46	2166	MyAnimeList
6261	3131	7.74	1995	IMDb
6262	3131	7.53	2259	MyAnimeList
6263	3132	7.34	2082	IMDb
6264	3132	7.18	3011	MyAnimeList
6265	3133	7.77	1456	IMDb
6266	3133	7.68	2014	MyAnimeList
6267	3134	7.34	2387	IMDb
6268	3134	7.12	3112	MyAnimeList
6269	3135	8.11	1445	IMDb
6270	3135	7.96	1747	MyAnimeList
6271	3136	7.93	2208	IMDb
6272	3136	7.84	2912	MyAnimeList
6273	3137	7.24	1648	IMDb
6274	3137	7.06	1939	MyAnimeList
6275	3138	7.68	1780	IMDb
6276	3138	7.55	2378	MyAnimeList
6277	3139	8.04	1724	IMDb
6278	3139	7.94	2486	MyAnimeList
6279	3140	7.30	1856	IMDb
6280	3140	7.12	2411	MyAnimeList
6281	3141	8.10	1841	IMDb
6282	3141	8.01	2211	MyAnimeList
6283	3142	7.30	1622	IMDb
6284	3142	7.12	1862	MyAnimeList
6285	3143	7.81	1571	IMDb
6286	3143	7.75	2355	MyAnimeList
6287	3144	7.88	2163	IMDb
6288	3144	7.69	2494	MyAnimeList
6289	3145	7.39	2389	IMDb
6290	3145	7.23	3250	MyAnimeList
6291	3146	7.85	2261	IMDb
6292	3146	7.80	2583	MyAnimeList
6293	3147	7.47	2022	IMDb
6294	3147	7.28	2859	MyAnimeList
6295	3148	8.10	2251	IMDb
6296	3148	7.97	3069	MyAnimeList
6297	3149	7.92	2400	IMDb
6298	3149	7.83	3249	MyAnimeList
6299	3150	7.47	2286	IMDb
6300	3150	7.25	3299	MyAnimeList
6301	3151	7.90	2459	IMDb
6302	3151	7.66	3135	MyAnimeList
6303	3152	7.52	2388	IMDb
6304	3152	7.44	3373	MyAnimeList
6305	3153	8.06	2786	IMDb
6306	3153	7.91	3291	MyAnimeList
6307	3154	7.38	2203	IMDb
6308	3154	7.27	2579	MyAnimeList
6309	3155	8.00	2438	IMDb
6310	3155	7.80	2745	MyAnimeList
6311	3156	7.71	2223	IMDb
6312	3156	7.62	2623	MyAnimeList
6313	3157	8.09	2901	IMDb
6314	3157	7.85	3503	MyAnimeList
6315	3158	7.73	2394	IMDb
6316	3158	7.65	3381	MyAnimeList
6317	3159	7.89	2326	IMDb
6318	3159	7.64	3071	MyAnimeList
6319	3160	7.88	2023	IMDb
6320	3160	7.78	2525	MyAnimeList
6321	3161	7.52	1965	IMDb
6322	3161	7.30	2567	MyAnimeList
6323	3162	7.57	2350	IMDb
6324	3162	7.51	3484	MyAnimeList
6325	3163	7.38	2976	IMDb
6326	3163	7.28	3564	MyAnimeList
6327	3164	8.18	3018	IMDb
6328	3164	7.96	4013	MyAnimeList
6329	3165	8.15	3006	IMDb
6330	3165	7.97	4481	MyAnimeList
6331	3166	7.28	3052	IMDb
6332	3166	7.16	4199	MyAnimeList
6333	3167	8.18	2558	IMDb
6334	3167	8.13	3011	MyAnimeList
6335	3168	7.76	2227	IMDb
6336	3168	7.56	2673	MyAnimeList
6337	3169	8.83	3895	IMDb
6338	3169	8.65	5781	MyAnimeList
6339	3170	8.62	3430	IMDb
6340	3170	8.45	4994	MyAnimeList
6341	3171	9.09	3387	IMDb
6342	3171	8.89	4447	MyAnimeList
6343	3172	8.68	3771	IMDb
6344	3172	8.49	4303	MyAnimeList
6345	3173	8.50	4340	IMDb
6346	3173	8.41	5489	MyAnimeList
6347	3174	8.35	3993	IMDb
6348	3174	8.10	5097	MyAnimeList
6349	3175	8.97	3128	IMDb
6350	3175	8.90	3761	MyAnimeList
6351	3176	8.66	4573	IMDb
6352	3176	8.48	6657	MyAnimeList
6353	3177	8.37	4447	IMDb
6354	3177	8.20	5058	MyAnimeList
6355	3178	8.84	4115	IMDb
6356	3178	8.60	4923	MyAnimeList
6357	3179	8.54	3032	IMDb
6358	3179	8.34	4218	MyAnimeList
6359	3180	8.74	4575	IMDb
6360	3180	8.53	6656	MyAnimeList
6361	3181	8.75	3148	IMDb
6362	3181	8.58	3462	MyAnimeList
6363	3182	9.16	4128	IMDb
6364	3182	9.00	4812	MyAnimeList
6365	3183	9.20	3789	IMDb
6366	3183	9.02	4459	MyAnimeList
6367	3184	8.50	2804	IMDb
6368	3184	8.41	4012	MyAnimeList
6369	3185	8.56	2834	IMDb
6370	3185	8.42	3818	MyAnimeList
6371	3186	7.10	4077	IMDb
6372	3186	6.91	5082	MyAnimeList
6373	3187	9.00	4280	IMDb
6374	3187	8.86	5885	MyAnimeList
6375	3188	8.43	3427	IMDb
6376	3188	8.35	3817	MyAnimeList
6377	3189	9.07	3506	IMDb
6378	3189	9.00	4077	MyAnimeList
6379	3190	8.67	3532	IMDb
6380	3190	8.48	4119	MyAnimeList
6381	3191	8.95	4372	IMDb
6382	3191	8.79	6384	MyAnimeList
6383	3192	9.18	3815	IMDb
6384	3192	9.06	4887	MyAnimeList
6385	3193	8.84	3955	IMDb
6386	3193	8.75	5060	MyAnimeList
6387	3194	9.07	3552	IMDb
6388	3194	8.96	4768	MyAnimeList
6389	3195	9.03	4282	IMDb
6390	3195	8.94	5216	MyAnimeList
6391	3196	8.72	2890	IMDb
6392	3196	8.55	4099	MyAnimeList
6393	3197	8.33	4098	IMDb
6394	3197	8.17	5912	MyAnimeList
6395	3198	8.65	3934	IMDb
6396	3198	8.46	5612	MyAnimeList
6397	3199	7.10	3056	IMDb
6398	3199	6.87	4338	MyAnimeList
6399	3200	8.33	4325	IMDb
6400	3200	8.17	4885	MyAnimeList
6401	3201	8.36	3701	IMDb
6402	3201	8.29	4457	MyAnimeList
6403	3202	9.06	2802	IMDb
6404	3202	8.91	4021	MyAnimeList
6405	3203	9.02	4026	IMDb
6406	3203	8.95	4666	MyAnimeList
6407	3204	8.68	3905	IMDb
6408	3204	8.61	5482	MyAnimeList
6409	3205	8.92	4576	IMDb
6410	3205	8.80	5094	MyAnimeList
6411	3206	7.10	2771	IMDb
6412	3206	6.92	3074	MyAnimeList
6413	3207	8.31	3323	IMDb
6414	3207	8.11	4729	MyAnimeList
6415	3208	8.36	3076	IMDb
6416	3208	8.12	3504	MyAnimeList
6417	3209	8.79	3414	IMDb
6418	3209	8.58	4777	MyAnimeList
6419	3210	8.96	4568	IMDb
6420	3210	8.85	6253	MyAnimeList
6421	3211	8.75	3262	IMDb
6422	3211	8.64	3796	MyAnimeList
6423	3212	8.42	3969	IMDb
6424	3212	8.26	4821	MyAnimeList
6425	3213	9.00	3001	IMDb
6426	3213	8.79	3647	MyAnimeList
6427	3214	8.32	3429	IMDb
6428	3214	8.26	4368	MyAnimeList
6429	3215	7.10	3840	IMDb
6430	3215	7.05	4625	MyAnimeList
6431	3216	8.60	3358	IMDb
6432	3216	8.48	4386	MyAnimeList
6433	3217	8.66	3772	IMDb
6434	3217	8.56	4374	MyAnimeList
6435	3218	8.87	3321	IMDb
6436	3218	8.69	4139	MyAnimeList
6437	3219	9.40	3421	IMDb
6438	3219	9.34	4740	MyAnimeList
6439	3220	8.47	2238	IMDb
6440	3220	8.38	2828	MyAnimeList
6441	3221	8.68	2989	IMDb
6442	3221	8.51	4228	MyAnimeList
6443	3222	7.90	3087	IMDb
6444	3222	7.72	4554	MyAnimeList
6445	3223	8.75	2434	IMDb
6446	3223	8.69	2938	MyAnimeList
6447	3224	7.92	2341	IMDb
6448	3224	7.79	3356	MyAnimeList
6449	3225	8.00	2985	IMDb
6450	3225	7.84	3289	MyAnimeList
6451	3226	8.47	2544	IMDb
6452	3226	8.25	2978	MyAnimeList
6453	3227	8.77	2900	IMDb
6454	3227	8.53	3788	MyAnimeList
6455	3228	8.24	3294	IMDb
6456	3228	8.08	3707	MyAnimeList
6457	3229	8.13	2389	IMDb
6458	3229	8.07	3293	MyAnimeList
6459	3230	8.46	2598	IMDb
6460	3230	8.38	3451	MyAnimeList
6461	3231	8.51	3244	IMDb
6462	3231	8.38	3774	MyAnimeList
6463	3232	8.11	2783	IMDb
6464	3232	7.92	3471	MyAnimeList
6465	3233	8.56	2944	IMDb
6466	3233	8.47	3602	MyAnimeList
6467	3234	8.61	2282	IMDb
6468	3234	8.39	3260	MyAnimeList
6469	3235	8.15	3618	IMDb
6470	3235	8.02	4493	MyAnimeList
6471	3236	8.59	3285	IMDb
6472	3236	8.37	3669	MyAnimeList
6473	3237	8.26	2500	IMDb
6474	3237	8.07	3089	MyAnimeList
6475	3238	8.52	2596	IMDb
6476	3238	8.28	3802	MyAnimeList
6477	3239	7.90	2285	IMDb
6478	3239	7.77	2889	MyAnimeList
6479	3240	8.14	2591	IMDb
6480	3240	7.97	3694	MyAnimeList
6481	3241	8.35	3523	IMDb
6482	3241	8.15	4905	MyAnimeList
6483	3242	8.23	2985	IMDb
6484	3242	8.08	3496	MyAnimeList
6485	3243	8.80	2652	IMDb
6486	3243	8.56	3411	MyAnimeList
6487	3244	8.66	2251	IMDb
6488	3244	8.47	2509	MyAnimeList
6489	3245	8.53	2245	IMDb
6490	3245	8.31	2683	MyAnimeList
6491	3246	8.64	2378	IMDb
6492	3246	8.44	2953	MyAnimeList
6493	3247	8.56	2448	IMDb
6494	3247	8.45	3386	MyAnimeList
6495	3248	8.15	2397	IMDb
6496	3248	8.07	2734	MyAnimeList
6497	3249	7.87	2937	IMDb
6498	3249	7.71	4078	MyAnimeList
6499	3250	8.52	2858	IMDb
6500	3250	8.35	3370	MyAnimeList
6501	3251	8.34	2982	IMDb
6502	3251	8.25	3538	MyAnimeList
6503	3252	8.16	2541	IMDb
6504	3252	8.06	3691	MyAnimeList
6505	3253	8.58	3114	IMDb
6506	3253	8.34	4569	MyAnimeList
6507	3254	8.36	2801	IMDb
6508	3254	8.16	3447	MyAnimeList
6509	3255	8.15	2740	IMDb
6510	3255	8.00	3460	MyAnimeList
6511	3256	8.30	3315	IMDb
6512	3256	8.07	3660	MyAnimeList
6513	3257	7.95	3253	IMDb
6514	3257	7.70	3616	MyAnimeList
6515	3258	7.88	3193	IMDb
6516	3258	7.81	3675	MyAnimeList
6517	3259	8.72	3401	IMDb
6518	3259	8.62	4254	MyAnimeList
6519	3260	8.60	3085	IMDb
6520	3260	8.50	3743	MyAnimeList
6521	3261	7.60	2684	IMDb
6522	3261	7.41	3398	MyAnimeList
6523	3262	6.68	3538	IMDb
6524	3262	6.59	4412	MyAnimeList
6525	3263	7.42	2708	IMDb
6526	3263	7.36	3315	MyAnimeList
6527	3264	6.75	2690	IMDb
6528	3264	6.59	3789	MyAnimeList
6529	3265	6.95	3399	IMDb
6530	3265	6.85	4278	MyAnimeList
6531	3266	7.13	3908	IMDb
6532	3266	6.96	5481	MyAnimeList
6533	3267	7.06	2770	IMDb
6534	3267	6.87	4090	MyAnimeList
6535	3268	7.25	3342	IMDb
6536	3268	7.19	4279	MyAnimeList
6537	3269	7.00	3193	IMDb
6538	3269	6.93	4704	MyAnimeList
6539	3270	7.33	3941	IMDb
6540	3270	7.22	5154	MyAnimeList
6541	3271	7.06	3753	IMDb
6542	3271	6.84	5074	MyAnimeList
6543	3272	7.41	3055	IMDb
6544	3272	7.26	3843	MyAnimeList
6545	3273	7.09	3828	IMDb
6546	3273	7.03	5272	MyAnimeList
6547	3274	6.79	2699	IMDb
6548	3274	6.58	2988	MyAnimeList
6549	3275	6.72	2808	IMDb
6550	3275	6.47	3673	MyAnimeList
6551	3276	6.87	3145	IMDb
6552	3276	6.64	3570	MyAnimeList
6553	3277	7.50	2526	IMDb
6554	3277	7.42	3238	MyAnimeList
6555	3278	6.98	3750	IMDb
6556	3278	6.91	4388	MyAnimeList
6557	3279	6.89	4010	IMDb
6558	3279	6.77	5722	MyAnimeList
6559	3280	7.16	2792	IMDb
6560	3280	7.00	3613	MyAnimeList
6561	3281	7.48	3203	IMDb
6562	3281	7.32	4679	MyAnimeList
6563	3282	7.26	4157	IMDb
6564	3282	7.04	5055	MyAnimeList
6565	3283	7.59	2677	IMDb
6566	3283	7.48	3538	MyAnimeList
6567	3284	7.43	4159	IMDb
6568	3284	7.22	5144	MyAnimeList
6569	3285	6.90	3951	IMDb
6570	3285	6.67	5510	MyAnimeList
6571	3286	7.56	3174	IMDb
6572	3286	7.47	4310	MyAnimeList
6573	3287	7.64	2691	IMDb
6574	3287	7.57	3358	MyAnimeList
6575	3288	7.50	4508	IMDb
6576	3288	7.35	6749	MyAnimeList
6577	3289	7.54	3452	IMDb
6578	3289	7.38	5088	MyAnimeList
6579	3290	7.91	3385	IMDb
6580	3290	7.70	4268	MyAnimeList
6581	3291	8.02	4746	IMDb
6582	3291	7.89	6406	MyAnimeList
6583	3292	8.30	4180	IMDb
6584	3292	8.08	5671	MyAnimeList
6585	3293	8.18	4218	IMDb
6586	3293	7.98	6081	MyAnimeList
6587	3294	7.97	3167	IMDb
6588	3294	7.76	4217	MyAnimeList
6589	3295	8.01	3170	IMDb
6590	3295	7.85	3860	MyAnimeList
6591	3296	8.31	4007	IMDb
6592	3296	8.10	5781	MyAnimeList
6593	3297	8.32	3094	IMDb
6594	3297	8.10	4402	MyAnimeList
6595	3298	8.21	4417	IMDb
6596	3298	8.07	5855	MyAnimeList
6597	3299	7.53	4111	IMDb
6598	3299	7.48	5439	MyAnimeList
6599	3300	8.08	3785	IMDb
6600	3300	7.95	5513	MyAnimeList
6601	3301	7.64	3307	IMDb
6602	3301	7.48	4953	MyAnimeList
6603	3302	8.05	3525	IMDb
6604	3302	7.87	5157	MyAnimeList
6605	3303	8.32	3910	IMDb
6606	3303	8.14	5178	MyAnimeList
6607	3304	6.30	4501	IMDb
6608	3304	6.19	4956	MyAnimeList
6609	3305	7.86	4193	IMDb
6610	3305	7.61	6125	MyAnimeList
6611	3306	7.89	2939	IMDb
6612	3306	7.68	4154	MyAnimeList
6613	3307	8.20	3958	IMDb
6614	3307	8.12	5400	MyAnimeList
6615	3308	8.00	4014	IMDb
6616	3308	7.88	5427	MyAnimeList
6617	3309	7.68	3992	IMDb
6618	3309	7.47	4548	MyAnimeList
6619	3310	8.31	4397	IMDb
6620	3310	8.10	5388	MyAnimeList
6621	3311	8.35	3117	IMDb
6622	3311	8.13	4397	MyAnimeList
6623	3312	7.62	4043	IMDb
6624	3312	7.42	5821	MyAnimeList
6625	3313	8.33	4572	IMDb
6626	3313	8.11	5329	MyAnimeList
6627	3314	7.48	4202	IMDb
6628	3314	7.33	5631	MyAnimeList
6629	3315	7.85	4856	IMDb
6630	3315	7.78	7244	MyAnimeList
6631	3316	7.67	3040	IMDb
6632	3316	7.58	4088	MyAnimeList
6633	3317	8.25	2930	IMDb
6634	3317	8.01	3662	MyAnimeList
6635	3318	6.30	4163	IMDb
6636	3318	6.23	5628	MyAnimeList
6637	3319	8.17	2987	IMDb
6638	3319	8.04	3497	MyAnimeList
6639	3320	7.66	4033	IMDb
6640	3320	7.52	5099	MyAnimeList
6641	3321	8.17	3316	IMDb
6642	3321	8.06	3669	MyAnimeList
6643	3322	7.90	3437	IMDb
6644	3322	7.82	4762	MyAnimeList
6645	3323	7.61	3678	IMDb
6646	3323	7.39	5033	MyAnimeList
6647	3324	7.80	3979	IMDb
6648	3324	7.73	5765	MyAnimeList
6649	3325	8.26	4707	IMDb
6650	3325	8.03	7026	MyAnimeList
6651	3326	8.36	3012	IMDb
6652	3326	8.15	3340	MyAnimeList
6653	3327	8.11	3400	IMDb
6654	3327	7.87	4009	MyAnimeList
6655	3328	7.56	3142	IMDb
6656	3328	7.32	3905	MyAnimeList
6657	3329	7.67	4693	IMDb
6658	3329	7.54	6039	MyAnimeList
6659	3330	7.92	3285	IMDb
6660	3330	7.67	4806	MyAnimeList
6661	3331	7.93	3203	IMDb
6662	3331	7.80	3803	MyAnimeList
6663	3332	8.64	4819	IMDb
6664	3332	8.53	6202	MyAnimeList
6665	3333	9.10	4832	IMDb
6666	3333	9.01	6180	MyAnimeList
6667	3334	8.69	4650	IMDb
6668	3334	8.52	6465	MyAnimeList
6669	3335	8.72	3966	IMDb
6670	3335	8.50	4829	MyAnimeList
6671	3336	7.00	5998	IMDb
6672	3336	6.86	7280	MyAnimeList
6673	3337	7.00	5032	IMDb
6674	3337	6.81	7209	MyAnimeList
6675	3338	8.68	6289	IMDb
6676	3338	8.45	8781	MyAnimeList
6677	3339	8.66	6256	IMDb
6678	3339	8.59	8968	MyAnimeList
6679	3340	9.01	6200	IMDb
6680	3340	8.84	8871	MyAnimeList
6681	3341	8.36	5211	IMDb
6682	3341	8.12	6089	MyAnimeList
6683	3342	8.87	5137	IMDb
6684	3342	8.67	6896	MyAnimeList
6685	3343	8.58	6021	IMDb
6686	3343	8.36	7922	MyAnimeList
6687	3344	8.98	4307	IMDb
6688	3344	8.79	5286	MyAnimeList
6689	3345	7.00	4444	IMDb
6690	3345	6.80	6594	MyAnimeList
6691	3346	7.00	5914	IMDb
6692	3346	6.83	8206	MyAnimeList
6693	3347	8.82	6465	IMDb
6694	3347	8.68	8921	MyAnimeList
6695	3348	9.06	4462	IMDb
6696	3348	8.93	6300	MyAnimeList
6697	3349	8.92	4803	IMDb
6698	3349	8.87	6321	MyAnimeList
6699	3350	8.97	4316	IMDb
6700	3350	8.79	5313	MyAnimeList
6701	3351	9.11	5631	IMDb
6702	3351	8.93	6227	MyAnimeList
6703	3352	9.11	6313	IMDb
6704	3352	8.92	7966	MyAnimeList
6705	3353	8.25	5559	IMDb
6706	3353	8.01	6276	MyAnimeList
6707	3354	8.49	4890	IMDb
6708	3354	8.35	6541	MyAnimeList
6709	3355	7.00	5399	IMDb
6710	3355	6.80	6518	MyAnimeList
6711	3356	8.75	4602	IMDb
6712	3356	8.59	5091	MyAnimeList
6713	3357	9.02	3939	IMDb
6714	3357	8.90	4386	MyAnimeList
6715	3358	8.87	5588	IMDb
6716	3358	8.71	8326	MyAnimeList
6717	3359	8.83	5179	IMDb
6718	3359	8.72	5966	MyAnimeList
6719	3360	8.50	5781	IMDb
6720	3360	8.35	7814	MyAnimeList
6721	3361	8.45	5032	IMDb
6722	3361	8.29	6456	MyAnimeList
6723	3362	9.04	5675	IMDb
6724	3362	8.90	7052	MyAnimeList
6725	3363	9.02	4900	IMDb
6726	3363	8.89	5774	MyAnimeList
6727	3364	8.80	3909	IMDb
6728	3364	8.63	4729	MyAnimeList
6729	3365	9.09	4007	IMDb
6730	3365	8.91	5967	MyAnimeList
6731	3366	8.68	4855	IMDb
6732	3366	8.60	6551	MyAnimeList
6733	3367	8.66	5736	IMDb
6734	3367	8.58	8223	MyAnimeList
6735	3368	8.72	5143	IMDb
6736	3368	8.52	7283	MyAnimeList
6737	3369	8.82	3841	IMDb
6738	3369	8.64	5273	MyAnimeList
6739	3370	8.53	5676	IMDb
6740	3370	8.30	7750	MyAnimeList
6741	3371	8.89	4870	IMDb
6742	3371	8.69	6003	MyAnimeList
6743	3372	8.22	5616	IMDb
6744	3372	8.14	8198	MyAnimeList
6745	3373	8.88	6090	IMDb
6746	3373	8.78	7143	MyAnimeList
6747	3374	8.61	4880	IMDb
6748	3374	8.53	6981	MyAnimeList
6749	3375	8.35	4491	IMDb
6750	3375	8.11	6167	MyAnimeList
6751	3376	8.98	5924	IMDb
6752	3376	8.76	7042	MyAnimeList
6753	3377	8.69	6220	IMDb
6754	3377	8.53	7098	MyAnimeList
6755	3378	8.43	5646	IMDb
6756	3378	8.20	6632	MyAnimeList
6757	3379	8.86	6300	IMDb
6758	3379	8.77	9311	MyAnimeList
6759	3380	9.09	4293	IMDb
6760	3380	8.85	5102	MyAnimeList
6761	3381	8.50	5444	IMDb
6762	3381	8.31	6210	MyAnimeList
6763	3382	9.06	4120	IMDb
6764	3382	8.87	5140	MyAnimeList
6765	3383	7.00	5544	IMDb
6766	3383	6.85	8218	MyAnimeList
6767	3384	8.71	3881	IMDb
6768	3384	8.60	5026	MyAnimeList
6769	3385	8.96	4431	IMDb
6770	3385	8.87	5987	MyAnimeList
6771	3386	8.81	5192	IMDb
6772	3386	8.64	7634	MyAnimeList
6773	3387	8.63	5118	IMDb
6774	3387	8.57	6697	MyAnimeList
6775	3388	9.11	4550	IMDb
6776	3388	9.05	6531	MyAnimeList
6777	3389	8.85	4698	IMDb
6778	3389	8.71	5781	MyAnimeList
6779	3390	8.29	3865	IMDb
6780	3390	8.09	4817	MyAnimeList
6781	3391	8.81	5623	IMDb
6782	3391	8.66	8087	MyAnimeList
6783	3392	8.47	4189	IMDb
6784	3392	8.33	6034	MyAnimeList
6785	3393	8.02	5975	IMDb
6786	3393	7.92	8595	MyAnimeList
6787	3394	8.64	5192	IMDb
6788	3394	8.57	7684	MyAnimeList
6789	3395	8.72	3687	IMDb
6790	3395	8.60	4729	MyAnimeList
6791	3396	8.56	5946	IMDb
6792	3396	8.49	7947	MyAnimeList
6793	3397	8.42	3748	IMDb
6794	3397	8.22	4320	MyAnimeList
6795	3398	8.43	4272	IMDb
6796	3398	8.35	6142	MyAnimeList
6797	3399	8.48	5719	IMDb
6798	3399	8.36	6663	MyAnimeList
6799	3400	8.11	4418	IMDb
6800	3400	7.90	6290	MyAnimeList
6801	3401	8.38	3744	IMDb
6802	3401	8.27	5275	MyAnimeList
6803	3402	8.46	5560	IMDb
6804	3402	8.32	7099	MyAnimeList
6805	3403	8.26	4014	IMDb
6806	3403	8.11	4957	MyAnimeList
6807	3404	8.30	5433	IMDb
6808	3404	8.12	7152	MyAnimeList
6809	3405	8.30	5056	IMDb
6810	3405	8.06	7172	MyAnimeList
6811	3406	8.28	5363	IMDb
6812	3406	8.11	6280	MyAnimeList
6813	3407	8.10	5971	IMDb
6814	3407	7.87	8879	MyAnimeList
6815	3408	8.74	4659	IMDb
6816	3408	8.62	5378	MyAnimeList
6817	3409	8.78	5784	IMDb
6818	3409	8.72	8217	MyAnimeList
6819	3410	8.33	4168	IMDb
6820	3410	8.15	4971	MyAnimeList
6821	3411	8.88	3924	IMDb
6822	3411	8.65	5702	MyAnimeList
6823	3412	8.76	5578	IMDb
6824	3412	8.54	6290	MyAnimeList
6825	3413	7.99	4441	IMDb
6826	3413	7.93	5247	MyAnimeList
6827	3414	8.58	4974	IMDb
6828	3414	8.49	5671	MyAnimeList
6829	3415	8.27	5706	IMDb
6830	3415	8.12	7150	MyAnimeList
6831	3416	8.53	6062	IMDb
6832	3416	8.38	7879	MyAnimeList
6833	3417	8.78	6051	IMDb
6834	3417	8.69	7742	MyAnimeList
6835	3418	8.58	4691	IMDb
6836	3418	8.34	6366	MyAnimeList
6837	3419	8.12	3615	IMDb
6838	3419	8.00	4721	MyAnimeList
6839	3420	8.67	4015	IMDb
6840	3420	8.55	4752	MyAnimeList
6841	3421	8.88	4901	IMDb
6842	3421	8.67	5730	MyAnimeList
6843	3422	8.49	5620	IMDb
6844	3422	8.29	6610	MyAnimeList
6845	3423	8.04	4095	IMDb
6846	3423	7.96	5882	MyAnimeList
6847	3424	7.99	4354	IMDb
6848	3424	7.92	5446	MyAnimeList
6849	3425	7.99	3822	IMDb
6850	3425	7.89	4605	MyAnimeList
6851	3426	8.13	5375	IMDb
6852	3426	7.99	5964	MyAnimeList
6853	3427	8.14	4767	IMDb
6854	3427	7.99	5409	MyAnimeList
6855	3428	8.41	5547	IMDb
6856	3428	8.18	7166	MyAnimeList
6857	3429	8.28	5448	IMDb
6858	3429	8.16	7360	MyAnimeList
6859	3430	8.43	4537	IMDb
6860	3430	8.21	6700	MyAnimeList
6861	3431	8.19	10148	IMDb
6862	3431	8.04	14310	MyAnimeList
6863	3432	8.51	9340	IMDb
6864	3432	8.28	12342	MyAnimeList
6865	3433	8.57	9041	IMDb
6866	3433	8.41	10602	MyAnimeList
6867	3434	8.29	7711	IMDb
6868	3434	8.15	8677	MyAnimeList
6869	3435	8.53	8090	IMDb
6870	3435	8.32	11255	MyAnimeList
6871	3436	8.75	10328	IMDb
6872	3436	8.51	15313	MyAnimeList
6873	3437	8.75	8714	IMDb
6874	3437	8.67	11595	MyAnimeList
6875	3438	8.41	10129	IMDb
6876	3438	8.21	14713	MyAnimeList
6877	3439	8.78	10707	IMDb
6878	3439	8.57	14592	MyAnimeList
6879	3440	8.43	10254	IMDb
6880	3440	8.33	13537	MyAnimeList
6881	3441	8.48	7935	IMDb
6882	3441	8.30	10958	MyAnimeList
6883	3442	8.49	9947	IMDb
6884	3442	8.26	11750	MyAnimeList
6885	3443	9.50	12020	IMDb
6886	3443	9.37	15573	MyAnimeList
6887	3444	9.59	14947	IMDb
6888	3444	9.36	17750	MyAnimeList
6889	3445	9.74	11896	IMDb
6890	3445	9.50	15802	MyAnimeList
6891	3446	9.23	11651	IMDb
6892	3446	9.02	16427	MyAnimeList
6893	3447	9.55	14864	IMDb
6894	3447	9.46	19007	MyAnimeList
6895	3448	9.76	15789	IMDb
6896	3448	9.62	18547	MyAnimeList
6897	3449	9.14	10396	IMDb
6898	3449	9.08	12460	MyAnimeList
6899	3450	9.83	13115	IMDb
6900	3450	9.67	17037	MyAnimeList
6901	3451	9.09	13264	IMDb
6902	3451	8.86	16324	MyAnimeList
6903	3452	9.52	13727	IMDb
6904	3452	9.29	16434	MyAnimeList
6905	3453	9.50	15460	IMDb
6906	3453	9.30	17615	MyAnimeList
6907	3454	9.90	12628	IMDb
6908	3454	9.69	18249	MyAnimeList
6909	3455	8.40	9400	IMDb
6910	3455	8.17	11337	MyAnimeList
6911	3456	8.40	11902	IMDb
6912	3456	8.16	17304	MyAnimeList
6913	3457	8.37	11321	IMDb
6914	3457	8.21	14034	MyAnimeList
6915	3458	8.08	12673	IMDb
6916	3458	7.89	15827	MyAnimeList
6917	3459	8.36	9466	IMDb
6918	3459	8.18	11905	MyAnimeList
6919	3460	7.94	13238	IMDb
6920	3460	7.74	19844	MyAnimeList
6921	3461	8.60	9566	IMDb
6922	3461	8.49	11678	MyAnimeList
6923	3462	8.75	12127	IMDb
6924	3462	8.54	17488	MyAnimeList
6925	3463	8.42	9032	IMDb
6926	3463	8.36	12952	MyAnimeList
6927	3464	8.03	9613	IMDb
6928	3464	7.83	14029	MyAnimeList
6929	3465	8.70	8531	IMDb
6930	3465	8.62	11353	MyAnimeList
6931	3466	8.61	12614	IMDb
6932	3466	8.44	15632	MyAnimeList
6933	3467	8.28	10148	IMDb
6934	3467	8.13	13816	MyAnimeList
6935	3468	8.95	9513	IMDb
6936	3468	8.78	11211	MyAnimeList
6937	3469	6.28	8125	IMDb
6938	3469	6.14	9621	MyAnimeList
6939	3470	6.84	6723	IMDb
6940	3470	6.60	7785	MyAnimeList
6941	3471	6.33	6975	IMDb
6942	3471	6.25	8250	MyAnimeList
6943	3472	6.39	9304	IMDb
6944	3472	6.20	11947	MyAnimeList
6945	3473	6.72	9188	IMDb
6946	3473	6.66	12333	MyAnimeList
6947	3474	6.98	6707	IMDb
6948	3474	6.91	8458	MyAnimeList
6949	3475	6.40	7105	IMDb
6950	3475	6.33	9866	MyAnimeList
6951	3476	6.70	9461	IMDb
6952	3476	6.52	13909	MyAnimeList
6953	3477	6.99	10371	IMDb
6954	3477	6.90	13992	MyAnimeList
6955	3478	7.35	6480	IMDb
6956	3478	7.19	8246	MyAnimeList
6957	3479	6.98	8649	IMDb
6958	3479	6.80	11089	MyAnimeList
6959	3480	7.80	8474	IMDb
6960	3480	7.59	9672	MyAnimeList
6961	3481	7.70	6494	IMDb
6962	3481	7.63	7882	MyAnimeList
6963	3482	7.72	7994	IMDb
6964	3482	7.54	9243	MyAnimeList
6965	3483	7.30	5472	IMDb
6966	3483	7.12	8168	MyAnimeList
6967	3484	7.12	6512	IMDb
6968	3484	7.04	9351	MyAnimeList
6969	3485	7.54	8060	IMDb
6970	3485	7.42	11985	MyAnimeList
6971	3486	7.66	8580	IMDb
6972	3486	7.60	11984	MyAnimeList
6973	3487	7.60	8452	IMDb
6974	3487	7.51	11552	MyAnimeList
6975	3488	7.54	5919	IMDb
6976	3488	7.35	7686	MyAnimeList
6977	3489	7.00	5803	IMDb
6978	3489	6.76	6658	MyAnimeList
6979	3490	7.24	7025	IMDb
6980	3490	7.12	8645	MyAnimeList
6981	3491	7.32	6587	IMDb
6982	3491	7.09	7804	MyAnimeList
6983	3492	7.01	8961	IMDb
6984	3492	6.78	12647	MyAnimeList
6985	3493	7.00	9142	IMDb
6986	3493	6.76	11601	MyAnimeList
6987	3494	7.32	6045	IMDb
6988	3494	7.22	7846	MyAnimeList
6989	3495	7.04	7680	IMDb
6990	3495	6.98	10656	MyAnimeList
6991	3496	7.89	7052	IMDb
6992	3496	7.67	7820	MyAnimeList
6993	3497	7.19	5913	IMDb
6994	3497	7.08	8041	MyAnimeList
6995	3498	7.83	6720	IMDb
6996	3498	7.73	9714	MyAnimeList
6997	3499	7.76	7999	IMDb
6998	3499	7.58	9508	MyAnimeList
6999	3500	7.65	6507	IMDb
7000	3500	7.55	7482	MyAnimeList
7001	3501	7.56	8835	IMDb
7002	3501	7.43	11472	MyAnimeList
7003	3502	8.22	7832	IMDb
7004	3502	8.10	11412	MyAnimeList
7005	3503	7.65	5682	IMDb
7006	3503	7.51	7789	MyAnimeList
7007	3504	8.32	6228	IMDb
7008	3504	8.18	7280	MyAnimeList
7009	3505	7.61	6595	IMDb
7010	3505	7.54	9461	MyAnimeList
7011	3506	7.62	6440	IMDb
7012	3506	7.55	8513	MyAnimeList
7013	3507	8.10	7678	IMDb
7014	3507	7.95	8564	MyAnimeList
7015	3508	7.41	8068	IMDb
7016	3508	7.20	10662	MyAnimeList
7017	3509	7.47	6319	IMDb
7018	3509	7.27	7178	MyAnimeList
7019	3510	7.53	6720	IMDb
7020	3510	7.37	8781	MyAnimeList
7021	3511	8.14	7245	IMDb
7022	3511	8.00	8398	MyAnimeList
7023	3512	7.41	7414	IMDb
7024	3512	7.17	10244	MyAnimeList
7025	3513	7.82	5626	IMDb
7026	3513	7.76	7207	MyAnimeList
7027	3514	7.61	6535	IMDb
7028	3514	7.51	7396	MyAnimeList
7029	3515	7.42	7927	IMDb
7030	3515	7.30	10402	MyAnimeList
7031	3516	7.64	5983	IMDb
7032	3516	7.43	7000	MyAnimeList
7033	3517	8.04	5044	IMDb
7034	3517	7.88	5915	MyAnimeList
7035	3518	7.88	6760	IMDb
7036	3518	7.76	8587	MyAnimeList
7037	3519	7.78	5825	IMDb
7038	3519	7.72	6688	MyAnimeList
7039	3520	7.39	5638	IMDb
7040	3520	7.21	8168	MyAnimeList
7041	3521	7.57	6332	IMDb
7042	3521	7.36	9293	MyAnimeList
7043	3522	7.79	5826	IMDb
7044	3522	7.65	7325	MyAnimeList
7045	3523	8.15	5229	IMDb
7046	3523	7.98	6849	MyAnimeList
7047	3524	8.16	7345	IMDb
7048	3524	8.01	8173	MyAnimeList
7049	3525	8.30	6334	IMDb
7050	3525	8.16	7754	MyAnimeList
7051	3526	7.69	6969	IMDb
7052	3526	7.49	9882	MyAnimeList
7053	3527	7.43	6966	IMDb
7054	3527	7.25	8009	MyAnimeList
7055	3528	7.62	5026	IMDb
7056	3528	7.44	6705	MyAnimeList
7057	3529	7.89	8170	IMDb
7058	3529	7.83	11323	MyAnimeList
7059	3530	8.09	7885	IMDb
7060	3530	7.91	9523	MyAnimeList
7061	3531	7.38	5810	IMDb
7062	3531	7.13	6543	MyAnimeList
7063	3532	8.12	5104	IMDb
7064	3532	7.95	6638	MyAnimeList
7065	3533	8.14	5974	IMDb
7066	3533	7.92	8534	MyAnimeList
7067	3534	8.25	6306	IMDb
7068	3534	8.08	9433	MyAnimeList
7069	3535	7.98	7169	IMDb
7070	3535	7.89	9578	MyAnimeList
7071	3536	8.02	7734	IMDb
7072	3536	7.89	10229	MyAnimeList
7073	3537	7.66	6361	IMDb
7074	3537	7.53	7250	MyAnimeList
7075	3538	7.58	5937	IMDb
7076	3538	7.52	7670	MyAnimeList
7077	3539	7.63	5755	IMDb
7078	3539	7.55	7072	MyAnimeList
7079	3540	7.55	7473	IMDb
7080	3540	7.31	10222	MyAnimeList
7081	3541	7.94	6947	IMDb
7082	3541	7.71	10408	MyAnimeList
7083	3542	7.80	5009	IMDb
7084	3542	7.61	7335	MyAnimeList
7085	3543	7.54	6428	IMDb
7086	3543	7.29	8768	MyAnimeList
7087	3544	7.40	6553	IMDb
7088	3544	7.25	9357	MyAnimeList
7089	3545	7.89	5544	IMDb
7090	3545	7.82	6220	MyAnimeList
7091	3546	7.53	7228	IMDb
7092	3546	7.47	10273	MyAnimeList
7093	3547	7.97	5284	IMDb
7094	3547	7.73	7791	MyAnimeList
7095	3548	8.27	7685	IMDb
7096	3548	8.17	10557	MyAnimeList
7097	3549	8.47	6909	IMDb
7098	3549	8.30	10045	MyAnimeList
7099	3550	8.49	6489	IMDb
7100	3550	8.41	7428	MyAnimeList
7101	3551	9.30	12230	IMDb
7102	3551	9.10	16082	MyAnimeList
7103	3552	8.97	12240	IMDb
7104	3552	8.73	15952	MyAnimeList
7105	3553	9.15	11668	IMDb
7106	3553	8.91	17166	MyAnimeList
7107	3554	9.22	8898	IMDb
7108	3554	9.14	12485	MyAnimeList
7109	3555	8.80	11813	IMDb
7110	3555	8.68	15419	MyAnimeList
7111	3556	9.25	10249	IMDb
7112	3556	9.11	13351	MyAnimeList
7113	3557	8.79	7418	IMDb
7114	3557	8.71	10568	MyAnimeList
7115	3558	8.62	7596	IMDb
7116	3558	8.48	9793	MyAnimeList
7117	3559	8.47	11623	IMDb
7118	3559	8.25	14553	MyAnimeList
7119	3560	8.46	10374	IMDb
7120	3560	8.39	14100	MyAnimeList
7121	3561	8.84	8158	IMDb
7122	3561	8.61	11174	MyAnimeList
7123	3562	9.32	11364	IMDb
7124	3562	9.15	14425	MyAnimeList
7125	3563	5.63	4766	IMDb
7126	3563	5.43	5990	MyAnimeList
7127	3564	5.67	6310	IMDb
7128	3564	5.45	8618	MyAnimeList
7129	3565	4.83	4448	IMDb
7130	3565	4.71	6162	MyAnimeList
7131	3566	5.02	6667	IMDb
7132	3566	4.81	8463	MyAnimeList
7133	3567	5.11	4450	IMDb
7134	3567	4.88	6038	MyAnimeList
7135	3568	4.95	5163	IMDb
7136	3568	4.72	7106	MyAnimeList
7137	3569	5.30	5309	IMDb
7138	3569	5.17	6067	MyAnimeList
7139	3570	5.66	6045	IMDb
7140	3570	5.44	8242	MyAnimeList
7141	3571	5.38	4859	IMDb
7142	3571	5.20	7064	MyAnimeList
7143	3572	5.65	6404	IMDb
7144	3572	5.54	8606	MyAnimeList
7145	3573	5.14	5058	IMDb
7146	3573	5.04	6801	MyAnimeList
\.


--
-- Data for Name: emissora; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.emissora (id_emissora, nome, horario_exibicao) FROM stdin;
1	Fuji TV	Domingo 09:30
2	TV Tokyo	Quinta-feira 19:30
3	Nippon TV	Terca-feira 00:59
4	MBS	Domingo 17:00
5	Tokyo MX	Sabado 00:30
6	TV Asahi	Sabado 19:00
\.


--
-- Data for Name: episodio; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.episodio (id_episodio, id_arco, id_emissora, numero_geral, titulo_episodio, data_exibicao, tipo_canonico, id_personagem, id_anime, id_episodio_estreia, nome, faccao) FROM stdin;
1	1	1	1	East Blue - Episodio 1	1999-10-20	Canonico	\N	\N	\N	\N	\N
2	1	1	2	East Blue - Episodio 2	1999-10-27	Canonico	\N	\N	\N	\N	\N
3	1	1	3	East Blue - Episodio 3	1999-11-03	Canonico	\N	\N	\N	\N	\N
4	1	1	4	East Blue - Episodio 4	1999-11-10	Canonico	\N	\N	\N	\N	\N
5	1	1	5	East Blue - Episodio 5	1999-11-17	Canonico	\N	\N	\N	\N	\N
6	1	1	6	East Blue - Episodio 6	1999-11-24	Canonico	\N	\N	\N	\N	\N
7	1	1	7	East Blue - Episodio 7	1999-12-01	Canonico	\N	\N	\N	\N	\N
8	1	1	8	East Blue - Episodio 8	1999-12-08	Canonico	\N	\N	\N	\N	\N
9	1	1	9	East Blue - Episodio 9	1999-12-15	Canonico	\N	\N	\N	\N	\N
10	1	1	10	East Blue - Episodio 10	1999-12-22	Canonico	\N	\N	\N	\N	\N
11	1	1	11	East Blue - Episodio 11	1999-12-29	Canonico	\N	\N	\N	\N	\N
12	1	1	12	East Blue - Episodio 12	2000-01-05	Canonico	\N	\N	\N	\N	\N
13	1	1	13	East Blue - Episodio 13	2000-01-12	Canonico	\N	\N	\N	\N	\N
14	1	1	14	East Blue - Episodio 14	2000-01-19	Canonico	\N	\N	\N	\N	\N
15	1	1	15	East Blue - Episodio 15	2000-01-26	Canonico	\N	\N	\N	\N	\N
16	1	1	16	East Blue - Episodio 16	2000-02-02	Canonico	\N	\N	\N	\N	\N
17	1	1	17	East Blue - Episodio 17	2000-02-09	Canonico	\N	\N	\N	\N	\N
18	1	1	18	East Blue - Episodio 18	2000-02-16	Canonico	\N	\N	\N	\N	\N
19	1	1	19	East Blue - Episodio 19	2000-02-23	Canonico	\N	\N	\N	\N	\N
20	1	1	20	East Blue - Episodio 20	2000-03-01	Canonico	\N	\N	\N	\N	\N
21	1	1	21	East Blue - Episodio 21	2000-03-08	Filler	\N	\N	\N	\N	\N
22	1	1	22	East Blue - Episodio 22	2000-03-15	Canonico	\N	\N	\N	\N	\N
23	1	1	23	East Blue - Episodio 23	2000-03-22	Canonico	\N	\N	\N	\N	\N
24	1	1	24	East Blue - Episodio 24	2000-03-29	Canonico	\N	\N	\N	\N	\N
25	1	1	25	East Blue - Episodio 25	2000-04-05	Canonico	\N	\N	\N	\N	\N
26	1	1	26	East Blue - Episodio 26	2000-04-12	Filler	\N	\N	\N	\N	\N
27	1	1	27	East Blue - Episodio 27	2000-04-19	Canonico	\N	\N	\N	\N	\N
28	1	1	28	East Blue - Episodio 28	2000-04-26	Canonico	\N	\N	\N	\N	\N
29	1	1	29	East Blue - Episodio 29	2000-05-03	Canonico	\N	\N	\N	\N	\N
30	1	1	30	East Blue - Episodio 30	2000-05-10	Canonico	\N	\N	\N	\N	\N
31	1	1	31	East Blue - Episodio 31	2000-05-17	Canonico	\N	\N	\N	\N	\N
32	1	1	32	East Blue - Episodio 32	2000-05-24	Canonico	\N	\N	\N	\N	\N
33	1	1	33	East Blue - Episodio 33	2000-05-31	Canonico	\N	\N	\N	\N	\N
34	1	1	34	East Blue - Episodio 34	2000-06-07	Canonico	\N	\N	\N	\N	\N
35	1	1	35	East Blue - Episodio 35	2000-06-14	Canonico	\N	\N	\N	\N	\N
36	1	1	36	East Blue - Episodio 36	2000-06-21	Canonico	\N	\N	\N	\N	\N
37	1	1	37	East Blue - Episodio 37	2000-06-28	Canonico	\N	\N	\N	\N	\N
38	1	1	38	East Blue - Episodio 38	2000-07-05	Canonico	\N	\N	\N	\N	\N
39	1	1	39	East Blue - Episodio 39	2000-07-12	Canonico	\N	\N	\N	\N	\N
40	1	1	40	East Blue - Episodio 40	2000-07-19	Canonico	\N	\N	\N	\N	\N
41	1	1	41	East Blue - Episodio 41	2000-07-26	Canonico	\N	\N	\N	\N	\N
42	1	1	42	East Blue - Episodio 42	2000-08-02	Canonico	\N	\N	\N	\N	\N
43	1	1	43	East Blue - Episodio 43	2000-08-09	Canonico	\N	\N	\N	\N	\N
44	1	1	44	East Blue - Episodio 44	2000-08-16	Canonico	\N	\N	\N	\N	\N
45	1	1	45	East Blue - Episodio 45	2000-08-23	Canonico	\N	\N	\N	\N	\N
46	1	1	46	East Blue - Episodio 46	2000-08-30	Canonico	\N	\N	\N	\N	\N
47	1	1	47	East Blue - Episodio 47	2000-09-06	Canonico	\N	\N	\N	\N	\N
48	1	1	48	East Blue - Episodio 48	2000-09-13	Canonico	\N	\N	\N	\N	\N
49	1	1	49	East Blue - Episodio 49	2000-09-20	Canonico	\N	\N	\N	\N	\N
50	1	1	50	East Blue - Episodio 50	2000-09-27	Canonico	\N	\N	\N	\N	\N
51	1	1	51	East Blue - Episodio 51	2000-10-04	Canonico	\N	\N	\N	\N	\N
52	1	1	52	East Blue - Episodio 52	2000-10-11	Canonico	\N	\N	\N	\N	\N
53	1	1	53	East Blue - Episodio 53	2000-10-18	Canonico	\N	\N	\N	\N	\N
54	1	1	54	East Blue - Episodio 54	2000-10-25	Canonico	\N	\N	\N	\N	\N
55	1	1	55	East Blue - Episodio 55	2000-11-01	Canonico	\N	\N	\N	\N	\N
56	1	1	56	East Blue - Episodio 56	2000-11-08	Canonico	\N	\N	\N	\N	\N
57	1	1	57	East Blue - Episodio 57	2000-11-15	Canonico	\N	\N	\N	\N	\N
58	1	1	58	East Blue - Episodio 58	2000-11-22	Canonico	\N	\N	\N	\N	\N
59	1	1	59	East Blue - Episodio 59	2000-11-29	Canonico	\N	\N	\N	\N	\N
60	1	1	60	East Blue - Episodio 60	2000-12-06	Canonico	\N	\N	\N	\N	\N
61	1	1	61	East Blue - Episodio 61	2000-12-13	Canonico	\N	\N	\N	\N	\N
62	2	1	62	Alabasta - Episodio 62	2001-03-21	Canonico	\N	\N	\N	\N	\N
63	2	1	63	Alabasta - Episodio 63	2001-03-28	Canonico	\N	\N	\N	\N	\N
64	2	1	64	Alabasta - Episodio 64	2001-04-04	Canonico	\N	\N	\N	\N	\N
65	2	1	65	Alabasta - Episodio 65	2001-04-11	Canonico	\N	\N	\N	\N	\N
66	2	1	66	Alabasta - Episodio 66	2001-04-18	Canonico	\N	\N	\N	\N	\N
67	2	1	67	Alabasta - Episodio 67	2001-04-25	Canonico	\N	\N	\N	\N	\N
68	2	1	68	Alabasta - Episodio 68	2001-05-02	Canonico	\N	\N	\N	\N	\N
69	2	1	69	Alabasta - Episodio 69	2001-05-09	Canonico	\N	\N	\N	\N	\N
70	2	1	70	Alabasta - Episodio 70	2001-05-16	Canonico	\N	\N	\N	\N	\N
71	2	1	71	Alabasta - Episodio 71	2001-05-23	Canonico	\N	\N	\N	\N	\N
72	2	1	72	Alabasta - Episodio 72	2001-05-30	Canonico	\N	\N	\N	\N	\N
73	2	1	73	Alabasta - Episodio 73	2001-06-06	Canonico	\N	\N	\N	\N	\N
74	2	1	74	Alabasta - Episodio 74	2001-06-13	Canonico	\N	\N	\N	\N	\N
75	2	1	75	Alabasta - Episodio 75	2001-06-20	Filler	\N	\N	\N	\N	\N
76	2	1	76	Alabasta - Episodio 76	2001-06-27	Canonico	\N	\N	\N	\N	\N
77	2	1	77	Alabasta - Episodio 77	2001-07-04	Canonico	\N	\N	\N	\N	\N
78	2	1	78	Alabasta - Episodio 78	2001-07-11	Canonico	\N	\N	\N	\N	\N
79	2	1	79	Alabasta - Episodio 79	2001-07-18	Canonico	\N	\N	\N	\N	\N
80	2	1	80	Alabasta - Episodio 80	2001-07-25	Canonico	\N	\N	\N	\N	\N
81	2	1	81	Alabasta - Episodio 81	2001-08-01	Canonico	\N	\N	\N	\N	\N
82	2	1	82	Alabasta - Episodio 82	2001-08-08	Canonico	\N	\N	\N	\N	\N
83	2	1	83	Alabasta - Episodio 83	2001-08-15	Canonico	\N	\N	\N	\N	\N
84	2	1	84	Alabasta - Episodio 84	2001-08-22	Canonico	\N	\N	\N	\N	\N
85	2	1	85	Alabasta - Episodio 85	2001-08-29	Canonico	\N	\N	\N	\N	\N
86	2	1	86	Alabasta - Episodio 86	2001-09-05	Canonico	\N	\N	\N	\N	\N
87	2	1	87	Alabasta - Episodio 87	2001-09-12	Filler	\N	\N	\N	\N	\N
88	2	1	88	Alabasta - Episodio 88	2001-09-19	Canonico	\N	\N	\N	\N	\N
89	2	1	89	Alabasta - Episodio 89	2001-09-26	Canonico	\N	\N	\N	\N	\N
90	2	1	90	Alabasta - Episodio 90	2001-10-03	Canonico	\N	\N	\N	\N	\N
91	2	1	91	Alabasta - Episodio 91	2001-10-10	Canonico	\N	\N	\N	\N	\N
92	2	1	92	Alabasta - Episodio 92	2001-10-17	Canonico	\N	\N	\N	\N	\N
93	2	1	93	Alabasta - Episodio 93	2001-10-24	Canonico	\N	\N	\N	\N	\N
94	2	1	94	Alabasta - Episodio 94	2001-10-31	Canonico	\N	\N	\N	\N	\N
95	2	1	95	Alabasta - Episodio 95	2001-11-07	Canonico	\N	\N	\N	\N	\N
96	2	1	96	Alabasta - Episodio 96	2001-11-14	Canonico	\N	\N	\N	\N	\N
97	2	1	97	Alabasta - Episodio 97	2001-11-21	Canonico	\N	\N	\N	\N	\N
98	2	1	98	Alabasta - Episodio 98	2001-11-28	Filler	\N	\N	\N	\N	\N
99	2	1	99	Alabasta - Episodio 99	2001-12-05	Canonico	\N	\N	\N	\N	\N
100	2	1	100	Alabasta - Episodio 100	2001-12-12	Canonico	\N	\N	\N	\N	\N
101	2	1	101	Alabasta - Episodio 101	2001-12-19	Canonico	\N	\N	\N	\N	\N
102	2	1	102	Alabasta - Episodio 102	2001-12-26	Canonico	\N	\N	\N	\N	\N
103	2	1	103	Alabasta - Episodio 103	2002-01-02	Canonico	\N	\N	\N	\N	\N
104	2	1	104	Alabasta - Episodio 104	2002-01-09	Canonico	\N	\N	\N	\N	\N
105	2	1	105	Alabasta - Episodio 105	2002-01-16	Canonico	\N	\N	\N	\N	\N
106	2	1	106	Alabasta - Episodio 106	2002-01-23	Canonico	\N	\N	\N	\N	\N
107	2	1	107	Alabasta - Episodio 107	2002-01-30	Canonico	\N	\N	\N	\N	\N
108	2	1	108	Alabasta - Episodio 108	2002-02-06	Canonico	\N	\N	\N	\N	\N
109	2	1	109	Alabasta - Episodio 109	2002-02-13	Canonico	\N	\N	\N	\N	\N
110	2	1	110	Alabasta - Episodio 110	2002-02-20	Canonico	\N	\N	\N	\N	\N
111	2	1	111	Alabasta - Episodio 111	2002-02-27	Canonico	\N	\N	\N	\N	\N
112	2	1	112	Alabasta - Episodio 112	2002-03-06	Canonico	\N	\N	\N	\N	\N
113	2	1	113	Alabasta - Episodio 113	2002-03-13	Canonico	\N	\N	\N	\N	\N
114	2	1	114	Alabasta - Episodio 114	2002-03-20	Canonico	\N	\N	\N	\N	\N
115	2	1	115	Alabasta - Episodio 115	2002-03-27	Canonico	\N	\N	\N	\N	\N
116	2	1	116	Alabasta - Episodio 116	2002-04-03	Canonico	\N	\N	\N	\N	\N
117	2	1	117	Alabasta - Episodio 117	2002-04-10	Canonico	\N	\N	\N	\N	\N
118	2	1	118	Alabasta - Episodio 118	2002-04-17	Canonico	\N	\N	\N	\N	\N
119	2	1	119	Alabasta - Episodio 119	2002-04-24	Canonico	\N	\N	\N	\N	\N
120	2	1	120	Alabasta - Episodio 120	2002-05-01	Canonico	\N	\N	\N	\N	\N
121	2	1	121	Alabasta - Episodio 121	2002-05-08	Canonico	\N	\N	\N	\N	\N
122	2	1	122	Alabasta - Episodio 122	2002-05-15	Canonico	\N	\N	\N	\N	\N
123	2	1	123	Alabasta - Episodio 123	2002-05-22	Canonico	\N	\N	\N	\N	\N
124	2	1	124	Alabasta - Episodio 124	2002-05-29	Canonico	\N	\N	\N	\N	\N
125	2	1	125	Alabasta - Episodio 125	2002-06-05	Canonico	\N	\N	\N	\N	\N
126	2	1	126	Alabasta - Episodio 126	2002-06-12	Canonico	\N	\N	\N	\N	\N
127	2	1	127	Alabasta - Episodio 127	2002-06-19	Canonico	\N	\N	\N	\N	\N
128	2	1	128	Alabasta - Episodio 128	2002-06-26	Canonico	\N	\N	\N	\N	\N
129	2	1	129	Alabasta - Episodio 129	2002-07-03	Canonico	\N	\N	\N	\N	\N
130	2	1	130	Alabasta - Episodio 130	2002-07-10	Canonico	\N	\N	\N	\N	\N
131	2	1	131	Alabasta - Episodio 131	2002-07-17	Canonico	\N	\N	\N	\N	\N
132	2	1	132	Alabasta - Episodio 132	2002-07-24	Canonico	\N	\N	\N	\N	\N
133	2	1	133	Alabasta - Episodio 133	2002-07-31	Canonico	\N	\N	\N	\N	\N
134	2	1	134	Alabasta - Episodio 134	2002-08-07	Canonico	\N	\N	\N	\N	\N
135	2	1	135	Alabasta - Episodio 135	2002-08-14	Canonico	\N	\N	\N	\N	\N
136	3	1	136	Skypiea - Episodio 136	2002-12-08	Canonico	\N	\N	\N	\N	\N
137	3	1	137	Skypiea - Episodio 137	2002-12-15	Canonico	\N	\N	\N	\N	\N
138	3	1	138	Skypiea - Episodio 138	2002-12-22	Canonico	\N	\N	\N	\N	\N
139	3	1	139	Skypiea - Episodio 139	2002-12-29	Canonico	\N	\N	\N	\N	\N
140	3	1	140	Skypiea - Episodio 140	2003-01-05	Canonico	\N	\N	\N	\N	\N
141	3	1	141	Skypiea - Episodio 141	2003-01-12	Canonico	\N	\N	\N	\N	\N
142	3	1	142	Skypiea - Episodio 142	2003-01-19	Canonico	\N	\N	\N	\N	\N
143	3	1	143	Skypiea - Episodio 143	2003-01-26	Canonico	\N	\N	\N	\N	\N
144	3	1	144	Skypiea - Episodio 144	2003-02-02	Canonico	\N	\N	\N	\N	\N
145	3	1	145	Skypiea - Episodio 145	2003-02-09	Canonico	\N	\N	\N	\N	\N
146	3	1	146	Skypiea - Episodio 146	2003-02-16	Canonico	\N	\N	\N	\N	\N
147	3	1	147	Skypiea - Episodio 147	2003-02-23	Canonico	\N	\N	\N	\N	\N
148	3	1	148	Skypiea - Episodio 148	2003-03-02	Canonico	\N	\N	\N	\N	\N
149	3	1	149	Skypiea - Episodio 149	2003-03-09	Canonico	\N	\N	\N	\N	\N
150	3	1	150	Skypiea - Episodio 150	2003-03-16	Canonico	\N	\N	\N	\N	\N
151	3	1	151	Skypiea - Episodio 151	2003-03-23	Canonico	\N	\N	\N	\N	\N
152	3	1	152	Skypiea - Episodio 152	2003-03-30	Canonico	\N	\N	\N	\N	\N
153	3	1	153	Skypiea - Episodio 153	2003-04-06	Canonico	\N	\N	\N	\N	\N
154	3	1	154	Skypiea - Episodio 154	2003-04-13	Canonico	\N	\N	\N	\N	\N
155	3	1	155	Skypiea - Episodio 155	2003-04-20	Canonico	\N	\N	\N	\N	\N
156	3	1	156	Skypiea - Episodio 156	2003-04-27	Canonico	\N	\N	\N	\N	\N
157	3	1	157	Skypiea - Episodio 157	2003-05-04	Canonico	\N	\N	\N	\N	\N
158	3	1	158	Skypiea - Episodio 158	2003-05-11	Canonico	\N	\N	\N	\N	\N
159	3	1	159	Skypiea - Episodio 159	2003-05-18	Canonico	\N	\N	\N	\N	\N
160	3	1	160	Skypiea - Episodio 160	2003-05-25	Canonico	\N	\N	\N	\N	\N
161	3	1	161	Skypiea - Episodio 161	2003-06-01	Canonico	\N	\N	\N	\N	\N
162	3	1	162	Skypiea - Episodio 162	2003-06-08	Canonico	\N	\N	\N	\N	\N
163	3	1	163	Skypiea - Episodio 163	2003-06-15	Canonico	\N	\N	\N	\N	\N
164	3	1	164	Skypiea - Episodio 164	2003-06-22	Canonico	\N	\N	\N	\N	\N
165	3	1	165	Skypiea - Episodio 165	2003-06-29	Canonico	\N	\N	\N	\N	\N
166	3	1	166	Skypiea - Episodio 166	2003-07-06	Canonico	\N	\N	\N	\N	\N
167	3	1	167	Skypiea - Episodio 167	2003-07-13	Canonico	\N	\N	\N	\N	\N
168	3	1	168	Skypiea - Episodio 168	2003-07-20	Canonico	\N	\N	\N	\N	\N
169	3	1	169	Skypiea - Episodio 169	2003-07-27	Canonico	\N	\N	\N	\N	\N
170	3	1	170	Skypiea - Episodio 170	2003-08-03	Canonico	\N	\N	\N	\N	\N
171	3	1	171	Skypiea - Episodio 171	2003-08-10	Canonico	\N	\N	\N	\N	\N
172	3	1	172	Skypiea - Episodio 172	2003-08-17	Canonico	\N	\N	\N	\N	\N
173	3	1	173	Skypiea - Episodio 173	2003-08-24	Canonico	\N	\N	\N	\N	\N
174	3	1	174	Skypiea - Episodio 174	2003-08-31	Canonico	\N	\N	\N	\N	\N
175	3	1	175	Skypiea - Episodio 175	2003-09-07	Canonico	\N	\N	\N	\N	\N
176	3	1	176	Skypiea - Episodio 176	2003-09-14	Canonico	\N	\N	\N	\N	\N
177	3	1	177	Skypiea - Episodio 177	2003-09-21	Canonico	\N	\N	\N	\N	\N
178	3	1	178	Skypiea - Episodio 178	2003-09-28	Canonico	\N	\N	\N	\N	\N
179	3	1	179	Skypiea - Episodio 179	2003-10-05	Canonico	\N	\N	\N	\N	\N
180	3	1	180	Skypiea - Episodio 180	2003-10-12	Canonico	\N	\N	\N	\N	\N
181	3	1	181	Skypiea - Episodio 181	2003-10-19	Canonico	\N	\N	\N	\N	\N
182	3	1	182	Skypiea - Episodio 182	2003-10-26	Canonico	\N	\N	\N	\N	\N
183	3	1	183	Skypiea - Episodio 183	2003-11-02	Canonico	\N	\N	\N	\N	\N
184	3	1	184	Skypiea - Episodio 184	2003-11-09	Canonico	\N	\N	\N	\N	\N
185	3	1	185	Skypiea - Episodio 185	2003-11-16	Canonico	\N	\N	\N	\N	\N
186	3	1	186	Skypiea - Episodio 186	2003-11-23	Canonico	\N	\N	\N	\N	\N
187	3	1	187	Skypiea - Episodio 187	2003-11-30	Canonico	\N	\N	\N	\N	\N
188	3	1	188	Skypiea - Episodio 188	2003-12-07	Canonico	\N	\N	\N	\N	\N
189	3	1	189	Skypiea - Episodio 189	2003-12-14	Canonico	\N	\N	\N	\N	\N
190	3	1	190	Skypiea - Episodio 190	2003-12-21	Canonico	\N	\N	\N	\N	\N
191	3	1	191	Skypiea - Episodio 191	2003-12-28	Canonico	\N	\N	\N	\N	\N
192	3	1	192	Skypiea - Episodio 192	2004-01-04	Canonico	\N	\N	\N	\N	\N
193	3	1	193	Skypiea - Episodio 193	2004-01-11	Canonico	\N	\N	\N	\N	\N
194	3	1	194	Skypiea - Episodio 194	2004-01-18	Canonico	\N	\N	\N	\N	\N
195	3	1	195	Skypiea - Episodio 195	2004-01-25	Canonico	\N	\N	\N	\N	\N
196	3	1	196	Skypiea - Episodio 196	2004-02-01	Canonico	\N	\N	\N	\N	\N
197	3	1	197	Skypiea - Episodio 197	2004-02-08	Canonico	\N	\N	\N	\N	\N
198	3	1	198	Skypiea - Episodio 198	2004-02-15	Canonico	\N	\N	\N	\N	\N
199	3	1	199	Skypiea - Episodio 199	2004-02-22	Canonico	\N	\N	\N	\N	\N
200	3	1	200	Skypiea - Episodio 200	2004-02-29	Canonico	\N	\N	\N	\N	\N
201	3	1	201	Skypiea - Episodio 201	2004-03-07	Filler	\N	\N	\N	\N	\N
202	3	1	202	Skypiea - Episodio 202	2004-03-14	Canonico	\N	\N	\N	\N	\N
203	3	1	203	Skypiea - Episodio 203	2004-03-21	Canonico	\N	\N	\N	\N	\N
204	3	1	204	Skypiea - Episodio 204	2004-03-28	Canonico	\N	\N	\N	\N	\N
205	3	1	205	Skypiea - Episodio 205	2004-04-04	Canonico	\N	\N	\N	\N	\N
206	3	1	206	Skypiea - Episodio 206	2004-04-11	Canonico	\N	\N	\N	\N	\N
207	4	1	207	Water 7 e Enies Lobby - Episodio 207	2004-10-31	Canonico	\N	\N	\N	\N	\N
208	4	1	208	Water 7 e Enies Lobby - Episodio 208	2004-11-07	Canonico	\N	\N	\N	\N	\N
209	4	1	209	Water 7 e Enies Lobby - Episodio 209	2004-11-14	Filler	\N	\N	\N	\N	\N
210	4	1	210	Water 7 e Enies Lobby - Episodio 210	2004-11-21	Canonico	\N	\N	\N	\N	\N
211	4	1	211	Water 7 e Enies Lobby - Episodio 211	2004-11-28	Canonico	\N	\N	\N	\N	\N
212	4	1	212	Water 7 e Enies Lobby - Episodio 212	2004-12-05	Canonico	\N	\N	\N	\N	\N
213	4	1	213	Water 7 e Enies Lobby - Episodio 213	2004-12-12	Canonico	\N	\N	\N	\N	\N
214	4	1	214	Water 7 e Enies Lobby - Episodio 214	2004-12-19	Canonico	\N	\N	\N	\N	\N
215	4	1	215	Water 7 e Enies Lobby - Episodio 215	2004-12-26	Canonico	\N	\N	\N	\N	\N
216	4	1	216	Water 7 e Enies Lobby - Episodio 216	2005-01-02	Canonico	\N	\N	\N	\N	\N
217	4	1	217	Water 7 e Enies Lobby - Episodio 217	2005-01-09	Canonico	\N	\N	\N	\N	\N
218	4	1	218	Water 7 e Enies Lobby - Episodio 218	2005-01-16	Canonico	\N	\N	\N	\N	\N
219	4	1	219	Water 7 e Enies Lobby - Episodio 219	2005-01-23	Canonico	\N	\N	\N	\N	\N
220	4	1	220	Water 7 e Enies Lobby - Episodio 220	2005-01-30	Canonico	\N	\N	\N	\N	\N
221	4	1	221	Water 7 e Enies Lobby - Episodio 221	2005-02-06	Canonico	\N	\N	\N	\N	\N
222	4	1	222	Water 7 e Enies Lobby - Episodio 222	2005-02-13	Canonico	\N	\N	\N	\N	\N
223	4	1	223	Water 7 e Enies Lobby - Episodio 223	2005-02-20	Canonico	\N	\N	\N	\N	\N
224	4	1	224	Water 7 e Enies Lobby - Episodio 224	2005-02-27	Canonico	\N	\N	\N	\N	\N
225	4	1	225	Water 7 e Enies Lobby - Episodio 225	2005-03-06	Canonico	\N	\N	\N	\N	\N
226	4	1	226	Water 7 e Enies Lobby - Episodio 226	2005-03-13	Canonico	\N	\N	\N	\N	\N
227	4	1	227	Water 7 e Enies Lobby - Episodio 227	2005-03-20	Canonico	\N	\N	\N	\N	\N
228	4	1	228	Water 7 e Enies Lobby - Episodio 228	2005-03-27	Canonico	\N	\N	\N	\N	\N
229	4	1	229	Water 7 e Enies Lobby - Episodio 229	2005-04-03	Filler	\N	\N	\N	\N	\N
230	4	1	230	Water 7 e Enies Lobby - Episodio 230	2005-04-10	Canonico	\N	\N	\N	\N	\N
231	4	1	231	Water 7 e Enies Lobby - Episodio 231	2005-04-17	Canonico	\N	\N	\N	\N	\N
232	4	1	232	Water 7 e Enies Lobby - Episodio 232	2005-04-24	Canonico	\N	\N	\N	\N	\N
233	4	1	233	Water 7 e Enies Lobby - Episodio 233	2005-05-01	Canonico	\N	\N	\N	\N	\N
234	4	1	234	Water 7 e Enies Lobby - Episodio 234	2005-05-08	Canonico	\N	\N	\N	\N	\N
235	4	1	235	Water 7 e Enies Lobby - Episodio 235	2005-05-15	Canonico	\N	\N	\N	\N	\N
236	4	1	236	Water 7 e Enies Lobby - Episodio 236	2005-05-22	Canonico	\N	\N	\N	\N	\N
237	4	1	237	Water 7 e Enies Lobby - Episodio 237	2005-05-29	Canonico	\N	\N	\N	\N	\N
238	4	1	238	Water 7 e Enies Lobby - Episodio 238	2005-06-05	Canonico	\N	\N	\N	\N	\N
239	4	1	239	Water 7 e Enies Lobby - Episodio 239	2005-06-12	Canonico	\N	\N	\N	\N	\N
240	4	1	240	Water 7 e Enies Lobby - Episodio 240	2005-06-19	Canonico	\N	\N	\N	\N	\N
241	4	1	241	Water 7 e Enies Lobby - Episodio 241	2005-06-26	Canonico	\N	\N	\N	\N	\N
242	4	1	242	Water 7 e Enies Lobby - Episodio 242	2005-07-03	Canonico	\N	\N	\N	\N	\N
243	4	1	243	Water 7 e Enies Lobby - Episodio 243	2005-07-10	Canonico	\N	\N	\N	\N	\N
244	4	1	244	Water 7 e Enies Lobby - Episodio 244	2005-07-17	Canonico	\N	\N	\N	\N	\N
245	4	1	245	Water 7 e Enies Lobby - Episodio 245	2005-07-24	Canonico	\N	\N	\N	\N	\N
246	4	1	246	Water 7 e Enies Lobby - Episodio 246	2005-07-31	Canonico	\N	\N	\N	\N	\N
247	4	1	247	Water 7 e Enies Lobby - Episodio 247	2005-08-07	Canonico	\N	\N	\N	\N	\N
248	4	1	248	Water 7 e Enies Lobby - Episodio 248	2005-08-14	Canonico	\N	\N	\N	\N	\N
249	4	1	249	Water 7 e Enies Lobby - Episodio 249	2005-08-21	Canonico	\N	\N	\N	\N	\N
250	4	1	250	Water 7 e Enies Lobby - Episodio 250	2005-08-28	Canonico	\N	\N	\N	\N	\N
251	4	1	251	Water 7 e Enies Lobby - Episodio 251	2005-09-04	Canonico	\N	\N	\N	\N	\N
252	4	1	252	Water 7 e Enies Lobby - Episodio 252	2005-09-11	Canonico	\N	\N	\N	\N	\N
253	4	1	253	Water 7 e Enies Lobby - Episodio 253	2005-09-18	Canonico	\N	\N	\N	\N	\N
254	4	1	254	Water 7 e Enies Lobby - Episodio 254	2005-09-25	Canonico	\N	\N	\N	\N	\N
255	4	1	255	Water 7 e Enies Lobby - Episodio 255	2005-10-02	Canonico	\N	\N	\N	\N	\N
256	4	1	256	Water 7 e Enies Lobby - Episodio 256	2005-10-09	Canonico	\N	\N	\N	\N	\N
257	4	1	257	Water 7 e Enies Lobby - Episodio 257	2005-10-16	Canonico	\N	\N	\N	\N	\N
258	4	1	258	Water 7 e Enies Lobby - Episodio 258	2005-10-23	Canonico	\N	\N	\N	\N	\N
259	4	1	259	Water 7 e Enies Lobby - Episodio 259	2005-10-30	Canonico	\N	\N	\N	\N	\N
260	4	1	260	Water 7 e Enies Lobby - Episodio 260	2005-11-06	Canonico	\N	\N	\N	\N	\N
261	4	1	261	Water 7 e Enies Lobby - Episodio 261	2005-11-13	Canonico	\N	\N	\N	\N	\N
262	4	1	262	Water 7 e Enies Lobby - Episodio 262	2005-11-20	Canonico	\N	\N	\N	\N	\N
263	4	1	263	Water 7 e Enies Lobby - Episodio 263	2005-11-27	Canonico	\N	\N	\N	\N	\N
264	4	1	264	Water 7 e Enies Lobby - Episodio 264	2005-12-04	Canonico	\N	\N	\N	\N	\N
265	4	1	265	Water 7 e Enies Lobby - Episodio 265	2005-12-11	Canonico	\N	\N	\N	\N	\N
266	4	1	266	Water 7 e Enies Lobby - Episodio 266	2005-12-18	Canonico	\N	\N	\N	\N	\N
267	4	1	267	Water 7 e Enies Lobby - Episodio 267	2005-12-25	Filler	\N	\N	\N	\N	\N
268	4	1	268	Water 7 e Enies Lobby - Episodio 268	2006-01-01	Canonico	\N	\N	\N	\N	\N
269	4	1	269	Water 7 e Enies Lobby - Episodio 269	2006-01-08	Canonico	\N	\N	\N	\N	\N
270	4	1	270	Water 7 e Enies Lobby - Episodio 270	2006-01-15	Canonico	\N	\N	\N	\N	\N
271	4	1	271	Water 7 e Enies Lobby - Episodio 271	2006-01-22	Canonico	\N	\N	\N	\N	\N
272	4	1	272	Water 7 e Enies Lobby - Episodio 272	2006-01-29	Canonico	\N	\N	\N	\N	\N
273	4	1	273	Water 7 e Enies Lobby - Episodio 273	2006-02-05	Canonico	\N	\N	\N	\N	\N
274	4	1	274	Water 7 e Enies Lobby - Episodio 274	2006-02-12	Canonico	\N	\N	\N	\N	\N
275	4	1	275	Water 7 e Enies Lobby - Episodio 275	2006-02-19	Canonico	\N	\N	\N	\N	\N
276	4	1	276	Water 7 e Enies Lobby - Episodio 276	2006-02-26	Canonico	\N	\N	\N	\N	\N
277	4	1	277	Water 7 e Enies Lobby - Episodio 277	2006-03-05	Canonico	\N	\N	\N	\N	\N
278	4	1	278	Water 7 e Enies Lobby - Episodio 278	2006-03-12	Canonico	\N	\N	\N	\N	\N
279	4	1	279	Water 7 e Enies Lobby - Episodio 279	2006-03-19	Canonico	\N	\N	\N	\N	\N
280	4	1	280	Water 7 e Enies Lobby - Episodio 280	2006-03-26	Canonico	\N	\N	\N	\N	\N
281	4	1	281	Water 7 e Enies Lobby - Episodio 281	2006-04-02	Filler	\N	\N	\N	\N	\N
282	4	1	282	Water 7 e Enies Lobby - Episodio 282	2006-04-09	Canonico	\N	\N	\N	\N	\N
283	4	1	283	Water 7 e Enies Lobby - Episodio 283	2006-04-16	Canonico	\N	\N	\N	\N	\N
284	4	1	284	Water 7 e Enies Lobby - Episodio 284	2006-04-23	Canonico	\N	\N	\N	\N	\N
285	4	1	285	Water 7 e Enies Lobby - Episodio 285	2006-04-30	Canonico	\N	\N	\N	\N	\N
286	4	1	286	Water 7 e Enies Lobby - Episodio 286	2006-05-07	Canonico	\N	\N	\N	\N	\N
287	4	1	287	Water 7 e Enies Lobby - Episodio 287	2006-05-14	Canonico	\N	\N	\N	\N	\N
288	4	1	288	Water 7 e Enies Lobby - Episodio 288	2006-05-21	Canonico	\N	\N	\N	\N	\N
289	4	1	289	Water 7 e Enies Lobby - Episodio 289	2006-05-28	Canonico	\N	\N	\N	\N	\N
290	4	1	290	Water 7 e Enies Lobby - Episodio 290	2006-06-04	Canonico	\N	\N	\N	\N	\N
291	4	1	291	Water 7 e Enies Lobby - Episodio 291	2006-06-11	Canonico	\N	\N	\N	\N	\N
292	4	1	292	Water 7 e Enies Lobby - Episodio 292	2006-06-18	Canonico	\N	\N	\N	\N	\N
293	4	1	293	Water 7 e Enies Lobby - Episodio 293	2006-06-25	Filler	\N	\N	\N	\N	\N
294	4	1	294	Water 7 e Enies Lobby - Episodio 294	2006-07-02	Canonico	\N	\N	\N	\N	\N
295	4	1	295	Water 7 e Enies Lobby - Episodio 295	2006-07-09	Canonico	\N	\N	\N	\N	\N
296	4	1	296	Water 7 e Enies Lobby - Episodio 296	2006-07-16	Canonico	\N	\N	\N	\N	\N
297	4	1	297	Water 7 e Enies Lobby - Episodio 297	2006-07-23	Canonico	\N	\N	\N	\N	\N
298	4	1	298	Water 7 e Enies Lobby - Episodio 298	2006-07-30	Canonico	\N	\N	\N	\N	\N
299	4	1	299	Water 7 e Enies Lobby - Episodio 299	2006-08-06	Canonico	\N	\N	\N	\N	\N
300	4	1	300	Water 7 e Enies Lobby - Episodio 300	2006-08-13	Canonico	\N	\N	\N	\N	\N
301	4	1	301	Water 7 e Enies Lobby - Episodio 301	2006-08-20	Filler	\N	\N	\N	\N	\N
302	4	1	302	Water 7 e Enies Lobby - Episodio 302	2006-08-27	Canonico	\N	\N	\N	\N	\N
303	4	1	303	Water 7 e Enies Lobby - Episodio 303	2006-09-03	Canonico	\N	\N	\N	\N	\N
304	4	1	304	Water 7 e Enies Lobby - Episodio 304	2006-09-10	Canonico	\N	\N	\N	\N	\N
305	4	1	305	Water 7 e Enies Lobby - Episodio 305	2006-09-17	Canonico	\N	\N	\N	\N	\N
306	4	1	306	Water 7 e Enies Lobby - Episodio 306	2006-09-24	Canonico	\N	\N	\N	\N	\N
307	4	1	307	Water 7 e Enies Lobby - Episodio 307	2006-10-01	Canonico	\N	\N	\N	\N	\N
308	4	1	308	Water 7 e Enies Lobby - Episodio 308	2006-10-08	Canonico	\N	\N	\N	\N	\N
309	4	1	309	Water 7 e Enies Lobby - Episodio 309	2006-10-15	Canonico	\N	\N	\N	\N	\N
310	4	1	310	Water 7 e Enies Lobby - Episodio 310	2006-10-22	Canonico	\N	\N	\N	\N	\N
311	4	1	311	Water 7 e Enies Lobby - Episodio 311	2006-10-29	Canonico	\N	\N	\N	\N	\N
312	4	1	312	Water 7 e Enies Lobby - Episodio 312	2006-11-05	Filler	\N	\N	\N	\N	\N
313	4	1	313	Water 7 e Enies Lobby - Episodio 313	2006-11-12	Canonico	\N	\N	\N	\N	\N
314	4	1	314	Water 7 e Enies Lobby - Episodio 314	2006-11-19	Canonico	\N	\N	\N	\N	\N
315	4	1	315	Water 7 e Enies Lobby - Episodio 315	2006-11-26	Canonico	\N	\N	\N	\N	\N
316	4	1	316	Water 7 e Enies Lobby - Episodio 316	2006-12-03	Canonico	\N	\N	\N	\N	\N
317	4	1	317	Water 7 e Enies Lobby - Episodio 317	2006-12-10	Canonico	\N	\N	\N	\N	\N
318	4	1	318	Water 7 e Enies Lobby - Episodio 318	2006-12-17	Canonico	\N	\N	\N	\N	\N
319	4	1	319	Water 7 e Enies Lobby - Episodio 319	2006-12-24	Canonico	\N	\N	\N	\N	\N
320	4	1	320	Water 7 e Enies Lobby - Episodio 320	2006-12-31	Filler	\N	\N	\N	\N	\N
321	4	1	321	Water 7 e Enies Lobby - Episodio 321	2007-01-07	Canonico	\N	\N	\N	\N	\N
322	4	1	322	Water 7 e Enies Lobby - Episodio 322	2007-01-14	Canonico	\N	\N	\N	\N	\N
323	4	1	323	Water 7 e Enies Lobby - Episodio 323	2007-01-21	Canonico	\N	\N	\N	\N	\N
324	4	1	324	Water 7 e Enies Lobby - Episodio 324	2007-01-28	Canonico	\N	\N	\N	\N	\N
325	4	1	325	Water 7 e Enies Lobby - Episodio 325	2007-02-04	Canonico	\N	\N	\N	\N	\N
326	5	1	326	Thriller Bark - Episodio 326	2007-10-14	Canonico	\N	\N	\N	\N	\N
327	5	1	327	Thriller Bark - Episodio 327	2007-10-21	Canonico	\N	\N	\N	\N	\N
328	5	1	328	Thriller Bark - Episodio 328	2007-10-28	Canonico	\N	\N	\N	\N	\N
329	5	1	329	Thriller Bark - Episodio 329	2007-11-04	Canonico	\N	\N	\N	\N	\N
330	5	1	330	Thriller Bark - Episodio 330	2007-11-11	Canonico	\N	\N	\N	\N	\N
331	5	1	331	Thriller Bark - Episodio 331	2007-11-18	Canonico	\N	\N	\N	\N	\N
332	5	1	332	Thriller Bark - Episodio 332	2007-11-25	Canonico	\N	\N	\N	\N	\N
333	5	1	333	Thriller Bark - Episodio 333	2007-12-02	Canonico	\N	\N	\N	\N	\N
334	5	1	334	Thriller Bark - Episodio 334	2007-12-09	Canonico	\N	\N	\N	\N	\N
335	5	1	335	Thriller Bark - Episodio 335	2007-12-16	Canonico	\N	\N	\N	\N	\N
336	5	1	336	Thriller Bark - Episodio 336	2007-12-23	Canonico	\N	\N	\N	\N	\N
337	5	1	337	Thriller Bark - Episodio 337	2007-12-30	Canonico	\N	\N	\N	\N	\N
338	5	1	338	Thriller Bark - Episodio 338	2008-01-06	Canonico	\N	\N	\N	\N	\N
339	5	1	339	Thriller Bark - Episodio 339	2008-01-13	Canonico	\N	\N	\N	\N	\N
340	5	1	340	Thriller Bark - Episodio 340	2008-01-20	Canonico	\N	\N	\N	\N	\N
341	5	1	341	Thriller Bark - Episodio 341	2008-01-27	Canonico	\N	\N	\N	\N	\N
342	5	1	342	Thriller Bark - Episodio 342	2008-02-03	Canonico	\N	\N	\N	\N	\N
343	5	1	343	Thriller Bark - Episodio 343	2008-02-10	Canonico	\N	\N	\N	\N	\N
344	5	1	344	Thriller Bark - Episodio 344	2008-02-17	Canonico	\N	\N	\N	\N	\N
345	5	1	345	Thriller Bark - Episodio 345	2008-02-24	Canonico	\N	\N	\N	\N	\N
346	5	1	346	Thriller Bark - Episodio 346	2008-03-02	Canonico	\N	\N	\N	\N	\N
347	5	1	347	Thriller Bark - Episodio 347	2008-03-09	Canonico	\N	\N	\N	\N	\N
348	5	1	348	Thriller Bark - Episodio 348	2008-03-16	Filler	\N	\N	\N	\N	\N
349	5	1	349	Thriller Bark - Episodio 349	2008-03-23	Canonico	\N	\N	\N	\N	\N
350	5	1	350	Thriller Bark - Episodio 350	2008-03-30	Canonico	\N	\N	\N	\N	\N
351	5	1	351	Thriller Bark - Episodio 351	2008-04-06	Filler	\N	\N	\N	\N	\N
352	5	1	352	Thriller Bark - Episodio 352	2008-04-13	Canonico	\N	\N	\N	\N	\N
353	5	1	353	Thriller Bark - Episodio 353	2008-04-20	Canonico	\N	\N	\N	\N	\N
354	5	1	354	Thriller Bark - Episodio 354	2008-04-27	Canonico	\N	\N	\N	\N	\N
355	5	1	355	Thriller Bark - Episodio 355	2008-05-04	Canonico	\N	\N	\N	\N	\N
356	5	1	356	Thriller Bark - Episodio 356	2008-05-11	Canonico	\N	\N	\N	\N	\N
357	5	1	357	Thriller Bark - Episodio 357	2008-05-18	Canonico	\N	\N	\N	\N	\N
358	5	1	358	Thriller Bark - Episodio 358	2008-05-25	Canonico	\N	\N	\N	\N	\N
359	5	1	359	Thriller Bark - Episodio 359	2008-06-01	Canonico	\N	\N	\N	\N	\N
360	5	1	360	Thriller Bark - Episodio 360	2008-06-08	Canonico	\N	\N	\N	\N	\N
361	5	1	361	Thriller Bark - Episodio 361	2008-06-15	Canonico	\N	\N	\N	\N	\N
362	5	1	362	Thriller Bark - Episodio 362	2008-06-22	Canonico	\N	\N	\N	\N	\N
363	5	1	363	Thriller Bark - Episodio 363	2008-06-29	Canonico	\N	\N	\N	\N	\N
364	5	1	364	Thriller Bark - Episodio 364	2008-07-06	Canonico	\N	\N	\N	\N	\N
365	5	1	365	Thriller Bark - Episodio 365	2008-07-13	Canonico	\N	\N	\N	\N	\N
366	5	1	366	Thriller Bark - Episodio 366	2008-07-20	Canonico	\N	\N	\N	\N	\N
367	5	1	367	Thriller Bark - Episodio 367	2008-07-27	Canonico	\N	\N	\N	\N	\N
368	5	1	368	Thriller Bark - Episodio 368	2008-08-03	Canonico	\N	\N	\N	\N	\N
369	5	1	369	Thriller Bark - Episodio 369	2008-08-10	Canonico	\N	\N	\N	\N	\N
370	5	1	370	Thriller Bark - Episodio 370	2008-08-17	Canonico	\N	\N	\N	\N	\N
371	5	1	371	Thriller Bark - Episodio 371	2008-08-24	Canonico	\N	\N	\N	\N	\N
372	5	1	372	Thriller Bark - Episodio 372	2008-08-31	Canonico	\N	\N	\N	\N	\N
373	5	1	373	Thriller Bark - Episodio 373	2008-09-07	Canonico	\N	\N	\N	\N	\N
374	5	1	374	Thriller Bark - Episodio 374	2008-09-14	Canonico	\N	\N	\N	\N	\N
375	5	1	375	Thriller Bark - Episodio 375	2008-09-21	Canonico	\N	\N	\N	\N	\N
376	5	1	376	Thriller Bark - Episodio 376	2008-09-28	Canonico	\N	\N	\N	\N	\N
377	5	1	377	Thriller Bark - Episodio 377	2008-10-05	Canonico	\N	\N	\N	\N	\N
378	5	1	378	Thriller Bark - Episodio 378	2008-10-12	Canonico	\N	\N	\N	\N	\N
379	5	1	379	Thriller Bark - Episodio 379	2008-10-19	Filler	\N	\N	\N	\N	\N
380	5	1	380	Thriller Bark - Episodio 380	2008-10-26	Canonico	\N	\N	\N	\N	\N
381	5	1	381	Thriller Bark - Episodio 381	2008-11-02	Canonico	\N	\N	\N	\N	\N
382	5	1	382	Thriller Bark - Episodio 382	2008-11-09	Canonico	\N	\N	\N	\N	\N
383	5	1	383	Thriller Bark - Episodio 383	2008-11-16	Canonico	\N	\N	\N	\N	\N
384	5	1	384	Thriller Bark - Episodio 384	2008-11-23	Canonico	\N	\N	\N	\N	\N
385	6	1	385	Guerra de Marineford - Episodio 385	2009-01-18	Canonico	\N	\N	\N	\N	\N
386	6	1	386	Guerra de Marineford - Episodio 386	2009-01-25	Filler	\N	\N	\N	\N	\N
387	6	1	387	Guerra de Marineford - Episodio 387	2009-02-01	Canonico	\N	\N	\N	\N	\N
388	6	1	388	Guerra de Marineford - Episodio 388	2009-02-08	Canonico	\N	\N	\N	\N	\N
389	6	1	389	Guerra de Marineford - Episodio 389	2009-02-15	Canonico	\N	\N	\N	\N	\N
390	6	1	390	Guerra de Marineford - Episodio 390	2009-02-22	Canonico	\N	\N	\N	\N	\N
391	6	1	391	Guerra de Marineford - Episodio 391	2009-03-01	Filler	\N	\N	\N	\N	\N
392	6	1	392	Guerra de Marineford - Episodio 392	2009-03-08	Canonico	\N	\N	\N	\N	\N
393	6	1	393	Guerra de Marineford - Episodio 393	2009-03-15	Canonico	\N	\N	\N	\N	\N
394	6	1	394	Guerra de Marineford - Episodio 394	2009-03-22	Canonico	\N	\N	\N	\N	\N
395	6	1	395	Guerra de Marineford - Episodio 395	2009-03-29	Canonico	\N	\N	\N	\N	\N
396	6	1	396	Guerra de Marineford - Episodio 396	2009-04-05	Canonico	\N	\N	\N	\N	\N
397	6	1	397	Guerra de Marineford - Episodio 397	2009-04-12	Filler	\N	\N	\N	\N	\N
398	6	1	398	Guerra de Marineford - Episodio 398	2009-04-19	Canonico	\N	\N	\N	\N	\N
399	6	1	399	Guerra de Marineford - Episodio 399	2009-04-26	Canonico	\N	\N	\N	\N	\N
400	6	1	400	Guerra de Marineford - Episodio 400	2009-05-03	Canonico	\N	\N	\N	\N	\N
401	6	1	401	Guerra de Marineford - Episodio 401	2009-05-10	Canonico	\N	\N	\N	\N	\N
402	6	1	402	Guerra de Marineford - Episodio 402	2009-05-17	Canonico	\N	\N	\N	\N	\N
403	6	1	403	Guerra de Marineford - Episodio 403	2009-05-24	Filler	\N	\N	\N	\N	\N
404	6	1	404	Guerra de Marineford - Episodio 404	2009-05-31	Canonico	\N	\N	\N	\N	\N
405	6	1	405	Guerra de Marineford - Episodio 405	2009-06-07	Canonico	\N	\N	\N	\N	\N
406	6	1	406	Guerra de Marineford - Episodio 406	2009-06-14	Filler	\N	\N	\N	\N	\N
407	6	1	407	Guerra de Marineford - Episodio 407	2009-06-21	Canonico	\N	\N	\N	\N	\N
408	6	1	408	Guerra de Marineford - Episodio 408	2009-06-28	Canonico	\N	\N	\N	\N	\N
409	6	1	409	Guerra de Marineford - Episodio 409	2009-07-05	Canonico	\N	\N	\N	\N	\N
410	6	1	410	Guerra de Marineford - Episodio 410	2009-07-12	Canonico	\N	\N	\N	\N	\N
411	6	1	411	Guerra de Marineford - Episodio 411	2009-07-19	Canonico	\N	\N	\N	\N	\N
412	6	1	412	Guerra de Marineford - Episodio 412	2009-07-26	Canonico	\N	\N	\N	\N	\N
413	6	1	413	Guerra de Marineford - Episodio 413	2009-08-02	Canonico	\N	\N	\N	\N	\N
414	6	1	414	Guerra de Marineford - Episodio 414	2009-08-09	Canonico	\N	\N	\N	\N	\N
415	6	1	415	Guerra de Marineford - Episodio 415	2009-08-16	Canonico	\N	\N	\N	\N	\N
416	6	1	416	Guerra de Marineford - Episodio 416	2009-08-23	Canonico	\N	\N	\N	\N	\N
417	6	1	417	Guerra de Marineford - Episodio 417	2009-08-30	Canonico	\N	\N	\N	\N	\N
418	6	1	418	Guerra de Marineford - Episodio 418	2009-09-06	Canonico	\N	\N	\N	\N	\N
419	6	1	419	Guerra de Marineford - Episodio 419	2009-09-13	Canonico	\N	\N	\N	\N	\N
420	6	1	420	Guerra de Marineford - Episodio 420	2009-09-20	Canonico	\N	\N	\N	\N	\N
421	6	1	421	Guerra de Marineford - Episodio 421	2009-09-27	Canonico	\N	\N	\N	\N	\N
422	6	1	422	Guerra de Marineford - Episodio 422	2009-10-04	Canonico	\N	\N	\N	\N	\N
423	6	1	423	Guerra de Marineford - Episodio 423	2009-10-11	Canonico	\N	\N	\N	\N	\N
424	6	1	424	Guerra de Marineford - Episodio 424	2009-10-18	Canonico	\N	\N	\N	\N	\N
425	6	1	425	Guerra de Marineford - Episodio 425	2009-10-25	Canonico	\N	\N	\N	\N	\N
426	6	1	426	Guerra de Marineford - Episodio 426	2009-11-01	Filler	\N	\N	\N	\N	\N
427	6	1	427	Guerra de Marineford - Episodio 427	2009-11-08	Canonico	\N	\N	\N	\N	\N
428	6	1	428	Guerra de Marineford - Episodio 428	2009-11-15	Filler	\N	\N	\N	\N	\N
429	6	1	429	Guerra de Marineford - Episodio 429	2009-11-22	Canonico	\N	\N	\N	\N	\N
430	6	1	430	Guerra de Marineford - Episodio 430	2009-11-29	Canonico	\N	\N	\N	\N	\N
431	6	1	431	Guerra de Marineford - Episodio 431	2009-12-06	Filler	\N	\N	\N	\N	\N
432	6	1	432	Guerra de Marineford - Episodio 432	2009-12-13	Canonico	\N	\N	\N	\N	\N
433	6	1	433	Guerra de Marineford - Episodio 433	2009-12-20	Canonico	\N	\N	\N	\N	\N
434	6	1	434	Guerra de Marineford - Episodio 434	2009-12-27	Canonico	\N	\N	\N	\N	\N
435	6	1	435	Guerra de Marineford - Episodio 435	2010-01-03	Canonico	\N	\N	\N	\N	\N
436	6	1	436	Guerra de Marineford - Episodio 436	2010-01-10	Canonico	\N	\N	\N	\N	\N
437	6	1	437	Guerra de Marineford - Episodio 437	2010-01-17	Canonico	\N	\N	\N	\N	\N
438	6	1	438	Guerra de Marineford - Episodio 438	2010-01-24	Canonico	\N	\N	\N	\N	\N
439	6	1	439	Guerra de Marineford - Episodio 439	2010-01-31	Canonico	\N	\N	\N	\N	\N
440	6	1	440	Guerra de Marineford - Episodio 440	2010-02-07	Canonico	\N	\N	\N	\N	\N
441	6	1	441	Guerra de Marineford - Episodio 441	2010-02-14	Canonico	\N	\N	\N	\N	\N
442	6	1	442	Guerra de Marineford - Episodio 442	2010-02-21	Canonico	\N	\N	\N	\N	\N
443	6	1	443	Guerra de Marineford - Episodio 443	2010-02-28	Canonico	\N	\N	\N	\N	\N
444	6	1	444	Guerra de Marineford - Episodio 444	2010-03-07	Canonico	\N	\N	\N	\N	\N
445	6	1	445	Guerra de Marineford - Episodio 445	2010-03-14	Canonico	\N	\N	\N	\N	\N
446	6	1	446	Guerra de Marineford - Episodio 446	2010-03-21	Canonico	\N	\N	\N	\N	\N
447	6	1	447	Guerra de Marineford - Episodio 447	2010-03-28	Canonico	\N	\N	\N	\N	\N
448	6	1	448	Guerra de Marineford - Episodio 448	2010-04-04	Canonico	\N	\N	\N	\N	\N
449	6	1	449	Guerra de Marineford - Episodio 449	2010-04-11	Canonico	\N	\N	\N	\N	\N
450	6	1	450	Guerra de Marineford - Episodio 450	2010-04-18	Canonico	\N	\N	\N	\N	\N
451	6	1	451	Guerra de Marineford - Episodio 451	2010-04-25	Canonico	\N	\N	\N	\N	\N
452	6	1	452	Guerra de Marineford - Episodio 452	2010-05-02	Filler	\N	\N	\N	\N	\N
453	6	1	453	Guerra de Marineford - Episodio 453	2010-05-09	Canonico	\N	\N	\N	\N	\N
454	6	1	454	Guerra de Marineford - Episodio 454	2010-05-16	Canonico	\N	\N	\N	\N	\N
455	6	1	455	Guerra de Marineford - Episodio 455	2010-05-23	Canonico	\N	\N	\N	\N	\N
456	6	1	456	Guerra de Marineford - Episodio 456	2010-05-30	Canonico	\N	\N	\N	\N	\N
457	6	1	457	Guerra de Marineford - Episodio 457	2010-06-06	Canonico	\N	\N	\N	\N	\N
458	6	1	458	Guerra de Marineford - Episodio 458	2010-06-13	Canonico	\N	\N	\N	\N	\N
459	6	1	459	Guerra de Marineford - Episodio 459	2010-06-20	Canonico	\N	\N	\N	\N	\N
460	6	1	460	Guerra de Marineford - Episodio 460	2010-06-27	Canonico	\N	\N	\N	\N	\N
461	6	1	461	Guerra de Marineford - Episodio 461	2010-07-04	Canonico	\N	\N	\N	\N	\N
462	6	1	462	Guerra de Marineford - Episodio 462	2010-07-11	Canonico	\N	\N	\N	\N	\N
463	6	1	463	Guerra de Marineford - Episodio 463	2010-07-18	Canonico	\N	\N	\N	\N	\N
464	6	1	464	Guerra de Marineford - Episodio 464	2010-07-25	Canonico	\N	\N	\N	\N	\N
465	6	1	465	Guerra de Marineford - Episodio 465	2010-08-01	Canonico	\N	\N	\N	\N	\N
466	6	1	466	Guerra de Marineford - Episodio 466	2010-08-08	Canonico	\N	\N	\N	\N	\N
467	6	1	467	Guerra de Marineford - Episodio 467	2010-08-15	Canonico	\N	\N	\N	\N	\N
468	6	1	468	Guerra de Marineford - Episodio 468	2010-08-22	Canonico	\N	\N	\N	\N	\N
469	6	1	469	Guerra de Marineford - Episodio 469	2010-08-29	Canonico	\N	\N	\N	\N	\N
470	6	1	470	Guerra de Marineford - Episodio 470	2010-09-05	Canonico	\N	\N	\N	\N	\N
471	6	1	471	Guerra de Marineford - Episodio 471	2010-09-12	Canonico	\N	\N	\N	\N	\N
472	6	1	472	Guerra de Marineford - Episodio 472	2010-09-19	Canonico	\N	\N	\N	\N	\N
473	6	1	473	Guerra de Marineford - Episodio 473	2010-09-26	Canonico	\N	\N	\N	\N	\N
474	6	1	474	Guerra de Marineford - Episodio 474	2010-10-03	Canonico	\N	\N	\N	\N	\N
475	6	1	475	Guerra de Marineford - Episodio 475	2010-10-10	Canonico	\N	\N	\N	\N	\N
476	6	1	476	Guerra de Marineford - Episodio 476	2010-10-17	Canonico	\N	\N	\N	\N	\N
477	6	1	477	Guerra de Marineford - Episodio 477	2010-10-24	Canonico	\N	\N	\N	\N	\N
478	6	1	478	Guerra de Marineford - Episodio 478	2010-10-31	Canonico	\N	\N	\N	\N	\N
479	6	1	479	Guerra de Marineford - Episodio 479	2010-11-07	Canonico	\N	\N	\N	\N	\N
480	6	1	480	Guerra de Marineford - Episodio 480	2010-11-14	Canonico	\N	\N	\N	\N	\N
481	6	1	481	Guerra de Marineford - Episodio 481	2010-11-21	Canonico	\N	\N	\N	\N	\N
482	6	1	482	Guerra de Marineford - Episodio 482	2010-11-28	Canonico	\N	\N	\N	\N	\N
483	6	1	483	Guerra de Marineford - Episodio 483	2010-12-05	Filler	\N	\N	\N	\N	\N
484	6	1	484	Guerra de Marineford - Episodio 484	2010-12-12	Canonico	\N	\N	\N	\N	\N
485	6	1	485	Guerra de Marineford - Episodio 485	2010-12-19	Canonico	\N	\N	\N	\N	\N
486	6	1	486	Guerra de Marineford - Episodio 486	2010-12-26	Canonico	\N	\N	\N	\N	\N
487	6	1	487	Guerra de Marineford - Episodio 487	2011-01-02	Canonico	\N	\N	\N	\N	\N
488	6	1	488	Guerra de Marineford - Episodio 488	2011-01-09	Canonico	\N	\N	\N	\N	\N
489	6	1	489	Guerra de Marineford - Episodio 489	2011-01-16	Canonico	\N	\N	\N	\N	\N
490	6	1	490	Guerra de Marineford - Episodio 490	2011-01-23	Canonico	\N	\N	\N	\N	\N
491	6	1	491	Guerra de Marineford - Episodio 491	2011-01-30	Canonico	\N	\N	\N	\N	\N
492	6	1	492	Guerra de Marineford - Episodio 492	2011-02-06	Canonico	\N	\N	\N	\N	\N
493	6	1	493	Guerra de Marineford - Episodio 493	2011-02-13	Canonico	\N	\N	\N	\N	\N
494	6	1	494	Guerra de Marineford - Episodio 494	2011-02-20	Canonico	\N	\N	\N	\N	\N
495	6	1	495	Guerra de Marineford - Episodio 495	2011-02-27	Canonico	\N	\N	\N	\N	\N
496	6	1	496	Guerra de Marineford - Episodio 496	2011-03-06	Canonico	\N	\N	\N	\N	\N
497	6	1	497	Guerra de Marineford - Episodio 497	2011-03-13	Filler	\N	\N	\N	\N	\N
498	6	1	498	Guerra de Marineford - Episodio 498	2011-03-20	Canonico	\N	\N	\N	\N	\N
499	6	1	499	Guerra de Marineford - Episodio 499	2011-03-27	Canonico	\N	\N	\N	\N	\N
500	6	1	500	Guerra de Marineford - Episodio 500	2011-04-03	Canonico	\N	\N	\N	\N	\N
501	6	1	501	Guerra de Marineford - Episodio 501	2011-04-10	Canonico	\N	\N	\N	\N	\N
502	6	1	502	Guerra de Marineford - Episodio 502	2011-04-17	Canonico	\N	\N	\N	\N	\N
503	6	1	503	Guerra de Marineford - Episodio 503	2011-04-24	Canonico	\N	\N	\N	\N	\N
504	6	1	504	Guerra de Marineford - Episodio 504	2011-05-01	Canonico	\N	\N	\N	\N	\N
505	6	1	505	Guerra de Marineford - Episodio 505	2011-05-08	Canonico	\N	\N	\N	\N	\N
506	6	1	506	Guerra de Marineford - Episodio 506	2011-05-15	Canonico	\N	\N	\N	\N	\N
507	6	1	507	Guerra de Marineford - Episodio 507	2011-05-22	Canonico	\N	\N	\N	\N	\N
508	6	1	508	Guerra de Marineford - Episodio 508	2011-05-29	Canonico	\N	\N	\N	\N	\N
509	6	1	509	Guerra de Marineford - Episodio 509	2011-06-05	Canonico	\N	\N	\N	\N	\N
510	6	1	510	Guerra de Marineford - Episodio 510	2011-06-12	Canonico	\N	\N	\N	\N	\N
511	6	1	511	Guerra de Marineford - Episodio 511	2011-06-19	Canonico	\N	\N	\N	\N	\N
512	6	1	512	Guerra de Marineford - Episodio 512	2011-06-26	Canonico	\N	\N	\N	\N	\N
513	6	1	513	Guerra de Marineford - Episodio 513	2011-07-03	Canonico	\N	\N	\N	\N	\N
514	6	1	514	Guerra de Marineford - Episodio 514	2011-07-10	Canonico	\N	\N	\N	\N	\N
515	6	1	515	Guerra de Marineford - Episodio 515	2011-07-17	Canonico	\N	\N	\N	\N	\N
516	6	1	516	Guerra de Marineford - Episodio 516	2011-07-24	Canonico	\N	\N	\N	\N	\N
517	7	1	517	Ilha dos Homens-Peixe - Episodio 517	2011-10-02	Canonico	\N	\N	\N	\N	\N
518	7	1	518	Ilha dos Homens-Peixe - Episodio 518	2011-10-09	Canonico	\N	\N	\N	\N	\N
519	7	1	519	Ilha dos Homens-Peixe - Episodio 519	2011-10-16	Canonico	\N	\N	\N	\N	\N
520	7	1	520	Ilha dos Homens-Peixe - Episodio 520	2011-10-23	Canonico	\N	\N	\N	\N	\N
521	7	1	521	Ilha dos Homens-Peixe - Episodio 521	2011-10-30	Canonico	\N	\N	\N	\N	\N
522	7	1	522	Ilha dos Homens-Peixe - Episodio 522	2011-11-06	Canonico	\N	\N	\N	\N	\N
523	7	1	523	Ilha dos Homens-Peixe - Episodio 523	2011-11-13	Canonico	\N	\N	\N	\N	\N
524	7	1	524	Ilha dos Homens-Peixe - Episodio 524	2011-11-20	Filler	\N	\N	\N	\N	\N
525	7	1	525	Ilha dos Homens-Peixe - Episodio 525	2011-11-27	Canonico	\N	\N	\N	\N	\N
526	7	1	526	Ilha dos Homens-Peixe - Episodio 526	2011-12-04	Canonico	\N	\N	\N	\N	\N
527	7	1	527	Ilha dos Homens-Peixe - Episodio 527	2011-12-11	Canonico	\N	\N	\N	\N	\N
528	7	1	528	Ilha dos Homens-Peixe - Episodio 528	2011-12-18	Canonico	\N	\N	\N	\N	\N
529	7	1	529	Ilha dos Homens-Peixe - Episodio 529	2011-12-25	Canonico	\N	\N	\N	\N	\N
530	7	1	530	Ilha dos Homens-Peixe - Episodio 530	2012-01-01	Canonico	\N	\N	\N	\N	\N
531	7	1	531	Ilha dos Homens-Peixe - Episodio 531	2012-01-08	Canonico	\N	\N	\N	\N	\N
532	7	1	532	Ilha dos Homens-Peixe - Episodio 532	2012-01-15	Canonico	\N	\N	\N	\N	\N
533	7	1	533	Ilha dos Homens-Peixe - Episodio 533	2012-01-22	Canonico	\N	\N	\N	\N	\N
534	7	1	534	Ilha dos Homens-Peixe - Episodio 534	2012-01-29	Canonico	\N	\N	\N	\N	\N
535	7	1	535	Ilha dos Homens-Peixe - Episodio 535	2012-02-05	Filler	\N	\N	\N	\N	\N
536	7	1	536	Ilha dos Homens-Peixe - Episodio 536	2012-02-12	Canonico	\N	\N	\N	\N	\N
537	7	1	537	Ilha dos Homens-Peixe - Episodio 537	2012-02-19	Canonico	\N	\N	\N	\N	\N
538	7	1	538	Ilha dos Homens-Peixe - Episodio 538	2012-02-26	Canonico	\N	\N	\N	\N	\N
539	7	1	539	Ilha dos Homens-Peixe - Episodio 539	2012-03-04	Canonico	\N	\N	\N	\N	\N
540	7	1	540	Ilha dos Homens-Peixe - Episodio 540	2012-03-11	Filler	\N	\N	\N	\N	\N
541	7	1	541	Ilha dos Homens-Peixe - Episodio 541	2012-03-18	Canonico	\N	\N	\N	\N	\N
542	7	1	542	Ilha dos Homens-Peixe - Episodio 542	2012-03-25	Canonico	\N	\N	\N	\N	\N
543	7	1	543	Ilha dos Homens-Peixe - Episodio 543	2012-04-01	Canonico	\N	\N	\N	\N	\N
544	7	1	544	Ilha dos Homens-Peixe - Episodio 544	2012-04-08	Canonico	\N	\N	\N	\N	\N
545	7	1	545	Ilha dos Homens-Peixe - Episodio 545	2012-04-15	Canonico	\N	\N	\N	\N	\N
546	7	1	546	Ilha dos Homens-Peixe - Episodio 546	2012-04-22	Canonico	\N	\N	\N	\N	\N
547	7	1	547	Ilha dos Homens-Peixe - Episodio 547	2012-04-29	Canonico	\N	\N	\N	\N	\N
548	7	1	548	Ilha dos Homens-Peixe - Episodio 548	2012-05-06	Canonico	\N	\N	\N	\N	\N
549	7	1	549	Ilha dos Homens-Peixe - Episodio 549	2012-05-13	Canonico	\N	\N	\N	\N	\N
550	7	1	550	Ilha dos Homens-Peixe - Episodio 550	2012-05-20	Canonico	\N	\N	\N	\N	\N
551	7	1	551	Ilha dos Homens-Peixe - Episodio 551	2012-05-27	Canonico	\N	\N	\N	\N	\N
552	7	1	552	Ilha dos Homens-Peixe - Episodio 552	2012-06-03	Canonico	\N	\N	\N	\N	\N
553	7	1	553	Ilha dos Homens-Peixe - Episodio 553	2012-06-10	Filler	\N	\N	\N	\N	\N
554	7	1	554	Ilha dos Homens-Peixe - Episodio 554	2012-06-17	Canonico	\N	\N	\N	\N	\N
555	7	1	555	Ilha dos Homens-Peixe - Episodio 555	2012-06-24	Canonico	\N	\N	\N	\N	\N
556	7	1	556	Ilha dos Homens-Peixe - Episodio 556	2012-07-01	Canonico	\N	\N	\N	\N	\N
557	7	1	557	Ilha dos Homens-Peixe - Episodio 557	2012-07-08	Filler	\N	\N	\N	\N	\N
558	7	1	558	Ilha dos Homens-Peixe - Episodio 558	2012-07-15	Canonico	\N	\N	\N	\N	\N
559	7	1	559	Ilha dos Homens-Peixe - Episodio 559	2012-07-22	Canonico	\N	\N	\N	\N	\N
560	7	1	560	Ilha dos Homens-Peixe - Episodio 560	2012-07-29	Canonico	\N	\N	\N	\N	\N
561	7	1	561	Ilha dos Homens-Peixe - Episodio 561	2012-08-05	Canonico	\N	\N	\N	\N	\N
562	7	1	562	Ilha dos Homens-Peixe - Episodio 562	2012-08-12	Canonico	\N	\N	\N	\N	\N
563	7	1	563	Ilha dos Homens-Peixe - Episodio 563	2012-08-19	Canonico	\N	\N	\N	\N	\N
564	7	1	564	Ilha dos Homens-Peixe - Episodio 564	2012-08-26	Canonico	\N	\N	\N	\N	\N
565	7	1	565	Ilha dos Homens-Peixe - Episodio 565	2012-09-02	Canonico	\N	\N	\N	\N	\N
566	7	1	566	Ilha dos Homens-Peixe - Episodio 566	2012-09-09	Canonico	\N	\N	\N	\N	\N
567	7	1	567	Ilha dos Homens-Peixe - Episodio 567	2012-09-16	Canonico	\N	\N	\N	\N	\N
568	7	1	568	Ilha dos Homens-Peixe - Episodio 568	2012-09-23	Canonico	\N	\N	\N	\N	\N
569	7	1	569	Ilha dos Homens-Peixe - Episodio 569	2012-09-30	Filler	\N	\N	\N	\N	\N
570	7	1	570	Ilha dos Homens-Peixe - Episodio 570	2012-10-07	Canonico	\N	\N	\N	\N	\N
571	7	1	571	Ilha dos Homens-Peixe - Episodio 571	2012-10-14	Canonico	\N	\N	\N	\N	\N
572	7	1	572	Ilha dos Homens-Peixe - Episodio 572	2012-10-21	Canonico	\N	\N	\N	\N	\N
573	7	1	573	Ilha dos Homens-Peixe - Episodio 573	2012-10-28	Canonico	\N	\N	\N	\N	\N
574	7	1	574	Ilha dos Homens-Peixe - Episodio 574	2012-11-04	Canonico	\N	\N	\N	\N	\N
575	8	1	575	Dressrosa - Episodio 575	2013-01-06	Filler	\N	\N	\N	\N	\N
576	8	1	576	Dressrosa - Episodio 576	2013-01-13	Canonico	\N	\N	\N	\N	\N
577	8	1	577	Dressrosa - Episodio 577	2013-01-20	Canonico	\N	\N	\N	\N	\N
578	8	1	578	Dressrosa - Episodio 578	2013-01-27	Filler	\N	\N	\N	\N	\N
579	8	1	579	Dressrosa - Episodio 579	2013-02-03	Canonico	\N	\N	\N	\N	\N
580	8	1	580	Dressrosa - Episodio 580	2013-02-10	Canonico	\N	\N	\N	\N	\N
581	8	1	581	Dressrosa - Episodio 581	2013-02-17	Canonico	\N	\N	\N	\N	\N
582	8	1	582	Dressrosa - Episodio 582	2013-02-24	Canonico	\N	\N	\N	\N	\N
583	8	1	583	Dressrosa - Episodio 583	2013-03-03	Canonico	\N	\N	\N	\N	\N
584	8	1	584	Dressrosa - Episodio 584	2013-03-10	Canonico	\N	\N	\N	\N	\N
585	8	1	585	Dressrosa - Episodio 585	2013-03-17	Canonico	\N	\N	\N	\N	\N
586	8	1	586	Dressrosa - Episodio 586	2013-03-24	Canonico	\N	\N	\N	\N	\N
587	8	1	587	Dressrosa - Episodio 587	2013-03-31	Canonico	\N	\N	\N	\N	\N
588	8	1	588	Dressrosa - Episodio 588	2013-04-07	Canonico	\N	\N	\N	\N	\N
589	8	1	589	Dressrosa - Episodio 589	2013-04-14	Canonico	\N	\N	\N	\N	\N
590	8	1	590	Dressrosa - Episodio 590	2013-04-21	Filler	\N	\N	\N	\N	\N
591	8	1	591	Dressrosa - Episodio 591	2013-04-28	Canonico	\N	\N	\N	\N	\N
592	8	1	592	Dressrosa - Episodio 592	2013-05-05	Canonico	\N	\N	\N	\N	\N
593	8	1	593	Dressrosa - Episodio 593	2013-05-12	Canonico	\N	\N	\N	\N	\N
594	8	1	594	Dressrosa - Episodio 594	2013-05-19	Canonico	\N	\N	\N	\N	\N
595	8	1	595	Dressrosa - Episodio 595	2013-05-26	Canonico	\N	\N	\N	\N	\N
596	8	1	596	Dressrosa - Episodio 596	2013-06-02	Canonico	\N	\N	\N	\N	\N
597	8	1	597	Dressrosa - Episodio 597	2013-06-09	Canonico	\N	\N	\N	\N	\N
598	8	1	598	Dressrosa - Episodio 598	2013-06-16	Canonico	\N	\N	\N	\N	\N
599	8	1	599	Dressrosa - Episodio 599	2013-06-23	Canonico	\N	\N	\N	\N	\N
600	8	1	600	Dressrosa - Episodio 600	2013-06-30	Canonico	\N	\N	\N	\N	\N
601	8	1	601	Dressrosa - Episodio 601	2013-07-07	Canonico	\N	\N	\N	\N	\N
602	8	1	602	Dressrosa - Episodio 602	2013-07-14	Canonico	\N	\N	\N	\N	\N
603	8	1	603	Dressrosa - Episodio 603	2013-07-21	Canonico	\N	\N	\N	\N	\N
604	8	1	604	Dressrosa - Episodio 604	2013-07-28	Canonico	\N	\N	\N	\N	\N
605	8	1	605	Dressrosa - Episodio 605	2013-08-04	Canonico	\N	\N	\N	\N	\N
606	8	1	606	Dressrosa - Episodio 606	2013-08-11	Canonico	\N	\N	\N	\N	\N
607	8	1	607	Dressrosa - Episodio 607	2013-08-18	Canonico	\N	\N	\N	\N	\N
608	8	1	608	Dressrosa - Episodio 608	2013-08-25	Canonico	\N	\N	\N	\N	\N
609	8	1	609	Dressrosa - Episodio 609	2013-09-01	Canonico	\N	\N	\N	\N	\N
610	8	1	610	Dressrosa - Episodio 610	2013-09-08	Canonico	\N	\N	\N	\N	\N
611	8	1	611	Dressrosa - Episodio 611	2013-09-15	Canonico	\N	\N	\N	\N	\N
612	8	1	612	Dressrosa - Episodio 612	2013-09-22	Canonico	\N	\N	\N	\N	\N
613	8	1	613	Dressrosa - Episodio 613	2013-09-29	Canonico	\N	\N	\N	\N	\N
614	8	1	614	Dressrosa - Episodio 614	2013-10-06	Canonico	\N	\N	\N	\N	\N
615	8	1	615	Dressrosa - Episodio 615	2013-10-13	Filler	\N	\N	\N	\N	\N
616	8	1	616	Dressrosa - Episodio 616	2013-10-20	Canonico	\N	\N	\N	\N	\N
617	8	1	617	Dressrosa - Episodio 617	2013-10-27	Canonico	\N	\N	\N	\N	\N
618	8	1	618	Dressrosa - Episodio 618	2013-11-03	Canonico	\N	\N	\N	\N	\N
619	8	1	619	Dressrosa - Episodio 619	2013-11-10	Canonico	\N	\N	\N	\N	\N
620	8	1	620	Dressrosa - Episodio 620	2013-11-17	Canonico	\N	\N	\N	\N	\N
621	8	1	621	Dressrosa - Episodio 621	2013-11-24	Filler	\N	\N	\N	\N	\N
622	8	1	622	Dressrosa - Episodio 622	2013-12-01	Canonico	\N	\N	\N	\N	\N
623	8	1	623	Dressrosa - Episodio 623	2013-12-08	Canonico	\N	\N	\N	\N	\N
624	8	1	624	Dressrosa - Episodio 624	2013-12-15	Canonico	\N	\N	\N	\N	\N
625	8	1	625	Dressrosa - Episodio 625	2013-12-22	Canonico	\N	\N	\N	\N	\N
626	8	1	626	Dressrosa - Episodio 626	2013-12-29	Canonico	\N	\N	\N	\N	\N
627	8	1	627	Dressrosa - Episodio 627	2014-01-05	Canonico	\N	\N	\N	\N	\N
628	8	1	628	Dressrosa - Episodio 628	2014-01-12	Canonico	\N	\N	\N	\N	\N
629	8	1	629	Dressrosa - Episodio 629	2014-01-19	Canonico	\N	\N	\N	\N	\N
630	8	1	630	Dressrosa - Episodio 630	2014-01-26	Canonico	\N	\N	\N	\N	\N
631	8	1	631	Dressrosa - Episodio 631	2014-02-02	Canonico	\N	\N	\N	\N	\N
632	8	1	632	Dressrosa - Episodio 632	2014-02-09	Canonico	\N	\N	\N	\N	\N
633	8	1	633	Dressrosa - Episodio 633	2014-02-16	Canonico	\N	\N	\N	\N	\N
634	8	1	634	Dressrosa - Episodio 634	2014-02-23	Canonico	\N	\N	\N	\N	\N
635	8	1	635	Dressrosa - Episodio 635	2014-03-02	Canonico	\N	\N	\N	\N	\N
636	8	1	636	Dressrosa - Episodio 636	2014-03-09	Canonico	\N	\N	\N	\N	\N
637	8	1	637	Dressrosa - Episodio 637	2014-03-16	Filler	\N	\N	\N	\N	\N
638	8	1	638	Dressrosa - Episodio 638	2014-03-23	Canonico	\N	\N	\N	\N	\N
639	8	1	639	Dressrosa - Episodio 639	2014-03-30	Canonico	\N	\N	\N	\N	\N
640	8	1	640	Dressrosa - Episodio 640	2014-04-06	Canonico	\N	\N	\N	\N	\N
641	8	1	641	Dressrosa - Episodio 641	2014-04-13	Canonico	\N	\N	\N	\N	\N
642	8	1	642	Dressrosa - Episodio 642	2014-04-20	Canonico	\N	\N	\N	\N	\N
643	8	1	643	Dressrosa - Episodio 643	2014-04-27	Filler	\N	\N	\N	\N	\N
644	8	1	644	Dressrosa - Episodio 644	2014-05-04	Canonico	\N	\N	\N	\N	\N
645	8	1	645	Dressrosa - Episodio 645	2014-05-11	Canonico	\N	\N	\N	\N	\N
646	8	1	646	Dressrosa - Episodio 646	2014-05-18	Canonico	\N	\N	\N	\N	\N
647	8	1	647	Dressrosa - Episodio 647	2014-05-25	Canonico	\N	\N	\N	\N	\N
648	8	1	648	Dressrosa - Episodio 648	2014-06-01	Canonico	\N	\N	\N	\N	\N
649	8	1	649	Dressrosa - Episodio 649	2014-06-08	Canonico	\N	\N	\N	\N	\N
650	8	1	650	Dressrosa - Episodio 650	2014-06-15	Filler	\N	\N	\N	\N	\N
651	8	1	651	Dressrosa - Episodio 651	2014-06-22	Canonico	\N	\N	\N	\N	\N
652	8	1	652	Dressrosa - Episodio 652	2014-06-29	Canonico	\N	\N	\N	\N	\N
653	8	1	653	Dressrosa - Episodio 653	2014-07-06	Canonico	\N	\N	\N	\N	\N
654	8	1	654	Dressrosa - Episodio 654	2014-07-13	Canonico	\N	\N	\N	\N	\N
655	8	1	655	Dressrosa - Episodio 655	2014-07-20	Canonico	\N	\N	\N	\N	\N
656	8	1	656	Dressrosa - Episodio 656	2014-07-27	Canonico	\N	\N	\N	\N	\N
657	8	1	657	Dressrosa - Episodio 657	2014-08-03	Canonico	\N	\N	\N	\N	\N
658	8	1	658	Dressrosa - Episodio 658	2014-08-10	Canonico	\N	\N	\N	\N	\N
659	8	1	659	Dressrosa - Episodio 659	2014-08-17	Canonico	\N	\N	\N	\N	\N
660	8	1	660	Dressrosa - Episodio 660	2014-08-24	Canonico	\N	\N	\N	\N	\N
661	8	1	661	Dressrosa - Episodio 661	2014-08-31	Canonico	\N	\N	\N	\N	\N
662	8	1	662	Dressrosa - Episodio 662	2014-09-07	Canonico	\N	\N	\N	\N	\N
663	8	1	663	Dressrosa - Episodio 663	2014-09-14	Canonico	\N	\N	\N	\N	\N
664	8	1	664	Dressrosa - Episodio 664	2014-09-21	Canonico	\N	\N	\N	\N	\N
665	8	1	665	Dressrosa - Episodio 665	2014-09-28	Canonico	\N	\N	\N	\N	\N
666	8	1	666	Dressrosa - Episodio 666	2014-10-05	Canonico	\N	\N	\N	\N	\N
667	8	1	667	Dressrosa - Episodio 667	2014-10-12	Canonico	\N	\N	\N	\N	\N
668	8	1	668	Dressrosa - Episodio 668	2014-10-19	Canonico	\N	\N	\N	\N	\N
669	8	1	669	Dressrosa - Episodio 669	2014-10-26	Filler	\N	\N	\N	\N	\N
670	8	1	670	Dressrosa - Episodio 670	2014-11-02	Canonico	\N	\N	\N	\N	\N
671	8	1	671	Dressrosa - Episodio 671	2014-11-09	Canonico	\N	\N	\N	\N	\N
672	8	1	672	Dressrosa - Episodio 672	2014-11-16	Canonico	\N	\N	\N	\N	\N
673	8	1	673	Dressrosa - Episodio 673	2014-11-23	Canonico	\N	\N	\N	\N	\N
674	8	1	674	Dressrosa - Episodio 674	2014-11-30	Canonico	\N	\N	\N	\N	\N
675	8	1	675	Dressrosa - Episodio 675	2014-12-07	Canonico	\N	\N	\N	\N	\N
676	8	1	676	Dressrosa - Episodio 676	2014-12-14	Canonico	\N	\N	\N	\N	\N
677	8	1	677	Dressrosa - Episodio 677	2014-12-21	Canonico	\N	\N	\N	\N	\N
678	8	1	678	Dressrosa - Episodio 678	2014-12-28	Canonico	\N	\N	\N	\N	\N
679	8	1	679	Dressrosa - Episodio 679	2015-01-04	Canonico	\N	\N	\N	\N	\N
680	8	1	680	Dressrosa - Episodio 680	2015-01-11	Canonico	\N	\N	\N	\N	\N
681	8	1	681	Dressrosa - Episodio 681	2015-01-18	Canonico	\N	\N	\N	\N	\N
682	8	1	682	Dressrosa - Episodio 682	2015-01-25	Canonico	\N	\N	\N	\N	\N
683	8	1	683	Dressrosa - Episodio 683	2015-02-01	Canonico	\N	\N	\N	\N	\N
684	8	1	684	Dressrosa - Episodio 684	2015-02-08	Canonico	\N	\N	\N	\N	\N
685	8	1	685	Dressrosa - Episodio 685	2015-02-15	Canonico	\N	\N	\N	\N	\N
686	8	1	686	Dressrosa - Episodio 686	2015-02-22	Canonico	\N	\N	\N	\N	\N
687	8	1	687	Dressrosa - Episodio 687	2015-03-01	Canonico	\N	\N	\N	\N	\N
688	8	1	688	Dressrosa - Episodio 688	2015-03-08	Canonico	\N	\N	\N	\N	\N
689	8	1	689	Dressrosa - Episodio 689	2015-03-15	Canonico	\N	\N	\N	\N	\N
690	8	1	690	Dressrosa - Episodio 690	2015-03-22	Canonico	\N	\N	\N	\N	\N
691	8	1	691	Dressrosa - Episodio 691	2015-03-29	Canonico	\N	\N	\N	\N	\N
692	8	1	692	Dressrosa - Episodio 692	2015-04-05	Canonico	\N	\N	\N	\N	\N
693	8	1	693	Dressrosa - Episodio 693	2015-04-12	Canonico	\N	\N	\N	\N	\N
694	8	1	694	Dressrosa - Episodio 694	2015-04-19	Canonico	\N	\N	\N	\N	\N
695	8	1	695	Dressrosa - Episodio 695	2015-04-26	Canonico	\N	\N	\N	\N	\N
696	8	1	696	Dressrosa - Episodio 696	2015-05-03	Canonico	\N	\N	\N	\N	\N
697	8	1	697	Dressrosa - Episodio 697	2015-05-10	Canonico	\N	\N	\N	\N	\N
698	8	1	698	Dressrosa - Episodio 698	2015-05-17	Canonico	\N	\N	\N	\N	\N
699	8	1	699	Dressrosa - Episodio 699	2015-05-24	Canonico	\N	\N	\N	\N	\N
700	8	1	700	Dressrosa - Episodio 700	2015-05-31	Canonico	\N	\N	\N	\N	\N
701	8	1	701	Dressrosa - Episodio 701	2015-06-07	Canonico	\N	\N	\N	\N	\N
702	8	1	702	Dressrosa - Episodio 702	2015-06-14	Canonico	\N	\N	\N	\N	\N
703	8	1	703	Dressrosa - Episodio 703	2015-06-21	Canonico	\N	\N	\N	\N	\N
704	8	1	704	Dressrosa - Episodio 704	2015-06-28	Canonico	\N	\N	\N	\N	\N
705	8	1	705	Dressrosa - Episodio 705	2015-07-05	Canonico	\N	\N	\N	\N	\N
706	8	1	706	Dressrosa - Episodio 706	2015-07-12	Canonico	\N	\N	\N	\N	\N
707	8	1	707	Dressrosa - Episodio 707	2015-07-19	Canonico	\N	\N	\N	\N	\N
708	8	1	708	Dressrosa - Episodio 708	2015-07-26	Canonico	\N	\N	\N	\N	\N
709	8	1	709	Dressrosa - Episodio 709	2015-08-02	Canonico	\N	\N	\N	\N	\N
710	8	1	710	Dressrosa - Episodio 710	2015-08-09	Canonico	\N	\N	\N	\N	\N
711	8	1	711	Dressrosa - Episodio 711	2015-08-16	Canonico	\N	\N	\N	\N	\N
712	8	1	712	Dressrosa - Episodio 712	2015-08-23	Canonico	\N	\N	\N	\N	\N
713	8	1	713	Dressrosa - Episodio 713	2015-08-30	Filler	\N	\N	\N	\N	\N
714	8	1	714	Dressrosa - Episodio 714	2015-09-06	Canonico	\N	\N	\N	\N	\N
715	8	1	715	Dressrosa - Episodio 715	2015-09-13	Canonico	\N	\N	\N	\N	\N
716	8	1	716	Dressrosa - Episodio 716	2015-09-20	Canonico	\N	\N	\N	\N	\N
717	8	1	717	Dressrosa - Episodio 717	2015-09-27	Canonico	\N	\N	\N	\N	\N
718	8	1	718	Dressrosa - Episodio 718	2015-10-04	Canonico	\N	\N	\N	\N	\N
719	8	1	719	Dressrosa - Episodio 719	2015-10-11	Canonico	\N	\N	\N	\N	\N
720	8	1	720	Dressrosa - Episodio 720	2015-10-18	Canonico	\N	\N	\N	\N	\N
721	8	1	721	Dressrosa - Episodio 721	2015-10-25	Canonico	\N	\N	\N	\N	\N
722	8	1	722	Dressrosa - Episodio 722	2015-11-01	Canonico	\N	\N	\N	\N	\N
723	8	1	723	Dressrosa - Episodio 723	2015-11-08	Canonico	\N	\N	\N	\N	\N
724	8	1	724	Dressrosa - Episodio 724	2015-11-15	Canonico	\N	\N	\N	\N	\N
725	8	1	725	Dressrosa - Episodio 725	2015-11-22	Canonico	\N	\N	\N	\N	\N
726	8	1	726	Dressrosa - Episodio 726	2015-11-29	Canonico	\N	\N	\N	\N	\N
727	8	1	727	Dressrosa - Episodio 727	2015-12-06	Canonico	\N	\N	\N	\N	\N
728	8	1	728	Dressrosa - Episodio 728	2015-12-13	Canonico	\N	\N	\N	\N	\N
729	8	1	729	Dressrosa - Episodio 729	2015-12-20	Canonico	\N	\N	\N	\N	\N
730	8	1	730	Dressrosa - Episodio 730	2015-12-27	Canonico	\N	\N	\N	\N	\N
731	8	1	731	Dressrosa - Episodio 731	2016-01-03	Canonico	\N	\N	\N	\N	\N
732	8	1	732	Dressrosa - Episodio 732	2016-01-10	Canonico	\N	\N	\N	\N	\N
733	8	1	733	Dressrosa - Episodio 733	2016-01-17	Canonico	\N	\N	\N	\N	\N
734	8	1	734	Dressrosa - Episodio 734	2016-01-24	Canonico	\N	\N	\N	\N	\N
735	8	1	735	Dressrosa - Episodio 735	2016-01-31	Canonico	\N	\N	\N	\N	\N
736	8	1	736	Dressrosa - Episodio 736	2016-02-07	Canonico	\N	\N	\N	\N	\N
737	8	1	737	Dressrosa - Episodio 737	2016-02-14	Filler	\N	\N	\N	\N	\N
738	8	1	738	Dressrosa - Episodio 738	2016-02-21	Canonico	\N	\N	\N	\N	\N
739	8	1	739	Dressrosa - Episodio 739	2016-02-28	Canonico	\N	\N	\N	\N	\N
740	8	1	740	Dressrosa - Episodio 740	2016-03-06	Canonico	\N	\N	\N	\N	\N
741	8	1	741	Dressrosa - Episodio 741	2016-03-13	Filler	\N	\N	\N	\N	\N
742	8	1	742	Dressrosa - Episodio 742	2016-03-20	Canonico	\N	\N	\N	\N	\N
743	8	1	743	Dressrosa - Episodio 743	2016-03-27	Canonico	\N	\N	\N	\N	\N
744	8	1	744	Dressrosa - Episodio 744	2016-04-03	Canonico	\N	\N	\N	\N	\N
745	8	1	745	Dressrosa - Episodio 745	2016-04-10	Canonico	\N	\N	\N	\N	\N
746	8	1	746	Dressrosa - Episodio 746	2016-04-17	Canonico	\N	\N	\N	\N	\N
747	9	1	747	Whole Cake Island - Episodio 747	2016-06-26	Canonico	\N	\N	\N	\N	\N
748	9	1	748	Whole Cake Island - Episodio 748	2016-07-03	Canonico	\N	\N	\N	\N	\N
749	9	1	749	Whole Cake Island - Episodio 749	2016-07-10	Canonico	\N	\N	\N	\N	\N
750	9	1	750	Whole Cake Island - Episodio 750	2016-07-17	Canonico	\N	\N	\N	\N	\N
751	9	1	751	Whole Cake Island - Episodio 751	2016-07-24	Canonico	\N	\N	\N	\N	\N
752	9	1	752	Whole Cake Island - Episodio 752	2016-07-31	Canonico	\N	\N	\N	\N	\N
753	9	1	753	Whole Cake Island - Episodio 753	2016-08-07	Canonico	\N	\N	\N	\N	\N
754	9	1	754	Whole Cake Island - Episodio 754	2016-08-14	Canonico	\N	\N	\N	\N	\N
755	9	1	755	Whole Cake Island - Episodio 755	2016-08-21	Canonico	\N	\N	\N	\N	\N
756	9	1	756	Whole Cake Island - Episodio 756	2016-08-28	Canonico	\N	\N	\N	\N	\N
757	9	1	757	Whole Cake Island - Episodio 757	2016-09-04	Canonico	\N	\N	\N	\N	\N
758	9	1	758	Whole Cake Island - Episodio 758	2016-09-11	Filler	\N	\N	\N	\N	\N
759	9	1	759	Whole Cake Island - Episodio 759	2016-09-18	Canonico	\N	\N	\N	\N	\N
760	9	1	760	Whole Cake Island - Episodio 760	2016-09-25	Canonico	\N	\N	\N	\N	\N
761	9	1	761	Whole Cake Island - Episodio 761	2016-10-02	Canonico	\N	\N	\N	\N	\N
762	9	1	762	Whole Cake Island - Episodio 762	2016-10-09	Canonico	\N	\N	\N	\N	\N
763	9	1	763	Whole Cake Island - Episodio 763	2016-10-16	Canonico	\N	\N	\N	\N	\N
764	9	1	764	Whole Cake Island - Episodio 764	2016-10-23	Canonico	\N	\N	\N	\N	\N
765	9	1	765	Whole Cake Island - Episodio 765	2016-10-30	Canonico	\N	\N	\N	\N	\N
766	9	1	766	Whole Cake Island - Episodio 766	2016-11-06	Canonico	\N	\N	\N	\N	\N
767	9	1	767	Whole Cake Island - Episodio 767	2016-11-13	Canonico	\N	\N	\N	\N	\N
768	9	1	768	Whole Cake Island - Episodio 768	2016-11-20	Canonico	\N	\N	\N	\N	\N
769	9	1	769	Whole Cake Island - Episodio 769	2016-11-27	Canonico	\N	\N	\N	\N	\N
770	9	1	770	Whole Cake Island - Episodio 770	2016-12-04	Canonico	\N	\N	\N	\N	\N
771	9	1	771	Whole Cake Island - Episodio 771	2016-12-11	Canonico	\N	\N	\N	\N	\N
772	9	1	772	Whole Cake Island - Episodio 772	2016-12-18	Canonico	\N	\N	\N	\N	\N
773	9	1	773	Whole Cake Island - Episodio 773	2016-12-25	Canonico	\N	\N	\N	\N	\N
774	9	1	774	Whole Cake Island - Episodio 774	2017-01-01	Canonico	\N	\N	\N	\N	\N
775	9	1	775	Whole Cake Island - Episodio 775	2017-01-08	Canonico	\N	\N	\N	\N	\N
776	9	1	776	Whole Cake Island - Episodio 776	2017-01-15	Canonico	\N	\N	\N	\N	\N
777	9	1	777	Whole Cake Island - Episodio 777	2017-01-22	Canonico	\N	\N	\N	\N	\N
778	9	1	778	Whole Cake Island - Episodio 778	2017-01-29	Canonico	\N	\N	\N	\N	\N
779	9	1	779	Whole Cake Island - Episodio 779	2017-02-05	Canonico	\N	\N	\N	\N	\N
780	9	1	780	Whole Cake Island - Episodio 780	2017-02-12	Canonico	\N	\N	\N	\N	\N
781	9	1	781	Whole Cake Island - Episodio 781	2017-02-19	Canonico	\N	\N	\N	\N	\N
782	9	1	782	Whole Cake Island - Episodio 782	2017-02-26	Canonico	\N	\N	\N	\N	\N
783	9	1	783	Whole Cake Island - Episodio 783	2017-03-05	Canonico	\N	\N	\N	\N	\N
784	9	1	784	Whole Cake Island - Episodio 784	2017-03-12	Canonico	\N	\N	\N	\N	\N
785	9	1	785	Whole Cake Island - Episodio 785	2017-03-19	Canonico	\N	\N	\N	\N	\N
786	9	1	786	Whole Cake Island - Episodio 786	2017-03-26	Canonico	\N	\N	\N	\N	\N
787	9	1	787	Whole Cake Island - Episodio 787	2017-04-02	Canonico	\N	\N	\N	\N	\N
788	9	1	788	Whole Cake Island - Episodio 788	2017-04-09	Canonico	\N	\N	\N	\N	\N
789	9	1	789	Whole Cake Island - Episodio 789	2017-04-16	Canonico	\N	\N	\N	\N	\N
790	9	1	790	Whole Cake Island - Episodio 790	2017-04-23	Canonico	\N	\N	\N	\N	\N
791	9	1	791	Whole Cake Island - Episodio 791	2017-04-30	Canonico	\N	\N	\N	\N	\N
792	9	1	792	Whole Cake Island - Episodio 792	2017-05-07	Canonico	\N	\N	\N	\N	\N
793	9	1	793	Whole Cake Island - Episodio 793	2017-05-14	Canonico	\N	\N	\N	\N	\N
794	9	1	794	Whole Cake Island - Episodio 794	2017-05-21	Canonico	\N	\N	\N	\N	\N
795	9	1	795	Whole Cake Island - Episodio 795	2017-05-28	Canonico	\N	\N	\N	\N	\N
796	9	1	796	Whole Cake Island - Episodio 796	2017-06-04	Canonico	\N	\N	\N	\N	\N
797	9	1	797	Whole Cake Island - Episodio 797	2017-06-11	Canonico	\N	\N	\N	\N	\N
798	9	1	798	Whole Cake Island - Episodio 798	2017-06-18	Canonico	\N	\N	\N	\N	\N
799	9	1	799	Whole Cake Island - Episodio 799	2017-06-25	Canonico	\N	\N	\N	\N	\N
800	9	1	800	Whole Cake Island - Episodio 800	2017-07-02	Canonico	\N	\N	\N	\N	\N
801	9	1	801	Whole Cake Island - Episodio 801	2017-07-09	Filler	\N	\N	\N	\N	\N
802	9	1	802	Whole Cake Island - Episodio 802	2017-07-16	Canonico	\N	\N	\N	\N	\N
803	9	1	803	Whole Cake Island - Episodio 803	2017-07-23	Canonico	\N	\N	\N	\N	\N
804	9	1	804	Whole Cake Island - Episodio 804	2017-07-30	Canonico	\N	\N	\N	\N	\N
805	9	1	805	Whole Cake Island - Episodio 805	2017-08-06	Canonico	\N	\N	\N	\N	\N
806	9	1	806	Whole Cake Island - Episodio 806	2017-08-13	Canonico	\N	\N	\N	\N	\N
807	9	1	807	Whole Cake Island - Episodio 807	2017-08-20	Canonico	\N	\N	\N	\N	\N
808	9	1	808	Whole Cake Island - Episodio 808	2017-08-27	Canonico	\N	\N	\N	\N	\N
809	9	1	809	Whole Cake Island - Episodio 809	2017-09-03	Canonico	\N	\N	\N	\N	\N
810	9	1	810	Whole Cake Island - Episodio 810	2017-09-10	Filler	\N	\N	\N	\N	\N
811	9	1	811	Whole Cake Island - Episodio 811	2017-09-17	Canonico	\N	\N	\N	\N	\N
812	9	1	812	Whole Cake Island - Episodio 812	2017-09-24	Canonico	\N	\N	\N	\N	\N
813	9	1	813	Whole Cake Island - Episodio 813	2017-10-01	Canonico	\N	\N	\N	\N	\N
814	9	1	814	Whole Cake Island - Episodio 814	2017-10-08	Canonico	\N	\N	\N	\N	\N
815	9	1	815	Whole Cake Island - Episodio 815	2017-10-15	Canonico	\N	\N	\N	\N	\N
816	9	1	816	Whole Cake Island - Episodio 816	2017-10-22	Canonico	\N	\N	\N	\N	\N
817	9	1	817	Whole Cake Island - Episodio 817	2017-10-29	Canonico	\N	\N	\N	\N	\N
818	9	1	818	Whole Cake Island - Episodio 818	2017-11-05	Canonico	\N	\N	\N	\N	\N
819	9	1	819	Whole Cake Island - Episodio 819	2017-11-12	Canonico	\N	\N	\N	\N	\N
820	9	1	820	Whole Cake Island - Episodio 820	2017-11-19	Canonico	\N	\N	\N	\N	\N
821	9	1	821	Whole Cake Island - Episodio 821	2017-11-26	Canonico	\N	\N	\N	\N	\N
822	9	1	822	Whole Cake Island - Episodio 822	2017-12-03	Canonico	\N	\N	\N	\N	\N
823	9	1	823	Whole Cake Island - Episodio 823	2017-12-10	Canonico	\N	\N	\N	\N	\N
824	9	1	824	Whole Cake Island - Episodio 824	2017-12-17	Canonico	\N	\N	\N	\N	\N
825	9	1	825	Whole Cake Island - Episodio 825	2017-12-24	Filler	\N	\N	\N	\N	\N
826	9	1	826	Whole Cake Island - Episodio 826	2017-12-31	Canonico	\N	\N	\N	\N	\N
827	9	1	827	Whole Cake Island - Episodio 827	2018-01-07	Canonico	\N	\N	\N	\N	\N
828	9	1	828	Whole Cake Island - Episodio 828	2018-01-14	Canonico	\N	\N	\N	\N	\N
829	9	1	829	Whole Cake Island - Episodio 829	2018-01-21	Canonico	\N	\N	\N	\N	\N
830	9	1	830	Whole Cake Island - Episodio 830	2018-01-28	Canonico	\N	\N	\N	\N	\N
831	9	1	831	Whole Cake Island - Episodio 831	2018-02-04	Canonico	\N	\N	\N	\N	\N
832	9	1	832	Whole Cake Island - Episodio 832	2018-02-11	Canonico	\N	\N	\N	\N	\N
833	9	1	833	Whole Cake Island - Episodio 833	2018-02-18	Filler	\N	\N	\N	\N	\N
834	9	1	834	Whole Cake Island - Episodio 834	2018-02-25	Canonico	\N	\N	\N	\N	\N
835	9	1	835	Whole Cake Island - Episodio 835	2018-03-04	Canonico	\N	\N	\N	\N	\N
836	9	1	836	Whole Cake Island - Episodio 836	2018-03-11	Canonico	\N	\N	\N	\N	\N
837	9	1	837	Whole Cake Island - Episodio 837	2018-03-18	Canonico	\N	\N	\N	\N	\N
838	9	1	838	Whole Cake Island - Episodio 838	2018-03-25	Canonico	\N	\N	\N	\N	\N
839	9	1	839	Whole Cake Island - Episodio 839	2018-04-01	Canonico	\N	\N	\N	\N	\N
840	9	1	840	Whole Cake Island - Episodio 840	2018-04-08	Filler	\N	\N	\N	\N	\N
841	9	1	841	Whole Cake Island - Episodio 841	2018-04-15	Canonico	\N	\N	\N	\N	\N
842	9	1	842	Whole Cake Island - Episodio 842	2018-04-22	Canonico	\N	\N	\N	\N	\N
843	9	1	843	Whole Cake Island - Episodio 843	2018-04-29	Canonico	\N	\N	\N	\N	\N
844	9	1	844	Whole Cake Island - Episodio 844	2018-05-06	Canonico	\N	\N	\N	\N	\N
845	9	1	845	Whole Cake Island - Episodio 845	2018-05-13	Canonico	\N	\N	\N	\N	\N
846	9	1	846	Whole Cake Island - Episodio 846	2018-05-20	Canonico	\N	\N	\N	\N	\N
847	9	1	847	Whole Cake Island - Episodio 847	2018-05-27	Canonico	\N	\N	\N	\N	\N
848	9	1	848	Whole Cake Island - Episodio 848	2018-06-03	Filler	\N	\N	\N	\N	\N
849	9	1	849	Whole Cake Island - Episodio 849	2018-06-10	Canonico	\N	\N	\N	\N	\N
850	9	1	850	Whole Cake Island - Episodio 850	2018-06-17	Canonico	\N	\N	\N	\N	\N
851	9	1	851	Whole Cake Island - Episodio 851	2018-06-24	Canonico	\N	\N	\N	\N	\N
852	9	1	852	Whole Cake Island - Episodio 852	2018-07-01	Canonico	\N	\N	\N	\N	\N
853	9	1	853	Whole Cake Island - Episodio 853	2018-07-08	Canonico	\N	\N	\N	\N	\N
854	9	1	854	Whole Cake Island - Episodio 854	2018-07-15	Canonico	\N	\N	\N	\N	\N
855	9	1	855	Whole Cake Island - Episodio 855	2018-07-22	Canonico	\N	\N	\N	\N	\N
856	9	1	856	Whole Cake Island - Episodio 856	2018-07-29	Canonico	\N	\N	\N	\N	\N
857	9	1	857	Whole Cake Island - Episodio 857	2018-08-05	Canonico	\N	\N	\N	\N	\N
858	9	1	858	Whole Cake Island - Episodio 858	2018-08-12	Canonico	\N	\N	\N	\N	\N
859	9	1	859	Whole Cake Island - Episodio 859	2018-08-19	Canonico	\N	\N	\N	\N	\N
860	9	1	860	Whole Cake Island - Episodio 860	2018-08-26	Canonico	\N	\N	\N	\N	\N
861	9	1	861	Whole Cake Island - Episodio 861	2018-09-02	Canonico	\N	\N	\N	\N	\N
862	9	1	862	Whole Cake Island - Episodio 862	2018-09-09	Canonico	\N	\N	\N	\N	\N
863	9	1	863	Whole Cake Island - Episodio 863	2018-09-16	Canonico	\N	\N	\N	\N	\N
864	9	1	864	Whole Cake Island - Episodio 864	2018-09-23	Canonico	\N	\N	\N	\N	\N
865	9	1	865	Whole Cake Island - Episodio 865	2018-09-30	Canonico	\N	\N	\N	\N	\N
866	9	1	866	Whole Cake Island - Episodio 866	2018-10-07	Canonico	\N	\N	\N	\N	\N
867	9	1	867	Whole Cake Island - Episodio 867	2018-10-14	Canonico	\N	\N	\N	\N	\N
868	9	1	868	Whole Cake Island - Episodio 868	2018-10-21	Canonico	\N	\N	\N	\N	\N
869	9	1	869	Whole Cake Island - Episodio 869	2018-10-28	Canonico	\N	\N	\N	\N	\N
870	9	1	870	Whole Cake Island - Episodio 870	2018-11-04	Canonico	\N	\N	\N	\N	\N
871	9	1	871	Whole Cake Island - Episodio 871	2018-11-11	Canonico	\N	\N	\N	\N	\N
872	9	1	872	Whole Cake Island - Episodio 872	2018-11-18	Canonico	\N	\N	\N	\N	\N
873	9	1	873	Whole Cake Island - Episodio 873	2018-11-25	Filler	\N	\N	\N	\N	\N
874	9	1	874	Whole Cake Island - Episodio 874	2018-12-02	Canonico	\N	\N	\N	\N	\N
875	9	1	875	Whole Cake Island - Episodio 875	2018-12-09	Canonico	\N	\N	\N	\N	\N
876	9	1	876	Whole Cake Island - Episodio 876	2018-12-16	Canonico	\N	\N	\N	\N	\N
877	9	1	877	Whole Cake Island - Episodio 877	2018-12-23	Canonico	\N	\N	\N	\N	\N
878	10	1	878	Pais de Wano - Episodio 878	2019-04-14	Canonico	\N	\N	\N	\N	\N
879	10	1	879	Pais de Wano - Episodio 879	2019-04-21	Canonico	\N	\N	\N	\N	\N
880	10	1	880	Pais de Wano - Episodio 880	2019-04-28	Canonico	\N	\N	\N	\N	\N
881	10	1	881	Pais de Wano - Episodio 881	2019-05-05	Canonico	\N	\N	\N	\N	\N
882	10	1	882	Pais de Wano - Episodio 882	2019-05-12	Canonico	\N	\N	\N	\N	\N
883	10	1	883	Pais de Wano - Episodio 883	2019-05-19	Canonico	\N	\N	\N	\N	\N
884	10	1	884	Pais de Wano - Episodio 884	2019-05-26	Canonico	\N	\N	\N	\N	\N
885	10	1	885	Pais de Wano - Episodio 885	2019-06-02	Canonico	\N	\N	\N	\N	\N
886	10	1	886	Pais de Wano - Episodio 886	2019-06-09	Canonico	\N	\N	\N	\N	\N
887	10	1	887	Pais de Wano - Episodio 887	2019-06-16	Canonico	\N	\N	\N	\N	\N
888	10	1	888	Pais de Wano - Episodio 888	2019-06-23	Canonico	\N	\N	\N	\N	\N
889	10	1	889	Pais de Wano - Episodio 889	2019-06-30	Canonico	\N	\N	\N	\N	\N
890	10	1	890	Pais de Wano - Episodio 890	2019-07-07	Filler	\N	\N	\N	\N	\N
891	10	1	891	Pais de Wano - Episodio 891	2019-07-14	Canonico	\N	\N	\N	\N	\N
892	10	1	892	Pais de Wano - Episodio 892	2019-07-21	Canonico	\N	\N	\N	\N	\N
893	10	1	893	Pais de Wano - Episodio 893	2019-07-28	Canonico	\N	\N	\N	\N	\N
894	10	1	894	Pais de Wano - Episodio 894	2019-08-04	Canonico	\N	\N	\N	\N	\N
895	10	1	895	Pais de Wano - Episodio 895	2019-08-11	Canonico	\N	\N	\N	\N	\N
896	10	1	896	Pais de Wano - Episodio 896	2019-08-18	Canonico	\N	\N	\N	\N	\N
897	10	1	897	Pais de Wano - Episodio 897	2019-08-25	Filler	\N	\N	\N	\N	\N
898	10	1	898	Pais de Wano - Episodio 898	2019-09-01	Canonico	\N	\N	\N	\N	\N
899	10	1	899	Pais de Wano - Episodio 899	2019-09-08	Canonico	\N	\N	\N	\N	\N
900	10	1	900	Pais de Wano - Episodio 900	2019-09-15	Canonico	\N	\N	\N	\N	\N
901	10	1	901	Pais de Wano - Episodio 901	2019-09-22	Canonico	\N	\N	\N	\N	\N
902	10	1	902	Pais de Wano - Episodio 902	2019-09-29	Canonico	\N	\N	\N	\N	\N
903	10	1	903	Pais de Wano - Episodio 903	2019-10-06	Canonico	\N	\N	\N	\N	\N
904	10	1	904	Pais de Wano - Episodio 904	2019-10-13	Canonico	\N	\N	\N	\N	\N
905	10	1	905	Pais de Wano - Episodio 905	2019-10-20	Filler	\N	\N	\N	\N	\N
906	10	1	906	Pais de Wano - Episodio 906	2019-10-27	Canonico	\N	\N	\N	\N	\N
907	10	1	907	Pais de Wano - Episodio 907	2019-11-03	Canonico	\N	\N	\N	\N	\N
908	10	1	908	Pais de Wano - Episodio 908	2019-11-10	Canonico	\N	\N	\N	\N	\N
909	10	1	909	Pais de Wano - Episodio 909	2019-11-17	Canonico	\N	\N	\N	\N	\N
910	10	1	910	Pais de Wano - Episodio 910	2019-11-24	Canonico	\N	\N	\N	\N	\N
911	10	1	911	Pais de Wano - Episodio 911	2019-12-01	Canonico	\N	\N	\N	\N	\N
912	10	1	912	Pais de Wano - Episodio 912	2019-12-08	Canonico	\N	\N	\N	\N	\N
913	10	1	913	Pais de Wano - Episodio 913	2019-12-15	Canonico	\N	\N	\N	\N	\N
914	10	1	914	Pais de Wano - Episodio 914	2019-12-22	Canonico	\N	\N	\N	\N	\N
915	10	1	915	Pais de Wano - Episodio 915	2019-12-29	Canonico	\N	\N	\N	\N	\N
916	10	1	916	Pais de Wano - Episodio 916	2020-01-05	Canonico	\N	\N	\N	\N	\N
917	10	1	917	Pais de Wano - Episodio 917	2020-01-12	Canonico	\N	\N	\N	\N	\N
918	10	1	918	Pais de Wano - Episodio 918	2020-01-19	Canonico	\N	\N	\N	\N	\N
919	10	1	919	Pais de Wano - Episodio 919	2020-01-26	Canonico	\N	\N	\N	\N	\N
920	10	1	920	Pais de Wano - Episodio 920	2020-02-02	Canonico	\N	\N	\N	\N	\N
921	10	1	921	Pais de Wano - Episodio 921	2020-02-09	Canonico	\N	\N	\N	\N	\N
922	10	1	922	Pais de Wano - Episodio 922	2020-02-16	Canonico	\N	\N	\N	\N	\N
923	10	1	923	Pais de Wano - Episodio 923	2020-02-23	Canonico	\N	\N	\N	\N	\N
924	10	1	924	Pais de Wano - Episodio 924	2020-03-01	Canonico	\N	\N	\N	\N	\N
925	10	1	925	Pais de Wano - Episodio 925	2020-03-08	Canonico	\N	\N	\N	\N	\N
926	10	1	926	Pais de Wano - Episodio 926	2020-03-15	Canonico	\N	\N	\N	\N	\N
927	10	1	927	Pais de Wano - Episodio 927	2020-03-22	Canonico	\N	\N	\N	\N	\N
928	10	1	928	Pais de Wano - Episodio 928	2020-03-29	Canonico	\N	\N	\N	\N	\N
929	10	1	929	Pais de Wano - Episodio 929	2020-04-05	Canonico	\N	\N	\N	\N	\N
930	10	1	930	Pais de Wano - Episodio 930	2020-04-12	Canonico	\N	\N	\N	\N	\N
931	10	1	931	Pais de Wano - Episodio 931	2020-04-19	Canonico	\N	\N	\N	\N	\N
932	10	1	932	Pais de Wano - Episodio 932	2020-04-26	Canonico	\N	\N	\N	\N	\N
933	10	1	933	Pais de Wano - Episodio 933	2020-05-03	Canonico	\N	\N	\N	\N	\N
934	10	1	934	Pais de Wano - Episodio 934	2020-05-10	Canonico	\N	\N	\N	\N	\N
935	10	1	935	Pais de Wano - Episodio 935	2020-05-17	Canonico	\N	\N	\N	\N	\N
936	10	1	936	Pais de Wano - Episodio 936	2020-05-24	Canonico	\N	\N	\N	\N	\N
937	10	1	937	Pais de Wano - Episodio 937	2020-05-31	Canonico	\N	\N	\N	\N	\N
938	10	1	938	Pais de Wano - Episodio 938	2020-06-07	Canonico	\N	\N	\N	\N	\N
939	10	1	939	Pais de Wano - Episodio 939	2020-06-14	Canonico	\N	\N	\N	\N	\N
940	10	1	940	Pais de Wano - Episodio 940	2020-06-21	Canonico	\N	\N	\N	\N	\N
941	10	1	941	Pais de Wano - Episodio 941	2020-06-28	Canonico	\N	\N	\N	\N	\N
942	10	1	942	Pais de Wano - Episodio 942	2020-07-05	Canonico	\N	\N	\N	\N	\N
943	10	1	943	Pais de Wano - Episodio 943	2020-07-12	Canonico	\N	\N	\N	\N	\N
944	10	1	944	Pais de Wano - Episodio 944	2020-07-19	Canonico	\N	\N	\N	\N	\N
945	10	1	945	Pais de Wano - Episodio 945	2020-07-26	Filler	\N	\N	\N	\N	\N
946	10	1	946	Pais de Wano - Episodio 946	2020-08-02	Canonico	\N	\N	\N	\N	\N
947	10	1	947	Pais de Wano - Episodio 947	2020-08-09	Canonico	\N	\N	\N	\N	\N
948	10	1	948	Pais de Wano - Episodio 948	2020-08-16	Canonico	\N	\N	\N	\N	\N
949	10	1	949	Pais de Wano - Episodio 949	2020-08-23	Canonico	\N	\N	\N	\N	\N
950	10	1	950	Pais de Wano - Episodio 950	2020-08-30	Filler	\N	\N	\N	\N	\N
951	10	1	951	Pais de Wano - Episodio 951	2020-09-06	Canonico	\N	\N	\N	\N	\N
952	10	1	952	Pais de Wano - Episodio 952	2020-09-13	Canonico	\N	\N	\N	\N	\N
953	10	1	953	Pais de Wano - Episodio 953	2020-09-20	Filler	\N	\N	\N	\N	\N
954	10	1	954	Pais de Wano - Episodio 954	2020-09-27	Canonico	\N	\N	\N	\N	\N
955	10	1	955	Pais de Wano - Episodio 955	2020-10-04	Filler	\N	\N	\N	\N	\N
956	10	1	956	Pais de Wano - Episodio 956	2020-10-11	Canonico	\N	\N	\N	\N	\N
957	10	1	957	Pais de Wano - Episodio 957	2020-10-18	Canonico	\N	\N	\N	\N	\N
958	10	1	958	Pais de Wano - Episodio 958	2020-10-25	Canonico	\N	\N	\N	\N	\N
959	10	1	959	Pais de Wano - Episodio 959	2020-11-01	Canonico	\N	\N	\N	\N	\N
960	10	1	960	Pais de Wano - Episodio 960	2020-11-08	Canonico	\N	\N	\N	\N	\N
961	10	1	961	Pais de Wano - Episodio 961	2020-11-15	Canonico	\N	\N	\N	\N	\N
962	10	1	962	Pais de Wano - Episodio 962	2020-11-22	Canonico	\N	\N	\N	\N	\N
963	10	1	963	Pais de Wano - Episodio 963	2020-11-29	Canonico	\N	\N	\N	\N	\N
964	10	1	964	Pais de Wano - Episodio 964	2020-12-06	Canonico	\N	\N	\N	\N	\N
965	10	1	965	Pais de Wano - Episodio 965	2020-12-13	Canonico	\N	\N	\N	\N	\N
966	10	1	966	Pais de Wano - Episodio 966	2020-12-20	Canonico	\N	\N	\N	\N	\N
967	10	1	967	Pais de Wano - Episodio 967	2020-12-27	Canonico	\N	\N	\N	\N	\N
968	10	1	968	Pais de Wano - Episodio 968	2021-01-03	Canonico	\N	\N	\N	\N	\N
969	10	1	969	Pais de Wano - Episodio 969	2021-01-10	Canonico	\N	\N	\N	\N	\N
970	10	1	970	Pais de Wano - Episodio 970	2021-01-17	Canonico	\N	\N	\N	\N	\N
971	10	1	971	Pais de Wano - Episodio 971	2021-01-24	Canonico	\N	\N	\N	\N	\N
972	10	1	972	Pais de Wano - Episodio 972	2021-01-31	Canonico	\N	\N	\N	\N	\N
973	10	1	973	Pais de Wano - Episodio 973	2021-02-07	Canonico	\N	\N	\N	\N	\N
974	10	1	974	Pais de Wano - Episodio 974	2021-02-14	Canonico	\N	\N	\N	\N	\N
975	10	1	975	Pais de Wano - Episodio 975	2021-02-21	Canonico	\N	\N	\N	\N	\N
976	10	1	976	Pais de Wano - Episodio 976	2021-02-28	Canonico	\N	\N	\N	\N	\N
977	10	1	977	Pais de Wano - Episodio 977	2021-03-07	Canonico	\N	\N	\N	\N	\N
978	10	1	978	Pais de Wano - Episodio 978	2021-03-14	Canonico	\N	\N	\N	\N	\N
979	10	1	979	Pais de Wano - Episodio 979	2021-03-21	Canonico	\N	\N	\N	\N	\N
980	10	1	980	Pais de Wano - Episodio 980	2021-03-28	Canonico	\N	\N	\N	\N	\N
981	10	1	981	Pais de Wano - Episodio 981	2021-04-04	Canonico	\N	\N	\N	\N	\N
982	10	1	982	Pais de Wano - Episodio 982	2021-04-11	Filler	\N	\N	\N	\N	\N
983	10	1	983	Pais de Wano - Episodio 983	2021-04-18	Canonico	\N	\N	\N	\N	\N
984	10	1	984	Pais de Wano - Episodio 984	2021-04-25	Filler	\N	\N	\N	\N	\N
985	10	1	985	Pais de Wano - Episodio 985	2021-05-02	Canonico	\N	\N	\N	\N	\N
986	10	1	986	Pais de Wano - Episodio 986	2021-05-09	Canonico	\N	\N	\N	\N	\N
987	10	1	987	Pais de Wano - Episodio 987	2021-05-16	Canonico	\N	\N	\N	\N	\N
988	10	1	988	Pais de Wano - Episodio 988	2021-05-23	Canonico	\N	\N	\N	\N	\N
989	10	1	989	Pais de Wano - Episodio 989	2021-05-30	Canonico	\N	\N	\N	\N	\N
990	10	1	990	Pais de Wano - Episodio 990	2021-06-06	Filler	\N	\N	\N	\N	\N
991	10	1	991	Pais de Wano - Episodio 991	2021-06-13	Canonico	\N	\N	\N	\N	\N
992	10	1	992	Pais de Wano - Episodio 992	2021-06-20	Canonico	\N	\N	\N	\N	\N
993	10	1	993	Pais de Wano - Episodio 993	2021-06-27	Canonico	\N	\N	\N	\N	\N
994	10	1	994	Pais de Wano - Episodio 994	2021-07-04	Canonico	\N	\N	\N	\N	\N
995	10	1	995	Pais de Wano - Episodio 995	2021-07-11	Canonico	\N	\N	\N	\N	\N
996	10	1	996	Pais de Wano - Episodio 996	2021-07-18	Canonico	\N	\N	\N	\N	\N
997	10	1	997	Pais de Wano - Episodio 997	2021-07-25	Canonico	\N	\N	\N	\N	\N
998	10	1	998	Pais de Wano - Episodio 998	2021-08-01	Canonico	\N	\N	\N	\N	\N
999	10	1	999	Pais de Wano - Episodio 999	2021-08-08	Canonico	\N	\N	\N	\N	\N
1000	10	1	1000	Pais de Wano - Episodio 1000	2021-08-15	Canonico	\N	\N	\N	\N	\N
1001	10	1	1001	Pais de Wano - Episodio 1001	2021-08-22	Canonico	\N	\N	\N	\N	\N
1002	10	1	1002	Pais de Wano - Episodio 1002	2021-08-29	Canonico	\N	\N	\N	\N	\N
1003	10	1	1003	Pais de Wano - Episodio 1003	2021-09-05	Canonico	\N	\N	\N	\N	\N
1004	10	1	1004	Pais de Wano - Episodio 1004	2021-09-12	Canonico	\N	\N	\N	\N	\N
1005	10	1	1005	Pais de Wano - Episodio 1005	2021-09-19	Canonico	\N	\N	\N	\N	\N
1006	10	1	1006	Pais de Wano - Episodio 1006	2021-09-26	Canonico	\N	\N	\N	\N	\N
1007	10	1	1007	Pais de Wano - Episodio 1007	2021-10-03	Canonico	\N	\N	\N	\N	\N
1008	10	1	1008	Pais de Wano - Episodio 1008	2021-10-10	Canonico	\N	\N	\N	\N	\N
1009	10	1	1009	Pais de Wano - Episodio 1009	2021-10-17	Canonico	\N	\N	\N	\N	\N
1010	10	1	1010	Pais de Wano - Episodio 1010	2021-10-24	Canonico	\N	\N	\N	\N	\N
1011	10	1	1011	Pais de Wano - Episodio 1011	2021-10-31	Canonico	\N	\N	\N	\N	\N
1012	10	1	1012	Pais de Wano - Episodio 1012	2021-11-07	Canonico	\N	\N	\N	\N	\N
1013	10	1	1013	Pais de Wano - Episodio 1013	2021-11-14	Canonico	\N	\N	\N	\N	\N
1014	10	1	1014	Pais de Wano - Episodio 1014	2021-11-21	Canonico	\N	\N	\N	\N	\N
1015	10	1	1015	Pais de Wano - Episodio 1015	2021-11-28	Canonico	\N	\N	\N	\N	\N
1016	10	1	1016	Pais de Wano - Episodio 1016	2021-12-05	Canonico	\N	\N	\N	\N	\N
1017	10	1	1017	Pais de Wano - Episodio 1017	2021-12-12	Canonico	\N	\N	\N	\N	\N
1018	10	1	1018	Pais de Wano - Episodio 1018	2021-12-19	Canonico	\N	\N	\N	\N	\N
1019	10	1	1019	Pais de Wano - Episodio 1019	2021-12-26	Canonico	\N	\N	\N	\N	\N
1020	10	1	1020	Pais de Wano - Episodio 1020	2022-01-02	Canonico	\N	\N	\N	\N	\N
1021	10	1	1021	Pais de Wano - Episodio 1021	2022-01-09	Canonico	\N	\N	\N	\N	\N
1022	10	1	1022	Pais de Wano - Episodio 1022	2022-01-16	Canonico	\N	\N	\N	\N	\N
1023	10	1	1023	Pais de Wano - Episodio 1023	2022-01-23	Canonico	\N	\N	\N	\N	\N
1024	10	1	1024	Pais de Wano - Episodio 1024	2022-01-30	Canonico	\N	\N	\N	\N	\N
1025	10	1	1025	Pais de Wano - Episodio 1025	2022-02-06	Canonico	\N	\N	\N	\N	\N
1026	10	1	1026	Pais de Wano - Episodio 1026	2022-02-13	Canonico	\N	\N	\N	\N	\N
1027	10	1	1027	Pais de Wano - Episodio 1027	2022-02-20	Canonico	\N	\N	\N	\N	\N
1028	10	1	1028	Pais de Wano - Episodio 1028	2022-02-27	Filler	\N	\N	\N	\N	\N
1029	10	1	1029	Pais de Wano - Episodio 1029	2022-03-06	Canonico	\N	\N	\N	\N	\N
1030	10	1	1030	Pais de Wano - Episodio 1030	2022-03-13	Canonico	\N	\N	\N	\N	\N
1031	10	1	1031	Pais de Wano - Episodio 1031	2022-03-20	Canonico	\N	\N	\N	\N	\N
1032	10	1	1032	Pais de Wano - Episodio 1032	2022-03-27	Canonico	\N	\N	\N	\N	\N
1033	10	1	1033	Pais de Wano - Episodio 1033	2022-04-03	Canonico	\N	\N	\N	\N	\N
1034	10	1	1034	Pais de Wano - Episodio 1034	2022-04-10	Canonico	\N	\N	\N	\N	\N
1035	10	1	1035	Pais de Wano - Episodio 1035	2022-04-17	Canonico	\N	\N	\N	\N	\N
1036	10	1	1036	Pais de Wano - Episodio 1036	2022-04-24	Canonico	\N	\N	\N	\N	\N
1037	10	1	1037	Pais de Wano - Episodio 1037	2022-05-01	Canonico	\N	\N	\N	\N	\N
1038	10	1	1038	Pais de Wano - Episodio 1038	2022-05-08	Canonico	\N	\N	\N	\N	\N
1039	10	1	1039	Pais de Wano - Episodio 1039	2022-05-15	Canonico	\N	\N	\N	\N	\N
1040	10	1	1040	Pais de Wano - Episodio 1040	2022-05-22	Canonico	\N	\N	\N	\N	\N
1041	10	1	1041	Pais de Wano - Episodio 1041	2022-05-29	Canonico	\N	\N	\N	\N	\N
1042	10	1	1042	Pais de Wano - Episodio 1042	2022-06-05	Canonico	\N	\N	\N	\N	\N
1043	10	1	1043	Pais de Wano - Episodio 1043	2022-06-12	Canonico	\N	\N	\N	\N	\N
1044	10	1	1044	Pais de Wano - Episodio 1044	2022-06-19	Canonico	\N	\N	\N	\N	\N
1045	10	1	1045	Pais de Wano - Episodio 1045	2022-06-26	Canonico	\N	\N	\N	\N	\N
1046	10	1	1046	Pais de Wano - Episodio 1046	2022-07-03	Canonico	\N	\N	\N	\N	\N
1047	10	1	1047	Pais de Wano - Episodio 1047	2022-07-10	Canonico	\N	\N	\N	\N	\N
1048	10	1	1048	Pais de Wano - Episodio 1048	2022-07-17	Canonico	\N	\N	\N	\N	\N
1049	10	1	1049	Pais de Wano - Episodio 1049	2022-07-24	Canonico	\N	\N	\N	\N	\N
1050	10	1	1050	Pais de Wano - Episodio 1050	2022-07-31	Canonico	\N	\N	\N	\N	\N
1051	10	1	1051	Pais de Wano - Episodio 1051	2022-08-07	Canonico	\N	\N	\N	\N	\N
1052	10	1	1052	Pais de Wano - Episodio 1052	2022-08-14	Canonico	\N	\N	\N	\N	\N
1053	10	1	1053	Pais de Wano - Episodio 1053	2022-08-21	Canonico	\N	\N	\N	\N	\N
1054	10	1	1054	Pais de Wano - Episodio 1054	2022-08-28	Canonico	\N	\N	\N	\N	\N
1055	10	1	1055	Pais de Wano - Episodio 1055	2022-09-04	Canonico	\N	\N	\N	\N	\N
1056	10	1	1056	Pais de Wano - Episodio 1056	2022-09-11	Canonico	\N	\N	\N	\N	\N
1057	10	1	1057	Pais de Wano - Episodio 1057	2022-09-18	Canonico	\N	\N	\N	\N	\N
1058	10	1	1058	Pais de Wano - Episodio 1058	2022-09-25	Canonico	\N	\N	\N	\N	\N
1059	10	1	1059	Pais de Wano - Episodio 1059	2022-10-02	Canonico	\N	\N	\N	\N	\N
1060	10	1	1060	Pais de Wano - Episodio 1060	2022-10-09	Canonico	\N	\N	\N	\N	\N
1061	10	1	1061	Pais de Wano - Episodio 1061	2022-10-16	Canonico	\N	\N	\N	\N	\N
1062	10	1	1062	Pais de Wano - Episodio 1062	2022-10-23	Canonico	\N	\N	\N	\N	\N
1063	10	1	1063	Pais de Wano - Episodio 1063	2022-10-30	Filler	\N	\N	\N	\N	\N
1064	10	1	1064	Pais de Wano - Episodio 1064	2022-11-06	Canonico	\N	\N	\N	\N	\N
1065	10	1	1065	Pais de Wano - Episodio 1065	2022-11-13	Canonico	\N	\N	\N	\N	\N
1066	10	1	1066	Pais de Wano - Episodio 1066	2022-11-20	Canonico	\N	\N	\N	\N	\N
1067	10	1	1067	Pais de Wano - Episodio 1067	2022-11-27	Canonico	\N	\N	\N	\N	\N
1068	10	1	1068	Pais de Wano - Episodio 1068	2022-12-04	Canonico	\N	\N	\N	\N	\N
1069	10	1	1069	Pais de Wano - Episodio 1069	2022-12-11	Canonico	\N	\N	\N	\N	\N
1070	10	1	1070	Pais de Wano - Episodio 1070	2022-12-18	Canonico	\N	\N	\N	\N	\N
1071	10	1	1071	Pais de Wano - Episodio 1071	2022-12-25	Canonico	\N	\N	\N	\N	\N
1072	10	1	1072	Pais de Wano - Episodio 1072	2023-01-01	Canonico	\N	\N	\N	\N	\N
1073	10	1	1073	Pais de Wano - Episodio 1073	2023-01-08	Canonico	\N	\N	\N	\N	\N
1074	10	1	1074	Pais de Wano - Episodio 1074	2023-01-15	Canonico	\N	\N	\N	\N	\N
1075	10	1	1075	Pais de Wano - Episodio 1075	2023-01-22	Canonico	\N	\N	\N	\N	\N
1076	10	1	1076	Pais de Wano - Episodio 1076	2023-01-29	Canonico	\N	\N	\N	\N	\N
1077	10	1	1077	Pais de Wano - Episodio 1077	2023-02-05	Canonico	\N	\N	\N	\N	\N
1078	10	1	1078	Pais de Wano - Episodio 1078	2023-02-12	Canonico	\N	\N	\N	\N	\N
1079	10	1	1079	Pais de Wano - Episodio 1079	2023-02-19	Filler	\N	\N	\N	\N	\N
1080	10	1	1080	Pais de Wano - Episodio 1080	2023-02-26	Canonico	\N	\N	\N	\N	\N
1081	10	1	1081	Pais de Wano - Episodio 1081	2023-03-05	Canonico	\N	\N	\N	\N	\N
1082	10	1	1082	Pais de Wano - Episodio 1082	2023-03-12	Canonico	\N	\N	\N	\N	\N
1083	10	1	1083	Pais de Wano - Episodio 1083	2023-03-19	Filler	\N	\N	\N	\N	\N
1084	10	1	1084	Pais de Wano - Episodio 1084	2023-03-26	Canonico	\N	\N	\N	\N	\N
1085	10	1	1085	Pais de Wano - Episodio 1085	2023-04-02	Canonico	\N	\N	\N	\N	\N
1086	11	2	1	Pais das Ondas - Episodio 1	2002-10-03	Canonico	\N	\N	\N	\N	\N
1087	11	2	2	Pais das Ondas - Episodio 2	2002-10-10	Canonico	\N	\N	\N	\N	\N
1088	11	2	3	Pais das Ondas - Episodio 3	2002-10-17	Canonico	\N	\N	\N	\N	\N
1089	11	2	4	Pais das Ondas - Episodio 4	2002-10-24	Canonico	\N	\N	\N	\N	\N
1090	11	2	5	Pais das Ondas - Episodio 5	2002-10-31	Canonico	\N	\N	\N	\N	\N
1091	11	2	6	Pais das Ondas - Episodio 6	2002-11-07	Canonico	\N	\N	\N	\N	\N
1092	11	2	7	Pais das Ondas - Episodio 7	2002-11-14	Canonico	\N	\N	\N	\N	\N
1093	11	2	8	Pais das Ondas - Episodio 8	2002-11-21	Canonico	\N	\N	\N	\N	\N
1094	11	2	9	Pais das Ondas - Episodio 9	2002-11-28	Canonico	\N	\N	\N	\N	\N
1095	11	2	10	Pais das Ondas - Episodio 10	2002-12-05	Canonico	\N	\N	\N	\N	\N
1096	11	2	11	Pais das Ondas - Episodio 11	2002-12-12	Canonico	\N	\N	\N	\N	\N
1097	11	2	12	Pais das Ondas - Episodio 12	2002-12-19	Canonico	\N	\N	\N	\N	\N
1098	11	2	13	Pais das Ondas - Episodio 13	2002-12-26	Canonico	\N	\N	\N	\N	\N
1099	11	2	14	Pais das Ondas - Episodio 14	2003-01-02	Canonico	\N	\N	\N	\N	\N
1100	11	2	15	Pais das Ondas - Episodio 15	2003-01-09	Canonico	\N	\N	\N	\N	\N
1101	11	2	16	Pais das Ondas - Episodio 16	2003-01-16	Canonico	\N	\N	\N	\N	\N
1102	11	2	17	Pais das Ondas - Episodio 17	2003-01-23	Canonico	\N	\N	\N	\N	\N
1103	11	2	18	Pais das Ondas - Episodio 18	2003-01-30	Canonico	\N	\N	\N	\N	\N
1104	11	2	19	Pais das Ondas - Episodio 19	2003-02-06	Canonico	\N	\N	\N	\N	\N
1105	12	2	20	Exames Chunin - Episodio 20	2003-02-20	Canonico	\N	\N	\N	\N	\N
1106	12	2	21	Exames Chunin - Episodio 21	2003-02-27	Canonico	\N	\N	\N	\N	\N
1107	12	2	22	Exames Chunin - Episodio 22	2003-03-06	Canonico	\N	\N	\N	\N	\N
1108	12	2	23	Exames Chunin - Episodio 23	2003-03-13	Canonico	\N	\N	\N	\N	\N
1109	12	2	24	Exames Chunin - Episodio 24	2003-03-20	Canonico	\N	\N	\N	\N	\N
1110	12	2	25	Exames Chunin - Episodio 25	2003-03-27	Canonico	\N	\N	\N	\N	\N
1111	12	2	26	Exames Chunin - Episodio 26	2003-04-03	Filler	\N	\N	\N	\N	\N
1112	12	2	27	Exames Chunin - Episodio 27	2003-04-10	Canonico	\N	\N	\N	\N	\N
1113	12	2	28	Exames Chunin - Episodio 28	2003-04-17	Canonico	\N	\N	\N	\N	\N
1114	12	2	29	Exames Chunin - Episodio 29	2003-04-24	Canonico	\N	\N	\N	\N	\N
1115	12	2	30	Exames Chunin - Episodio 30	2003-05-01	Canonico	\N	\N	\N	\N	\N
1116	12	2	31	Exames Chunin - Episodio 31	2003-05-08	Canonico	\N	\N	\N	\N	\N
1117	12	2	32	Exames Chunin - Episodio 32	2003-05-15	Canonico	\N	\N	\N	\N	\N
1118	12	2	33	Exames Chunin - Episodio 33	2003-05-22	Canonico	\N	\N	\N	\N	\N
1119	12	2	34	Exames Chunin - Episodio 34	2003-05-29	Canonico	\N	\N	\N	\N	\N
1120	12	2	35	Exames Chunin - Episodio 35	2003-06-05	Canonico	\N	\N	\N	\N	\N
1121	12	2	36	Exames Chunin - Episodio 36	2003-06-12	Canonico	\N	\N	\N	\N	\N
1122	12	2	37	Exames Chunin - Episodio 37	2003-06-19	Canonico	\N	\N	\N	\N	\N
1123	12	2	38	Exames Chunin - Episodio 38	2003-06-26	Canonico	\N	\N	\N	\N	\N
1124	12	2	39	Exames Chunin - Episodio 39	2003-07-03	Canonico	\N	\N	\N	\N	\N
1125	12	2	40	Exames Chunin - Episodio 40	2003-07-10	Canonico	\N	\N	\N	\N	\N
1126	12	2	41	Exames Chunin - Episodio 41	2003-07-17	Canonico	\N	\N	\N	\N	\N
1127	12	2	42	Exames Chunin - Episodio 42	2003-07-24	Filler	\N	\N	\N	\N	\N
1128	12	2	43	Exames Chunin - Episodio 43	2003-07-31	Canonico	\N	\N	\N	\N	\N
1129	12	2	44	Exames Chunin - Episodio 44	2003-08-07	Canonico	\N	\N	\N	\N	\N
1130	12	2	45	Exames Chunin - Episodio 45	2003-08-14	Canonico	\N	\N	\N	\N	\N
1131	12	2	46	Exames Chunin - Episodio 46	2003-08-21	Canonico	\N	\N	\N	\N	\N
1132	12	2	47	Exames Chunin - Episodio 47	2003-08-28	Canonico	\N	\N	\N	\N	\N
1133	12	2	48	Exames Chunin - Episodio 48	2003-09-04	Canonico	\N	\N	\N	\N	\N
1134	12	2	49	Exames Chunin - Episodio 49	2003-09-11	Canonico	\N	\N	\N	\N	\N
1135	12	2	50	Exames Chunin - Episodio 50	2003-09-18	Canonico	\N	\N	\N	\N	\N
1136	12	2	51	Exames Chunin - Episodio 51	2003-09-25	Canonico	\N	\N	\N	\N	\N
1137	12	2	52	Exames Chunin - Episodio 52	2003-10-02	Canonico	\N	\N	\N	\N	\N
1138	12	2	53	Exames Chunin - Episodio 53	2003-10-09	Canonico	\N	\N	\N	\N	\N
1139	12	2	54	Exames Chunin - Episodio 54	2003-10-16	Canonico	\N	\N	\N	\N	\N
1140	12	2	55	Exames Chunin - Episodio 55	2003-10-23	Canonico	\N	\N	\N	\N	\N
1141	12	2	56	Exames Chunin - Episodio 56	2003-10-30	Canonico	\N	\N	\N	\N	\N
1142	12	2	57	Exames Chunin - Episodio 57	2003-11-06	Canonico	\N	\N	\N	\N	\N
1143	12	2	58	Exames Chunin - Episodio 58	2003-11-13	Canonico	\N	\N	\N	\N	\N
1144	12	2	59	Exames Chunin - Episodio 59	2003-11-20	Canonico	\N	\N	\N	\N	\N
1145	12	2	60	Exames Chunin - Episodio 60	2003-11-27	Canonico	\N	\N	\N	\N	\N
1146	12	2	61	Exames Chunin - Episodio 61	2003-12-04	Canonico	\N	\N	\N	\N	\N
1147	12	2	62	Exames Chunin - Episodio 62	2003-12-11	Canonico	\N	\N	\N	\N	\N
1148	12	2	63	Exames Chunin - Episodio 63	2003-12-18	Canonico	\N	\N	\N	\N	\N
1149	12	2	64	Exames Chunin - Episodio 64	2003-12-25	Canonico	\N	\N	\N	\N	\N
1150	12	2	65	Exames Chunin - Episodio 65	2004-01-01	Canonico	\N	\N	\N	\N	\N
1151	12	2	66	Exames Chunin - Episodio 66	2004-01-08	Canonico	\N	\N	\N	\N	\N
1152	12	2	67	Exames Chunin - Episodio 67	2004-01-15	Canonico	\N	\N	\N	\N	\N
1153	13	2	68	Destruicao de Konoha - Episodio 68	2004-01-28	Canonico	\N	\N	\N	\N	\N
1154	13	2	69	Destruicao de Konoha - Episodio 69	2004-02-04	Canonico	\N	\N	\N	\N	\N
1155	13	2	70	Destruicao de Konoha - Episodio 70	2004-02-11	Canonico	\N	\N	\N	\N	\N
1156	13	2	71	Destruicao de Konoha - Episodio 71	2004-02-18	Canonico	\N	\N	\N	\N	\N
1157	13	2	72	Destruicao de Konoha - Episodio 72	2004-02-25	Canonico	\N	\N	\N	\N	\N
1158	13	2	73	Destruicao de Konoha - Episodio 73	2004-03-03	Canonico	\N	\N	\N	\N	\N
1159	13	2	74	Destruicao de Konoha - Episodio 74	2004-03-10	Canonico	\N	\N	\N	\N	\N
1160	13	2	75	Destruicao de Konoha - Episodio 75	2004-03-17	Canonico	\N	\N	\N	\N	\N
1161	13	2	76	Destruicao de Konoha - Episodio 76	2004-03-24	Canonico	\N	\N	\N	\N	\N
1162	13	2	77	Destruicao de Konoha - Episodio 77	2004-03-31	Canonico	\N	\N	\N	\N	\N
1163	13	2	78	Destruicao de Konoha - Episodio 78	2004-04-07	Canonico	\N	\N	\N	\N	\N
1164	13	2	79	Destruicao de Konoha - Episodio 79	2004-04-14	Canonico	\N	\N	\N	\N	\N
1165	13	2	80	Destruicao de Konoha - Episodio 80	2004-04-21	Canonico	\N	\N	\N	\N	\N
1166	14	2	81	Busca por Tsunade - Episodio 81	2004-05-05	Canonico	\N	\N	\N	\N	\N
1167	14	2	82	Busca por Tsunade - Episodio 82	2004-05-12	Canonico	\N	\N	\N	\N	\N
1168	14	2	83	Busca por Tsunade - Episodio 83	2004-05-19	Canonico	\N	\N	\N	\N	\N
1169	14	2	84	Busca por Tsunade - Episodio 84	2004-05-26	Canonico	\N	\N	\N	\N	\N
1170	14	2	85	Busca por Tsunade - Episodio 85	2004-06-02	Canonico	\N	\N	\N	\N	\N
1171	14	2	86	Busca por Tsunade - Episodio 86	2004-06-09	Canonico	\N	\N	\N	\N	\N
1172	14	2	87	Busca por Tsunade - Episodio 87	2004-06-16	Canonico	\N	\N	\N	\N	\N
1173	14	2	88	Busca por Tsunade - Episodio 88	2004-06-23	Canonico	\N	\N	\N	\N	\N
1174	14	2	89	Busca por Tsunade - Episodio 89	2004-06-30	Canonico	\N	\N	\N	\N	\N
1175	14	2	90	Busca por Tsunade - Episodio 90	2004-07-07	Canonico	\N	\N	\N	\N	\N
1176	14	2	91	Busca por Tsunade - Episodio 91	2004-07-14	Canonico	\N	\N	\N	\N	\N
1177	14	2	92	Busca por Tsunade - Episodio 92	2004-07-21	Canonico	\N	\N	\N	\N	\N
1178	14	2	93	Busca por Tsunade - Episodio 93	2004-07-28	Canonico	\N	\N	\N	\N	\N
1179	14	2	94	Busca por Tsunade - Episodio 94	2004-08-04	Canonico	\N	\N	\N	\N	\N
1180	14	2	95	Busca por Tsunade - Episodio 95	2004-08-11	Canonico	\N	\N	\N	\N	\N
1181	14	2	96	Busca por Tsunade - Episodio 96	2004-08-18	Canonico	\N	\N	\N	\N	\N
1182	14	2	97	Busca por Tsunade - Episodio 97	2004-08-25	Canonico	\N	\N	\N	\N	\N
1183	14	2	98	Busca por Tsunade - Episodio 98	2004-09-01	Canonico	\N	\N	\N	\N	\N
1184	14	2	99	Busca por Tsunade - Episodio 99	2004-09-08	Canonico	\N	\N	\N	\N	\N
1185	14	2	100	Busca por Tsunade - Episodio 100	2004-09-15	Canonico	\N	\N	\N	\N	\N
1186	15	2	101	Resgate de Sasuke - Episodio 101	2004-09-22	Canonico	\N	\N	\N	\N	\N
1187	15	2	102	Resgate de Sasuke - Episodio 102	2004-09-29	Canonico	\N	\N	\N	\N	\N
1188	15	2	103	Resgate de Sasuke - Episodio 103	2004-10-06	Canonico	\N	\N	\N	\N	\N
1189	15	2	104	Resgate de Sasuke - Episodio 104	2004-10-13	Canonico	\N	\N	\N	\N	\N
1190	15	2	105	Resgate de Sasuke - Episodio 105	2004-10-20	Canonico	\N	\N	\N	\N	\N
1191	15	2	106	Resgate de Sasuke - Episodio 106	2004-10-27	Canonico	\N	\N	\N	\N	\N
1192	15	2	107	Resgate de Sasuke - Episodio 107	2004-11-03	Canonico	\N	\N	\N	\N	\N
1193	15	2	108	Resgate de Sasuke - Episodio 108	2004-11-10	Canonico	\N	\N	\N	\N	\N
1194	15	2	109	Resgate de Sasuke - Episodio 109	2004-11-17	Canonico	\N	\N	\N	\N	\N
1195	15	2	110	Resgate de Sasuke - Episodio 110	2004-11-24	Canonico	\N	\N	\N	\N	\N
1196	15	2	111	Resgate de Sasuke - Episodio 111	2004-12-01	Canonico	\N	\N	\N	\N	\N
1197	15	2	112	Resgate de Sasuke - Episodio 112	2004-12-08	Canonico	\N	\N	\N	\N	\N
1198	15	2	113	Resgate de Sasuke - Episodio 113	2004-12-15	Canonico	\N	\N	\N	\N	\N
1199	15	2	114	Resgate de Sasuke - Episodio 114	2004-12-22	Canonico	\N	\N	\N	\N	\N
1200	15	2	115	Resgate de Sasuke - Episodio 115	2004-12-29	Canonico	\N	\N	\N	\N	\N
1201	15	2	116	Resgate de Sasuke - Episodio 116	2005-01-05	Canonico	\N	\N	\N	\N	\N
1202	15	2	117	Resgate de Sasuke - Episodio 117	2005-01-12	Canonico	\N	\N	\N	\N	\N
1203	15	2	118	Resgate de Sasuke - Episodio 118	2005-01-19	Canonico	\N	\N	\N	\N	\N
1204	15	2	119	Resgate de Sasuke - Episodio 119	2005-01-26	Canonico	\N	\N	\N	\N	\N
1205	15	2	120	Resgate de Sasuke - Episodio 120	2005-02-02	Canonico	\N	\N	\N	\N	\N
1206	15	2	121	Resgate de Sasuke - Episodio 121	2005-02-09	Filler	\N	\N	\N	\N	\N
1207	15	2	122	Resgate de Sasuke - Episodio 122	2005-02-16	Canonico	\N	\N	\N	\N	\N
1208	15	2	123	Resgate de Sasuke - Episodio 123	2005-02-23	Canonico	\N	\N	\N	\N	\N
1209	15	2	124	Resgate de Sasuke - Episodio 124	2005-03-02	Canonico	\N	\N	\N	\N	\N
1210	15	2	125	Resgate de Sasuke - Episodio 125	2005-03-09	Canonico	\N	\N	\N	\N	\N
1211	15	2	126	Resgate de Sasuke - Episodio 126	2005-03-16	Canonico	\N	\N	\N	\N	\N
1212	15	2	127	Resgate de Sasuke - Episodio 127	2005-03-23	Canonico	\N	\N	\N	\N	\N
1213	15	2	128	Resgate de Sasuke - Episodio 128	2005-03-30	Canonico	\N	\N	\N	\N	\N
1214	15	2	129	Resgate de Sasuke - Episodio 129	2005-04-06	Canonico	\N	\N	\N	\N	\N
1215	15	2	130	Resgate de Sasuke - Episodio 130	2005-04-13	Canonico	\N	\N	\N	\N	\N
1216	15	2	131	Resgate de Sasuke - Episodio 131	2005-04-20	Canonico	\N	\N	\N	\N	\N
1217	15	2	132	Resgate de Sasuke - Episodio 132	2005-04-27	Canonico	\N	\N	\N	\N	\N
1218	15	2	133	Resgate de Sasuke - Episodio 133	2005-05-04	Canonico	\N	\N	\N	\N	\N
1219	15	2	134	Resgate de Sasuke - Episodio 134	2005-05-11	Filler	\N	\N	\N	\N	\N
1220	15	2	135	Resgate de Sasuke - Episodio 135	2005-05-18	Canonico	\N	\N	\N	\N	\N
1221	16	2	136	Missoes Pos-Sasuke - Episodio 136	2005-05-25	Filler	\N	\N	\N	\N	\N
1222	16	2	137	Missoes Pos-Sasuke - Episodio 137	2005-06-01	Filler	\N	\N	\N	\N	\N
1223	16	2	138	Missoes Pos-Sasuke - Episodio 138	2005-06-08	Filler	\N	\N	\N	\N	\N
1224	16	2	139	Missoes Pos-Sasuke - Episodio 139	2005-06-15	Filler	\N	\N	\N	\N	\N
1225	16	2	140	Missoes Pos-Sasuke - Episodio 140	2005-06-22	Filler	\N	\N	\N	\N	\N
1226	16	2	141	Missoes Pos-Sasuke - Episodio 141	2005-06-29	Filler	\N	\N	\N	\N	\N
1227	16	2	142	Missoes Pos-Sasuke - Episodio 142	2005-07-06	Filler	\N	\N	\N	\N	\N
1228	16	2	143	Missoes Pos-Sasuke - Episodio 143	2005-07-13	Filler	\N	\N	\N	\N	\N
1229	16	2	144	Missoes Pos-Sasuke - Episodio 144	2005-07-20	Filler	\N	\N	\N	\N	\N
1230	16	2	145	Missoes Pos-Sasuke - Episodio 145	2005-07-27	Filler	\N	\N	\N	\N	\N
1231	16	2	146	Missoes Pos-Sasuke - Episodio 146	2005-08-03	Filler	\N	\N	\N	\N	\N
1232	16	2	147	Missoes Pos-Sasuke - Episodio 147	2005-08-10	Filler	\N	\N	\N	\N	\N
1233	16	2	148	Missoes Pos-Sasuke - Episodio 148	2005-08-17	Filler	\N	\N	\N	\N	\N
1234	16	2	149	Missoes Pos-Sasuke - Episodio 149	2005-08-24	Filler	\N	\N	\N	\N	\N
1235	16	2	150	Missoes Pos-Sasuke - Episodio 150	2005-08-31	Filler	\N	\N	\N	\N	\N
1236	16	2	151	Missoes Pos-Sasuke - Episodio 151	2005-09-07	Filler	\N	\N	\N	\N	\N
1237	16	2	152	Missoes Pos-Sasuke - Episodio 152	2005-09-14	Filler	\N	\N	\N	\N	\N
1238	16	2	153	Missoes Pos-Sasuke - Episodio 153	2005-09-21	Filler	\N	\N	\N	\N	\N
1239	16	2	154	Missoes Pos-Sasuke - Episodio 154	2005-09-28	Filler	\N	\N	\N	\N	\N
1240	16	2	155	Missoes Pos-Sasuke - Episodio 155	2005-10-05	Filler	\N	\N	\N	\N	\N
1241	16	2	156	Missoes Pos-Sasuke - Episodio 156	2005-10-12	Filler	\N	\N	\N	\N	\N
1242	16	2	157	Missoes Pos-Sasuke - Episodio 157	2005-10-19	Filler	\N	\N	\N	\N	\N
1243	16	2	158	Missoes Pos-Sasuke - Episodio 158	2005-10-26	Filler	\N	\N	\N	\N	\N
1244	16	2	159	Missoes Pos-Sasuke - Episodio 159	2005-11-02	Filler	\N	\N	\N	\N	\N
1245	16	2	160	Missoes Pos-Sasuke - Episodio 160	2005-11-09	Filler	\N	\N	\N	\N	\N
1246	16	2	161	Missoes Pos-Sasuke - Episodio 161	2005-11-16	Filler	\N	\N	\N	\N	\N
1247	16	2	162	Missoes Pos-Sasuke - Episodio 162	2005-11-23	Filler	\N	\N	\N	\N	\N
1248	16	2	163	Missoes Pos-Sasuke - Episodio 163	2005-11-30	Filler	\N	\N	\N	\N	\N
1249	16	2	164	Missoes Pos-Sasuke - Episodio 164	2005-12-07	Filler	\N	\N	\N	\N	\N
1250	16	2	165	Missoes Pos-Sasuke - Episodio 165	2005-12-14	Filler	\N	\N	\N	\N	\N
1251	16	2	166	Missoes Pos-Sasuke - Episodio 166	2005-12-21	Filler	\N	\N	\N	\N	\N
1252	16	2	167	Missoes Pos-Sasuke - Episodio 167	2005-12-28	Filler	\N	\N	\N	\N	\N
1253	16	2	168	Missoes Pos-Sasuke - Episodio 168	2006-01-04	Filler	\N	\N	\N	\N	\N
1254	16	2	169	Missoes Pos-Sasuke - Episodio 169	2006-01-11	Filler	\N	\N	\N	\N	\N
1255	16	2	170	Missoes Pos-Sasuke - Episodio 170	2006-01-18	Filler	\N	\N	\N	\N	\N
1256	16	2	171	Missoes Pos-Sasuke - Episodio 171	2006-01-25	Filler	\N	\N	\N	\N	\N
1257	16	2	172	Missoes Pos-Sasuke - Episodio 172	2006-02-01	Filler	\N	\N	\N	\N	\N
1258	16	2	173	Missoes Pos-Sasuke - Episodio 173	2006-02-08	Filler	\N	\N	\N	\N	\N
1259	16	2	174	Missoes Pos-Sasuke - Episodio 174	2006-02-15	Filler	\N	\N	\N	\N	\N
1260	16	2	175	Missoes Pos-Sasuke - Episodio 175	2006-02-22	Filler	\N	\N	\N	\N	\N
1261	16	2	176	Missoes Pos-Sasuke - Episodio 176	2006-03-01	Filler	\N	\N	\N	\N	\N
1262	16	2	177	Missoes Pos-Sasuke - Episodio 177	2006-03-08	Filler	\N	\N	\N	\N	\N
1263	16	2	178	Missoes Pos-Sasuke - Episodio 178	2006-03-15	Filler	\N	\N	\N	\N	\N
1264	16	2	179	Missoes Pos-Sasuke - Episodio 179	2006-03-22	Filler	\N	\N	\N	\N	\N
1265	16	2	180	Missoes Pos-Sasuke - Episodio 180	2006-03-29	Filler	\N	\N	\N	\N	\N
1266	16	2	181	Missoes Pos-Sasuke - Episodio 181	2006-04-05	Filler	\N	\N	\N	\N	\N
1267	16	2	182	Missoes Pos-Sasuke - Episodio 182	2006-04-12	Filler	\N	\N	\N	\N	\N
1268	16	2	183	Missoes Pos-Sasuke - Episodio 183	2006-04-19	Filler	\N	\N	\N	\N	\N
1269	16	2	184	Missoes Pos-Sasuke - Episodio 184	2006-04-26	Filler	\N	\N	\N	\N	\N
1270	16	2	185	Missoes Pos-Sasuke - Episodio 185	2006-05-03	Filler	\N	\N	\N	\N	\N
1271	16	2	186	Missoes Pos-Sasuke - Episodio 186	2006-05-10	Filler	\N	\N	\N	\N	\N
1272	16	2	187	Missoes Pos-Sasuke - Episodio 187	2006-05-17	Filler	\N	\N	\N	\N	\N
1273	16	2	188	Missoes Pos-Sasuke - Episodio 188	2006-05-24	Filler	\N	\N	\N	\N	\N
1274	16	2	189	Missoes Pos-Sasuke - Episodio 189	2006-05-31	Filler	\N	\N	\N	\N	\N
1275	16	2	190	Missoes Pos-Sasuke - Episodio 190	2006-06-07	Filler	\N	\N	\N	\N	\N
1276	16	2	191	Missoes Pos-Sasuke - Episodio 191	2006-06-14	Filler	\N	\N	\N	\N	\N
1277	16	2	192	Missoes Pos-Sasuke - Episodio 192	2006-06-21	Filler	\N	\N	\N	\N	\N
1278	16	2	193	Missoes Pos-Sasuke - Episodio 193	2006-06-28	Filler	\N	\N	\N	\N	\N
1279	16	2	194	Missoes Pos-Sasuke - Episodio 194	2006-07-05	Filler	\N	\N	\N	\N	\N
1280	16	2	195	Missoes Pos-Sasuke - Episodio 195	2006-07-12	Filler	\N	\N	\N	\N	\N
1281	16	2	196	Missoes Pos-Sasuke - Episodio 196	2006-07-19	Filler	\N	\N	\N	\N	\N
1282	16	2	197	Missoes Pos-Sasuke - Episodio 197	2006-07-26	Filler	\N	\N	\N	\N	\N
1283	16	2	198	Missoes Pos-Sasuke - Episodio 198	2006-08-02	Filler	\N	\N	\N	\N	\N
1284	16	2	199	Missoes Pos-Sasuke - Episodio 199	2006-08-09	Filler	\N	\N	\N	\N	\N
1285	16	2	200	Missoes Pos-Sasuke - Episodio 200	2006-08-16	Filler	\N	\N	\N	\N	\N
1286	16	2	201	Missoes Pos-Sasuke - Episodio 201	2006-08-23	Filler	\N	\N	\N	\N	\N
1287	16	2	202	Missoes Pos-Sasuke - Episodio 202	2006-08-30	Filler	\N	\N	\N	\N	\N
1288	16	2	203	Missoes Pos-Sasuke - Episodio 203	2006-09-06	Filler	\N	\N	\N	\N	\N
1289	16	2	204	Missoes Pos-Sasuke - Episodio 204	2006-09-13	Filler	\N	\N	\N	\N	\N
1290	16	2	205	Missoes Pos-Sasuke - Episodio 205	2006-09-20	Filler	\N	\N	\N	\N	\N
1291	16	2	206	Missoes Pos-Sasuke - Episodio 206	2006-09-27	Filler	\N	\N	\N	\N	\N
1292	16	2	207	Missoes Pos-Sasuke - Episodio 207	2006-10-04	Filler	\N	\N	\N	\N	\N
1293	16	2	208	Missoes Pos-Sasuke - Episodio 208	2006-10-11	Filler	\N	\N	\N	\N	\N
1294	16	2	209	Missoes Pos-Sasuke - Episodio 209	2006-10-18	Filler	\N	\N	\N	\N	\N
1295	16	2	210	Missoes Pos-Sasuke - Episodio 210	2006-10-25	Filler	\N	\N	\N	\N	\N
1296	16	2	211	Missoes Pos-Sasuke - Episodio 211	2006-11-01	Filler	\N	\N	\N	\N	\N
1297	16	2	212	Missoes Pos-Sasuke - Episodio 212	2006-11-08	Filler	\N	\N	\N	\N	\N
1298	16	2	213	Missoes Pos-Sasuke - Episodio 213	2006-11-15	Filler	\N	\N	\N	\N	\N
1299	16	2	214	Missoes Pos-Sasuke - Episodio 214	2006-11-22	Filler	\N	\N	\N	\N	\N
1300	16	2	215	Missoes Pos-Sasuke - Episodio 215	2006-11-29	Filler	\N	\N	\N	\N	\N
1301	16	2	216	Missoes Pos-Sasuke - Episodio 216	2006-12-06	Filler	\N	\N	\N	\N	\N
1302	16	2	217	Missoes Pos-Sasuke - Episodio 217	2006-12-13	Filler	\N	\N	\N	\N	\N
1303	16	2	218	Missoes Pos-Sasuke - Episodio 218	2006-12-20	Filler	\N	\N	\N	\N	\N
1304	16	2	219	Missoes Pos-Sasuke - Episodio 219	2006-12-27	Filler	\N	\N	\N	\N	\N
1305	16	2	220	Missoes Pos-Sasuke - Episodio 220	2007-01-03	Filler	\N	\N	\N	\N	\N
1306	17	2	1	Agente Shinigami - Episodio 1	2004-10-05	Canonico	\N	\N	\N	\N	\N
1307	17	2	2	Agente Shinigami - Episodio 2	2004-10-12	Canonico	\N	\N	\N	\N	\N
1308	17	2	3	Agente Shinigami - Episodio 3	2004-10-19	Canonico	\N	\N	\N	\N	\N
1309	17	2	4	Agente Shinigami - Episodio 4	2004-10-26	Canonico	\N	\N	\N	\N	\N
1310	17	2	5	Agente Shinigami - Episodio 5	2004-11-02	Canonico	\N	\N	\N	\N	\N
1311	17	2	6	Agente Shinigami - Episodio 6	2004-11-09	Canonico	\N	\N	\N	\N	\N
1312	17	2	7	Agente Shinigami - Episodio 7	2004-11-16	Canonico	\N	\N	\N	\N	\N
1313	17	2	8	Agente Shinigami - Episodio 8	2004-11-23	Canonico	\N	\N	\N	\N	\N
1314	17	2	9	Agente Shinigami - Episodio 9	2004-11-30	Canonico	\N	\N	\N	\N	\N
1315	17	2	10	Agente Shinigami - Episodio 10	2004-12-07	Canonico	\N	\N	\N	\N	\N
1316	17	2	11	Agente Shinigami - Episodio 11	2004-12-14	Canonico	\N	\N	\N	\N	\N
1317	17	2	12	Agente Shinigami - Episodio 12	2004-12-21	Canonico	\N	\N	\N	\N	\N
1318	17	2	13	Agente Shinigami - Episodio 13	2004-12-28	Canonico	\N	\N	\N	\N	\N
1319	17	2	14	Agente Shinigami - Episodio 14	2005-01-04	Canonico	\N	\N	\N	\N	\N
1320	17	2	15	Agente Shinigami - Episodio 15	2005-01-11	Canonico	\N	\N	\N	\N	\N
1321	17	2	16	Agente Shinigami - Episodio 16	2005-01-18	Canonico	\N	\N	\N	\N	\N
1322	17	2	17	Agente Shinigami - Episodio 17	2005-01-25	Canonico	\N	\N	\N	\N	\N
1323	17	2	18	Agente Shinigami - Episodio 18	2005-02-01	Canonico	\N	\N	\N	\N	\N
1324	17	2	19	Agente Shinigami - Episodio 19	2005-02-08	Canonico	\N	\N	\N	\N	\N
1325	17	2	20	Agente Shinigami - Episodio 20	2005-02-15	Canonico	\N	\N	\N	\N	\N
1326	18	2	21	Soul Society - Episodio 21	2005-03-01	Canonico	\N	\N	\N	\N	\N
1327	18	2	22	Soul Society - Episodio 22	2005-03-08	Canonico	\N	\N	\N	\N	\N
1328	18	2	23	Soul Society - Episodio 23	2005-03-15	Canonico	\N	\N	\N	\N	\N
1329	18	2	24	Soul Society - Episodio 24	2005-03-22	Canonico	\N	\N	\N	\N	\N
1330	18	2	25	Soul Society - Episodio 25	2005-03-29	Canonico	\N	\N	\N	\N	\N
1331	18	2	26	Soul Society - Episodio 26	2005-04-05	Canonico	\N	\N	\N	\N	\N
1332	18	2	27	Soul Society - Episodio 27	2005-04-12	Canonico	\N	\N	\N	\N	\N
1333	18	2	28	Soul Society - Episodio 28	2005-04-19	Canonico	\N	\N	\N	\N	\N
1334	18	2	29	Soul Society - Episodio 29	2005-04-26	Canonico	\N	\N	\N	\N	\N
1335	18	2	30	Soul Society - Episodio 30	2005-05-03	Canonico	\N	\N	\N	\N	\N
1336	18	2	31	Soul Society - Episodio 31	2005-05-10	Canonico	\N	\N	\N	\N	\N
1337	18	2	32	Soul Society - Episodio 32	2005-05-17	Canonico	\N	\N	\N	\N	\N
1338	18	2	33	Soul Society - Episodio 33	2005-05-24	Canonico	\N	\N	\N	\N	\N
1339	18	2	34	Soul Society - Episodio 34	2005-05-31	Canonico	\N	\N	\N	\N	\N
1340	18	2	35	Soul Society - Episodio 35	2005-06-07	Canonico	\N	\N	\N	\N	\N
1341	18	2	36	Soul Society - Episodio 36	2005-06-14	Canonico	\N	\N	\N	\N	\N
1342	18	2	37	Soul Society - Episodio 37	2005-06-21	Canonico	\N	\N	\N	\N	\N
1343	18	2	38	Soul Society - Episodio 38	2005-06-28	Canonico	\N	\N	\N	\N	\N
1344	18	2	39	Soul Society - Episodio 39	2005-07-05	Canonico	\N	\N	\N	\N	\N
1345	18	2	40	Soul Society - Episodio 40	2005-07-12	Canonico	\N	\N	\N	\N	\N
1346	18	2	41	Soul Society - Episodio 41	2005-07-19	Canonico	\N	\N	\N	\N	\N
1347	18	2	42	Soul Society - Episodio 42	2005-07-26	Canonico	\N	\N	\N	\N	\N
1348	18	2	43	Soul Society - Episodio 43	2005-08-02	Canonico	\N	\N	\N	\N	\N
1349	18	2	44	Soul Society - Episodio 44	2005-08-09	Canonico	\N	\N	\N	\N	\N
1350	18	2	45	Soul Society - Episodio 45	2005-08-16	Canonico	\N	\N	\N	\N	\N
1351	18	2	46	Soul Society - Episodio 46	2005-08-23	Canonico	\N	\N	\N	\N	\N
1352	18	2	47	Soul Society - Episodio 47	2005-08-30	Canonico	\N	\N	\N	\N	\N
1353	18	2	48	Soul Society - Episodio 48	2005-09-06	Canonico	\N	\N	\N	\N	\N
1354	18	2	49	Soul Society - Episodio 49	2005-09-13	Canonico	\N	\N	\N	\N	\N
1355	18	2	50	Soul Society - Episodio 50	2005-09-20	Canonico	\N	\N	\N	\N	\N
1356	18	2	51	Soul Society - Episodio 51	2005-09-27	Canonico	\N	\N	\N	\N	\N
1357	18	2	52	Soul Society - Episodio 52	2005-10-04	Canonico	\N	\N	\N	\N	\N
1358	18	2	53	Soul Society - Episodio 53	2005-10-11	Canonico	\N	\N	\N	\N	\N
1359	18	2	54	Soul Society - Episodio 54	2005-10-18	Canonico	\N	\N	\N	\N	\N
1360	18	2	55	Soul Society - Episodio 55	2005-10-25	Filler	\N	\N	\N	\N	\N
1361	18	2	56	Soul Society - Episodio 56	2005-11-01	Canonico	\N	\N	\N	\N	\N
1362	18	2	57	Soul Society - Episodio 57	2005-11-08	Canonico	\N	\N	\N	\N	\N
1363	18	2	58	Soul Society - Episodio 58	2005-11-15	Canonico	\N	\N	\N	\N	\N
1364	18	2	59	Soul Society - Episodio 59	2005-11-22	Canonico	\N	\N	\N	\N	\N
1365	18	2	60	Soul Society - Episodio 60	2005-11-29	Canonico	\N	\N	\N	\N	\N
1366	18	2	61	Soul Society - Episodio 61	2005-12-06	Filler	\N	\N	\N	\N	\N
1367	18	2	62	Soul Society - Episodio 62	2005-12-13	Canonico	\N	\N	\N	\N	\N
1368	18	2	63	Soul Society - Episodio 63	2005-12-20	Canonico	\N	\N	\N	\N	\N
1369	19	2	64	Os Bounts - Episodio 64	2006-01-17	Filler	\N	\N	\N	\N	\N
1370	19	2	65	Os Bounts - Episodio 65	2006-01-24	Filler	\N	\N	\N	\N	\N
1371	19	2	66	Os Bounts - Episodio 66	2006-01-31	Filler	\N	\N	\N	\N	\N
1372	19	2	67	Os Bounts - Episodio 67	2006-02-07	Filler	\N	\N	\N	\N	\N
1373	19	2	68	Os Bounts - Episodio 68	2006-02-14	Filler	\N	\N	\N	\N	\N
1374	19	2	69	Os Bounts - Episodio 69	2006-02-21	Filler	\N	\N	\N	\N	\N
1375	19	2	70	Os Bounts - Episodio 70	2006-02-28	Filler	\N	\N	\N	\N	\N
1376	19	2	71	Os Bounts - Episodio 71	2006-03-07	Filler	\N	\N	\N	\N	\N
1377	19	2	72	Os Bounts - Episodio 72	2006-03-14	Filler	\N	\N	\N	\N	\N
1378	19	2	73	Os Bounts - Episodio 73	2006-03-21	Filler	\N	\N	\N	\N	\N
1379	19	2	74	Os Bounts - Episodio 74	2006-03-28	Filler	\N	\N	\N	\N	\N
1380	19	2	75	Os Bounts - Episodio 75	2006-04-04	Filler	\N	\N	\N	\N	\N
1381	19	2	76	Os Bounts - Episodio 76	2006-04-11	Filler	\N	\N	\N	\N	\N
1382	19	2	77	Os Bounts - Episodio 77	2006-04-18	Filler	\N	\N	\N	\N	\N
1383	19	2	78	Os Bounts - Episodio 78	2006-04-25	Filler	\N	\N	\N	\N	\N
1384	19	2	79	Os Bounts - Episodio 79	2006-05-02	Filler	\N	\N	\N	\N	\N
1385	19	2	80	Os Bounts - Episodio 80	2006-05-09	Filler	\N	\N	\N	\N	\N
1386	19	2	81	Os Bounts - Episodio 81	2006-05-16	Filler	\N	\N	\N	\N	\N
1387	19	2	82	Os Bounts - Episodio 82	2006-05-23	Filler	\N	\N	\N	\N	\N
1388	19	2	83	Os Bounts - Episodio 83	2006-05-30	Filler	\N	\N	\N	\N	\N
1389	19	2	84	Os Bounts - Episodio 84	2006-06-06	Filler	\N	\N	\N	\N	\N
1390	19	2	85	Os Bounts - Episodio 85	2006-06-13	Filler	\N	\N	\N	\N	\N
1391	19	2	86	Os Bounts - Episodio 86	2006-06-20	Filler	\N	\N	\N	\N	\N
1392	19	2	87	Os Bounts - Episodio 87	2006-06-27	Filler	\N	\N	\N	\N	\N
1393	19	2	88	Os Bounts - Episodio 88	2006-07-04	Filler	\N	\N	\N	\N	\N
1394	19	2	89	Os Bounts - Episodio 89	2006-07-11	Filler	\N	\N	\N	\N	\N
1395	19	2	90	Os Bounts - Episodio 90	2006-07-18	Filler	\N	\N	\N	\N	\N
1396	19	2	91	Os Bounts - Episodio 91	2006-07-25	Filler	\N	\N	\N	\N	\N
1397	19	2	92	Os Bounts - Episodio 92	2006-08-01	Filler	\N	\N	\N	\N	\N
1398	19	2	93	Os Bounts - Episodio 93	2006-08-08	Filler	\N	\N	\N	\N	\N
1399	19	2	94	Os Bounts - Episodio 94	2006-08-15	Filler	\N	\N	\N	\N	\N
1400	19	2	95	Os Bounts - Episodio 95	2006-08-22	Filler	\N	\N	\N	\N	\N
1401	19	2	96	Os Bounts - Episodio 96	2006-08-29	Filler	\N	\N	\N	\N	\N
1402	19	2	97	Os Bounts - Episodio 97	2006-09-05	Filler	\N	\N	\N	\N	\N
1403	19	2	98	Os Bounts - Episodio 98	2006-09-12	Filler	\N	\N	\N	\N	\N
1404	19	2	99	Os Bounts - Episodio 99	2006-09-19	Filler	\N	\N	\N	\N	\N
1405	19	2	100	Os Bounts - Episodio 100	2006-09-26	Filler	\N	\N	\N	\N	\N
1406	19	2	101	Os Bounts - Episodio 101	2006-10-03	Filler	\N	\N	\N	\N	\N
1407	19	2	102	Os Bounts - Episodio 102	2006-10-10	Filler	\N	\N	\N	\N	\N
1408	19	2	103	Os Bounts - Episodio 103	2006-10-17	Filler	\N	\N	\N	\N	\N
1409	19	2	104	Os Bounts - Episodio 104	2006-10-24	Filler	\N	\N	\N	\N	\N
1410	19	2	105	Os Bounts - Episodio 105	2006-10-31	Filler	\N	\N	\N	\N	\N
1411	19	2	106	Os Bounts - Episodio 106	2006-11-07	Filler	\N	\N	\N	\N	\N
1412	19	2	107	Os Bounts - Episodio 107	2006-11-14	Filler	\N	\N	\N	\N	\N
1413	19	2	108	Os Bounts - Episodio 108	2006-11-21	Filler	\N	\N	\N	\N	\N
1414	19	2	109	Os Bounts - Episodio 109	2006-11-28	Filler	\N	\N	\N	\N	\N
1415	20	2	110	Arrancar e Hueco Mundo - Episodio 110	2007-01-10	Canonico	\N	\N	\N	\N	\N
1416	20	2	111	Arrancar e Hueco Mundo - Episodio 111	2007-01-17	Canonico	\N	\N	\N	\N	\N
1417	20	2	112	Arrancar e Hueco Mundo - Episodio 112	2007-01-24	Canonico	\N	\N	\N	\N	\N
1418	20	2	113	Arrancar e Hueco Mundo - Episodio 113	2007-01-31	Canonico	\N	\N	\N	\N	\N
1419	20	2	114	Arrancar e Hueco Mundo - Episodio 114	2007-02-07	Canonico	\N	\N	\N	\N	\N
1420	20	2	115	Arrancar e Hueco Mundo - Episodio 115	2007-02-14	Canonico	\N	\N	\N	\N	\N
1421	20	2	116	Arrancar e Hueco Mundo - Episodio 116	2007-02-21	Canonico	\N	\N	\N	\N	\N
1422	20	2	117	Arrancar e Hueco Mundo - Episodio 117	2007-02-28	Canonico	\N	\N	\N	\N	\N
1423	20	2	118	Arrancar e Hueco Mundo - Episodio 118	2007-03-07	Canonico	\N	\N	\N	\N	\N
1424	20	2	119	Arrancar e Hueco Mundo - Episodio 119	2007-03-14	Canonico	\N	\N	\N	\N	\N
1425	20	2	120	Arrancar e Hueco Mundo - Episodio 120	2007-03-21	Canonico	\N	\N	\N	\N	\N
1426	20	2	121	Arrancar e Hueco Mundo - Episodio 121	2007-03-28	Filler	\N	\N	\N	\N	\N
1427	20	2	122	Arrancar e Hueco Mundo - Episodio 122	2007-04-04	Canonico	\N	\N	\N	\N	\N
1428	20	2	123	Arrancar e Hueco Mundo - Episodio 123	2007-04-11	Canonico	\N	\N	\N	\N	\N
1429	20	2	124	Arrancar e Hueco Mundo - Episodio 124	2007-04-18	Canonico	\N	\N	\N	\N	\N
1430	20	2	125	Arrancar e Hueco Mundo - Episodio 125	2007-04-25	Canonico	\N	\N	\N	\N	\N
1431	20	2	126	Arrancar e Hueco Mundo - Episodio 126	2007-05-02	Canonico	\N	\N	\N	\N	\N
1432	20	2	127	Arrancar e Hueco Mundo - Episodio 127	2007-05-09	Canonico	\N	\N	\N	\N	\N
1433	20	2	128	Arrancar e Hueco Mundo - Episodio 128	2007-05-16	Canonico	\N	\N	\N	\N	\N
1434	20	2	129	Arrancar e Hueco Mundo - Episodio 129	2007-05-23	Canonico	\N	\N	\N	\N	\N
1435	20	2	130	Arrancar e Hueco Mundo - Episodio 130	2007-05-30	Canonico	\N	\N	\N	\N	\N
1436	20	2	131	Arrancar e Hueco Mundo - Episodio 131	2007-06-06	Canonico	\N	\N	\N	\N	\N
1437	20	2	132	Arrancar e Hueco Mundo - Episodio 132	2007-06-13	Canonico	\N	\N	\N	\N	\N
1438	20	2	133	Arrancar e Hueco Mundo - Episodio 133	2007-06-20	Canonico	\N	\N	\N	\N	\N
1439	20	2	134	Arrancar e Hueco Mundo - Episodio 134	2007-06-27	Filler	\N	\N	\N	\N	\N
1440	20	2	135	Arrancar e Hueco Mundo - Episodio 135	2007-07-04	Canonico	\N	\N	\N	\N	\N
1441	20	2	136	Arrancar e Hueco Mundo - Episodio 136	2007-07-11	Filler	\N	\N	\N	\N	\N
1442	20	2	137	Arrancar e Hueco Mundo - Episodio 137	2007-07-18	Canonico	\N	\N	\N	\N	\N
1443	20	2	138	Arrancar e Hueco Mundo - Episodio 138	2007-07-25	Canonico	\N	\N	\N	\N	\N
1444	20	2	139	Arrancar e Hueco Mundo - Episodio 139	2007-08-01	Canonico	\N	\N	\N	\N	\N
1445	20	2	140	Arrancar e Hueco Mundo - Episodio 140	2007-08-08	Canonico	\N	\N	\N	\N	\N
1446	20	2	141	Arrancar e Hueco Mundo - Episodio 141	2007-08-15	Canonico	\N	\N	\N	\N	\N
1447	20	2	142	Arrancar e Hueco Mundo - Episodio 142	2007-08-22	Canonico	\N	\N	\N	\N	\N
1448	20	2	143	Arrancar e Hueco Mundo - Episodio 143	2007-08-29	Canonico	\N	\N	\N	\N	\N
1449	20	2	144	Arrancar e Hueco Mundo - Episodio 144	2007-09-05	Canonico	\N	\N	\N	\N	\N
1450	20	2	145	Arrancar e Hueco Mundo - Episodio 145	2007-09-12	Canonico	\N	\N	\N	\N	\N
1451	20	2	146	Arrancar e Hueco Mundo - Episodio 146	2007-09-19	Canonico	\N	\N	\N	\N	\N
1452	20	2	147	Arrancar e Hueco Mundo - Episodio 147	2007-09-26	Canonico	\N	\N	\N	\N	\N
1453	20	2	148	Arrancar e Hueco Mundo - Episodio 148	2007-10-03	Canonico	\N	\N	\N	\N	\N
1454	20	2	149	Arrancar e Hueco Mundo - Episodio 149	2007-10-10	Canonico	\N	\N	\N	\N	\N
1455	20	2	150	Arrancar e Hueco Mundo - Episodio 150	2007-10-17	Canonico	\N	\N	\N	\N	\N
1456	20	2	151	Arrancar e Hueco Mundo - Episodio 151	2007-10-24	Canonico	\N	\N	\N	\N	\N
1457	20	2	152	Arrancar e Hueco Mundo - Episodio 152	2007-10-31	Canonico	\N	\N	\N	\N	\N
1458	20	2	153	Arrancar e Hueco Mundo - Episodio 153	2007-11-07	Canonico	\N	\N	\N	\N	\N
1459	20	2	154	Arrancar e Hueco Mundo - Episodio 154	2007-11-14	Canonico	\N	\N	\N	\N	\N
1460	20	2	155	Arrancar e Hueco Mundo - Episodio 155	2007-11-21	Canonico	\N	\N	\N	\N	\N
1461	20	2	156	Arrancar e Hueco Mundo - Episodio 156	2007-11-28	Canonico	\N	\N	\N	\N	\N
1462	20	2	157	Arrancar e Hueco Mundo - Episodio 157	2007-12-05	Canonico	\N	\N	\N	\N	\N
1463	20	2	158	Arrancar e Hueco Mundo - Episodio 158	2007-12-12	Canonico	\N	\N	\N	\N	\N
1464	20	2	159	Arrancar e Hueco Mundo - Episodio 159	2007-12-19	Canonico	\N	\N	\N	\N	\N
1465	20	2	160	Arrancar e Hueco Mundo - Episodio 160	2007-12-26	Canonico	\N	\N	\N	\N	\N
1466	20	2	161	Arrancar e Hueco Mundo - Episodio 161	2008-01-02	Canonico	\N	\N	\N	\N	\N
1467	20	2	162	Arrancar e Hueco Mundo - Episodio 162	2008-01-09	Canonico	\N	\N	\N	\N	\N
1468	20	2	163	Arrancar e Hueco Mundo - Episodio 163	2008-01-16	Canonico	\N	\N	\N	\N	\N
1469	20	2	164	Arrancar e Hueco Mundo - Episodio 164	2008-01-23	Canonico	\N	\N	\N	\N	\N
1470	20	2	165	Arrancar e Hueco Mundo - Episodio 165	2008-01-30	Canonico	\N	\N	\N	\N	\N
1471	20	2	166	Arrancar e Hueco Mundo - Episodio 166	2008-02-06	Canonico	\N	\N	\N	\N	\N
1472	20	2	167	Arrancar e Hueco Mundo - Episodio 167	2008-02-13	Canonico	\N	\N	\N	\N	\N
1473	20	2	168	Arrancar e Hueco Mundo - Episodio 168	2008-02-20	Canonico	\N	\N	\N	\N	\N
1474	20	2	169	Arrancar e Hueco Mundo - Episodio 169	2008-02-27	Canonico	\N	\N	\N	\N	\N
1475	20	2	170	Arrancar e Hueco Mundo - Episodio 170	2008-03-05	Canonico	\N	\N	\N	\N	\N
1476	20	2	171	Arrancar e Hueco Mundo - Episodio 171	2008-03-12	Canonico	\N	\N	\N	\N	\N
1477	20	2	172	Arrancar e Hueco Mundo - Episodio 172	2008-03-19	Canonico	\N	\N	\N	\N	\N
1478	20	2	173	Arrancar e Hueco Mundo - Episodio 173	2008-03-26	Canonico	\N	\N	\N	\N	\N
1479	20	2	174	Arrancar e Hueco Mundo - Episodio 174	2008-04-02	Canonico	\N	\N	\N	\N	\N
1480	20	2	175	Arrancar e Hueco Mundo - Episodio 175	2008-04-09	Filler	\N	\N	\N	\N	\N
1481	20	2	176	Arrancar e Hueco Mundo - Episodio 176	2008-04-16	Canonico	\N	\N	\N	\N	\N
1482	20	2	177	Arrancar e Hueco Mundo - Episodio 177	2008-04-23	Canonico	\N	\N	\N	\N	\N
1483	20	2	178	Arrancar e Hueco Mundo - Episodio 178	2008-04-30	Canonico	\N	\N	\N	\N	\N
1484	20	2	179	Arrancar e Hueco Mundo - Episodio 179	2008-05-07	Canonico	\N	\N	\N	\N	\N
1485	20	2	180	Arrancar e Hueco Mundo - Episodio 180	2008-05-14	Canonico	\N	\N	\N	\N	\N
1486	20	2	181	Arrancar e Hueco Mundo - Episodio 181	2008-05-21	Canonico	\N	\N	\N	\N	\N
1487	20	2	182	Arrancar e Hueco Mundo - Episodio 182	2008-05-28	Canonico	\N	\N	\N	\N	\N
1488	20	2	183	Arrancar e Hueco Mundo - Episodio 183	2008-06-04	Canonico	\N	\N	\N	\N	\N
1489	20	2	184	Arrancar e Hueco Mundo - Episodio 184	2008-06-11	Canonico	\N	\N	\N	\N	\N
1490	20	2	185	Arrancar e Hueco Mundo - Episodio 185	2008-06-18	Canonico	\N	\N	\N	\N	\N
1491	20	2	186	Arrancar e Hueco Mundo - Episodio 186	2008-06-25	Canonico	\N	\N	\N	\N	\N
1492	20	2	187	Arrancar e Hueco Mundo - Episodio 187	2008-07-02	Filler	\N	\N	\N	\N	\N
1493	20	2	188	Arrancar e Hueco Mundo - Episodio 188	2008-07-09	Canonico	\N	\N	\N	\N	\N
1494	20	2	189	Arrancar e Hueco Mundo - Episodio 189	2008-07-16	Canonico	\N	\N	\N	\N	\N
1495	20	2	190	Arrancar e Hueco Mundo - Episodio 190	2008-07-23	Canonico	\N	\N	\N	\N	\N
1496	20	2	191	Arrancar e Hueco Mundo - Episodio 191	2008-07-30	Canonico	\N	\N	\N	\N	\N
1497	20	2	192	Arrancar e Hueco Mundo - Episodio 192	2008-08-06	Canonico	\N	\N	\N	\N	\N
1498	20	2	193	Arrancar e Hueco Mundo - Episodio 193	2008-08-13	Canonico	\N	\N	\N	\N	\N
1499	20	2	194	Arrancar e Hueco Mundo - Episodio 194	2008-08-20	Canonico	\N	\N	\N	\N	\N
1500	20	2	195	Arrancar e Hueco Mundo - Episodio 195	2008-08-27	Canonico	\N	\N	\N	\N	\N
1501	20	2	196	Arrancar e Hueco Mundo - Episodio 196	2008-09-03	Canonico	\N	\N	\N	\N	\N
1502	20	2	197	Arrancar e Hueco Mundo - Episodio 197	2008-09-10	Canonico	\N	\N	\N	\N	\N
1503	20	2	198	Arrancar e Hueco Mundo - Episodio 198	2008-09-17	Canonico	\N	\N	\N	\N	\N
1504	20	2	199	Arrancar e Hueco Mundo - Episodio 199	2008-09-24	Canonico	\N	\N	\N	\N	\N
1505	20	2	200	Arrancar e Hueco Mundo - Episodio 200	2008-10-01	Filler	\N	\N	\N	\N	\N
1506	20	2	201	Arrancar e Hueco Mundo - Episodio 201	2008-10-08	Canonico	\N	\N	\N	\N	\N
1507	20	2	202	Arrancar e Hueco Mundo - Episodio 202	2008-10-15	Canonico	\N	\N	\N	\N	\N
1508	20	2	203	Arrancar e Hueco Mundo - Episodio 203	2008-10-22	Canonico	\N	\N	\N	\N	\N
1509	20	2	204	Arrancar e Hueco Mundo - Episodio 204	2008-10-29	Canonico	\N	\N	\N	\N	\N
1510	20	2	205	Arrancar e Hueco Mundo - Episodio 205	2008-11-05	Canonico	\N	\N	\N	\N	\N
1511	20	2	206	Arrancar e Hueco Mundo - Episodio 206	2008-11-12	Canonico	\N	\N	\N	\N	\N
1512	20	2	207	Arrancar e Hueco Mundo - Episodio 207	2008-11-19	Canonico	\N	\N	\N	\N	\N
1513	20	2	208	Arrancar e Hueco Mundo - Episodio 208	2008-11-26	Canonico	\N	\N	\N	\N	\N
1514	20	2	209	Arrancar e Hueco Mundo - Episodio 209	2008-12-03	Canonico	\N	\N	\N	\N	\N
1515	20	2	210	Arrancar e Hueco Mundo - Episodio 210	2008-12-10	Canonico	\N	\N	\N	\N	\N
1516	20	2	211	Arrancar e Hueco Mundo - Episodio 211	2008-12-17	Canonico	\N	\N	\N	\N	\N
1517	20	2	212	Arrancar e Hueco Mundo - Episodio 212	2008-12-24	Canonico	\N	\N	\N	\N	\N
1518	20	2	213	Arrancar e Hueco Mundo - Episodio 213	2008-12-31	Filler	\N	\N	\N	\N	\N
1519	20	2	214	Arrancar e Hueco Mundo - Episodio 214	2009-01-07	Filler	\N	\N	\N	\N	\N
1520	20	2	215	Arrancar e Hueco Mundo - Episodio 215	2009-01-14	Canonico	\N	\N	\N	\N	\N
1521	20	2	216	Arrancar e Hueco Mundo - Episodio 216	2009-01-21	Canonico	\N	\N	\N	\N	\N
1522	20	2	217	Arrancar e Hueco Mundo - Episodio 217	2009-01-28	Canonico	\N	\N	\N	\N	\N
1523	20	2	218	Arrancar e Hueco Mundo - Episodio 218	2009-02-04	Filler	\N	\N	\N	\N	\N
1524	20	2	219	Arrancar e Hueco Mundo - Episodio 219	2009-02-11	Canonico	\N	\N	\N	\N	\N
1525	20	2	220	Arrancar e Hueco Mundo - Episodio 220	2009-02-18	Canonico	\N	\N	\N	\N	\N
1526	20	2	221	Arrancar e Hueco Mundo - Episodio 221	2009-02-25	Filler	\N	\N	\N	\N	\N
1527	20	2	222	Arrancar e Hueco Mundo - Episodio 222	2009-03-04	Canonico	\N	\N	\N	\N	\N
1528	20	2	223	Arrancar e Hueco Mundo - Episodio 223	2009-03-11	Canonico	\N	\N	\N	\N	\N
1529	20	2	224	Arrancar e Hueco Mundo - Episodio 224	2009-03-18	Canonico	\N	\N	\N	\N	\N
1530	20	2	225	Arrancar e Hueco Mundo - Episodio 225	2009-03-25	Canonico	\N	\N	\N	\N	\N
1531	20	2	226	Arrancar e Hueco Mundo - Episodio 226	2009-04-01	Canonico	\N	\N	\N	\N	\N
1532	20	2	227	Arrancar e Hueco Mundo - Episodio 227	2009-04-08	Filler	\N	\N	\N	\N	\N
1533	20	2	228	Arrancar e Hueco Mundo - Episodio 228	2009-04-15	Canonico	\N	\N	\N	\N	\N
1534	20	2	229	Arrancar e Hueco Mundo - Episodio 229	2009-04-22	Canonico	\N	\N	\N	\N	\N
1535	21	2	230	Zanpakuto Rebeldes - Episodio 230	2009-07-28	Filler	\N	\N	\N	\N	\N
1536	21	2	231	Zanpakuto Rebeldes - Episodio 231	2009-08-04	Filler	\N	\N	\N	\N	\N
1537	21	2	232	Zanpakuto Rebeldes - Episodio 232	2009-08-11	Filler	\N	\N	\N	\N	\N
1538	21	2	233	Zanpakuto Rebeldes - Episodio 233	2009-08-18	Filler	\N	\N	\N	\N	\N
1539	21	2	234	Zanpakuto Rebeldes - Episodio 234	2009-08-25	Filler	\N	\N	\N	\N	\N
1540	21	2	235	Zanpakuto Rebeldes - Episodio 235	2009-09-01	Filler	\N	\N	\N	\N	\N
1541	21	2	236	Zanpakuto Rebeldes - Episodio 236	2009-09-08	Filler	\N	\N	\N	\N	\N
1542	21	2	237	Zanpakuto Rebeldes - Episodio 237	2009-09-15	Filler	\N	\N	\N	\N	\N
1543	21	2	238	Zanpakuto Rebeldes - Episodio 238	2009-09-22	Filler	\N	\N	\N	\N	\N
1544	21	2	239	Zanpakuto Rebeldes - Episodio 239	2009-09-29	Filler	\N	\N	\N	\N	\N
1545	21	2	240	Zanpakuto Rebeldes - Episodio 240	2009-10-06	Filler	\N	\N	\N	\N	\N
1546	21	2	241	Zanpakuto Rebeldes - Episodio 241	2009-10-13	Filler	\N	\N	\N	\N	\N
1547	21	2	242	Zanpakuto Rebeldes - Episodio 242	2009-10-20	Filler	\N	\N	\N	\N	\N
1548	21	2	243	Zanpakuto Rebeldes - Episodio 243	2009-10-27	Filler	\N	\N	\N	\N	\N
1549	21	2	244	Zanpakuto Rebeldes - Episodio 244	2009-11-03	Filler	\N	\N	\N	\N	\N
1550	21	2	245	Zanpakuto Rebeldes - Episodio 245	2009-11-10	Filler	\N	\N	\N	\N	\N
1551	21	2	246	Zanpakuto Rebeldes - Episodio 246	2009-11-17	Filler	\N	\N	\N	\N	\N
1552	21	2	247	Zanpakuto Rebeldes - Episodio 247	2009-11-24	Filler	\N	\N	\N	\N	\N
1553	21	2	248	Zanpakuto Rebeldes - Episodio 248	2009-12-01	Filler	\N	\N	\N	\N	\N
1554	21	2	249	Zanpakuto Rebeldes - Episodio 249	2009-12-08	Filler	\N	\N	\N	\N	\N
1555	21	2	250	Zanpakuto Rebeldes - Episodio 250	2009-12-15	Filler	\N	\N	\N	\N	\N
1556	21	2	251	Zanpakuto Rebeldes - Episodio 251	2009-12-22	Filler	\N	\N	\N	\N	\N
1557	21	2	252	Zanpakuto Rebeldes - Episodio 252	2009-12-29	Filler	\N	\N	\N	\N	\N
1558	21	2	253	Zanpakuto Rebeldes - Episodio 253	2010-01-05	Filler	\N	\N	\N	\N	\N
1559	21	2	254	Zanpakuto Rebeldes - Episodio 254	2010-01-12	Filler	\N	\N	\N	\N	\N
1560	21	2	255	Zanpakuto Rebeldes - Episodio 255	2010-01-19	Filler	\N	\N	\N	\N	\N
1561	21	2	256	Zanpakuto Rebeldes - Episodio 256	2010-01-26	Filler	\N	\N	\N	\N	\N
1562	21	2	257	Zanpakuto Rebeldes - Episodio 257	2010-02-02	Filler	\N	\N	\N	\N	\N
1563	21	2	258	Zanpakuto Rebeldes - Episodio 258	2010-02-09	Filler	\N	\N	\N	\N	\N
1564	21	2	259	Zanpakuto Rebeldes - Episodio 259	2010-02-16	Filler	\N	\N	\N	\N	\N
1565	21	2	260	Zanpakuto Rebeldes - Episodio 260	2010-02-23	Filler	\N	\N	\N	\N	\N
1566	21	2	261	Zanpakuto Rebeldes - Episodio 261	2010-03-02	Filler	\N	\N	\N	\N	\N
1567	21	2	262	Zanpakuto Rebeldes - Episodio 262	2010-03-09	Filler	\N	\N	\N	\N	\N
1568	21	2	263	Zanpakuto Rebeldes - Episodio 263	2010-03-16	Filler	\N	\N	\N	\N	\N
1569	21	2	264	Zanpakuto Rebeldes - Episodio 264	2010-03-23	Filler	\N	\N	\N	\N	\N
1570	21	2	265	Zanpakuto Rebeldes - Episodio 265	2010-03-30	Filler	\N	\N	\N	\N	\N
1571	22	2	266	Batalha de Karakura e Fullbring - Episodio 266	2010-04-13	Canonico	\N	\N	\N	\N	\N
1572	22	2	267	Batalha de Karakura e Fullbring - Episodio 267	2010-04-20	Canonico	\N	\N	\N	\N	\N
1573	22	2	268	Batalha de Karakura e Fullbring - Episodio 268	2010-04-27	Canonico	\N	\N	\N	\N	\N
1574	22	2	269	Batalha de Karakura e Fullbring - Episodio 269	2010-05-04	Canonico	\N	\N	\N	\N	\N
1575	22	2	270	Batalha de Karakura e Fullbring - Episodio 270	2010-05-11	Canonico	\N	\N	\N	\N	\N
1576	22	2	271	Batalha de Karakura e Fullbring - Episodio 271	2010-05-18	Canonico	\N	\N	\N	\N	\N
1577	22	2	272	Batalha de Karakura e Fullbring - Episodio 272	2010-05-25	Canonico	\N	\N	\N	\N	\N
1578	22	2	273	Batalha de Karakura e Fullbring - Episodio 273	2010-06-01	Canonico	\N	\N	\N	\N	\N
1579	22	2	274	Batalha de Karakura e Fullbring - Episodio 274	2010-06-08	Canonico	\N	\N	\N	\N	\N
1580	22	2	275	Batalha de Karakura e Fullbring - Episodio 275	2010-06-15	Canonico	\N	\N	\N	\N	\N
1581	22	2	276	Batalha de Karakura e Fullbring - Episodio 276	2010-06-22	Canonico	\N	\N	\N	\N	\N
1582	22	2	277	Batalha de Karakura e Fullbring - Episodio 277	2010-06-29	Canonico	\N	\N	\N	\N	\N
1583	22	2	278	Batalha de Karakura e Fullbring - Episodio 278	2010-07-06	Canonico	\N	\N	\N	\N	\N
1584	22	2	279	Batalha de Karakura e Fullbring - Episodio 279	2010-07-13	Canonico	\N	\N	\N	\N	\N
1585	22	2	280	Batalha de Karakura e Fullbring - Episodio 280	2010-07-20	Canonico	\N	\N	\N	\N	\N
1586	22	2	281	Batalha de Karakura e Fullbring - Episodio 281	2010-07-27	Canonico	\N	\N	\N	\N	\N
1587	22	2	282	Batalha de Karakura e Fullbring - Episodio 282	2010-08-03	Canonico	\N	\N	\N	\N	\N
1588	22	2	283	Batalha de Karakura e Fullbring - Episodio 283	2010-08-10	Canonico	\N	\N	\N	\N	\N
1589	22	2	284	Batalha de Karakura e Fullbring - Episodio 284	2010-08-17	Canonico	\N	\N	\N	\N	\N
1590	22	2	285	Batalha de Karakura e Fullbring - Episodio 285	2010-08-24	Canonico	\N	\N	\N	\N	\N
1591	22	2	286	Batalha de Karakura e Fullbring - Episodio 286	2010-08-31	Filler	\N	\N	\N	\N	\N
1592	22	2	287	Batalha de Karakura e Fullbring - Episodio 287	2010-09-07	Canonico	\N	\N	\N	\N	\N
1593	22	2	288	Batalha de Karakura e Fullbring - Episodio 288	2010-09-14	Canonico	\N	\N	\N	\N	\N
1594	22	2	289	Batalha de Karakura e Fullbring - Episodio 289	2010-09-21	Canonico	\N	\N	\N	\N	\N
1595	22	2	290	Batalha de Karakura e Fullbring - Episodio 290	2010-09-28	Canonico	\N	\N	\N	\N	\N
1596	22	2	291	Batalha de Karakura e Fullbring - Episodio 291	2010-10-05	Canonico	\N	\N	\N	\N	\N
1597	22	2	292	Batalha de Karakura e Fullbring - Episodio 292	2010-10-12	Filler	\N	\N	\N	\N	\N
1598	22	2	293	Batalha de Karakura e Fullbring - Episodio 293	2010-10-19	Canonico	\N	\N	\N	\N	\N
1599	22	2	294	Batalha de Karakura e Fullbring - Episodio 294	2010-10-26	Canonico	\N	\N	\N	\N	\N
1600	22	2	295	Batalha de Karakura e Fullbring - Episodio 295	2010-11-02	Canonico	\N	\N	\N	\N	\N
1601	22	2	296	Batalha de Karakura e Fullbring - Episodio 296	2010-11-09	Canonico	\N	\N	\N	\N	\N
1602	22	2	297	Batalha de Karakura e Fullbring - Episodio 297	2010-11-16	Canonico	\N	\N	\N	\N	\N
1603	22	2	298	Batalha de Karakura e Fullbring - Episodio 298	2010-11-23	Canonico	\N	\N	\N	\N	\N
1604	22	2	299	Batalha de Karakura e Fullbring - Episodio 299	2010-11-30	Canonico	\N	\N	\N	\N	\N
1605	22	2	300	Batalha de Karakura e Fullbring - Episodio 300	2010-12-07	Canonico	\N	\N	\N	\N	\N
1606	22	2	301	Batalha de Karakura e Fullbring - Episodio 301	2010-12-14	Canonico	\N	\N	\N	\N	\N
1607	22	2	302	Batalha de Karakura e Fullbring - Episodio 302	2010-12-21	Canonico	\N	\N	\N	\N	\N
1608	22	2	303	Batalha de Karakura e Fullbring - Episodio 303	2010-12-28	Canonico	\N	\N	\N	\N	\N
1609	22	2	304	Batalha de Karakura e Fullbring - Episodio 304	2011-01-04	Canonico	\N	\N	\N	\N	\N
1610	22	2	305	Batalha de Karakura e Fullbring - Episodio 305	2011-01-11	Canonico	\N	\N	\N	\N	\N
1611	22	2	306	Batalha de Karakura e Fullbring - Episodio 306	2011-01-18	Canonico	\N	\N	\N	\N	\N
1612	22	2	307	Batalha de Karakura e Fullbring - Episodio 307	2011-01-25	Canonico	\N	\N	\N	\N	\N
1613	22	2	308	Batalha de Karakura e Fullbring - Episodio 308	2011-02-01	Canonico	\N	\N	\N	\N	\N
1614	22	2	309	Batalha de Karakura e Fullbring - Episodio 309	2011-02-08	Canonico	\N	\N	\N	\N	\N
1615	22	2	310	Batalha de Karakura e Fullbring - Episodio 310	2011-02-15	Canonico	\N	\N	\N	\N	\N
1616	22	2	311	Batalha de Karakura e Fullbring - Episodio 311	2011-02-22	Filler	\N	\N	\N	\N	\N
1617	22	2	312	Batalha de Karakura e Fullbring - Episodio 312	2011-03-01	Canonico	\N	\N	\N	\N	\N
1618	22	2	313	Batalha de Karakura e Fullbring - Episodio 313	2011-03-08	Canonico	\N	\N	\N	\N	\N
1619	22	2	314	Batalha de Karakura e Fullbring - Episodio 314	2011-03-15	Canonico	\N	\N	\N	\N	\N
1620	22	2	315	Batalha de Karakura e Fullbring - Episodio 315	2011-03-22	Canonico	\N	\N	\N	\N	\N
1621	22	2	316	Batalha de Karakura e Fullbring - Episodio 316	2011-03-29	Canonico	\N	\N	\N	\N	\N
1622	22	2	317	Batalha de Karakura e Fullbring - Episodio 317	2011-04-05	Canonico	\N	\N	\N	\N	\N
1623	22	2	318	Batalha de Karakura e Fullbring - Episodio 318	2011-04-12	Filler	\N	\N	\N	\N	\N
1624	22	2	319	Batalha de Karakura e Fullbring - Episodio 319	2011-04-19	Filler	\N	\N	\N	\N	\N
1625	22	2	320	Batalha de Karakura e Fullbring - Episodio 320	2011-04-26	Canonico	\N	\N	\N	\N	\N
1626	22	2	321	Batalha de Karakura e Fullbring - Episodio 321	2011-05-03	Canonico	\N	\N	\N	\N	\N
1627	22	2	322	Batalha de Karakura e Fullbring - Episodio 322	2011-05-10	Canonico	\N	\N	\N	\N	\N
1628	22	2	323	Batalha de Karakura e Fullbring - Episodio 323	2011-05-17	Canonico	\N	\N	\N	\N	\N
1629	22	2	324	Batalha de Karakura e Fullbring - Episodio 324	2011-05-24	Canonico	\N	\N	\N	\N	\N
1630	22	2	325	Batalha de Karakura e Fullbring - Episodio 325	2011-05-31	Canonico	\N	\N	\N	\N	\N
1631	22	2	326	Batalha de Karakura e Fullbring - Episodio 326	2011-06-07	Canonico	\N	\N	\N	\N	\N
1632	22	2	327	Batalha de Karakura e Fullbring - Episodio 327	2011-06-14	Canonico	\N	\N	\N	\N	\N
1633	22	2	328	Batalha de Karakura e Fullbring - Episodio 328	2011-06-21	Canonico	\N	\N	\N	\N	\N
1634	22	2	329	Batalha de Karakura e Fullbring - Episodio 329	2011-06-28	Canonico	\N	\N	\N	\N	\N
1635	22	2	330	Batalha de Karakura e Fullbring - Episodio 330	2011-07-05	Canonico	\N	\N	\N	\N	\N
1636	22	2	331	Batalha de Karakura e Fullbring - Episodio 331	2011-07-12	Canonico	\N	\N	\N	\N	\N
1637	22	2	332	Batalha de Karakura e Fullbring - Episodio 332	2011-07-19	Canonico	\N	\N	\N	\N	\N
1638	22	2	333	Batalha de Karakura e Fullbring - Episodio 333	2011-07-26	Canonico	\N	\N	\N	\N	\N
1639	22	2	334	Batalha de Karakura e Fullbring - Episodio 334	2011-08-02	Canonico	\N	\N	\N	\N	\N
1640	22	2	335	Batalha de Karakura e Fullbring - Episodio 335	2011-08-09	Canonico	\N	\N	\N	\N	\N
1641	22	2	336	Batalha de Karakura e Fullbring - Episodio 336	2011-08-16	Canonico	\N	\N	\N	\N	\N
1642	22	2	337	Batalha de Karakura e Fullbring - Episodio 337	2011-08-23	Canonico	\N	\N	\N	\N	\N
1643	22	2	338	Batalha de Karakura e Fullbring - Episodio 338	2011-08-30	Canonico	\N	\N	\N	\N	\N
1644	22	2	339	Batalha de Karakura e Fullbring - Episodio 339	2011-09-06	Canonico	\N	\N	\N	\N	\N
1645	22	2	340	Batalha de Karakura e Fullbring - Episodio 340	2011-09-13	Filler	\N	\N	\N	\N	\N
1646	22	2	341	Batalha de Karakura e Fullbring - Episodio 341	2011-09-20	Canonico	\N	\N	\N	\N	\N
1647	22	2	342	Batalha de Karakura e Fullbring - Episodio 342	2011-09-27	Canonico	\N	\N	\N	\N	\N
1648	22	2	343	Batalha de Karakura e Fullbring - Episodio 343	2011-10-04	Canonico	\N	\N	\N	\N	\N
1649	22	2	344	Batalha de Karakura e Fullbring - Episodio 344	2011-10-11	Canonico	\N	\N	\N	\N	\N
1650	22	2	345	Batalha de Karakura e Fullbring - Episodio 345	2011-10-18	Canonico	\N	\N	\N	\N	\N
1651	22	2	346	Batalha de Karakura e Fullbring - Episodio 346	2011-10-25	Canonico	\N	\N	\N	\N	\N
1652	22	2	347	Batalha de Karakura e Fullbring - Episodio 347	2011-11-01	Canonico	\N	\N	\N	\N	\N
1653	22	2	348	Batalha de Karakura e Fullbring - Episodio 348	2011-11-08	Canonico	\N	\N	\N	\N	\N
1654	22	2	349	Batalha de Karakura e Fullbring - Episodio 349	2011-11-15	Canonico	\N	\N	\N	\N	\N
1655	22	2	350	Batalha de Karakura e Fullbring - Episodio 350	2011-11-22	Canonico	\N	\N	\N	\N	\N
1656	22	2	351	Batalha de Karakura e Fullbring - Episodio 351	2011-11-29	Canonico	\N	\N	\N	\N	\N
1657	22	2	352	Batalha de Karakura e Fullbring - Episodio 352	2011-12-06	Canonico	\N	\N	\N	\N	\N
1658	22	2	353	Batalha de Karakura e Fullbring - Episodio 353	2011-12-13	Canonico	\N	\N	\N	\N	\N
1659	22	2	354	Batalha de Karakura e Fullbring - Episodio 354	2011-12-20	Canonico	\N	\N	\N	\N	\N
1660	22	2	355	Batalha de Karakura e Fullbring - Episodio 355	2011-12-27	Canonico	\N	\N	\N	\N	\N
1661	22	2	356	Batalha de Karakura e Fullbring - Episodio 356	2012-01-03	Canonico	\N	\N	\N	\N	\N
1662	22	2	357	Batalha de Karakura e Fullbring - Episodio 357	2012-01-10	Canonico	\N	\N	\N	\N	\N
1663	22	2	358	Batalha de Karakura e Fullbring - Episodio 358	2012-01-17	Canonico	\N	\N	\N	\N	\N
1664	22	2	359	Batalha de Karakura e Fullbring - Episodio 359	2012-01-24	Canonico	\N	\N	\N	\N	\N
1665	22	2	360	Batalha de Karakura e Fullbring - Episodio 360	2012-01-31	Canonico	\N	\N	\N	\N	\N
1666	22	2	361	Batalha de Karakura e Fullbring - Episodio 361	2012-02-07	Canonico	\N	\N	\N	\N	\N
1667	22	2	362	Batalha de Karakura e Fullbring - Episodio 362	2012-02-14	Canonico	\N	\N	\N	\N	\N
1668	22	2	363	Batalha de Karakura e Fullbring - Episodio 363	2012-02-21	Canonico	\N	\N	\N	\N	\N
1669	22	2	364	Batalha de Karakura e Fullbring - Episodio 364	2012-02-28	Canonico	\N	\N	\N	\N	\N
1670	22	2	365	Batalha de Karakura e Fullbring - Episodio 365	2012-03-06	Filler	\N	\N	\N	\N	\N
1671	22	2	366	Batalha de Karakura e Fullbring - Episodio 366	2012-03-13	Canonico	\N	\N	\N	\N	\N
1672	23	1	1	Saga Saiyajin - Episodio 1	1989-04-26	Canonico	\N	\N	\N	\N	\N
1673	23	1	2	Saga Saiyajin - Episodio 2	1989-05-03	Canonico	\N	\N	\N	\N	\N
1674	23	1	3	Saga Saiyajin - Episodio 3	1989-05-10	Canonico	\N	\N	\N	\N	\N
1675	23	1	4	Saga Saiyajin - Episodio 4	1989-05-17	Canonico	\N	\N	\N	\N	\N
1676	23	1	5	Saga Saiyajin - Episodio 5	1989-05-24	Canonico	\N	\N	\N	\N	\N
1677	23	1	6	Saga Saiyajin - Episodio 6	1989-05-31	Canonico	\N	\N	\N	\N	\N
1678	23	1	7	Saga Saiyajin - Episodio 7	1989-06-07	Canonico	\N	\N	\N	\N	\N
1679	23	1	8	Saga Saiyajin - Episodio 8	1989-06-14	Canonico	\N	\N	\N	\N	\N
1680	23	1	9	Saga Saiyajin - Episodio 9	1989-06-21	Canonico	\N	\N	\N	\N	\N
1681	23	1	10	Saga Saiyajin - Episodio 10	1989-06-28	Canonico	\N	\N	\N	\N	\N
1682	23	1	11	Saga Saiyajin - Episodio 11	1989-07-05	Canonico	\N	\N	\N	\N	\N
1683	23	1	12	Saga Saiyajin - Episodio 12	1989-07-12	Canonico	\N	\N	\N	\N	\N
1684	23	1	13	Saga Saiyajin - Episodio 13	1989-07-19	Canonico	\N	\N	\N	\N	\N
1685	23	1	14	Saga Saiyajin - Episodio 14	1989-07-26	Canonico	\N	\N	\N	\N	\N
1686	23	1	15	Saga Saiyajin - Episodio 15	1989-08-02	Canonico	\N	\N	\N	\N	\N
1687	23	1	16	Saga Saiyajin - Episodio 16	1989-08-09	Canonico	\N	\N	\N	\N	\N
1688	23	1	17	Saga Saiyajin - Episodio 17	1989-08-16	Canonico	\N	\N	\N	\N	\N
1689	23	1	18	Saga Saiyajin - Episodio 18	1989-08-23	Canonico	\N	\N	\N	\N	\N
1690	23	1	19	Saga Saiyajin - Episodio 19	1989-08-30	Canonico	\N	\N	\N	\N	\N
1691	23	1	20	Saga Saiyajin - Episodio 20	1989-09-06	Canonico	\N	\N	\N	\N	\N
1692	23	1	21	Saga Saiyajin - Episodio 21	1989-09-13	Canonico	\N	\N	\N	\N	\N
1693	23	1	22	Saga Saiyajin - Episodio 22	1989-09-20	Canonico	\N	\N	\N	\N	\N
1694	23	1	23	Saga Saiyajin - Episodio 23	1989-09-27	Canonico	\N	\N	\N	\N	\N
1695	23	1	24	Saga Saiyajin - Episodio 24	1989-10-04	Canonico	\N	\N	\N	\N	\N
1696	23	1	25	Saga Saiyajin - Episodio 25	1989-10-11	Canonico	\N	\N	\N	\N	\N
1697	23	1	26	Saga Saiyajin - Episodio 26	1989-10-18	Canonico	\N	\N	\N	\N	\N
1698	23	1	27	Saga Saiyajin - Episodio 27	1989-10-25	Canonico	\N	\N	\N	\N	\N
1699	23	1	28	Saga Saiyajin - Episodio 28	1989-11-01	Canonico	\N	\N	\N	\N	\N
1700	23	1	29	Saga Saiyajin - Episodio 29	1989-11-08	Canonico	\N	\N	\N	\N	\N
1701	23	1	30	Saga Saiyajin - Episodio 30	1989-11-15	Canonico	\N	\N	\N	\N	\N
1702	23	1	31	Saga Saiyajin - Episodio 31	1989-11-22	Canonico	\N	\N	\N	\N	\N
1703	23	1	32	Saga Saiyajin - Episodio 32	1989-11-29	Canonico	\N	\N	\N	\N	\N
1704	23	1	33	Saga Saiyajin - Episodio 33	1989-12-06	Canonico	\N	\N	\N	\N	\N
1705	23	1	34	Saga Saiyajin - Episodio 34	1989-12-13	Canonico	\N	\N	\N	\N	\N
1706	23	1	35	Saga Saiyajin - Episodio 35	1989-12-20	Canonico	\N	\N	\N	\N	\N
1707	24	1	36	Saga Freeza - Episodio 36	1990-02-07	Canonico	\N	\N	\N	\N	\N
1708	24	1	37	Saga Freeza - Episodio 37	1990-02-14	Canonico	\N	\N	\N	\N	\N
1709	24	1	38	Saga Freeza - Episodio 38	1990-02-21	Canonico	\N	\N	\N	\N	\N
1710	24	1	39	Saga Freeza - Episodio 39	1990-02-28	Canonico	\N	\N	\N	\N	\N
1711	24	1	40	Saga Freeza - Episodio 40	1990-03-07	Filler	\N	\N	\N	\N	\N
1712	24	1	41	Saga Freeza - Episodio 41	1990-03-14	Canonico	\N	\N	\N	\N	\N
1713	24	1	42	Saga Freeza - Episodio 42	1990-03-21	Canonico	\N	\N	\N	\N	\N
1714	24	1	43	Saga Freeza - Episodio 43	1990-03-28	Canonico	\N	\N	\N	\N	\N
1715	24	1	44	Saga Freeza - Episodio 44	1990-04-04	Canonico	\N	\N	\N	\N	\N
1716	24	1	45	Saga Freeza - Episodio 45	1990-04-11	Canonico	\N	\N	\N	\N	\N
1717	24	1	46	Saga Freeza - Episodio 46	1990-04-18	Canonico	\N	\N	\N	\N	\N
1718	24	1	47	Saga Freeza - Episodio 47	1990-04-25	Canonico	\N	\N	\N	\N	\N
1719	24	1	48	Saga Freeza - Episodio 48	1990-05-02	Canonico	\N	\N	\N	\N	\N
1720	24	1	49	Saga Freeza - Episodio 49	1990-05-09	Canonico	\N	\N	\N	\N	\N
1721	24	1	50	Saga Freeza - Episodio 50	1990-05-16	Canonico	\N	\N	\N	\N	\N
1722	24	1	51	Saga Freeza - Episodio 51	1990-05-23	Canonico	\N	\N	\N	\N	\N
1723	24	1	52	Saga Freeza - Episodio 52	1990-05-30	Canonico	\N	\N	\N	\N	\N
1724	24	1	53	Saga Freeza - Episodio 53	1990-06-06	Canonico	\N	\N	\N	\N	\N
1725	24	1	54	Saga Freeza - Episodio 54	1990-06-13	Canonico	\N	\N	\N	\N	\N
1726	24	1	55	Saga Freeza - Episodio 55	1990-06-20	Canonico	\N	\N	\N	\N	\N
1727	24	1	56	Saga Freeza - Episodio 56	1990-06-27	Canonico	\N	\N	\N	\N	\N
1728	24	1	57	Saga Freeza - Episodio 57	1990-07-04	Canonico	\N	\N	\N	\N	\N
1729	24	1	58	Saga Freeza - Episodio 58	1990-07-11	Filler	\N	\N	\N	\N	\N
1730	24	1	59	Saga Freeza - Episodio 59	1990-07-18	Canonico	\N	\N	\N	\N	\N
1731	24	1	60	Saga Freeza - Episodio 60	1990-07-25	Canonico	\N	\N	\N	\N	\N
1732	24	1	61	Saga Freeza - Episodio 61	1990-08-01	Canonico	\N	\N	\N	\N	\N
1733	24	1	62	Saga Freeza - Episodio 62	1990-08-08	Canonico	\N	\N	\N	\N	\N
1734	24	1	63	Saga Freeza - Episodio 63	1990-08-15	Canonico	\N	\N	\N	\N	\N
1735	24	1	64	Saga Freeza - Episodio 64	1990-08-22	Canonico	\N	\N	\N	\N	\N
1736	24	1	65	Saga Freeza - Episodio 65	1990-08-29	Canonico	\N	\N	\N	\N	\N
1737	24	1	66	Saga Freeza - Episodio 66	1990-09-05	Canonico	\N	\N	\N	\N	\N
1738	24	1	67	Saga Freeza - Episodio 67	1990-09-12	Canonico	\N	\N	\N	\N	\N
1739	24	1	68	Saga Freeza - Episodio 68	1990-09-19	Filler	\N	\N	\N	\N	\N
1740	24	1	69	Saga Freeza - Episodio 69	1990-09-26	Canonico	\N	\N	\N	\N	\N
1741	24	1	70	Saga Freeza - Episodio 70	1990-10-03	Canonico	\N	\N	\N	\N	\N
1742	24	1	71	Saga Freeza - Episodio 71	1990-10-10	Canonico	\N	\N	\N	\N	\N
1743	24	1	72	Saga Freeza - Episodio 72	1990-10-17	Canonico	\N	\N	\N	\N	\N
1744	24	1	73	Saga Freeza - Episodio 73	1990-10-24	Canonico	\N	\N	\N	\N	\N
1745	24	1	74	Saga Freeza - Episodio 74	1990-10-31	Canonico	\N	\N	\N	\N	\N
1746	24	1	75	Saga Freeza - Episodio 75	1990-11-07	Canonico	\N	\N	\N	\N	\N
1747	24	1	76	Saga Freeza - Episodio 76	1990-11-14	Canonico	\N	\N	\N	\N	\N
1748	24	1	77	Saga Freeza - Episodio 77	1990-11-21	Canonico	\N	\N	\N	\N	\N
1749	24	1	78	Saga Freeza - Episodio 78	1990-11-28	Canonico	\N	\N	\N	\N	\N
1750	24	1	79	Saga Freeza - Episodio 79	1990-12-05	Canonico	\N	\N	\N	\N	\N
1751	24	1	80	Saga Freeza - Episodio 80	1990-12-12	Canonico	\N	\N	\N	\N	\N
1752	24	1	81	Saga Freeza - Episodio 81	1990-12-19	Canonico	\N	\N	\N	\N	\N
1753	24	1	82	Saga Freeza - Episodio 82	1990-12-26	Canonico	\N	\N	\N	\N	\N
1754	24	1	83	Saga Freeza - Episodio 83	1991-01-02	Canonico	\N	\N	\N	\N	\N
1755	24	1	84	Saga Freeza - Episodio 84	1991-01-09	Canonico	\N	\N	\N	\N	\N
1756	24	1	85	Saga Freeza - Episodio 85	1991-01-16	Canonico	\N	\N	\N	\N	\N
1757	24	1	86	Saga Freeza - Episodio 86	1991-01-23	Canonico	\N	\N	\N	\N	\N
1758	24	1	87	Saga Freeza - Episodio 87	1991-01-30	Canonico	\N	\N	\N	\N	\N
1759	24	1	88	Saga Freeza - Episodio 88	1991-02-06	Canonico	\N	\N	\N	\N	\N
1760	24	1	89	Saga Freeza - Episodio 89	1991-02-13	Canonico	\N	\N	\N	\N	\N
1761	24	1	90	Saga Freeza - Episodio 90	1991-02-20	Canonico	\N	\N	\N	\N	\N
1762	24	1	91	Saga Freeza - Episodio 91	1991-02-27	Canonico	\N	\N	\N	\N	\N
1763	24	1	92	Saga Freeza - Episodio 92	1991-03-06	Canonico	\N	\N	\N	\N	\N
1764	24	1	93	Saga Freeza - Episodio 93	1991-03-13	Canonico	\N	\N	\N	\N	\N
1765	24	1	94	Saga Freeza - Episodio 94	1991-03-20	Canonico	\N	\N	\N	\N	\N
1766	24	1	95	Saga Freeza - Episodio 95	1991-03-27	Canonico	\N	\N	\N	\N	\N
1767	24	1	96	Saga Freeza - Episodio 96	1991-04-03	Canonico	\N	\N	\N	\N	\N
1768	24	1	97	Saga Freeza - Episodio 97	1991-04-10	Canonico	\N	\N	\N	\N	\N
1769	24	1	98	Saga Freeza - Episodio 98	1991-04-17	Canonico	\N	\N	\N	\N	\N
1770	24	1	99	Saga Freeza - Episodio 99	1991-04-24	Canonico	\N	\N	\N	\N	\N
1771	24	1	100	Saga Freeza - Episodio 100	1991-05-01	Canonico	\N	\N	\N	\N	\N
1772	24	1	101	Saga Freeza - Episodio 101	1991-05-08	Canonico	\N	\N	\N	\N	\N
1773	24	1	102	Saga Freeza - Episodio 102	1991-05-15	Canonico	\N	\N	\N	\N	\N
1774	24	1	103	Saga Freeza - Episodio 103	1991-05-22	Canonico	\N	\N	\N	\N	\N
1775	24	1	104	Saga Freeza - Episodio 104	1991-05-29	Canonico	\N	\N	\N	\N	\N
1776	24	1	105	Saga Freeza - Episodio 105	1991-06-05	Canonico	\N	\N	\N	\N	\N
1777	24	1	106	Saga Freeza - Episodio 106	1991-06-12	Filler	\N	\N	\N	\N	\N
1778	24	1	107	Saga Freeza - Episodio 107	1991-06-19	Canonico	\N	\N	\N	\N	\N
1779	25	1	108	Saga Garlic Jr. - Episodio 108	1991-09-18	Filler	\N	\N	\N	\N	\N
1780	25	1	109	Saga Garlic Jr. - Episodio 109	1991-09-25	Filler	\N	\N	\N	\N	\N
1781	25	1	110	Saga Garlic Jr. - Episodio 110	1991-10-02	Filler	\N	\N	\N	\N	\N
1782	25	1	111	Saga Garlic Jr. - Episodio 111	1991-10-09	Filler	\N	\N	\N	\N	\N
1783	25	1	112	Saga Garlic Jr. - Episodio 112	1991-10-16	Filler	\N	\N	\N	\N	\N
1784	25	1	113	Saga Garlic Jr. - Episodio 113	1991-10-23	Filler	\N	\N	\N	\N	\N
1785	25	1	114	Saga Garlic Jr. - Episodio 114	1991-10-30	Filler	\N	\N	\N	\N	\N
1786	25	1	115	Saga Garlic Jr. - Episodio 115	1991-11-06	Filler	\N	\N	\N	\N	\N
1787	25	1	116	Saga Garlic Jr. - Episodio 116	1991-11-13	Filler	\N	\N	\N	\N	\N
1788	25	1	117	Saga Garlic Jr. - Episodio 117	1991-11-20	Filler	\N	\N	\N	\N	\N
1789	26	1	118	Saga Androides e Cell - Episodio 118	1991-11-27	Canonico	\N	\N	\N	\N	\N
1790	26	1	119	Saga Androides e Cell - Episodio 119	1991-12-04	Filler	\N	\N	\N	\N	\N
1791	26	1	120	Saga Androides e Cell - Episodio 120	1991-12-11	Canonico	\N	\N	\N	\N	\N
1792	26	1	121	Saga Androides e Cell - Episodio 121	1991-12-18	Canonico	\N	\N	\N	\N	\N
1793	26	1	122	Saga Androides e Cell - Episodio 122	1991-12-25	Canonico	\N	\N	\N	\N	\N
1794	26	1	123	Saga Androides e Cell - Episodio 123	1992-01-01	Canonico	\N	\N	\N	\N	\N
1795	26	1	124	Saga Androides e Cell - Episodio 124	1992-01-08	Canonico	\N	\N	\N	\N	\N
1796	26	1	125	Saga Androides e Cell - Episodio 125	1992-01-15	Canonico	\N	\N	\N	\N	\N
1797	26	1	126	Saga Androides e Cell - Episodio 126	1992-01-22	Canonico	\N	\N	\N	\N	\N
1798	26	1	127	Saga Androides e Cell - Episodio 127	1992-01-29	Canonico	\N	\N	\N	\N	\N
1799	26	1	128	Saga Androides e Cell - Episodio 128	1992-02-05	Canonico	\N	\N	\N	\N	\N
1800	26	1	129	Saga Androides e Cell - Episodio 129	1992-02-12	Canonico	\N	\N	\N	\N	\N
1801	26	1	130	Saga Androides e Cell - Episodio 130	1992-02-19	Filler	\N	\N	\N	\N	\N
1802	26	1	131	Saga Androides e Cell - Episodio 131	1992-02-26	Filler	\N	\N	\N	\N	\N
1803	26	1	132	Saga Androides e Cell - Episodio 132	1992-03-04	Filler	\N	\N	\N	\N	\N
1804	26	1	133	Saga Androides e Cell - Episodio 133	1992-03-11	Canonico	\N	\N	\N	\N	\N
1805	26	1	134	Saga Androides e Cell - Episodio 134	1992-03-18	Canonico	\N	\N	\N	\N	\N
1806	26	1	135	Saga Androides e Cell - Episodio 135	1992-03-25	Canonico	\N	\N	\N	\N	\N
1807	26	1	136	Saga Androides e Cell - Episodio 136	1992-04-01	Canonico	\N	\N	\N	\N	\N
1808	26	1	137	Saga Androides e Cell - Episodio 137	1992-04-08	Canonico	\N	\N	\N	\N	\N
1809	26	1	138	Saga Androides e Cell - Episodio 138	1992-04-15	Filler	\N	\N	\N	\N	\N
1810	26	1	139	Saga Androides e Cell - Episodio 139	1992-04-22	Canonico	\N	\N	\N	\N	\N
1811	26	1	140	Saga Androides e Cell - Episodio 140	1992-04-29	Canonico	\N	\N	\N	\N	\N
1812	26	1	141	Saga Androides e Cell - Episodio 141	1992-05-06	Canonico	\N	\N	\N	\N	\N
1813	26	1	142	Saga Androides e Cell - Episodio 142	1992-05-13	Canonico	\N	\N	\N	\N	\N
1814	26	1	143	Saga Androides e Cell - Episodio 143	1992-05-20	Canonico	\N	\N	\N	\N	\N
1815	26	1	144	Saga Androides e Cell - Episodio 144	1992-05-27	Canonico	\N	\N	\N	\N	\N
1816	26	1	145	Saga Androides e Cell - Episodio 145	1992-06-03	Canonico	\N	\N	\N	\N	\N
1817	26	1	146	Saga Androides e Cell - Episodio 146	1992-06-10	Canonico	\N	\N	\N	\N	\N
1818	26	1	147	Saga Androides e Cell - Episodio 147	1992-06-17	Canonico	\N	\N	\N	\N	\N
1819	26	1	148	Saga Androides e Cell - Episodio 148	1992-06-24	Canonico	\N	\N	\N	\N	\N
1820	26	1	149	Saga Androides e Cell - Episodio 149	1992-07-01	Canonico	\N	\N	\N	\N	\N
1821	26	1	150	Saga Androides e Cell - Episodio 150	1992-07-08	Canonico	\N	\N	\N	\N	\N
1822	26	1	151	Saga Androides e Cell - Episodio 151	1992-07-15	Canonico	\N	\N	\N	\N	\N
1823	26	1	152	Saga Androides e Cell - Episodio 152	1992-07-22	Canonico	\N	\N	\N	\N	\N
1824	26	1	153	Saga Androides e Cell - Episodio 153	1992-07-29	Canonico	\N	\N	\N	\N	\N
1825	26	1	154	Saga Androides e Cell - Episodio 154	1992-08-05	Canonico	\N	\N	\N	\N	\N
1826	26	1	155	Saga Androides e Cell - Episodio 155	1992-08-12	Canonico	\N	\N	\N	\N	\N
1827	26	1	156	Saga Androides e Cell - Episodio 156	1992-08-19	Canonico	\N	\N	\N	\N	\N
1828	26	1	157	Saga Androides e Cell - Episodio 157	1992-08-26	Canonico	\N	\N	\N	\N	\N
1829	26	1	158	Saga Androides e Cell - Episodio 158	1992-09-02	Filler	\N	\N	\N	\N	\N
1830	26	1	159	Saga Androides e Cell - Episodio 159	1992-09-09	Canonico	\N	\N	\N	\N	\N
1831	26	1	160	Saga Androides e Cell - Episodio 160	1992-09-16	Canonico	\N	\N	\N	\N	\N
1832	26	1	161	Saga Androides e Cell - Episodio 161	1992-09-23	Canonico	\N	\N	\N	\N	\N
1833	26	1	162	Saga Androides e Cell - Episodio 162	1992-09-30	Canonico	\N	\N	\N	\N	\N
1834	26	1	163	Saga Androides e Cell - Episodio 163	1992-10-07	Canonico	\N	\N	\N	\N	\N
1835	26	1	164	Saga Androides e Cell - Episodio 164	1992-10-14	Canonico	\N	\N	\N	\N	\N
1836	26	1	165	Saga Androides e Cell - Episodio 165	1992-10-21	Canonico	\N	\N	\N	\N	\N
1837	26	1	166	Saga Androides e Cell - Episodio 166	1992-10-28	Canonico	\N	\N	\N	\N	\N
1838	26	1	167	Saga Androides e Cell - Episodio 167	1992-11-04	Canonico	\N	\N	\N	\N	\N
1839	26	1	168	Saga Androides e Cell - Episodio 168	1992-11-11	Canonico	\N	\N	\N	\N	\N
1840	26	1	169	Saga Androides e Cell - Episodio 169	1992-11-18	Canonico	\N	\N	\N	\N	\N
1841	26	1	170	Saga Androides e Cell - Episodio 170	1992-11-25	Canonico	\N	\N	\N	\N	\N
1842	26	1	171	Saga Androides e Cell - Episodio 171	1992-12-02	Canonico	\N	\N	\N	\N	\N
1843	26	1	172	Saga Androides e Cell - Episodio 172	1992-12-09	Canonico	\N	\N	\N	\N	\N
1844	26	1	173	Saga Androides e Cell - Episodio 173	1992-12-16	Canonico	\N	\N	\N	\N	\N
1845	26	1	174	Saga Androides e Cell - Episodio 174	1992-12-23	Canonico	\N	\N	\N	\N	\N
1846	26	1	175	Saga Androides e Cell - Episodio 175	1992-12-30	Canonico	\N	\N	\N	\N	\N
1847	26	1	176	Saga Androides e Cell - Episodio 176	1993-01-06	Filler	\N	\N	\N	\N	\N
1848	26	1	177	Saga Androides e Cell - Episodio 177	1993-01-13	Filler	\N	\N	\N	\N	\N
1849	26	1	178	Saga Androides e Cell - Episodio 178	1993-01-20	Canonico	\N	\N	\N	\N	\N
1850	26	1	179	Saga Androides e Cell - Episodio 179	1993-01-27	Canonico	\N	\N	\N	\N	\N
1851	26	1	180	Saga Androides e Cell - Episodio 180	1993-02-03	Canonico	\N	\N	\N	\N	\N
1852	26	1	181	Saga Androides e Cell - Episodio 181	1993-02-10	Canonico	\N	\N	\N	\N	\N
1853	26	1	182	Saga Androides e Cell - Episodio 182	1993-02-17	Canonico	\N	\N	\N	\N	\N
1854	26	1	183	Saga Androides e Cell - Episodio 183	1993-02-24	Canonico	\N	\N	\N	\N	\N
1855	26	1	184	Saga Androides e Cell - Episodio 184	1993-03-03	Canonico	\N	\N	\N	\N	\N
1856	26	1	185	Saga Androides e Cell - Episodio 185	1993-03-10	Canonico	\N	\N	\N	\N	\N
1857	26	1	186	Saga Androides e Cell - Episodio 186	1993-03-17	Filler	\N	\N	\N	\N	\N
1858	26	1	187	Saga Androides e Cell - Episodio 187	1993-03-24	Canonico	\N	\N	\N	\N	\N
1859	26	1	188	Saga Androides e Cell - Episodio 188	1993-03-31	Canonico	\N	\N	\N	\N	\N
1860	26	1	189	Saga Androides e Cell - Episodio 189	1993-04-07	Canonico	\N	\N	\N	\N	\N
1861	26	1	190	Saga Androides e Cell - Episodio 190	1993-04-14	Canonico	\N	\N	\N	\N	\N
1862	26	1	191	Saga Androides e Cell - Episodio 191	1993-04-21	Canonico	\N	\N	\N	\N	\N
1863	26	1	192	Saga Androides e Cell - Episodio 192	1993-04-28	Canonico	\N	\N	\N	\N	\N
1864	26	1	193	Saga Androides e Cell - Episodio 193	1993-05-05	Canonico	\N	\N	\N	\N	\N
1865	26	1	194	Saga Androides e Cell - Episodio 194	1993-05-12	Canonico	\N	\N	\N	\N	\N
1866	27	1	195	Saga Majin Boo - Episodio 195	1993-07-28	Canonico	\N	\N	\N	\N	\N
1867	27	1	196	Saga Majin Boo - Episodio 196	1993-08-04	Canonico	\N	\N	\N	\N	\N
1868	27	1	197	Saga Majin Boo - Episodio 197	1993-08-11	Canonico	\N	\N	\N	\N	\N
1869	27	1	198	Saga Majin Boo - Episodio 198	1993-08-18	Canonico	\N	\N	\N	\N	\N
1870	27	1	199	Saga Majin Boo - Episodio 199	1993-08-25	Canonico	\N	\N	\N	\N	\N
1871	27	1	200	Saga Majin Boo - Episodio 200	1993-09-01	Canonico	\N	\N	\N	\N	\N
1872	27	1	201	Saga Majin Boo - Episodio 201	1993-09-08	Canonico	\N	\N	\N	\N	\N
1873	27	1	202	Saga Majin Boo - Episodio 202	1993-09-15	Canonico	\N	\N	\N	\N	\N
1874	27	1	203	Saga Majin Boo - Episodio 203	1993-09-22	Canonico	\N	\N	\N	\N	\N
1875	27	1	204	Saga Majin Boo - Episodio 204	1993-09-29	Canonico	\N	\N	\N	\N	\N
1876	27	1	205	Saga Majin Boo - Episodio 205	1993-10-06	Canonico	\N	\N	\N	\N	\N
1877	27	1	206	Saga Majin Boo - Episodio 206	1993-10-13	Canonico	\N	\N	\N	\N	\N
1878	27	1	207	Saga Majin Boo - Episodio 207	1993-10-20	Canonico	\N	\N	\N	\N	\N
1879	27	1	208	Saga Majin Boo - Episodio 208	1993-10-27	Canonico	\N	\N	\N	\N	\N
1880	27	1	209	Saga Majin Boo - Episodio 209	1993-11-03	Canonico	\N	\N	\N	\N	\N
1881	27	1	210	Saga Majin Boo - Episodio 210	1993-11-10	Canonico	\N	\N	\N	\N	\N
1882	27	1	211	Saga Majin Boo - Episodio 211	1993-11-17	Canonico	\N	\N	\N	\N	\N
1883	27	1	212	Saga Majin Boo - Episodio 212	1993-11-24	Canonico	\N	\N	\N	\N	\N
1884	27	1	213	Saga Majin Boo - Episodio 213	1993-12-01	Canonico	\N	\N	\N	\N	\N
1885	27	1	214	Saga Majin Boo - Episodio 214	1993-12-08	Canonico	\N	\N	\N	\N	\N
1886	27	1	215	Saga Majin Boo - Episodio 215	1993-12-15	Canonico	\N	\N	\N	\N	\N
1887	27	1	216	Saga Majin Boo - Episodio 216	1993-12-22	Canonico	\N	\N	\N	\N	\N
1888	27	1	217	Saga Majin Boo - Episodio 217	1993-12-29	Canonico	\N	\N	\N	\N	\N
1889	27	1	218	Saga Majin Boo - Episodio 218	1994-01-05	Canonico	\N	\N	\N	\N	\N
1890	27	1	219	Saga Majin Boo - Episodio 219	1994-01-12	Canonico	\N	\N	\N	\N	\N
1891	27	1	220	Saga Majin Boo - Episodio 220	1994-01-19	Canonico	\N	\N	\N	\N	\N
1892	27	1	221	Saga Majin Boo - Episodio 221	1994-01-26	Canonico	\N	\N	\N	\N	\N
1893	27	1	222	Saga Majin Boo - Episodio 222	1994-02-02	Canonico	\N	\N	\N	\N	\N
1894	27	1	223	Saga Majin Boo - Episodio 223	1994-02-09	Canonico	\N	\N	\N	\N	\N
1895	27	1	224	Saga Majin Boo - Episodio 224	1994-02-16	Canonico	\N	\N	\N	\N	\N
1896	27	1	225	Saga Majin Boo - Episodio 225	1994-02-23	Canonico	\N	\N	\N	\N	\N
1897	27	1	226	Saga Majin Boo - Episodio 226	1994-03-02	Canonico	\N	\N	\N	\N	\N
1898	27	1	227	Saga Majin Boo - Episodio 227	1994-03-09	Canonico	\N	\N	\N	\N	\N
1899	27	1	228	Saga Majin Boo - Episodio 228	1994-03-16	Canonico	\N	\N	\N	\N	\N
1900	27	1	229	Saga Majin Boo - Episodio 229	1994-03-23	Canonico	\N	\N	\N	\N	\N
1901	27	1	230	Saga Majin Boo - Episodio 230	1994-03-30	Canonico	\N	\N	\N	\N	\N
1902	27	1	231	Saga Majin Boo - Episodio 231	1994-04-06	Canonico	\N	\N	\N	\N	\N
1903	27	1	232	Saga Majin Boo - Episodio 232	1994-04-13	Canonico	\N	\N	\N	\N	\N
1904	27	1	233	Saga Majin Boo - Episodio 233	1994-04-20	Canonico	\N	\N	\N	\N	\N
1905	27	1	234	Saga Majin Boo - Episodio 234	1994-04-27	Canonico	\N	\N	\N	\N	\N
1906	27	1	235	Saga Majin Boo - Episodio 235	1994-05-04	Canonico	\N	\N	\N	\N	\N
1907	27	1	236	Saga Majin Boo - Episodio 236	1994-05-11	Canonico	\N	\N	\N	\N	\N
1908	27	1	237	Saga Majin Boo - Episodio 237	1994-05-18	Canonico	\N	\N	\N	\N	\N
1909	27	1	238	Saga Majin Boo - Episodio 238	1994-05-25	Canonico	\N	\N	\N	\N	\N
1910	27	1	239	Saga Majin Boo - Episodio 239	1994-06-01	Canonico	\N	\N	\N	\N	\N
1911	27	1	240	Saga Majin Boo - Episodio 240	1994-06-08	Canonico	\N	\N	\N	\N	\N
1912	27	1	241	Saga Majin Boo - Episodio 241	1994-06-15	Canonico	\N	\N	\N	\N	\N
1913	27	1	242	Saga Majin Boo - Episodio 242	1994-06-22	Canonico	\N	\N	\N	\N	\N
1914	27	1	243	Saga Majin Boo - Episodio 243	1994-06-29	Canonico	\N	\N	\N	\N	\N
1915	27	1	244	Saga Majin Boo - Episodio 244	1994-07-06	Canonico	\N	\N	\N	\N	\N
1916	27	1	245	Saga Majin Boo - Episodio 245	1994-07-13	Canonico	\N	\N	\N	\N	\N
1917	27	1	246	Saga Majin Boo - Episodio 246	1994-07-20	Canonico	\N	\N	\N	\N	\N
1918	27	1	247	Saga Majin Boo - Episodio 247	1994-07-27	Canonico	\N	\N	\N	\N	\N
1919	27	1	248	Saga Majin Boo - Episodio 248	1994-08-03	Canonico	\N	\N	\N	\N	\N
1920	27	1	249	Saga Majin Boo - Episodio 249	1994-08-10	Canonico	\N	\N	\N	\N	\N
1921	27	1	250	Saga Majin Boo - Episodio 250	1994-08-17	Canonico	\N	\N	\N	\N	\N
1922	27	1	251	Saga Majin Boo - Episodio 251	1994-08-24	Canonico	\N	\N	\N	\N	\N
1923	27	1	252	Saga Majin Boo - Episodio 252	1994-08-31	Canonico	\N	\N	\N	\N	\N
1924	27	1	253	Saga Majin Boo - Episodio 253	1994-09-07	Canonico	\N	\N	\N	\N	\N
1925	27	1	254	Saga Majin Boo - Episodio 254	1994-09-14	Canonico	\N	\N	\N	\N	\N
1926	27	1	255	Saga Majin Boo - Episodio 255	1994-09-21	Canonico	\N	\N	\N	\N	\N
1927	27	1	256	Saga Majin Boo - Episodio 256	1994-09-28	Canonico	\N	\N	\N	\N	\N
1928	27	1	257	Saga Majin Boo - Episodio 257	1994-10-05	Canonico	\N	\N	\N	\N	\N
1929	27	1	258	Saga Majin Boo - Episodio 258	1994-10-12	Canonico	\N	\N	\N	\N	\N
1930	27	1	259	Saga Majin Boo - Episodio 259	1994-10-19	Canonico	\N	\N	\N	\N	\N
1931	27	1	260	Saga Majin Boo - Episodio 260	1994-10-26	Canonico	\N	\N	\N	\N	\N
1932	27	1	261	Saga Majin Boo - Episodio 261	1994-11-02	Canonico	\N	\N	\N	\N	\N
1933	27	1	262	Saga Majin Boo - Episodio 262	1994-11-09	Canonico	\N	\N	\N	\N	\N
1934	27	1	263	Saga Majin Boo - Episodio 263	1994-11-16	Canonico	\N	\N	\N	\N	\N
1935	27	1	264	Saga Majin Boo - Episodio 264	1994-11-23	Canonico	\N	\N	\N	\N	\N
1936	27	1	265	Saga Majin Boo - Episodio 265	1994-11-30	Canonico	\N	\N	\N	\N	\N
1937	27	1	266	Saga Majin Boo - Episodio 266	1994-12-07	Canonico	\N	\N	\N	\N	\N
1938	27	1	267	Saga Majin Boo - Episodio 267	1994-12-14	Canonico	\N	\N	\N	\N	\N
1939	27	1	268	Saga Majin Boo - Episodio 268	1994-12-21	Canonico	\N	\N	\N	\N	\N
1940	27	1	269	Saga Majin Boo - Episodio 269	1994-12-28	Canonico	\N	\N	\N	\N	\N
1941	27	1	270	Saga Majin Boo - Episodio 270	1995-01-04	Canonico	\N	\N	\N	\N	\N
1942	27	1	271	Saga Majin Boo - Episodio 271	1995-01-11	Canonico	\N	\N	\N	\N	\N
1943	27	1	272	Saga Majin Boo - Episodio 272	1995-01-18	Canonico	\N	\N	\N	\N	\N
1944	27	1	273	Saga Majin Boo - Episodio 273	1995-01-25	Canonico	\N	\N	\N	\N	\N
1945	27	1	274	Saga Majin Boo - Episodio 274	1995-02-01	Canonico	\N	\N	\N	\N	\N
1946	27	1	275	Saga Majin Boo - Episodio 275	1995-02-08	Canonico	\N	\N	\N	\N	\N
1947	27	1	276	Saga Majin Boo - Episodio 276	1995-02-15	Canonico	\N	\N	\N	\N	\N
1948	27	1	277	Saga Majin Boo - Episodio 277	1995-02-22	Canonico	\N	\N	\N	\N	\N
1949	27	1	278	Saga Majin Boo - Episodio 278	1995-03-01	Canonico	\N	\N	\N	\N	\N
1950	27	1	279	Saga Majin Boo - Episodio 279	1995-03-08	Canonico	\N	\N	\N	\N	\N
1951	27	1	280	Saga Majin Boo - Episodio 280	1995-03-15	Canonico	\N	\N	\N	\N	\N
1952	27	1	281	Saga Majin Boo - Episodio 281	1995-03-22	Canonico	\N	\N	\N	\N	\N
1953	27	1	282	Saga Majin Boo - Episodio 282	1995-03-29	Canonico	\N	\N	\N	\N	\N
1954	27	1	283	Saga Majin Boo - Episodio 283	1995-04-05	Filler	\N	\N	\N	\N	\N
1955	27	1	284	Saga Majin Boo - Episodio 284	1995-04-12	Canonico	\N	\N	\N	\N	\N
1956	27	1	285	Saga Majin Boo - Episodio 285	1995-04-19	Canonico	\N	\N	\N	\N	\N
1957	27	1	286	Saga Majin Boo - Episodio 286	1995-04-26	Canonico	\N	\N	\N	\N	\N
1958	27	1	287	Saga Majin Boo - Episodio 287	1995-05-03	Canonico	\N	\N	\N	\N	\N
1959	27	1	288	Saga Majin Boo - Episodio 288	1995-05-10	Canonico	\N	\N	\N	\N	\N
1960	27	1	289	Saga Majin Boo - Episodio 289	1995-05-17	Canonico	\N	\N	\N	\N	\N
1961	27	1	290	Saga Majin Boo - Episodio 290	1995-05-24	Canonico	\N	\N	\N	\N	\N
1962	27	1	291	Saga Majin Boo - Episodio 291	1995-05-31	Canonico	\N	\N	\N	\N	\N
1963	28	3	1	Exame Hunter - Episodio 1	2011-10-02	Canonico	\N	\N	\N	\N	\N
1964	28	3	2	Exame Hunter - Episodio 2	2011-10-09	Canonico	\N	\N	\N	\N	\N
1965	28	3	3	Exame Hunter - Episodio 3	2011-10-16	Canonico	\N	\N	\N	\N	\N
1966	28	3	4	Exame Hunter - Episodio 4	2011-10-23	Canonico	\N	\N	\N	\N	\N
1967	28	3	5	Exame Hunter - Episodio 5	2011-10-30	Canonico	\N	\N	\N	\N	\N
1968	28	3	6	Exame Hunter - Episodio 6	2011-11-06	Canonico	\N	\N	\N	\N	\N
1969	28	3	7	Exame Hunter - Episodio 7	2011-11-13	Canonico	\N	\N	\N	\N	\N
1970	28	3	8	Exame Hunter - Episodio 8	2011-11-20	Canonico	\N	\N	\N	\N	\N
1971	28	3	9	Exame Hunter - Episodio 9	2011-11-27	Canonico	\N	\N	\N	\N	\N
1972	28	3	10	Exame Hunter - Episodio 10	2011-12-04	Canonico	\N	\N	\N	\N	\N
1973	28	3	11	Exame Hunter - Episodio 11	2011-12-11	Canonico	\N	\N	\N	\N	\N
1974	28	3	12	Exame Hunter - Episodio 12	2011-12-18	Canonico	\N	\N	\N	\N	\N
1975	28	3	13	Exame Hunter - Episodio 13	2011-12-25	Canonico	\N	\N	\N	\N	\N
1976	28	3	14	Exame Hunter - Episodio 14	2012-01-01	Canonico	\N	\N	\N	\N	\N
1977	28	3	15	Exame Hunter - Episodio 15	2012-01-08	Canonico	\N	\N	\N	\N	\N
1978	28	3	16	Exame Hunter - Episodio 16	2012-01-15	Canonico	\N	\N	\N	\N	\N
1979	28	3	17	Exame Hunter - Episodio 17	2012-01-22	Canonico	\N	\N	\N	\N	\N
1980	28	3	18	Exame Hunter - Episodio 18	2012-01-29	Canonico	\N	\N	\N	\N	\N
1981	28	3	19	Exame Hunter - Episodio 19	2012-02-05	Canonico	\N	\N	\N	\N	\N
1982	28	3	20	Exame Hunter - Episodio 20	2012-02-12	Canonico	\N	\N	\N	\N	\N
1983	28	3	21	Exame Hunter - Episodio 21	2012-02-19	Canonico	\N	\N	\N	\N	\N
1984	28	3	22	Exame Hunter - Episodio 22	2012-02-26	Canonico	\N	\N	\N	\N	\N
1985	28	3	23	Exame Hunter - Episodio 23	2012-03-04	Canonico	\N	\N	\N	\N	\N
1986	28	3	24	Exame Hunter - Episodio 24	2012-03-11	Canonico	\N	\N	\N	\N	\N
1987	28	3	25	Exame Hunter - Episodio 25	2012-03-18	Canonico	\N	\N	\N	\N	\N
1988	28	3	26	Exame Hunter - Episodio 26	2012-03-25	Canonico	\N	\N	\N	\N	\N
1989	29	3	27	Torre Celestial - Episodio 27	2012-04-15	Canonico	\N	\N	\N	\N	\N
1990	29	3	28	Torre Celestial - Episodio 28	2012-04-22	Canonico	\N	\N	\N	\N	\N
1991	29	3	29	Torre Celestial - Episodio 29	2012-04-29	Canonico	\N	\N	\N	\N	\N
1992	29	3	30	Torre Celestial - Episodio 30	2012-05-06	Canonico	\N	\N	\N	\N	\N
1993	29	3	31	Torre Celestial - Episodio 31	2012-05-13	Canonico	\N	\N	\N	\N	\N
1994	29	3	32	Torre Celestial - Episodio 32	2012-05-20	Canonico	\N	\N	\N	\N	\N
1995	29	3	33	Torre Celestial - Episodio 33	2012-05-27	Canonico	\N	\N	\N	\N	\N
1996	29	3	34	Torre Celestial - Episodio 34	2012-06-03	Canonico	\N	\N	\N	\N	\N
1997	29	3	35	Torre Celestial - Episodio 35	2012-06-10	Canonico	\N	\N	\N	\N	\N
1998	29	3	36	Torre Celestial - Episodio 36	2012-06-17	Canonico	\N	\N	\N	\N	\N
1999	30	3	37	Yorknew City - Episodio 37	2012-06-24	Canonico	\N	\N	\N	\N	\N
2000	30	3	38	Yorknew City - Episodio 38	2012-07-01	Canonico	\N	\N	\N	\N	\N
2001	30	3	39	Yorknew City - Episodio 39	2012-07-08	Canonico	\N	\N	\N	\N	\N
2002	30	3	40	Yorknew City - Episodio 40	2012-07-15	Canonico	\N	\N	\N	\N	\N
2003	30	3	41	Yorknew City - Episodio 41	2012-07-22	Canonico	\N	\N	\N	\N	\N
2004	30	3	42	Yorknew City - Episodio 42	2012-07-29	Canonico	\N	\N	\N	\N	\N
2005	30	3	43	Yorknew City - Episodio 43	2012-08-05	Canonico	\N	\N	\N	\N	\N
2006	30	3	44	Yorknew City - Episodio 44	2012-08-12	Canonico	\N	\N	\N	\N	\N
2007	30	3	45	Yorknew City - Episodio 45	2012-08-19	Canonico	\N	\N	\N	\N	\N
2008	30	3	46	Yorknew City - Episodio 46	2012-08-26	Canonico	\N	\N	\N	\N	\N
2009	30	3	47	Yorknew City - Episodio 47	2012-09-02	Canonico	\N	\N	\N	\N	\N
2010	30	3	48	Yorknew City - Episodio 48	2012-09-09	Canonico	\N	\N	\N	\N	\N
2011	30	3	49	Yorknew City - Episodio 49	2012-09-16	Canonico	\N	\N	\N	\N	\N
2012	30	3	50	Yorknew City - Episodio 50	2012-09-23	Canonico	\N	\N	\N	\N	\N
2013	30	3	51	Yorknew City - Episodio 51	2012-09-30	Canonico	\N	\N	\N	\N	\N
2014	30	3	52	Yorknew City - Episodio 52	2012-10-07	Canonico	\N	\N	\N	\N	\N
2015	30	3	53	Yorknew City - Episodio 53	2012-10-14	Canonico	\N	\N	\N	\N	\N
2016	30	3	54	Yorknew City - Episodio 54	2012-10-21	Canonico	\N	\N	\N	\N	\N
2017	30	3	55	Yorknew City - Episodio 55	2012-10-28	Canonico	\N	\N	\N	\N	\N
2018	30	3	56	Yorknew City - Episodio 56	2012-11-04	Canonico	\N	\N	\N	\N	\N
2019	30	3	57	Yorknew City - Episodio 57	2012-11-11	Canonico	\N	\N	\N	\N	\N
2020	30	3	58	Yorknew City - Episodio 58	2012-11-18	Canonico	\N	\N	\N	\N	\N
2021	31	3	59	Greed Island - Episodio 59	2012-12-09	Canonico	\N	\N	\N	\N	\N
2022	31	3	60	Greed Island - Episodio 60	2012-12-16	Canonico	\N	\N	\N	\N	\N
2023	31	3	61	Greed Island - Episodio 61	2012-12-23	Canonico	\N	\N	\N	\N	\N
2024	31	3	62	Greed Island - Episodio 62	2012-12-30	Canonico	\N	\N	\N	\N	\N
2025	31	3	63	Greed Island - Episodio 63	2013-01-06	Canonico	\N	\N	\N	\N	\N
2026	31	3	64	Greed Island - Episodio 64	2013-01-13	Canonico	\N	\N	\N	\N	\N
2027	31	3	65	Greed Island - Episodio 65	2013-01-20	Canonico	\N	\N	\N	\N	\N
2028	31	3	66	Greed Island - Episodio 66	2013-01-27	Canonico	\N	\N	\N	\N	\N
2029	31	3	67	Greed Island - Episodio 67	2013-02-03	Canonico	\N	\N	\N	\N	\N
2030	31	3	68	Greed Island - Episodio 68	2013-02-10	Canonico	\N	\N	\N	\N	\N
2031	31	3	69	Greed Island - Episodio 69	2013-02-17	Canonico	\N	\N	\N	\N	\N
2032	31	3	70	Greed Island - Episodio 70	2013-02-24	Canonico	\N	\N	\N	\N	\N
2033	31	3	71	Greed Island - Episodio 71	2013-03-03	Canonico	\N	\N	\N	\N	\N
2034	31	3	72	Greed Island - Episodio 72	2013-03-10	Canonico	\N	\N	\N	\N	\N
2035	31	3	73	Greed Island - Episodio 73	2013-03-17	Canonico	\N	\N	\N	\N	\N
2036	31	3	74	Greed Island - Episodio 74	2013-03-24	Canonico	\N	\N	\N	\N	\N
2037	31	3	75	Greed Island - Episodio 75	2013-03-31	Canonico	\N	\N	\N	\N	\N
2038	32	3	76	Formigas Quimera - Episodio 76	2013-04-21	Canonico	\N	\N	\N	\N	\N
2039	32	3	77	Formigas Quimera - Episodio 77	2013-04-28	Canonico	\N	\N	\N	\N	\N
2040	32	3	78	Formigas Quimera - Episodio 78	2013-05-05	Canonico	\N	\N	\N	\N	\N
2041	32	3	79	Formigas Quimera - Episodio 79	2013-05-12	Canonico	\N	\N	\N	\N	\N
2042	32	3	80	Formigas Quimera - Episodio 80	2013-05-19	Canonico	\N	\N	\N	\N	\N
2043	32	3	81	Formigas Quimera - Episodio 81	2013-05-26	Canonico	\N	\N	\N	\N	\N
2044	32	3	82	Formigas Quimera - Episodio 82	2013-06-02	Canonico	\N	\N	\N	\N	\N
2045	32	3	83	Formigas Quimera - Episodio 83	2013-06-09	Canonico	\N	\N	\N	\N	\N
2046	32	3	84	Formigas Quimera - Episodio 84	2013-06-16	Canonico	\N	\N	\N	\N	\N
2047	32	3	85	Formigas Quimera - Episodio 85	2013-06-23	Canonico	\N	\N	\N	\N	\N
2048	32	3	86	Formigas Quimera - Episodio 86	2013-06-30	Canonico	\N	\N	\N	\N	\N
2049	32	3	87	Formigas Quimera - Episodio 87	2013-07-07	Canonico	\N	\N	\N	\N	\N
2050	32	3	88	Formigas Quimera - Episodio 88	2013-07-14	Canonico	\N	\N	\N	\N	\N
2051	32	3	89	Formigas Quimera - Episodio 89	2013-07-21	Canonico	\N	\N	\N	\N	\N
2052	32	3	90	Formigas Quimera - Episodio 90	2013-07-28	Canonico	\N	\N	\N	\N	\N
2053	32	3	91	Formigas Quimera - Episodio 91	2013-08-04	Canonico	\N	\N	\N	\N	\N
2054	32	3	92	Formigas Quimera - Episodio 92	2013-08-11	Canonico	\N	\N	\N	\N	\N
2055	32	3	93	Formigas Quimera - Episodio 93	2013-08-18	Canonico	\N	\N	\N	\N	\N
2056	32	3	94	Formigas Quimera - Episodio 94	2013-08-25	Canonico	\N	\N	\N	\N	\N
2057	32	3	95	Formigas Quimera - Episodio 95	2013-09-01	Canonico	\N	\N	\N	\N	\N
2058	32	3	96	Formigas Quimera - Episodio 96	2013-09-08	Canonico	\N	\N	\N	\N	\N
2059	32	3	97	Formigas Quimera - Episodio 97	2013-09-15	Canonico	\N	\N	\N	\N	\N
2060	32	3	98	Formigas Quimera - Episodio 98	2013-09-22	Canonico	\N	\N	\N	\N	\N
2061	32	3	99	Formigas Quimera - Episodio 99	2013-09-29	Canonico	\N	\N	\N	\N	\N
2062	32	3	100	Formigas Quimera - Episodio 100	2013-10-06	Canonico	\N	\N	\N	\N	\N
2063	32	3	101	Formigas Quimera - Episodio 101	2013-10-13	Canonico	\N	\N	\N	\N	\N
2064	32	3	102	Formigas Quimera - Episodio 102	2013-10-20	Canonico	\N	\N	\N	\N	\N
2065	32	3	103	Formigas Quimera - Episodio 103	2013-10-27	Canonico	\N	\N	\N	\N	\N
2066	32	3	104	Formigas Quimera - Episodio 104	2013-11-03	Canonico	\N	\N	\N	\N	\N
2067	32	3	105	Formigas Quimera - Episodio 105	2013-11-10	Canonico	\N	\N	\N	\N	\N
2068	32	3	106	Formigas Quimera - Episodio 106	2013-11-17	Canonico	\N	\N	\N	\N	\N
2069	32	3	107	Formigas Quimera - Episodio 107	2013-11-24	Canonico	\N	\N	\N	\N	\N
2070	32	3	108	Formigas Quimera - Episodio 108	2013-12-01	Canonico	\N	\N	\N	\N	\N
2071	32	3	109	Formigas Quimera - Episodio 109	2013-12-08	Canonico	\N	\N	\N	\N	\N
2072	32	3	110	Formigas Quimera - Episodio 110	2013-12-15	Canonico	\N	\N	\N	\N	\N
2073	32	3	111	Formigas Quimera - Episodio 111	2013-12-22	Canonico	\N	\N	\N	\N	\N
2074	32	3	112	Formigas Quimera - Episodio 112	2013-12-29	Canonico	\N	\N	\N	\N	\N
2075	32	3	113	Formigas Quimera - Episodio 113	2014-01-05	Canonico	\N	\N	\N	\N	\N
2076	32	3	114	Formigas Quimera - Episodio 114	2014-01-12	Canonico	\N	\N	\N	\N	\N
2077	32	3	115	Formigas Quimera - Episodio 115	2014-01-19	Canonico	\N	\N	\N	\N	\N
2078	32	3	116	Formigas Quimera - Episodio 116	2014-01-26	Canonico	\N	\N	\N	\N	\N
2079	32	3	117	Formigas Quimera - Episodio 117	2014-02-02	Canonico	\N	\N	\N	\N	\N
2080	32	3	118	Formigas Quimera - Episodio 118	2014-02-09	Canonico	\N	\N	\N	\N	\N
2081	32	3	119	Formigas Quimera - Episodio 119	2014-02-16	Canonico	\N	\N	\N	\N	\N
2082	32	3	120	Formigas Quimera - Episodio 120	2014-02-23	Canonico	\N	\N	\N	\N	\N
2083	32	3	121	Formigas Quimera - Episodio 121	2014-03-02	Canonico	\N	\N	\N	\N	\N
2084	32	3	122	Formigas Quimera - Episodio 122	2014-03-09	Canonico	\N	\N	\N	\N	\N
2085	32	3	123	Formigas Quimera - Episodio 123	2014-03-16	Canonico	\N	\N	\N	\N	\N
2086	32	3	124	Formigas Quimera - Episodio 124	2014-03-23	Canonico	\N	\N	\N	\N	\N
2087	32	3	125	Formigas Quimera - Episodio 125	2014-03-30	Canonico	\N	\N	\N	\N	\N
2088	32	3	126	Formigas Quimera - Episodio 126	2014-04-06	Canonico	\N	\N	\N	\N	\N
2089	32	3	127	Formigas Quimera - Episodio 127	2014-04-13	Canonico	\N	\N	\N	\N	\N
2090	32	3	128	Formigas Quimera - Episodio 128	2014-04-20	Canonico	\N	\N	\N	\N	\N
2091	32	3	129	Formigas Quimera - Episodio 129	2014-04-27	Canonico	\N	\N	\N	\N	\N
2092	32	3	130	Formigas Quimera - Episodio 130	2014-05-04	Canonico	\N	\N	\N	\N	\N
2093	32	3	131	Formigas Quimera - Episodio 131	2014-05-11	Canonico	\N	\N	\N	\N	\N
2094	32	3	132	Formigas Quimera - Episodio 132	2014-05-18	Canonico	\N	\N	\N	\N	\N
2095	32	3	133	Formigas Quimera - Episodio 133	2014-05-25	Canonico	\N	\N	\N	\N	\N
2096	32	3	134	Formigas Quimera - Episodio 134	2014-06-01	Canonico	\N	\N	\N	\N	\N
2097	32	3	135	Formigas Quimera - Episodio 135	2014-06-08	Canonico	\N	\N	\N	\N	\N
2098	32	3	136	Formigas Quimera - Episodio 136	2014-06-15	Canonico	\N	\N	\N	\N	\N
2099	33	3	137	Eleicao do Presidente - Episodio 137	2014-07-09	Canonico	\N	\N	\N	\N	\N
2100	33	3	138	Eleicao do Presidente - Episodio 138	2014-07-16	Canonico	\N	\N	\N	\N	\N
2101	33	3	139	Eleicao do Presidente - Episodio 139	2014-07-23	Canonico	\N	\N	\N	\N	\N
2102	33	3	140	Eleicao do Presidente - Episodio 140	2014-07-30	Canonico	\N	\N	\N	\N	\N
2103	33	3	141	Eleicao do Presidente - Episodio 141	2014-08-06	Canonico	\N	\N	\N	\N	\N
2104	33	3	142	Eleicao do Presidente - Episodio 142	2014-08-13	Canonico	\N	\N	\N	\N	\N
2105	33	3	143	Eleicao do Presidente - Episodio 143	2014-08-20	Canonico	\N	\N	\N	\N	\N
2106	33	3	144	Eleicao do Presidente - Episodio 144	2014-08-27	Canonico	\N	\N	\N	\N	\N
2107	33	3	145	Eleicao do Presidente - Episodio 145	2014-09-03	Canonico	\N	\N	\N	\N	\N
2108	33	3	146	Eleicao do Presidente - Episodio 146	2014-09-10	Canonico	\N	\N	\N	\N	\N
2109	33	3	147	Eleicao do Presidente - Episodio 147	2014-09-17	Canonico	\N	\N	\N	\N	\N
2110	33	3	148	Eleicao do Presidente - Episodio 148	2014-09-24	Canonico	\N	\N	\N	\N	\N
2111	34	4	1	Queda de Shiganshina e Trost - Episodio 1	2013-04-07	Canonico	\N	\N	\N	\N	\N
2112	34	4	2	Queda de Shiganshina e Trost - Episodio 2	2013-04-14	Canonico	\N	\N	\N	\N	\N
2113	34	4	3	Queda de Shiganshina e Trost - Episodio 3	2013-04-21	Canonico	\N	\N	\N	\N	\N
2114	34	4	4	Queda de Shiganshina e Trost - Episodio 4	2013-04-28	Canonico	\N	\N	\N	\N	\N
2115	34	4	5	Queda de Shiganshina e Trost - Episodio 5	2013-05-05	Canonico	\N	\N	\N	\N	\N
2116	34	4	6	Queda de Shiganshina e Trost - Episodio 6	2013-05-12	Canonico	\N	\N	\N	\N	\N
2117	34	4	7	Queda de Shiganshina e Trost - Episodio 7	2013-05-19	Canonico	\N	\N	\N	\N	\N
2118	34	4	8	Queda de Shiganshina e Trost - Episodio 8	2013-05-26	Canonico	\N	\N	\N	\N	\N
2119	34	4	9	Queda de Shiganshina e Trost - Episodio 9	2013-06-02	Canonico	\N	\N	\N	\N	\N
2120	34	4	10	Queda de Shiganshina e Trost - Episodio 10	2013-06-09	Canonico	\N	\N	\N	\N	\N
2121	34	4	11	Queda de Shiganshina e Trost - Episodio 11	2013-06-16	Canonico	\N	\N	\N	\N	\N
2122	34	4	12	Queda de Shiganshina e Trost - Episodio 12	2013-06-23	Canonico	\N	\N	\N	\N	\N
2123	34	4	13	Queda de Shiganshina e Trost - Episodio 13	2013-06-30	Canonico	\N	\N	\N	\N	\N
2124	35	4	14	Tita Femea - Episodio 14	2013-07-14	Canonico	\N	\N	\N	\N	\N
2125	35	4	15	Tita Femea - Episodio 15	2013-07-21	Canonico	\N	\N	\N	\N	\N
2126	35	4	16	Tita Femea - Episodio 16	2013-07-28	Canonico	\N	\N	\N	\N	\N
2127	35	4	17	Tita Femea - Episodio 17	2013-08-04	Canonico	\N	\N	\N	\N	\N
2128	35	4	18	Tita Femea - Episodio 18	2013-08-11	Canonico	\N	\N	\N	\N	\N
2129	35	4	19	Tita Femea - Episodio 19	2013-08-18	Canonico	\N	\N	\N	\N	\N
2130	35	4	20	Tita Femea - Episodio 20	2013-08-25	Canonico	\N	\N	\N	\N	\N
2131	35	4	21	Tita Femea - Episodio 21	2013-09-01	Canonico	\N	\N	\N	\N	\N
2132	35	4	22	Tita Femea - Episodio 22	2013-09-08	Canonico	\N	\N	\N	\N	\N
2133	35	4	23	Tita Femea - Episodio 23	2013-09-15	Canonico	\N	\N	\N	\N	\N
2134	35	4	24	Tita Femea - Episodio 24	2013-09-22	Canonico	\N	\N	\N	\N	\N
2135	35	4	25	Tita Femea - Episodio 25	2013-09-29	Canonico	\N	\N	\N	\N	\N
2136	36	4	26	Choque de Titas - Episodio 26	2017-04-01	Canonico	\N	\N	\N	\N	\N
2137	36	4	27	Choque de Titas - Episodio 27	2017-04-08	Canonico	\N	\N	\N	\N	\N
2138	36	4	28	Choque de Titas - Episodio 28	2017-04-15	Canonico	\N	\N	\N	\N	\N
2139	36	4	29	Choque de Titas - Episodio 29	2017-04-22	Canonico	\N	\N	\N	\N	\N
2140	36	4	30	Choque de Titas - Episodio 30	2017-04-29	Canonico	\N	\N	\N	\N	\N
2141	36	4	31	Choque de Titas - Episodio 31	2017-05-06	Canonico	\N	\N	\N	\N	\N
2142	36	4	32	Choque de Titas - Episodio 32	2017-05-13	Canonico	\N	\N	\N	\N	\N
2143	36	4	33	Choque de Titas - Episodio 33	2017-05-20	Canonico	\N	\N	\N	\N	\N
2144	36	4	34	Choque de Titas - Episodio 34	2017-05-27	Canonico	\N	\N	\N	\N	\N
2145	36	4	35	Choque de Titas - Episodio 35	2017-06-03	Canonico	\N	\N	\N	\N	\N
2146	36	4	36	Choque de Titas - Episodio 36	2017-06-10	Canonico	\N	\N	\N	\N	\N
2147	36	4	37	Choque de Titas - Episodio 37	2017-06-17	Canonico	\N	\N	\N	\N	\N
2148	37	4	38	Retorno a Shiganshina - Episodio 38	2018-07-23	Canonico	\N	\N	\N	\N	\N
2149	37	4	39	Retorno a Shiganshina - Episodio 39	2018-07-30	Canonico	\N	\N	\N	\N	\N
2150	37	4	40	Retorno a Shiganshina - Episodio 40	2018-08-06	Canonico	\N	\N	\N	\N	\N
2151	37	4	41	Retorno a Shiganshina - Episodio 41	2018-08-13	Canonico	\N	\N	\N	\N	\N
2152	37	4	42	Retorno a Shiganshina - Episodio 42	2018-08-20	Canonico	\N	\N	\N	\N	\N
2153	37	4	43	Retorno a Shiganshina - Episodio 43	2018-08-27	Canonico	\N	\N	\N	\N	\N
2154	37	4	44	Retorno a Shiganshina - Episodio 44	2018-09-03	Canonico	\N	\N	\N	\N	\N
2155	37	4	45	Retorno a Shiganshina - Episodio 45	2018-09-10	Canonico	\N	\N	\N	\N	\N
2156	37	4	46	Retorno a Shiganshina - Episodio 46	2018-09-17	Canonico	\N	\N	\N	\N	\N
2157	37	4	47	Retorno a Shiganshina - Episodio 47	2018-09-24	Canonico	\N	\N	\N	\N	\N
2158	37	4	48	Retorno a Shiganshina - Episodio 48	2018-10-01	Canonico	\N	\N	\N	\N	\N
2159	37	4	49	Retorno a Shiganshina - Episodio 49	2018-10-08	Canonico	\N	\N	\N	\N	\N
2160	37	4	50	Retorno a Shiganshina - Episodio 50	2018-10-15	Canonico	\N	\N	\N	\N	\N
2161	37	4	51	Retorno a Shiganshina - Episodio 51	2018-10-22	Canonico	\N	\N	\N	\N	\N
2162	37	4	52	Retorno a Shiganshina - Episodio 52	2018-10-29	Canonico	\N	\N	\N	\N	\N
2163	37	4	53	Retorno a Shiganshina - Episodio 53	2018-11-05	Canonico	\N	\N	\N	\N	\N
2164	37	4	54	Retorno a Shiganshina - Episodio 54	2018-11-12	Canonico	\N	\N	\N	\N	\N
2165	37	4	55	Retorno a Shiganshina - Episodio 55	2018-11-19	Canonico	\N	\N	\N	\N	\N
2166	37	4	56	Retorno a Shiganshina - Episodio 56	2018-11-26	Canonico	\N	\N	\N	\N	\N
2167	37	4	57	Retorno a Shiganshina - Episodio 57	2018-12-03	Canonico	\N	\N	\N	\N	\N
2168	37	4	58	Retorno a Shiganshina - Episodio 58	2018-12-10	Canonico	\N	\N	\N	\N	\N
2169	37	4	59	Retorno a Shiganshina - Episodio 59	2018-12-17	Canonico	\N	\N	\N	\N	\N
2170	38	4	60	Marley e Guerra pelo Paraiso - Episodio 60	2020-12-07	Canonico	\N	\N	\N	\N	\N
2171	38	4	61	Marley e Guerra pelo Paraiso - Episodio 61	2020-12-14	Canonico	\N	\N	\N	\N	\N
2172	38	4	62	Marley e Guerra pelo Paraiso - Episodio 62	2020-12-21	Canonico	\N	\N	\N	\N	\N
2173	38	4	63	Marley e Guerra pelo Paraiso - Episodio 63	2020-12-28	Canonico	\N	\N	\N	\N	\N
2174	38	4	64	Marley e Guerra pelo Paraiso - Episodio 64	2021-01-04	Canonico	\N	\N	\N	\N	\N
2175	38	4	65	Marley e Guerra pelo Paraiso - Episodio 65	2021-01-11	Canonico	\N	\N	\N	\N	\N
2176	38	4	66	Marley e Guerra pelo Paraiso - Episodio 66	2021-01-18	Canonico	\N	\N	\N	\N	\N
2177	38	4	67	Marley e Guerra pelo Paraiso - Episodio 67	2021-01-25	Canonico	\N	\N	\N	\N	\N
2178	38	4	68	Marley e Guerra pelo Paraiso - Episodio 68	2021-02-01	Canonico	\N	\N	\N	\N	\N
2179	38	4	69	Marley e Guerra pelo Paraiso - Episodio 69	2021-02-08	Canonico	\N	\N	\N	\N	\N
2180	38	4	70	Marley e Guerra pelo Paraiso - Episodio 70	2021-02-15	Canonico	\N	\N	\N	\N	\N
2181	38	4	71	Marley e Guerra pelo Paraiso - Episodio 71	2021-02-22	Canonico	\N	\N	\N	\N	\N
2182	38	4	72	Marley e Guerra pelo Paraiso - Episodio 72	2021-03-01	Canonico	\N	\N	\N	\N	\N
2183	38	4	73	Marley e Guerra pelo Paraiso - Episodio 73	2021-03-08	Canonico	\N	\N	\N	\N	\N
2184	38	4	74	Marley e Guerra pelo Paraiso - Episodio 74	2021-03-15	Canonico	\N	\N	\N	\N	\N
2185	38	4	75	Marley e Guerra pelo Paraiso - Episodio 75	2021-03-22	Canonico	\N	\N	\N	\N	\N
2186	38	4	76	Marley e Guerra pelo Paraiso - Episodio 76	2021-03-29	Canonico	\N	\N	\N	\N	\N
2187	38	4	77	Marley e Guerra pelo Paraiso - Episodio 77	2021-04-05	Canonico	\N	\N	\N	\N	\N
2188	38	4	78	Marley e Guerra pelo Paraiso - Episodio 78	2021-04-12	Canonico	\N	\N	\N	\N	\N
2189	38	4	79	Marley e Guerra pelo Paraiso - Episodio 79	2021-04-19	Canonico	\N	\N	\N	\N	\N
2190	38	4	80	Marley e Guerra pelo Paraiso - Episodio 80	2021-04-26	Canonico	\N	\N	\N	\N	\N
2191	38	4	81	Marley e Guerra pelo Paraiso - Episodio 81	2021-05-03	Canonico	\N	\N	\N	\N	\N
2192	38	4	82	Marley e Guerra pelo Paraiso - Episodio 82	2021-05-10	Canonico	\N	\N	\N	\N	\N
2193	38	4	83	Marley e Guerra pelo Paraiso - Episodio 83	2021-05-17	Canonico	\N	\N	\N	\N	\N
2194	38	4	84	Marley e Guerra pelo Paraiso - Episodio 84	2021-05-24	Canonico	\N	\N	\N	\N	\N
2195	38	4	85	Marley e Guerra pelo Paraiso - Episodio 85	2021-05-31	Canonico	\N	\N	\N	\N	\N
2196	38	4	86	Marley e Guerra pelo Paraiso - Episodio 86	2021-06-07	Canonico	\N	\N	\N	\N	\N
2197	38	4	87	Marley e Guerra pelo Paraiso - Episodio 87	2021-06-14	Canonico	\N	\N	\N	\N	\N
2198	38	4	88	Marley e Guerra pelo Paraiso - Episodio 88	2021-06-21	Canonico	\N	\N	\N	\N	\N
2199	38	4	89	Marley e Guerra pelo Paraiso - Episodio 89	2021-06-28	Canonico	\N	\N	\N	\N	\N
2200	39	5	1	Despertar Ghoul e Aogiri - Episodio 1	2014-07-04	Canonico	\N	\N	\N	\N	\N
2201	39	5	2	Despertar Ghoul e Aogiri - Episodio 2	2014-07-11	Canonico	\N	\N	\N	\N	\N
2202	39	5	3	Despertar Ghoul e Aogiri - Episodio 3	2014-07-18	Canonico	\N	\N	\N	\N	\N
2203	39	5	4	Despertar Ghoul e Aogiri - Episodio 4	2014-07-25	Canonico	\N	\N	\N	\N	\N
2204	39	5	5	Despertar Ghoul e Aogiri - Episodio 5	2014-08-01	Canonico	\N	\N	\N	\N	\N
2205	39	5	6	Despertar Ghoul e Aogiri - Episodio 6	2014-08-08	Canonico	\N	\N	\N	\N	\N
2206	39	5	7	Despertar Ghoul e Aogiri - Episodio 7	2014-08-15	Canonico	\N	\N	\N	\N	\N
2207	39	5	8	Despertar Ghoul e Aogiri - Episodio 8	2014-08-22	Canonico	\N	\N	\N	\N	\N
2208	39	5	9	Despertar Ghoul e Aogiri - Episodio 9	2014-08-29	Canonico	\N	\N	\N	\N	\N
2209	39	5	10	Despertar Ghoul e Aogiri - Episodio 10	2014-09-05	Canonico	\N	\N	\N	\N	\N
2210	39	5	11	Despertar Ghoul e Aogiri - Episodio 11	2014-09-12	Canonico	\N	\N	\N	\N	\N
2211	39	5	12	Despertar Ghoul e Aogiri - Episodio 12	2014-09-19	Canonico	\N	\N	\N	\N	\N
2212	40	5	13	Rota A - Episodio 13	2015-01-09	Misto	\N	\N	\N	\N	\N
2213	40	5	14	Rota A - Episodio 14	2015-01-16	Misto	\N	\N	\N	\N	\N
2214	40	5	15	Rota A - Episodio 15	2015-01-23	Misto	\N	\N	\N	\N	\N
2215	40	5	16	Rota A - Episodio 16	2015-01-30	Misto	\N	\N	\N	\N	\N
2216	40	5	17	Rota A - Episodio 17	2015-02-06	Misto	\N	\N	\N	\N	\N
2217	40	5	18	Rota A - Episodio 18	2015-02-13	Misto	\N	\N	\N	\N	\N
2218	40	5	19	Rota A - Episodio 19	2015-02-20	Misto	\N	\N	\N	\N	\N
2219	40	5	20	Rota A - Episodio 20	2015-02-27	Misto	\N	\N	\N	\N	\N
2220	40	5	21	Rota A - Episodio 21	2015-03-06	Misto	\N	\N	\N	\N	\N
2221	40	5	22	Rota A - Episodio 22	2015-03-13	Misto	\N	\N	\N	\N	\N
2222	40	5	23	Rota A - Episodio 23	2015-03-20	Misto	\N	\N	\N	\N	\N
2223	40	5	24	Rota A - Episodio 24	2015-03-27	Misto	\N	\N	\N	\N	\N
2224	41	5	25	Esquadrao Quinx - Episodio 25	2018-04-03	Canonico	\N	\N	\N	\N	\N
2225	41	5	26	Esquadrao Quinx - Episodio 26	2018-04-10	Canonico	\N	\N	\N	\N	\N
2226	41	5	27	Esquadrao Quinx - Episodio 27	2018-04-17	Canonico	\N	\N	\N	\N	\N
2227	41	5	28	Esquadrao Quinx - Episodio 28	2018-04-24	Canonico	\N	\N	\N	\N	\N
2228	41	5	29	Esquadrao Quinx - Episodio 29	2018-05-01	Canonico	\N	\N	\N	\N	\N
2229	41	5	30	Esquadrao Quinx - Episodio 30	2018-05-08	Canonico	\N	\N	\N	\N	\N
2230	41	5	31	Esquadrao Quinx - Episodio 31	2018-05-15	Canonico	\N	\N	\N	\N	\N
2231	41	5	32	Esquadrao Quinx - Episodio 32	2018-05-22	Canonico	\N	\N	\N	\N	\N
2232	41	5	33	Esquadrao Quinx - Episodio 33	2018-05-29	Canonico	\N	\N	\N	\N	\N
2233	41	5	34	Esquadrao Quinx - Episodio 34	2018-06-05	Canonico	\N	\N	\N	\N	\N
2234	41	5	35	Esquadrao Quinx - Episodio 35	2018-06-12	Canonico	\N	\N	\N	\N	\N
2235	41	5	36	Esquadrao Quinx - Episodio 36	2018-06-19	Canonico	\N	\N	\N	\N	\N
2236	42	5	37	Guerra Final - Episodio 37	2018-10-09	Canonico	\N	\N	\N	\N	\N
2237	42	5	38	Guerra Final - Episodio 38	2018-10-16	Canonico	\N	\N	\N	\N	\N
2238	42	5	39	Guerra Final - Episodio 39	2018-10-23	Canonico	\N	\N	\N	\N	\N
2239	42	5	40	Guerra Final - Episodio 40	2018-10-30	Canonico	\N	\N	\N	\N	\N
2240	42	5	41	Guerra Final - Episodio 41	2018-11-06	Canonico	\N	\N	\N	\N	\N
2241	42	5	42	Guerra Final - Episodio 42	2018-11-13	Canonico	\N	\N	\N	\N	\N
2242	42	5	43	Guerra Final - Episodio 43	2018-11-20	Canonico	\N	\N	\N	\N	\N
2243	42	5	44	Guerra Final - Episodio 44	2018-11-27	Canonico	\N	\N	\N	\N	\N
2244	42	5	45	Guerra Final - Episodio 45	2018-12-04	Canonico	\N	\N	\N	\N	\N
2245	42	5	46	Guerra Final - Episodio 46	2018-12-11	Canonico	\N	\N	\N	\N	\N
2246	42	5	47	Guerra Final - Episodio 47	2018-12-18	Canonico	\N	\N	\N	\N	\N
2247	42	5	48	Guerra Final - Episodio 48	2018-12-25	Canonico	\N	\N	\N	\N	\N
2248	43	3	1	O Caderno e o Confronto com L - Episodio 1	2006-10-04	Canonico	\N	\N	\N	\N	\N
2249	43	3	2	O Caderno e o Confronto com L - Episodio 2	2006-10-11	Canonico	\N	\N	\N	\N	\N
2250	43	3	3	O Caderno e o Confronto com L - Episodio 3	2006-10-18	Canonico	\N	\N	\N	\N	\N
2251	43	3	4	O Caderno e o Confronto com L - Episodio 4	2006-10-25	Canonico	\N	\N	\N	\N	\N
2252	43	3	5	O Caderno e o Confronto com L - Episodio 5	2006-11-01	Canonico	\N	\N	\N	\N	\N
2253	43	3	6	O Caderno e o Confronto com L - Episodio 6	2006-11-08	Canonico	\N	\N	\N	\N	\N
2254	43	3	7	O Caderno e o Confronto com L - Episodio 7	2006-11-15	Canonico	\N	\N	\N	\N	\N
2255	43	3	8	O Caderno e o Confronto com L - Episodio 8	2006-11-22	Canonico	\N	\N	\N	\N	\N
2256	43	3	9	O Caderno e o Confronto com L - Episodio 9	2006-11-29	Canonico	\N	\N	\N	\N	\N
2257	43	3	10	O Caderno e o Confronto com L - Episodio 10	2006-12-06	Canonico	\N	\N	\N	\N	\N
2258	43	3	11	O Caderno e o Confronto com L - Episodio 11	2006-12-13	Canonico	\N	\N	\N	\N	\N
2259	43	3	12	O Caderno e o Confronto com L - Episodio 12	2006-12-20	Canonico	\N	\N	\N	\N	\N
2260	43	3	13	O Caderno e o Confronto com L - Episodio 13	2006-12-27	Canonico	\N	\N	\N	\N	\N
2261	43	3	14	O Caderno e o Confronto com L - Episodio 14	2007-01-03	Canonico	\N	\N	\N	\N	\N
2262	43	3	15	O Caderno e o Confronto com L - Episodio 15	2007-01-10	Canonico	\N	\N	\N	\N	\N
2263	44	3	16	Confinamento e Grupo Yotsuba - Episodio 16	2007-01-24	Canonico	\N	\N	\N	\N	\N
2264	44	3	17	Confinamento e Grupo Yotsuba - Episodio 17	2007-01-31	Canonico	\N	\N	\N	\N	\N
2265	44	3	18	Confinamento e Grupo Yotsuba - Episodio 18	2007-02-07	Canonico	\N	\N	\N	\N	\N
2266	44	3	19	Confinamento e Grupo Yotsuba - Episodio 19	2007-02-14	Canonico	\N	\N	\N	\N	\N
2267	44	3	20	Confinamento e Grupo Yotsuba - Episodio 20	2007-02-21	Canonico	\N	\N	\N	\N	\N
2268	44	3	21	Confinamento e Grupo Yotsuba - Episodio 21	2007-02-28	Canonico	\N	\N	\N	\N	\N
2269	44	3	22	Confinamento e Grupo Yotsuba - Episodio 22	2007-03-07	Canonico	\N	\N	\N	\N	\N
2270	44	3	23	Confinamento e Grupo Yotsuba - Episodio 23	2007-03-14	Canonico	\N	\N	\N	\N	\N
2271	44	3	24	Confinamento e Grupo Yotsuba - Episodio 24	2007-03-21	Canonico	\N	\N	\N	\N	\N
2272	44	3	25	Confinamento e Grupo Yotsuba - Episodio 25	2007-03-28	Canonico	\N	\N	\N	\N	\N
2273	45	3	26	Sucessores Near e Mello - Episodio 26	2007-04-11	Canonico	\N	\N	\N	\N	\N
2274	45	3	27	Sucessores Near e Mello - Episodio 27	2007-04-18	Canonico	\N	\N	\N	\N	\N
2275	45	3	28	Sucessores Near e Mello - Episodio 28	2007-04-25	Canonico	\N	\N	\N	\N	\N
2276	45	3	29	Sucessores Near e Mello - Episodio 29	2007-05-02	Canonico	\N	\N	\N	\N	\N
2277	45	3	30	Sucessores Near e Mello - Episodio 30	2007-05-09	Canonico	\N	\N	\N	\N	\N
2278	45	3	31	Sucessores Near e Mello - Episodio 31	2007-05-16	Canonico	\N	\N	\N	\N	\N
2279	45	3	32	Sucessores Near e Mello - Episodio 32	2007-05-23	Canonico	\N	\N	\N	\N	\N
2280	45	3	33	Sucessores Near e Mello - Episodio 33	2007-05-30	Canonico	\N	\N	\N	\N	\N
2281	45	3	34	Sucessores Near e Mello - Episodio 34	2007-06-06	Canonico	\N	\N	\N	\N	\N
2282	45	3	35	Sucessores Near e Mello - Episodio 35	2007-06-13	Canonico	\N	\N	\N	\N	\N
2283	45	3	36	Sucessores Near e Mello - Episodio 36	2007-06-20	Canonico	\N	\N	\N	\N	\N
2284	45	3	37	Sucessores Near e Mello - Episodio 37	2007-06-27	Canonico	\N	\N	\N	\N	\N
2285	46	4	1	Alquimista Federal e Laboratorio 5 - Episodio 1	2009-04-05	Canonico	\N	\N	\N	\N	\N
2286	46	4	2	Alquimista Federal e Laboratorio 5 - Episodio 2	2009-04-12	Canonico	\N	\N	\N	\N	\N
2287	46	4	3	Alquimista Federal e Laboratorio 5 - Episodio 3	2009-04-19	Canonico	\N	\N	\N	\N	\N
2288	46	4	4	Alquimista Federal e Laboratorio 5 - Episodio 4	2009-04-26	Canonico	\N	\N	\N	\N	\N
2289	46	4	5	Alquimista Federal e Laboratorio 5 - Episodio 5	2009-05-03	Canonico	\N	\N	\N	\N	\N
2290	46	4	6	Alquimista Federal e Laboratorio 5 - Episodio 6	2009-05-10	Canonico	\N	\N	\N	\N	\N
2291	46	4	7	Alquimista Federal e Laboratorio 5 - Episodio 7	2009-05-17	Canonico	\N	\N	\N	\N	\N
2292	46	4	8	Alquimista Federal e Laboratorio 5 - Episodio 8	2009-05-24	Canonico	\N	\N	\N	\N	\N
2293	46	4	9	Alquimista Federal e Laboratorio 5 - Episodio 9	2009-05-31	Canonico	\N	\N	\N	\N	\N
2294	46	4	10	Alquimista Federal e Laboratorio 5 - Episodio 10	2009-06-07	Canonico	\N	\N	\N	\N	\N
2295	46	4	11	Alquimista Federal e Laboratorio 5 - Episodio 11	2009-06-14	Canonico	\N	\N	\N	\N	\N
2296	46	4	12	Alquimista Federal e Laboratorio 5 - Episodio 12	2009-06-21	Canonico	\N	\N	\N	\N	\N
2297	46	4	13	Alquimista Federal e Laboratorio 5 - Episodio 13	2009-06-28	Canonico	\N	\N	\N	\N	\N
2298	46	4	14	Alquimista Federal e Laboratorio 5 - Episodio 14	2009-07-05	Canonico	\N	\N	\N	\N	\N
2299	47	4	15	Dublith, Briggs e Conspiracao - Episodio 15	2009-07-12	Canonico	\N	\N	\N	\N	\N
2300	47	4	16	Dublith, Briggs e Conspiracao - Episodio 16	2009-07-19	Canonico	\N	\N	\N	\N	\N
2301	47	4	17	Dublith, Briggs e Conspiracao - Episodio 17	2009-07-26	Canonico	\N	\N	\N	\N	\N
2302	47	4	18	Dublith, Briggs e Conspiracao - Episodio 18	2009-08-02	Canonico	\N	\N	\N	\N	\N
2303	47	4	19	Dublith, Briggs e Conspiracao - Episodio 19	2009-08-09	Canonico	\N	\N	\N	\N	\N
2304	47	4	20	Dublith, Briggs e Conspiracao - Episodio 20	2009-08-16	Canonico	\N	\N	\N	\N	\N
2305	47	4	21	Dublith, Briggs e Conspiracao - Episodio 21	2009-08-23	Canonico	\N	\N	\N	\N	\N
2306	47	4	22	Dublith, Briggs e Conspiracao - Episodio 22	2009-08-30	Canonico	\N	\N	\N	\N	\N
2307	47	4	23	Dublith, Briggs e Conspiracao - Episodio 23	2009-09-06	Canonico	\N	\N	\N	\N	\N
2308	47	4	24	Dublith, Briggs e Conspiracao - Episodio 24	2009-09-13	Canonico	\N	\N	\N	\N	\N
2309	47	4	25	Dublith, Briggs e Conspiracao - Episodio 25	2009-09-20	Canonico	\N	\N	\N	\N	\N
2310	47	4	26	Dublith, Briggs e Conspiracao - Episodio 26	2009-09-27	Canonico	\N	\N	\N	\N	\N
2311	47	4	27	Dublith, Briggs e Conspiracao - Episodio 27	2009-10-04	Canonico	\N	\N	\N	\N	\N
2312	47	4	28	Dublith, Briggs e Conspiracao - Episodio 28	2009-10-11	Canonico	\N	\N	\N	\N	\N
2313	47	4	29	Dublith, Briggs e Conspiracao - Episodio 29	2009-10-18	Canonico	\N	\N	\N	\N	\N
2314	47	4	30	Dublith, Briggs e Conspiracao - Episodio 30	2009-10-25	Canonico	\N	\N	\N	\N	\N
2315	47	4	31	Dublith, Briggs e Conspiracao - Episodio 31	2009-11-01	Canonico	\N	\N	\N	\N	\N
2316	47	4	32	Dublith, Briggs e Conspiracao - Episodio 32	2009-11-08	Canonico	\N	\N	\N	\N	\N
2317	47	4	33	Dublith, Briggs e Conspiracao - Episodio 33	2009-11-15	Canonico	\N	\N	\N	\N	\N
2318	47	4	34	Dublith, Briggs e Conspiracao - Episodio 34	2009-11-22	Canonico	\N	\N	\N	\N	\N
2319	47	4	35	Dublith, Briggs e Conspiracao - Episodio 35	2009-11-29	Canonico	\N	\N	\N	\N	\N
2320	47	4	36	Dublith, Briggs e Conspiracao - Episodio 36	2009-12-06	Canonico	\N	\N	\N	\N	\N
2321	47	4	37	Dublith, Briggs e Conspiracao - Episodio 37	2009-12-13	Canonico	\N	\N	\N	\N	\N
2322	47	4	38	Dublith, Briggs e Conspiracao - Episodio 38	2009-12-20	Canonico	\N	\N	\N	\N	\N
2323	47	4	39	Dublith, Briggs e Conspiracao - Episodio 39	2009-12-27	Canonico	\N	\N	\N	\N	\N
2324	47	4	40	Dublith, Briggs e Conspiracao - Episodio 40	2010-01-03	Canonico	\N	\N	\N	\N	\N
2325	47	4	41	Dublith, Briggs e Conspiracao - Episodio 41	2010-01-10	Canonico	\N	\N	\N	\N	\N
2326	47	4	42	Dublith, Briggs e Conspiracao - Episodio 42	2010-01-17	Canonico	\N	\N	\N	\N	\N
2327	47	4	43	Dublith, Briggs e Conspiracao - Episodio 43	2010-01-24	Canonico	\N	\N	\N	\N	\N
2328	47	4	44	Dublith, Briggs e Conspiracao - Episodio 44	2010-01-31	Canonico	\N	\N	\N	\N	\N
2329	47	4	45	Dublith, Briggs e Conspiracao - Episodio 45	2010-02-07	Canonico	\N	\N	\N	\N	\N
2330	48	4	46	Dia Prometido - Episodio 46	2010-02-21	Canonico	\N	\N	\N	\N	\N
2331	48	4	47	Dia Prometido - Episodio 47	2010-02-28	Canonico	\N	\N	\N	\N	\N
2332	48	4	48	Dia Prometido - Episodio 48	2010-03-07	Canonico	\N	\N	\N	\N	\N
2333	48	4	49	Dia Prometido - Episodio 49	2010-03-14	Canonico	\N	\N	\N	\N	\N
2334	48	4	50	Dia Prometido - Episodio 50	2010-03-21	Canonico	\N	\N	\N	\N	\N
2335	48	4	51	Dia Prometido - Episodio 51	2010-03-28	Canonico	\N	\N	\N	\N	\N
2336	48	4	52	Dia Prometido - Episodio 52	2010-04-04	Canonico	\N	\N	\N	\N	\N
2337	48	4	53	Dia Prometido - Episodio 53	2010-04-11	Canonico	\N	\N	\N	\N	\N
2338	48	4	54	Dia Prometido - Episodio 54	2010-04-18	Canonico	\N	\N	\N	\N	\N
2339	48	4	55	Dia Prometido - Episodio 55	2010-04-25	Canonico	\N	\N	\N	\N	\N
2340	48	4	56	Dia Prometido - Episodio 56	2010-05-02	Canonico	\N	\N	\N	\N	\N
2341	48	4	57	Dia Prometido - Episodio 57	2010-05-09	Canonico	\N	\N	\N	\N	\N
2342	48	4	58	Dia Prometido - Episodio 58	2010-05-16	Canonico	\N	\N	\N	\N	\N
2343	48	4	59	Dia Prometido - Episodio 59	2010-05-23	Canonico	\N	\N	\N	\N	\N
2344	48	4	60	Dia Prometido - Episodio 60	2010-05-30	Canonico	\N	\N	\N	\N	\N
2345	48	4	61	Dia Prometido - Episodio 61	2010-06-06	Canonico	\N	\N	\N	\N	\N
2346	48	4	62	Dia Prometido - Episodio 62	2010-06-13	Canonico	\N	\N	\N	\N	\N
2347	48	4	63	Dia Prometido - Episodio 63	2010-06-20	Canonico	\N	\N	\N	\N	\N
2348	48	4	64	Dia Prometido - Episodio 64	2010-06-27	Canonico	\N	\N	\N	\N	\N
2349	49	3	1	Estreia Profissional e Torneio de Novatos - Episodio 1	2000-10-04	Canonico	\N	\N	\N	\N	\N
2350	49	3	2	Estreia Profissional e Torneio de Novatos - Episodio 2	2000-10-11	Canonico	\N	\N	\N	\N	\N
2351	49	3	3	Estreia Profissional e Torneio de Novatos - Episodio 3	2000-10-18	Canonico	\N	\N	\N	\N	\N
2352	49	3	4	Estreia Profissional e Torneio de Novatos - Episodio 4	2000-10-25	Canonico	\N	\N	\N	\N	\N
2353	49	3	5	Estreia Profissional e Torneio de Novatos - Episodio 5	2000-11-01	Canonico	\N	\N	\N	\N	\N
2354	49	3	6	Estreia Profissional e Torneio de Novatos - Episodio 6	2000-11-08	Canonico	\N	\N	\N	\N	\N
2355	49	3	7	Estreia Profissional e Torneio de Novatos - Episodio 7	2000-11-15	Canonico	\N	\N	\N	\N	\N
2356	49	3	8	Estreia Profissional e Torneio de Novatos - Episodio 8	2000-11-22	Canonico	\N	\N	\N	\N	\N
2357	49	3	9	Estreia Profissional e Torneio de Novatos - Episodio 9	2000-11-29	Canonico	\N	\N	\N	\N	\N
2358	49	3	10	Estreia Profissional e Torneio de Novatos - Episodio 10	2000-12-06	Canonico	\N	\N	\N	\N	\N
2359	49	3	11	Estreia Profissional e Torneio de Novatos - Episodio 11	2000-12-13	Canonico	\N	\N	\N	\N	\N
2360	49	3	12	Estreia Profissional e Torneio de Novatos - Episodio 12	2000-12-20	Canonico	\N	\N	\N	\N	\N
2361	49	3	13	Estreia Profissional e Torneio de Novatos - Episodio 13	2000-12-27	Canonico	\N	\N	\N	\N	\N
2362	49	3	14	Estreia Profissional e Torneio de Novatos - Episodio 14	2001-01-03	Canonico	\N	\N	\N	\N	\N
2363	49	3	15	Estreia Profissional e Torneio de Novatos - Episodio 15	2001-01-10	Canonico	\N	\N	\N	\N	\N
2364	49	3	16	Estreia Profissional e Torneio de Novatos - Episodio 16	2001-01-17	Canonico	\N	\N	\N	\N	\N
2365	49	3	17	Estreia Profissional e Torneio de Novatos - Episodio 17	2001-01-24	Canonico	\N	\N	\N	\N	\N
2366	49	3	18	Estreia Profissional e Torneio de Novatos - Episodio 18	2001-01-31	Canonico	\N	\N	\N	\N	\N
2367	49	3	19	Estreia Profissional e Torneio de Novatos - Episodio 19	2001-02-07	Canonico	\N	\N	\N	\N	\N
2368	49	3	20	Estreia Profissional e Torneio de Novatos - Episodio 20	2001-02-14	Canonico	\N	\N	\N	\N	\N
2369	49	3	21	Estreia Profissional e Torneio de Novatos - Episodio 21	2001-02-21	Canonico	\N	\N	\N	\N	\N
2370	49	3	22	Estreia Profissional e Torneio de Novatos - Episodio 22	2001-02-28	Canonico	\N	\N	\N	\N	\N
2371	49	3	23	Estreia Profissional e Torneio de Novatos - Episodio 23	2001-03-07	Canonico	\N	\N	\N	\N	\N
2372	49	3	24	Estreia Profissional e Torneio de Novatos - Episodio 24	2001-03-14	Canonico	\N	\N	\N	\N	\N
2373	49	3	25	Estreia Profissional e Torneio de Novatos - Episodio 25	2001-03-21	Canonico	\N	\N	\N	\N	\N
2374	49	3	26	Estreia Profissional e Torneio de Novatos - Episodio 26	2001-03-28	Canonico	\N	\N	\N	\N	\N
2375	49	3	27	Estreia Profissional e Torneio de Novatos - Episodio 27	2001-04-04	Canonico	\N	\N	\N	\N	\N
2376	49	3	28	Estreia Profissional e Torneio de Novatos - Episodio 28	2001-04-11	Canonico	\N	\N	\N	\N	\N
2377	50	3	29	Torneio Classe A e Desafio ao Titulo - Episodio 29	2001-04-18	Canonico	\N	\N	\N	\N	\N
2378	50	3	30	Torneio Classe A e Desafio ao Titulo - Episodio 30	2001-04-25	Canonico	\N	\N	\N	\N	\N
2379	50	3	31	Torneio Classe A e Desafio ao Titulo - Episodio 31	2001-05-02	Canonico	\N	\N	\N	\N	\N
2380	50	3	32	Torneio Classe A e Desafio ao Titulo - Episodio 32	2001-05-09	Canonico	\N	\N	\N	\N	\N
2381	50	3	33	Torneio Classe A e Desafio ao Titulo - Episodio 33	2001-05-16	Canonico	\N	\N	\N	\N	\N
2382	50	3	34	Torneio Classe A e Desafio ao Titulo - Episodio 34	2001-05-23	Canonico	\N	\N	\N	\N	\N
2383	50	3	35	Torneio Classe A e Desafio ao Titulo - Episodio 35	2001-05-30	Canonico	\N	\N	\N	\N	\N
2384	50	3	36	Torneio Classe A e Desafio ao Titulo - Episodio 36	2001-06-06	Canonico	\N	\N	\N	\N	\N
2385	50	3	37	Torneio Classe A e Desafio ao Titulo - Episodio 37	2001-06-13	Canonico	\N	\N	\N	\N	\N
2386	50	3	38	Torneio Classe A e Desafio ao Titulo - Episodio 38	2001-06-20	Canonico	\N	\N	\N	\N	\N
2387	50	3	39	Torneio Classe A e Desafio ao Titulo - Episodio 39	2001-06-27	Canonico	\N	\N	\N	\N	\N
2388	50	3	40	Torneio Classe A e Desafio ao Titulo - Episodio 40	2001-07-04	Canonico	\N	\N	\N	\N	\N
2389	50	3	41	Torneio Classe A e Desafio ao Titulo - Episodio 41	2001-07-11	Canonico	\N	\N	\N	\N	\N
2390	50	3	42	Torneio Classe A e Desafio ao Titulo - Episodio 42	2001-07-18	Canonico	\N	\N	\N	\N	\N
2391	50	3	43	Torneio Classe A e Desafio ao Titulo - Episodio 43	2001-07-25	Canonico	\N	\N	\N	\N	\N
2392	50	3	44	Torneio Classe A e Desafio ao Titulo - Episodio 44	2001-08-01	Canonico	\N	\N	\N	\N	\N
2393	50	3	45	Torneio Classe A e Desafio ao Titulo - Episodio 45	2001-08-08	Canonico	\N	\N	\N	\N	\N
2394	50	3	46	Torneio Classe A e Desafio ao Titulo - Episodio 46	2001-08-15	Canonico	\N	\N	\N	\N	\N
2395	50	3	47	Torneio Classe A e Desafio ao Titulo - Episodio 47	2001-08-22	Canonico	\N	\N	\N	\N	\N
2396	50	3	48	Torneio Classe A e Desafio ao Titulo - Episodio 48	2001-08-29	Canonico	\N	\N	\N	\N	\N
2397	50	3	49	Torneio Classe A e Desafio ao Titulo - Episodio 49	2001-09-05	Canonico	\N	\N	\N	\N	\N
2398	50	3	50	Torneio Classe A e Desafio ao Titulo - Episodio 50	2001-09-12	Canonico	\N	\N	\N	\N	\N
2399	50	3	51	Torneio Classe A e Desafio ao Titulo - Episodio 51	2001-09-19	Canonico	\N	\N	\N	\N	\N
2400	50	3	52	Torneio Classe A e Desafio ao Titulo - Episodio 52	2001-09-26	Canonico	\N	\N	\N	\N	\N
2401	50	3	53	Torneio Classe A e Desafio ao Titulo - Episodio 53	2001-10-03	Canonico	\N	\N	\N	\N	\N
2402	50	3	54	Torneio Classe A e Desafio ao Titulo - Episodio 54	2001-10-10	Canonico	\N	\N	\N	\N	\N
2403	50	3	55	Torneio Classe A e Desafio ao Titulo - Episodio 55	2001-10-17	Canonico	\N	\N	\N	\N	\N
2404	50	3	56	Torneio Classe A e Desafio ao Titulo - Episodio 56	2001-10-24	Canonico	\N	\N	\N	\N	\N
2405	50	3	57	Torneio Classe A e Desafio ao Titulo - Episodio 57	2001-10-31	Canonico	\N	\N	\N	\N	\N
2406	51	3	58	Cinturao Japones contra Sendo - Episodio 58	2001-11-07	Canonico	\N	\N	\N	\N	\N
2407	51	3	59	Cinturao Japones contra Sendo - Episodio 59	2001-11-14	Canonico	\N	\N	\N	\N	\N
2408	51	3	60	Cinturao Japones contra Sendo - Episodio 60	2001-11-21	Canonico	\N	\N	\N	\N	\N
2409	51	3	61	Cinturao Japones contra Sendo - Episodio 61	2001-11-28	Canonico	\N	\N	\N	\N	\N
2410	51	3	62	Cinturao Japones contra Sendo - Episodio 62	2001-12-05	Canonico	\N	\N	\N	\N	\N
2411	51	3	63	Cinturao Japones contra Sendo - Episodio 63	2001-12-12	Canonico	\N	\N	\N	\N	\N
2412	51	3	64	Cinturao Japones contra Sendo - Episodio 64	2001-12-19	Canonico	\N	\N	\N	\N	\N
2413	51	3	65	Cinturao Japones contra Sendo - Episodio 65	2001-12-26	Canonico	\N	\N	\N	\N	\N
2414	51	3	66	Cinturao Japones contra Sendo - Episodio 66	2002-01-02	Canonico	\N	\N	\N	\N	\N
2415	51	3	67	Cinturao Japones contra Sendo - Episodio 67	2002-01-09	Canonico	\N	\N	\N	\N	\N
2416	51	3	68	Cinturao Japones contra Sendo - Episodio 68	2002-01-16	Canonico	\N	\N	\N	\N	\N
2417	51	3	69	Cinturao Japones contra Sendo - Episodio 69	2002-01-23	Canonico	\N	\N	\N	\N	\N
2418	51	3	70	Cinturao Japones contra Sendo - Episodio 70	2002-01-30	Canonico	\N	\N	\N	\N	\N
2419	51	3	71	Cinturao Japones contra Sendo - Episodio 71	2002-02-06	Canonico	\N	\N	\N	\N	\N
2420	51	3	72	Cinturao Japones contra Sendo - Episodio 72	2002-02-13	Canonico	\N	\N	\N	\N	\N
2421	51	3	73	Cinturao Japones contra Sendo - Episodio 73	2002-02-20	Canonico	\N	\N	\N	\N	\N
2422	51	3	74	Cinturao Japones contra Sendo - Episodio 74	2002-02-27	Canonico	\N	\N	\N	\N	\N
2423	51	3	75	Cinturao Japones contra Sendo - Episodio 75	2002-03-06	Canonico	\N	\N	\N	\N	\N
2424	51	3	76	Cinturao Japones contra Sendo - Episodio 76	2002-03-13	Canonico	\N	\N	\N	\N	\N
2425	52	1	1	Detetive Espiritual e Bestas Sagradas - Episodio 1	1992-10-10	Canonico	\N	\N	\N	\N	\N
2426	52	1	2	Detetive Espiritual e Bestas Sagradas - Episodio 2	1992-10-17	Canonico	\N	\N	\N	\N	\N
2427	52	1	3	Detetive Espiritual e Bestas Sagradas - Episodio 3	1992-10-24	Canonico	\N	\N	\N	\N	\N
2428	52	1	4	Detetive Espiritual e Bestas Sagradas - Episodio 4	1992-10-31	Canonico	\N	\N	\N	\N	\N
2429	52	1	5	Detetive Espiritual e Bestas Sagradas - Episodio 5	1992-11-07	Canonico	\N	\N	\N	\N	\N
2430	52	1	6	Detetive Espiritual e Bestas Sagradas - Episodio 6	1992-11-14	Canonico	\N	\N	\N	\N	\N
2431	52	1	7	Detetive Espiritual e Bestas Sagradas - Episodio 7	1992-11-21	Canonico	\N	\N	\N	\N	\N
2432	52	1	8	Detetive Espiritual e Bestas Sagradas - Episodio 8	1992-11-28	Canonico	\N	\N	\N	\N	\N
2433	52	1	9	Detetive Espiritual e Bestas Sagradas - Episodio 9	1992-12-05	Canonico	\N	\N	\N	\N	\N
2434	52	1	10	Detetive Espiritual e Bestas Sagradas - Episodio 10	1992-12-12	Canonico	\N	\N	\N	\N	\N
2435	52	1	11	Detetive Espiritual e Bestas Sagradas - Episodio 11	1992-12-19	Canonico	\N	\N	\N	\N	\N
2436	52	1	12	Detetive Espiritual e Bestas Sagradas - Episodio 12	1992-12-26	Canonico	\N	\N	\N	\N	\N
2437	52	1	13	Detetive Espiritual e Bestas Sagradas - Episodio 13	1993-01-02	Canonico	\N	\N	\N	\N	\N
2438	52	1	14	Detetive Espiritual e Bestas Sagradas - Episodio 14	1993-01-09	Canonico	\N	\N	\N	\N	\N
2439	52	1	15	Detetive Espiritual e Bestas Sagradas - Episodio 15	1993-01-16	Canonico	\N	\N	\N	\N	\N
2440	52	1	16	Detetive Espiritual e Bestas Sagradas - Episodio 16	1993-01-23	Canonico	\N	\N	\N	\N	\N
2441	52	1	17	Detetive Espiritual e Bestas Sagradas - Episodio 17	1993-01-30	Canonico	\N	\N	\N	\N	\N
2442	52	1	18	Detetive Espiritual e Bestas Sagradas - Episodio 18	1993-02-06	Canonico	\N	\N	\N	\N	\N
2443	52	1	19	Detetive Espiritual e Bestas Sagradas - Episodio 19	1993-02-13	Canonico	\N	\N	\N	\N	\N
2444	52	1	20	Detetive Espiritual e Bestas Sagradas - Episodio 20	1993-02-20	Canonico	\N	\N	\N	\N	\N
2445	52	1	21	Detetive Espiritual e Bestas Sagradas - Episodio 21	1993-02-27	Canonico	\N	\N	\N	\N	\N
2446	52	1	22	Detetive Espiritual e Bestas Sagradas - Episodio 22	1993-03-06	Canonico	\N	\N	\N	\N	\N
2447	52	1	23	Detetive Espiritual e Bestas Sagradas - Episodio 23	1993-03-13	Canonico	\N	\N	\N	\N	\N
2448	52	1	24	Detetive Espiritual e Bestas Sagradas - Episodio 24	1993-03-20	Canonico	\N	\N	\N	\N	\N
2449	52	1	25	Detetive Espiritual e Bestas Sagradas - Episodio 25	1993-03-27	Canonico	\N	\N	\N	\N	\N
2450	53	1	26	Torneio das Trevas - Episodio 26	1993-04-10	Canonico	\N	\N	\N	\N	\N
2451	53	1	27	Torneio das Trevas - Episodio 27	1993-04-17	Canonico	\N	\N	\N	\N	\N
2452	53	1	28	Torneio das Trevas - Episodio 28	1993-04-24	Canonico	\N	\N	\N	\N	\N
2453	53	1	29	Torneio das Trevas - Episodio 29	1993-05-01	Canonico	\N	\N	\N	\N	\N
2454	53	1	30	Torneio das Trevas - Episodio 30	1993-05-08	Canonico	\N	\N	\N	\N	\N
2455	53	1	31	Torneio das Trevas - Episodio 31	1993-05-15	Canonico	\N	\N	\N	\N	\N
2456	53	1	32	Torneio das Trevas - Episodio 32	1993-05-22	Canonico	\N	\N	\N	\N	\N
2457	53	1	33	Torneio das Trevas - Episodio 33	1993-05-29	Canonico	\N	\N	\N	\N	\N
2458	53	1	34	Torneio das Trevas - Episodio 34	1993-06-05	Canonico	\N	\N	\N	\N	\N
2459	53	1	35	Torneio das Trevas - Episodio 35	1993-06-12	Canonico	\N	\N	\N	\N	\N
2460	53	1	36	Torneio das Trevas - Episodio 36	1993-06-19	Canonico	\N	\N	\N	\N	\N
2461	53	1	37	Torneio das Trevas - Episodio 37	1993-06-26	Canonico	\N	\N	\N	\N	\N
2462	53	1	38	Torneio das Trevas - Episodio 38	1993-07-03	Canonico	\N	\N	\N	\N	\N
2463	53	1	39	Torneio das Trevas - Episodio 39	1993-07-10	Canonico	\N	\N	\N	\N	\N
2464	53	1	40	Torneio das Trevas - Episodio 40	1993-07-17	Canonico	\N	\N	\N	\N	\N
2465	53	1	41	Torneio das Trevas - Episodio 41	1993-07-24	Canonico	\N	\N	\N	\N	\N
2466	53	1	42	Torneio das Trevas - Episodio 42	1993-07-31	Canonico	\N	\N	\N	\N	\N
2467	53	1	43	Torneio das Trevas - Episodio 43	1993-08-07	Canonico	\N	\N	\N	\N	\N
2468	53	1	44	Torneio das Trevas - Episodio 44	1993-08-14	Canonico	\N	\N	\N	\N	\N
2469	53	1	45	Torneio das Trevas - Episodio 45	1993-08-21	Canonico	\N	\N	\N	\N	\N
2470	53	1	46	Torneio das Trevas - Episodio 46	1993-08-28	Canonico	\N	\N	\N	\N	\N
2471	53	1	47	Torneio das Trevas - Episodio 47	1993-09-04	Canonico	\N	\N	\N	\N	\N
2472	53	1	48	Torneio das Trevas - Episodio 48	1993-09-11	Canonico	\N	\N	\N	\N	\N
2473	53	1	49	Torneio das Trevas - Episodio 49	1993-09-18	Canonico	\N	\N	\N	\N	\N
2474	53	1	50	Torneio das Trevas - Episodio 50	1993-09-25	Canonico	\N	\N	\N	\N	\N
2475	53	1	51	Torneio das Trevas - Episodio 51	1993-10-02	Canonico	\N	\N	\N	\N	\N
2476	53	1	52	Torneio das Trevas - Episodio 52	1993-10-09	Canonico	\N	\N	\N	\N	\N
2477	53	1	53	Torneio das Trevas - Episodio 53	1993-10-16	Canonico	\N	\N	\N	\N	\N
2478	53	1	54	Torneio das Trevas - Episodio 54	1993-10-23	Canonico	\N	\N	\N	\N	\N
2479	53	1	55	Torneio das Trevas - Episodio 55	1993-10-30	Canonico	\N	\N	\N	\N	\N
2480	53	1	56	Torneio das Trevas - Episodio 56	1993-11-06	Canonico	\N	\N	\N	\N	\N
2481	53	1	57	Torneio das Trevas - Episodio 57	1993-11-13	Canonico	\N	\N	\N	\N	\N
2482	53	1	58	Torneio das Trevas - Episodio 58	1993-11-20	Canonico	\N	\N	\N	\N	\N
2483	53	1	59	Torneio das Trevas - Episodio 59	1993-11-27	Canonico	\N	\N	\N	\N	\N
2484	53	1	60	Torneio das Trevas - Episodio 60	1993-12-04	Canonico	\N	\N	\N	\N	\N
2485	53	1	61	Torneio das Trevas - Episodio 61	1993-12-11	Canonico	\N	\N	\N	\N	\N
2486	53	1	62	Torneio das Trevas - Episodio 62	1993-12-18	Canonico	\N	\N	\N	\N	\N
2487	53	1	63	Torneio das Trevas - Episodio 63	1993-12-25	Canonico	\N	\N	\N	\N	\N
2488	53	1	64	Torneio das Trevas - Episodio 64	1994-01-01	Canonico	\N	\N	\N	\N	\N
2489	53	1	65	Torneio das Trevas - Episodio 65	1994-01-08	Canonico	\N	\N	\N	\N	\N
2490	53	1	66	Torneio das Trevas - Episodio 66	1994-01-15	Canonico	\N	\N	\N	\N	\N
2491	54	1	67	Capitulo Negro - Episodio 67	1994-01-29	Canonico	\N	\N	\N	\N	\N
2492	54	1	68	Capitulo Negro - Episodio 68	1994-02-05	Canonico	\N	\N	\N	\N	\N
2493	54	1	69	Capitulo Negro - Episodio 69	1994-02-12	Canonico	\N	\N	\N	\N	\N
2494	54	1	70	Capitulo Negro - Episodio 70	1994-02-19	Canonico	\N	\N	\N	\N	\N
2495	54	1	71	Capitulo Negro - Episodio 71	1994-02-26	Canonico	\N	\N	\N	\N	\N
2496	54	1	72	Capitulo Negro - Episodio 72	1994-03-05	Canonico	\N	\N	\N	\N	\N
2497	54	1	73	Capitulo Negro - Episodio 73	1994-03-12	Canonico	\N	\N	\N	\N	\N
2498	54	1	74	Capitulo Negro - Episodio 74	1994-03-19	Canonico	\N	\N	\N	\N	\N
2499	54	1	75	Capitulo Negro - Episodio 75	1994-03-26	Canonico	\N	\N	\N	\N	\N
2500	54	1	76	Capitulo Negro - Episodio 76	1994-04-02	Canonico	\N	\N	\N	\N	\N
2501	54	1	77	Capitulo Negro - Episodio 77	1994-04-09	Canonico	\N	\N	\N	\N	\N
2502	54	1	78	Capitulo Negro - Episodio 78	1994-04-16	Canonico	\N	\N	\N	\N	\N
2503	54	1	79	Capitulo Negro - Episodio 79	1994-04-23	Canonico	\N	\N	\N	\N	\N
2504	54	1	80	Capitulo Negro - Episodio 80	1994-04-30	Canonico	\N	\N	\N	\N	\N
2505	54	1	81	Capitulo Negro - Episodio 81	1994-05-07	Canonico	\N	\N	\N	\N	\N
2506	54	1	82	Capitulo Negro - Episodio 82	1994-05-14	Canonico	\N	\N	\N	\N	\N
2507	54	1	83	Capitulo Negro - Episodio 83	1994-05-21	Canonico	\N	\N	\N	\N	\N
2508	54	1	84	Capitulo Negro - Episodio 84	1994-05-28	Canonico	\N	\N	\N	\N	\N
2509	54	1	85	Capitulo Negro - Episodio 85	1994-06-04	Canonico	\N	\N	\N	\N	\N
2510	54	1	86	Capitulo Negro - Episodio 86	1994-06-11	Canonico	\N	\N	\N	\N	\N
2511	54	1	87	Capitulo Negro - Episodio 87	1994-06-18	Canonico	\N	\N	\N	\N	\N
2512	54	1	88	Capitulo Negro - Episodio 88	1994-06-25	Canonico	\N	\N	\N	\N	\N
2513	54	1	89	Capitulo Negro - Episodio 89	1994-07-02	Canonico	\N	\N	\N	\N	\N
2514	54	1	90	Capitulo Negro - Episodio 90	1994-07-09	Canonico	\N	\N	\N	\N	\N
2515	54	1	91	Capitulo Negro - Episodio 91	1994-07-16	Canonico	\N	\N	\N	\N	\N
2516	54	1	92	Capitulo Negro - Episodio 92	1994-07-23	Canonico	\N	\N	\N	\N	\N
2517	54	1	93	Capitulo Negro - Episodio 93	1994-07-30	Canonico	\N	\N	\N	\N	\N
2518	54	1	94	Capitulo Negro - Episodio 94	1994-08-06	Canonico	\N	\N	\N	\N	\N
2519	55	1	95	Tres Reis do Makai - Episodio 95	1994-08-13	Canonico	\N	\N	\N	\N	\N
2520	55	1	96	Tres Reis do Makai - Episodio 96	1994-08-20	Canonico	\N	\N	\N	\N	\N
2521	55	1	97	Tres Reis do Makai - Episodio 97	1994-08-27	Canonico	\N	\N	\N	\N	\N
2522	55	1	98	Tres Reis do Makai - Episodio 98	1994-09-03	Canonico	\N	\N	\N	\N	\N
2523	55	1	99	Tres Reis do Makai - Episodio 99	1994-09-10	Canonico	\N	\N	\N	\N	\N
2524	55	1	100	Tres Reis do Makai - Episodio 100	1994-09-17	Canonico	\N	\N	\N	\N	\N
2525	55	1	101	Tres Reis do Makai - Episodio 101	1994-09-24	Canonico	\N	\N	\N	\N	\N
2526	55	1	102	Tres Reis do Makai - Episodio 102	1994-10-01	Canonico	\N	\N	\N	\N	\N
2527	55	1	103	Tres Reis do Makai - Episodio 103	1994-10-08	Canonico	\N	\N	\N	\N	\N
2528	55	1	104	Tres Reis do Makai - Episodio 104	1994-10-15	Canonico	\N	\N	\N	\N	\N
2529	55	1	105	Tres Reis do Makai - Episodio 105	1994-10-22	Canonico	\N	\N	\N	\N	\N
2530	55	1	106	Tres Reis do Makai - Episodio 106	1994-10-29	Canonico	\N	\N	\N	\N	\N
2531	55	1	107	Tres Reis do Makai - Episodio 107	1994-11-05	Canonico	\N	\N	\N	\N	\N
2532	55	1	108	Tres Reis do Makai - Episodio 108	1994-11-12	Canonico	\N	\N	\N	\N	\N
2533	55	1	109	Tres Reis do Makai - Episodio 109	1994-11-19	Canonico	\N	\N	\N	\N	\N
2534	55	1	110	Tres Reis do Makai - Episodio 110	1994-11-26	Canonico	\N	\N	\N	\N	\N
2535	55	1	111	Tres Reis do Makai - Episodio 111	1994-12-03	Canonico	\N	\N	\N	\N	\N
2536	55	1	112	Tres Reis do Makai - Episodio 112	1994-12-10	Canonico	\N	\N	\N	\N	\N
2537	56	4	1	Amaldicoados e Intercambio - Episodio 1	2020-10-03	Canonico	\N	\N	\N	\N	\N
2538	56	4	2	Amaldicoados e Intercambio - Episodio 2	2020-10-10	Canonico	\N	\N	\N	\N	\N
2539	56	4	3	Amaldicoados e Intercambio - Episodio 3	2020-10-17	Canonico	\N	\N	\N	\N	\N
2540	56	4	4	Amaldicoados e Intercambio - Episodio 4	2020-10-24	Canonico	\N	\N	\N	\N	\N
2541	56	4	5	Amaldicoados e Intercambio - Episodio 5	2020-10-31	Canonico	\N	\N	\N	\N	\N
2542	56	4	6	Amaldicoados e Intercambio - Episodio 6	2020-11-07	Canonico	\N	\N	\N	\N	\N
2543	56	4	7	Amaldicoados e Intercambio - Episodio 7	2020-11-14	Canonico	\N	\N	\N	\N	\N
2544	56	4	8	Amaldicoados e Intercambio - Episodio 8	2020-11-21	Canonico	\N	\N	\N	\N	\N
2545	56	4	9	Amaldicoados e Intercambio - Episodio 9	2020-11-28	Canonico	\N	\N	\N	\N	\N
2546	56	4	10	Amaldicoados e Intercambio - Episodio 10	2020-12-05	Canonico	\N	\N	\N	\N	\N
2547	56	4	11	Amaldicoados e Intercambio - Episodio 11	2020-12-12	Canonico	\N	\N	\N	\N	\N
2548	56	4	12	Amaldicoados e Intercambio - Episodio 12	2020-12-19	Canonico	\N	\N	\N	\N	\N
2549	56	4	13	Amaldicoados e Intercambio - Episodio 13	2020-12-26	Canonico	\N	\N	\N	\N	\N
2550	56	4	14	Amaldicoados e Intercambio - Episodio 14	2021-01-02	Canonico	\N	\N	\N	\N	\N
2551	56	4	15	Amaldicoados e Intercambio - Episodio 15	2021-01-09	Canonico	\N	\N	\N	\N	\N
2552	56	4	16	Amaldicoados e Intercambio - Episodio 16	2021-01-16	Canonico	\N	\N	\N	\N	\N
2553	56	4	17	Amaldicoados e Intercambio - Episodio 17	2021-01-23	Canonico	\N	\N	\N	\N	\N
2554	56	4	18	Amaldicoados e Intercambio - Episodio 18	2021-01-30	Canonico	\N	\N	\N	\N	\N
2555	56	4	19	Amaldicoados e Intercambio - Episodio 19	2021-02-06	Canonico	\N	\N	\N	\N	\N
2556	56	4	20	Amaldicoados e Intercambio - Episodio 20	2021-02-13	Canonico	\N	\N	\N	\N	\N
2557	56	4	21	Amaldicoados e Intercambio - Episodio 21	2021-02-20	Canonico	\N	\N	\N	\N	\N
2558	56	4	22	Amaldicoados e Intercambio - Episodio 22	2021-02-27	Canonico	\N	\N	\N	\N	\N
2559	56	4	23	Amaldicoados e Intercambio - Episodio 23	2021-03-06	Canonico	\N	\N	\N	\N	\N
2560	56	4	24	Amaldicoados e Intercambio - Episodio 24	2021-03-13	Canonico	\N	\N	\N	\N	\N
2561	57	4	25	Inventario Oculto e Incidente de Shibuya - Episodio 25	2023-07-06	Canonico	\N	\N	\N	\N	\N
2562	57	4	26	Inventario Oculto e Incidente de Shibuya - Episodio 26	2023-07-13	Canonico	\N	\N	\N	\N	\N
2563	57	4	27	Inventario Oculto e Incidente de Shibuya - Episodio 27	2023-07-20	Canonico	\N	\N	\N	\N	\N
2564	57	4	28	Inventario Oculto e Incidente de Shibuya - Episodio 28	2023-07-27	Canonico	\N	\N	\N	\N	\N
2565	57	4	29	Inventario Oculto e Incidente de Shibuya - Episodio 29	2023-08-03	Canonico	\N	\N	\N	\N	\N
2566	57	4	30	Inventario Oculto e Incidente de Shibuya - Episodio 30	2023-08-10	Canonico	\N	\N	\N	\N	\N
2567	57	4	31	Inventario Oculto e Incidente de Shibuya - Episodio 31	2023-08-17	Canonico	\N	\N	\N	\N	\N
2568	57	4	32	Inventario Oculto e Incidente de Shibuya - Episodio 32	2023-08-24	Canonico	\N	\N	\N	\N	\N
2569	57	4	33	Inventario Oculto e Incidente de Shibuya - Episodio 33	2023-08-31	Canonico	\N	\N	\N	\N	\N
2570	57	4	34	Inventario Oculto e Incidente de Shibuya - Episodio 34	2023-09-07	Canonico	\N	\N	\N	\N	\N
2571	57	4	35	Inventario Oculto e Incidente de Shibuya - Episodio 35	2023-09-14	Canonico	\N	\N	\N	\N	\N
2572	57	4	36	Inventario Oculto e Incidente de Shibuya - Episodio 36	2023-09-21	Canonico	\N	\N	\N	\N	\N
2573	57	4	37	Inventario Oculto e Incidente de Shibuya - Episodio 37	2023-09-28	Canonico	\N	\N	\N	\N	\N
2574	57	4	38	Inventario Oculto e Incidente de Shibuya - Episodio 38	2023-10-05	Canonico	\N	\N	\N	\N	\N
2575	57	4	39	Inventario Oculto e Incidente de Shibuya - Episodio 39	2023-10-12	Canonico	\N	\N	\N	\N	\N
2576	57	4	40	Inventario Oculto e Incidente de Shibuya - Episodio 40	2023-10-19	Canonico	\N	\N	\N	\N	\N
2577	57	4	41	Inventario Oculto e Incidente de Shibuya - Episodio 41	2023-10-26	Canonico	\N	\N	\N	\N	\N
2578	57	4	42	Inventario Oculto e Incidente de Shibuya - Episodio 42	2023-11-02	Canonico	\N	\N	\N	\N	\N
2579	57	4	43	Inventario Oculto e Incidente de Shibuya - Episodio 43	2023-11-09	Canonico	\N	\N	\N	\N	\N
2580	57	4	44	Inventario Oculto e Incidente de Shibuya - Episodio 44	2023-11-16	Canonico	\N	\N	\N	\N	\N
2581	57	4	45	Inventario Oculto e Incidente de Shibuya - Episodio 45	2023-11-23	Canonico	\N	\N	\N	\N	\N
2582	57	4	46	Inventario Oculto e Incidente de Shibuya - Episodio 46	2023-11-30	Canonico	\N	\N	\N	\N	\N
2583	57	4	47	Inventario Oculto e Incidente de Shibuya - Episodio 47	2023-12-07	Canonico	\N	\N	\N	\N	\N
2584	58	2	1	Treinamento Infantil e Saga Yasha - Episodio 1	2001-01-08	Canonico	\N	\N	\N	\N	\N
2585	58	2	2	Treinamento Infantil e Saga Yasha - Episodio 2	2001-01-15	Canonico	\N	\N	\N	\N	\N
2586	58	2	3	Treinamento Infantil e Saga Yasha - Episodio 3	2001-01-22	Canonico	\N	\N	\N	\N	\N
2587	58	2	4	Treinamento Infantil e Saga Yasha - Episodio 4	2001-01-29	Canonico	\N	\N	\N	\N	\N
2588	58	2	5	Treinamento Infantil e Saga Yasha - Episodio 5	2001-02-05	Canonico	\N	\N	\N	\N	\N
2589	58	2	6	Treinamento Infantil e Saga Yasha - Episodio 6	2001-02-12	Canonico	\N	\N	\N	\N	\N
2590	58	2	7	Treinamento Infantil e Saga Yasha - Episodio 7	2001-02-19	Canonico	\N	\N	\N	\N	\N
2591	58	2	8	Treinamento Infantil e Saga Yasha - Episodio 8	2001-02-26	Canonico	\N	\N	\N	\N	\N
2592	58	2	9	Treinamento Infantil e Saga Yasha - Episodio 9	2001-03-05	Canonico	\N	\N	\N	\N	\N
2593	58	2	10	Treinamento Infantil e Saga Yasha - Episodio 10	2001-03-12	Canonico	\N	\N	\N	\N	\N
2594	58	2	11	Treinamento Infantil e Saga Yasha - Episodio 11	2001-03-19	Canonico	\N	\N	\N	\N	\N
2595	58	2	12	Treinamento Infantil e Saga Yasha - Episodio 12	2001-03-26	Canonico	\N	\N	\N	\N	\N
2596	58	2	13	Treinamento Infantil e Saga Yasha - Episodio 13	2001-04-02	Canonico	\N	\N	\N	\N	\N
2597	58	2	14	Treinamento Infantil e Saga Yasha - Episodio 14	2001-04-09	Canonico	\N	\N	\N	\N	\N
2598	58	2	15	Treinamento Infantil e Saga Yasha - Episodio 15	2001-04-16	Canonico	\N	\N	\N	\N	\N
2599	58	2	16	Treinamento Infantil e Saga Yasha - Episodio 16	2001-04-23	Canonico	\N	\N	\N	\N	\N
2600	58	2	17	Treinamento Infantil e Saga Yasha - Episodio 17	2001-04-30	Canonico	\N	\N	\N	\N	\N
2601	58	2	18	Treinamento Infantil e Saga Yasha - Episodio 18	2001-05-07	Canonico	\N	\N	\N	\N	\N
2602	58	2	19	Treinamento Infantil e Saga Yasha - Episodio 19	2001-05-14	Canonico	\N	\N	\N	\N	\N
2603	58	2	20	Treinamento Infantil e Saga Yasha - Episodio 20	2001-05-21	Canonico	\N	\N	\N	\N	\N
2604	58	2	21	Treinamento Infantil e Saga Yasha - Episodio 21	2001-05-28	Canonico	\N	\N	\N	\N	\N
2605	58	2	22	Treinamento Infantil e Saga Yasha - Episodio 22	2001-06-04	Canonico	\N	\N	\N	\N	\N
2606	58	2	23	Treinamento Infantil e Saga Yasha - Episodio 23	2001-06-11	Canonico	\N	\N	\N	\N	\N
2607	58	2	24	Treinamento Infantil e Saga Yasha - Episodio 24	2001-06-18	Canonico	\N	\N	\N	\N	\N
2608	59	2	25	Torneio Maximo Subterraneo - Episodio 25	2001-07-09	Canonico	\N	\N	\N	\N	\N
2609	59	2	26	Torneio Maximo Subterraneo - Episodio 26	2001-07-16	Canonico	\N	\N	\N	\N	\N
2610	59	2	27	Torneio Maximo Subterraneo - Episodio 27	2001-07-23	Canonico	\N	\N	\N	\N	\N
2611	59	2	28	Torneio Maximo Subterraneo - Episodio 28	2001-07-30	Canonico	\N	\N	\N	\N	\N
2612	59	2	29	Torneio Maximo Subterraneo - Episodio 29	2001-08-06	Canonico	\N	\N	\N	\N	\N
2613	59	2	30	Torneio Maximo Subterraneo - Episodio 30	2001-08-13	Canonico	\N	\N	\N	\N	\N
2614	59	2	31	Torneio Maximo Subterraneo - Episodio 31	2001-08-20	Canonico	\N	\N	\N	\N	\N
2615	59	2	32	Torneio Maximo Subterraneo - Episodio 32	2001-08-27	Canonico	\N	\N	\N	\N	\N
2616	59	2	33	Torneio Maximo Subterraneo - Episodio 33	2001-09-03	Canonico	\N	\N	\N	\N	\N
2617	59	2	34	Torneio Maximo Subterraneo - Episodio 34	2001-09-10	Canonico	\N	\N	\N	\N	\N
2618	59	2	35	Torneio Maximo Subterraneo - Episodio 35	2001-09-17	Canonico	\N	\N	\N	\N	\N
2619	59	2	36	Torneio Maximo Subterraneo - Episodio 36	2001-09-24	Canonico	\N	\N	\N	\N	\N
2620	59	2	37	Torneio Maximo Subterraneo - Episodio 37	2001-10-01	Canonico	\N	\N	\N	\N	\N
2621	59	2	38	Torneio Maximo Subterraneo - Episodio 38	2001-10-08	Canonico	\N	\N	\N	\N	\N
2622	59	2	39	Torneio Maximo Subterraneo - Episodio 39	2001-10-15	Canonico	\N	\N	\N	\N	\N
2623	59	2	40	Torneio Maximo Subterraneo - Episodio 40	2001-10-22	Canonico	\N	\N	\N	\N	\N
2624	59	2	41	Torneio Maximo Subterraneo - Episodio 41	2001-10-29	Canonico	\N	\N	\N	\N	\N
2625	59	2	42	Torneio Maximo Subterraneo - Episodio 42	2001-11-05	Canonico	\N	\N	\N	\N	\N
2626	59	2	43	Torneio Maximo Subterraneo - Episodio 43	2001-11-12	Canonico	\N	\N	\N	\N	\N
2627	59	2	44	Torneio Maximo Subterraneo - Episodio 44	2001-11-19	Canonico	\N	\N	\N	\N	\N
2628	59	2	45	Torneio Maximo Subterraneo - Episodio 45	2001-11-26	Canonico	\N	\N	\N	\N	\N
2629	59	2	46	Torneio Maximo Subterraneo - Episodio 46	2001-12-03	Canonico	\N	\N	\N	\N	\N
2630	59	2	47	Torneio Maximo Subterraneo - Episodio 47	2001-12-10	Canonico	\N	\N	\N	\N	\N
2631	59	2	48	Torneio Maximo Subterraneo - Episodio 48	2001-12-17	Canonico	\N	\N	\N	\N	\N
2632	60	2	1	Reino dos Duelistas - Episodio 1	2000-04-18	Canonico	\N	\N	\N	\N	\N
2633	60	2	2	Reino dos Duelistas - Episodio 2	2000-04-25	Canonico	\N	\N	\N	\N	\N
2634	60	2	3	Reino dos Duelistas - Episodio 3	2000-05-02	Canonico	\N	\N	\N	\N	\N
2635	60	2	4	Reino dos Duelistas - Episodio 4	2000-05-09	Canonico	\N	\N	\N	\N	\N
2636	60	2	5	Reino dos Duelistas - Episodio 5	2000-05-16	Canonico	\N	\N	\N	\N	\N
2637	60	2	6	Reino dos Duelistas - Episodio 6	2000-05-23	Filler	\N	\N	\N	\N	\N
2638	60	2	7	Reino dos Duelistas - Episodio 7	2000-05-30	Canonico	\N	\N	\N	\N	\N
2639	60	2	8	Reino dos Duelistas - Episodio 8	2000-06-06	Canonico	\N	\N	\N	\N	\N
2640	60	2	9	Reino dos Duelistas - Episodio 9	2000-06-13	Canonico	\N	\N	\N	\N	\N
2641	60	2	10	Reino dos Duelistas - Episodio 10	2000-06-20	Canonico	\N	\N	\N	\N	\N
2642	60	2	11	Reino dos Duelistas - Episodio 11	2000-06-27	Canonico	\N	\N	\N	\N	\N
2643	60	2	12	Reino dos Duelistas - Episodio 12	2000-07-04	Canonico	\N	\N	\N	\N	\N
2644	60	2	13	Reino dos Duelistas - Episodio 13	2000-07-11	Canonico	\N	\N	\N	\N	\N
2645	60	2	14	Reino dos Duelistas - Episodio 14	2000-07-18	Canonico	\N	\N	\N	\N	\N
3022	70	5	167	Stone Ocean - Episodio 167	2022-03-09	Canonico	\N	\N	\N	\N	\N
2646	60	2	15	Reino dos Duelistas - Episodio 15	2000-07-25	Canonico	\N	\N	\N	\N	\N
2647	60	2	16	Reino dos Duelistas - Episodio 16	2000-08-01	Canonico	\N	\N	\N	\N	\N
2648	60	2	17	Reino dos Duelistas - Episodio 17	2000-08-08	Canonico	\N	\N	\N	\N	\N
2649	60	2	18	Reino dos Duelistas - Episodio 18	2000-08-15	Canonico	\N	\N	\N	\N	\N
2650	60	2	19	Reino dos Duelistas - Episodio 19	2000-08-22	Canonico	\N	\N	\N	\N	\N
2651	60	2	20	Reino dos Duelistas - Episodio 20	2000-08-29	Canonico	\N	\N	\N	\N	\N
2652	60	2	21	Reino dos Duelistas - Episodio 21	2000-09-05	Canonico	\N	\N	\N	\N	\N
2653	60	2	22	Reino dos Duelistas - Episodio 22	2000-09-12	Canonico	\N	\N	\N	\N	\N
2654	60	2	23	Reino dos Duelistas - Episodio 23	2000-09-19	Canonico	\N	\N	\N	\N	\N
2655	60	2	24	Reino dos Duelistas - Episodio 24	2000-09-26	Canonico	\N	\N	\N	\N	\N
2656	60	2	25	Reino dos Duelistas - Episodio 25	2000-10-03	Canonico	\N	\N	\N	\N	\N
2657	60	2	26	Reino dos Duelistas - Episodio 26	2000-10-10	Canonico	\N	\N	\N	\N	\N
2658	60	2	27	Reino dos Duelistas - Episodio 27	2000-10-17	Canonico	\N	\N	\N	\N	\N
2659	60	2	28	Reino dos Duelistas - Episodio 28	2000-10-24	Canonico	\N	\N	\N	\N	\N
2660	60	2	29	Reino dos Duelistas - Episodio 29	2000-10-31	Canonico	\N	\N	\N	\N	\N
2661	60	2	30	Reino dos Duelistas - Episodio 30	2000-11-07	Canonico	\N	\N	\N	\N	\N
2662	60	2	31	Reino dos Duelistas - Episodio 31	2000-11-14	Canonico	\N	\N	\N	\N	\N
2663	60	2	32	Reino dos Duelistas - Episodio 32	2000-11-21	Canonico	\N	\N	\N	\N	\N
2664	60	2	33	Reino dos Duelistas - Episodio 33	2000-11-28	Canonico	\N	\N	\N	\N	\N
2665	60	2	34	Reino dos Duelistas - Episodio 34	2000-12-05	Canonico	\N	\N	\N	\N	\N
2666	60	2	35	Reino dos Duelistas - Episodio 35	2000-12-12	Canonico	\N	\N	\N	\N	\N
2667	60	2	36	Reino dos Duelistas - Episodio 36	2000-12-19	Canonico	\N	\N	\N	\N	\N
2668	60	2	37	Reino dos Duelistas - Episodio 37	2000-12-26	Canonico	\N	\N	\N	\N	\N
2669	60	2	38	Reino dos Duelistas - Episodio 38	2001-01-02	Canonico	\N	\N	\N	\N	\N
2670	60	2	39	Reino dos Duelistas - Episodio 39	2001-01-09	Canonico	\N	\N	\N	\N	\N
2671	60	2	40	Reino dos Duelistas - Episodio 40	2001-01-16	Filler	\N	\N	\N	\N	\N
2672	60	2	41	Reino dos Duelistas - Episodio 41	2001-01-23	Filler	\N	\N	\N	\N	\N
2673	60	2	42	Reino dos Duelistas - Episodio 42	2001-01-30	Canonico	\N	\N	\N	\N	\N
2674	60	2	43	Reino dos Duelistas - Episodio 43	2001-02-06	Canonico	\N	\N	\N	\N	\N
2675	60	2	44	Reino dos Duelistas - Episodio 44	2001-02-13	Canonico	\N	\N	\N	\N	\N
2676	60	2	45	Reino dos Duelistas - Episodio 45	2001-02-20	Canonico	\N	\N	\N	\N	\N
2677	60	2	46	Reino dos Duelistas - Episodio 46	2001-02-27	Canonico	\N	\N	\N	\N	\N
2678	60	2	47	Reino dos Duelistas - Episodio 47	2001-03-06	Canonico	\N	\N	\N	\N	\N
2679	60	2	48	Reino dos Duelistas - Episodio 48	2001-03-13	Canonico	\N	\N	\N	\N	\N
2680	60	2	49	Reino dos Duelistas - Episodio 49	2001-03-20	Canonico	\N	\N	\N	\N	\N
2681	60	2	50	Reino dos Duelistas - Episodio 50	2001-03-27	Canonico	\N	\N	\N	\N	\N
2682	60	2	51	Reino dos Duelistas - Episodio 51	2001-04-03	Canonico	\N	\N	\N	\N	\N
2683	61	2	52	Cidade das Batalhas - Episodio 52	2001-04-17	Canonico	\N	\N	\N	\N	\N
2684	61	2	53	Cidade das Batalhas - Episodio 53	2001-04-24	Canonico	\N	\N	\N	\N	\N
2685	61	2	54	Cidade das Batalhas - Episodio 54	2001-05-01	Canonico	\N	\N	\N	\N	\N
2686	61	2	55	Cidade das Batalhas - Episodio 55	2001-05-08	Canonico	\N	\N	\N	\N	\N
2687	61	2	56	Cidade das Batalhas - Episodio 56	2001-05-15	Canonico	\N	\N	\N	\N	\N
2688	61	2	57	Cidade das Batalhas - Episodio 57	2001-05-22	Canonico	\N	\N	\N	\N	\N
2689	61	2	58	Cidade das Batalhas - Episodio 58	2001-05-29	Canonico	\N	\N	\N	\N	\N
2690	61	2	59	Cidade das Batalhas - Episodio 59	2001-06-05	Canonico	\N	\N	\N	\N	\N
2691	61	2	60	Cidade das Batalhas - Episodio 60	2001-06-12	Canonico	\N	\N	\N	\N	\N
2692	61	2	61	Cidade das Batalhas - Episodio 61	2001-06-19	Canonico	\N	\N	\N	\N	\N
2693	61	2	62	Cidade das Batalhas - Episodio 62	2001-06-26	Canonico	\N	\N	\N	\N	\N
2694	61	2	63	Cidade das Batalhas - Episodio 63	2001-07-03	Canonico	\N	\N	\N	\N	\N
2695	61	2	64	Cidade das Batalhas - Episodio 64	2001-07-10	Canonico	\N	\N	\N	\N	\N
2696	61	2	65	Cidade das Batalhas - Episodio 65	2001-07-17	Canonico	\N	\N	\N	\N	\N
2697	61	2	66	Cidade das Batalhas - Episodio 66	2001-07-24	Canonico	\N	\N	\N	\N	\N
2698	61	2	67	Cidade das Batalhas - Episodio 67	2001-07-31	Canonico	\N	\N	\N	\N	\N
2699	61	2	68	Cidade das Batalhas - Episodio 68	2001-08-07	Canonico	\N	\N	\N	\N	\N
2700	61	2	69	Cidade das Batalhas - Episodio 69	2001-08-14	Canonico	\N	\N	\N	\N	\N
2701	61	2	70	Cidade das Batalhas - Episodio 70	2001-08-21	Canonico	\N	\N	\N	\N	\N
2702	61	2	71	Cidade das Batalhas - Episodio 71	2001-08-28	Canonico	\N	\N	\N	\N	\N
2703	61	2	72	Cidade das Batalhas - Episodio 72	2001-09-04	Canonico	\N	\N	\N	\N	\N
2704	61	2	73	Cidade das Batalhas - Episodio 73	2001-09-11	Canonico	\N	\N	\N	\N	\N
2705	61	2	74	Cidade das Batalhas - Episodio 74	2001-09-18	Canonico	\N	\N	\N	\N	\N
2706	61	2	75	Cidade das Batalhas - Episodio 75	2001-09-25	Canonico	\N	\N	\N	\N	\N
2707	61	2	76	Cidade das Batalhas - Episodio 76	2001-10-02	Canonico	\N	\N	\N	\N	\N
2708	61	2	77	Cidade das Batalhas - Episodio 77	2001-10-09	Canonico	\N	\N	\N	\N	\N
2709	61	2	78	Cidade das Batalhas - Episodio 78	2001-10-16	Canonico	\N	\N	\N	\N	\N
2710	61	2	79	Cidade das Batalhas - Episodio 79	2001-10-23	Canonico	\N	\N	\N	\N	\N
2711	61	2	80	Cidade das Batalhas - Episodio 80	2001-10-30	Canonico	\N	\N	\N	\N	\N
2712	61	2	81	Cidade das Batalhas - Episodio 81	2001-11-06	Canonico	\N	\N	\N	\N	\N
2713	61	2	82	Cidade das Batalhas - Episodio 82	2001-11-13	Canonico	\N	\N	\N	\N	\N
2714	61	2	83	Cidade das Batalhas - Episodio 83	2001-11-20	Canonico	\N	\N	\N	\N	\N
2715	61	2	84	Cidade das Batalhas - Episodio 84	2001-11-27	Canonico	\N	\N	\N	\N	\N
2716	61	2	85	Cidade das Batalhas - Episodio 85	2001-12-04	Canonico	\N	\N	\N	\N	\N
2717	61	2	86	Cidade das Batalhas - Episodio 86	2001-12-11	Canonico	\N	\N	\N	\N	\N
2718	61	2	87	Cidade das Batalhas - Episodio 87	2001-12-18	Canonico	\N	\N	\N	\N	\N
2719	61	2	88	Cidade das Batalhas - Episodio 88	2001-12-25	Canonico	\N	\N	\N	\N	\N
2720	61	2	89	Cidade das Batalhas - Episodio 89	2002-01-01	Filler	\N	\N	\N	\N	\N
2721	61	2	90	Cidade das Batalhas - Episodio 90	2002-01-08	Canonico	\N	\N	\N	\N	\N
2722	61	2	91	Cidade das Batalhas - Episodio 91	2002-01-15	Canonico	\N	\N	\N	\N	\N
2723	61	2	92	Cidade das Batalhas - Episodio 92	2002-01-22	Canonico	\N	\N	\N	\N	\N
2724	61	2	93	Cidade das Batalhas - Episodio 93	2002-01-29	Canonico	\N	\N	\N	\N	\N
2725	61	2	94	Cidade das Batalhas - Episodio 94	2002-02-05	Canonico	\N	\N	\N	\N	\N
2726	61	2	95	Cidade das Batalhas - Episodio 95	2002-02-12	Canonico	\N	\N	\N	\N	\N
2727	61	2	96	Cidade das Batalhas - Episodio 96	2002-02-19	Canonico	\N	\N	\N	\N	\N
2728	61	2	97	Cidade das Batalhas - Episodio 97	2002-02-26	Canonico	\N	\N	\N	\N	\N
2729	62	2	98	Mundo Virtual de Noah - Episodio 98	2002-03-12	Filler	\N	\N	\N	\N	\N
2730	62	2	99	Mundo Virtual de Noah - Episodio 99	2002-03-19	Filler	\N	\N	\N	\N	\N
2731	62	2	100	Mundo Virtual de Noah - Episodio 100	2002-03-26	Filler	\N	\N	\N	\N	\N
2732	62	2	101	Mundo Virtual de Noah - Episodio 101	2002-04-02	Filler	\N	\N	\N	\N	\N
2733	62	2	102	Mundo Virtual de Noah - Episodio 102	2002-04-09	Filler	\N	\N	\N	\N	\N
2734	62	2	103	Mundo Virtual de Noah - Episodio 103	2002-04-16	Filler	\N	\N	\N	\N	\N
2735	62	2	104	Mundo Virtual de Noah - Episodio 104	2002-04-23	Filler	\N	\N	\N	\N	\N
2736	62	2	105	Mundo Virtual de Noah - Episodio 105	2002-04-30	Filler	\N	\N	\N	\N	\N
2737	62	2	106	Mundo Virtual de Noah - Episodio 106	2002-05-07	Filler	\N	\N	\N	\N	\N
2738	62	2	107	Mundo Virtual de Noah - Episodio 107	2002-05-14	Filler	\N	\N	\N	\N	\N
2739	62	2	108	Mundo Virtual de Noah - Episodio 108	2002-05-21	Filler	\N	\N	\N	\N	\N
2740	62	2	109	Mundo Virtual de Noah - Episodio 109	2002-05-28	Filler	\N	\N	\N	\N	\N
2741	62	2	110	Mundo Virtual de Noah - Episodio 110	2002-06-04	Filler	\N	\N	\N	\N	\N
2742	62	2	111	Mundo Virtual de Noah - Episodio 111	2002-06-11	Filler	\N	\N	\N	\N	\N
2743	62	2	112	Mundo Virtual de Noah - Episodio 112	2002-06-18	Filler	\N	\N	\N	\N	\N
2744	62	2	113	Mundo Virtual de Noah - Episodio 113	2002-06-25	Filler	\N	\N	\N	\N	\N
2745	62	2	114	Mundo Virtual de Noah - Episodio 114	2002-07-02	Filler	\N	\N	\N	\N	\N
2746	62	2	115	Mundo Virtual de Noah - Episodio 115	2002-07-09	Filler	\N	\N	\N	\N	\N
2747	62	2	116	Mundo Virtual de Noah - Episodio 116	2002-07-16	Filler	\N	\N	\N	\N	\N
2748	62	2	117	Mundo Virtual de Noah - Episodio 117	2002-07-23	Filler	\N	\N	\N	\N	\N
2749	62	2	118	Mundo Virtual de Noah - Episodio 118	2002-07-30	Filler	\N	\N	\N	\N	\N
2750	62	2	119	Mundo Virtual de Noah - Episodio 119	2002-08-06	Filler	\N	\N	\N	\N	\N
2751	62	2	120	Mundo Virtual de Noah - Episodio 120	2002-08-13	Filler	\N	\N	\N	\N	\N
2752	62	2	121	Mundo Virtual de Noah - Episodio 121	2002-08-20	Filler	\N	\N	\N	\N	\N
2753	63	2	122	Finais da Cidade das Batalhas - Episodio 122	2002-08-27	Canonico	\N	\N	\N	\N	\N
2754	63	2	123	Finais da Cidade das Batalhas - Episodio 123	2002-09-03	Canonico	\N	\N	\N	\N	\N
2755	63	2	124	Finais da Cidade das Batalhas - Episodio 124	2002-09-10	Canonico	\N	\N	\N	\N	\N
2756	63	2	125	Finais da Cidade das Batalhas - Episodio 125	2002-09-17	Canonico	\N	\N	\N	\N	\N
2757	63	2	126	Finais da Cidade das Batalhas - Episodio 126	2002-09-24	Canonico	\N	\N	\N	\N	\N
2758	63	2	127	Finais da Cidade das Batalhas - Episodio 127	2002-10-01	Canonico	\N	\N	\N	\N	\N
2759	63	2	128	Finais da Cidade das Batalhas - Episodio 128	2002-10-08	Canonico	\N	\N	\N	\N	\N
2760	63	2	129	Finais da Cidade das Batalhas - Episodio 129	2002-10-15	Canonico	\N	\N	\N	\N	\N
2761	63	2	130	Finais da Cidade das Batalhas - Episodio 130	2002-10-22	Canonico	\N	\N	\N	\N	\N
2762	63	2	131	Finais da Cidade das Batalhas - Episodio 131	2002-10-29	Canonico	\N	\N	\N	\N	\N
2763	63	2	132	Finais da Cidade das Batalhas - Episodio 132	2002-11-05	Canonico	\N	\N	\N	\N	\N
2764	63	2	133	Finais da Cidade das Batalhas - Episodio 133	2002-11-12	Canonico	\N	\N	\N	\N	\N
2765	63	2	134	Finais da Cidade das Batalhas - Episodio 134	2002-11-19	Canonico	\N	\N	\N	\N	\N
2766	63	2	135	Finais da Cidade das Batalhas - Episodio 135	2002-11-26	Canonico	\N	\N	\N	\N	\N
2767	63	2	136	Finais da Cidade das Batalhas - Episodio 136	2002-12-03	Canonico	\N	\N	\N	\N	\N
2768	63	2	137	Finais da Cidade das Batalhas - Episodio 137	2002-12-10	Canonico	\N	\N	\N	\N	\N
2769	63	2	138	Finais da Cidade das Batalhas - Episodio 138	2002-12-17	Canonico	\N	\N	\N	\N	\N
2770	63	2	139	Finais da Cidade das Batalhas - Episodio 139	2002-12-24	Canonico	\N	\N	\N	\N	\N
2771	63	2	140	Finais da Cidade das Batalhas - Episodio 140	2002-12-31	Canonico	\N	\N	\N	\N	\N
2772	63	2	141	Finais da Cidade das Batalhas - Episodio 141	2003-01-07	Canonico	\N	\N	\N	\N	\N
2773	63	2	142	Finais da Cidade das Batalhas - Episodio 142	2003-01-14	Canonico	\N	\N	\N	\N	\N
2774	63	2	143	Finais da Cidade das Batalhas - Episodio 143	2003-01-21	Canonico	\N	\N	\N	\N	\N
2775	63	2	144	Finais da Cidade das Batalhas - Episodio 144	2003-01-28	Canonico	\N	\N	\N	\N	\N
2776	64	2	145	Despertar dos Dragoes - Episodio 145	2003-02-18	Filler	\N	\N	\N	\N	\N
2777	64	2	146	Despertar dos Dragoes - Episodio 146	2003-02-25	Filler	\N	\N	\N	\N	\N
2778	64	2	147	Despertar dos Dragoes - Episodio 147	2003-03-04	Filler	\N	\N	\N	\N	\N
2779	64	2	148	Despertar dos Dragoes - Episodio 148	2003-03-11	Filler	\N	\N	\N	\N	\N
2780	64	2	149	Despertar dos Dragoes - Episodio 149	2003-03-18	Filler	\N	\N	\N	\N	\N
2781	64	2	150	Despertar dos Dragoes - Episodio 150	2003-03-25	Filler	\N	\N	\N	\N	\N
2782	64	2	151	Despertar dos Dragoes - Episodio 151	2003-04-01	Filler	\N	\N	\N	\N	\N
2783	64	2	152	Despertar dos Dragoes - Episodio 152	2003-04-08	Filler	\N	\N	\N	\N	\N
2784	64	2	153	Despertar dos Dragoes - Episodio 153	2003-04-15	Filler	\N	\N	\N	\N	\N
2785	64	2	154	Despertar dos Dragoes - Episodio 154	2003-04-22	Filler	\N	\N	\N	\N	\N
2786	64	2	155	Despertar dos Dragoes - Episodio 155	2003-04-29	Filler	\N	\N	\N	\N	\N
2787	64	2	156	Despertar dos Dragoes - Episodio 156	2003-05-06	Filler	\N	\N	\N	\N	\N
2788	64	2	157	Despertar dos Dragoes - Episodio 157	2003-05-13	Filler	\N	\N	\N	\N	\N
2789	64	2	158	Despertar dos Dragoes - Episodio 158	2003-05-20	Filler	\N	\N	\N	\N	\N
2790	64	2	159	Despertar dos Dragoes - Episodio 159	2003-05-27	Filler	\N	\N	\N	\N	\N
2791	64	2	160	Despertar dos Dragoes - Episodio 160	2003-06-03	Filler	\N	\N	\N	\N	\N
2792	64	2	161	Despertar dos Dragoes - Episodio 161	2003-06-10	Filler	\N	\N	\N	\N	\N
2793	64	2	162	Despertar dos Dragoes - Episodio 162	2003-06-17	Filler	\N	\N	\N	\N	\N
2794	64	2	163	Despertar dos Dragoes - Episodio 163	2003-06-24	Filler	\N	\N	\N	\N	\N
2795	64	2	164	Despertar dos Dragoes - Episodio 164	2003-07-01	Filler	\N	\N	\N	\N	\N
2796	64	2	165	Despertar dos Dragoes - Episodio 165	2003-07-08	Filler	\N	\N	\N	\N	\N
2797	64	2	166	Despertar dos Dragoes - Episodio 166	2003-07-15	Filler	\N	\N	\N	\N	\N
2798	64	2	167	Despertar dos Dragoes - Episodio 167	2003-07-22	Filler	\N	\N	\N	\N	\N
2799	64	2	168	Despertar dos Dragoes - Episodio 168	2003-07-29	Filler	\N	\N	\N	\N	\N
2800	64	2	169	Despertar dos Dragoes - Episodio 169	2003-08-05	Filler	\N	\N	\N	\N	\N
2801	64	2	170	Despertar dos Dragoes - Episodio 170	2003-08-12	Filler	\N	\N	\N	\N	\N
2802	64	2	171	Despertar dos Dragoes - Episodio 171	2003-08-19	Filler	\N	\N	\N	\N	\N
2803	64	2	172	Despertar dos Dragoes - Episodio 172	2003-08-26	Filler	\N	\N	\N	\N	\N
2804	64	2	173	Despertar dos Dragoes - Episodio 173	2003-09-02	Filler	\N	\N	\N	\N	\N
2805	64	2	174	Despertar dos Dragoes - Episodio 174	2003-09-09	Filler	\N	\N	\N	\N	\N
2806	64	2	175	Despertar dos Dragoes - Episodio 175	2003-09-16	Filler	\N	\N	\N	\N	\N
2807	64	2	176	Despertar dos Dragoes - Episodio 176	2003-09-23	Filler	\N	\N	\N	\N	\N
2808	64	2	177	Despertar dos Dragoes - Episodio 177	2003-09-30	Filler	\N	\N	\N	\N	\N
2809	64	2	178	Despertar dos Dragoes - Episodio 178	2003-10-07	Filler	\N	\N	\N	\N	\N
2810	64	2	179	Despertar dos Dragoes - Episodio 179	2003-10-14	Filler	\N	\N	\N	\N	\N
2811	64	2	180	Despertar dos Dragoes - Episodio 180	2003-10-21	Filler	\N	\N	\N	\N	\N
2812	64	2	181	Despertar dos Dragoes - Episodio 181	2003-10-28	Filler	\N	\N	\N	\N	\N
2813	64	2	182	Despertar dos Dragoes - Episodio 182	2003-11-04	Filler	\N	\N	\N	\N	\N
2814	64	2	183	Despertar dos Dragoes - Episodio 183	2003-11-11	Filler	\N	\N	\N	\N	\N
2815	64	2	184	Despertar dos Dragoes - Episodio 184	2003-11-18	Filler	\N	\N	\N	\N	\N
2816	65	2	185	Memorias do Farao - Episodio 185	2003-12-24	Canonico	\N	\N	\N	\N	\N
2817	65	2	186	Memorias do Farao - Episodio 186	2003-12-31	Canonico	\N	\N	\N	\N	\N
2818	65	2	187	Memorias do Farao - Episodio 187	2004-01-07	Canonico	\N	\N	\N	\N	\N
2819	65	2	188	Memorias do Farao - Episodio 188	2004-01-14	Canonico	\N	\N	\N	\N	\N
2820	65	2	189	Memorias do Farao - Episodio 189	2004-01-21	Canonico	\N	\N	\N	\N	\N
2821	65	2	190	Memorias do Farao - Episodio 190	2004-01-28	Canonico	\N	\N	\N	\N	\N
2822	65	2	191	Memorias do Farao - Episodio 191	2004-02-04	Canonico	\N	\N	\N	\N	\N
2823	65	2	192	Memorias do Farao - Episodio 192	2004-02-11	Canonico	\N	\N	\N	\N	\N
2824	65	2	193	Memorias do Farao - Episodio 193	2004-02-18	Canonico	\N	\N	\N	\N	\N
2825	65	2	194	Memorias do Farao - Episodio 194	2004-02-25	Canonico	\N	\N	\N	\N	\N
2826	65	2	195	Memorias do Farao - Episodio 195	2004-03-03	Canonico	\N	\N	\N	\N	\N
2827	65	2	196	Memorias do Farao - Episodio 196	2004-03-10	Canonico	\N	\N	\N	\N	\N
2828	65	2	197	Memorias do Farao - Episodio 197	2004-03-17	Canonico	\N	\N	\N	\N	\N
2829	65	2	198	Memorias do Farao - Episodio 198	2004-03-24	Canonico	\N	\N	\N	\N	\N
2830	65	2	199	Memorias do Farao - Episodio 199	2004-03-31	Canonico	\N	\N	\N	\N	\N
2831	65	2	200	Memorias do Farao - Episodio 200	2004-04-07	Canonico	\N	\N	\N	\N	\N
2832	65	2	201	Memorias do Farao - Episodio 201	2004-04-14	Canonico	\N	\N	\N	\N	\N
2833	65	2	202	Memorias do Farao - Episodio 202	2004-04-21	Filler	\N	\N	\N	\N	\N
2834	65	2	203	Memorias do Farao - Episodio 203	2004-04-28	Canonico	\N	\N	\N	\N	\N
2835	65	2	204	Memorias do Farao - Episodio 204	2004-05-05	Canonico	\N	\N	\N	\N	\N
2836	65	2	205	Memorias do Farao - Episodio 205	2004-05-12	Canonico	\N	\N	\N	\N	\N
2837	65	2	206	Memorias do Farao - Episodio 206	2004-05-19	Canonico	\N	\N	\N	\N	\N
2838	65	2	207	Memorias do Farao - Episodio 207	2004-05-26	Filler	\N	\N	\N	\N	\N
2839	65	2	208	Memorias do Farao - Episodio 208	2004-06-02	Canonico	\N	\N	\N	\N	\N
2840	65	2	209	Memorias do Farao - Episodio 209	2004-06-09	Canonico	\N	\N	\N	\N	\N
2841	65	2	210	Memorias do Farao - Episodio 210	2004-06-16	Canonico	\N	\N	\N	\N	\N
2842	65	2	211	Memorias do Farao - Episodio 211	2004-06-23	Canonico	\N	\N	\N	\N	\N
2843	65	2	212	Memorias do Farao - Episodio 212	2004-06-30	Canonico	\N	\N	\N	\N	\N
2844	65	2	213	Memorias do Farao - Episodio 213	2004-07-07	Canonico	\N	\N	\N	\N	\N
2845	65	2	214	Memorias do Farao - Episodio 214	2004-07-14	Canonico	\N	\N	\N	\N	\N
2846	65	2	215	Memorias do Farao - Episodio 215	2004-07-21	Canonico	\N	\N	\N	\N	\N
2847	65	2	216	Memorias do Farao - Episodio 216	2004-07-28	Canonico	\N	\N	\N	\N	\N
2848	65	2	217	Memorias do Farao - Episodio 217	2004-08-04	Filler	\N	\N	\N	\N	\N
2849	65	2	218	Memorias do Farao - Episodio 218	2004-08-11	Canonico	\N	\N	\N	\N	\N
2850	65	2	219	Memorias do Farao - Episodio 219	2004-08-18	Canonico	\N	\N	\N	\N	\N
2851	65	2	220	Memorias do Farao - Episodio 220	2004-08-25	Canonico	\N	\N	\N	\N	\N
2852	65	2	221	Memorias do Farao - Episodio 221	2004-09-01	Canonico	\N	\N	\N	\N	\N
2853	65	2	222	Memorias do Farao - Episodio 222	2004-09-08	Canonico	\N	\N	\N	\N	\N
2854	65	2	223	Memorias do Farao - Episodio 223	2004-09-15	Canonico	\N	\N	\N	\N	\N
2855	65	2	224	Memorias do Farao - Episodio 224	2004-09-22	Canonico	\N	\N	\N	\N	\N
2856	66	5	1	Phantom Blood e Battle Tendency - Episodio 1	2012-10-06	Canonico	\N	\N	\N	\N	\N
2857	66	5	2	Phantom Blood e Battle Tendency - Episodio 2	2012-10-13	Canonico	\N	\N	\N	\N	\N
2858	66	5	3	Phantom Blood e Battle Tendency - Episodio 3	2012-10-20	Canonico	\N	\N	\N	\N	\N
2859	66	5	4	Phantom Blood e Battle Tendency - Episodio 4	2012-10-27	Canonico	\N	\N	\N	\N	\N
2860	66	5	5	Phantom Blood e Battle Tendency - Episodio 5	2012-11-03	Canonico	\N	\N	\N	\N	\N
2861	66	5	6	Phantom Blood e Battle Tendency - Episodio 6	2012-11-10	Canonico	\N	\N	\N	\N	\N
2862	66	5	7	Phantom Blood e Battle Tendency - Episodio 7	2012-11-17	Canonico	\N	\N	\N	\N	\N
2863	66	5	8	Phantom Blood e Battle Tendency - Episodio 8	2012-11-24	Canonico	\N	\N	\N	\N	\N
2864	66	5	9	Phantom Blood e Battle Tendency - Episodio 9	2012-12-01	Canonico	\N	\N	\N	\N	\N
2865	66	5	10	Phantom Blood e Battle Tendency - Episodio 10	2012-12-08	Canonico	\N	\N	\N	\N	\N
2866	66	5	11	Phantom Blood e Battle Tendency - Episodio 11	2012-12-15	Canonico	\N	\N	\N	\N	\N
2867	66	5	12	Phantom Blood e Battle Tendency - Episodio 12	2012-12-22	Canonico	\N	\N	\N	\N	\N
2868	66	5	13	Phantom Blood e Battle Tendency - Episodio 13	2012-12-29	Canonico	\N	\N	\N	\N	\N
2869	66	5	14	Phantom Blood e Battle Tendency - Episodio 14	2013-01-05	Canonico	\N	\N	\N	\N	\N
2870	66	5	15	Phantom Blood e Battle Tendency - Episodio 15	2013-01-12	Canonico	\N	\N	\N	\N	\N
2871	66	5	16	Phantom Blood e Battle Tendency - Episodio 16	2013-01-19	Canonico	\N	\N	\N	\N	\N
2872	66	5	17	Phantom Blood e Battle Tendency - Episodio 17	2013-01-26	Canonico	\N	\N	\N	\N	\N
2873	66	5	18	Phantom Blood e Battle Tendency - Episodio 18	2013-02-02	Canonico	\N	\N	\N	\N	\N
2874	66	5	19	Phantom Blood e Battle Tendency - Episodio 19	2013-02-09	Canonico	\N	\N	\N	\N	\N
2875	66	5	20	Phantom Blood e Battle Tendency - Episodio 20	2013-02-16	Canonico	\N	\N	\N	\N	\N
2876	66	5	21	Phantom Blood e Battle Tendency - Episodio 21	2013-02-23	Canonico	\N	\N	\N	\N	\N
2877	66	5	22	Phantom Blood e Battle Tendency - Episodio 22	2013-03-02	Canonico	\N	\N	\N	\N	\N
2878	66	5	23	Phantom Blood e Battle Tendency - Episodio 23	2013-03-09	Canonico	\N	\N	\N	\N	\N
2879	66	5	24	Phantom Blood e Battle Tendency - Episodio 24	2013-03-16	Canonico	\N	\N	\N	\N	\N
2880	66	5	25	Phantom Blood e Battle Tendency - Episodio 25	2013-03-23	Canonico	\N	\N	\N	\N	\N
2881	66	5	26	Phantom Blood e Battle Tendency - Episodio 26	2013-03-30	Canonico	\N	\N	\N	\N	\N
2882	67	5	27	Stardust Crusaders - Episodio 27	2014-04-05	Canonico	\N	\N	\N	\N	\N
2883	67	5	28	Stardust Crusaders - Episodio 28	2014-04-12	Canonico	\N	\N	\N	\N	\N
2884	67	5	29	Stardust Crusaders - Episodio 29	2014-04-19	Canonico	\N	\N	\N	\N	\N
2885	67	5	30	Stardust Crusaders - Episodio 30	2014-04-26	Canonico	\N	\N	\N	\N	\N
2886	67	5	31	Stardust Crusaders - Episodio 31	2014-05-03	Canonico	\N	\N	\N	\N	\N
2887	67	5	32	Stardust Crusaders - Episodio 32	2014-05-10	Canonico	\N	\N	\N	\N	\N
2888	67	5	33	Stardust Crusaders - Episodio 33	2014-05-17	Canonico	\N	\N	\N	\N	\N
2889	67	5	34	Stardust Crusaders - Episodio 34	2014-05-24	Canonico	\N	\N	\N	\N	\N
2890	67	5	35	Stardust Crusaders - Episodio 35	2014-05-31	Canonico	\N	\N	\N	\N	\N
2891	67	5	36	Stardust Crusaders - Episodio 36	2014-06-07	Canonico	\N	\N	\N	\N	\N
2892	67	5	37	Stardust Crusaders - Episodio 37	2014-06-14	Canonico	\N	\N	\N	\N	\N
2893	67	5	38	Stardust Crusaders - Episodio 38	2014-06-21	Canonico	\N	\N	\N	\N	\N
2894	67	5	39	Stardust Crusaders - Episodio 39	2014-06-28	Canonico	\N	\N	\N	\N	\N
2895	67	5	40	Stardust Crusaders - Episodio 40	2014-07-05	Canonico	\N	\N	\N	\N	\N
2896	67	5	41	Stardust Crusaders - Episodio 41	2014-07-12	Canonico	\N	\N	\N	\N	\N
2897	67	5	42	Stardust Crusaders - Episodio 42	2014-07-19	Canonico	\N	\N	\N	\N	\N
2898	67	5	43	Stardust Crusaders - Episodio 43	2014-07-26	Canonico	\N	\N	\N	\N	\N
2899	67	5	44	Stardust Crusaders - Episodio 44	2014-08-02	Canonico	\N	\N	\N	\N	\N
2900	67	5	45	Stardust Crusaders - Episodio 45	2014-08-09	Canonico	\N	\N	\N	\N	\N
2901	67	5	46	Stardust Crusaders - Episodio 46	2014-08-16	Canonico	\N	\N	\N	\N	\N
2902	67	5	47	Stardust Crusaders - Episodio 47	2014-08-23	Canonico	\N	\N	\N	\N	\N
2903	67	5	48	Stardust Crusaders - Episodio 48	2014-08-30	Canonico	\N	\N	\N	\N	\N
2904	67	5	49	Stardust Crusaders - Episodio 49	2014-09-06	Canonico	\N	\N	\N	\N	\N
2905	67	5	50	Stardust Crusaders - Episodio 50	2014-09-13	Canonico	\N	\N	\N	\N	\N
2906	67	5	51	Stardust Crusaders - Episodio 51	2014-09-20	Canonico	\N	\N	\N	\N	\N
2907	67	5	52	Stardust Crusaders - Episodio 52	2014-09-27	Canonico	\N	\N	\N	\N	\N
2908	67	5	53	Stardust Crusaders - Episodio 53	2014-10-04	Canonico	\N	\N	\N	\N	\N
2909	67	5	54	Stardust Crusaders - Episodio 54	2014-10-11	Canonico	\N	\N	\N	\N	\N
2910	67	5	55	Stardust Crusaders - Episodio 55	2014-10-18	Canonico	\N	\N	\N	\N	\N
2911	67	5	56	Stardust Crusaders - Episodio 56	2014-10-25	Canonico	\N	\N	\N	\N	\N
2912	67	5	57	Stardust Crusaders - Episodio 57	2014-11-01	Canonico	\N	\N	\N	\N	\N
2913	67	5	58	Stardust Crusaders - Episodio 58	2014-11-08	Canonico	\N	\N	\N	\N	\N
2914	67	5	59	Stardust Crusaders - Episodio 59	2014-11-15	Canonico	\N	\N	\N	\N	\N
2915	67	5	60	Stardust Crusaders - Episodio 60	2014-11-22	Canonico	\N	\N	\N	\N	\N
2916	67	5	61	Stardust Crusaders - Episodio 61	2014-11-29	Canonico	\N	\N	\N	\N	\N
2917	67	5	62	Stardust Crusaders - Episodio 62	2014-12-06	Canonico	\N	\N	\N	\N	\N
2918	67	5	63	Stardust Crusaders - Episodio 63	2014-12-13	Canonico	\N	\N	\N	\N	\N
2919	67	5	64	Stardust Crusaders - Episodio 64	2014-12-20	Canonico	\N	\N	\N	\N	\N
2920	67	5	65	Stardust Crusaders - Episodio 65	2014-12-27	Canonico	\N	\N	\N	\N	\N
2921	67	5	66	Stardust Crusaders - Episodio 66	2015-01-03	Canonico	\N	\N	\N	\N	\N
2922	67	5	67	Stardust Crusaders - Episodio 67	2015-01-10	Canonico	\N	\N	\N	\N	\N
2923	67	5	68	Stardust Crusaders - Episodio 68	2015-01-17	Canonico	\N	\N	\N	\N	\N
2924	67	5	69	Stardust Crusaders - Episodio 69	2015-01-24	Canonico	\N	\N	\N	\N	\N
2925	67	5	70	Stardust Crusaders - Episodio 70	2015-01-31	Canonico	\N	\N	\N	\N	\N
2926	67	5	71	Stardust Crusaders - Episodio 71	2015-02-07	Canonico	\N	\N	\N	\N	\N
2927	67	5	72	Stardust Crusaders - Episodio 72	2015-02-14	Canonico	\N	\N	\N	\N	\N
2928	67	5	73	Stardust Crusaders - Episodio 73	2015-02-21	Canonico	\N	\N	\N	\N	\N
2929	67	5	74	Stardust Crusaders - Episodio 74	2015-02-28	Canonico	\N	\N	\N	\N	\N
2930	68	5	75	Diamond is Unbreakable - Episodio 75	2016-04-02	Canonico	\N	\N	\N	\N	\N
2931	68	5	76	Diamond is Unbreakable - Episodio 76	2016-04-09	Canonico	\N	\N	\N	\N	\N
2932	68	5	77	Diamond is Unbreakable - Episodio 77	2016-04-16	Canonico	\N	\N	\N	\N	\N
2933	68	5	78	Diamond is Unbreakable - Episodio 78	2016-04-23	Canonico	\N	\N	\N	\N	\N
2934	68	5	79	Diamond is Unbreakable - Episodio 79	2016-04-30	Canonico	\N	\N	\N	\N	\N
2935	68	5	80	Diamond is Unbreakable - Episodio 80	2016-05-07	Canonico	\N	\N	\N	\N	\N
2936	68	5	81	Diamond is Unbreakable - Episodio 81	2016-05-14	Canonico	\N	\N	\N	\N	\N
2937	68	5	82	Diamond is Unbreakable - Episodio 82	2016-05-21	Canonico	\N	\N	\N	\N	\N
2938	68	5	83	Diamond is Unbreakable - Episodio 83	2016-05-28	Canonico	\N	\N	\N	\N	\N
2939	68	5	84	Diamond is Unbreakable - Episodio 84	2016-06-04	Canonico	\N	\N	\N	\N	\N
2940	68	5	85	Diamond is Unbreakable - Episodio 85	2016-06-11	Canonico	\N	\N	\N	\N	\N
2941	68	5	86	Diamond is Unbreakable - Episodio 86	2016-06-18	Canonico	\N	\N	\N	\N	\N
2942	68	5	87	Diamond is Unbreakable - Episodio 87	2016-06-25	Canonico	\N	\N	\N	\N	\N
2943	68	5	88	Diamond is Unbreakable - Episodio 88	2016-07-02	Canonico	\N	\N	\N	\N	\N
2944	68	5	89	Diamond is Unbreakable - Episodio 89	2016-07-09	Canonico	\N	\N	\N	\N	\N
2945	68	5	90	Diamond is Unbreakable - Episodio 90	2016-07-16	Canonico	\N	\N	\N	\N	\N
2946	68	5	91	Diamond is Unbreakable - Episodio 91	2016-07-23	Canonico	\N	\N	\N	\N	\N
2947	68	5	92	Diamond is Unbreakable - Episodio 92	2016-07-30	Canonico	\N	\N	\N	\N	\N
2948	68	5	93	Diamond is Unbreakable - Episodio 93	2016-08-06	Canonico	\N	\N	\N	\N	\N
2949	68	5	94	Diamond is Unbreakable - Episodio 94	2016-08-13	Canonico	\N	\N	\N	\N	\N
2950	68	5	95	Diamond is Unbreakable - Episodio 95	2016-08-20	Canonico	\N	\N	\N	\N	\N
2951	68	5	96	Diamond is Unbreakable - Episodio 96	2016-08-27	Canonico	\N	\N	\N	\N	\N
2952	68	5	97	Diamond is Unbreakable - Episodio 97	2016-09-03	Canonico	\N	\N	\N	\N	\N
2953	68	5	98	Diamond is Unbreakable - Episodio 98	2016-09-10	Canonico	\N	\N	\N	\N	\N
2954	68	5	99	Diamond is Unbreakable - Episodio 99	2016-09-17	Canonico	\N	\N	\N	\N	\N
2955	68	5	100	Diamond is Unbreakable - Episodio 100	2016-09-24	Canonico	\N	\N	\N	\N	\N
2956	68	5	101	Diamond is Unbreakable - Episodio 101	2016-10-01	Canonico	\N	\N	\N	\N	\N
2957	68	5	102	Diamond is Unbreakable - Episodio 102	2016-10-08	Canonico	\N	\N	\N	\N	\N
2958	68	5	103	Diamond is Unbreakable - Episodio 103	2016-10-15	Canonico	\N	\N	\N	\N	\N
2959	68	5	104	Diamond is Unbreakable - Episodio 104	2016-10-22	Canonico	\N	\N	\N	\N	\N
2960	68	5	105	Diamond is Unbreakable - Episodio 105	2016-10-29	Canonico	\N	\N	\N	\N	\N
2961	68	5	106	Diamond is Unbreakable - Episodio 106	2016-11-05	Canonico	\N	\N	\N	\N	\N
2962	68	5	107	Diamond is Unbreakable - Episodio 107	2016-11-12	Canonico	\N	\N	\N	\N	\N
2963	68	5	108	Diamond is Unbreakable - Episodio 108	2016-11-19	Canonico	\N	\N	\N	\N	\N
2964	68	5	109	Diamond is Unbreakable - Episodio 109	2016-11-26	Canonico	\N	\N	\N	\N	\N
2965	68	5	110	Diamond is Unbreakable - Episodio 110	2016-12-03	Canonico	\N	\N	\N	\N	\N
2966	68	5	111	Diamond is Unbreakable - Episodio 111	2016-12-10	Canonico	\N	\N	\N	\N	\N
2967	68	5	112	Diamond is Unbreakable - Episodio 112	2016-12-17	Canonico	\N	\N	\N	\N	\N
2968	68	5	113	Diamond is Unbreakable - Episodio 113	2016-12-24	Canonico	\N	\N	\N	\N	\N
2969	69	5	114	Golden Wind - Episodio 114	2018-10-06	Canonico	\N	\N	\N	\N	\N
2970	69	5	115	Golden Wind - Episodio 115	2018-10-13	Canonico	\N	\N	\N	\N	\N
2971	69	5	116	Golden Wind - Episodio 116	2018-10-20	Canonico	\N	\N	\N	\N	\N
2972	69	5	117	Golden Wind - Episodio 117	2018-10-27	Canonico	\N	\N	\N	\N	\N
2973	69	5	118	Golden Wind - Episodio 118	2018-11-03	Canonico	\N	\N	\N	\N	\N
2974	69	5	119	Golden Wind - Episodio 119	2018-11-10	Canonico	\N	\N	\N	\N	\N
2975	69	5	120	Golden Wind - Episodio 120	2018-11-17	Canonico	\N	\N	\N	\N	\N
2976	69	5	121	Golden Wind - Episodio 121	2018-11-24	Canonico	\N	\N	\N	\N	\N
2977	69	5	122	Golden Wind - Episodio 122	2018-12-01	Canonico	\N	\N	\N	\N	\N
2978	69	5	123	Golden Wind - Episodio 123	2018-12-08	Canonico	\N	\N	\N	\N	\N
2979	69	5	124	Golden Wind - Episodio 124	2018-12-15	Canonico	\N	\N	\N	\N	\N
2980	69	5	125	Golden Wind - Episodio 125	2018-12-22	Canonico	\N	\N	\N	\N	\N
2981	69	5	126	Golden Wind - Episodio 126	2018-12-29	Canonico	\N	\N	\N	\N	\N
2982	69	5	127	Golden Wind - Episodio 127	2019-01-05	Canonico	\N	\N	\N	\N	\N
2983	69	5	128	Golden Wind - Episodio 128	2019-01-12	Canonico	\N	\N	\N	\N	\N
2984	69	5	129	Golden Wind - Episodio 129	2019-01-19	Canonico	\N	\N	\N	\N	\N
2985	69	5	130	Golden Wind - Episodio 130	2019-01-26	Canonico	\N	\N	\N	\N	\N
2986	69	5	131	Golden Wind - Episodio 131	2019-02-02	Canonico	\N	\N	\N	\N	\N
2987	69	5	132	Golden Wind - Episodio 132	2019-02-09	Canonico	\N	\N	\N	\N	\N
2988	69	5	133	Golden Wind - Episodio 133	2019-02-16	Canonico	\N	\N	\N	\N	\N
2989	69	5	134	Golden Wind - Episodio 134	2019-02-23	Canonico	\N	\N	\N	\N	\N
2990	69	5	135	Golden Wind - Episodio 135	2019-03-02	Canonico	\N	\N	\N	\N	\N
2991	69	5	136	Golden Wind - Episodio 136	2019-03-09	Canonico	\N	\N	\N	\N	\N
2992	69	5	137	Golden Wind - Episodio 137	2019-03-16	Canonico	\N	\N	\N	\N	\N
2993	69	5	138	Golden Wind - Episodio 138	2019-03-23	Canonico	\N	\N	\N	\N	\N
2994	69	5	139	Golden Wind - Episodio 139	2019-03-30	Canonico	\N	\N	\N	\N	\N
2995	69	5	140	Golden Wind - Episodio 140	2019-04-06	Canonico	\N	\N	\N	\N	\N
2996	69	5	141	Golden Wind - Episodio 141	2019-04-13	Canonico	\N	\N	\N	\N	\N
2997	69	5	142	Golden Wind - Episodio 142	2019-04-20	Canonico	\N	\N	\N	\N	\N
2998	69	5	143	Golden Wind - Episodio 143	2019-04-27	Canonico	\N	\N	\N	\N	\N
2999	69	5	144	Golden Wind - Episodio 144	2019-05-04	Canonico	\N	\N	\N	\N	\N
3000	69	5	145	Golden Wind - Episodio 145	2019-05-11	Canonico	\N	\N	\N	\N	\N
3001	69	5	146	Golden Wind - Episodio 146	2019-05-18	Canonico	\N	\N	\N	\N	\N
3002	69	5	147	Golden Wind - Episodio 147	2019-05-25	Canonico	\N	\N	\N	\N	\N
3003	69	5	148	Golden Wind - Episodio 148	2019-06-01	Canonico	\N	\N	\N	\N	\N
3004	69	5	149	Golden Wind - Episodio 149	2019-06-08	Canonico	\N	\N	\N	\N	\N
3005	69	5	150	Golden Wind - Episodio 150	2019-06-15	Canonico	\N	\N	\N	\N	\N
3006	69	5	151	Golden Wind - Episodio 151	2019-06-22	Canonico	\N	\N	\N	\N	\N
3007	69	5	152	Golden Wind - Episodio 152	2019-06-29	Canonico	\N	\N	\N	\N	\N
3008	70	5	153	Stone Ocean - Episodio 153	2021-12-01	Canonico	\N	\N	\N	\N	\N
3009	70	5	154	Stone Ocean - Episodio 154	2021-12-08	Canonico	\N	\N	\N	\N	\N
3010	70	5	155	Stone Ocean - Episodio 155	2021-12-15	Canonico	\N	\N	\N	\N	\N
3011	70	5	156	Stone Ocean - Episodio 156	2021-12-22	Canonico	\N	\N	\N	\N	\N
3012	70	5	157	Stone Ocean - Episodio 157	2021-12-29	Canonico	\N	\N	\N	\N	\N
3013	70	5	158	Stone Ocean - Episodio 158	2022-01-05	Canonico	\N	\N	\N	\N	\N
3014	70	5	159	Stone Ocean - Episodio 159	2022-01-12	Canonico	\N	\N	\N	\N	\N
3015	70	5	160	Stone Ocean - Episodio 160	2022-01-19	Canonico	\N	\N	\N	\N	\N
3016	70	5	161	Stone Ocean - Episodio 161	2022-01-26	Canonico	\N	\N	\N	\N	\N
3017	70	5	162	Stone Ocean - Episodio 162	2022-02-02	Canonico	\N	\N	\N	\N	\N
3018	70	5	163	Stone Ocean - Episodio 163	2022-02-09	Canonico	\N	\N	\N	\N	\N
3019	70	5	164	Stone Ocean - Episodio 164	2022-02-16	Canonico	\N	\N	\N	\N	\N
3020	70	5	165	Stone Ocean - Episodio 165	2022-02-23	Canonico	\N	\N	\N	\N	\N
3021	70	5	166	Stone Ocean - Episodio 166	2022-03-02	Canonico	\N	\N	\N	\N	\N
3023	70	5	168	Stone Ocean - Episodio 168	2022-03-16	Canonico	\N	\N	\N	\N	\N
3024	70	5	169	Stone Ocean - Episodio 169	2022-03-23	Canonico	\N	\N	\N	\N	\N
3025	70	5	170	Stone Ocean - Episodio 170	2022-03-30	Canonico	\N	\N	\N	\N	\N
3026	70	5	171	Stone Ocean - Episodio 171	2022-04-06	Canonico	\N	\N	\N	\N	\N
3027	70	5	172	Stone Ocean - Episodio 172	2022-04-13	Canonico	\N	\N	\N	\N	\N
3028	70	5	173	Stone Ocean - Episodio 173	2022-04-20	Canonico	\N	\N	\N	\N	\N
3029	70	5	174	Stone Ocean - Episodio 174	2022-04-27	Canonico	\N	\N	\N	\N	\N
3030	70	5	175	Stone Ocean - Episodio 175	2022-05-04	Canonico	\N	\N	\N	\N	\N
3031	70	5	176	Stone Ocean - Episodio 176	2022-05-11	Canonico	\N	\N	\N	\N	\N
3032	70	5	177	Stone Ocean - Episodio 177	2022-05-18	Canonico	\N	\N	\N	\N	\N
3033	70	5	178	Stone Ocean - Episodio 178	2022-05-25	Canonico	\N	\N	\N	\N	\N
3034	70	5	179	Stone Ocean - Episodio 179	2022-06-01	Canonico	\N	\N	\N	\N	\N
3035	70	5	180	Stone Ocean - Episodio 180	2022-06-08	Canonico	\N	\N	\N	\N	\N
3036	70	5	181	Stone Ocean - Episodio 181	2022-06-15	Canonico	\N	\N	\N	\N	\N
3037	70	5	182	Stone Ocean - Episodio 182	2022-06-22	Canonico	\N	\N	\N	\N	\N
3038	70	5	183	Stone Ocean - Episodio 183	2022-06-29	Canonico	\N	\N	\N	\N	\N
3039	70	5	184	Stone Ocean - Episodio 184	2022-07-06	Canonico	\N	\N	\N	\N	\N
3040	70	5	185	Stone Ocean - Episodio 185	2022-07-13	Canonico	\N	\N	\N	\N	\N
3041	70	5	186	Stone Ocean - Episodio 186	2022-07-20	Canonico	\N	\N	\N	\N	\N
3042	70	5	187	Stone Ocean - Episodio 187	2022-07-27	Canonico	\N	\N	\N	\N	\N
3043	70	5	188	Stone Ocean - Episodio 188	2022-08-03	Canonico	\N	\N	\N	\N	\N
3044	70	5	189	Stone Ocean - Episodio 189	2022-08-10	Canonico	\N	\N	\N	\N	\N
3045	70	5	190	Stone Ocean - Episodio 190	2022-08-17	Canonico	\N	\N	\N	\N	\N
3046	71	6	1	Inicio no Shohoku e Jogos Treino - Episodio 1	1993-10-16	Canonico	\N	\N	\N	\N	\N
3047	71	6	2	Inicio no Shohoku e Jogos Treino - Episodio 2	1993-10-23	Canonico	\N	\N	\N	\N	\N
3048	71	6	3	Inicio no Shohoku e Jogos Treino - Episodio 3	1993-10-30	Canonico	\N	\N	\N	\N	\N
3049	71	6	4	Inicio no Shohoku e Jogos Treino - Episodio 4	1993-11-06	Canonico	\N	\N	\N	\N	\N
3050	71	6	5	Inicio no Shohoku e Jogos Treino - Episodio 5	1993-11-13	Canonico	\N	\N	\N	\N	\N
3051	71	6	6	Inicio no Shohoku e Jogos Treino - Episodio 6	1993-11-20	Canonico	\N	\N	\N	\N	\N
3052	71	6	7	Inicio no Shohoku e Jogos Treino - Episodio 7	1993-11-27	Canonico	\N	\N	\N	\N	\N
3053	71	6	8	Inicio no Shohoku e Jogos Treino - Episodio 8	1993-12-04	Canonico	\N	\N	\N	\N	\N
3054	71	6	9	Inicio no Shohoku e Jogos Treino - Episodio 9	1993-12-11	Canonico	\N	\N	\N	\N	\N
3055	71	6	10	Inicio no Shohoku e Jogos Treino - Episodio 10	1993-12-18	Canonico	\N	\N	\N	\N	\N
3056	71	6	11	Inicio no Shohoku e Jogos Treino - Episodio 11	1993-12-25	Canonico	\N	\N	\N	\N	\N
3057	71	6	12	Inicio no Shohoku e Jogos Treino - Episodio 12	1994-01-01	Canonico	\N	\N	\N	\N	\N
3058	71	6	13	Inicio no Shohoku e Jogos Treino - Episodio 13	1994-01-08	Canonico	\N	\N	\N	\N	\N
3059	71	6	14	Inicio no Shohoku e Jogos Treino - Episodio 14	1994-01-15	Canonico	\N	\N	\N	\N	\N
3060	71	6	15	Inicio no Shohoku e Jogos Treino - Episodio 15	1994-01-22	Canonico	\N	\N	\N	\N	\N
3061	71	6	16	Inicio no Shohoku e Jogos Treino - Episodio 16	1994-01-29	Canonico	\N	\N	\N	\N	\N
3062	71	6	17	Inicio no Shohoku e Jogos Treino - Episodio 17	1994-02-05	Canonico	\N	\N	\N	\N	\N
3063	71	6	18	Inicio no Shohoku e Jogos Treino - Episodio 18	1994-02-12	Canonico	\N	\N	\N	\N	\N
3064	71	6	19	Inicio no Shohoku e Jogos Treino - Episodio 19	1994-02-19	Canonico	\N	\N	\N	\N	\N
3065	71	6	20	Inicio no Shohoku e Jogos Treino - Episodio 20	1994-02-26	Canonico	\N	\N	\N	\N	\N
3066	71	6	21	Inicio no Shohoku e Jogos Treino - Episodio 21	1994-03-05	Canonico	\N	\N	\N	\N	\N
3067	71	6	22	Inicio no Shohoku e Jogos Treino - Episodio 22	1994-03-12	Canonico	\N	\N	\N	\N	\N
3068	71	6	23	Inicio no Shohoku e Jogos Treino - Episodio 23	1994-03-19	Canonico	\N	\N	\N	\N	\N
3069	71	6	24	Inicio no Shohoku e Jogos Treino - Episodio 24	1994-03-26	Canonico	\N	\N	\N	\N	\N
3070	71	6	25	Inicio no Shohoku e Jogos Treino - Episodio 25	1994-04-02	Canonico	\N	\N	\N	\N	\N
3071	71	6	26	Inicio no Shohoku e Jogos Treino - Episodio 26	1994-04-09	Canonico	\N	\N	\N	\N	\N
3072	71	6	27	Inicio no Shohoku e Jogos Treino - Episodio 27	1994-04-16	Canonico	\N	\N	\N	\N	\N
3073	71	6	28	Inicio no Shohoku e Jogos Treino - Episodio 28	1994-04-23	Canonico	\N	\N	\N	\N	\N
3074	71	6	29	Inicio no Shohoku e Jogos Treino - Episodio 29	1994-04-30	Canonico	\N	\N	\N	\N	\N
3075	71	6	30	Inicio no Shohoku e Jogos Treino - Episodio 30	1994-05-07	Canonico	\N	\N	\N	\N	\N
3076	72	6	31	Eliminatorias de Kanagawa - Episodio 31	1994-06-04	Canonico	\N	\N	\N	\N	\N
3077	72	6	32	Eliminatorias de Kanagawa - Episodio 32	1994-06-11	Canonico	\N	\N	\N	\N	\N
3078	72	6	33	Eliminatorias de Kanagawa - Episodio 33	1994-06-18	Canonico	\N	\N	\N	\N	\N
3079	72	6	34	Eliminatorias de Kanagawa - Episodio 34	1994-06-25	Canonico	\N	\N	\N	\N	\N
3080	72	6	35	Eliminatorias de Kanagawa - Episodio 35	1994-07-02	Canonico	\N	\N	\N	\N	\N
3081	72	6	36	Eliminatorias de Kanagawa - Episodio 36	1994-07-09	Canonico	\N	\N	\N	\N	\N
3082	72	6	37	Eliminatorias de Kanagawa - Episodio 37	1994-07-16	Canonico	\N	\N	\N	\N	\N
3083	72	6	38	Eliminatorias de Kanagawa - Episodio 38	1994-07-23	Canonico	\N	\N	\N	\N	\N
3084	72	6	39	Eliminatorias de Kanagawa - Episodio 39	1994-07-30	Canonico	\N	\N	\N	\N	\N
3085	72	6	40	Eliminatorias de Kanagawa - Episodio 40	1994-08-06	Canonico	\N	\N	\N	\N	\N
3086	72	6	41	Eliminatorias de Kanagawa - Episodio 41	1994-08-13	Canonico	\N	\N	\N	\N	\N
3087	72	6	42	Eliminatorias de Kanagawa - Episodio 42	1994-08-20	Canonico	\N	\N	\N	\N	\N
3088	72	6	43	Eliminatorias de Kanagawa - Episodio 43	1994-08-27	Canonico	\N	\N	\N	\N	\N
3089	72	6	44	Eliminatorias de Kanagawa - Episodio 44	1994-09-03	Canonico	\N	\N	\N	\N	\N
3090	72	6	45	Eliminatorias de Kanagawa - Episodio 45	1994-09-10	Canonico	\N	\N	\N	\N	\N
3091	72	6	46	Eliminatorias de Kanagawa - Episodio 46	1994-09-17	Canonico	\N	\N	\N	\N	\N
3092	72	6	47	Eliminatorias de Kanagawa - Episodio 47	1994-09-24	Canonico	\N	\N	\N	\N	\N
3093	72	6	48	Eliminatorias de Kanagawa - Episodio 48	1994-10-01	Canonico	\N	\N	\N	\N	\N
3094	72	6	49	Eliminatorias de Kanagawa - Episodio 49	1994-10-08	Canonico	\N	\N	\N	\N	\N
3095	72	6	50	Eliminatorias de Kanagawa - Episodio 50	1994-10-15	Canonico	\N	\N	\N	\N	\N
3096	72	6	51	Eliminatorias de Kanagawa - Episodio 51	1994-10-22	Canonico	\N	\N	\N	\N	\N
3097	72	6	52	Eliminatorias de Kanagawa - Episodio 52	1994-10-29	Canonico	\N	\N	\N	\N	\N
3098	72	6	53	Eliminatorias de Kanagawa - Episodio 53	1994-11-05	Canonico	\N	\N	\N	\N	\N
3099	72	6	54	Eliminatorias de Kanagawa - Episodio 54	1994-11-12	Canonico	\N	\N	\N	\N	\N
3100	72	6	55	Eliminatorias de Kanagawa - Episodio 55	1994-11-19	Canonico	\N	\N	\N	\N	\N
3101	72	6	56	Eliminatorias de Kanagawa - Episodio 56	1994-11-26	Canonico	\N	\N	\N	\N	\N
3102	72	6	57	Eliminatorias de Kanagawa - Episodio 57	1994-12-03	Canonico	\N	\N	\N	\N	\N
3103	72	6	58	Eliminatorias de Kanagawa - Episodio 58	1994-12-10	Canonico	\N	\N	\N	\N	\N
3104	72	6	59	Eliminatorias de Kanagawa - Episodio 59	1994-12-17	Canonico	\N	\N	\N	\N	\N
3105	72	6	60	Eliminatorias de Kanagawa - Episodio 60	1994-12-24	Canonico	\N	\N	\N	\N	\N
3106	72	6	61	Eliminatorias de Kanagawa - Episodio 61	1994-12-31	Canonico	\N	\N	\N	\N	\N
3107	72	6	62	Eliminatorias de Kanagawa - Episodio 62	1995-01-07	Canonico	\N	\N	\N	\N	\N
3108	72	6	63	Eliminatorias de Kanagawa - Episodio 63	1995-01-14	Canonico	\N	\N	\N	\N	\N
3109	72	6	64	Eliminatorias de Kanagawa - Episodio 64	1995-01-21	Canonico	\N	\N	\N	\N	\N
3110	72	6	65	Eliminatorias de Kanagawa - Episodio 65	1995-01-28	Canonico	\N	\N	\N	\N	\N
3111	72	6	66	Eliminatorias de Kanagawa - Episodio 66	1995-02-04	Canonico	\N	\N	\N	\N	\N
3112	72	6	67	Eliminatorias de Kanagawa - Episodio 67	1995-02-11	Canonico	\N	\N	\N	\N	\N
3113	72	6	68	Eliminatorias de Kanagawa - Episodio 68	1995-02-18	Canonico	\N	\N	\N	\N	\N
3114	72	6	69	Eliminatorias de Kanagawa - Episodio 69	1995-02-25	Canonico	\N	\N	\N	\N	\N
3115	72	6	70	Eliminatorias de Kanagawa - Episodio 70	1995-03-04	Canonico	\N	\N	\N	\N	\N
3116	72	6	71	Eliminatorias de Kanagawa - Episodio 71	1995-03-11	Canonico	\N	\N	\N	\N	\N
3117	72	6	72	Eliminatorias de Kanagawa - Episodio 72	1995-03-18	Canonico	\N	\N	\N	\N	\N
3118	72	6	73	Eliminatorias de Kanagawa - Episodio 73	1995-03-25	Canonico	\N	\N	\N	\N	\N
3119	72	6	74	Eliminatorias de Kanagawa - Episodio 74	1995-04-01	Canonico	\N	\N	\N	\N	\N
3120	72	6	75	Eliminatorias de Kanagawa - Episodio 75	1995-04-08	Canonico	\N	\N	\N	\N	\N
3121	72	6	76	Eliminatorias de Kanagawa - Episodio 76	1995-04-15	Canonico	\N	\N	\N	\N	\N
3122	72	6	77	Eliminatorias de Kanagawa - Episodio 77	1995-04-22	Canonico	\N	\N	\N	\N	\N
3123	72	6	78	Eliminatorias de Kanagawa - Episodio 78	1995-04-29	Canonico	\N	\N	\N	\N	\N
3124	72	6	79	Eliminatorias de Kanagawa - Episodio 79	1995-05-06	Canonico	\N	\N	\N	\N	\N
3125	72	6	80	Eliminatorias de Kanagawa - Episodio 80	1995-05-13	Canonico	\N	\N	\N	\N	\N
3126	72	6	81	Eliminatorias de Kanagawa - Episodio 81	1995-05-20	Canonico	\N	\N	\N	\N	\N
3127	72	6	82	Eliminatorias de Kanagawa - Episodio 82	1995-05-27	Canonico	\N	\N	\N	\N	\N
3128	72	6	83	Eliminatorias de Kanagawa - Episodio 83	1995-06-03	Canonico	\N	\N	\N	\N	\N
3129	72	6	84	Eliminatorias de Kanagawa - Episodio 84	1995-06-10	Canonico	\N	\N	\N	\N	\N
3130	73	6	85	Preparacao Nacional - Episodio 85	1995-10-21	Misto	\N	\N	\N	\N	\N
3131	73	6	86	Preparacao Nacional - Episodio 86	1995-10-28	Misto	\N	\N	\N	\N	\N
3132	73	6	87	Preparacao Nacional - Episodio 87	1995-11-04	Misto	\N	\N	\N	\N	\N
3133	73	6	88	Preparacao Nacional - Episodio 88	1995-11-11	Misto	\N	\N	\N	\N	\N
3134	73	6	89	Preparacao Nacional - Episodio 89	1995-11-18	Misto	\N	\N	\N	\N	\N
3135	73	6	90	Preparacao Nacional - Episodio 90	1995-11-25	Misto	\N	\N	\N	\N	\N
3136	73	6	91	Preparacao Nacional - Episodio 91	1995-12-02	Misto	\N	\N	\N	\N	\N
3137	73	6	92	Preparacao Nacional - Episodio 92	1995-12-09	Misto	\N	\N	\N	\N	\N
3138	73	6	93	Preparacao Nacional - Episodio 93	1995-12-16	Misto	\N	\N	\N	\N	\N
3139	73	6	94	Preparacao Nacional - Episodio 94	1995-12-23	Misto	\N	\N	\N	\N	\N
3140	73	6	95	Preparacao Nacional - Episodio 95	1995-12-30	Misto	\N	\N	\N	\N	\N
3141	73	6	96	Preparacao Nacional - Episodio 96	1996-01-06	Misto	\N	\N	\N	\N	\N
3142	73	6	97	Preparacao Nacional - Episodio 97	1996-01-13	Misto	\N	\N	\N	\N	\N
3143	73	6	98	Preparacao Nacional - Episodio 98	1996-01-20	Misto	\N	\N	\N	\N	\N
3144	73	6	99	Preparacao Nacional - Episodio 99	1996-01-27	Misto	\N	\N	\N	\N	\N
3145	73	6	100	Preparacao Nacional - Episodio 100	1996-02-03	Misto	\N	\N	\N	\N	\N
3146	73	6	101	Preparacao Nacional - Episodio 101	1996-02-10	Misto	\N	\N	\N	\N	\N
3147	74	6	1	Guerra Galactica e Cavaleiros Negros - Episodio 1	1986-10-11	Canonico	\N	\N	\N	\N	\N
3148	74	6	2	Guerra Galactica e Cavaleiros Negros - Episodio 2	1986-10-18	Canonico	\N	\N	\N	\N	\N
3149	74	6	3	Guerra Galactica e Cavaleiros Negros - Episodio 3	1986-10-25	Canonico	\N	\N	\N	\N	\N
3150	74	6	4	Guerra Galactica e Cavaleiros Negros - Episodio 4	1986-11-01	Canonico	\N	\N	\N	\N	\N
3151	74	6	5	Guerra Galactica e Cavaleiros Negros - Episodio 5	1986-11-08	Canonico	\N	\N	\N	\N	\N
3152	74	6	6	Guerra Galactica e Cavaleiros Negros - Episodio 6	1986-11-15	Canonico	\N	\N	\N	\N	\N
3153	74	6	7	Guerra Galactica e Cavaleiros Negros - Episodio 7	1986-11-22	Canonico	\N	\N	\N	\N	\N
3154	74	6	8	Guerra Galactica e Cavaleiros Negros - Episodio 8	1986-11-29	Canonico	\N	\N	\N	\N	\N
3155	74	6	9	Guerra Galactica e Cavaleiros Negros - Episodio 9	1986-12-06	Canonico	\N	\N	\N	\N	\N
3156	74	6	10	Guerra Galactica e Cavaleiros Negros - Episodio 10	1986-12-13	Canonico	\N	\N	\N	\N	\N
3157	74	6	11	Guerra Galactica e Cavaleiros Negros - Episodio 11	1986-12-20	Canonico	\N	\N	\N	\N	\N
3158	74	6	12	Guerra Galactica e Cavaleiros Negros - Episodio 12	1986-12-27	Canonico	\N	\N	\N	\N	\N
3159	74	6	13	Guerra Galactica e Cavaleiros Negros - Episodio 13	1987-01-03	Canonico	\N	\N	\N	\N	\N
3160	74	6	14	Guerra Galactica e Cavaleiros Negros - Episodio 14	1987-01-10	Canonico	\N	\N	\N	\N	\N
3161	74	6	15	Guerra Galactica e Cavaleiros Negros - Episodio 15	1987-01-17	Canonico	\N	\N	\N	\N	\N
3162	74	6	16	Guerra Galactica e Cavaleiros Negros - Episodio 16	1987-01-24	Canonico	\N	\N	\N	\N	\N
3163	74	6	17	Guerra Galactica e Cavaleiros Negros - Episodio 17	1987-01-31	Canonico	\N	\N	\N	\N	\N
3164	74	6	18	Guerra Galactica e Cavaleiros Negros - Episodio 18	1987-02-07	Canonico	\N	\N	\N	\N	\N
3165	74	6	19	Guerra Galactica e Cavaleiros Negros - Episodio 19	1987-02-14	Canonico	\N	\N	\N	\N	\N
3166	74	6	20	Guerra Galactica e Cavaleiros Negros - Episodio 20	1987-02-21	Canonico	\N	\N	\N	\N	\N
3167	74	6	21	Guerra Galactica e Cavaleiros Negros - Episodio 21	1987-02-28	Canonico	\N	\N	\N	\N	\N
3168	74	6	22	Guerra Galactica e Cavaleiros Negros - Episodio 22	1987-03-07	Canonico	\N	\N	\N	\N	\N
3169	75	6	23	Cavaleiros de Prata e Doze Casas - Episodio 23	1987-03-21	Canonico	\N	\N	\N	\N	\N
3170	75	6	24	Cavaleiros de Prata e Doze Casas - Episodio 24	1987-03-28	Canonico	\N	\N	\N	\N	\N
3171	75	6	25	Cavaleiros de Prata e Doze Casas - Episodio 25	1987-04-04	Canonico	\N	\N	\N	\N	\N
3172	75	6	26	Cavaleiros de Prata e Doze Casas - Episodio 26	1987-04-11	Canonico	\N	\N	\N	\N	\N
3173	75	6	27	Cavaleiros de Prata e Doze Casas - Episodio 27	1987-04-18	Canonico	\N	\N	\N	\N	\N
3174	75	6	28	Cavaleiros de Prata e Doze Casas - Episodio 28	1987-04-25	Canonico	\N	\N	\N	\N	\N
3175	75	6	29	Cavaleiros de Prata e Doze Casas - Episodio 29	1987-05-02	Canonico	\N	\N	\N	\N	\N
3176	75	6	30	Cavaleiros de Prata e Doze Casas - Episodio 30	1987-05-09	Canonico	\N	\N	\N	\N	\N
3177	75	6	31	Cavaleiros de Prata e Doze Casas - Episodio 31	1987-05-16	Canonico	\N	\N	\N	\N	\N
3178	75	6	32	Cavaleiros de Prata e Doze Casas - Episodio 32	1987-05-23	Canonico	\N	\N	\N	\N	\N
3179	75	6	33	Cavaleiros de Prata e Doze Casas - Episodio 33	1987-05-30	Canonico	\N	\N	\N	\N	\N
3180	75	6	34	Cavaleiros de Prata e Doze Casas - Episodio 34	1987-06-06	Canonico	\N	\N	\N	\N	\N
3181	75	6	35	Cavaleiros de Prata e Doze Casas - Episodio 35	1987-06-13	Canonico	\N	\N	\N	\N	\N
3182	75	6	36	Cavaleiros de Prata e Doze Casas - Episodio 36	1987-06-20	Canonico	\N	\N	\N	\N	\N
3183	75	6	37	Cavaleiros de Prata e Doze Casas - Episodio 37	1987-06-27	Canonico	\N	\N	\N	\N	\N
3184	75	6	38	Cavaleiros de Prata e Doze Casas - Episodio 38	1987-07-04	Canonico	\N	\N	\N	\N	\N
3185	75	6	39	Cavaleiros de Prata e Doze Casas - Episodio 39	1987-07-11	Canonico	\N	\N	\N	\N	\N
3186	75	6	40	Cavaleiros de Prata e Doze Casas - Episodio 40	1987-07-18	Filler	\N	\N	\N	\N	\N
3187	75	6	41	Cavaleiros de Prata e Doze Casas - Episodio 41	1987-07-25	Canonico	\N	\N	\N	\N	\N
3188	75	6	42	Cavaleiros de Prata e Doze Casas - Episodio 42	1987-08-01	Canonico	\N	\N	\N	\N	\N
3189	75	6	43	Cavaleiros de Prata e Doze Casas - Episodio 43	1987-08-08	Canonico	\N	\N	\N	\N	\N
3190	75	6	44	Cavaleiros de Prata e Doze Casas - Episodio 44	1987-08-15	Canonico	\N	\N	\N	\N	\N
3191	75	6	45	Cavaleiros de Prata e Doze Casas - Episodio 45	1987-08-22	Canonico	\N	\N	\N	\N	\N
3192	75	6	46	Cavaleiros de Prata e Doze Casas - Episodio 46	1987-08-29	Canonico	\N	\N	\N	\N	\N
3193	75	6	47	Cavaleiros de Prata e Doze Casas - Episodio 47	1987-09-05	Canonico	\N	\N	\N	\N	\N
3194	75	6	48	Cavaleiros de Prata e Doze Casas - Episodio 48	1987-09-12	Canonico	\N	\N	\N	\N	\N
3195	75	6	49	Cavaleiros de Prata e Doze Casas - Episodio 49	1987-09-19	Canonico	\N	\N	\N	\N	\N
3196	75	6	50	Cavaleiros de Prata e Doze Casas - Episodio 50	1987-09-26	Canonico	\N	\N	\N	\N	\N
3197	75	6	51	Cavaleiros de Prata e Doze Casas - Episodio 51	1987-10-03	Canonico	\N	\N	\N	\N	\N
3198	75	6	52	Cavaleiros de Prata e Doze Casas - Episodio 52	1987-10-10	Canonico	\N	\N	\N	\N	\N
3199	75	6	53	Cavaleiros de Prata e Doze Casas - Episodio 53	1987-10-17	Filler	\N	\N	\N	\N	\N
3200	75	6	54	Cavaleiros de Prata e Doze Casas - Episodio 54	1987-10-24	Canonico	\N	\N	\N	\N	\N
3201	75	6	55	Cavaleiros de Prata e Doze Casas - Episodio 55	1987-10-31	Canonico	\N	\N	\N	\N	\N
3202	75	6	56	Cavaleiros de Prata e Doze Casas - Episodio 56	1987-11-07	Canonico	\N	\N	\N	\N	\N
3203	75	6	57	Cavaleiros de Prata e Doze Casas - Episodio 57	1987-11-14	Canonico	\N	\N	\N	\N	\N
3204	75	6	58	Cavaleiros de Prata e Doze Casas - Episodio 58	1987-11-21	Canonico	\N	\N	\N	\N	\N
3205	75	6	59	Cavaleiros de Prata e Doze Casas - Episodio 59	1987-11-28	Canonico	\N	\N	\N	\N	\N
3206	75	6	60	Cavaleiros de Prata e Doze Casas - Episodio 60	1987-12-05	Filler	\N	\N	\N	\N	\N
3207	75	6	61	Cavaleiros de Prata e Doze Casas - Episodio 61	1987-12-12	Canonico	\N	\N	\N	\N	\N
3208	75	6	62	Cavaleiros de Prata e Doze Casas - Episodio 62	1987-12-19	Canonico	\N	\N	\N	\N	\N
3209	75	6	63	Cavaleiros de Prata e Doze Casas - Episodio 63	1987-12-26	Canonico	\N	\N	\N	\N	\N
3210	75	6	64	Cavaleiros de Prata e Doze Casas - Episodio 64	1988-01-02	Canonico	\N	\N	\N	\N	\N
3211	75	6	65	Cavaleiros de Prata e Doze Casas - Episodio 65	1988-01-09	Canonico	\N	\N	\N	\N	\N
3212	75	6	66	Cavaleiros de Prata e Doze Casas - Episodio 66	1988-01-16	Canonico	\N	\N	\N	\N	\N
3213	75	6	67	Cavaleiros de Prata e Doze Casas - Episodio 67	1988-01-23	Canonico	\N	\N	\N	\N	\N
3214	75	6	68	Cavaleiros de Prata e Doze Casas - Episodio 68	1988-01-30	Canonico	\N	\N	\N	\N	\N
3215	75	6	69	Cavaleiros de Prata e Doze Casas - Episodio 69	1988-02-06	Filler	\N	\N	\N	\N	\N
3216	75	6	70	Cavaleiros de Prata e Doze Casas - Episodio 70	1988-02-13	Canonico	\N	\N	\N	\N	\N
3217	75	6	71	Cavaleiros de Prata e Doze Casas - Episodio 71	1988-02-20	Canonico	\N	\N	\N	\N	\N
3218	75	6	72	Cavaleiros de Prata e Doze Casas - Episodio 72	1988-02-27	Canonico	\N	\N	\N	\N	\N
3219	75	6	73	Cavaleiros de Prata e Doze Casas - Episodio 73	1988-03-05	Canonico	\N	\N	\N	\N	\N
3220	76	6	74	Saga de Asgard - Episodio 74	1988-04-23	Filler	\N	\N	\N	\N	\N
3221	76	6	75	Saga de Asgard - Episodio 75	1988-04-30	Filler	\N	\N	\N	\N	\N
3222	76	6	76	Saga de Asgard - Episodio 76	1988-05-07	Filler	\N	\N	\N	\N	\N
3223	76	6	77	Saga de Asgard - Episodio 77	1988-05-14	Filler	\N	\N	\N	\N	\N
3224	76	6	78	Saga de Asgard - Episodio 78	1988-05-21	Filler	\N	\N	\N	\N	\N
3225	76	6	79	Saga de Asgard - Episodio 79	1988-05-28	Filler	\N	\N	\N	\N	\N
3226	76	6	80	Saga de Asgard - Episodio 80	1988-06-04	Filler	\N	\N	\N	\N	\N
3227	76	6	81	Saga de Asgard - Episodio 81	1988-06-11	Filler	\N	\N	\N	\N	\N
3228	76	6	82	Saga de Asgard - Episodio 82	1988-06-18	Filler	\N	\N	\N	\N	\N
3229	76	6	83	Saga de Asgard - Episodio 83	1988-06-25	Filler	\N	\N	\N	\N	\N
3230	76	6	84	Saga de Asgard - Episodio 84	1988-07-02	Filler	\N	\N	\N	\N	\N
3231	76	6	85	Saga de Asgard - Episodio 85	1988-07-09	Filler	\N	\N	\N	\N	\N
3232	76	6	86	Saga de Asgard - Episodio 86	1988-07-16	Filler	\N	\N	\N	\N	\N
3233	76	6	87	Saga de Asgard - Episodio 87	1988-07-23	Filler	\N	\N	\N	\N	\N
3234	76	6	88	Saga de Asgard - Episodio 88	1988-07-30	Filler	\N	\N	\N	\N	\N
3235	76	6	89	Saga de Asgard - Episodio 89	1988-08-06	Filler	\N	\N	\N	\N	\N
3236	76	6	90	Saga de Asgard - Episodio 90	1988-08-13	Filler	\N	\N	\N	\N	\N
3237	76	6	91	Saga de Asgard - Episodio 91	1988-08-20	Filler	\N	\N	\N	\N	\N
3238	76	6	92	Saga de Asgard - Episodio 92	1988-08-27	Filler	\N	\N	\N	\N	\N
3239	76	6	93	Saga de Asgard - Episodio 93	1988-09-03	Filler	\N	\N	\N	\N	\N
3240	76	6	94	Saga de Asgard - Episodio 94	1988-09-10	Filler	\N	\N	\N	\N	\N
3241	76	6	95	Saga de Asgard - Episodio 95	1988-09-17	Filler	\N	\N	\N	\N	\N
3242	76	6	96	Saga de Asgard - Episodio 96	1988-09-24	Filler	\N	\N	\N	\N	\N
3243	76	6	97	Saga de Asgard - Episodio 97	1988-10-01	Filler	\N	\N	\N	\N	\N
3244	76	6	98	Saga de Asgard - Episodio 98	1988-10-08	Filler	\N	\N	\N	\N	\N
3245	76	6	99	Saga de Asgard - Episodio 99	1988-10-15	Filler	\N	\N	\N	\N	\N
3246	77	6	100	Saga de Poseidon - Episodio 100	1988-11-19	Canonico	\N	\N	\N	\N	\N
3247	77	6	101	Saga de Poseidon - Episodio 101	1988-11-26	Canonico	\N	\N	\N	\N	\N
3248	77	6	102	Saga de Poseidon - Episodio 102	1988-12-03	Canonico	\N	\N	\N	\N	\N
3249	77	6	103	Saga de Poseidon - Episodio 103	1988-12-10	Canonico	\N	\N	\N	\N	\N
3250	77	6	104	Saga de Poseidon - Episodio 104	1988-12-17	Canonico	\N	\N	\N	\N	\N
3251	77	6	105	Saga de Poseidon - Episodio 105	1988-12-24	Canonico	\N	\N	\N	\N	\N
3252	77	6	106	Saga de Poseidon - Episodio 106	1988-12-31	Canonico	\N	\N	\N	\N	\N
3253	77	6	107	Saga de Poseidon - Episodio 107	1989-01-07	Canonico	\N	\N	\N	\N	\N
3254	77	6	108	Saga de Poseidon - Episodio 108	1989-01-14	Canonico	\N	\N	\N	\N	\N
3255	77	6	109	Saga de Poseidon - Episodio 109	1989-01-21	Canonico	\N	\N	\N	\N	\N
3256	77	6	110	Saga de Poseidon - Episodio 110	1989-01-28	Canonico	\N	\N	\N	\N	\N
3257	77	6	111	Saga de Poseidon - Episodio 111	1989-02-04	Canonico	\N	\N	\N	\N	\N
3258	77	6	112	Saga de Poseidon - Episodio 112	1989-02-11	Canonico	\N	\N	\N	\N	\N
3259	77	6	113	Saga de Poseidon - Episodio 113	1989-02-18	Canonico	\N	\N	\N	\N	\N
3260	77	6	114	Saga de Poseidon - Episodio 114	1989-02-25	Canonico	\N	\N	\N	\N	\N
3261	78	2	1	Entrada nos Touros Negros e Masmorra - Episodio 1	2017-10-03	Canonico	\N	\N	\N	\N	\N
3262	78	2	2	Entrada nos Touros Negros e Masmorra - Episodio 2	2017-10-10	Canonico	\N	\N	\N	\N	\N
3263	78	2	3	Entrada nos Touros Negros e Masmorra - Episodio 3	2017-10-17	Canonico	\N	\N	\N	\N	\N
3264	78	2	4	Entrada nos Touros Negros e Masmorra - Episodio 4	2017-10-24	Canonico	\N	\N	\N	\N	\N
3265	78	2	5	Entrada nos Touros Negros e Masmorra - Episodio 5	2017-10-31	Canonico	\N	\N	\N	\N	\N
3266	78	2	6	Entrada nos Touros Negros e Masmorra - Episodio 6	2017-11-07	Canonico	\N	\N	\N	\N	\N
3267	78	2	7	Entrada nos Touros Negros e Masmorra - Episodio 7	2017-11-14	Canonico	\N	\N	\N	\N	\N
3268	78	2	8	Entrada nos Touros Negros e Masmorra - Episodio 8	2017-11-21	Canonico	\N	\N	\N	\N	\N
3269	78	2	9	Entrada nos Touros Negros e Masmorra - Episodio 9	2017-11-28	Canonico	\N	\N	\N	\N	\N
3270	78	2	10	Entrada nos Touros Negros e Masmorra - Episodio 10	2017-12-05	Canonico	\N	\N	\N	\N	\N
3271	78	2	11	Entrada nos Touros Negros e Masmorra - Episodio 11	2017-12-12	Canonico	\N	\N	\N	\N	\N
3272	78	2	12	Entrada nos Touros Negros e Masmorra - Episodio 12	2017-12-19	Canonico	\N	\N	\N	\N	\N
3273	78	2	13	Entrada nos Touros Negros e Masmorra - Episodio 13	2017-12-26	Canonico	\N	\N	\N	\N	\N
3274	78	2	14	Entrada nos Touros Negros e Masmorra - Episodio 14	2018-01-02	Canonico	\N	\N	\N	\N	\N
3275	78	2	15	Entrada nos Touros Negros e Masmorra - Episodio 15	2018-01-09	Canonico	\N	\N	\N	\N	\N
3276	78	2	16	Entrada nos Touros Negros e Masmorra - Episodio 16	2018-01-16	Canonico	\N	\N	\N	\N	\N
3277	78	2	17	Entrada nos Touros Negros e Masmorra - Episodio 17	2018-01-23	Canonico	\N	\N	\N	\N	\N
3278	78	2	18	Entrada nos Touros Negros e Masmorra - Episodio 18	2018-01-30	Canonico	\N	\N	\N	\N	\N
3279	78	2	19	Entrada nos Touros Negros e Masmorra - Episodio 19	2018-02-06	Canonico	\N	\N	\N	\N	\N
3280	78	2	20	Entrada nos Touros Negros e Masmorra - Episodio 20	2018-02-13	Canonico	\N	\N	\N	\N	\N
3281	78	2	21	Entrada nos Touros Negros e Masmorra - Episodio 21	2018-02-20	Canonico	\N	\N	\N	\N	\N
3282	78	2	22	Entrada nos Touros Negros e Masmorra - Episodio 22	2018-02-27	Canonico	\N	\N	\N	\N	\N
3283	78	2	23	Entrada nos Touros Negros e Masmorra - Episodio 23	2018-03-06	Canonico	\N	\N	\N	\N	\N
3284	78	2	24	Entrada nos Touros Negros e Masmorra - Episodio 24	2018-03-13	Canonico	\N	\N	\N	\N	\N
3285	78	2	25	Entrada nos Touros Negros e Masmorra - Episodio 25	2018-03-20	Canonico	\N	\N	\N	\N	\N
3286	78	2	26	Entrada nos Touros Negros e Masmorra - Episodio 26	2018-03-27	Canonico	\N	\N	\N	\N	\N
3287	78	2	27	Entrada nos Touros Negros e Masmorra - Episodio 27	2018-04-03	Canonico	\N	\N	\N	\N	\N
3288	79	2	28	Olho do Sol da Meia-Noite e Floresta das Bruxas - Episodio 28	2018-04-17	Canonico	\N	\N	\N	\N	\N
3289	79	2	29	Olho do Sol da Meia-Noite e Floresta das Bruxas - Episodio 29	2018-04-24	Canonico	\N	\N	\N	\N	\N
3290	79	2	30	Olho do Sol da Meia-Noite e Floresta das Bruxas - Episodio 30	2018-05-01	Canonico	\N	\N	\N	\N	\N
3291	79	2	31	Olho do Sol da Meia-Noite e Floresta das Bruxas - Episodio 31	2018-05-08	Canonico	\N	\N	\N	\N	\N
3292	79	2	32	Olho do Sol da Meia-Noite e Floresta das Bruxas - Episodio 32	2018-05-15	Canonico	\N	\N	\N	\N	\N
3293	79	2	33	Olho do Sol da Meia-Noite e Floresta das Bruxas - Episodio 33	2018-05-22	Canonico	\N	\N	\N	\N	\N
3294	79	2	34	Olho do Sol da Meia-Noite e Floresta das Bruxas - Episodio 34	2018-05-29	Canonico	\N	\N	\N	\N	\N
3295	79	2	35	Olho do Sol da Meia-Noite e Floresta das Bruxas - Episodio 35	2018-06-05	Canonico	\N	\N	\N	\N	\N
3296	79	2	36	Olho do Sol da Meia-Noite e Floresta das Bruxas - Episodio 36	2018-06-12	Canonico	\N	\N	\N	\N	\N
3297	79	2	37	Olho do Sol da Meia-Noite e Floresta das Bruxas - Episodio 37	2018-06-19	Canonico	\N	\N	\N	\N	\N
3298	79	2	38	Olho do Sol da Meia-Noite e Floresta das Bruxas - Episodio 38	2018-06-26	Canonico	\N	\N	\N	\N	\N
3299	79	2	39	Olho do Sol da Meia-Noite e Floresta das Bruxas - Episodio 39	2018-07-03	Canonico	\N	\N	\N	\N	\N
3300	79	2	40	Olho do Sol da Meia-Noite e Floresta das Bruxas - Episodio 40	2018-07-10	Canonico	\N	\N	\N	\N	\N
3301	79	2	41	Olho do Sol da Meia-Noite e Floresta das Bruxas - Episodio 41	2018-07-17	Canonico	\N	\N	\N	\N	\N
3302	79	2	42	Olho do Sol da Meia-Noite e Floresta das Bruxas - Episodio 42	2018-07-24	Canonico	\N	\N	\N	\N	\N
3303	79	2	43	Olho do Sol da Meia-Noite e Floresta das Bruxas - Episodio 43	2018-07-31	Canonico	\N	\N	\N	\N	\N
3304	79	2	44	Olho do Sol da Meia-Noite e Floresta das Bruxas - Episodio 44	2018-08-07	Filler	\N	\N	\N	\N	\N
3305	79	2	45	Olho do Sol da Meia-Noite e Floresta das Bruxas - Episodio 45	2018-08-14	Canonico	\N	\N	\N	\N	\N
3306	79	2	46	Olho do Sol da Meia-Noite e Floresta das Bruxas - Episodio 46	2018-08-21	Canonico	\N	\N	\N	\N	\N
3307	79	2	47	Olho do Sol da Meia-Noite e Floresta das Bruxas - Episodio 47	2018-08-28	Canonico	\N	\N	\N	\N	\N
3308	79	2	48	Olho do Sol da Meia-Noite e Floresta das Bruxas - Episodio 48	2018-09-04	Canonico	\N	\N	\N	\N	\N
3309	79	2	49	Olho do Sol da Meia-Noite e Floresta das Bruxas - Episodio 49	2018-09-11	Canonico	\N	\N	\N	\N	\N
3310	79	2	50	Olho do Sol da Meia-Noite e Floresta das Bruxas - Episodio 50	2018-09-18	Canonico	\N	\N	\N	\N	\N
3311	79	2	51	Olho do Sol da Meia-Noite e Floresta das Bruxas - Episodio 51	2018-09-25	Canonico	\N	\N	\N	\N	\N
3312	79	2	52	Olho do Sol da Meia-Noite e Floresta das Bruxas - Episodio 52	2018-10-02	Canonico	\N	\N	\N	\N	\N
3313	79	2	53	Olho do Sol da Meia-Noite e Floresta das Bruxas - Episodio 53	2018-10-09	Canonico	\N	\N	\N	\N	\N
3314	79	2	54	Olho do Sol da Meia-Noite e Floresta das Bruxas - Episodio 54	2018-10-16	Canonico	\N	\N	\N	\N	\N
3315	79	2	55	Olho do Sol da Meia-Noite e Floresta das Bruxas - Episodio 55	2018-10-23	Canonico	\N	\N	\N	\N	\N
3316	79	2	56	Olho do Sol da Meia-Noite e Floresta das Bruxas - Episodio 56	2018-10-30	Canonico	\N	\N	\N	\N	\N
3317	79	2	57	Olho do Sol da Meia-Noite e Floresta das Bruxas - Episodio 57	2018-11-06	Canonico	\N	\N	\N	\N	\N
3318	79	2	58	Olho do Sol da Meia-Noite e Floresta das Bruxas - Episodio 58	2018-11-13	Filler	\N	\N	\N	\N	\N
3319	79	2	59	Olho do Sol da Meia-Noite e Floresta das Bruxas - Episodio 59	2018-11-20	Canonico	\N	\N	\N	\N	\N
3320	79	2	60	Olho do Sol da Meia-Noite e Floresta das Bruxas - Episodio 60	2018-11-27	Canonico	\N	\N	\N	\N	\N
3321	79	2	61	Olho do Sol da Meia-Noite e Floresta das Bruxas - Episodio 61	2018-12-04	Canonico	\N	\N	\N	\N	\N
3322	79	2	62	Olho do Sol da Meia-Noite e Floresta das Bruxas - Episodio 62	2018-12-11	Canonico	\N	\N	\N	\N	\N
3323	79	2	63	Olho do Sol da Meia-Noite e Floresta das Bruxas - Episodio 63	2018-12-18	Canonico	\N	\N	\N	\N	\N
3324	79	2	64	Olho do Sol da Meia-Noite e Floresta das Bruxas - Episodio 64	2018-12-25	Canonico	\N	\N	\N	\N	\N
3325	79	2	65	Olho do Sol da Meia-Noite e Floresta das Bruxas - Episodio 65	2019-01-01	Canonico	\N	\N	\N	\N	\N
3326	79	2	66	Olho do Sol da Meia-Noite e Floresta das Bruxas - Episodio 66	2019-01-08	Canonico	\N	\N	\N	\N	\N
3327	79	2	67	Olho do Sol da Meia-Noite e Floresta das Bruxas - Episodio 67	2019-01-15	Canonico	\N	\N	\N	\N	\N
3328	79	2	68	Olho do Sol da Meia-Noite e Floresta das Bruxas - Episodio 68	2019-01-22	Canonico	\N	\N	\N	\N	\N
3329	79	2	69	Olho do Sol da Meia-Noite e Floresta das Bruxas - Episodio 69	2019-01-29	Canonico	\N	\N	\N	\N	\N
3330	79	2	70	Olho do Sol da Meia-Noite e Floresta das Bruxas - Episodio 70	2019-02-05	Canonico	\N	\N	\N	\N	\N
3331	79	2	71	Olho do Sol da Meia-Noite e Floresta das Bruxas - Episodio 71	2019-02-12	Canonico	\N	\N	\N	\N	\N
3332	79	2	72	Olho do Sol da Meia-Noite e Floresta das Bruxas - Episodio 72	2019-02-19	Canonico	\N	\N	\N	\N	\N
3333	80	2	73	Reencarnacao dos Elfos - Episodio 73	2019-03-05	Canonico	\N	\N	\N	\N	\N
3334	80	2	74	Reencarnacao dos Elfos - Episodio 74	2019-03-12	Canonico	\N	\N	\N	\N	\N
3335	80	2	75	Reencarnacao dos Elfos - Episodio 75	2019-03-19	Canonico	\N	\N	\N	\N	\N
3336	80	2	76	Reencarnacao dos Elfos - Episodio 76	2019-03-26	Filler	\N	\N	\N	\N	\N
3337	80	2	77	Reencarnacao dos Elfos - Episodio 77	2019-04-02	Filler	\N	\N	\N	\N	\N
3338	80	2	78	Reencarnacao dos Elfos - Episodio 78	2019-04-09	Canonico	\N	\N	\N	\N	\N
3339	80	2	79	Reencarnacao dos Elfos - Episodio 79	2019-04-16	Canonico	\N	\N	\N	\N	\N
3340	80	2	80	Reencarnacao dos Elfos - Episodio 80	2019-04-23	Canonico	\N	\N	\N	\N	\N
3341	80	2	81	Reencarnacao dos Elfos - Episodio 81	2019-04-30	Canonico	\N	\N	\N	\N	\N
3342	80	2	82	Reencarnacao dos Elfos - Episodio 82	2019-05-07	Canonico	\N	\N	\N	\N	\N
3343	80	2	83	Reencarnacao dos Elfos - Episodio 83	2019-05-14	Canonico	\N	\N	\N	\N	\N
3344	80	2	84	Reencarnacao dos Elfos - Episodio 84	2019-05-21	Canonico	\N	\N	\N	\N	\N
3345	80	2	85	Reencarnacao dos Elfos - Episodio 85	2019-05-28	Filler	\N	\N	\N	\N	\N
3346	80	2	86	Reencarnacao dos Elfos - Episodio 86	2019-06-04	Filler	\N	\N	\N	\N	\N
3347	80	2	87	Reencarnacao dos Elfos - Episodio 87	2019-06-11	Canonico	\N	\N	\N	\N	\N
3348	80	2	88	Reencarnacao dos Elfos - Episodio 88	2019-06-18	Canonico	\N	\N	\N	\N	\N
3349	80	2	89	Reencarnacao dos Elfos - Episodio 89	2019-06-25	Canonico	\N	\N	\N	\N	\N
3350	80	2	90	Reencarnacao dos Elfos - Episodio 90	2019-07-02	Canonico	\N	\N	\N	\N	\N
3351	80	2	91	Reencarnacao dos Elfos - Episodio 91	2019-07-09	Canonico	\N	\N	\N	\N	\N
3352	80	2	92	Reencarnacao dos Elfos - Episodio 92	2019-07-16	Canonico	\N	\N	\N	\N	\N
3353	80	2	93	Reencarnacao dos Elfos - Episodio 93	2019-07-23	Canonico	\N	\N	\N	\N	\N
3354	80	2	94	Reencarnacao dos Elfos - Episodio 94	2019-07-30	Canonico	\N	\N	\N	\N	\N
3355	80	2	95	Reencarnacao dos Elfos - Episodio 95	2019-08-06	Filler	\N	\N	\N	\N	\N
3356	80	2	96	Reencarnacao dos Elfos - Episodio 96	2019-08-13	Canonico	\N	\N	\N	\N	\N
3357	80	2	97	Reencarnacao dos Elfos - Episodio 97	2019-08-20	Canonico	\N	\N	\N	\N	\N
3358	80	2	98	Reencarnacao dos Elfos - Episodio 98	2019-08-27	Canonico	\N	\N	\N	\N	\N
3359	80	2	99	Reencarnacao dos Elfos - Episodio 99	2019-09-03	Canonico	\N	\N	\N	\N	\N
3360	80	2	100	Reencarnacao dos Elfos - Episodio 100	2019-09-10	Canonico	\N	\N	\N	\N	\N
3361	80	2	101	Reencarnacao dos Elfos - Episodio 101	2019-09-17	Canonico	\N	\N	\N	\N	\N
3362	80	2	102	Reencarnacao dos Elfos - Episodio 102	2019-09-24	Canonico	\N	\N	\N	\N	\N
3363	80	2	103	Reencarnacao dos Elfos - Episodio 103	2019-10-01	Canonico	\N	\N	\N	\N	\N
3364	80	2	104	Reencarnacao dos Elfos - Episodio 104	2019-10-08	Canonico	\N	\N	\N	\N	\N
3365	80	2	105	Reencarnacao dos Elfos - Episodio 105	2019-10-15	Canonico	\N	\N	\N	\N	\N
3366	80	2	106	Reencarnacao dos Elfos - Episodio 106	2019-10-22	Canonico	\N	\N	\N	\N	\N
3367	80	2	107	Reencarnacao dos Elfos - Episodio 107	2019-10-29	Canonico	\N	\N	\N	\N	\N
3368	80	2	108	Reencarnacao dos Elfos - Episodio 108	2019-11-05	Canonico	\N	\N	\N	\N	\N
3369	80	2	109	Reencarnacao dos Elfos - Episodio 109	2019-11-12	Canonico	\N	\N	\N	\N	\N
3370	80	2	110	Reencarnacao dos Elfos - Episodio 110	2019-11-19	Canonico	\N	\N	\N	\N	\N
3371	80	2	111	Reencarnacao dos Elfos - Episodio 111	2019-11-26	Canonico	\N	\N	\N	\N	\N
3372	80	2	112	Reencarnacao dos Elfos - Episodio 112	2019-12-03	Canonico	\N	\N	\N	\N	\N
3373	80	2	113	Reencarnacao dos Elfos - Episodio 113	2019-12-10	Canonico	\N	\N	\N	\N	\N
3374	80	2	114	Reencarnacao dos Elfos - Episodio 114	2019-12-17	Canonico	\N	\N	\N	\N	\N
3375	80	2	115	Reencarnacao dos Elfos - Episodio 115	2019-12-24	Canonico	\N	\N	\N	\N	\N
3376	80	2	116	Reencarnacao dos Elfos - Episodio 116	2019-12-31	Canonico	\N	\N	\N	\N	\N
3377	80	2	117	Reencarnacao dos Elfos - Episodio 117	2020-01-07	Canonico	\N	\N	\N	\N	\N
3378	80	2	118	Reencarnacao dos Elfos - Episodio 118	2020-01-14	Canonico	\N	\N	\N	\N	\N
3379	80	2	119	Reencarnacao dos Elfos - Episodio 119	2020-01-21	Canonico	\N	\N	\N	\N	\N
3380	80	2	120	Reencarnacao dos Elfos - Episodio 120	2020-01-28	Canonico	\N	\N	\N	\N	\N
3381	80	2	121	Reencarnacao dos Elfos - Episodio 121	2020-02-04	Canonico	\N	\N	\N	\N	\N
3382	80	2	122	Reencarnacao dos Elfos - Episodio 122	2020-02-11	Canonico	\N	\N	\N	\N	\N
3383	80	2	123	Reencarnacao dos Elfos - Episodio 123	2020-02-18	Filler	\N	\N	\N	\N	\N
3384	80	2	124	Reencarnacao dos Elfos - Episodio 124	2020-02-25	Canonico	\N	\N	\N	\N	\N
3385	80	2	125	Reencarnacao dos Elfos - Episodio 125	2020-03-03	Canonico	\N	\N	\N	\N	\N
3386	80	2	126	Reencarnacao dos Elfos - Episodio 126	2020-03-10	Canonico	\N	\N	\N	\N	\N
3387	80	2	127	Reencarnacao dos Elfos - Episodio 127	2020-03-17	Canonico	\N	\N	\N	\N	\N
3388	80	2	128	Reencarnacao dos Elfos - Episodio 128	2020-03-24	Canonico	\N	\N	\N	\N	\N
3389	80	2	129	Reencarnacao dos Elfos - Episodio 129	2020-03-31	Canonico	\N	\N	\N	\N	\N
3390	81	2	130	Treinamento Heart e Triade Negra - Episodio 130	2020-04-14	Misto	\N	\N	\N	\N	\N
3391	81	2	131	Treinamento Heart e Triade Negra - Episodio 131	2020-04-21	Misto	\N	\N	\N	\N	\N
3392	81	2	132	Treinamento Heart e Triade Negra - Episodio 132	2020-04-28	Misto	\N	\N	\N	\N	\N
3393	81	2	133	Treinamento Heart e Triade Negra - Episodio 133	2020-05-05	Misto	\N	\N	\N	\N	\N
3394	81	2	134	Treinamento Heart e Triade Negra - Episodio 134	2020-05-12	Misto	\N	\N	\N	\N	\N
3395	81	2	135	Treinamento Heart e Triade Negra - Episodio 135	2020-05-19	Misto	\N	\N	\N	\N	\N
3396	81	2	136	Treinamento Heart e Triade Negra - Episodio 136	2020-05-26	Misto	\N	\N	\N	\N	\N
3397	81	2	137	Treinamento Heart e Triade Negra - Episodio 137	2020-06-02	Misto	\N	\N	\N	\N	\N
3398	81	2	138	Treinamento Heart e Triade Negra - Episodio 138	2020-06-09	Misto	\N	\N	\N	\N	\N
3399	81	2	139	Treinamento Heart e Triade Negra - Episodio 139	2020-06-16	Misto	\N	\N	\N	\N	\N
3400	81	2	140	Treinamento Heart e Triade Negra - Episodio 140	2020-06-23	Misto	\N	\N	\N	\N	\N
3401	81	2	141	Treinamento Heart e Triade Negra - Episodio 141	2020-06-30	Misto	\N	\N	\N	\N	\N
3402	81	2	142	Treinamento Heart e Triade Negra - Episodio 142	2020-07-07	Misto	\N	\N	\N	\N	\N
3403	81	2	143	Treinamento Heart e Triade Negra - Episodio 143	2020-07-14	Misto	\N	\N	\N	\N	\N
3404	81	2	144	Treinamento Heart e Triade Negra - Episodio 144	2020-07-21	Misto	\N	\N	\N	\N	\N
3405	81	2	145	Treinamento Heart e Triade Negra - Episodio 145	2020-07-28	Misto	\N	\N	\N	\N	\N
3406	81	2	146	Treinamento Heart e Triade Negra - Episodio 146	2020-08-04	Misto	\N	\N	\N	\N	\N
3407	81	2	147	Treinamento Heart e Triade Negra - Episodio 147	2020-08-11	Misto	\N	\N	\N	\N	\N
3408	81	2	148	Treinamento Heart e Triade Negra - Episodio 148	2020-08-18	Misto	\N	\N	\N	\N	\N
3409	81	2	149	Treinamento Heart e Triade Negra - Episodio 149	2020-08-25	Misto	\N	\N	\N	\N	\N
3410	81	2	150	Treinamento Heart e Triade Negra - Episodio 150	2020-09-01	Misto	\N	\N	\N	\N	\N
3411	81	2	151	Treinamento Heart e Triade Negra - Episodio 151	2020-09-08	Misto	\N	\N	\N	\N	\N
3412	81	2	152	Treinamento Heart e Triade Negra - Episodio 152	2020-09-15	Misto	\N	\N	\N	\N	\N
3413	81	2	153	Treinamento Heart e Triade Negra - Episodio 153	2020-09-22	Misto	\N	\N	\N	\N	\N
3414	81	2	154	Treinamento Heart e Triade Negra - Episodio 154	2020-09-29	Misto	\N	\N	\N	\N	\N
3415	81	2	155	Treinamento Heart e Triade Negra - Episodio 155	2020-10-06	Misto	\N	\N	\N	\N	\N
3416	81	2	156	Treinamento Heart e Triade Negra - Episodio 156	2020-10-13	Misto	\N	\N	\N	\N	\N
3417	81	2	157	Treinamento Heart e Triade Negra - Episodio 157	2020-10-20	Misto	\N	\N	\N	\N	\N
3418	81	2	158	Treinamento Heart e Triade Negra - Episodio 158	2020-10-27	Misto	\N	\N	\N	\N	\N
3419	81	2	159	Treinamento Heart e Triade Negra - Episodio 159	2020-11-03	Misto	\N	\N	\N	\N	\N
3420	81	2	160	Treinamento Heart e Triade Negra - Episodio 160	2020-11-10	Misto	\N	\N	\N	\N	\N
3421	81	2	161	Treinamento Heart e Triade Negra - Episodio 161	2020-11-17	Misto	\N	\N	\N	\N	\N
3422	81	2	162	Treinamento Heart e Triade Negra - Episodio 162	2020-11-24	Misto	\N	\N	\N	\N	\N
3423	81	2	163	Treinamento Heart e Triade Negra - Episodio 163	2020-12-01	Misto	\N	\N	\N	\N	\N
3424	81	2	164	Treinamento Heart e Triade Negra - Episodio 164	2020-12-08	Misto	\N	\N	\N	\N	\N
3425	81	2	165	Treinamento Heart e Triade Negra - Episodio 165	2020-12-15	Misto	\N	\N	\N	\N	\N
3426	81	2	166	Treinamento Heart e Triade Negra - Episodio 166	2020-12-22	Misto	\N	\N	\N	\N	\N
3427	81	2	167	Treinamento Heart e Triade Negra - Episodio 167	2020-12-29	Misto	\N	\N	\N	\N	\N
3428	81	2	168	Treinamento Heart e Triade Negra - Episodio 168	2021-01-05	Misto	\N	\N	\N	\N	\N
3429	81	2	169	Treinamento Heart e Triade Negra - Episodio 169	2021-01-12	Misto	\N	\N	\N	\N	\N
3430	81	2	170	Treinamento Heart e Triade Negra - Episodio 170	2021-01-19	Misto	\N	\N	\N	\N	\N
3431	82	5	1	Experimentos com o Micro-ondas Telefonico - Episodio 1	2011-04-06	Canonico	\N	\N	\N	\N	\N
3432	82	5	2	Experimentos com o Micro-ondas Telefonico - Episodio 2	2011-04-13	Canonico	\N	\N	\N	\N	\N
3433	82	5	3	Experimentos com o Micro-ondas Telefonico - Episodio 3	2011-04-20	Canonico	\N	\N	\N	\N	\N
3434	82	5	4	Experimentos com o Micro-ondas Telefonico - Episodio 4	2011-04-27	Canonico	\N	\N	\N	\N	\N
3435	82	5	5	Experimentos com o Micro-ondas Telefonico - Episodio 5	2011-05-04	Canonico	\N	\N	\N	\N	\N
3436	82	5	6	Experimentos com o Micro-ondas Telefonico - Episodio 6	2011-05-11	Canonico	\N	\N	\N	\N	\N
3437	82	5	7	Experimentos com o Micro-ondas Telefonico - Episodio 7	2011-05-18	Canonico	\N	\N	\N	\N	\N
3438	82	5	8	Experimentos com o Micro-ondas Telefonico - Episodio 8	2011-05-25	Canonico	\N	\N	\N	\N	\N
3439	82	5	9	Experimentos com o Micro-ondas Telefonico - Episodio 9	2011-06-01	Canonico	\N	\N	\N	\N	\N
3440	82	5	10	Experimentos com o Micro-ondas Telefonico - Episodio 10	2011-06-08	Canonico	\N	\N	\N	\N	\N
3441	82	5	11	Experimentos com o Micro-ondas Telefonico - Episodio 11	2011-06-15	Canonico	\N	\N	\N	\N	\N
3442	82	5	12	Experimentos com o Micro-ondas Telefonico - Episodio 12	2011-06-22	Canonico	\N	\N	\N	\N	\N
3443	83	5	13	Convergencia Alfa e Steins Gate - Episodio 13	2011-06-29	Canonico	\N	\N	\N	\N	\N
3444	83	5	14	Convergencia Alfa e Steins Gate - Episodio 14	2011-07-06	Canonico	\N	\N	\N	\N	\N
3445	83	5	15	Convergencia Alfa e Steins Gate - Episodio 15	2011-07-13	Canonico	\N	\N	\N	\N	\N
3446	83	5	16	Convergencia Alfa e Steins Gate - Episodio 16	2011-07-20	Canonico	\N	\N	\N	\N	\N
3447	83	5	17	Convergencia Alfa e Steins Gate - Episodio 17	2011-07-27	Canonico	\N	\N	\N	\N	\N
3448	83	5	18	Convergencia Alfa e Steins Gate - Episodio 18	2011-08-03	Canonico	\N	\N	\N	\N	\N
3449	83	5	19	Convergencia Alfa e Steins Gate - Episodio 19	2011-08-10	Canonico	\N	\N	\N	\N	\N
3450	83	5	20	Convergencia Alfa e Steins Gate - Episodio 20	2011-08-17	Canonico	\N	\N	\N	\N	\N
3451	83	5	21	Convergencia Alfa e Steins Gate - Episodio 21	2011-08-24	Canonico	\N	\N	\N	\N	\N
3452	83	5	22	Convergencia Alfa e Steins Gate - Episodio 22	2011-08-31	Canonico	\N	\N	\N	\N	\N
3453	83	5	23	Convergencia Alfa e Steins Gate - Episodio 23	2011-09-07	Canonico	\N	\N	\N	\N	\N
3454	83	5	24	Convergencia Alfa e Steins Gate - Episodio 24	2011-09-14	Canonico	\N	\N	\N	\N	\N
3455	84	5	1	Aincrad - Episodio 1	2012-07-08	Canonico	\N	\N	\N	\N	\N
3456	84	5	2	Aincrad - Episodio 2	2012-07-15	Canonico	\N	\N	\N	\N	\N
3457	84	5	3	Aincrad - Episodio 3	2012-07-22	Canonico	\N	\N	\N	\N	\N
3458	84	5	4	Aincrad - Episodio 4	2012-07-29	Canonico	\N	\N	\N	\N	\N
3459	84	5	5	Aincrad - Episodio 5	2012-08-05	Canonico	\N	\N	\N	\N	\N
3460	84	5	6	Aincrad - Episodio 6	2012-08-12	Canonico	\N	\N	\N	\N	\N
3461	84	5	7	Aincrad - Episodio 7	2012-08-19	Canonico	\N	\N	\N	\N	\N
3462	84	5	8	Aincrad - Episodio 8	2012-08-26	Canonico	\N	\N	\N	\N	\N
3463	84	5	9	Aincrad - Episodio 9	2012-09-02	Canonico	\N	\N	\N	\N	\N
3464	84	5	10	Aincrad - Episodio 10	2012-09-09	Canonico	\N	\N	\N	\N	\N
3465	84	5	11	Aincrad - Episodio 11	2012-09-16	Canonico	\N	\N	\N	\N	\N
3466	84	5	12	Aincrad - Episodio 12	2012-09-23	Canonico	\N	\N	\N	\N	\N
3467	84	5	13	Aincrad - Episodio 13	2012-09-30	Canonico	\N	\N	\N	\N	\N
3468	84	5	14	Aincrad - Episodio 14	2012-10-07	Canonico	\N	\N	\N	\N	\N
3469	85	5	15	Fairy Dance - Episodio 15	2012-10-14	Canonico	\N	\N	\N	\N	\N
3470	85	5	16	Fairy Dance - Episodio 16	2012-10-21	Canonico	\N	\N	\N	\N	\N
3471	85	5	17	Fairy Dance - Episodio 17	2012-10-28	Canonico	\N	\N	\N	\N	\N
3472	85	5	18	Fairy Dance - Episodio 18	2012-11-04	Canonico	\N	\N	\N	\N	\N
3473	85	5	19	Fairy Dance - Episodio 19	2012-11-11	Canonico	\N	\N	\N	\N	\N
3474	85	5	20	Fairy Dance - Episodio 20	2012-11-18	Canonico	\N	\N	\N	\N	\N
3475	85	5	21	Fairy Dance - Episodio 21	2012-11-25	Canonico	\N	\N	\N	\N	\N
3476	85	5	22	Fairy Dance - Episodio 22	2012-12-02	Canonico	\N	\N	\N	\N	\N
3477	85	5	23	Fairy Dance - Episodio 23	2012-12-09	Canonico	\N	\N	\N	\N	\N
3478	85	5	24	Fairy Dance - Episodio 24	2012-12-16	Canonico	\N	\N	\N	\N	\N
3479	85	5	25	Fairy Dance - Episodio 25	2012-12-23	Canonico	\N	\N	\N	\N	\N
3480	86	5	26	Phantom Bullet e Mother Rosario - Episodio 26	2014-07-05	Canonico	\N	\N	\N	\N	\N
3481	86	5	27	Phantom Bullet e Mother Rosario - Episodio 27	2014-07-12	Canonico	\N	\N	\N	\N	\N
3482	86	5	28	Phantom Bullet e Mother Rosario - Episodio 28	2014-07-19	Canonico	\N	\N	\N	\N	\N
3483	86	5	29	Phantom Bullet e Mother Rosario - Episodio 29	2014-07-26	Canonico	\N	\N	\N	\N	\N
3484	86	5	30	Phantom Bullet e Mother Rosario - Episodio 30	2014-08-02	Canonico	\N	\N	\N	\N	\N
3485	86	5	31	Phantom Bullet e Mother Rosario - Episodio 31	2014-08-09	Canonico	\N	\N	\N	\N	\N
3486	86	5	32	Phantom Bullet e Mother Rosario - Episodio 32	2014-08-16	Canonico	\N	\N	\N	\N	\N
3487	86	5	33	Phantom Bullet e Mother Rosario - Episodio 33	2014-08-23	Canonico	\N	\N	\N	\N	\N
3488	86	5	34	Phantom Bullet e Mother Rosario - Episodio 34	2014-08-30	Canonico	\N	\N	\N	\N	\N
3489	86	5	35	Phantom Bullet e Mother Rosario - Episodio 35	2014-09-06	Canonico	\N	\N	\N	\N	\N
3490	86	5	36	Phantom Bullet e Mother Rosario - Episodio 36	2014-09-13	Canonico	\N	\N	\N	\N	\N
3491	86	5	37	Phantom Bullet e Mother Rosario - Episodio 37	2014-09-20	Canonico	\N	\N	\N	\N	\N
3492	86	5	38	Phantom Bullet e Mother Rosario - Episodio 38	2014-09-27	Canonico	\N	\N	\N	\N	\N
3493	86	5	39	Phantom Bullet e Mother Rosario - Episodio 39	2014-10-04	Canonico	\N	\N	\N	\N	\N
3494	86	5	40	Phantom Bullet e Mother Rosario - Episodio 40	2014-10-11	Canonico	\N	\N	\N	\N	\N
3495	86	5	41	Phantom Bullet e Mother Rosario - Episodio 41	2014-10-18	Canonico	\N	\N	\N	\N	\N
3496	86	5	42	Phantom Bullet e Mother Rosario - Episodio 42	2014-10-25	Canonico	\N	\N	\N	\N	\N
3497	86	5	43	Phantom Bullet e Mother Rosario - Episodio 43	2014-11-01	Canonico	\N	\N	\N	\N	\N
3498	86	5	44	Phantom Bullet e Mother Rosario - Episodio 44	2014-11-08	Canonico	\N	\N	\N	\N	\N
3499	86	5	45	Phantom Bullet e Mother Rosario - Episodio 45	2014-11-15	Canonico	\N	\N	\N	\N	\N
3500	86	5	46	Phantom Bullet e Mother Rosario - Episodio 46	2014-11-22	Canonico	\N	\N	\N	\N	\N
3501	86	5	47	Phantom Bullet e Mother Rosario - Episodio 47	2014-11-29	Canonico	\N	\N	\N	\N	\N
3502	86	5	48	Phantom Bullet e Mother Rosario - Episodio 48	2014-12-06	Canonico	\N	\N	\N	\N	\N
3503	86	5	49	Phantom Bullet e Mother Rosario - Episodio 49	2014-12-13	Canonico	\N	\N	\N	\N	\N
3504	87	5	50	Alicization e Guerra do Submundo - Episodio 50	2018-10-07	Canonico	\N	\N	\N	\N	\N
3505	87	5	51	Alicization e Guerra do Submundo - Episodio 51	2018-10-14	Canonico	\N	\N	\N	\N	\N
3506	87	5	52	Alicization e Guerra do Submundo - Episodio 52	2018-10-21	Canonico	\N	\N	\N	\N	\N
3507	87	5	53	Alicization e Guerra do Submundo - Episodio 53	2018-10-28	Canonico	\N	\N	\N	\N	\N
3508	87	5	54	Alicization e Guerra do Submundo - Episodio 54	2018-11-04	Canonico	\N	\N	\N	\N	\N
3509	87	5	55	Alicization e Guerra do Submundo - Episodio 55	2018-11-11	Canonico	\N	\N	\N	\N	\N
3510	87	5	56	Alicization e Guerra do Submundo - Episodio 56	2018-11-18	Canonico	\N	\N	\N	\N	\N
3511	87	5	57	Alicization e Guerra do Submundo - Episodio 57	2018-11-25	Canonico	\N	\N	\N	\N	\N
3512	87	5	58	Alicization e Guerra do Submundo - Episodio 58	2018-12-02	Canonico	\N	\N	\N	\N	\N
3513	87	5	59	Alicization e Guerra do Submundo - Episodio 59	2018-12-09	Canonico	\N	\N	\N	\N	\N
3514	87	5	60	Alicization e Guerra do Submundo - Episodio 60	2018-12-16	Canonico	\N	\N	\N	\N	\N
3515	87	5	61	Alicization e Guerra do Submundo - Episodio 61	2018-12-23	Canonico	\N	\N	\N	\N	\N
3516	87	5	62	Alicization e Guerra do Submundo - Episodio 62	2018-12-30	Canonico	\N	\N	\N	\N	\N
3517	87	5	63	Alicization e Guerra do Submundo - Episodio 63	2019-01-06	Canonico	\N	\N	\N	\N	\N
3518	87	5	64	Alicization e Guerra do Submundo - Episodio 64	2019-01-13	Canonico	\N	\N	\N	\N	\N
3519	87	5	65	Alicization e Guerra do Submundo - Episodio 65	2019-01-20	Canonico	\N	\N	\N	\N	\N
3520	87	5	66	Alicization e Guerra do Submundo - Episodio 66	2019-01-27	Canonico	\N	\N	\N	\N	\N
3521	87	5	67	Alicization e Guerra do Submundo - Episodio 67	2019-02-03	Canonico	\N	\N	\N	\N	\N
3522	87	5	68	Alicization e Guerra do Submundo - Episodio 68	2019-02-10	Canonico	\N	\N	\N	\N	\N
3523	87	5	69	Alicization e Guerra do Submundo - Episodio 69	2019-02-17	Canonico	\N	\N	\N	\N	\N
3524	87	5	70	Alicization e Guerra do Submundo - Episodio 70	2019-02-24	Canonico	\N	\N	\N	\N	\N
3525	87	5	71	Alicization e Guerra do Submundo - Episodio 71	2019-03-03	Canonico	\N	\N	\N	\N	\N
3526	87	5	72	Alicization e Guerra do Submundo - Episodio 72	2019-03-10	Canonico	\N	\N	\N	\N	\N
3527	87	5	73	Alicization e Guerra do Submundo - Episodio 73	2019-03-17	Canonico	\N	\N	\N	\N	\N
3528	87	5	74	Alicization e Guerra do Submundo - Episodio 74	2019-03-24	Canonico	\N	\N	\N	\N	\N
3529	87	5	75	Alicization e Guerra do Submundo - Episodio 75	2019-03-31	Canonico	\N	\N	\N	\N	\N
3530	87	5	76	Alicization e Guerra do Submundo - Episodio 76	2019-04-07	Canonico	\N	\N	\N	\N	\N
3531	87	5	77	Alicization e Guerra do Submundo - Episodio 77	2019-04-14	Canonico	\N	\N	\N	\N	\N
3532	87	5	78	Alicization e Guerra do Submundo - Episodio 78	2019-04-21	Canonico	\N	\N	\N	\N	\N
3533	87	5	79	Alicization e Guerra do Submundo - Episodio 79	2019-04-28	Canonico	\N	\N	\N	\N	\N
3534	87	5	80	Alicization e Guerra do Submundo - Episodio 80	2019-05-05	Canonico	\N	\N	\N	\N	\N
3535	87	5	81	Alicization e Guerra do Submundo - Episodio 81	2019-05-12	Canonico	\N	\N	\N	\N	\N
3536	87	5	82	Alicization e Guerra do Submundo - Episodio 82	2019-05-19	Canonico	\N	\N	\N	\N	\N
3537	87	5	83	Alicization e Guerra do Submundo - Episodio 83	2019-05-26	Canonico	\N	\N	\N	\N	\N
3538	87	5	84	Alicization e Guerra do Submundo - Episodio 84	2019-06-02	Canonico	\N	\N	\N	\N	\N
3539	87	5	85	Alicization e Guerra do Submundo - Episodio 85	2019-06-09	Canonico	\N	\N	\N	\N	\N
3540	87	5	86	Alicization e Guerra do Submundo - Episodio 86	2019-06-16	Canonico	\N	\N	\N	\N	\N
3541	87	5	87	Alicization e Guerra do Submundo - Episodio 87	2019-06-23	Canonico	\N	\N	\N	\N	\N
3542	87	5	88	Alicization e Guerra do Submundo - Episodio 88	2019-06-30	Canonico	\N	\N	\N	\N	\N
3543	87	5	89	Alicization e Guerra do Submundo - Episodio 89	2019-07-07	Canonico	\N	\N	\N	\N	\N
3544	87	5	90	Alicization e Guerra do Submundo - Episodio 90	2019-07-14	Canonico	\N	\N	\N	\N	\N
3545	87	5	91	Alicization e Guerra do Submundo - Episodio 91	2019-07-21	Canonico	\N	\N	\N	\N	\N
3546	87	5	92	Alicization e Guerra do Submundo - Episodio 92	2019-07-28	Canonico	\N	\N	\N	\N	\N
3547	87	5	93	Alicization e Guerra do Submundo - Episodio 93	2019-08-04	Canonico	\N	\N	\N	\N	\N
3548	87	5	94	Alicization e Guerra do Submundo - Episodio 94	2019-08-11	Canonico	\N	\N	\N	\N	\N
3549	87	5	95	Alicization e Guerra do Submundo - Episodio 95	2019-08-18	Canonico	\N	\N	\N	\N	\N
3550	87	5	96	Alicization e Guerra do Submundo - Episodio 96	2019-08-25	Canonico	\N	\N	\N	\N	\N
3551	88	1	1	Fuga de Grace Field House - Episodio 1	2019-01-11	Canonico	\N	\N	\N	\N	\N
3552	88	1	2	Fuga de Grace Field House - Episodio 2	2019-01-18	Canonico	\N	\N	\N	\N	\N
3553	88	1	3	Fuga de Grace Field House - Episodio 3	2019-01-25	Canonico	\N	\N	\N	\N	\N
3554	88	1	4	Fuga de Grace Field House - Episodio 4	2019-02-01	Canonico	\N	\N	\N	\N	\N
3555	88	1	5	Fuga de Grace Field House - Episodio 5	2019-02-08	Canonico	\N	\N	\N	\N	\N
3556	88	1	6	Fuga de Grace Field House - Episodio 6	2019-02-15	Canonico	\N	\N	\N	\N	\N
3557	88	1	7	Fuga de Grace Field House - Episodio 7	2019-02-22	Canonico	\N	\N	\N	\N	\N
3558	88	1	8	Fuga de Grace Field House - Episodio 8	2019-03-01	Canonico	\N	\N	\N	\N	\N
3559	88	1	9	Fuga de Grace Field House - Episodio 9	2019-03-08	Canonico	\N	\N	\N	\N	\N
3560	88	1	10	Fuga de Grace Field House - Episodio 10	2019-03-15	Canonico	\N	\N	\N	\N	\N
3561	88	1	11	Fuga de Grace Field House - Episodio 11	2019-03-22	Canonico	\N	\N	\N	\N	\N
3562	88	1	12	Fuga de Grace Field House - Episodio 12	2019-03-29	Canonico	\N	\N	\N	\N	\N
3563	89	1	13	Mundo Exterior e Corte de Arcos - Episodio 13	2021-01-08	Misto	\N	\N	\N	\N	\N
3564	89	1	14	Mundo Exterior e Corte de Arcos - Episodio 14	2021-01-15	Misto	\N	\N	\N	\N	\N
3565	89	1	15	Mundo Exterior e Corte de Arcos - Episodio 15	2021-01-22	Misto	\N	\N	\N	\N	\N
3566	89	1	16	Mundo Exterior e Corte de Arcos - Episodio 16	2021-01-29	Misto	\N	\N	\N	\N	\N
3567	89	1	17	Mundo Exterior e Corte de Arcos - Episodio 17	2021-02-05	Misto	\N	\N	\N	\N	\N
3568	89	1	18	Mundo Exterior e Corte de Arcos - Episodio 18	2021-02-12	Misto	\N	\N	\N	\N	\N
3569	89	1	19	Mundo Exterior e Corte de Arcos - Episodio 19	2021-02-19	Misto	\N	\N	\N	\N	\N
3570	89	1	20	Mundo Exterior e Corte de Arcos - Episodio 20	2021-02-26	Misto	\N	\N	\N	\N	\N
3571	89	1	21	Mundo Exterior e Corte de Arcos - Episodio 21	2021-03-05	Misto	\N	\N	\N	\N	\N
3572	89	1	22	Mundo Exterior e Corte de Arcos - Episodio 22	2021-03-12	Misto	\N	\N	\N	\N	\N
3573	89	1	23	Mundo Exterior e Corte de Arcos - Episodio 23	2021-03-19	Misto	\N	\N	\N	\N	\N
\.


--
-- Data for Name: estudio; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.estudio (id_estudio, nome) FROM stdin;
1	Toei Animation
2	Studio Pierrot
3	Madhouse
4	Wit Studio
5	MAPPA
6	Bones
7	David Production
8	Gallop
9	Group TAC
10	White Fox
11	A-1 Pictures
12	CloverWorks
\.


--
-- Data for Name: personagem; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.personagem (id_personagem, id_anime, id_episodio_estreia, nome, faccao) FROM stdin;
1	1	1	Monkey D. Luffy	Chapeus de Palha
2	1	1	Nami	Chapeus de Palha
3	1	2	Roronoa Zoro	Chapeus de Palha
4	1	9	Usopp	Chapeus de Palha
5	1	20	Sanji	Chapeus de Palha
6	1	67	Nico Robin	Chapeus de Palha
7	1	81	Tony Tony Chopper	Chapeus de Palha
8	1	91	Portgas D. Ace	Piratas do Barba Branca
9	1	233	Franky	Chapeus de Palha
10	1	337	Brook	Chapeus de Palha
11	1	392	Trafalgar Law	Piratas Heart
12	1	739	Kaido	Piratas das Feras
13	2	1086	Naruto Uzumaki	Konoha
14	2	1086	Sasuke Uchiha	Konoha
15	2	1086	Sakura Haruno	Konoha
16	2	1088	Kakashi Hatake	Konoha
17	2	1105	Gaara	Vila da Areia
18	2	1106	Rock Lee	Konoha
19	2	1112	Orochimaru	Vila do Som
20	2	1137	Jiraiya	Sannin
21	2	1165	Itachi Uchiha	Akatsuki
22	2	1170	Tsunade	Sannin
23	3	1306	Ichigo Kurosaki	Shinigami Substituto
24	3	1306	Rukia Kuchiki	Gotei 13
25	3	1316	Uryu Ishida	Quincy
26	3	1321	Renji Abarai	Gotei 13
27	3	1321	Byakuya Kuchiki	Gotei 13
28	3	1328	Sosuke Aizen	Gotei 13
29	3	1341	Kenpachi Zaraki	Gotei 13
30	3	1418	Ulquiorra Cifer	Espada
31	3	1421	Grimmjow Jaegerjaquez	Espada
32	4	1672	Son Goku	Guerreiros Z
33	4	1672	Son Gohan	Guerreiros Z
34	4	1672	Piccolo	Guerreiros Z
35	4	1676	Vegeta	Saiyajins
36	4	1715	Freeza	Exercito de Freeza
37	4	1790	Trunks do Futuro	Guerreiros Z
38	4	1812	Cell	Androides
39	4	1902	Majin Boo	Forca Majin
40	5	1963	Gon Freecss	Associacao Hunter
41	5	1963	Kurapika	Associacao Hunter
42	5	1963	Leorio Paradinight	Associacao Hunter
43	5	1965	Killua Zoldyck	Familia Zoldyck
44	5	1965	Hisoka Morow	Trupe Fantasma
45	5	2003	Chrollo Lucilfer	Trupe Fantasma
46	5	2046	Neferpitou	Formigas Quimera
47	5	2053	Meruem	Formigas Quimera
48	6	2111	Eren Yeager	Tropa de Exploracao
49	6	2111	Mikasa Ackerman	Tropa de Exploracao
50	6	2111	Armin Arlert	Tropa de Exploracao
51	6	2112	Reiner Braun	Guerreiros de Marley
52	6	2119	Levi Ackerman	Tropa de Exploracao
53	6	2122	Erwin Smith	Tropa de Exploracao
54	6	2147	Zeke Yeager	Guerreiros de Marley
55	7	2200	Ken Kaneki	Anteiku
56	7	2200	Touka Kirishima	Anteiku
57	7	2200	Rize Kamishiro	Ghoul Independente
58	7	2207	Juzo Suzuya	CCG
59	7	2223	Kishou Arima	CCG
60	7	2224	Haise Sasaki	Esquadrao Quinx
61	8	2248	Light Yagami	Kira
62	8	2248	Ryuk	Shinigami
63	8	2249	L Lawliet	Forca-Tarefa
64	8	2258	Misa Amane	Segundo Kira
65	8	2273	Near	SPK
66	8	2273	Mello	Mafia
67	9	2285	Edward Elric	Alquimistas Federais
68	9	2285	Alphonse Elric	Alquimistas Federais
69	9	2285	Roy Mustang	Exercito de Amestris
70	9	2286	Winry Rockbell	Resembool
71	9	2288	Scar	Ishvalianos
72	9	2299	Ling Yao	Xing
73	10	2349	Ippo Makunouchi	Ginasio Kamogawa
74	10	2349	Mamoru Takamura	Ginasio Kamogawa
75	10	2350	Genji Kamogawa	Ginasio Kamogawa
76	10	2353	Ichiro Miyata	Ginasio Kawahara
77	10	2369	Ryo Mashiba	Ginasio Toho
78	10	2381	Takeshi Sendo	Ginasio Naniwa
79	11	2425	Yusuke Urameshi	Detetives Espirituais
80	11	2425	Kazuma Kuwabara	Detetives Espirituais
81	11	2430	Hiei	Makai
82	11	2430	Kurama	Makai
83	11	2446	Toguro Caculador	Time Toguro
84	11	2491	Shinobu Sensui	Sete de Sensui
85	12	2537	Yuji Itadori	Escola Jujutsu Tokyo
86	12	2537	Megumi Fushiguro	Escola Jujutsu Tokyo
87	12	2538	Satoru Gojo	Escola Jujutsu Tokyo
88	12	2539	Nobara Kugisaki	Escola Jujutsu Tokyo
89	12	2544	Mahito	Maldicoes
90	12	2561	Suguru Geto	Usuarios de Maldicao
91	13	2584	Baki Hanma	Lutadores Subterraneos
92	13	2587	Yujiro Hanma	Ogro
93	13	2600	Kaoru Hanayama	Yakuza
94	13	2608	Doppo Orochi	Shinshinkai
95	13	2618	Jack Hanma	Lutadores Subterraneos
96	14	2632	Yugi Muto	Duelistas
97	14	2632	Seto Kaiba	KaibaCorp
98	14	2632	Joey Wheeler	Duelistas
99	14	2633	Maximillion Pegasus	Ilusoes Industriais
100	14	2683	Marik Ishtar	Rare Hunters
101	15	2856	Jonathan Joestar	Familia Joestar
102	15	2856	Dio Brando	Vampiros
103	15	2865	Joseph Joestar	Familia Joestar
104	15	2882	Jotaro Kujo	Crusaders
105	15	2930	Josuke Higashikata	Morioh
106	15	2969	Giorno Giovanna	Passione
107	15	3008	Jolyne Cujoh	Familia Joestar
108	16	3046	Hanamichi Sakuragi	Shohoku
109	16	3047	Kaede Rukawa	Shohoku
110	16	3049	Takenori Akagi	Shohoku
111	16	3065	Ryota Miyagi	Shohoku
112	16	3067	Hisashi Mitsui	Shohoku
113	16	3082	Akira Sendoh	Ryonan
114	17	3147	Seiya de Pegaso	Cavaleiros de Bronze
115	17	3148	Shiryu de Dragao	Cavaleiros de Bronze
116	17	3149	Hyoga de Cisne	Cavaleiros de Bronze
117	17	3150	Shun de Andromeda	Cavaleiros de Bronze
118	17	3154	Ikki de Fenix	Cavaleiros de Bronze
119	17	3188	Saga de Gemeos	Cavaleiros de Ouro
120	18	3261	Asta	Touros Negros
121	18	3261	Yuno	Alvorecer Dourado
122	18	3264	Yami Sukehiro	Touros Negros
123	18	3265	Noelle Silva	Touros Negros
124	18	3294	Licht	Olho do Sol da Meia-Noite
125	19	3431	Rintaro Okabe	Laboratorio de Gadgets
126	19	3431	Kurisu Makise	Laboratorio de Gadgets
127	19	3431	Mayuri Shiina	Laboratorio de Gadgets
128	19	3432	Itaru Hashida	Laboratorio de Gadgets
129	20	3455	Kirito	Aincrad
130	20	3456	Asuna Yuuki	Cavaleiros do Juramento
131	20	3480	Sinon	Gun Gale Online
132	20	3504	Eugeo	Underworld
133	21	3551	Emma	Grace Field
134	21	3551	Norman	Grace Field
135	21	3551	Ray	Grace Field
136	21	3551	Isabella	Grace Field
\.


--
-- Name: anime_id_anime_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.anime_id_anime_seq', 1, false);


--
-- Name: arco_id_arco_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.arco_id_arco_seq', 1, false);


--
-- Name: avaliacao_publico_id_avaliacao_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.avaliacao_publico_id_avaliacao_seq', 1, false);


--
-- Name: emissora_id_emissora_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.emissora_id_emissora_seq', 1, false);


--
-- Name: episodio_id_episodio_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.episodio_id_episodio_seq', 5, true);


--
-- Name: estudio_id_estudio_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.estudio_id_estudio_seq', 1, false);


--
-- Name: personagem_id_personagem_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.personagem_id_personagem_seq', 1, false);


--
-- Name: anime anime_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.anime
    ADD CONSTRAINT anime_pkey PRIMARY KEY (id_anime);


--
-- Name: arco arco_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.arco
    ADD CONSTRAINT arco_pkey PRIMARY KEY (id_arco);


--
-- Name: avaliacao_publico avaliacao_publico_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.avaliacao_publico
    ADD CONSTRAINT avaliacao_publico_pkey PRIMARY KEY (id_avaliacao);


--
-- Name: emissora emissora_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.emissora
    ADD CONSTRAINT emissora_pkey PRIMARY KEY (id_emissora);


--
-- Name: episodio episodio_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.episodio
    ADD CONSTRAINT episodio_pkey PRIMARY KEY (id_episodio);


--
-- Name: estudio estudio_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.estudio
    ADD CONSTRAINT estudio_pkey PRIMARY KEY (id_estudio);


--
-- Name: personagem personagem_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.personagem
    ADD CONSTRAINT personagem_pkey PRIMARY KEY (id_personagem);


--
-- Name: anime anime_id_estudio_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.anime
    ADD CONSTRAINT anime_id_estudio_fkey FOREIGN KEY (id_estudio) REFERENCES public.estudio(id_estudio);


--
-- Name: arco arco_id_anime_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.arco
    ADD CONSTRAINT arco_id_anime_fkey FOREIGN KEY (id_anime) REFERENCES public.anime(id_anime);


--
-- Name: avaliacao_publico avaliacao_publico_id_episodio_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.avaliacao_publico
    ADD CONSTRAINT avaliacao_publico_id_episodio_fkey FOREIGN KEY (id_episodio) REFERENCES public.episodio(id_episodio);


--
-- Name: episodio episodio_id_arco_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.episodio
    ADD CONSTRAINT episodio_id_arco_fkey FOREIGN KEY (id_arco) REFERENCES public.arco(id_arco);


--
-- Name: episodio episodio_id_emissora_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.episodio
    ADD CONSTRAINT episodio_id_emissora_fkey FOREIGN KEY (id_emissora) REFERENCES public.emissora(id_emissora);


--
-- Name: personagem personagem_id_anime_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.personagem
    ADD CONSTRAINT personagem_id_anime_fkey FOREIGN KEY (id_anime) REFERENCES public.anime(id_anime);


--
-- Name: personagem personagem_id_episodio_estreia_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.personagem
    ADD CONSTRAINT personagem_id_episodio_estreia_fkey FOREIGN KEY (id_episodio_estreia) REFERENCES public.episodio(id_episodio);


--
-- PostgreSQL database dump complete
--

\unrestrict 6bv1uVawzh4ItF2VMWmbDKRTeerPttsrrTwBb6dSRkAvhVCWvUXr9IqAufd0fCh

