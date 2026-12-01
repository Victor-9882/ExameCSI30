import csv
import random
from datetime import date, timedelta

random.seed(42)

arcos_config = [
    # 1. One Piece
    (1, 1, 1, "East Blue", 1, 61, date(1999, 10, 20), "Canonico", 8.1, 3200),
    (2, 1, 1, "Alabasta", 62, 135, date(2001, 3, 21), "Canonico", 8.3, 3500),
    (3, 1, 1, "Skypiea", 136, 206, date(2002, 12, 8), "Canonico", 7.9, 3100),
    (4, 1, 1, "Water 7 e Enies Lobby", 207, 325, date(2004, 10, 31), "Canonico", 8.9, 5400),
    (5, 1, 1, "Thriller Bark", 326, 384, date(2007, 10, 14), "Canonico", 8.0, 3300),
    (6, 1, 1, "Guerra de Marineford", 385, 516, date(2009, 1, 18), "Canonico", 9.1, 6800),
    (7, 1, 1, "Ilha dos Homens-Peixe", 517, 574, date(2011, 10, 2), "Canonico", 7.6, 3600),
    (8, 1, 1, "Dressrosa", 575, 746, date(2013, 1, 6), "Canonico", 8.2, 4100),
    (9, 1, 1, "Whole Cake Island", 747, 877, date(2016, 6, 26), "Canonico", 8.4, 4500),
    (10, 1, 1, "Pais de Wano", 878, 1085, date(2019, 4, 14), "Canonico", 8.8, 7200),
    # 2. Naruto
    (11, 2, 2, "Pais das Ondas", 1, 19, date(2002, 10, 3), "Canonico", 8.2, 4100),
    (12, 2, 2, "Exames Chunin", 20, 67, date(2003, 2, 20), "Canonico", 8.7, 5200),
    (13, 2, 2, "Destruicao de Konoha", 68, 80, date(2004, 1, 28), "Canonico", 8.6, 4800),
    (14, 2, 2, "Busca por Tsunade", 81, 100, date(2004, 5, 5), "Canonico", 8.1, 3900),
    (15, 2, 2, "Resgate de Sasuke", 101, 135, date(2004, 9, 22), "Canonico", 8.9, 5900),
    (16, 2, 2, "Missoes Pos-Sasuke", 136, 220, date(2005, 5, 25), "Filler", 5.8, 2100),
    # 3. Bleach
    (17, 3, 2, "Agente Shinigami", 1, 20, date(2004, 10, 5), "Canonico", 7.9, 3400),
    (18, 3, 2, "Soul Society", 21, 63, date(2005, 3, 1), "Canonico", 8.8, 5100),
    (19, 3, 2, "Os Bounts", 64, 109, date(2006, 1, 17), "Filler", 5.6, 1900),
    (20, 3, 2, "Arrancar e Hueco Mundo", 110, 229, date(2007, 1, 10), "Canonico", 8.4, 4400),
    (21, 3, 2, "Zanpakuto Rebeldes", 230, 265, date(2009, 7, 28), "Filler", 6.5, 2200),
    (22, 3, 2, "Batalha de Karakura e Fullbring", 266, 366, date(2010, 4, 13), "Canonico", 8.3, 4200),
    # 4. Dragon Ball Z
    (23, 4, 1, "Saga Saiyajin", 1, 35, date(1989, 4, 26), "Canonico", 8.4, 4600),
    (24, 4, 1, "Saga Freeza", 36, 107, date(1990, 2, 7), "Canonico", 8.6, 5100),
    (25, 4, 1, "Saga Garlic Jr.", 108, 117, date(1991, 9, 18), "Filler", 6.1, 2300),
    (26, 4, 1, "Saga Androides e Cell", 118, 194, date(1991, 11, 27), "Canonico", 8.7, 5300),
    (27, 4, 1, "Saga Majin Boo", 195, 291, date(1993, 7, 28), "Canonico", 8.3, 4700),
    # 5. Hunter x Hunter (2011)
    (28, 5, 3, "Exame Hunter", 1, 26, date(2011, 10, 2), "Canonico", 8.3, 4900),
    (29, 5, 3, "Torre Celestial", 27, 36, date(2012, 4, 15), "Canonico", 8.5, 5100),
    (30, 5, 3, "Yorknew City", 37, 58, date(2012, 6, 24), "Canonico", 9.1, 6400),
    (31, 5, 3, "Greed Island", 59, 75, date(2012, 12, 9), "Canonico", 8.4, 5000),
    (32, 5, 3, "Formigas Quimera", 76, 136, date(2013, 4, 21), "Canonico", 9.2, 7800),
    (33, 5, 3, "Eleicao do Presidente", 137, 148, date(2014, 7, 9), "Canonico", 8.8, 5800),
    # 6. Attack on Titan
    (34, 6, 4, "Queda de Shiganshina e Trost", 1, 13, date(2013, 4, 7), "Canonico", 8.8, 12000),
    (35, 6, 4, "Tita Femea", 14, 25, date(2013, 7, 14), "Canonico", 8.9, 11500),
    (36, 6, 4, "Choque de Titas", 26, 37, date(2017, 4, 1), "Canonico", 9.1, 14000),
    (37, 6, 4, "Retorno a Shiganshina", 38, 59, date(2018, 7, 23), "Canonico", 9.4, 18500),
    (38, 6, 4, "Marley e Guerra pelo Paraiso", 60, 89, date(2020, 12, 7), "Canonico", 9.3, 21000),
    # 7. Tokyo Ghoul
    (39, 7, 5, "Despertar Ghoul e Aogiri", 1, 12, date(2014, 7, 4), "Canonico", 8.4, 8500),
    (40, 7, 5, "Rota A", 13, 24, date(2015, 1, 9), "Misto", 6.9, 5200),
    (41, 7, 5, "Esquadrao Quinx", 25, 36, date(2018, 4, 3), "Canonico", 6.2, 3800),
    (42, 7, 5, "Guerra Final", 37, 48, date(2018, 10, 9), "Canonico", 5.7, 3400),
    # 8. Death Note
    (43, 8, 3, "O Caderno e o Confronto com L", 1, 15, date(2006, 10, 4), "Canonico", 9.0, 11200),
    (44, 8, 3, "Confinamento e Grupo Yotsuba", 16, 25, date(2007, 1, 24), "Canonico", 8.7, 9800),
    (45, 8, 3, "Sucessores Near e Mello", 26, 37, date(2007, 4, 11), "Canonico", 8.2, 9100),
    # 9. Fullmetal Alchemist: Brotherhood
    (46, 9, 4, "Alquimista Federal e Laboratorio 5", 1, 14, date(2009, 4, 5), "Canonico", 8.6, 7400),
    (47, 9, 4, "Dublith, Briggs e Conspiracao", 15, 45, date(2009, 7, 12), "Canonico", 9.0, 8200),
    (48, 9, 4, "Dia Prometido", 46, 64, date(2010, 2, 21), "Canonico", 9.5, 11500),
    # 10. Hajime no Ippo
    (49, 10, 3, "Estreia Profissional e Torneio de Novatos", 1, 28, date(2000, 10, 4), "Canonico", 8.4, 2800),
    (50, 10, 3, "Torneio Classe A e Desafio ao Titulo", 29, 57, date(2001, 4, 18), "Canonico", 8.7, 3100),
    (51, 10, 3, "Cinturao Japones contra Sendo", 58, 76, date(2001, 11, 7), "Canonico", 9.1, 3900),
    # 11. Yu Yu Hakusho
    (52, 11, 1, "Detetive Espiritual e Bestas Sagradas", 1, 25, date(1992, 10, 10), "Canonico", 8.1, 2900),
    (53, 11, 1, "Torneio das Trevas", 26, 66, date(1993, 4, 10), "Canonico", 9.0, 4300),
    (54, 11, 1, "Capitulo Negro", 67, 94, date(1994, 1, 29), "Canonico", 8.6, 3500),
    (55, 11, 1, "Tres Reis do Makai", 95, 112, date(1994, 8, 13), "Canonico", 8.2, 3100),
    # 12. Jujutsu Kaisen
    (56, 12, 4, "Amaldicoados e Intercambio", 1, 24, date(2020, 10, 3), "Canonico", 8.6, 9400),
    (57, 12, 4, "Inventario Oculto e Incidente de Shibuya", 25, 47, date(2023, 7, 6), "Canonico", 9.2, 14800),
    # 13. Baki the Grappler
    (58, 13, 2, "Treinamento Infantil e Saga Yasha", 1, 24, date(2001, 1, 8), "Canonico", 7.3, 1400),
    (59, 13, 2, "Torneio Maximo Subterraneo", 25, 48, date(2001, 7, 9), "Canonico", 7.8, 1750),
    # 14. Yu-Gi-Oh! Duel Monsters
    (60, 14, 2, "Reino dos Duelistas", 1, 51, date(2000, 4, 18), "Canonico", 7.8, 2200),
    (61, 14, 2, "Cidade das Batalhas", 52, 97, date(2001, 4, 17), "Canonico", 8.3, 2600),
    (62, 14, 2, "Mundo Virtual de Noah", 98, 121, date(2002, 3, 12), "Filler", 6.4, 1500),
    (63, 14, 2, "Finais da Cidade das Batalhas", 122, 144, date(2002, 8, 27), "Canonico", 8.5, 2800),
    (64, 14, 2, "Despertar dos Dragoes", 145, 184, date(2003, 2, 18), "Filler", 7.1, 1800),
    (65, 14, 2, "Memorias do Farao", 185, 224, date(2003, 12, 24), "Canonico", 8.4, 2500),
    # 15. JoJo's Bizarre Adventure
    (66, 15, 5, "Phantom Blood e Battle Tendency", 1, 26, date(2012, 10, 6), "Canonico", 8.4, 5200),
    (67, 15, 5, "Stardust Crusaders", 27, 74, date(2014, 4, 5), "Canonico", 8.6, 6100),
    (68, 15, 5, "Diamond is Unbreakable", 75, 113, date(2016, 4, 2), "Canonico", 8.7, 5900),
    (69, 15, 5, "Golden Wind", 114, 152, date(2018, 10, 6), "Canonico", 8.8, 6500),
    (70, 15, 5, "Stone Ocean", 153, 190, date(2021, 12, 1), "Canonico", 8.5, 5400),
    # 16. Slam Dunk
    (71, 16, 6, "Inicio no Shohoku e Jogos Treino", 1, 30, date(1993, 10, 16), "Canonico", 8.2, 2100),
    (72, 16, 6, "Eliminatorias de Kanagawa", 31, 84, date(1994, 6, 4), "Canonico", 8.7, 2600),
    (73, 16, 6, "Preparacao Nacional", 85, 101, date(1995, 10, 21), "Misto", 7.6, 1800),
    # 17. Cavaleiros do Zodiaco
    (74, 17, 6, "Guerra Galactica e Cavaleiros Negros", 1, 22, date(1986, 10, 11), "Canonico", 7.7, 2300),
    (75, 17, 6, "Cavaleiros de Prata e Doze Casas", 23, 73, date(1987, 3, 21), "Canonico", 8.7, 3400),
    (76, 17, 6, "Saga de Asgard", 74, 99, date(1988, 4, 23), "Filler", 8.3, 2700),
    (77, 17, 6, "Saga de Poseidon", 100, 114, date(1988, 11, 19), "Canonico", 8.2, 2600),
    # 18. Black Clover
    (78, 18, 2, "Entrada nos Touros Negros e Masmorra", 1, 27, date(2017, 10, 3), "Canonico", 7.1, 3100),
    (79, 18, 2, "Olho do Sol da Meia-Noite e Floresta das Bruxas", 28, 72, date(2018, 4, 17), "Canonico", 7.9, 3600),
    (80, 18, 2, "Reencarnacao dos Elfos", 73, 129, date(2019, 3, 5), "Canonico", 8.6, 4800),
    (81, 18, 2, "Treinamento Heart e Triade Negra", 130, 170, date(2020, 4, 14), "Misto", 8.4, 4500),
    # 19. Steins;Gate
    (82, 19, 5, "Experimentos com o Micro-ondas Telefonico", 1, 12, date(2011, 4, 6), "Canonico", 8.3, 8900),
    (83, 19, 5, "Convergencia Alfa e Steins Gate", 13, 24, date(2011, 6, 29), "Canonico", 9.4, 12400),
    # 20. Sword Art Online
    (84, 20, 5, "Aincrad", 1, 14, date(2012, 7, 8), "Canonico", 8.3, 10500),
    (85, 20, 5, "Fairy Dance", 15, 25, date(2012, 10, 14), "Canonico", 6.7, 7900),
    (86, 20, 5, "Phantom Bullet e Mother Rosario", 26, 49, date(2014, 7, 5), "Canonico", 7.4, 6800),
    (87, 20, 5, "Alicization e Guerra do Submundo", 50, 96, date(2018, 10, 7), "Canonico", 7.8, 6200),
    # 21. The Promised Neverland
    (88, 21, 1, "Fuga de Grace Field House", 1, 12, date(2019, 1, 11), "Canonico", 8.8, 9200),
    (89, 21, 1, "Mundo Exterior e Corte de Arcos", 13, 23, date(2021, 1, 8), "Misto", 5.2, 5400),
]

