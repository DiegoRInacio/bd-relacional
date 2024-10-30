-- Criação do database
CREATE DATABASE Autoescola;

-- Correção da criação da tabela Alunos
CREATE TABLE Alunos (
    ID_aluno SERIAL PRIMARY KEY,
    Nome VARCHAR(100),
    CPF VARCHAR(11),
    Endereco VARCHAR(255),
    Telefone VARCHAR(15),
    Email VARCHAR(100),
    Data_nascimento DATE,
    Data_matricula DATE,
    Valor_total_curso NUMERIC(10,2),
    Valor_ja_pago NUMERIC(10,2),
    Status_pagamento VARCHAR(20),
    Tipo_aula VARCHAR(20) CHECK (Tipo_aula IN ('EAD', 'Presencial'))
);

-- Inserção de dados na tabela Alunos
INSERT INTO Alunos (Nome, CPF, Endereco, Telefone, Email, Data_nascimento, Data_matricula, Valor_total_curso, Valor_ja_pago, Status_pagamento, Tipo_aula) VALUES
('João Silva', '12345678901', 'Rua das Flores, 123', '(11) 99999-9999', 'joao@email.com', '1990-05-15', '2024-01-01', 1500.00, 500.00, 'Em dia', 'EAD'),
('Maria Souza', '98765432109', 'Av. Principal, 456', '(11) 88888-8888', 'maria@email.com', '1992-08-20', '2024-01-05', 1500.00, 300.00, 'Atrasado', 'Presencial'),
('Carlos Ferreira', '45678912306', 'Rua dos Estudantes, 789', '(11) 77777-7777', 'carlos@email.com', '1995-11-10', '2024-02-10', 1500.00, 1500.00, 'Pago', 'EAD');

-- Inserções adicionais na tabela Alunos
INSERT INTO Alunos (Nome, CPF, Endereco, Telefone, Email, Data_nascimento, Data_matricula, Valor_total_curso, Valor_ja_pago, Status_pagamento, Tipo_aula) VALUES
('Ana Oliveira', '45612378902', 'Av. das Palmeiras, 789', '(11) 66666-6666', 'ana@email.com', '1994-04-20', '2024-02-15', 1500.00, 700.00, 'Em dia', 'Presencial'),
('Pedro Santos', '98765412308', 'Rua das Árvores, 456', '(11) 55555-5555', 'pedro@email.com', '1993-10-10', '2024-03-01', 1500.00, 800.00, 'Em dia', 'EAD'),
('Juliana Lima', '12378945605', 'Rua dos Passarinhos, 123', '(11) 44444-4444', 'juliana@email.com', '1996-12-05', '2024-03-10', 1500.00, 400.00, 'Atrasado', 'Presencial');

-- Inserções adicionais na tabela Alunos
INSERT INTO Alunos (Nome, CPF, Endereco, Telefone, Email, Data_nascimento, Data_matricula, Valor_total_curso, Valor_ja_pago, Status_pagamento, Tipo_aula) VALUES
('Mariana Silva', '78945612300', 'Rua das Flores, 456', '(11) 33333-3333', 'mariana@email.com', '1995-07-12', '2024-04-01', 1500.00, 1000.00, 'Em dia', 'Presencial'),
('Lucas Oliveira', '15975345612', 'Av. Principal, 789', '(11) 22222-2222', 'lucas@email.com', '1992-09-28', '2024-04-05', 1500.00, 500.00, 'Atrasado', 'EAD'),
('Carla Santos', '65432178900', 'Rua dos Estudantes, 789', '(11) 11111-1111', 'carla@email.com', '1998-03-18', '2024-04-10', 1500.00, 300.00, 'Em dia', 'Presencial'),
('Marcos Lima', '12365478900', 'Rua dos Pássaros, 456', '(11) 99999-9999', 'marcos@email.com', '1991-11-25', '2024-04-15', 1500.00, 1200.00, 'Atrasado', 'EAD'),
('Aline Ferreira', '98765432101', 'Av. dos Girassóis, 123', '(11) 88888-8888', 'aline@email.com', '1994-05-30', '2024-04-20', 1500.00, 700.00, 'Em dia', 'Presencial');

