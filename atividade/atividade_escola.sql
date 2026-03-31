CREATE DATABASE escola;
CREATE TABLE pessoa_instrutora(
    codinstrutor INT PRIMARY KEY AUTO_INCREMENT,
    nome VARCHAR (200)NOT NULL,
    endereco VARCHAR(500),
    telefone INT

);

CREATE TABLE disciplina(
    coddisciplina INT PRIMARY KEY AUTO_INCREMENT,
    nome VARCHAR (100) NOT NULL
);

CREATE TABLE pessoa_estudante(
    codestudante INT PRIMARY KEY AUTO_INCREMENT,
    nome VARCHAR (200) NOT NULL,
    endereco VARCHAR (500) NOT NULL,
    telefone INT NOT NULL
);

CREATE TABLE lecionar(
    coddisciplina INT NOT NULL,
    codinstrutor INT NOT NULL,
    PRIMARY KEY (coddisciplina, codinstrutor),
    FOREIGN KEY (coddisciplina) 
        REFERENCES disciplina(codigo),
    FOREIGN KEY (codinstrutor) 
        REFERENCES pessoa_instrutora (codigo)
);

CREATE TABLE cursar (
    coddisciplina INT NOT NULL,
    codestudante INT NOT NULL,
    PRIMARY KEY (coddisciplina, codestudante),
    FOREIGN KEY (coddisciplina) 
        REFERENCES disciplina(codigo),
    FOREIGN KEY (codestudante) 
        REFERENCES pessoa_estudante(codigo)
);

