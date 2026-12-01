"""Exporta os dados do backup PostgreSQL distribuído com o projeto."""
import csv
from pathlib import Path

RAIZ = Path(__file__).resolve().parent.parent
TABELAS = {
    'episodio': ('dados/episodios.csv', 7),
    'avaliacao_publico': ('dados/avaliacoes.csv', 7),
    'personagem': ('dados/personagens.csv', 9),
    'arco': ('dados/arcos.csv', 7),
}


def exportar():
    with (RAIZ / 'banco' / 'backup_animes_analitico.sql').open(encoding='utf-8') as sql:
        for linha in sql:
            if not linha.startswith('COPY public.'):
                continue
            tabela = linha.split()[1].split('.')[1]
            if tabela not in TABELAS:
                continue
            arquivo, largura = TABELAS[tabela]
            colunas = linha.split('(', 1)[1].split(')', 1)[0].split(', ')[:largura]
            with (RAIZ / arquivo).open('w', encoding='utf-8', newline='') as saida:
                writer = csv.writer(saida, lineterminator='\n')
                writer.writerow(colunas)
                for registro in sql:
                    if registro.rstrip('\n') == r'\.':
                        break
                    valores = registro.rstrip('\n').split('\t')[:largura]
                    writer.writerow(None if v == r'\N' else v.replace(r'\\', '\\') for v in valores)


if __name__ == '__main__':
    exportar()
