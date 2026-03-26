DROP TABLE IF EXISTS Livros;
DROP TABLE IF EXISTS Autores;

-- 1. Criação das Tabelas
CREATE TABLE Autores (
    id_autor SERIAL PRIMARY KEY,
    nome VARCHAR(100) NOT NULL
);

CREATE TABLE Livros (
    id SERIAL PRIMARY KEY,
    titulo VARCHAR(200) NOT NULL,
    isbn VARCHAR(20),
    ano_publicacao INT,
    autor_id BIGINT UNSIGNED,
    CONSTRAINT fk_autor FOREIGN KEY (autor_id) REFERENCES Autores(id_autor)
);

-- 2. INSERÇÃO DE DADOS VÁLIDOS (Primeiro os que funcionam)
INSERT INTO Autores (nome) VALUES ('Stephen King');

-- O autor acima será o ID 1
INSERT INTO Livros (titulo, isbn, ano_publicacao, autor_id) 
VALUES ('O Iluminado', '978-85', 1977, 1),
       ('Billy Summers', '978-65', 2021, 1);

-- 3. ÁLGEBRA RELACIONAL (Projeção e Seleção)
SELECT titulo FROM Livros;
SELECT * FROM Livros WHERE ano_publicacao > 2020;

-- 4. TESTE DE ERRO (Deixe por último para não travar o resto)
-- Esta linha vai gerar o erro 1452 que você precisa pro print
INSERT INTO Livros (titulo, isbn, ano_publicacao, autor_id) 
VALUES ('Livro Inexistente', '000-000', 2026, 999);