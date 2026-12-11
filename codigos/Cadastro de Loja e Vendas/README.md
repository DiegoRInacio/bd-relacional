# Cadastro de Loja e Vendas

Duas implementações do mesmo exercício (cadastro de loja, funcionário, produto e venda, com trigger de log e view de gestão de vendas), uma como aplicação desktop (Tkinter) e outra como API (FastAPI).

## 1. Banco de dados

Antes de rodar qualquer uma das duas versões, crie as tabelas, a trigger e a view no PostgreSQL:

```bash
psql -U user -d postgres -f schema.sql
```

Ou abra o arquivo `schema.sql` e execute o conteúdo direto no seu cliente de preferência (pgAdmin, DBeaver, etc).

As duas aplicações usam a mesma conexão:

```python
psycopg2.connect(dbname="postgres", user="user", password="s3nh@", host="localhost")
```

Ajuste `user`/`password`/`host` conforme o seu ambiente, tanto em `tkinter/main.py` quanto em `fastapi/main.py`.

## 2. Versão Tkinter (desktop)

```bash
cd tkinter
pip install psycopg2-binary
python main.py
```

Abre uma janela com campos para cadastrar loja, funcionário, produto, valor e quantidade, além de botões para ver o catálogo e a gestão de vendas.

## 3. Versão FastAPI (API)

```bash
cd fastapi
pip install -r requirements.txt
uvicorn main:app --reload
```

A API sobe em `http://127.0.0.1:8000`. Documentação interativa em `http://127.0.0.1:8000/docs`.

Endpoints:

| Método | Rota          | Descrição                                              |
|--------|---------------|----------------------------------------------------------|
| POST   | `/cadastrar`  | Cadastra loja, funcionário, produto/estoque e venda       |
| GET    | `/catalogo`   | Lista os produtos em estoque                              |
| GET    | `/gestao`     | Lista as vendas realizadas (view `vendas_realizadas`)      |

Exemplo de corpo para `POST /cadastrar`:

```json
{
  "nome_loja": "Loja Centro",
  "nome_funcionario": "Maria",
  "produto": "Caderno",
  "valor": 15.90,
  "quantidade": 10
}
```
