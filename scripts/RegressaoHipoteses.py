# Regressão para embasar as hipóteses da seção 4 (Produção de Informação).
#
# Pergunta: quanto cada variável explicativa contribui para a nota do episódio
# (e, como contraponto, para o engajamento medido pelo número de votos)?
#
# Três análises complementares:
#   1. Decomposição da variância: quanto da nota é explicado só por "qual obra"
#      e por "qual arco".
#   2. Modelo de episódio com efeito fixo de arco (efeitos DENTRO do arco) e
#      modelo de arco (efeitos ENTRE arcos, uma linha por arco).
#   3. Decomposição de Shapley (LMG) do R²: fatia da variância atribuída a cada
#      variável observável, mais a parcela da identidade do arco não capturada
#      por elas e o ruído.
#
# Instalar caso não esteja no ambiente:
#   pip install pandas numpy statsmodels matplotlib sqlalchemy psycopg2-binary

from itertools import combinations
from math import factorial
from pathlib import Path
import os
import re

import matplotlib.pyplot as plt
import numpy as np
import pandas as pd
import statsmodels.formula.api as smf

RAIZ = Path(__file__).resolve().parent.parent
PASTA = RAIZ / 'dados'
PASTA_IMG = RAIZ / 'relatorio' / 'imagens'
PASTA_IMG.mkdir(exist_ok=True)


# ─── 1. Carregamento dos dados ───────────────────────────────────────────────
def ler_copy_do_backup(tabela):
    """Lê o bloco COPY de uma tabela no backup .sql (pg_dump em texto)."""
    texto = (RAIZ / 'banco' / 'backup_animes_analitico.sql').read_text(encoding='utf-8')
    m = re.search(rf'^COPY public\.{tabela} \((.*?)\) FROM stdin;\n(.*?)^\\\.$', texto, re.S | re.M)
    colunas = [c.strip() for c in m.group(1).split(',')]
    linhas = [l.split('\t') for l in m.group(2).splitlines()]
    return pd.DataFrame(linhas, columns=colunas).replace('\\N', np.nan)


def carregar():
    try:
        from sqlalchemy import create_engine
        engine = create_engine(os.getenv('DATABASE_URL', 'postgresql+psycopg2:///animes_analitico'))
        ep = pd.read_sql('SELECT id_episodio, id_arco, id_emissora, numero_geral, data_exibicao, tipo_canonico FROM episodio', engine)
        av = pd.read_sql('SELECT id_episodio, nota, num_votos, fonte, imdb_id_episodio FROM avaliacao_publico', engine)
        pers = pd.read_sql('SELECT * FROM personagem', engine)
        arco = pd.read_sql('SELECT id_arco, id_anime, ordem_cronologica FROM arco', engine)
        anime = pd.read_sql('SELECT id_anime, titulo FROM anime', engine)
        print('Dados lidos do PostgreSQL.')
    except Exception as erro:
        print(f'PostgreSQL indisponível ({type(erro).__name__}); usando CSVs + backup .sql.')
        ep = pd.read_csv(PASTA / 'episodios.csv')
        av = pd.read_csv(PASTA / 'avaliacoes.csv')
        pers = pd.read_csv(PASTA / 'personagens.csv')
        arco = ler_copy_do_backup('arco')[['id_arco', 'id_anime', 'ordem_cronologica']].astype(int)
        anime = ler_copy_do_backup('anime')[['id_anime', 'titulo']].astype({'id_anime': int})
    av['nota'] = av['nota'].astype(float)
    av['num_votos'] = av['num_votos'].astype(float)
    return ep, av, pers, arco, anime


ep, av, pers, arco, anime = carregar()

# ─── 2. Engenharia de atributos ──────────────────────────────────────────────
imdb = av.loc[av['imdb_id_episodio'].notna() & av['fonte'].eq('IMDb')]
df = (ep.merge(imdb[['id_episodio', 'nota', 'num_votos']], on='id_episodio', validate='one_to_one')
        .merge(arco, on='id_arco')
        .merge(anime, on='id_anime'))
pers = pers[pers['id_personagem_original'].isna()]
df['log_votos'] = np.log(df['num_votos'])
df['data_exibicao'] = pd.to_datetime(df['data_exibicao'])
df['trimestre'] = df['data_exibicao'].dt.quarter
df['estreias'] = df['id_episodio'].map(pers['id_episodio_estreia'].value_counts()).fillna(0)
df['filler'] = (df['tipo_canonico'] == 'Filler').astype(int)
df['recap'] = (df['tipo_canonico'] == 'Recap').astype(int)   # recapitulação (marcação do MyAnimeList)

