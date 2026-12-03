
CREATE DATABASE pratica_11;
USE pratica_11;

CREATE TABLE livro (
    id INT PRIMARY KEY AUTO_INCREMENT,
    titulo VARCHAR(100) NOT NULL,
    isbn CHAR(13) NOT NULL UNIQUE,
    preco DECIMAL(7,2) NOT NULL CHECK (preco > 0)
);

CREATE TABLE autor (
    id INT PRIMARY KEY AUTO_INCREMENT,
    nome VARCHAR(100) NOT NULL,
    nacionalidade VARCHAR(50) NOT NULL
);

CREATE TABLE livro_autor (
    id_livro INT,
    id_autor INT,
    PRIMARY KEY (id_livro, id_autor),
    FOREIGN KEY (id_livro) REFERENCES livro(id),
    FOREIGN KEY (id_autor) REFERENCES autor(id)
);

INSERT INTO autor (nome, nacionalidade) VALUES
('Eiichiro Oda', 'Japonês'),
('Masashi Kishimoto', 'Japonês'),
('Tite Kubo', 'Japonês'),
('Hajime Isayama', 'Japonês'),
('Gege Akutami', 'Japonês'),
('Kentaro Miura', 'Japonês');

INSERT INTO livro (titulo, isbn, preco) VALUES
('One Piece Vol. 1', '9784088725093', 39.90),
('Naruto Vol. 1', '9784088728407', 34.90),
('Bleach Vol. 1', '9784088732134', 36.90),
('Attack on Titan Vol. 1', '9784063842760', 42.90),
('Jujutsu Kaisen Vol. 1', '9784088821715', 39.90),
('Berserk Vol. 1', '9784047250586', 49.90);

INSERT INTO livro_autor (id_livro, id_autor) VALUES
(1, 1),
(1, 2),
(1, 3),
(2, 2),
(2, 1),
(3, 3),
(3, 4),
(4, 4),
(5, 5),
(5, 2),
(6, 6);

SELECT
    livro.titulo,
    autor.nome AS nome_autor
FROM livro
JOIN livro_autor
    ON livro.id = livro_autor.id_livro
JOIN autor
    ON autor.id = livro_autor.id_autor
ORDER BY
    livro.titulo,
    autor.nome;

SELECT
    autor.nome,
    COUNT(livro_autor.id_livro) AS quantidade_livros
FROM autor
LEFT JOIN livro_autor
    ON autor.id = livro_autor.id_autor
GROUP BY
    autor.id,
    autor.nome;

SELECT
    autor.nome,
    COUNT(livro_autor.id_livro) AS quantidade_livros
FROM autor
JOIN livro_autor
    ON autor.id = livro_autor.id_autor
GROUP BY
    autor.id,
    autor.nome
HAVING COUNT(livro_autor.id_livro) >= 2;

SELECT
    titulo,
    preco
FROM livro
WHERE titulo LIKE '%dados%';

CREATE VIEW vw_editora_autores AS
SELECT
    autor.id,
    autor.nome,
    COUNT(livro_autor.id_livro) AS quantidade_livros
FROM autor
LEFT JOIN livro_autor
    ON autor.id = livro_autor.id_autor
GROUP BY
    autor.id,
    autor.nome;

SELECT *
FROM vw_editora_autores
ORDER BY quantidade_livros DESC, nome ASC;

-- Exercício 2 — Escola de idiomas
CREATE TABLE curso (
	id INT PRIMARY KEY AUTO_INCREMENT,
    nome VARCHAR(45),
    carga_horaria INT,
    valor DECIMAL (6, 2)
);

CREATE TABLE aluno (
	id INT PRIMARY KEY AUTO_INCREMENT,
    nome VARCHAR(45) NOT NULL,
    email VARCHAR(70) UNIQUE
);

CREATE TABLE matricula (
	fk_aluno INT,
    fk_curso INT,
    FOREIGN KEY (fk_aluno) REFERENCES aluno(id),
    FOREIGN KEY (fk_curso) REFERENCES curso(id),
    dt_inscricao DATETIME DEFAULT CURRENT_TIMESTAMP,
    nota_final DECIMAL (3,2) ### X,XX
);

INSERT INTO curso (nome, carga_horaria, valor) VALUES
('Inglês', 120, 450.00),
('Espanhol', 100, 380.00),
('Francês', 120, 500.00),
('Japonês', 150, 550.00);

