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
    
-- PRÁTICA 7
-- Exercicio 1: ➕ Adicionar coluna de validade do produto
ALTER TABLE ProdutosPadaria ADD COLUMN validade DATE DEFAULT NULL;

-- Exercicio 2: ✏️ Aumentar o tamanho do nome do produto
ALTER TABLE ProdutosPadaria MODIFY COLUMN nome_produto VARCHAR(150) NOT NULL;

-- Exercicio 3: ❌ Remover a coluna de validade
ALTER TABLE ProdutosPadaria DROP COLUMN validade;

-- Exercicio 4: ➕ Adicionar uma coluna para categoria (ex: "Pães", "Bolos", etc.)
ALTER TABLE ProdutosPadaria ADD COLUMN categoria VARCHAR(100) DEFAULT NULL;

-- Exercicio 5: ✏️ Alterar o tipo da coluna Preco para aumentar precisão
ALTER TABLE ProdutosPadaria MODIFY COLUMN preco DECIMAL(10,3) NOT NULL;

-- Exercicio 6: 🗑️ Excluir completamente a tabela Produtos
DROP TABLE ProdutosPadaria;
