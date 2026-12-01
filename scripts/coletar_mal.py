"""
Coleta a lista de episódios de cada anime no MyAnimeList (MAL).

Fonte: páginas públicas "Episodes" do MAL (https://myanimelist.net/anime/<id>/x/episode).
De cada episódio extrai: número, título (inglês e japonês), data de exibição,
média da enquete de episódio do MAL (escala 1 a 5) e as marcações Filler / Recap.

Animes com várias temporadas são divididos no MAL em várias entradas; aqui elas
são concatenadas na ordem de exibição para formar a numeração geral do banco.

Uso:  python scripts/coletar_mal.py   (gera dados/fontes_externas/mal_episodios.csv)
O HTML baixado fica em scripts/cache_mal (ignorado pelo git) para não repetir requisições.
Há um intervalo de 3 s entre requisições para não sobrecarregar o site.
"""
import csv
import html
import os
import re
import time
import urllib.request
from datetime import datetime

AQUI = os.path.dirname(os.path.abspath(__file__))
CACHE = os.path.join(AQUI, "cache_mal")
SAIDA = os.path.join(AQUI, "..", "dados", "fontes_externas", "mal_episodios.csv")
UA = {"User-Agent": "anime-db-academic-script/1.0"}
PAUSA = 3

# id_anime do banco -> entradas do MAL na ordem de exibição
MAL_IDS = {
    1: [21],                                                    # One Piece
    2: [20],                                                    # Naruto
    3: [269],                                                   # Bleach
    4: [813],                                                   # Dragon Ball Z
    5: [11061],                                                 # Hunter x Hunter (2011)
    # (id, n) = usar só os n primeiros episódios da entrada: a página do MAL de "Season 3" e de "√A"
    # repete, sem data, os episódios da entrada seguinte / da própria temporada.
    6: [16498, 25777, (35760, 12), 38524, 40028, 48583, 51535],  # Attack on Titan
    7: [22319, (27899, 12), 36511, 37799],                       # Tokyo Ghoul / √A / :re / :re 2
    8: [1535],                                                  # Death Note
    9: [5114],                                                  # Fullmetal Alchemist: Brotherhood
    10: [263],                                                  # Hajime no Ippo
    11: [392],                                                  # Yu Yu Hakusho
    12: [40748, 51009],                                         # Jujutsu Kaisen T1 e T2
    13: [287, 551],                                             # Grappler Baki TV + Saidai Tournament-hen
    14: [481],                                                  # Yu-Gi-Oh! Duel Monsters
    15: [14719, 20899, 26055, 31933, 37991, 48661, 51367, 53273],  # JoJo partes 1 a 6
    16: [170],                                                  # Slam Dunk
    17: [1254],                                                 # Saint Seiya
    18: [34572],                                                # Black Clover
    19: [9253],                                                 # Steins;Gate
    20: [11757, 21881, 36474, 39597, 40540],                    # Sword Art Online
    21: [37779, 39617],                                         # The Promised Neverland
}


def baixar(mal_id, offset):
    os.makedirs(CACHE, exist_ok=True)
    arq = os.path.join(CACHE, f"{mal_id}_{offset}.html")
    if os.path.exists(arq):
        with open(arq, encoding="utf-8") as f:
            return f.read()
    url = f"https://myanimelist.net/anime/{mal_id}/x/episode?offset={offset}"
    for tentativa in range(5):
        try:
            req = urllib.request.Request(url, headers=UA)
            conteudo = urllib.request.urlopen(req, timeout=60).read().decode("utf-8", "replace")
            break
        except Exception as e:  # 429/5xx: espera e tenta de novo
            print(f"  erro {e} em {url}; nova tentativa em {10 * (tentativa + 1)} s")
            time.sleep(10 * (tentativa + 1))
    else:
        raise RuntimeError(f"falha ao baixar {url}")
    with open(arq, "w", encoding="utf-8") as f:
        f.write(conteudo)
    time.sleep(PAUSA)
    return conteudo


def limpar(txt):
    return html.unescape(re.sub(r"<[^>]+>", "", txt)).replace("\xa0", " ").strip()


def parse_linhas(pagina):
    eps = []
    for linha in re.findall(r'<tr class="episode-list-data">(.*?)</tr>', pagina, re.S):
        num = re.search(r'class="episode-number nowrap" data-raw="(\d+)"', linha)
        if not num:
            continue
        cel_titulo = re.search(r'class="episode-title[^"]*">(.*?)</td>', linha, re.S).group(1)
        titulo = re.search(r'class="fl-l fw-b[^"]*">(.*?)</a>', cel_titulo, re.S)
        jp = re.search(r'<span class="di-ib">(.*?)</span>', cel_titulo, re.S)
        tipo = re.search(r'icon-episode-type-bg">(.*?)</span>', cel_titulo)
        aired = re.search(r'class="episode-aired nowrap">(.*?)</td>', linha, re.S)
        nota = re.search(r'class="episode-poll[^"]*"[^>]*data-raw="([\d.]+)"', linha)
        data = None
        if aired:
            try:
                data = datetime.strptime(limpar(aired.group(1)), "%b %d, %Y").date().isoformat()
            except ValueError:
                data = None
        nota_val = float(nota.group(1)) if nota else None
        eps.append({
            "ep_local": int(num.group(1)),
            "titulo": limpar(titulo.group(1)) if titulo else "",
            "titulo_jp": limpar(jp.group(1)) if jp else "",
            "data_exibicao": data,
            "nota_mal_1a5": nota_val if nota_val and nota_val > 0 else None,
            "filler": int(bool(tipo and "Filler" in tipo.group(1))),
            "recap": int(bool(tipo and "Recap" in tipo.group(1))),
        })
    return eps


def coletar_entrada(mal_id):
    eps, offset = [], 0
    while True:
        pagina = baixar(mal_id, offset)
        if offset == 0:
            nome = limpar(re.search(r"<title>(.*?)</title>", pagina, re.S).group(1))
            nome = nome.replace(" - Episodes - MyAnimeList.net", "")
        novos = parse_linhas(pagina)
        eps += novos
        if len(novos) < 100:
            return nome, eps
        offset += 100


def main():
    linhas = []
    for id_anime, entradas in MAL_IDS.items():
        geral = 0
        for entrada in entradas:
            mal_id, limite = entrada if isinstance(entrada, tuple) else (entrada, None)
            nome, eps = coletar_entrada(mal_id)
            eps = sorted(eps, key=lambda e: e["ep_local"])[:limite]
            print(f"anime {id_anime:2d} | MAL {mal_id:6d} | {nome} | {len(eps)} episódios")
            for e in eps:
                geral += 1
                linhas.append({"id_anime": id_anime, "mal_id": mal_id, "entrada_mal": nome,
                               "numero_geral": geral, **e})
    os.makedirs(os.path.dirname(SAIDA), exist_ok=True)
    with open(SAIDA, "w", newline="", encoding="utf-8") as f:
        w = csv.DictWriter(f, fieldnames=list(linhas[0].keys()))
        w.writeheader()
        w.writerows(linhas)
    print(f"{len(linhas)} episódios gravados em {os.path.normpath(SAIDA)}")


if __name__ == "__main__":
    main()
