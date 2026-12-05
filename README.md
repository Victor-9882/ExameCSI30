# Anime em Notas

Projeto final de **CSI-30 – Banco de Dados (ITA)**: um banco de dados analítico em PostgreSQL para responder à pergunta *o que faz um episódio de anime ser bem avaliado?*

**Equipe:** Danilo Carlos da Silva · Victor Alves · Yuri Barros Mendes

## A base

- **21 animes**, de *Cavaleiros do Zodíaco* (1986) a *Jujutsu Kaisen* (2023)
- **3.573 episódios**, todos com nota no IMDb, somando **12,7 milhões de votos**
- **116 arcos** revisados e **136 personagens** com o episódio de estreia

| Dado | Fonte |
|---|---|
| Nota e número de votos | Datasets oficiais (não comerciais) do IMDb, coleta de 30/11/2026 |
| Filler, recapitulação e datas de exibição | MyAnimeList (datas que faltavam: Wikipédia) |
| Divisão em arcos e estreias de personagens | Guias oficiais, fandom e Wikipédia (ver `dados/auditoria/`) |

## Principais resultados

Comparando episódios **dentro do mesmo arco** (regressão com efeito fixo de arco):

- um **filler** tem nota **1,36 ponto menor** e cerca de **37% menos votos**;
- uma **recapitulação** perde **2,6 pontos**;
- os **dois últimos episódios do arco** ganham **0,4 ponto** e cerca de 18% mais votos;
- a marcação de filler explica sozinha **23,6%** da variação das notas, e **42,8%** continua sem explicação (a qualidade própria de cada episódio).

Os resultados são associações nesta amostra, não relações de causa.

## Estrutura do repositório

```
banco/       backup do PostgreSQL (backup_animes_analitico.sql) e scripts de migração
dados/       exportações CSV, fontes externas (MAL, Wikipédia) e auditorias
docs/        histórico da atualização do banco e referências da disciplina
relatorio/   relatório final (Relatorio_atualizado.pdf), código-fonte LaTeX (latex/) e versões
scripts/     coleta dos dados, exportação para CSV e análises (regressão, correlações)
```

## Como reproduzir

Restaurar o banco:

```bash
createdb animes_analitico
psql -d animes_analitico -f banco/backup_animes_analitico.sql
```

Rodar as análises. Os scripts leem do PostgreSQL indicado em `DATABASE_URL`; sem banco disponível, usam os CSVs de `dados/` e o backup `.sql`:

```bash
pip install pandas numpy statsmodels scikit-learn xgboost matplotlib seaborn scipy sqlalchemy psycopg2-binary
python scripts/RegressaoHipoteses.py
python scripts/AnaliseResultados.py
```

O relatório é compilado a partir de `relatorio/latex/main.tex` (Overleaf ou qualquer distribuição LaTeX). O zip em `relatorio/versoes/Relatorio_atualizado_LaTeX.zip` tem o mesmo conteúdo, pronto para importar no Overleaf.

A versão anterior do banco, com avaliações simuladas, está em `dados/sintetico_antigo/` apenas para registro. A troca pelos dados reais está descrita em `docs/Atualizacao_do_banco.md`.