-- Criação da tabela Aulas sem ENUM
CREATE TABLE Aulas (
    ID_aula SERIAL PRIMARY KEY,
    ID_aluno INT,
    Tipo_aula VARCHAR(20) CHECK (Tipo_aula IN ('EAD', 'Presencial')),
    Data_aula DATE,
    Horario_aula TIME,
    Instrutor VARCHAR(100),
    Status_presenca VARCHAR(20) CHECK (Status_presenca IN ('Presente', 'Ausente')),
    Nota INT,
    FOREIGN KEY (ID_aluno) REFERENCES Alunos(ID_aluno)
);

-- Inserção de dados na tabela Aulas
INSERT INTO Aulas (ID_aluno, Tipo_aula, Data_aula, Horario_aula, Instrutor, Status_presenca, Nota) VALUES
(1, 'EAD', '2024-02-01', '10:00:00', 'Ana Rodrigues', 'Presente', 8),
(2, 'Presencial', '2024-02-03', '14:00:00', 'José Santos', 'Ausente', NULL),
(3, 'EAD', '2024-02-05', '09:00:00', 'Mariana Oliveira', 'Presente', 9);

-- Inserções adicionais na tabela Aulas
INSERT INTO Aulas (ID_aluno, Tipo_aula, Data_aula, Horario_aula, Instrutor, Status_presenca, Nota) VALUES
(4, 'Presencial', '2024-03-15', '09:00:00', 'Maria Oliveira', 'Presente', 7),
(5, 'EAD', '2024-03-20', '14:00:00', 'José Ferreira', 'Ausente', NULL),
(6, 'Presencial', '2024-03-25', '10:00:00', 'Carlos Silva', 'Presente', 8);

-- Inserções adicionais na tabela Aulas
INSERT INTO Aulas (ID_aluno, Tipo_aula, Data_aula, Horario_aula, Instrutor, Status_presenca, Nota) VALUES
(7, 'EAD', '2024-04-01', '09:00:00', 'João Oliveira', 'Presente', 8),
(8, 'Presencial', '2024-04-05', '14:00:00', 'Ana Santos', 'Ausente', NULL),
(9, 'EAD', '2024-04-10', '10:00:00', 'Pedro Ferreira', 'Presente', 9),
(10, 'Presencial', '2024-04-15', '09:00:00', 'Mariana Silva', 'Presente', 7),
(11, 'EAD', '2024-04-20', '14:00:00', 'José Lima', 'Ausente', NULL),
(10, 'Presencial', '2024-04-25', '10:00:00', 'Carla Oliveira', 'Presente', 8),
(8, 'EAD', '2024-05-01', '09:00:00', 'Marcos Santos', 'Presente', 8),
(9, 'Presencial', '2024-05-05', '14:00:00', 'Ana Ferreira', 'Ausente', NULL),
(5, 'EAD', '2024-05-10', '10:00:00', 'Pedro Lima', 'Presente', 9),
(10, 'Presencial', '2024-05-15', '09:00:00', 'Mariana Santos', 'Presente', 7),
(6, 'EAD', '2024-05-20', '14:00:00', 'José Oliveira', 'Ausente', NULL),
(7, 'Presencial', '2024-05-25', '10:00:00', 'Carlos Ferreira', 'Presente', 8),
(3, 'EAD', '2024-06-01', '09:00:00', 'João Lima', 'Presente', 8),
(6, 'Presencial', '2024-06-05', '14:00:00', 'Ana Silva', 'Ausente', NULL);

-- Criação da tabela Parcelas
CREATE TABLE Parcelas (
    ID_parcela SERIAL PRIMARY KEY,
    ID_aluno INT,
    Numero_parcela INT,
    Valor_parcela DECIMAL(10, 2),
    Data_vencimento DATE,
    Data_pagamento DATE,
    Status_pagamento VARCHAR(20),
    Multa DECIMAL(10, 2),
    Observacoes VARCHAR(200),
    FOREIGN KEY (ID_aluno) REFERENCES Alunos(ID_aluno)
);


