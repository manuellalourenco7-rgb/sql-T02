CREATE DATABASE sistemadefarmacia;

--Criando uma tabela no banco de dados
CREATE TABLE farmacia(
    cnpj CHAR (14) PRIMARY KEY,
    nomefarmacia VARCHAR (255) NOT NULL,
    telefone INT,
    rua VARCHAR (255) NOT NULL,
    numero VARCHAR (20) NOT NULL,
    complemento VARCHAR (100),
    bairro VARCHAR (100) NOT NULL,
    cidade VARCHAR (100) NOT NULL,
    estado CHAR (2) NOT NULL,
    cep BIGINT NOT NULL
);

--Criando nova tabela
CREATE TABLE farmaceutico (
    rg INT PRIMARY KEY,
    nomefarmaceutico VARCHAR (255) NOT NULL,
    cnpj_farmacia CHAR (14),
    FOREIGN KEY (cnpj_farmacia)
       REFERENCES farmacia(cnpj)
);

CREATE TABLE produto(
    codproduto INT PRIMARY KEY,
    quantproduto INT NOT NULL,
    valorproduto DECIMAL (10,2) NOT NULL,
    cnpj_farmacia CHAR (14),
    FOREIGN KEY (cnpj_farmacia)
        REFERENCES farmacia (cnpj)
);

--Inserir dados na primeira tabela
INSERT INTO farmacia(
    cnpj,
    nomefarmacia,
    telefone,
    rua,
    numero,
    complemento,
    bairro,
    cidade,
    estado,
    cep
)
VALUES (
    '12345678000199',
    'Farmácia Saúde Total',
    1133224455,
    'Rua das Flores',
    '123',
    'Próximo ao mercado',
    'Centro',
    'São Paulo',
    'SP',
    '01001000'
);

--Inserindo vários dados ao mesmo tempo
INSERT INTO farmacia(
    cnpj,
    nomefarmacia,
    telefone,
    rua,
    numero,
    complemento,
    bairro,
    cidade,
    estado,
    cep
)
VALUES (
    '11111111000111',
    'Farmácia Popular',
    11999990001,
    'Av. Brasil',
    '1000',
    NULL,
    'Jardins',
    'São Paulo',
    'SP',
    '01452000'
),
(
    '22222222000122',
    'Drogaria Vida',
    11888887777,
    'Rua Central',
    '45',
    'Sala 2',
    'Centro',
    'Campinas',
    'SP',
    '13010000'
),
(
    '33333333000133',
    'Farmácia Bem Estar',
    11777776666,
    'Rua Saúde',
    '789',
    NULL,
    'Vila Nova',
    'Santos',
    'SP',
    '11015000'
);

--Inserindo dado da tabela farmaceutico (FK foi referenciada)
INSERT INTO farmaceutico(
    rg,
    nomefarmaceutico,
    cnpj_farmacia
)
VALUES(
    12345678,
    'João Carlos da Silva',
    '11111111000111'
);

--Inserindo dados na tabela de produtos
INSERT INTO produto(
    quantproduto,
    valorproduto,
    cnpj_farmacia
)
VALUES(
    50,
    19.90,
    '11111111000111'
);


--Alterando um dado específico de uma coluna
UPDATE farmacia
SET telefone = 11987654321
WHERE cnpj = '12345678000199'; 

--Alterar telefone para big int, assim ele aceita números com 9
ALTER TABLE farmacia
MODIFY telefone BIGINT NOT NULL;

--Deletar um dado da tabelo (tente sempre apagar pela PK)
DELETE FROM farmacia
WHERE cnpj = '12345678000199';

--Deletar a tabela do banco de dados
DROP TABLE farmacia;

--Deletar o banco de dados
DROP DATABASE sistemadefarmacia;

--Alterar coluna data
ALTER TABLE farmacia
MODIFY cep CHAR (8) NOT NULL;

--Alterando outra coluna
ALTER TABLE produto
MODIFY codproduto INT AUTO_INCREMENT;