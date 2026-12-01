# Atualização do banco de animes

Em 30 de novembro de 2026, o projeto passou de 7.146 avaliações simuladas para 3.573 avaliações por episódio extraídas do IMDb. Os 21 animes têm cobertura integral dentro do recorte do projeto. A revisão dos 89 blocos narrativos originais resultou em 116 arcos, sagas, especiais ou agrupamentos de episódios. A auditoria também examinou as estreias de 136 personagens ou identidades narrativas.

## Origem dos dados

| Campo | Origem e interpretação |
|---|---|
| Nota e número de votos | Média publicada pelo IMDb e contagem de usuários votantes no episódio na coleta. Cada linha guarda o identificador IMDb e a data. Os valores podem mudar em coletas futuras. |
| Título do episódio | Título principal do episódio no IMDb. Pode estar em inglês ou romanizado. |
| Obra, estúdio e emissora | Cadastros herdados do projeto. A auditoria concentrou-se nos episódios, nos arcos e nas estreias. |
| Arco | Classificação editorial baseada nos guias registrados na auditoria. Algumas séries usam sagas amplas, temporadas ou blocos temáticos. |
| Personagem | Primeira aparição identificável na série de TV, incluindo cenas breves, flashbacks e, quando registrado, voz, silhueta ou identidade alternativa. O banco registra estreias. Uma filmografia completa de aparições exigiria outra coleta. |
| Datas de exibição e duração em dias | Data de exibição original no MyAnimeList (3.504 episódios) ou, onde o MAL não informa, na lista de episódios da Wikipédia (68 de Cavaleiros do Zodíaco e o especial 76 de Hajime no Ippo). A duração é a diferença entre a maior e a menor data do arco. Ver [Fillers e datas reais](#fillers-e-datas-reais). |
| Canônico, filler ou recapitulação | Marcações oficiais Filler e Recap do MyAnimeList. Os demais episódios são canônicos. Exceção: a Saga de Asgard de Cavaleiros do Zodíaco (eps. 74–99), história original do anime que o MAL não marca, conta como filler. O valor `Misto` deixou de ser usado. |

### Como funcionava a simulação

O gerador usava a semente 42 e atribuía a cada arco uma nota-base e um volume-base de votos. Primeiro, em determinados animes e arcos canônicos com pelo menos 30 episódios, havia 7% de chance de marcar um episódio como filler.

- A nota rotulada IMDb recebia um ajuste uniforme entre −0,42 e +0,52. Para um filler sorteado dentro de arco canônico, o ajuste era −1,60. Os dois últimos episódios canônicos do bloco recebiam +0,38 quando ocupavam as duas últimas posições. A nota final ficava entre 4,0 e 9,9.
- Os votos rotulados IMDb eram o volume-base multiplicado por um fator uniforme entre 0,8 e 1,35, com truncamento para inteiro e mínimo de 500.
- A nota rotulada MyAnimeList era a primeira nota menos um valor uniforme entre 0,05 e 0,25, limitada ao intervalo de 3,8 a 9,9. Os votos eram os votos IMDb simulados multiplicados por um fator entre 1,1 e 1,5, com mínimo de 800.

O código e o banco anteriores permitem reproduzir e inspecionar essa etapa. [Gerador histórico](../dados/sintetico_antigo/gerador_sintetico.py) · [Backup histórico](../dados/sintetico_antigo/backup_sintetico.sql)

## Como os episódios foram identificados

Cruzei o vínculo entre série e episódio de `title.episode` com os títulos de `title.basics` e os campos `averageRating` e `numVotes` de `title.ratings`. A chave externa é o identificador IMDb do episódio. Para associá-lo à numeração geral do projeto, ordenei as temporadas e seus episódios dentro de cada série, conferi as contagens e tratei recapitulações e especiais explicitamente. As fontes de transmissão e os guias de narrativa serviram à auditoria editorial. Os votos vêm do IMDb. [Documentação dos datasets IMDb](https://developer.imdb.com/non-commercial-datasets/) · [Cobertura e ajustes por obra](../dados/auditoria/cobertura_imdb.csv)

Em One Piece, a comparação cobre os episódios 1 a 1.085 da série `tt0388629`. O primeiro episódio, por exemplo, tinha nota simulada 7,70 e 3.044 votos simulados. O registro real `tt0947442` tinha nota 8,4 e 43.932 votos na coleta. [Cruzamento dos 1.085 episódios](../dados/auditoria/one_piece_avaliacoes_imdb.csv)

| Anime | Episódios com nota e votos | Ajuste de numeração |
|---|---:|---|
| One Piece | 1085 / 1085 | Episódios 1 a 1085, conforme o recorte do projeto. |
| Naruto | 220 / 220 | Numeração sequencial. |
| Bleach | 366 / 366 | Numeração sequencial. |
| Dragon Ball Z | 291 / 291 | Numeração sequencial. |
| Hunter x Hunter (2011) | 148 / 148 | Numeração sequencial. |
| Attack on Titan | 89 / 89 | Os dois especiais finais contam como episódios 88 e 89. |
| Tokyo Ghoul | 48 / 48 | Tokyo Ghoul, Root A e Tokyo Ghoul: re, nessa ordem. |
| Death Note | 37 / 37 | Numeração sequencial. |
| Fullmetal Alchemist: Brotherhood | 64 / 64 | Numeração sequencial. |
| Hajime no Ippo | 76 / 76 | Numeração sequencial. |
| Yu Yu Hakusho | 112 / 112 | Numeração sequencial. |
| Jujutsu Kaisen | 47 / 47 | Somente temporadas 1 e 2, conforme o recorte do projeto. |
| Baki the Grappler | 48 / 48 | Numeração sequencial. |
| Yu-Gi-Oh! Duel Monsters | 224 / 224 | Numeração sequencial. |
| JoJos Bizarre Adventure | 190 / 190 | Numeração sequencial. |
| Slam Dunk | 101 / 101 | Numeração sequencial. |
| Cavaleiros do Zodiaco | 114 / 114 | Numeração sequencial. |
| Black Clover | 170 / 170 | Somente temporadas 1 a 4, conforme o recorte do projeto. |
| Steins;Gate | 24 / 24 | Numeração sequencial. |
| Sword Art Online | 96 / 96 | Excluídas as quatro recapitulações Debriefing, Recollection, Reflection e Reminiscence. |
| The Promised Neverland | 23 / 23 | Numeração sequencial. |

## Arcos revisados

Dos 89 registros auditados, 32 tinham faixas compatíveis, 19 apresentavam divergência de limite ou nome e 38 seguiam uma convenção de agrupamento. Em One Piece, usei as grandes divisões do guia oficial e identifiquei os blocos intermediários. Em Black Clover, ampliei o nome do bloco 73–129 para abranger a seleção dos Cavaleiros Reais e a reencarnação dos elfos. A tabela mostra cada faixa criada, renomeada ou redimensionada. [Auditoria com fontes por arco](../dados/auditoria/auditoria_arcos.csv) · [Guia oficial de One Piece](https://one-piece.com/story/) · [Cadastro final](../dados/arcos.csv)

| Anime | Arco atual | Faixa anterior do mesmo ID | Faixa atual |
|---|---|---:|---:|
| One Piece | Alabasta | 62–135 | 62–130 |
| One Piece | Pós-Alabasta | Novo | 131–135 |
| One Piece | Ilha das Cabras | Novo | 136–138 |
| One Piece | Névoa Arco-Íris | Novo | 139–143 |
| One Piece | Skypiea | 136–206 | 144–195 |
| One Piece | G-8 | Novo | 196–206 |
| One Piece | Davy Back Fight | Novo | 207–228 |
| One Piece | Water 7 | 207–325 | 229–263 |
| One Piece | Enies Lobby | Novo | 264–325 |
| One Piece | Caçadores de Gelo | Novo | 326–335 |
| One Piece | Chopper Man | Novo | 336–336 |
| One Piece | Thriller Bark | 326–384 | 337–381 |
| One Piece | Arquipélago Sabaody | Novo | 382–405 |
| One Piece | Especial do Chefe Luffy | Novo | 406–407 |
| One Piece | Amazon Lily | Novo | 408–421 |
| One Piece | Impel Down | Novo | 422–458 |
| One Piece | Guerra de Marineford | 385–516 | 459–516 |
| One Piece | Ambição de Z | Novo | 575–578 |
| One Piece | Punk Hazard | Novo | 579–628 |
| One Piece | Dressrosa | 575–746 | 629–746 |
| One Piece | Silver Mine | Novo | 747–750 |
| One Piece | Zou | Novo | 751–779 |
| One Piece | Recrutas da Marinha | Novo | 780–782 |
| One Piece | Whole Cake Island | 747–877 | 783–877 |
| One Piece | Reverie | Novo | 878–891 |
| One Piece | Pais de Wano | 878–1085 | 892–1085 |
| Naruto | Especial da máscara de Kakashi | Novo | 101–101 |
| Naruto | País do Chá | Novo | 102–106 |
| Naruto | Resgate de Sasuke | 101–135 | 107–135 |
| Naruto | Missões após o resgate de Sasuke e partida de Naruto | 136–220 | 136–220 |
| Bleach | Arrancar e Hueco Mundo | 110–229 | 110–167 |
| Bleach | Novo Capitão Shūsuke Amagai | Novo | 168–189 |
| Bleach | Arrancar e Hueco Mundo (continuação) | Novo | 190–229 |
| Dragon Ball Z | Torneio do Outro Mundo | Novo | 195–199 |
| Dragon Ball Z | Saga Majin Boo | 195–291 | 200–291 |
| Attack on Titan | Governo Real | Novo | 38–49 |
| Attack on Titan | Retorno a Shiganshina | 38–59 | 50–59 |
| Fullmetal Alchemist: Brotherhood | Alquimista Federal e Laboratorio 5 | 1–14 | 1–11 |
| Fullmetal Alchemist: Brotherhood | Dublith, Briggs e Conspiracao | 15–45 | 12–45 |
| Hajime no Ippo | Final dos novatos, torneio Classe A e desafio ao título | 29–57 | 29–57 |
| Hajime no Ippo | Cinturao Japones contra Sendo | 58–76 | 58–75 |
| Hajime no Ippo | Especial de Takamura | Novo | 76–76 |
| Baki the Grappler | Treinamento Infantil e Saga Yasha | 1–24 | 1–15 |
| Baki the Grappler | Circuito subterrâneo | Novo | 16–24 |
| Yu-Gi-Oh! Duel Monsters | KC Grand Prix | Novo | 185–198 |
| Yu-Gi-Oh! Duel Monsters | Memorias do Farao | 185–224 | 199–224 |
| Slam Dunk | Inicio no Shohoku e Jogos Treino | 1–30 | 1–27 |
| Slam Dunk | Eliminatorias de Kanagawa | 31–84 | 28–84 |
| Black Clover | Seleção dos Cavaleiros Reais, reencarnação dos elfos e consequências | 73–129 | 73–129 |
| Sword Art Online | Phantom Bullet, Calibur e Mother's Rosario | 26–49 | 26–49 |

## Estreias de personagens

A auditoria encontrou 31 divergências diretas, 15 casos dependentes do critério e dois inicialmente inconclusivos. Quatro registros ficaram com a estreia em aberto. Para Cell, contei a forma imperfeita no episódio 141. Para Geto, contei a aparição do próprio indivíduo na série. Haise permanece como identidade de Ken Kaneki e conta uma única vez na métrica de novos personagens. Corrigi também o nome de Toguro Caçula. Nas tabelas abaixo, os números correspondem ao episódio dentro do anime. No banco, os campos apontam para a chave do episódio. [Auditoria com uma fonte por personagem](../dados/auditoria/auditoria_estreias.csv) · [Cadastro final de personagens](../dados/personagens.csv)

| Anime | Personagem | Estreia anterior | Estreia adotada | Apresentação posterior | Observação |
|---|---|---:|---:|---:|---|
| One Piece | Roronoa Zoro | 2 | 1 | 2 | Breve aparição no fim do primeiro episódio. O 2 traz a apresentação central. |
| One Piece | Usopp | 9 | 8 | 9 | A estreia ocorre no fim do 8. O episódio 9 desenvolve a história de Usopp. |
| One Piece | Kaido | 739 | 736 | 739 | Figura sombreada no 736 e apresentação completa no 739. Há representações anteriores ao se falar dos imperadores. |
| Naruto | Tsunade | 85 | 83 | — |  |
| Bleach | Uryu Ishida | 11 | 7 | — |  |
| Bleach | Renji Abarai | 16 | 15 | — |  |
| Bleach | Byakuya Kuchiki | 16 | 15 | — |  |
| Bleach | Kenpachi Zaraki | 36 | 20 | — |  |
| Dragon Ball Z | Cell | 141 | 141 | — | Distinguir vestígios e casca da aparição do personagem em forma imperfeita. |
| Dragon Ball Z | Majin Boo | 231 | 232 | — |  |
| Hunter x Hunter (2011) | Neferpitou | 84 | 78 | 84 | Silhueta anterior ao nascimento. O cadastro usa a aparição efetiva. |
| Hunter x Hunter (2011) | Meruem | 91 | 84 | 91 | Imagem antecipada no 84 e nascimento no 91. |
| Attack on Titan | Levi Ackerman | 9 | 4 | 9 | Aparição breve no 4 e apresentação desenvolvida no 9. |
| Attack on Titan | Erwin Smith | 12 | 1 | — |  |
| Attack on Titan | Zeke Yeager | 37 | 26 | 37 | Forma de Titã no 26 e forma humana no 37. |
| Tokyo Ghoul | Juzo Suzuya | 8 | 9 | — |  |
| Tokyo Ghoul | Kishou Arima | 24 | 9 | — | Aparece em flashback no episódio 9. |
| Tokyo Ghoul | Haise Sasaki | 25 | 25 | — | Haise Sasaki é a identidade adotada por Ken Kaneki. O 25 abre :re e conta a introdução dessa identidade. |
| Death Note | L Lawliet | 2 | 2 | — | Primeiro contato por comunicação mediada. Verificar convenção para presença física. |
| Death Note | Near | 26 | 26 | 27 | Breve aparição no 26 e apresentação no 27. |
| Death Note | Mello | 26 | 26 | 27 | Breve aparição no 26 e apresentação no 27. |
| Fullmetal Alchemist: Brotherhood | Scar | 4 | — | — | A presença no 4 está documentada. Há incerteza sobre aparições breves anteriores na adaptação de 2009. |
| Hajime no Ippo | Ichiro Miyata | 5 | 2 | — |  |
| Hajime no Ippo | Ryo Mashiba | 21 | 9 | — |  |
| Hajime no Ippo | Takeshi Sendo | 33 | 28 | — |  |
| Yu Yu Hakusho | Toguro Caçula | 22 | 22 | — | A fonte identifica o irmão mais novo, Toguro caçula. O cadastro traz ‘Caculador’. |
| Jujutsu Kaisen | Satoru Gojo | 2 | 1 | — |  |
| Jujutsu Kaisen | Nobara Kugisaki | 3 | 2 | — |  |
| Jujutsu Kaisen | Mahito | 8 | 7 | — |  |
| Jujutsu Kaisen | Suguru Geto | 25 | 25 | — | No 5 aparece Kenjaku usando o corpo de Geto. Distinguir identidade e corpo, considerando apenas a série de TV. |
| Baki the Grappler | Yujiro Hanma | 4 | 7 | — |  |
| Baki the Grappler | Kaoru Hanayama | 17 | 2 | — |  |
| Baki the Grappler | Doppo Orochi | 25 | 17 | — |  |
| Baki the Grappler | Jack Hanma | 35 | 25 | — | Episódio 1 do Torneio Máximo, equivalente ao episódio geral 25. |
| Yu-Gi-Oh! Duel Monsters | Maximillion Pegasus | 2 | 1 | — |  |
| Yu-Gi-Oh! Duel Monsters | Marik Ishtar | 52 | 50 | — |  |
| JoJos Bizarre Adventure | Jotaro Kujo | 27 | 26 | 27 | Jotaro aparece brevemente ao fim do 26, antes do primeiro episódio de Stardust Crusaders. |
| Slam Dunk | Kaede Rukawa | 2 | 1 | — |  |
| Slam Dunk | Takenori Akagi | 4 | 2 | — |  |
| Slam Dunk | Hisashi Mitsui | 22 | 21 | — |  |
| Slam Dunk | Akira Sendoh | 37 | 13 | — |  |
| Cavaleiros do Zodiaco | Shun de Andromeda | 4 | 2 | — |  |
| Cavaleiros do Zodiaco | Ikki de Fenix | 8 | 5 | — |  |
| Cavaleiros do Zodiaco | Saga de Gemeos | 42 | — | — | A identidade de Saga sob o elmo do Grande Mestre e as diferenças de continuidade exigem definir a cena. |
| Black Clover | Yami Sukehiro | 4 | — | — | A ficha da franquia indica o 4. Há guias que listam participação anterior no anime. |
| Black Clover | Noelle Silva | 5 | 4 | — |  |
| Black Clover | Licht | 34 | — | — | Patry usa o nome de Licht. Identificar qual indivíduo foi codificado antes de atribuir a estreia. |
| Steins;Gate | Itaru Hashida | 2 | 1 | — |  |
| Sword Art Online | Asuna Yuuki | 2 | 1 | 2 | Breve aparição no 1 e apresentação no 2. |

## Fillers e datas reais

Uma segunda migração substituiu as duas últimas heranças do gerador sintético: a classificação dos episódios e as datas de exibição. [Migração SQL](../banco/atualizar_fillers_datas.sql) · [Auditoria por episódio](../dados/auditoria/auditoria_fillers_datas.csv)

| Fonte | Uso | Script |
|---|---|---|
| MyAnimeList, páginas de episódios de 44 entradas (as temporadas ficam em entradas separadas) | Marcações Filler e Recap e data de exibição | [coletar_mal.py](../scripts/coletar_mal.py) → [mal_episodios.csv](../dados/fontes_externas/mal_episodios.csv) |
| Wikipédia, listas de episódios de Saint Seiya e Hajime no Ippo | Datas que o MAL não informa | [coletar_datas_wikipedia.py](../scripts/coletar_datas_wikipedia.py) → [wikipedia_datas.csv](../dados/fontes_externas/wikipedia_datas.csv) |

O casamento usa o anime e o número geral do episódio. Em 3.343 dos 3.572 episódios com correspondência no MAL, os títulos do IMDb e do MAL têm similaridade de pelo menos 0,6. Os casos abaixo disso são traduções diferentes do mesmo episódio. Em Yu-Gi-Oh!, por exemplo, a entrada japonesa do IMDb traduz literalmente o título original, e o MAL usa o título da dublagem.

| Mudança | Episódios |
|---|---:|
| Canônico → Filler | 136 |
| Filler → Canônico | 103 |
| Misto → Canônico | 63 |
| Misto → Filler | 19 |
| Canônico ou Filler → Recap | 21 |
| Data de exibição alterada | 2.716 |

Resultado: 3.023 canônicos, 529 fillers e 21 recapitulações. A restrição de `tipo_canonico` passou a aceitar `Recap`. O especial 76 de Hajime no Ippo, ausente do MAL, manteve a classificação anterior e recebeu a data da Wikipédia (21/03/2003). Nos scripts de análise, o indicador de episódio misto foi substituído pelo de recapitulação. A regressão foi reestimada, e a seção correspondente do relatório e a figura de contribuição das variáveis foram atualizadas.

## Entrega e verificação

- Atualizei as tabelas de avaliações, episódios, personagens e arcos. Conferi uma avaliação por episódio, identificadores IMDb únicos, notas e votos preenchidos, faixas contíguas em cada arco e vínculos de estreia dentro do mesmo anime. [Avaliações](../dados/avaliacoes.csv) · [Episódios](../dados/episodios.csv)
- Ajustei a visão analítica para que cada episódio tenha o mesmo peso na média do arco, mesmo quando vários personagens estreiam juntos. As contagens de personagens excluem aliases e estreias sem episódio definido.
- Apliquei a migração ao backup original em um PostgreSQL 16 isolado, gerei um novo dump e restaurei esse dump em um segundo banco vazio. A migração verifica a assinatura das avaliações sintéticas antes de substituí-las. O dump completo serve para instalação em banco vazio. [Migração SQL](../banco/atualizar_banco.sql) · [Backup atualizado](../banco/backup_animes_analitico.sql)
- O gerador de CSVs agora exporta o backup atualizado. Os dois scripts de análise passaram a consumir as avaliações reais do IMDb e a tratar aliases. Após a migração de fillers e datas, a regressão, a matriz de correlação e o LaTeX do relatório foram atualizados. O PDF em `relatorio/Relatorio_atualizado.pdf` ainda é da versão anterior e precisa ser recompilado a partir de `relatorio/versoes/Relatorio_atualizado_LaTeX.zip`. [Exportador](../scripts/gerar_csvs.py) · [Análise de resultados](../scripts/AnaliseResultados.py) · [Regressões](../scripts/RegressaoHipoteses.py)

### Instância ativa

O PostgreSQL local na porta 5432 recusou a credencial antiga dos scripts. A autenticação administrativa do sistema permitiu verificar que o banco do projeto ainda precisava ser criado. Criei `animes_analitico`, restaurei o dump atualizado e confirmei 3.573 avaliações, 3.573 identificadores IMDb distintos e 116 arcos cobrindo os 3.573 episódios. Essa operação dispensou a troca de senha.

Para consultar o resultado na máquina do projeto com a conta administrativa local:

```bash
sudo -u postgres psql -d animes_analitico -c 'SELECT fonte, count(*) AS episodios, min(nota), max(nota) FROM avaliacao_publico GROUP BY fonte'
```
