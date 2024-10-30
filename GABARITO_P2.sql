-- Criando as tabelas
CREATE TABLE Vendedor (
    id_vendedor SERIAL PRIMARY KEY,
    nome VARCHAR(100),
    loja VARCHAR(100)
);

CREATE TABLE Cliente (
    id SERIAL PRIMARY KEY,
    nome VARCHAR(100),
    cidade VARCHAR(100),
    endereco VARCHAR(255),
    numero INT
);

CREATE TABLE Vendas (
    id SERIAL PRIMARY KEY,
    id_cliente INT,
    id_vendedor INT,
    numero_de_vendas INT,
    data_da_venda DATE,
    valor_da_venda DECIMAL(10, 2),
    FOREIGN KEY (id_cliente) REFERENCES Cliente(id),
    FOREIGN KEY (id_vendedor) REFERENCES Vendedor(id_vendedor)
);

CREATE TABLE LogVendas (
    id SERIAL PRIMARY KEY,
    operacao VARCHAR(100),
    data_da_operacao DATE DEFAULT CURRENT_DATE,
    id_vendas INT,
    id_vendedor INT,
    numero_de_vendas INT,
    data_da_vendas DATE,
    valor_da_venda DECIMAL(10, 2)
);

-- Criação da função
CREATE OR REPLACE FUNCTION log_venda() RETURNS TRIGGER AS $$
BEGIN
    IF (TG_OP = 'INSERT') THEN
        INSERT INTO LogVendas (
            operacao, 
            data_da_operacao, 
            id_vendas, 
            id_vendedor, 
            numero_de_vendas, 
            data_da_vendas, 
            valor_da_venda
        ) VALUES (
            'INSERT', 
            CURRENT_DATE, 
            NEW.id, 
            NEW.id_vendedor, 
            NEW.numero_de_vendas, 
            NEW.data_da_venda, 
            NEW.valor_da_venda
        );
    ELSIF (TG_OP = 'UPDATE') THEN
        INSERT INTO LogVendas (
            operacao, 
            data_da_operacao, 
            id_vendas, 
            id_vendedor, 
            numero_de_vendas, 
            data_da_vendas, 
            valor_da_venda
        ) VALUES (
            'UPDATE', 
            CURRENT_DATE, 
            NEW.id, 
            NEW.id_vendedor, 
            NEW.numero_de_vendas, 
            NEW.data_da_venda, 
            NEW.valor_da_venda
        );
    ELSIF (TG_OP = 'DELETE') THEN
        INSERT INTO LogVendas (
            operacao, 
            data_da_operacao, 
            id_vendas, 
            id_vendedor, 
            numero_de_vendas, 
            data_da_vendas, 
            valor_da_venda
        ) VALUES (
            'DELETE', 
            CURRENT_DATE, 
            OLD.id, 
            OLD.id_vendedor, 
            OLD.numero_de_vendas, 
            OLD.data_da_venda, 
            OLD.valor_da_venda
        );
    END IF;

    RETURN NULL;
END;
$$ LANGUAGE plpgsql;

-- Trigger para INSERT
CREATE TRIGGER trg_log_venda_insert
AFTER INSERT ON Vendas
FOR EACH ROW
EXECUTE FUNCTION log_venda();

-- Trigger para UPDATE
CREATE TRIGGER trg_log_venda_update
AFTER UPDATE ON Vendas
FOR EACH ROW
EXECUTE FUNCTION log_venda();

-- Trigger para DELETE
CREATE TRIGGER trg_log_venda_delete
AFTER DELETE ON Vendas
FOR EACH ROW
EXECUTE FUNCTION log_venda();

-- Inserções na tabela Vendedor
INSERT INTO Vendedor (nome, loja) VALUES 
('João Silva', 'Loja A'),
('Maria Oliveira', 'Loja B'),
('Carlos Souza', 'Loja C'),
('Ana Paula', 'Loja D'),
('Pedro Santos', 'Loja E'),
('Juliana Pereira', 'Loja F'),
('Fernando Costa', 'Loja G'),
('Patrícia Lima', 'Loja H'),
('Roberto Alves', 'Loja I'),
('Camila Mendes', 'Loja J');

