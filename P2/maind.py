dados = {
    'Leitor': ['Ana', 'Carlos', 'Beatriz'],
    'Título': ['Livro A', 'Livro B', 'Livro C'],
    'Data Empréstimo': ['2024-06-01', '2024-06-02', '2024-06-03'],
    'Data Devolução': ['2024-06-07', '2024-06-05', '2024-06-10']
}

df.to_csv('resultado.csv', index=False)

import pandas as pd

df = pd.DataFrame(dados)

df_atraso = df[pd.to_datetime(df['Data Devolução']) < pd.Timestamp.now()]

dados = {
    'Título': ['Livro X', 'Livro Y', 'Livro Z'],
    'Notas': [[5, 4, 3], [2, 3], [4, 4, 5]]
}

df['Média'] = df['Notas'].apply(lambda x: sum(x)/len(x))
df['Avaliação'] = df['Média'].apply(lambda x: 'Aceitável' if x >= 4 else 'Ruim')

df.to_excel('resultado.xlsx', index=False)

dados = {
    'Gênero': ['Romance', 'Técnico', 'Romance', 'Ficção'],
    'Quantidade': [12, 8, 7, 10]
}

resumo = df.groupby('Gênero')['Quantidade'].sum().reset_index()