episodios = []
avaliacoes = []
ep_lookup = {}

id_ep = 1
id_av = 1

for id_arco, id_anime, id_emissora, nome_arco, ep_ini, ep_fim, dt_ini, tipo_padrao, nota_base, votos_base in arcos_config:
    total_eps_arco = ep_fim - ep_ini + 1
    for idx, num_ep in enumerate(range(ep_ini, ep_fim + 1)):
        data_ep = dt_ini + timedelta(days=7 * idx)
        
        tipo = tipo_padrao
        if tipo_padrao == "Canonico" and id_anime in (1, 2, 3, 4, 14, 17, 18) and total_eps_arco >= 30 and random.random() < 0.07:
            tipo = "Filler"
        
        titulo_ep = f"{nome_arco} - Episodio {num_ep}"
        episodios.append([id_ep, id_arco, id_emissora, num_ep, titulo_ep, data_ep.isoformat(), tipo])
        ep_lookup[(id_anime, num_ep)] = id_ep
        
        ajuste = -1.6 if (tipo == "Filler" and tipo_padrao == "Canonico") else random.uniform(-0.42, 0.52)
        if idx >= total_eps_arco - 2 and tipo == "Canonico":
            ajuste += 0.38
        
        nota_imdb = round(min(9.9, max(4.0, nota_base + ajuste)), 2)
        votos_imdb = max(500, int(votos_base * random.uniform(0.8, 1.35)))
        avaliacoes.append([id_av, id_ep, nota_imdb, votos_imdb, "IMDb"])
        id_av += 1
        
        nota_mal = round(min(9.9, max(3.8, nota_imdb - random.uniform(0.05, 0.25))), 2)
        votos_mal = max(800, int(votos_imdb * random.uniform(1.1, 1.5)))
        avaliacoes.append([id_av, id_ep, nota_mal, votos_mal, "MyAnimeList"])
        id_av += 1
        
        id_ep += 1

