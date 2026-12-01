# Instalar caso não esteja no ambiente:

#pip install xgboost scikit-learn pandas seaborn matplotlib scipy sqlalchemy psycopg2-binary

import os
from pathlib import Path

import numpy as np
import pandas as pd
import matplotlib.pyplot as plt
import seaborn as sns

from sklearn.base import BaseEstimator, TransformerMixin
from sklearn.compose import ColumnTransformer
from sklearn.pipeline import Pipeline
from sklearn.impute import SimpleImputer
from sklearn.preprocessing import TargetEncoder
from sklearn.dummy import DummyClassifier
from sklearn.ensemble import RandomForestClassifier
from sklearn.model_selection import StratifiedKFold, GridSearchCV, cross_validate
from sklearn.metrics import ConfusionMatrixDisplay, RocCurveDisplay, confusion_matrix
from scipy.stats import wilcoxon
from xgboost import XGBClassifier

seed = 17
np.random.seed(seed)
sns.set_theme(style='whitegrid')

# ─── 1. Carregamento dos dados (CSV ou PostgreSQL animes_analitico) ──────────
pasta = Path(__file__).resolve().parent.parent / 'dados'
if os.getenv('DATABASE_URL'):
    from sqlalchemy import create_engine
    engine = create_engine(os.environ['DATABASE_URL'])
    ep = pd.read_sql('SELECT id_episodio, id_arco, id_emissora, numero_geral, data_exibicao, tipo_canonico FROM episodio', engine)
    av = pd.read_sql('SELECT * FROM avaliacao_publico', engine)
    pers = pd.read_sql('SELECT * FROM personagem', engine)
else:
    ep = pd.read_csv(pasta / 'episodios.csv')
    av = pd.read_csv(pasta / 'avaliacoes.csv')
    pers = pd.read_csv(pasta / 'personagens.csv')

imdb = av.loc[av['imdb_id_episodio'].notna() & av['fonte'].eq('IMDb')]
df = ep.merge(imdb[['id_episodio', 'nota', 'num_votos']], on='id_episodio', validate='one_to_one')
df = df.rename(columns={'nota': 'nota_media', 'num_votos': 'votos_totais'})
pers = pers[pers['id_personagem_original'].isna()]

estreias = pers.groupby('id_episodio_estreia').size().rename('qtd_estreias_ep').reset_index()
df = df.merge(estreias, left_on='id_episodio', right_on='id_episodio_estreia', how='left')
df['qtd_estreias_ep'] = df['qtd_estreias_ep'].fillna(0).astype(int)
df = df.drop(columns=['id_episodio_estreia'], errors='ignore')

df['data_exibicao'] = pd.to_datetime(df['data_exibicao'])
df['ano_exibicao'] = df['data_exibicao'].dt.year
df['mes_exibicao'] = df['data_exibicao'].dt.month

arco_stats = df.groupby('id_arco').agg(
    ep_inicio_arco=('numero_geral', 'min'),
    ep_fim_arco=('numero_geral', 'max'),
    duracao_arco=('id_episodio', 'count'),
    estreias_no_arco=('qtd_estreias_ep', 'sum')
).reset_index()

df = df.merge(arco_stats, on='id_arco', how='left')
df['pos_no_arco'] = df['numero_geral'] - df['ep_inicio_arco'] + 1
df['progresso_arco'] = df['pos_no_arco'] / df['duracao_arco']
df['eh_climax_arco'] = (df['ep_fim_arco'] - df['numero_geral'] <= 1).astype(int)
df['eh_filler'] = (df['tipo_canonico'] == 'Filler').astype(int)
df['eh_recap'] = (df['tipo_canonico'] == 'Recap').astype(int)

df = df.sort_values(['id_arco', 'numero_geral']).reset_index(drop=True)
df['estreias_acum_arco'] = df.groupby('id_arco')['qtd_estreias_ep'].cumsum()

# Alvo binário: episódio de alta aprovação (nota_media >= 8.5)
df['alta_nota'] = (df['nota_media'] >= 8.5).astype(int)

# ─── 3. Matriz de Correlação (estilo CMC15_profb) ────────────────────────────
corr_cols = [
    'nota_media', 'alta_nota', 'votos_totais', 'eh_filler', 'eh_recap',
    'eh_climax_arco', 'duracao_arco', 'progresso_arco', 'numero_geral',
    'qtd_estreias_ep', 'estreias_no_arco', 'ano_exibicao'
]
corr = df[corr_cols].corr()

