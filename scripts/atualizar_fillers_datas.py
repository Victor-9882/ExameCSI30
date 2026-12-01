"""Substitui a marcação de filler e as datas de exibição por dados de fontes reais.

Até aqui, parte de `tipo_canonico` e todas as datas vinham do gerador sintético
(sorteio de fillers com 7% de chance e datas avançando 7 dias por episódio).

Fontes (dados/fontes_externas/):
  mal_episodios.csv     <- scripts/coletar_mal.py   (MyAnimeList: data e marcações Filler/Recap)
  wikipedia_datas.csv   <- scripts/coletar_datas_wikipedia.py (datas que o MAL não informa)

Regras:
  data_exibicao  MAL; na falta, Wikipédia; na falta das duas, mantém o valor anterior (sinalizado).
  tipo_canonico  'Filler' se o MAL marca filler; 'Recap' se o MAL marca recapitulação; senão 'Canonico'.
                 Exceção: o MAL não marca fillers em Cavaleiros do Zodíaco. A Saga de Asgard
                 (eps. 74–99) é história original do anime, ausente no mangá, e fica como 'Filler'
                 com a fonte já usada na auditoria de arcos (Wikipédia).
  O casamento é por (anime, número geral). A similaridade dos títulos IMDb x MAL é registrada
  na auditoria para conferência.

Saídas:
  banco/atualizar_fillers_datas.sql            migração a aplicar sobre o banco atual
  dados/auditoria/auditoria_fillers_datas.csv  valor anterior, valor novo e fonte, por episódio

Uso:  python scripts/atualizar_fillers_datas.py
"""
import csv
import re
import unicodedata
from datetime import date
from difflib import SequenceMatcher
from pathlib import Path

RAIZ = Path(__file__).resolve().parent.parent
EXT = RAIZ / 'dados' / 'fontes_externas'
ASGARD = (17, 74, 99)
FONTE_ASGARD = 'https://en.wikipedia.org/wiki/Saint_Seiya_%28TV_series%29'


def ler(caminho):
    with open(caminho, encoding='utf-8') as f:
        return list(csv.DictReader(f))


def gravar(caminho, linhas):
    with open(caminho, 'w', encoding='utf-8', newline='') as f:
        w = csv.DictWriter(f, fieldnames=list(linhas[0]), lineterminator='\n')
        w.writeheader()
        w.writerows(linhas)


def norm(t):
    t = unicodedata.normalize('NFKD', t or '').encode('ascii', 'ignore').decode().lower()
    return ' '.join(re.sub(r'[^a-z0-9 ]+', ' ', t).split())


def sim(a, b, jp=''):
    ra = SequenceMatcher(None, norm(a), norm(b)).ratio() if a and b else 0.0
    romaji = jp.split('(')[0]
    rb = SequenceMatcher(None, norm(romaji), norm(b)).ratio() if romaji and b else 0.0
    return round(max(ra, rb), 3)