INSERT INTO aluno (nome, email) VALUES
('Davi Souza', 'davi@gmail.com'),
('Lucas Oliveira', 'lucas@gmail.com'),
('Mariana Costa', 'mariana@gmail.com'),
('Rafael Santos', 'rafael@gmail.com'),
('Beatriz Lima', 'beatriz@gmail.com'),
('Gabriel Alves', 'gabriel@gmail.com');

INSERT INTO matricula (fk_aluno, fk_curso, nota_final) VALUES
(1, 1, 8.50),
(1, 2, 7.80),
(2, 1, 9.00),
(2, 3, NULL),
(3, 2, 8.20),
(4, 1, NULL),
(4, 3, 7.50),
(5, 2, 9.30);

-- c) Consulte o nome do aluno, o nome do curso e a nota final de cada matrícula. 
-- Acrescente uma coluna com o texto Aluno: nome — Curso: nome, utilizando CONCAT.
SELECT 
CONCAT('Aluno: ', a.nome, ' - Curso: ', c.nome) AS INFO,
m.nota_final
FROM matricula AS m
JOIN aluno a
ON a.id = m.fk_aluno
JOIN curso c
ON c.id = m.fk_curso;

-- d) Apresente, por curso, a quantidade de alunos matriculados, 
-- a quantidade de notas finais informadas e a média dessas notas. Inclua os cursos sem matrículas.
SELECT 
c.nome,
COUNT(m.fk_aluno) AS quantidade_alunos,
COUNT(m.nota_final) AS quantidade_notas,
ROUND(AVG(m.nota_final), 2) AS media
FROM matricula AS m
JOIN curso c
ON c.id = m.fk_curso
GROUP BY c.id, c.nome;

-- e) Exiba somente os cursos com pelo menos três alunos matriculados e média das notas finais igual ou superior a 7.
SELECT 
c.nome
FROM matricula m
JOIN curso c 
ON c.id = m.fk_curso
GROUP BY c.id, c.nome
HAVING COUNT(m.fk_aluno) >= 3 AND AVG(nota_final) >= 7;

--  Classifique cada matrícula como:
-- Em andamento, quando a nota final não estiver informada;
-- Aprovado, quando a nota final for igual ou superior a 6;
-- Reprovado, nos demais casos.

SELECT 
CASE
	WHEN m.nota_final = NULL THEN 'Em andamento'
    WHEN m.nota_final >= 6 THEN 'Aprovado'
    ELSE 'Reprovado'
END AS matricula
FROM matricula m;

-- g) Crie a VIEW vw_idiomas_desempenho, contendo o identificador, o nome do curso, 
-- a quantidade de matriculados e a média das notas finais.
CREATE VIEW vw_idiomas_desempenho AS
SELECT c.id,
c.nome,
COUNT(m.fk_aluno) AS quantidade_matricula,
AVG(m.nota_final) AS nota_final
FROM matricula m
JOIN curso c
ON c.id = m.fk_curso
GROUP BY c.id, c.nome;


SELECT * FROM vw_idiomas_desempenho
WHERE nota_final IS NOT NULL
ORDER BY nota_final DESC;

-- Exercício 3 — Compras para uma cafeteria
CREATE TABLE fornecedor (
	id INT PRIMARY KEY AUTO_INCREMENT,
    razao_social VARCHAR(45) NOT NULL,
    cnpj CHAR(14) UNIQUE NOT NULL
);

CREATE TABLE produto (
	id INT PRIMARY KEY AUTO_INCREMENT,
    nome VARCHAR(45) NOT NULL,
    categoria VARCHAR(45) NOT NULL
);

CREATE TABLE entrega (
	fk_produto INT,
    fk_fornecedor INT,
    FOREIGN KEY (fk_produto) REFERENCES produto(id),
    FOREIGN KEY (fk_fornecedor) REFERENCES fornecedor(id),
    preco DECIMAL(6,2) NOT NULL,
    prazo_entrega INT NOT NULL
);

INSERT INTO fornecedor (razao_social, cnpj) VALUES
('Cafe Brasil Distribuidora', '12345678000101'),
('Doce Aroma Comercial', '23456789000102'),
('Graos Premium LTDA', '34567890000103'),
('Mercado Central Fornecimentos', '45678901000104');

INSERT INTO produto (nome, categoria) VALUES
('Cafe Arabica', 'Bebidas'),
('Leite Integral', 'Laticinios'),
('Chocolate em Po', 'Confeitaria'),
('Acucar Refinado', 'Confeitaria'),
('Canela em Po', 'Temperos'),
('Cha Verde', 'Bebidas');

INSERT INTO entrega (fk_produto, fk_fornecedor, preco, prazo_entrega) VALUES
(1, 1, 32.90, 2),
(1, 3, 29.50, 5),
(1, 4, 35.00, 1),

