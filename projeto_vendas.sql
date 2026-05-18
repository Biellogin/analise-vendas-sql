-- 1. CRIANDO A TABELA DE VENDAS
CREATE TABLE Vendas (
    ID_Venda INT,
    Produto VARCHAR(50),
    Categoria VARCHAR(50),
    Preco DECIMAL(10,2),
    Data_Venda DATE
);

-- 2. INSERINDO OS DADOS DA LOJA
INSERT INTO Vendas VALUES (1, 'Notebook', 'Informatica', 3500.00, '2023-01-10');
INSERT INTO Vendas VALUES (2, 'Mouse Wireless', 'Acessorios', 120.00, '2023-01-12');
INSERT INTO Vendas VALUES (3, 'Monitor 24pol', 'Informatica', 900.00, '2023-01-15');
INSERT INTO Vendas VALUES (4, 'Teclado Mecanico', 'Acessorios', 250.00, '2023-01-20');
INSERT INTO Vendas VALUES (5, 'Smartphone', 'Celulares', 2100.00, '2023-01-25');

-- 3. FAZENDO A ANÁLISE DE FATURAMENTO
SELECT 
    Categoria, 
    SUM(Preco) AS Faturamento_Total
FROM Vendas
GROUP BY Categoria
ORDER BY Faturamento_Total DESC;