-- Inserção de dados na tabela Parcelas com Data_pagamento aleatória
INSERT INTO Parcelas (ID_aluno, Numero_parcela, Valor_parcela, Data_vencimento, Data_pagamento, Status_pagamento, Multa, Observacoes) 
VALUES
(1, 1, 500.00, '2024-02-01', 
    '2024-02-01'::date + (random() * ('2024-02-29'::date - '2024-02-01'::date))::integer, 
    'Pendente', NULL, NULL),
(1, 2, 500.00, '2024-03-01', 
    '2024-03-01'::date + (random() * ('2024-03-31'::date - '2024-03-01'::date))::integer, 
    'Pendente', NULL, NULL),
(2, 1, 500.00, '2024-02-03', 
    '2024-02-03'::date + (random() * ('2024-02-29'::date - '2024-02-03'::date))::integer, 
    'Pendente', NULL, NULL),
(2, 2, 500.00, '2024-03-03', 
    '2024-03-03'::date + (random() * ('2024-03-31'::date - '2024-03-03'::date))::integer, 
    'Pendente', NULL, NULL),
(3, 1, 500.00, '2024-02-05', 
    '2024-02-05'::date + (random() * ('2024-02-29'::date - '2024-02-05'::date))::integer, 
    'Pendente', NULL, NULL),
(3, 2, 500.00, '2024-03-05', 
    '2024-03-05'::date + (random() * ('2024-03-31'::date - '2024-03-05'::date))::integer, 
    'Pendente', NULL, NULL);

-- Inserções adicionais na tabela Parcelas com Data_pagamento aleatória
INSERT INTO Parcelas (ID_aluno, Numero_parcela, Valor_parcela, Data_vencimento, Data_pagamento, Status_pagamento, Multa, Observacoes) 
VALUES
(4, 1, 500.00, '2024-03-15', 
    '2024-03-15'::date + (random() * ('2024-03-31'::date - '2024-03-15'::date))::integer, 
    'Pendente', NULL, NULL),
(4, 2, 500.00, '2024-04-15', 
    '2024-04-15'::date + (random() * ('2024-04-30'::date - '2024-04-15'::date))::integer, 
    'Pendente', NULL, NULL),
(5, 1, 400.00, '2024-03-20', 
    '2024-03-20'::date + (random() * ('2024-03-31'::date - '2024-03-20'::date))::integer, 
    'Pendente', NULL, NULL),
(5, 2, 400.00, '2024-04-20', 
    '2024-04-20'::date + (random() * ('2024-04-30'::date - '2024-04-20'::date))::integer, 
    'Pendente', NULL, NULL),
(6, 1, 600.00, '2024-03-25', 
    '2024-03-25'::date + (random() * ('2024-03-31'::date - '2024-03-25'::date))::integer, 
    'Pendente', NULL, NULL),
(6, 2, 600.00, '2024-04-25', 
    '2024-04-25'::date + (random() * ('2024-04-30'::date - '2024-04-25'::date))::integer, 
    'Pendente', NULL, NULL);

-- Inserções adicionais na tabela Parcelas com Data_pagamento aleatória
INSERT INTO Parcelas (ID_aluno, Numero_parcela, Valor_parcela, Data_vencimento, Data_pagamento, Status_pagamento, Multa, Observacoes) 
VALUES
(7, 1, 500.00, '2024-04-01', 
    '2024-04-01'::date + (random() * ('2024-04-30'::date - '2024-04-01'::date))::integer, 
    'Pendente', NULL, NULL),
(7, 2, 500.00, '2024-05-01', 
    '2024-05-01'::date + (random() * ('2024-05-31'::date - '2024-05-01'::date))::integer, 
    'Pendente', NULL, NULL),