df = df.sort_values(['id_arco', 'numero_geral']).reset_index(drop=True)
g = df.groupby('id_arco')
df['duracao_arco'] = g['id_episodio'].transform('count')
df['climax'] = (g.cumcount() >= df['duracao_arco'] - 2).astype(int)   # 2 últimos episódios
df['log_duracao'] = np.log(df['duracao_arco'])
df['densidade_pers'] = g['estreias'].transform('sum') / df['duracao_arco'] * 10  # estreias a cada 10 eps
df['ano_estreia_arco'] = g['data_exibicao'].transform('min').dt.year

# Base no nível do arco (uma linha por arco)
arcos = df.groupby('id_arco').agg(
    nota=('nota', 'mean'), log_votos=('log_votos', 'mean'), id_anime=('id_anime', 'first'),
    pct_filler=('filler', 'mean'), recap=('recap', 'max'), densidade_pers=('densidade_pers', 'first'),
    log_duracao=('log_duracao', 'first'), ordem_cronologica=('ordem_cronologica', 'first'),
    ano_estreia_arco=('ano_estreia_arco', 'first')).reset_index()
arcos['pct_filler'] *= 100   # em pontos percentuais

print(f'{len(df)} episódios, {len(arcos)} arcos, {df.id_anime.nunique()} obras.\n')


def tabela_coef(modelo, termos):
    t = modelo.summary2().tables[1].loc[termos]
    return pd.DataFrame({'coef': t['Coef.'], 'ic_inf': t['[0.025'], 'ic_sup': t['0.975]'],
                         'p': t['P>|z|']}).round(3)


# ─── 3. Decomposição da variância por identificadores ────────────────────────
print('=' * 70, '\n1. Fração da variância explicada só pelos identificadores (R²)')
for resp in ['nota', 'log_votos']:
    r2_anime = smf.ols(f'{resp} ~ C(id_anime)', df).fit().rsquared
    r2_arco = smf.ols(f'{resp} ~ C(id_arco)', df).fit().rsquared
    print(f'  {resp:10s}  obra: {r2_anime:.3f}   arco: {r2_arco:.3f}   '
          f'dentro do arco (resto): {1 - r2_arco:.3f}')

# ─── 4. Modelo de episódio: efeitos dentro do arco ───────────────────────────
# Efeito fixo de arco absorve tudo que é constante no arco (qualidade da história,
# obra, emissora, época). Erros-padrão agrupados por arco.
TERMOS_EP = ['filler', 'recap', 'climax', 'estreias', 'C(trimestre)[T.2]', 'C(trimestre)[T.3]', 'C(trimestre)[T.4]']
print('\n' + '=' * 70, '\n2a. Episódio, efeito fixo de arco (EP agrupado por arco)')
for resp in ['nota', 'log_votos']:
    m = smf.ols(f'{resp} ~ filler + recap + climax + estreias + C(trimestre) + C(id_arco)', df).fit(
        cov_type='cluster', cov_kwds={'groups': df['id_arco']})
    print(f'\n  Resposta: {resp}  (R² = {m.rsquared:.3f})')
    print(tabela_coef(m, TERMOS_EP).to_string())

# ─── 5. Modelo de arco: efeitos entre arcos ──────────────────────────────────
TERMOS_ARCO = ['pct_filler', 'recap', 'densidade_pers', 'log_duracao', 'ordem_cronologica', 'ano_estreia_arco']
FORM_ARCO = ' + '.join(TERMOS_ARCO)
print('\n' + '=' * 70, f'\n2b. Arco (n = {len(arcos)}), erros-padrão robustos HC3')
for resp in ['nota', 'log_votos']:
    m = smf.ols(f'{resp} ~ {FORM_ARCO}', arcos).fit(cov_type='HC3')
    m_fe = smf.ols(f'{resp} ~ {FORM_ARCO} + C(id_anime)', arcos).fit(cov_type='HC3')
    print(f'\n  Resposta: {resp}  (R² = {m.rsquared:.3f}; com efeito fixo de obra R² = {m_fe.rsquared:.3f})')
    print(tabela_coef(m, TERMOS_ARCO).to_string())
    print('  -- robustez: com efeito fixo de obra --')
    print(tabela_coef(m_fe, [t for t in TERMOS_ARCO if t != 'ano_estreia_arco']).to_string())


# ─── 6. Decomposição de Shapley (LMG) do R² ──────────────────────────────────
GRUPOS = {
    'Episódio filler': ['filler'],
    'Episódio de recapitulação': ['recap'],
    'Últimos dois episódios': ['climax'],
    'Ano de estreia do arco': ['ano_estreia_arco'],
    'Duração do arco': ['log_duracao'],
    'Ordem do arco na obra': ['ordem_cronologica'],
    'Densidade de personagens': ['densidade_pers'],
    'Estreias no episódio': ['estreias'],
    'Trimestre de exibição': ['tri_2', 'tri_3', 'tri_4'],
}
for k in (2, 3, 4):
    df[f'tri_{k}'] = (df['trimestre'] == k).astype(int)