(2, 2, 6.50, 1),
(2, 4, 7.20, 3),

(3, 2, 18.90, 2),
(3, 3, 17.50, 4),

(4, 1, 5.90, 3),
(4, 4, 6.20, 1),

(5, 3, 4.50, 2),
(5, 4, 5.00, 1),

(6, 1, 12.90, 2),
(6, 2, 14.00, 1);

-- c) Consulte o nome do produto, sua categoria, a razão social do fornecedor,
--  o preço de compra e o prazo de entrega. Ordene por produto e, em seguida, pelo menor preço
SELECT p.nome,
p.categoria,
f.razao_social,
e.preco,
e.prazo_entrega
FROM entrega e
JOIN produto p
ON p.id = e.fk_produto
JOIN fornecedor f
ON f.id = e.fk_fornecedor
ORDER BY p.nome, e.preco ASC;

-- d) Apresente, para cada produto, o menor preço, o maior preço e o preço médio entre seus fornecedores.
SELECT
p.nome,
MIN(e.preco) AS menor_preco,
MAX(e.preco) AS maior_preco
FROM entrega e
JOIN produto p
ON p.id = e.fk_produto
GROUP BY p.id, p.nome;

-- e) Exiba os produtos oferecidos por pelo menos dois fornecedores e cuja diferença entre o maior e o menor preço seja superior a R$ 10.
SELECT 
p.nome
FROM entrega e
JOIN produto p
ON p.id = e.fk_produto
GROUP BY p.id, p.nome
HAVING COUNT(e.fk_fornecedor) >= 2
AND MAX(e.preco) - MIN(e.preco) > 10;

-- f) Apresente, por fornecedor, a quantidade de produtos oferecidos e a quantidade de categorias distintas atendidas.
SELECT 
f.razao_social,
COUNT(e.fk_produto) AS qtd_produto,
COUNT(DISTINCT p.categoria) AS qtd_categorias_distintas
FROM entrega e
JOIN fornecedor f
ON f.id = e.fk_fornecedor
JOIN produto p
ON p.id = e.fk_produto
GROUP BY f.id, f.razao_social;

-- Exercício 4 — Filmes em plataformas digitais
CREATE TABLE genero (
id INT PRIMARY KEY AUTO_INCREMENT,
categoria VARCHAR(45) NOT NULL
);

CREATE TABLE filme (
	id INT PRIMARY KEY AUTO_INCREMENT,
    titulo VARCHAR(45) NOT NULL,
    duracao_minutos INT,
    fk_categoria INT,
    FOREIGN KEY (fk_categoria) REFERENCES genero(id)
);

CREATE TABLE plataforma (
	id INT PRIMARY KEY AUTO_INCREMENT,
    nome VARCHAR(45) NOT NULL
);

CREATE TABLE oferta (
    fk_filme INT,
    fk_plataforma INT,
    FOREIGN KEY (fk_filme) REFERENCES filme(id),
    FOREIGN KEY (fk_plataforma) REFERENCES plataforma(id),
    preco DECIMAL(6,2),
    disponibilidada TINYINT DEFAULT 1,
    UNIQUE (fk_filme, fk_plataforma)
);

INSERT INTO genero (categoria) VALUES
('Ação'),
('Ficção Científica'),
('Drama'),
('Terror');

INSERT INTO plataforma (nome) VALUES
('Netflix'),
('Amazon Prime Video'),
('Max'),
('Disney+');

INSERT INTO filme (titulo, duracao_minutos, fk_categoria) VALUES
('Interestelar', 169, 2),
('Batman', 176, 1),
('Titanic', 195, 3),
('Invocação do Mal', 112, 4),
('Vingadores Ultimato', 181, 1),
('Matrix', 136, 2),
('Oppenheimer', 180, 3),
('Corra!', 104, 4);

INSERT INTO oferta (fk_filme, fk_plataforma, preco, disponibilidada) VALUES
(1, 1, 14.90, 1),
(1, 2, 12.90, 1),
(1, 3, 16.90, 0),

(2, 1, 9.90, 1),
(2, 3, 11.90, 1),

(3, 2, 14.90, 1),
(3, 4, 12.90, 0),

(4, 1, 8.90, 1),
(4, 3, 10.90, 1),

(5, 3, 15.90, 1),
(5, 4, 13.90, 1),

(6, 1, 12.90, 1),
(6, 2, 10.90, 1),
(6, 3, 14.90, 0),

(7, 2, 16.90, 1),
(7, 3, 18.90, 1),

(8, 1, 9.90, 1),
(8, 2, 11.90, 0);

