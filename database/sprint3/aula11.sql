CREATE DATABASE sprint3;
USE sprint3;

CREATE TABLE cliente(
id INT PRIMARY KEY AUTO_INCREMENT,
nome VARCHAR(45)
);

CREATE TABLE produto(
id INT PRIMARY KEY AUTO_INCREMENT,
nome VARCHAR(45),
preco DECIMAL(10,2)
);

CREATE TABLE pedido(
fk_cliente INT,
fk_produto INT,
data_hora DATETIME DEFAULT CURRENT_TIMESTAMP,

FOREIGN KEY (fk_cliente) REFERENCES cliente(id),
FOREIGN KEY (fk_produto) REFERENCES produto(id),

PRIMARY KEY (fk_cliente, fk_produto, data_hora)
);

INSERT INTO cliente (nome) VALUES
('Ana Silva'),
('Carlos Souza'),
('Maria Oliveira'),
('João Santos'),
('Fernanda Lima'),
('Pedro Costa'),
('Juliana Almeida'),
('Rafael Rocha'),
('Vincenzo O\'Conquistador');

SELECT * FROM cliente;

INSERT INTO produto (nome, preco) VALUES
('Pão Francês', 0.75),
('Café Expresso', 5.50),
('Coxinha', 6.00),
('Pão de Queijo', 4.50),
('Suco Natural', 8.00),
('Bolo de Chocolate', 7.50),
('Empada', 5.00),
('Croissant', 6.50),
('Açaí', 12.00),
('Misto Quente', 9.00);

SELECT * FROM produto;

INSERT INTO pedido (fk_cliente, fk_produto, data_hora) VALUES
(1,1,'2024-03-10 07:15:00'),
(1,1,'2024-03-10 07:18:00'),
(1,2,'2024-03-10 07:20:00'),
(2,3,'2024-03-12 08:05:00'),
(2,3,'2024-03-12 08:10:00'),
(2,5,'2024-03-12 08:30:00'),
(3,4,'2024-03-15 09:00:00'),
(3,4,'2024-03-15 09:12:00'),
(3,6,'2024-03-15 09:30:00'),
(4,10,'2024-03-18 18:10:00'),
(4,2,'2024-03-18 18:20:00'),
(4,2,'2024-03-20 18:45:00'),
(5,9,'2024-03-20 15:15:00'),
(5,8,'2024-03-20 15:30:00'),
(5,8,'2024-03-20 15:40:00'),
(6,7,'2024-03-22 10:00:00'),
(6,7,'2024-03-22 10:05:00'),
(6,7,'2024-03-22 10:15:00'),
(6,2,'2024-03-22 10:25:00'),
(7,1,'2024-04-01 06:50:00'),
(7,1,'2024-04-01 07:00:00'),
(7,1,'2024-04-01 07:10:00'),
(7,1,'2024-04-01 07:20:00'),
(7,1,'2024-04-01 07:30:00'),
(8,9,'2024-04-05 16:00:00'),
(8,10,'2024-04-05 16:20:00'),
(9,6,'2024-04-08 14:10:00'),
(9,5,'2024-04-08 14:25:00'),
(1,3,'2024-04-10 11:00:00'),
(1,3,'2024-04-10 11:15:00'),
(2,1,'2024-04-12 08:00:00'),
(2,1,'2024-04-12 08:10:00');

-- Subquery no Select
SELECT nome,
	(SELECT AVG(preco)
		FROM produto) med_total
 FROM produto;
 
 -- Subquery no WHERE
 SELECT *
 FROM produto
 WHERE preco > (SELECT AVG(preco) FROM produto);
 
 -- Subquery no Select com GROUPBY
SELECT nome,
(SELECT AVG(preco) FROM produto
GROUP BY nome) med_total
 FROM produto;
 
 -- SUBQUERY no HAVING
SELECT nome,
AVG(preco)
FROM produto
GROUP BY nome
HAVING AVG(preco) > 
(SELECT AVG(preco) FROM produto);
 
 -- SUBQUERY no FROM 
 SELECT * FROM
 (SELECT AVG(preco) as media FROM produto) MEDIA;
 
