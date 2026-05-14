
\c banco_escola



CREATE TYPE perfil_usuario AS ENUM ('professor','pedagogo','aluno');

CREATE TABLE usuario (
    id         SERIAL PRIMARY KEY,
    nome       VARCHAR(255) NOT NULL,
    email      VARCHAR(255) UNIQUE NOT NULL,
    senha_hash VARCHAR(255) NOT NULL,
    perfil     perfil_usuario NOT NULL,
    ativo      BOOLEAN DEFAULT true
);

CREATE TABLE turmas (
    id       SERIAL PRIMARY KEY,
    nome     VARCHAR(255) NOT NULL,
    sala     VARCHAR(255) NOT NULL,
    periodos VARCHAR(255) NOT NULL
);

CREATE TABLE uc (
    id       SERIAL PRIMARY KEY,
    nome     VARCHAR(255) NOT NULL,
    turma_id INTEGER REFERENCES turmas(id) ON DELETE CASCADE
);

CREATE TABLE professor_uc (
    uc_id      INTEGER REFERENCES uc(id)      ON DELETE CASCADE,
    usuario_id INTEGER REFERENCES usuario(id) ON DELETE CASCADE,
    PRIMARY KEY (usuario_id, uc_id)
);

CREATE TABLE aluno (
    id         SERIAL PRIMARY KEY,
    nome       VARCHAR(255) NOT NULL,
    turma_id   INTEGER REFERENCES turmas(id)  ON DELETE CASCADE,
    usuario_id INTEGER REFERENCES usuario(id) ON DELETE CASCADE
);

INSERT INTO usuario (nome, email, senha_hash, perfil) VALUES
('Carlos Mendes',  'carlos@escola.com',  'hash123', 'professor'),
('Ana Lima',       'ana@escola.com',     'hash456', 'professor'),
('Beatriz Souza',  'beatriz@escola.com', 'hash789', 'pedagogo'),
('Lucas Oliveira', 'lucas@escola.com',   'hash321', 'aluno'),
('Mariana Costa',  'mariana@escola.com', 'hash654', 'aluno');

INSERT INTO turmas (nome, sala, periodos) VALUES
('Informática 1º Ano', 'Sala 10', 'Matutino'),
('Informática 2º Ano', 'Sala 11', 'Vespertino');

INSERT INTO uc (nome, turma_id) VALUES
('Banco de Dados',  1),
('Programação Web', 1),
('Redes',           2);

INSERT INTO professor_uc (usuario_id, uc_id) VALUES
(1, 1),  
(1, 2),  
(2, 3);

INSERT INTO aluno (nome, turma_id, usuario_id) VALUES
('Lucas Oliveira', 1, 4),
('Mariana Costa',  2, 5);

UPDATE usuario SET nome  = 'Carlos Mendes Silva'   WHERE id = 1;
UPDATE usuario SET email = 'ana.nova@escola.com'   WHERE id = 2;
UPDATE usuario SET ativo = false                   WHERE id = 3;

UPDATE turmas SET sala     = 'Sala 15'        WHERE id = 1;
UPDATE turmas SET periodos = 'Noturno'        WHERE id = 2;


UPDATE uc SET nome     = 'Banco de Dados Avançado' WHERE id = 1;
UPDATE uc SET turma_id = 2                         WHERE id = 2;

UPDATE aluno SET turma_id = 2                    WHERE id = 1;
UPDATE aluno SET nome     = 'Mariana C. Pereira' WHERE id = 2;