(8, 1, 400.00, '2024-04-05', 
    '2024-04-05'::date + (random() * ('2024-04-30'::date - '2024-04-05'::date))::integer, 
    'Pendente', NULL, NULL),
(8, 2, 400.00, '2024-05-05', 
    '2024-05-05'::date + (random() * ('2024-05-31'::date - '2024-05-05'::date))::integer, 
    'Pendente', NULL, NULL),
(9, 1, 600.00, '2024-04-10', 
    '2024-04-10'::date + (random() * ('2024-04-30'::date - '2024-04-10'::date))::integer, 
    'Pendente', NULL, NULL),
(9, 2, 600.00, '2024-05-10', 
    '2024-05-10'::date + (random() * ('2024-05-31'::date - '2024-05-10'::date))::integer, 
    'Pendente', NULL, NULL),
(10, 1, 500.00, '2024-04-15', 
    '2024-04-15'::date + (random() * ('2024-04-30'::date - '2024-04-15'::date))::integer, 
    'Pendente', NULL, NULL),
(10, 2, 500.00, '2024-05-15', 
    '2024-05-15'::date + (random() * ('2024-05-31'::date - '2024-05-15'::date))::integer, 
    'Pendente', NULL, NULL),
(11, 1, 400.00, '2024-04-20', 
    '2024-04-20'::date + (random() * ('2024-04-30'::date - '2024-04-20'::date))::integer, 
    'Pendente', NULL, NULL),
(11, 2, 400.00, '2024-05-20', 
    '2024-05-20'::date + (random() * ('2024-05-31'::date - '2024-05-20'::date))::integer, 
    'Pendente', NULL, NULL),
(10, 1, 600.00, '2024-04-25', 
    '2024-04-25'::date + (random() * ('2024-04-30'::date - '2024-04-25'::date))::integer, 
    'Pendente', NULL, NULL),
(10, 2, 600.00, '2024-05-25', 
    '2024-05-25'::date + (random() * ('2024-05-31'::date - '2024-05-25'::date))::integer, 
    'Pendente', NULL, NULL),
(9, 1, 500.00, '2024-05-01', 
    '2024-05-01'::date + (random() * ('2024-05-31'::date - '2024-05-01'::date))::integer, 
    'Pendente', NULL, NULL),
(9, 2, 500.00, '2024-06-01', 
    '2024-06-01'::date + (random() * ('2024-06-30'::date - '2024-06-01'::date))::integer, 
    'Pendente', NULL, NULL),
(8, 1, 400.00, '2024-05-05', 
    '2024-05-05'::date + (random() * ('2024-05-31'::date - '2024-05-05'::date))::integer, 
    'Pendente', NULL, NULL),
(11, 2, 400.00, '2024-06-05', 
    '2024-06-05'::date + (random() * ('2024-06-30'::date - '2024-06-05'::date))::integer, 
    'Pendente', NULL, NULL),
(11, 1, 600.00, '2024-05-10', 
    '2024-05-10'::date + (random() * ('2024-05-31'::date - '2024-05-10'::date))::integer, 
    'Pendente', NULL, NULL),
(1, 2, 600.00, '2024-06-10', 
    '2024-06-10'::date + (random() * ('2024-06-30'::date - '2024-06-10'::date))::integer, 'Pendente', NULL, NULL),
(1, 1, 500.00, '2024-05-15', 
    '2024-05-15'::date + (random() * ('2024-05-31'::date - '2024-05-15'::date))::integer, 
    'Pendente', NULL, NULL),
(2, 2, 500.00, '2024-06-15', 
    '2024-06-15'::date + (random() * ('2024-06-30'::date - '2024-06-15'::date))::integer, 
    'Pendente', NULL, NULL),
(2, 1, 400.00, '2024-05-20', 
    '2024-05-20'::date + (random() * ('2024-05-31'::date - '2024-05-20'::date))::integer, 
    'Pendente', NULL, NULL),