-- c) Consulte os filmes com ofertas disponíveis, apresentando título, gênero, plataforma e preço de aluguel.
SELECT
f.titulo,
g.categoria AS genero,
p.nome AS plataforma,
o.preco
FROM oferta o
JOIN filme f
ON f.id = o.fk_filme
JOIN genero g
ON g.id = f.fk_categoria
JOIN plataforma p
ON p.id = o.fk_plataforma
WHERE o.disponibilidada = 1;

-- d) Apresente, por filme, a quantidade de plataformas com oferta disponível e os preços mínimo, máximo e médio dessas ofertas.
SELECT
f.titulo,
COUNT(o.fk_plataforma) AS quantidade_plataformas,
MIN(o.preco) AS menor_preco,
MAX(o.preco) AS maior_preco,
AVG(o.preco) AS preco_medio
FROM filme f
JOIN oferta o
ON f.id = o.fk_filme
WHERE o.disponibilidada = 1
GROUP BY f.id, f.titulo;

-- e) Exiba somente os filmes disponíveis em pelo menos três plataformas e cujo menor preço de aluguel seja inferior a R$ 15.
-- Econômico, quando a média for inferior a R$ 10;
-- Intermediário, quando a média for de R$ 10 até R$ 20;
-- Premium, quando a média for superior a R$ 20.

SELECT
f.titulo,
AVG(o.preco) AS preco_medio,
    CASE
        WHEN AVG(o.preco) < 10 THEN 'Econômico'
        WHEN AVG(o.preco) <= 20 THEN 'Intermediário'
        ELSE 'Premium'
    END AS classificacao
FROM filme f
JOIN oferta o
ON f.id = o.fk_filme
WHERE o.disponibilidada = 1
GROUP BY f.id, f.titulo;

-- Exercício 5 — Projetos de voluntariado
CREATE TABLE area (
    id INT PRIMARY KEY AUTO_INCREMENT,
    nome VARCHAR(45) NOT NULL UNIQUE
);

CREATE TABLE projeto (
    id INT PRIMARY KEY AUTO_INCREMENT,
    nome VARCHAR(60) NOT NULL,
    fk_area INT NOT NULL,
    FOREIGN KEY (fk_area) REFERENCES area(id)
);

CREATE TABLE voluntario (
    id INT PRIMARY KEY AUTO_INCREMENT,
    nome VARCHAR(60) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE
);

CREATE TABLE atuacao (
    id INT PRIMARY KEY AUTO_INCREMENT,
    fk_voluntario INT NOT NULL,
    fk_projeto INT NOT NULL,
    data_atuacao DATE NOT NULL,
    horas DECIMAL(4,2) NOT NULL CHECK (horas > 0 AND horas <= 24),
    FOREIGN KEY (fk_voluntario) REFERENCES voluntario(id),
    FOREIGN KEY (fk_projeto) REFERENCES projeto(id),
    UNIQUE (fk_voluntario, fk_projeto, data_atuacao)
);

INSERT INTO area (nome) VALUES
('Educação'),
('Meio Ambiente'),
('Assistência Social');

INSERT INTO projeto (nome, fk_area) VALUES
('Reforço Escolar', 1),
('Plantio de Árvores', 2),
('Distribuição de Alimentos', 3),
('Reciclagem Comunitária', 2);

INSERT INTO voluntario (nome, email) VALUES
('Davi Souza', 'davi@gmail.com'),
('Lucas Oliveira', 'lucas@gmail.com'),
('Mariana Costa', 'mariana@gmail.com'),
('Rafael Santos', 'rafael@gmail.com'),
('Beatriz Lima', 'beatriz@gmail.com'),
('Gabriel Alves', 'gabriel@gmail.com');

INSERT INTO atuacao (fk_voluntario, fk_projeto, data_atuacao, horas) VALUES
(1, 1, '2025-03-10', 5),
(2, 1, '2025-03-10', 4),
(3, 1, '2025-03-15', 6),
(4, 1, '2025-04-05', 3),
(1, 1, '2026-02-10', 8),
(2, 1, '2026-02-10', 5),
(1, 2, '2025-05-20', 4),
(3, 2, '2025-05-20', 5),
(4, 2, '2025-06-01', 7),
(5, 2, '2025-06-01', 3),
(2, 2, '2026-03-12', 8),
(3, 2, '2026-03-12', 6),
(2, 3, '2025-07-10', 6),
(4, 3, '2025-07-10', 5),
(5, 3, '2025-08-15', 4),
(1, 3, '2026-04-20', 7),
(4, 3, '2026-04-20', 8),
(5, 3, '2026-05-05', 6);

