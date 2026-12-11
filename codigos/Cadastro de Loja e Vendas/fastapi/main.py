from fastapi import FastAPI, HTTPException
from pydantic import BaseModel
import psycopg2

app = FastAPI(title="Cadastro de Loja e Vendas")


def get_conn():
    return psycopg2.connect(
        dbname="postgres", user="user", password="s3nh@", host="localhost"
    )


class CadastroRequest(BaseModel):
    nome_loja: str
    nome_funcionario: str
    produto: str
    valor: float
    quantidade: int


@app.post("/cadastrar")
def cadastrar(dados: CadastroRequest):
    conn = get_conn()
    cur = conn.cursor()
    try:
        # Criação de loja
        cur.execute(
            "INSERT INTO loja (nome, endereco) VALUES (%s, %s) RETURNING id_loja",
            (dados.nome_loja, "endereco"),
        )
        id_loja = cur.fetchone()[0]

        # Criação de funcionário
        cur.execute(
            "INSERT INTO funcionario (nome, endereco) VALUES (%s, %s)",
            (dados.nome_funcionario, "endereco"),
        )

        # Criação de estoque
        cur.execute(
            "INSERT INTO estoque (produto, valor, quantidade) VALUES (%s, %s, %s) RETURNING id_estoque",
            (dados.produto, dados.valor, dados.quantidade),
        )
        id_estoque = cur.fetchone()[0]

        # Criação de venda (a trigger cuidará do log)
        cur.execute(
            """
            INSERT INTO venda (id_loja, id_estoque, quantidade, valor_produto, valor_venda)
            VALUES (%s, %s, %s, %s, %s)
            """,
            (id_loja, id_estoque, dados.quantidade, dados.valor, dados.valor * dados.quantidade),
        )

        conn.commit()
        return {"mensagem": "Dados inseridos com sucesso!"}
    except Exception as e:
        conn.rollback()
        raise HTTPException(status_code=400, detail=str(e))
    finally:
        cur.close()
        conn.close()


@app.get("/catalogo")
def ver_catalogo():
    conn = get_conn()
    cur = conn.cursor()
    try:
        cur.execute("SELECT * FROM estoque")
        dados = cur.fetchall()
        return [
            {"id_estoque": x[0], "produto": x[1], "valor": float(x[2]), "quantidade": x[3]}
            for x in dados
        ]
    finally:
        cur.close()
        conn.close()


@app.get("/gestao")
def ver_gestao():
    conn = get_conn()
    cur = conn.cursor()
    try:
        cur.execute("SELECT * FROM vendas_realizadas")
        dados = cur.fetchall()
        return [
            {
                "id_venda": x[0],
                "produto": x[1],
                "quantidade": x[2],
                "valor_produto": float(x[3]),
                "valor_venda": float(x[4]),
            }
            for x in dados
        ]
    finally:
        cur.close()
        conn.close()