(3, 2, 400.00, '2024-06-20', 
    '2024-06-20'::date + (random() * ('2024-06-30'::date - '2024-06-20'::date))::integer, 
    'Pendente', NULL, NULL),
(4, 1, 600.00, '2024-05-25', 
    '2024-05-25'::date + (random() * ('2024-05-31'::date - '2024-05-25'::date))::integer, 
    'Pendente', NULL, NULL),
(4, 2, 600.00, '2024-06-25', 
    '2024-06-25'::date + (random() * ('2024-06-30'::date - '2024-06-25'::date))::integer, 
    'Pendente', NULL, NULL),
(8, 1, 500.00, '2024-06-01', 
    '2024-06-01'::date + (random() * ('2024-06-30'::date - '2024-06-01'::date))::integer, 
    'Pendente', NULL, NULL),
(5, 2, 500.00, '2024-07-01', 
    '2024-07-01'::date + (random() * ('2024-07-31'::date - '2024-07-01'::date))::integer, 
    'Pendente', NULL, NULL),
(6, 1, 400.00, '2024-06-05', 
    '2024-06-05'::date + (random() * ('2024-06-30'::date - '2024-06-05'::date))::integer, 
    'Pendente', NULL, NULL),
(6, 2, 400.00, '2024-07-05', 
    '2024-07-05'::date + (random() * ('2024-07-31'::date - '2024-07-05'::date))::integer, 
    'Pendente', NULL, NULL);

-- Criação da tabela Contabilidade
CREATE TABLE Contabilidade (
    ID_registro SERIAL PRIMARY KEY,
    ID_aluno INT,
    Data_registro DATE,
    Descricao VARCHAR(100),
    Valor DECIMAL(10, 2),
    Tipo_transacao VARCHAR(10),
    Observacoes VARCHAR(200),
    FOREIGN KEY (ID_aluno) REFERENCES Alunos(ID_aluno)
);

-- Inserção de dados na tabela Contabilidade
INSERT INTO Contabilidade (ID_aluno, Data_registro, Descricao, Valor, Tipo_transacao, Observacoes) VALUES
(1, '2024-01-15', 'Matrícula', 500.00, 'Débito', NULL),
(1, '2024-02-01', 'Parcela 1', 500.00, 'Débito', NULL),
(2, '2024-01-20', 'Matrícula', 500.00, 'Débito', NULL),
(2, '2024-02-03', 'Parcela 1', 500.00, 'Débito', NULL),
(3, '2024-01-25', 'Matrícula', 1500.00, 'Débito', NULL),
(3, '2024-02-05', 'Parcela 1', 500.00, 'Débito', NULL);

-- Inserções adicionais na tabela Contabilidade
INSERT INTO Contabilidade (ID_aluno, Data_registro, Descricao, Valor, Tipo_transacao, Observacoes) VALUES
(4, '2024-04-01', 'Matrícula', 500.00, 'Débito', NULL),
(4, '2024-04-15', 'Parcela 1', 500.00, 'Débito', NULL),
(5, '2024-04-05', 'Matrícula', 400.00, 'Débito', NULL),
(5, '2024-04-20', 'Parcela 1', 400.00, 'Débito', NULL),
(6, '2024-04-10', 'Matrícula', 600.00, 'Débito', NULL),
(6, '2024-04-25', 'Parcela 1', 600.00, 'Débito', NULL),
(7, '2024-05-01', 'Matrícula', 500.00, 'Débito', NULL),
(7, '2024-05-15', 'Parcela 1', 500.00, 'Débito', NULL),
(8, '2024-05-05', 'Matrícula', 400.00, 'Débito', NULL),
(8, '2024-05-20', 'Parcela 1', 400.00, 'Débito', NULL),
(9, '2024-05-10', 'Matrícula', 600.00, 'Débito', NULL),
(9, '2024-05-25', 'Parcela 1', 600.00, 'Débito', NULL),
(10, '2024-06-01', 'Matrícula', 500.00, 'Débito', NULL),
(10, '2024-06-15', 'Parcela 1', 500.00, 'Débito', NULL),
(11, '2024-06-05', 'Matrícula', 400.00, 'Débito', NULL),
(11, '2024-06-20', 'Parcela 1', 400.00, 'Débito', NULL),
(1, '2024-06-10', 'Matrícula', 600.00, 'Débito', NULL),
(3, '2024-06-25', 'Parcela 1', 600.00, 'Débito', NULL),
(7, '2024-07-01', 'Matrícula', 500.00, 'Débito', NULL),
(9, '2024-07-15', 'Parcela 1', 500.00, 'Débito', NULL),
(9, '2024-07-05', 'Matrícula', 400.00, 'Débito', NULL),
(8, '2024-07-20', 'Parcela 1', 400.00, 'Débito', NULL),
(10, '2024-07-10', 'Matrícula', 600.00, 'Débito', NULL),
(11, '2024-07-25', 'Parcela 1', 600.00, 'Débito', NULL);