def r2(y, cols):
    X = np.column_stack([np.ones(len(y))] + [df[c].to_numpy(float) for c in cols])
    beta, *_ = np.linalg.lstsq(X, y, rcond=None)
    resid = y - X @ beta
    return 1 - resid @ resid / ((y - y.mean()) @ (y - y.mean()))


def shapley_r2(y):
    nomes = list(GRUPOS)
    n = len(nomes)
    cache = {}
    def r2_sub(sub):
        if sub not in cache:
            cache[sub] = r2(y, [c for i in sub for c in GRUPOS[nomes[i]]]) if sub else 0.0
        return cache[sub]
    contrib = {}
    for i in range(n):
        outros = [j for j in range(n) if j != i]
        tot = 0.0
        for k in range(n):
            peso = factorial(k) * factorial(n - k - 1) / factorial(n)
            for sub in combinations(outros, k):
                tot += peso * (r2_sub(tuple(sorted(sub + (i,)))) - r2_sub(tuple(sorted(sub))))
        contrib[nomes[i]] = tot
    return pd.Series(contrib), r2_sub(tuple(range(n)))


print('\n' + '=' * 70, '\n3. Decomposição de Shapley do R² (% da variância total)')
decomp = {}
for resp in ['nota', 'log_votos']:
    y = df[resp].to_numpy(float)
    contrib, r2_obs = shapley_r2(y)
    r2_total = smf.ols(f'{resp} ~ C(id_arco) + filler + recap + climax + estreias + C(trimestre)', df).fit().rsquared
    contrib['Ganho ao identificar o arco'] = r2_total - r2_obs
    contrib['Variação residual'] = 1 - r2_total
    decomp[resp] = contrib * 100
    print(f'\n  Resposta: {resp}   R² variáveis observáveis = {r2_obs:.3f}   R² com arco = {r2_total:.3f}')
    print((contrib * 100).round(1).sort_values(ascending=False).to_string())

# ─── 7. Figura ───────────────────────────────────────────────────────────────
AZUL, CINZA, CINZA_CLARO, TEXTO, TEXTO2 = '#257de0', '#8a8a8a', '#c8c8c8', '#191919', '#666666'
RESIDUAIS = ['Ganho ao identificar o arco', 'Variação residual']
plt.rcParams.update({'font.size': 10, 'axes.edgecolor': CINZA_CLARO, 'axes.labelcolor': TEXTO2,
                     'xtick.color': TEXTO2, 'ytick.color': TEXTO})

fig, eixos = plt.subplots(1, 2, figsize=(11, 4.8), sharey=True)
# Mesma ordem nos dois painéis: observáveis por contribuição na nota, resíduos no fim
ordem = decomp['nota'].drop(RESIDUAIS).sort_values(ascending=False).index.tolist() + RESIDUAIS
for ax, (resp, titulo) in zip(eixos, [('nota', 'Nota média'), ('log_votos', 'Engajamento (log do nº de votos)')]):
    vals = decomp[resp].reindex(ordem)
    cores = [CINZA_CLARO if n in RESIDUAIS else AZUL for n in ordem]
    y = np.arange(len(ordem))[::-1]          # primeiro item no topo
    ax.barh(y, vals.clip(lower=0), height=0.62, color=cores)
    for yi, v in zip(y, vals):
        ax.text(max(v, 0) + 1, yi, f'{v:.1f}%'.replace('.', ','), va='center', fontsize=9, color=TEXTO)
    ax.set_yticks(y, ordem)
    ax.set_xlim(0, 100)
    ax.set_xlabel('% da variância total')
    ax.set_title(titulo, loc='left', fontsize=11, color=TEXTO)
    ax.grid(axis='x', color='#ececec', linewidth=0.8)
    ax.set_axisbelow(True)
    for lado in ('top', 'right', 'left'):
        ax.spines[lado].set_visible(False)
    ax.tick_params(axis='y', length=0)
fig.suptitle('Contribuição de cada variável (decomposição de Shapley do R²)', x=0.01, ha='left',
             fontsize=12, color=TEXTO)
fig.text(0.01, 0.005, 'Barras azuis indicam os atributos medidos. As cinzas mostram o ganho do efeito fixo e o resíduo.',
         fontsize=8.5, color=TEXTO2)
fig.tight_layout(rect=(0, 0.03, 1, 1))
saida = PASTA_IMG / 'ContribuicaoVariaveis.png'
fig.savefig(saida, dpi=200)
print(f'\nFigura salva em {saida}')
