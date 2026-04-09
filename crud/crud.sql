CREATE DATABASE db_cadastro;

CREATE TABLE dadosdocliente (
    codigo INT AUTO_INCREMENT PRIMARY KEY,
    nomecompleto VARCHAR (225) NOT NULL,
    nomesocial VARCHAR (225),
    email VARCHAR (200) UNIQUE NOT NULL,
    cpf VARCHAR (20) UNIQUE NOT NULL
);

