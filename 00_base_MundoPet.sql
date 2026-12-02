-- =====================================================================
-- SCRIPT BASE - Avaliação Prática de SQL (MySQL 8 / Workbench)
-- Execute este script UMA vez, inteiro, antes de começar a avaliação.
-- Faça commit deste arquivo no repositório sem alterá-lo.
-- =====================================================================

DROP DATABASE IF EXISTS MundoPet;
CREATE DATABASE MundoPet CHARACTER SET utf8mb4;
USE MundoPet;

CREATE TABLE Clientes (
    Codigo         INT AUTO_INCREMENT PRIMARY KEY,
    Nome           VARCHAR(100) NOT NULL,
    Cidade         VARCHAR(60),
    UF             CHAR(2),
    Email          VARCHAR(100),
    DataNascimento DATE
);

CREATE TABLE Produtos (
    Codigo     INT AUTO_INCREMENT PRIMARY KEY,
    Descricao  VARCHAR(150) NOT NULL,
    ValorVenda DECIMAL(9,2) NOT NULL,
    Ativo      TINYINT(1) NOT NULL DEFAULT 1
);

CREATE TABLE Vendas (
    Codigo     INT AUTO_INCREMENT PRIMARY KEY,
    Cliente    INT NOT NULL,
    Produto    INT NOT NULL,
    DataVenda  DATE,
    Quantidade INT,
    ValorVenda DECIMAL(18,2), -- valor unitário efetivamente praticado
    CONSTRAINT fkVendasClientes FOREIGN KEY (Cliente) REFERENCES Clientes (Codigo),
    CONSTRAINT fkVendasProdutos FOREIGN KEY (Produto) REFERENCES Produtos (Codigo)
);

INSERT INTO Clientes (Nome, Cidade, UF, Email, DataNascimento) VALUES
('Ana Ribeiro',       'São José dos Campos', 'SP', 'ana.ribeiro@email.com',    '1988-04-17'),
('Bruno Carvalho',    'Taubaté',             'SP', 'bruno@email.com',          '1991-09-03'),
('Caio Martins',      'Jacareí',             'SP', 'caio.martins@email.com',   '1986-12-21'),
('Carla Souza',       'São Paulo',           'SP', 'carla.souza@email.com',   '1990-02-10'),
('Daniela Costa',     'Caçapava',            'SP', 'daniela@email.com',       '1984-07-29'),
('Eduardo Lima',      'Belo Horizonte',      'MG', 'eduardo@email.com',       '1989-11-05'),
('Fernanda Alves',    'São José dos Campos', 'SP', 'fernanda@email.com',     '1992-01-12'),
('Gustavo Nunes',     'Rio de Janeiro',      'RJ', 'gustavo@email.com',       '1987-06-08'),
('Helena Barros',     'Jacareí',             'SP', 'helena@email.com',        '1995-03-14'),
('Igor Freitas',      'São Paulo',           'SP', 'igor@email.com',          '1985-10-30'),
('Juliana Melo',      'Manaus',              'AM', NULL,                       '1993-05-22'),
('Kevin Rocha',       'Taubaté',             'SP', 'kevin@email.com',         '1982-08-19');

INSERT INTO Produtos (Descricao, ValorVenda, Ativo) VALUES
('SHAMPOO NEUTRO PARA CÃES 500 ML',                  32.90, 1),
('RAÇÃO PREMIUM PARA CÃES ADULTOS 10 KG',           189.90, 1),
('RAÇÃO ÚMIDA PARA GATOS 85 G',                       8.50, 1),
('COLEIRA AJUSTÁVEL REFLETIVA',                      45.00, 1),
('GUIA REFORÇADA 1,5 M',                             59.90, 1),
('SHAMPOO PARA FILHOTES 300 ML',                     27.50, 0),
('AREIA HIGIÊNICA PARA GATOS 4 KG',                  24.90, 1),
('TAPETE HIGIÊNICO COM 7 UNIDADES',                  39.90, 1),
('BOLA DE BORRACHA PARA CÃES',                       19.90, 1),
('ARRANHADOR DE PAPELÃO PARA GATOS',                 74.90, 1),
('SUPLEMENTO VITAMÍNICO PET 60 G',                   52.00, 1);

INSERT INTO Vendas (Cliente, Produto, DataVenda, Quantidade, ValorVenda) VALUES
(1,  2,  '2024-02-12', 1, 179.90),
(1,  9,  '2025-03-18', 2,  18.00),
(2,  6,  '2024-04-03', 1,  25.00), -- venda histórica de produto hoje inativo
(2,  3,  '2024-11-10', 6,   8.00),
(2,  2,  '2025-02-14', 1, 189.90),
(3,  7,  '2025-06-10', 2,  23.00),
(3, 10,  '2025-06-10', 1,  69.90),
(4,  4,  '2024-12-21', 1,  42.00),
(4,  5,  '2025-07-01', 2,  55.00),
(5,  3,  '2025-08-15', 8,   7.90),
(5,  9,  '2025-09-02', 5,  17.90),
(6,  1,  '2026-01-23', 2,  30.00),
(6,  8,  '2026-02-05', 3,  37.90),
(7, 10,  '2026-03-18', 2,  72.00),
(8,  9,  '2026-04-02', 4,  19.90),
(9,  2,  '2026-05-20', 1, 175.00),
(9,  7,  '2026-05-20', 2,  24.90),
(10, 1,  '2026-06-11', 1,  32.90),
(10, 9,  '2026-07-09', 3,  18.50),
(10,10,  '2026-08-30', 1,  74.90),
(1, 10,  '2026-09-14', 2,  69.90),
(3,  2,  '2026-10-05', 1, 189.90);
