USE 04017B_NICOLEDESOUZA;

CREATE TABLE Vendas_padaria (
ID_Venda int not null auto_increment primary key,
ID_Item int,
Data_Venda DATE default (curdate()),
foreign key (ID_Item) REFERENCES Produtos (ID_Item));

INSERT INTO Vendas_padaria (ID_Item)
Values
	(1), (2), (3), (4), (5);

SELECT * FROM Vendas_padaria;

CREATE TABLE Produtos (
  ID_Item int NOT NULL AUTO_INCREMENT PRIMARY KEY,
  Item varchar(100) DEFAULT NULL,
  Estoque int DEFAULT NULL,
  Prazo_Validade date DEFAULT NULL
);

INSERT INTO Produtos (Item, Estoque, Prazo_Validade)
VALUES
    ('Pão Frânces', 800, '2026-06-24'),
    ('Carolina', 300, '2026-04-02'),
    ('Broa', 150, '2026-07-16'),
    ('Cookies', 600, '2026-12-03'),
    ('Rabanada', 250, '2026-04-01');

CREATE TABLE Fornecedor (
  ID_Fornecedor int AUTO_INCREMENT PRIMARY KEY,
  Nome varchar(100) DEFAULT NULL,
  CNPJ varchar(18) DEFAULT NULL,
  Nome_Produto varchar(100) DEFAULT NULL,
  Quantidade int DEFAULT NULL
);

INSERT INTO Fornecedor (Nome, CNPJ, Nome_Produto, Quantidade)
VALUES
    ('Itambé', '16.849.231/0002-95', 'Leite', 500),
    ('Granja Viana', '62.870.556/0001-96', 'Ovos', 1752),
    ('Dona Benta', '41.828.849/0001-35', 'Farinha de Trigo', 2300),
    ('Parecis SA', '17.536.615/0001-30', 'Óleo', 4000);
    
    
SELECT * FROM 04017B_NICOLEDESOUZA.Fornecedor;
SELECT * FROM 04017B_NICOLEDESOUZA.Produtos;
    
    