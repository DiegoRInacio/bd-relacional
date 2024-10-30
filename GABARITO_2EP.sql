-- Criando a tabela livros
CREATE TABLE livros (
    id_livro SERIAL PRIMARY KEY,
    titulo VARCHAR(255) NOT NULL,
    autor VARCHAR(255) NOT NULL,
    ano_publicacao INT NOT NULL
);

-- Criando a tabela emprestimos
CREATE TABLE emprestimos (
    id_emprestimo SERIAL PRIMARY KEY,
    id_livro INT NOT NULL,
    data_emprestimo DATE NOT NULL,
    data_devolucao DATE,
    nome_usuario VARCHAR(255) NOT NULL,
    FOREIGN KEY (id_livro) REFERENCES livros(id_livro)
);

-- Criando a tabela usuarios
CREATE TABLE usuarios (
    id_usuario SERIAL PRIMARY KEY,
    id_emprest INT NOT NULL,
    nome VARCHAR(255) NOT NULL,
    email VARCHAR(255) NOT NULL,
    telefone VARCHAR(20),
    FOREIGN KEY (id_emprest) REFERENCES emprestimos(id_emprestimo)
);

-- Inserindo registros na tabela livros
INSERT INTO livros (titulo, autor, ano_publicacao) VALUES
('Livro A', 'Autor A', 2000),
('Livro B', 'Autor B', 2005),
('Livro C', 'Autor C', 2010),
('Livro D', 'Autor D', 2015),
('Livro E', 'Autor E', 2020);

-- Inserindo registros na tabela emprestimos
INSERT INTO emprestimos (id_livro, data_emprestimo, data_devolucao, nome_usuario) VALUES
(1, '2023-01-01', '2023-01-10', 'Usuario 1'),
(2, '2023-02-01', '2023-02-10', 'Usuario 2'),
(3, '2023-03-01', '2023-03-10', 'Usuario 3'),
(4, '2023-04-01', '2023-04-10', 'Usuario 4'),
(5, '2023-05-01', '2023-05-10', 'Usuario 5');

-- Inserindo registros na tabela usuarios
INSERT INTO usuarios (id_emprest, nome, email, telefone) VALUES
(1, 'Usuario 1', 'usuario1@example.com', '123456789'),
(2, 'Usuario 2', 'usuario2@example.com', '987654321'),
(3, 'Usuario 3', 'usuario3@example.com', '456789123'),
(4, 'Usuario 4', 'usuario4@example.com', '789123456'),
(5, 'Usuario 5', 'usuario5@example.com', '321654987');

-- Atualizando registros na tabela livros
UPDATE livros SET 
    titulo = 'Livro A Atualizado',
    autor = 'Autor A Atualizado',
    ano_publicacao = 2001
WHERE id_livro = 1;

UPDATE livros SET 
    titulo = 'Livro B Atualizado',
    autor = 'Autor B Atualizado',
    ano_publicacao = 2006
WHERE id_livro = 2;

UPDATE livros SET 
    titulo = 'Livro C Atualizado',
    autor = 'Autor C Atualizado',
    ano_publicacao = 2011
WHERE id_livro = 3;

-- Atualizando registros na tabela emprestimos
UPDATE emprestimos SET 
    data_emprestimo = '2023-01-05',
    data_devolucao = '2023-01-15',
    nome_usuario = 'Usuario 1 Atualizado'
WHERE id_emprestimo = 1;

UPDATE emprestimos SET 
    data_emprestimo = '2023-02-05',
    data_devolucao = '2023-02-15',
    nome_usuario = 'Usuario 2 Atualizado'
WHERE id_emprestimo = 2;

UPDATE emprestimos SET 
    data_emprestimo = '2023-03-05',
    data_devolucao = '2023-03-15',
    nome_usuario = 'Usuario 3 Atualizado'
WHERE id_emprestimo = 3;

-- Atualizando registros na tabela usuarios
UPDATE usuarios SET 
    nome = 'Usuario 1 Atualizado',
    email = 'usuario1atualizado@example.com',
    telefone = '123123123'
WHERE id_usuario = 1;

UPDATE usuarios SET 
    nome = 'Usuario 2 Atualizado',
    email = 'usuario2atualizado@example.com',
    telefone = '987987987'
WHERE id_usuario = 2;

UPDATE usuarios SET 
    nome = 'Usuario 3 Atualizado',
    email = 'usuario3atualizado@example.com',
    telefone = '456456456'
WHERE id_usuario = 3;

-- Primeiro, deletando os registros nas tabelas que dependem de livros
DELETE FROM usuarios WHERE id_usuario = 5;
DELETE FROM emprestimos WHERE id_emprestimo = 5;

-- Agora, deletando o registro na tabela livros
DELETE FROM livros WHERE id_livro = 5;

-- Realizando uma operação de leitura com JOIN
SELECT 
    livros.id_livro,
    livros.titulo,
    livros.autor,
    livros.ano_publicacao,
    emprestimos.id_emprestimo,
    emprestimos.data_emprestimo,
    emprestimos.data_devolucao,
    emprestimos.nome_usuario,
    usuarios.id_usuario,
    usuarios.nome,
    usuarios.email,
    usuarios.telefone
FROM 
    livros
INNER JOIN 
    emprestimos ON livros.id_livro = emprestimos.id_livro
INNER JOIN 
    usuarios ON emprestimos.id_emprestimo = usuarios.id_emprest;