-- Inserções na tabela Cliente
INSERT INTO Cliente (nome, cidade, endereco, numero) VALUES 
('Clara Fernandes', 'São Paulo', 'Rua 1', 101),
('Ricardo Nunes', 'Rio de Janeiro', 'Rua 2', 202),
('Sofia Martins', 'Belo Horizonte', 'Rua 3', 303),
('Miguel Silva', 'Curitiba', 'Rua 4', 404),
('Lara Souza', 'Porto Alegre', 'Rua 5', 505),
('Lucas Costa', 'Salvador', 'Rua 6', 606),
('Isabela Alves', 'Florianópolis', 'Rua 7', 707),
('Gustavo Pereira', 'Recife', 'Rua 8', 808),
('Mariana Lima', 'Fortaleza', 'Rua 9', 909),
('Matheus Santos', 'Manaus', 'Rua 10', 1001);

-- Inserções na tabela Vendas
INSERT INTO Vendas (id_cliente, id_vendedor, numero_de_vendas, data_da_venda, valor_da_venda) VALUES 
(1, 1, 1, '2024-06-01', 50.00),
(2, 2, 2, '2024-06-02', 150.00),
(3, 3, 1, '2024-06-03', 200.00),
(4, 4, 2, '2024-06-04', 75.00),
(5, 5, 3, '2024-06-05', 120.00),
(6, 6, 4, '2024-06-06', 300.00),
(7, 7, 5, '2024-06-07', 250.00),
(8, 8, 6, '2024-06-08', 180.00),
(9, 9, 7, '2024-06-09', 100.00),
(10, 10, 8, '2024-06-10', 130.00);

-- Operações de DELETE INSERT e UPDATE servem para mostrar que a tabela Log esta recebendo as informações assim como previsto
UPDATE Vendedor
SET nome = 'João Silva', loja = 'Loja A'
WHERE id_vendedor = 1;

UPDATE Cliente
SET nome = 'Maria Santos', cidade = 'São Paulo', endereco = 'Rua 123', numero = 10
WHERE id = 1;

UPDATE Vendas
SET numero_de_vendas = 5, data_da_venda = '2024-06-30', valor_da_venda = 100.50
WHERE id = 1;

DELETE FROM Vendas
WHERE id = 1;

DELETE FROM Vendedor
WHERE id_vendedor = 1;

DELETE FROM Cliente
WHERE id = 1;

SELECT COUNT(*) AS total_vendedores
FROM Vendedor;

SELECT COUNT(*) AS total_clientes
FROM Cliente;

SELECT 
    COUNT(*) AS total_vendas,
    SUM(valor_da_venda) AS valor_total_vendas
FROM Vendas;

SELECT COUNT(*) AS total_logs
FROM LogVendas;

SELECT * FROM logvendas;

-- INNER JOIN: Listar todas as vendas com informações do cliente e do vendedor
SELECT 
    Vendas.id AS venda_id,
    Vendas.data_da_venda,
    Vendas.valor_da_venda,
    Cliente.nome AS nome_cliente,
    Vendedor.nome AS nome_vendedor,
    Vendedor.loja
FROM Vendas
INNER JOIN Cliente ON Vendas.id_cliente = Cliente.id
INNER JOIN Vendedor ON Vendas.id_vendedor = Vendedor.id_vendedor;

-- LEFT JOIN: Listar todos os vendedores e as vendas associadas (se houver)
SELECT 
    Vendedor.id_vendedor,
    Vendedor.nome AS nome_vendedor,
    Vendedor.loja,
    Vendas.id AS venda_id,
    Vendas.data_da_venda,
    Vendas.valor_da_venda
FROM Vendedor
LEFT JOIN Vendas ON Vendedor.id_vendedor = Vendas.id_vendedor;

-- RIGHT JOIN: Listar todas as vendas e os vendedores associados (se houver)
SELECT 
    Vendas.id AS venda_id,
    Vendas.data_da_venda,
    Vendas.valor_da_venda,
    Vendedor.id_vendedor,
    Vendedor.nome AS nome_vendedor,
    Vendedor.loja
FROM Vendas
RIGHT JOIN Vendedor ON Vendas.id_vendedor = Vendedor.id_vendedor;
