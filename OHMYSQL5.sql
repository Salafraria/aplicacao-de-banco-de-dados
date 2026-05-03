CREATE TABLE `Papelaria_Fornecedor` (
  `ID_Fornecedor` int NOT NULL AUTO_INCREMENT,
  `Nome` varchar(100) DEFAULT NULL,
  `Contato` varchar(100) DEFAULT NULL,
  PRIMARY KEY (`ID_Fornecedor`)
);

CREATE TABLE `Papelaria_Produto` (
  `ID_Produto` int NOT NULL AUTO_INCREMENT,
  `Nome` varchar(100) NOT NULL,
  `Estoque` int NOT NULL DEFAULT '0',
  PRIMARY KEY (`ID_Produto`)
);

CREATE TABLE `Papelaria_Vendas` (
  `ID_Vendas` int NOT NULL AUTO_INCREMENT,
  `Nome_Produto` varchar(100) NOT NULL,
  `ID_Produto` int DEFAULT NULL,
  `QT_Vendas` int NOT NULL,
  PRIMARY KEY (`ID_Vendas`),
  KEY `ID_Produto` (`ID_Produto`),
  CONSTRAINT `Papelaria_Vendas_ibfk_1` FOREIGN KEY (`ID_Produto`) REFERENCES `Papelaria_Produto` (`ID_Produto`)
);

INSERT INTO Papelaria_Fornecedor (Nome, Contato)
VALUES 
	('Faber Castell', '999-6216'),
    ('BIC', '999-4878'),
    ('Pilot', '999-1546'),
    ('Tilibra', '999-5989');
    
INSERT INTO Papelaria_Produto (Nome, Estoque)
VALUES
    ('Lápis', 100),
    ('Caneta Esferográfica', 100),
    ('Borracha', 180),
    ('Caderno 90 flhs', 200);
    
INSERT INTO Papelaria_Vendas (Nome_Produto, ID_Produto, QT_Vendas)
VALUES
    ('Lápis', 1, 20),
    ('Caneta Esferográfica', 2, 30),
    ('Borracha', 3, 25),
    ('Caderno 90 flhs', 4, 10);
    
Select * from Papelaria_Fornecedor;
SELECT * FROM Papelaria_Produto;
SELECT * FROM Papelaria_Vendas;