use 04017B_NICOLEDESOUZA;

CREATE TABLE ProdutosPadaria (
  id_produto int NOT NULL AUTO_INCREMENT,
  nome_produto varchar(100) DEFAULT NULL,
  preco decimal(10,2) DEFAULT NULL,
  data_cadastro date DEFAULT NULL,
  PRIMARY KEY (id_produto)
);

ALTER TABLE ProdutosPadaria ADD COLUMN estoque int;

update ProdutosPadaria
SET estoque = 222
WHERE id_produto = 6;


INSERT INTO ProdutosPadaria (nome_produto, preco, data_cadastro)
VALUES
    ('Pão Francês', 0.85, '2026-04-20'),
    ('Bolo de Chocolate', 25.90, '2026-04-18'),
    ('Coxinha', 6.50, '2026-04-19'),
    ('Sonho', 7.25, '2026-04-21'),
    ('Pão de Queijo', 1.50, '2026-04-22'),
    ('Croissant', 8.75, '2026-04-20');
    

-- PRÁTICA 5
-- 	Exercicio 1
SELECT * FROM ProdutosPadaria WHERE preco> 5.00;

-- Exercicio 2
SELECT * FROM ProdutosPadaria WHERE nome_produto LIKE '%Bolo%';

-- Exercicio 3
SELECT * FROM ProdutosPadaria WHERE estoque < 20;

-- 	Exercicio 4
SELECT * FROM ProdutosPadaria WHERE preco between 3.00 and 10.00;

-- Exercicio 5
SELECT * FROM ProdutosPadaria WHERE nome_produto LIKE 'Pão%';

-- Exercicio 6
SELECT * FROM ProdutosPadaria WHERE nome_produto LIKE '%Croissant%' and estoque > 30;

-- PRÁTICA 6
-- Exercicio 1: Mostrar Nome dos produtos em MAIÚSCULAS
SELECT UPPER(nome_produto) AS Nome_Maiúscula, preco AS Preço, estoque AS Estoque FROM ProdutosPadaria;

-- Exercicio 2: Mostrar Nome dos produtos em minúsculas
SELECT LOWER(nome_produto) AS Nome_Minúscula, preco AS Preço, estoque AS Estoque FROM ProdutosPadaria;

-- Exercicio 3: Mostrar Quantidade de letras no nome do produto
SELECT nome_produto AS Produto, LENGTH(nome_produto) AS Qtd_letra, preco AS Preço, estoque AS Estoque FROM ProdutosPadaria;

-- Exercicio 4: Mostrar as Três primeiras letras do nome do produto
SELECT nome_produto AS Produto, LEFT(nome_produto, 3) AS Primeira_letras, preco AS Preço, estoque AS Estoque FROM ProdutosPadaria;

-- Exercicio 5: Mostrar Preço arredondado para o inteiro mais próximo
SELECT nome_produto AS Produto, ROUND(preco, 0) AS Preço_arredondado, estoque AS Estoque FROM ProdutosPadaria;

-- Exercicio 6: Exibir data atual junto com os produtos
SELECT nome_produto AS Produto, CURDATE() AS Data_atual, CURTIME() AS Hora_atual FROM ProdutosPadaria;

