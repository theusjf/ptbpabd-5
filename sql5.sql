-- questão 1

CREATE TABLE pessoa (
    ID int PRIMARY KEY,
    nome VARCHAR(20),
    sobrenome VARCHAR(30),
    idade int,
    CHECK (idade >= 0)
); 

-- questão 2 

ALTER TABLE pessoa
ADD UNIQUE (ID, nome, sobrenome);

-- questão 3 

ALTER TABLE pessoa
ALTER column idade int NOT NULL;

-- questão 4 

CREATE TABLE endereco (
    ID int PRIMARY KEY,
    rua VARCHAR(100)
);

ALTER TABLE pessoa
ADD endereco_id int;

ALTER TABLE pessoa
ADD CONSTRAINT fk_pessoa_endereco FOREIGN KEY (endereco_id) REFERENCES endereco(ID);



-- teste
INSERT INTO endereco (ID, rua) 
VALUES (1, 'Rua Canario');

INSERT INTO pessoa (ID, nome, sobrenome, idade, endereco_id) 
VALUES (1, 'Matheus', 'Francisco', 21, 1);

select * from pessoa 

INSERT INTO pessoa (ID, nome, sobrenome, idade, endereco_id) 
VALUES (2, 'Pedro', 'Silva', -1, 1);

INSERT INTO pessoa (ID, nome, sobrenome, idade, endereco_id) 
VALUES (2, 'Pedro', 'Silva', null, 1);