plt.figure(figsize=(10, 8.5))
sns.heatmap(corr, annot=True, fmt='.2f', cmap='coolwarm', center=0, vmin=-1, vmax=1,
            square=True, cbar_kws={'label': 'correlação de Pearson'})
plt.title('Matriz de Correlação — Atributos Estruturais, Engajamento e Alvo', pad=16)
plt.tight_layout()
plt.savefig(Path(__file__).resolve().parent.parent / 'relatorio' / 'imagens' / 'MatrizCorrelacao.png', dpi=150)
plt.show()

# ─── 4. Codificador Compacto de Frequência (reaproveitado do CMC15_profb) ────
class FrequencyEncoder(BaseEstimator, TransformerMixin):
    def fit(self, X, y=None):
        X = pd.DataFrame(X)
        self.feature_names_in_ = np.asarray(X.columns, dtype=object)
        self.freqs_ = {c: X[c].value_counts(normalize=True) for c in X.columns}
        return self

    def transform(self, X):
        X = pd.DataFrame(X, columns=self.feature_names_in_)
        return np.column_stack([X[c].map(self.freqs_[c]).fillna(0).to_numpy(float)
                                for c in self.feature_names_in_])

    def get_feature_names_out(self, input_features=None):
        return np.array(self.feature_names_in_, dtype=object)

# ─── 5. Definição das Variantes e Validação Cruzada Aninhada ─────────────────
FEATS_NUM = [
    'numero_geral', 'duracao_arco', 'pos_no_arco', 'progresso_arco',
    'eh_climax_arco', 'eh_filler', 'eh_recap',
    'qtd_estreias_ep', 'estreias_no_arco', 'estreias_acum_arco',
    'ano_exibicao', 'mes_exibicao'
]
FEATS_CAT = ['id_arco', 'id_emissora']

df[FEATS_CAT] = df[FEATS_CAT].astype(str)
X_exp = df[FEATS_NUM + FEATS_CAT].copy()
y_exp = df['alta_nota'].to_numpy()

cv = StratifiedKFold(n_splits=10, shuffle=True, random_state=seed)
gscv = StratifiedKFold(n_splits=3, shuffle=True, random_state=seed)

preproc = ColumnTransformer(
    [('num', SimpleImputer(strategy='median'), FEATS_NUM),
     ('freq', FrequencyEncoder(), FEATS_CAT),
     ('alvo', TargetEncoder(target_type='binary', random_state=seed), FEATS_CAT)],
    remainder='drop'
)

def montar_arvore(modelo, grid):
    pipe = Pipeline([('prep', preproc), ('modelo', modelo)])
    return GridSearchCV(pipe, param_grid=grid, scoring='roc_auc',
                        cv=gscv, n_jobs=-1, refit=True)

modelos = {
    'RandomForest': montar_arvore(
        RandomForestClassifier(random_state=seed, n_jobs=1),
        {'modelo__n_estimators': [300],
         'modelo__max_depth': [5, 8, None],
         'modelo__min_samples_leaf': [3, 5, 15],
         'modelo__max_features': ['sqrt', 0.5]}
    ),
    'XGBoost': montar_arvore(
        XGBClassifier(random_state=seed, eval_metric='logloss', n_jobs=1),
        {'modelo__n_estimators': [150, 300],
         'modelo__learning_rate': [0.03, 0.05, 0.1],
         'modelo__max_depth': [3, 4, 6],
         'modelo__subsample': [0.8, 1.0],
         'modelo__colsample_bytree': [0.8, 1.0]}
    ),
    'Baseline': DummyClassifier(strategy='most_frequent')
}

metricas = ['roc_auc', 'accuracy', 'balanced_accuracy', 'f1_macro']
result, estimadores = {}, {}

for nome, clf in modelos.items():
    cvres = cross_validate(clf, X_exp, y_exp, cv=cv, scoring=metricas,
                           n_jobs=-1, return_estimator=True)
    result[nome] = {m: cvres[f'test_{m}'] for m in metricas}
    estimadores[nome] = cvres['estimator']

tabela = pd.DataFrame({
    alg: {m: f"{v.mean():.3f} ± {v.std():.3f}" for m, v in d.items()}
    for alg, d in result.items()
}).T
print(tabela)

# Teste estatístico pareado de Wilcoxon (RandomForest vs XGBoost)
stat, p_val = wilcoxon(result['XGBoost']['roc_auc'], result['RandomForest']['roc_auc'])
print(f"\nWilcoxon (XGBoost vs RandomForest em ROC-AUC): p = {p_val:.4f}")
