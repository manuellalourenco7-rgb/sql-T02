CREATE DATABASE atividade_escola;
CREATE TABLE pessoa_instrutora(
    codinstrutor INT PRIMARY KEY AUTO_INCREMENT,
    nomeinstrutor VARCHAR (200)NOT NULL,
    endereco VARCHAR(500),
    telefone VARCHAR (20)

);

CREATE TABLE disciplina(
    coddisciplina INT PRIMARY KEY AUTO_INCREMENT,
    nome VARCHAR (100) NOT NULL
);

CREATE TABLE pessoa_estudante(
    codestudante INT PRIMARY KEY AUTO_INCREMENT,
    nome VARCHAR (200) NOT NULL,
    endereco VARCHAR (500) NOT NULL,
    telefone VARCHAR(20)
);

CREATE TABLE lecionar(
    codinstrutor INT NOT NULL,
    coddisciplina INT NOT NULL,
    PRIMARY KEY (codinstrutor, coddisciplina),
    CONSTRAINT fk_lecionar_instrutor
        FOREIGN KEY (codigoinstrutor) 
            REFERENCES pessoa_instrutora (codigo),
    CONSTRAINT fk_lecionar_disciplina        
        FOREIGN KEY (codigodisciplina) 
            REFERENCES disciplina(codigo)
) ENGINE=InnoDB;

CREATE TABLE cursar (
    codestudante INT NOT NULL,
    coddisciplina INT NOT NULL,
    PRIMARY KEY (codestudante, coddisciplina),
    CONSTRAINT fk_cursar_estudante
        FOREIGN KEY (codigoestudante) 
            REFERENCES pessoa_estudante(codigo),
    CONSTRAINT fk_cursar_disciplina       
        FOREIGN KEY (codigodisciplina) 
            REFERENCES disciplina(codigo)
) ENGINE=InnoDB;