def main():
    arco_anime = {int(a['id_arco']): int(a['id_anime']) for a in ler(RAIZ / 'dados' / 'arcos.csv')}
    episodios = ler(RAIZ / 'dados' / 'episodios.csv')
    if any(e['tipo_canonico'] == 'Recap' for e in episodios):
        raise SystemExit('dados/episodios.csv já está atualizado. Rode este script sobre a versão anterior '
                         '(git checkout <commit anterior> -- dados/episodios.csv dados/arcos.csv) para '
                         'regerar a auditoria com os valores antigos.')
    mal = {(int(m['id_anime']), int(m['numero_geral'])): m for m in ler(EXT / 'mal_episodios.csv')}
    wiki = {(int(w['id_anime']), int(w['numero_geral'])): w for w in ler(EXT / 'wikipedia_datas.csv')}

    auditoria, novos = [], []
    for e in episodios:
        id_anime = arco_anime[int(e['id_arco'])]
        n = int(e['numero_geral'])
        m = mal.get((id_anime, n))
        w = wiki.get((id_anime, n))

        if m and m['data_exibicao']:
            data, fonte_data = m['data_exibicao'], 'MyAnimeList'
        elif w:
            data, fonte_data = w['data_exibicao'], w['fonte']
        else:
            data, fonte_data = e['data_exibicao'], 'sem fonte externa (valor anterior mantido)'

        if id_anime == ASGARD[0] and ASGARD[1] <= n <= ASGARD[2]:
            tipo, fonte_tipo = 'Filler', FONTE_ASGARD
        elif m:
            tipo = 'Filler' if m['filler'] == '1' else ('Recap' if m['recap'] == '1' else 'Canonico')
            fonte_tipo = 'MyAnimeList'
        else:
            tipo, fonte_tipo = e['tipo_canonico'], 'sem fonte externa (valor anterior mantido)'

        novos.append((int(e['id_episodio']), data, tipo))
        auditoria.append({
            'id_episodio': e['id_episodio'], 'id_anime': id_anime, 'numero_geral': n,
            'titulo_imdb': e['titulo_episodio'], 'titulo_mal': m['titulo'] if m else '',
            'similaridade_titulo': sim(m['titulo'], e['titulo_episodio'], m['titulo_jp']) if m else '',
            'tipo_anterior': e['tipo_canonico'], 'tipo_novo': tipo, 'fonte_tipo': fonte_tipo,
            'data_anterior': e['data_exibicao'], 'data_nova': data, 'fonte_data': fonte_data,
        })

    with (RAIZ / 'dados' / 'auditoria' / 'auditoria_fillers_datas.csv').open('w', encoding='utf-8', newline='') as f:
        w = csv.DictWriter(f, fieldnames=list(auditoria[0]), lineterminator='\n')
        w.writeheader()
        w.writerows(auditoria)

    linhas = '\n'.join(f'{i},{d},{t}' for i, d, t in novos)
    sql = f"""\\set ON_ERROR_STOP on
-- Migração gerada por scripts/atualizar_fillers_datas.py
-- Substitui tipo_canonico e data_exibicao por dados do MyAnimeList (e Wikipédia onde o MAL não informa)
-- e recalcula tempo_decorrido_dias dos arcos. Pode ser reaplicada sem efeito colateral.
BEGIN;
ALTER TABLE public.episodio DROP CONSTRAINT IF EXISTS episodio_tipo_canonico_check;
ALTER TABLE public.episodio ADD CONSTRAINT episodio_tipo_canonico_check
    CHECK (tipo_canonico IN ('Canonico', 'Filler', 'Misto', 'Recap'));
CREATE TEMP TABLE carga_fillers_datas (id_episodio integer PRIMARY KEY, data_exibicao date, tipo_canonico varchar(20)) ON COMMIT DROP;
COPY carga_fillers_datas FROM stdin WITH (FORMAT csv);
{linhas}
\\.
DO $$
BEGIN
  IF (SELECT count(*) FROM carga_fillers_datas c JOIN public.episodio e USING (id_episodio)) <> {len(novos)}
     OR (SELECT count(*) FROM public.episodio) <> {len(novos)} THEN
    RAISE EXCEPTION 'Os episódios do banco não correspondem aos da migração. Nada foi alterado.';
  END IF;
END $$;
UPDATE public.episodio e
   SET data_exibicao = c.data_exibicao, tipo_canonico = c.tipo_canonico
  FROM carga_fillers_datas c
 WHERE c.id_episodio = e.id_episodio;
UPDATE public.arco a
   SET tempo_decorrido_dias = x.dias
  FROM (SELECT id_arco, max(data_exibicao) - min(data_exibicao) AS dias
          FROM public.episodio GROUP BY id_arco) x
 WHERE x.id_arco = a.id_arco;
COMMIT;
"""
    (RAIZ / 'banco' / 'atualizar_fillers_datas.sql').write_text(sql, encoding='utf-8')

    # Atualiza os CSVs no lugar, preservando ordem e formatação das demais colunas
    novo = {i: (d, t) for i, d, t in novos}
    for e in episodios:
        e['data_exibicao'], e['tipo_canonico'] = novo[int(e['id_episodio'])]
    gravar(RAIZ / 'dados' / 'episodios.csv', episodios)
    datas = {}
    for e in episodios:
        datas.setdefault(int(e['id_arco']), []).append(date.fromisoformat(e['data_exibicao']))
    arcos = ler(RAIZ / 'dados' / 'arcos.csv')
    for a in arcos:
        d = datas[int(a['id_arco'])]
        a['tempo_decorrido_dias'] = str((max(d) - min(d)).days)
    gravar(RAIZ / 'dados' / 'arcos.csv', arcos)

    mudou_tipo = sum(a['tipo_anterior'] != a['tipo_novo'] for a in auditoria)
    mudou_data = sum(a['data_anterior'] != a['data_nova'] for a in auditoria)
    sem_fonte = sum('sem fonte' in a['fonte_data'] or 'sem fonte' in a['fonte_tipo'] for a in auditoria)
    sims = [a['similaridade_titulo'] for a in auditoria if a['similaridade_titulo'] != '']
    print(f'{len(novos)} episódios | tipo alterado em {mudou_tipo} | data alterada em {mudou_data} | '
          f'sem fonte externa: {sem_fonte} | títulos com similaridade >= 0,6: '
          f'{sum(s >= 0.6 for s in sims)}/{len(sims)}')


if __name__ == '__main__':
    main()
