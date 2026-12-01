"""Coleta datas de exibição que o MyAnimeList não informa.

O MAL não traz a data de 68 episódios de Cavaleiros do Zodíaco (Saint Seiya) nem
lista o especial 76 de Hajime no Ippo. As datas vêm das listas de episódios da
Wikipédia em inglês (predefinição {{Episode list}}, campo OriginalAirDate).

Uso:  python scripts/coletar_datas_wikipedia.py
Saída: dados/fontes_externas/wikipedia_datas.csv
"""
import csv
import re
import urllib.request
from pathlib import Path

RAIZ = Path(__file__).resolve().parent.parent
SAIDA = RAIZ / 'dados' / 'fontes_externas' / 'wikipedia_datas.csv'
UA = {'User-Agent': 'anime-db-academic-script/1.0'}

# id_anime do banco -> página da Wikipédia
PAGINAS = {
    17: 'List_of_Saint_Seiya_episodes',
    10: 'List_of_Hajime_no_Ippo_episodes',
}


def baixar(pagina):
    url = f'https://en.wikipedia.org/w/index.php?title={pagina}&action=raw'
    req = urllib.request.Request(url, headers=UA)
    return urllib.request.urlopen(req, timeout=60).read().decode('utf-8')


def extrair(texto):
    # As páginas listam primeiro a série de TV original e depois continuações (OVAs,
    # temporadas novas) que reiniciam a numeração: fica só a primeira ocorrência de cada número.
    vistos = set()
    for bloco in re.findall(r'\{\{Episode list(.*?)\n\}\}', texto, re.S):
        num = re.search(r'\|\s*EpisodeNumber\s*=\s*(\d+)\s*\n', bloco)
        data = re.search(r'\|\s*OriginalAirDate\s*=\s*\{\{Start date\|(\d{4})\|(\d{1,2})\|(\d{1,2})', bloco)
        titulo = re.search(r'\|\s*Title\s*=\s*(.*?)\s*\n', bloco)
        if num and data and int(num.group(1)) not in vistos:
            vistos.add(int(num.group(1)))
            a, m, d = (int(x) for x in data.groups())
            yield int(num.group(1)), f'{a:04d}-{m:02d}-{d:02d}', titulo.group(1) if titulo else ''


def main():
    linhas = []
    for id_anime, pagina in PAGINAS.items():
        for num, data, titulo in extrair(baixar(pagina)):
            linhas.append([id_anime, num, data, titulo, f'https://en.wikipedia.org/wiki/{pagina}'])
        print(f'anime {id_anime}: {sum(1 for l in linhas if l[0] == id_anime)} datas')
    SAIDA.parent.mkdir(parents=True, exist_ok=True)
    with SAIDA.open('w', encoding='utf-8', newline='') as f:
        w = csv.writer(f, lineterminator='\n')
        w.writerow(['id_anime', 'numero_geral', 'data_exibicao', 'titulo_wikipedia', 'fonte'])
        w.writerows(linhas)


if __name__ == '__main__':
    main()