-- c) Consulte as atuações, apresentando voluntário, projeto, área, data e horas realizadas. Acrescente uma descrição com o nome do voluntário e o projeto, em uma única coluna.
SELECT
v.nome AS voluntario,
p.nome AS projeto,
a.nome AS area,
at.data_atuacao,
at.horas,
CONCAT(v.nome, ' atuou no projeto ', p.nome) AS descricao
FROM atuacao at
JOIN voluntario v
ON v.id = at.fk_voluntario
JOIN projeto p
ON p.id = at.fk_projeto
JOIN area a
ON a.id = p.fk_area;
    
-- d) Apresente todos os projetos com a quantidade de voluntários distintos e o total de horas realizadas. Projetos sem atuações devem apresentar zero nessas duas informações.
SELECT
p.nome AS projeto,
COUNT(DISTINCT at.fk_voluntario) AS quantidade_voluntarios,
COALESCE(SUM(at.horas), 0) AS total_horas
FROM projeto p
LEFT JOIN atuacao at
ON p.id = at.fk_projeto
GROUP BY p.id, p.nome;

-- e) Considerando somente atuações de quatro horas ou mais, apresente por área o total de horas e a quantidade de voluntários distintos. Exiba apenas as áreas com pelo menos três voluntários distintos e total superior a 30 horas.
SELECT
a.nome AS area,
SUM(at.horas) AS total_horas,
COUNT(DISTINCT at.fk_voluntario) AS quantidade_voluntarios
FROM area a
JOIN projeto p
ON a.id = p.fk_area
JOIN atuacao at
ON p.id = at.fk_projeto
WHERE at.horas >= 4
GROUP BY a.id, a.nome
HAVING COUNT(DISTINCT at.fk_voluntario) >= 3
AND SUM(at.horas) > 30;

-- Crie a VIEW vw_voluntariado_anual, contendo, por projeto e ano:

-- Identificador e nome do projeto;
-- Ano da atuação;
-- Quantidade de voluntários distintos;
-- Quantidade de registros de atuação;
-- Total de horas realizadas.
CREATE VIEW vw_voluntariado_anual AS
SELECT
p.id AS id_projeto,
p.nome AS projeto,
YEAR(at.data_atuacao) AS ano_atuacao,
COUNT(DISTINCT at.fk_voluntario) AS quantidade_voluntarios,
COUNT(at.id) AS quantidade_atuacoes,
SUM(at.horas) AS total_horas
FROM projeto p
JOIN atuacao at
ON p.id = at.fk_projeto
GROUP BY
p.id,
p.nome,
ano_atuacao;
    
    -- g) Consulte a VIEW, apresentando somente os resultados de um dos anos cadastrados que tenham pelo menos três voluntários distintos e total de horas igual ou superior a 40.
SELECT *
FROM vw_voluntariado_anual
WHERE ano_atuacao = 2025
AND quantidade_voluntarios >= 3
AND total_horas >= 40;

-- h) Ainda utilizando a VIEW, apresente o projeto, o ano, o total de horas e uma classificação:

-- Participação intensa, para totais iguais ou superiores a 80 horas;
-- Participação moderada, para totais de 40 até menos de 80 horas;
-- Participação inicial, para totais inferiores a 40 horas.
SELECT
projeto,
ano_atuacao,
total_horas,
    CASE
        WHEN total_horas >= 80 THEN 'Participação intensa'
        WHEN total_horas >= 40 THEN 'Participação moderada'
        ELSE 'Participação inicial'
    END AS classificacao
FROM vw_voluntariado_anual;

-- i) Em uma consulta diretamente às tabelas, apresente o total de horas por projeto, considerando apenas atuações de quatro horas ou mais. Exiba somente projetos cujo total dessas horas seja superior a 20. 
SELECT
p.nome AS projeto,
SUM(at.horas) AS total_horas
FROM projeto p
JOIN atuacao at
ON p.id = at.fk_projeto
WHERE at.horas >= 4
GROUP BY p.id, p.nome
HAVING SUM(at.horas) > 20;

-- j) Em um comentário no script, explique por que mover o filtro de horas individuais do WHERE para uma condição sobre a soma no HAVING mudaria o significado da consulta anterior.

-- O WHERE filtra as atuações antes do GROUP BY, pegando apenas as que possuem 4 horas ou mais.
-- Já o HAVING filtraria o resultado da soma das horas do projeto, e não as atuações individualmente.
-- Dessa forma, atuações com menos de 4 horas também entrariam na soma, podendo alterar o resultado.