personagens_reais = [
    # 1. One Piece
    (1, 1, "Monkey D. Luffy", "Chapeus de Palha"), (1, 1, "Nami", "Chapeus de Palha"),
    (1, 2, "Roronoa Zoro", "Chapeus de Palha"), (1, 9, "Usopp", "Chapeus de Palha"),
    (1, 20, "Sanji", "Chapeus de Palha"), (1, 67, "Nico Robin", "Chapeus de Palha"),
    (1, 81, "Tony Tony Chopper", "Chapeus de Palha"), (1, 91, "Portgas D. Ace", "Piratas do Barba Branca"),
    (1, 233, "Franky", "Chapeus de Palha"), (1, 337, "Brook", "Chapeus de Palha"),
    (1, 392, "Trafalgar Law", "Piratas Heart"), (1, 739, "Kaido", "Piratas das Feras"),
    # 2. Naruto
    (2, 1, "Naruto Uzumaki", "Konoha"), (2, 1, "Sasuke Uchiha", "Konoha"),
    (2, 1, "Sakura Haruno", "Konoha"), (2, 3, "Kakashi Hatake", "Konoha"),
    (2, 20, "Gaara", "Vila da Areia"), (2, 21, "Rock Lee", "Konoha"),
    (2, 27, "Orochimaru", "Vila do Som"), (2, 52, "Jiraiya", "Sannin"),
    (2, 80, "Itachi Uchiha", "Akatsuki"), (2, 85, "Tsunade", "Sannin"),
    # 3. Bleach
    (3, 1, "Ichigo Kurosaki", "Shinigami Substituto"), (3, 1, "Rukia Kuchiki", "Gotei 13"),
    (3, 11, "Uryu Ishida", "Quincy"), (3, 16, "Renji Abarai", "Gotei 13"),
    (3, 16, "Byakuya Kuchiki", "Gotei 13"), (3, 23, "Sosuke Aizen", "Gotei 13"),
    (3, 36, "Kenpachi Zaraki", "Gotei 13"), (3, 113, "Ulquiorra Cifer", "Espada"),
    (3, 116, "Grimmjow Jaegerjaquez", "Espada"),
    # 4. Dragon Ball Z
    (4, 1, "Son Goku", "Guerreiros Z"), (4, 1, "Son Gohan", "Guerreiros Z"),
    (4, 1, "Piccolo", "Guerreiros Z"), (4, 5, "Vegeta", "Saiyajins"),
    (4, 44, "Freeza", "Exercito de Freeza"), (4, 119, "Trunks do Futuro", "Guerreiros Z"),
    (4, 141, "Cell", "Androides"), (4, 231, "Majin Boo", "Forca Majin"),
    # 5. Hunter x Hunter
    (5, 1, "Gon Freecss", "Associacao Hunter"), (5, 1, "Kurapika", "Associacao Hunter"),
    (5, 1, "Leorio Paradinight", "Associacao Hunter"), (5, 3, "Killua Zoldyck", "Familia Zoldyck"),
    (5, 3, "Hisoka Morow", "Trupe Fantasma"), (5, 41, "Chrollo Lucilfer", "Trupe Fantasma"),
    (5, 84, "Neferpitou", "Formigas Quimera"), (5, 91, "Meruem", "Formigas Quimera"),
    # 6. Attack on Titan
    (6, 1, "Eren Yeager", "Tropa de Exploracao"), (6, 1, "Mikasa Ackerman", "Tropa de Exploracao"),
    (6, 1, "Armin Arlert", "Tropa de Exploracao"), (6, 2, "Reiner Braun", "Guerreiros de Marley"),
    (6, 9, "Levi Ackerman", "Tropa de Exploracao"), (6, 12, "Erwin Smith", "Tropa de Exploracao"),
    (6, 37, "Zeke Yeager", "Guerreiros de Marley"),
    # 7. Tokyo Ghoul
    (7, 1, "Ken Kaneki", "Anteiku"), (7, 1, "Touka Kirishima", "Anteiku"),
    (7, 1, "Rize Kamishiro", "Ghoul Independente"), (7, 8, "Juzo Suzuya", "CCG"),
    (7, 24, "Kishou Arima", "CCG"), (7, 25, "Haise Sasaki", "Esquadrao Quinx"),
    # 8. Death Note
    (8, 1, "Light Yagami", "Kira"), (8, 1, "Ryuk", "Shinigami"),
    (8, 2, "L Lawliet", "Forca-Tarefa"), (8, 11, "Misa Amane", "Segundo Kira"),
    (8, 26, "Near", "SPK"), (8, 26, "Mello", "Mafia"),
    # 9. Fullmetal Alchemist: Brotherhood
    (9, 1, "Edward Elric", "Alquimistas Federais"), (9, 1, "Alphonse Elric", "Alquimistas Federais"),
    (9, 1, "Roy Mustang", "Exercito de Amestris"), (9, 2, "Winry Rockbell", "Resembool"),
    (9, 4, "Scar", "Ishvalianos"), (9, 15, "Ling Yao", "Xing"),
    # 10. Hajime no Ippo
    (10, 1, "Ippo Makunouchi", "Ginasio Kamogawa"), (10, 1, "Mamoru Takamura", "Ginasio Kamogawa"),
    (10, 2, "Genji Kamogawa", "Ginasio Kamogawa"), (10, 5, "Ichiro Miyata", "Ginasio Kawahara"),
    (10, 21, "Ryo Mashiba", "Ginasio Toho"), (10, 33, "Takeshi Sendo", "Ginasio Naniwa"),
    # 11. Yu Yu Hakusho
    (11, 1, "Yusuke Urameshi", "Detetives Espirituais"), (11, 1, "Kazuma Kuwabara", "Detetives Espirituais"),
    (11, 6, "Hiei", "Makai"), (11, 6, "Kurama", "Makai"),
    (11, 22, "Toguro Caculador", "Time Toguro"), (11, 67, "Shinobu Sensui", "Sete de Sensui"),
    # 12. Jujutsu Kaisen
    (12, 1, "Yuji Itadori", "Escola Jujutsu Tokyo"), (12, 1, "Megumi Fushiguro", "Escola Jujutsu Tokyo"),
    (12, 2, "Satoru Gojo", "Escola Jujutsu Tokyo"), (12, 3, "Nobara Kugisaki", "Escola Jujutsu Tokyo"),
    (12, 8, "Mahito", "Maldicoes"), (12, 25, "Suguru Geto", "Usuarios de Maldicao"),
    # 13. Baki the Grappler
    (13, 1, "Baki Hanma", "Lutadores Subterraneos"), (13, 4, "Yujiro Hanma", "Ogro"),
    (13, 17, "Kaoru Hanayama", "Yakuza"), (13, 25, "Doppo Orochi", "Shinshinkai"),
    (13, 35, "Jack Hanma", "Lutadores Subterraneos"),
    # 14. Yu-Gi-Oh! Duel Monsters
    (14, 1, "Yugi Muto", "Duelistas"), (14, 1, "Seto Kaiba", "KaibaCorp"),
    (14, 1, "Joey Wheeler", "Duelistas"), (14, 2, "Maximillion Pegasus", "Ilusoes Industriais"),
    (14, 52, "Marik Ishtar", "Rare Hunters"),
    # 15. JoJo's Bizarre Adventure
    (15, 1, "Jonathan Joestar", "Familia Joestar"), (15, 1, "Dio Brando", "Vampiros"),
    (15, 10, "Joseph Joestar", "Familia Joestar"), (15, 27, "Jotaro Kujo", "Crusaders"),
    (15, 75, "Josuke Higashikata", "Morioh"), (15, 114, "Giorno Giovanna", "Passione"),
    (15, 153, "Jolyne Cujoh", "Familia Joestar"),
    # 16. Slam Dunk
    (16, 1, "Hanamichi Sakuragi", "Shohoku"), (16, 2, "Kaede Rukawa", "Shohoku"),
    (16, 4, "Takenori Akagi", "Shohoku"), (16, 20, "Ryota Miyagi", "Shohoku"),
    (16, 22, "Hisashi Mitsui", "Shohoku"), (16, 37, "Akira Sendoh", "Ryonan"),
    # 17. Cavaleiros do Zodiaco
    (17, 1, "Seiya de Pegaso", "Cavaleiros de Bronze"), (17, 2, "Shiryu de Dragao", "Cavaleiros de Bronze"),
    (17, 3, "Hyoga de Cisne", "Cavaleiros de Bronze"), (17, 4, "Shun de Andromeda", "Cavaleiros de Bronze"),
    (17, 8, "Ikki de Fenix", "Cavaleiros de Bronze"), (17, 42, "Saga de Gemeos", "Cavaleiros de Ouro"),
    # 18. Black Clover
    (18, 1, "Asta", "Touros Negros"), (18, 1, "Yuno", "Alvorecer Dourado"),
    (18, 4, "Yami Sukehiro", "Touros Negros"), (18, 5, "Noelle Silva", "Touros Negros"),
    (18, 34, "Licht", "Olho do Sol da Meia-Noite"),
    # 19. Steins;Gate
    (19, 1, "Rintaro Okabe", "Laboratorio de Gadgets"), (19, 1, "Kurisu Makise", "Laboratorio de Gadgets"),
    (19, 1, "Mayuri Shiina", "Laboratorio de Gadgets"), (19, 2, "Itaru Hashida", "Laboratorio de Gadgets"),
    # 20. Sword Art Online
    (20, 1, "Kirito", "Aincrad"), (20, 2, "Asuna Yuuki", "Cavaleiros do Juramento"),
    (20, 26, "Sinon", "Gun Gale Online"), (20, 50, "Eugeo", "Underworld"),
    # 21. The Promised Neverland
    (21, 1, "Emma", "Grace Field"), (21, 1, "Norman", "Grace Field"),
    (21, 1, "Ray", "Grace Field"), (21, 1, "Isabella", "Grace Field"),
]

personagens = []
for id_pers, (id_anime, num_ep, nome, faccao) in enumerate(personagens_reais, start=1):
    id_ep_estreia = ep_lookup[(id_anime, num_ep)]
    personagens.append([id_pers, id_anime, id_ep_estreia, nome, faccao])

with open("episodios.csv", "w", newline="", encoding="utf-8") as f:
    w = csv.writer(f)
    w.writerow(["id_episodio", "id_arco", "id_emissora", "numero_geral", "titulo_episodio", "data_exibicao", "tipo_canonico"])
    w.writerows(episodios)

with open("avaliacoes.csv", "w", newline="", encoding="utf-8") as f:
    w = csv.writer(f)
    w.writerow(["id_avaliacao", "id_episodio", "nota", "num_votos", "fonte"])
    w.writerows(avaliacoes)

with open("personagens.csv", "w", newline="", encoding="utf-8") as f:
    w = csv.writer(f)
    w.writerow(["id_personagem", "id_anime", "id_episodio_estreia", "nome", "faccao"])
    w.writerows(personagens)

print(f"Concluido! Gerados {len(episodios)} episodios, {len(avaliacoes)} avaliacoes e {len(personagens)} personagens.")
