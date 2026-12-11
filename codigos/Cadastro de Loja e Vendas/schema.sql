-- Tabela Loja
CREATE TABLE loja (
    id_loja SERIAL PRIMARY KEY,
    nome VARCHAR(100),
    endereco TEXT
);

-- Tabela Funcionário
CREATE TABLE funcionario (
    id_funcionario SERIAL PRIMARY KEY,
    nome VARCHAR(100),
    endereco TEXT
);

-- Tabela Estoque
CREATE TABLE estoque (
    id_estoque SERIAL PRIMARY KEY,
    produto VARCHAR(100),
    valor DECIMAL(10,2),
    quantidade INT
);

-- Tabela Venda (incluindo id_loja)
CREATE TABLE venda (
    id_venda SERIAL PRIMARY KEY,
    id_loja INT REFERENCES loja(id_loja),
    id_estoque INT REFERENCES estoque(id_estoque),
    quantidade INT,
    valor_produto DECIMAL(10,2),
    valor_venda DECIMAL(10,2)
);

-- Tabela Log_Venda com data da venda
CREATE TABLE log_venda (
    id_log SERIAL PRIMARY KEY,
    id_loja INT,
    id_estoque INT,
    id_venda INT,
    data_venda TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Função da Trigger
CREATE OR REPLACE FUNCTION inserir_log_venda()
RETURNS TRIGGER AS $$
BEGIN
    INSERT INTO log_venda (id_loja, id_estoque, id_venda)
    VALUES (NEW.id_loja, NEW.id_estoque, NEW.id_venda);
    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

-- Trigger atrelada à tabela venda
CREATE TRIGGER trg_log_venda
AFTER INSERT ON venda
FOR EACH ROW
EXECUTE FUNCTION inserir_log_venda();

CREATE OR REPLACE VIEW vendas_realizadas AS
SELECT 
    v.id_venda, 
    e.produto, 
    v.quantidade, 
    v.valor_produto, 
    v.valor_venda
FROM venda v
JOIN estoque e ON v.id_estoque = e.id_estoque;