-- Questão 3
UPDATE Alunos
SET Endereco = 'Nova Rua, 123'
WHERE ID_aluno = 1;

DELETE FROM Aulas
USING Parcelas, Alunos
WHERE Aulas.ID_aluno = Parcelas.ID_aluno
AND Aulas.ID_aluno = Alunos.ID_aluno
AND Alunos.ID_aluno = 2;

UPDATE Aulas
SET Instrutor = 'Maria Santos'
WHERE ID_aula = 1;

DELETE FROM Aulas
WHERE ID_aula = 2;

UPDATE Parcelas
SET Data_vencimento = '2024-04-10'
WHERE ID_parcela = 1;

UPDATE Parcelas
SET Data_pagamento = '2024-04-25'
WHERE ID_parcela = 1;

DELETE FROM Parcelas
WHERE ID_parcela = 2;

UPDATE Contabilidade
SET Valor = 600.00
WHERE ID_registro = 1;

DELETE FROM Contabilidade
WHERE ID_registro = 2;

-- Questão 4
-- Consulta para o lucro no último mês
SELECT 
    SUM(Valor_parcela) AS Lucro
FROM 
    Parcelas
WHERE 
    Data_pagamento >= DATE_TRUNC('month', CURRENT_DATE) - INTERVAL '1 month'
    AND Data_pagamento < DATE_TRUNC('month', CURRENT_DATE);
	
SELECT * FROM Parcelas;

-- Outra forma de realizar o mesmo processo
-- Consulta para o lucro no último mês
SELECT 
    SUM(Valor_parcela) AS Lucro
FROM 
    Parcelas
WHERE 
    Data_pagamento >= DATE_TRUNC('month', CURRENT_DATE - INTERVAL '1 month')
    AND Data_pagamento < DATE_TRUNC('month', CURRENT_DATE);

-- Consulta para alunos que ainda devem
SELECT 
    COUNT(*) AS Alunos_devendo
FROM 
    Parcelas
WHERE 
    Status_pagamento = 'Pendente';

-- Consulta para o valor a receber
SELECT 
    SUM(Valor_parcela) AS Valor_a_receber
FROM 
    Parcelas
WHERE 
    Status_pagamento = 'Pendente';

-- Questão 5
-- Caso 1: INNER JOIN
SELECT Alunos.Nome, Aulas.Data_aula, Aulas.Status_presenca
FROM Alunos
INNER JOIN Aulas ON Alunos.ID_aluno = Aulas.ID_aluno;

-- Caso 2: LEFT JOIN
SELECT Alunos.Nome, Parcelas.Numero_parcela, Parcelas.Status_pagamento
FROM Alunos
LEFT JOIN Parcelas ON Alunos.ID_aluno = Parcelas.ID_aluno;

-- Caso 3: RIGHT JOIN
SELECT Aulas.Data_aula, Contabilidade.Descricao, Contabilidade.Valor
FROM Aulas
RIGHT JOIN Contabilidade ON Aulas.ID_aula = Contabilidade.ID_aluno;