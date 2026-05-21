CREATE DATABASE escola;

-- Conecte-se ao banco "escola" antes de executar os comandos abaixo.

CREATE TABLE alunos (
    id SERIAL PRIMARY KEY,
    nome TEXT NOT NULL,
    sobrenome TEXT NOT NULL,
    data_nascimento DATE,
    turma TEXT NOT NULL,
    ativo BOOLEAN NOT NULL DEFAULT true
);

INSERT INTO alunos (
    nome,
    sobrenome,
    data_nascimento,
    turma,
    ativo
) VALUES (
    'Jorge',
    'Carneiro',
    '1989-08-31',
    'I2D35A',
    true
);
