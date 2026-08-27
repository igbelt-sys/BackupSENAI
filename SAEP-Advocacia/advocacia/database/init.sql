-- Execute com: psql -U postgres -f database/init.sql
-- O comando \gexec e \connect são recursos do cliente psql.
\set ON_ERROR_STOP on

SELECT 'CREATE DATABASE saep_agendamento_db'
WHERE NOT EXISTS (
  SELECT FROM pg_database WHERE datname = 'saep_agendamento_db'
)\gexec

\connect saep_agendamento_db

CREATE EXTENSION IF NOT EXISTS pgcrypto;

CREATE TABLE IF NOT EXISTS usuarios (
  id BIGSERIAL PRIMARY KEY,
  nome VARCHAR(120) NOT NULL,
  email VARCHAR(160) NOT NULL UNIQUE,
  senha_hash TEXT NOT NULL,
  ativo BOOLEAN NOT NULL DEFAULT TRUE,
  criado_em TIMESTAMPTZ NOT NULL DEFAULT now()
);

CREATE TABLE IF NOT EXISTS clientes (
  id BIGSERIAL PRIMARY KEY,
  nome VARCHAR(150) NOT NULL,
  documento VARCHAR(30) NOT NULL UNIQUE,
  email VARCHAR(160),
  telefone VARCHAR(30),
  criado_em TIMESTAMPTZ NOT NULL DEFAULT now(),
  atualizado_em TIMESTAMPTZ NOT NULL DEFAULT now()
);

CREATE TABLE IF NOT EXISTS consultores (
  id BIGSERIAL PRIMARY KEY,
  nome VARCHAR(150) NOT NULL,
  especialidade VARCHAR(80) NOT NULL,
  ativo BOOLEAN NOT NULL DEFAULT TRUE,
  criado_em TIMESTAMPTZ NOT NULL DEFAULT now(),
  CONSTRAINT consultores_nome_especialidade_key UNIQUE (nome, especialidade)
);

CREATE TABLE IF NOT EXISTS agendamentos (
  id BIGSERIAL PRIMARY KEY,
  cliente_id BIGINT NOT NULL REFERENCES clientes(id) ON DELETE RESTRICT,
  consultor_id BIGINT NOT NULL REFERENCES consultores(id) ON DELETE RESTRICT,
  data DATE NOT NULL,
  hora TIME(0) NOT NULL,
  observacoes VARCHAR(500),
  criado_em TIMESTAMPTZ NOT NULL DEFAULT now(),
  atualizado_em TIMESTAMPTZ NOT NULL DEFAULT now(),
  CONSTRAINT agendamentos_consultor_data_hora_key
    UNIQUE (consultor_id, data, hora)
);

INSERT INTO usuarios (nome, email, senha_hash)
VALUES (
  'Administrador',
  'admin@beltramo.com.br',
  crypt('admin123', gen_salt('bf'))
)
ON CONFLICT (email) DO UPDATE
SET nome = EXCLUDED.nome, ativo = TRUE;

INSERT INTO consultores (nome, especialidade) VALUES
  ('Carlos Mendes', 'Trabalhista'),
  ('Ana Beatriz Costa', 'Trabalhista'),
  ('Fernanda Lima', 'Familiar'),
  ('Rafael Nogueira', 'Tributária'),
  ('Marina Oliveira', 'Imposto de Renda')
ON CONFLICT (nome, especialidade) DO UPDATE SET ativo = TRUE;

INSERT INTO clientes (nome, documento, email, telefone) VALUES
  ('João Silva', '123.456.789-00', 'joao.silva@email.com', '(41) 99911-2233'),
  ('Maria Souza', '987.654.321-00', 'maria.souza@email.com', '(41) 99822-3344'),
  ('Ricardo Almeida', '456.789.123-00', 'ricardo@email.com', '(41) 99733-4455'),
  ('Camila Rocha', '789.123.456-00', 'camila@email.com', '(41) 99644-5566')
ON CONFLICT (documento) DO UPDATE SET
  nome = EXCLUDED.nome,
  email = EXCLUDED.email,
  telefone = EXCLUDED.telefone,
  atualizado_em = now();

INSERT INTO agendamentos (cliente_id, consultor_id, data, hora, observacoes)
SELECT c.id, co.id, v.data, v.hora, v.observacoes
FROM (
  VALUES
    ('123.456.789-00', 'Carlos Mendes', 'Trabalhista', DATE '2026-08-27', TIME '14:00', 'Consulta trabalhista'),
    ('987.654.321-00', 'Fernanda Lima', 'Familiar', DATE '2026-08-27', TIME '14:00', 'Direito de família'),
    ('456.789.123-00', 'Rafael Nogueira', 'Tributária', DATE '2026-08-28', TIME '09:30', 'Planejamento tributário'),
    ('789.123.456-00', 'Marina Oliveira', 'Imposto de Renda', DATE '2026-08-28', TIME '11:00', 'Declaração anual')
) AS v(documento, consultor, especialidade, data, hora, observacoes)
JOIN clientes c ON c.documento = v.documento
JOIN consultores co
  ON co.nome = v.consultor AND co.especialidade = v.especialidade
ON CONFLICT (consultor_id, data, hora) DO NOTHING;

CREATE INDEX IF NOT EXISTS clientes_nome_idx ON clientes (nome);
CREATE INDEX IF NOT EXISTS agendamentos_data_idx ON agendamentos (data, hora);
