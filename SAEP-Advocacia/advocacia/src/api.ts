import type { Express, NextFunction, Request, Response } from 'express';
import { Pool } from 'pg';

const pool = new Pool({
  connectionString: process.env['DATABASE_URL'],
  host: process.env['PGHOST'] || 'localhost',
  port: Number(process.env['PGPORT'] || 5432),
  database: process.env['PGDATABASE'] || 'saep_agendamento_db',
  user: process.env['PGUSER'] || 'postgres',
  password: process.env['PGPASSWORD'] || 'postgres',
  ssl: process.env['DATABASE_SSL'] === 'true' ? { rejectUnauthorized: false } : undefined,
  max: 5,
  idleTimeoutMillis: 10_000,
  connectionTimeoutMillis: 3_000,
});

const authToken = process.env['AUTH_TOKEN'] || 'saep-beltramo-2026';

type ApiError = Error & { status?: number; code?: string };

function requireAuth(req: Request, res: Response, next: NextFunction): void {
  if (req.headers.authorization !== `Bearer ${authToken}`) {
    res.status(401).json({ message: 'Sessão inválida. Entre novamente.' });
    return;
  }
  next();
}

function validId(value: string | string[] | number | undefined): number | null {
  if (Array.isArray(value) || value === undefined) return null;
  const id = Number(value);
  return Number.isInteger(id) && id > 0 ? id : null;
}

function validateClient(body: Record<string, unknown>): string | null {
  if (typeof body['nome'] !== 'string' || body['nome'].trim().length < 3) {
    return 'O nome deve possuir ao menos 3 caracteres.';
  }
  if (typeof body['documento'] !== 'string' || body['documento'].trim().length < 5) {
    return 'Informe um documento válido.';
  }
  if (
    body['email'] &&
    (typeof body['email'] !== 'string' || !/^[^\s@]+@[^\s@]+\.[^\s@]+$/.test(body['email']))
  ) {
    return 'Informe um e-mail válido.';
  }
  return null;
}

function validateAppointment(body: Record<string, unknown>): string | null {
  if (!validId(body['clienteId'] as number)) return 'Selecione um cliente válido.';
  if (!validId(body['consultorId'] as number)) return 'Selecione um consultor válido.';
  if (typeof body['data'] !== 'string' || !/^\d{4}-\d{2}-\d{2}$/.test(body['data'])) {
    return 'Informe uma data válida.';
  }
  if (typeof body['hora'] !== 'string' || !/^([01]\d|2[0-3]):[0-5]\d$/.test(body['hora'])) {
    return 'Informe um horário válido.';
  }
  return null;
}

const appointmentSelect = `
  SELECT
    a.id,
    a.cliente_id AS "clienteId",
    c.nome AS "clienteNome",
    a.consultor_id AS "consultorId",
    co.nome AS "consultorNome",
    co.especialidade,
    to_char(a.data, 'YYYY-MM-DD') AS data,
    to_char(a.hora, 'HH24:MI') AS hora,
    COALESCE(a.observacoes, '') AS observacoes
  FROM agendamentos a
  JOIN clientes c ON c.id = a.cliente_id
  JOIN consultores co ON co.id = a.consultor_id
`;

async function getAppointment(id: number) {
  const result = await pool.query(`${appointmentSelect} WHERE a.id = $1`, [id]);
  return result.rows[0];
}

export function registerApi(app: Express): void {
  app.get('/api/health', async (_req, res) => {
    await pool.query('SELECT 1');
    res.json({ status: 'ok', database: 'connected' });
  });

  app.post('/api/auth/login', async (req, res) => {
    const { email, senha } = req.body as { email?: string; senha?: string };
    if (!email || !senha) {
      res.status(400).json({ message: 'Informe o e-mail e a senha.' });
      return;
    }

    const result = await pool.query(
      `SELECT id, nome, email
       FROM usuarios
       WHERE lower(email) = lower($1)
         AND ativo = true
         AND senha_hash = crypt($2, senha_hash)`,
      [email.trim(), senha],
    );
    if (!result.rowCount) {
      res.status(401).json({ message: 'E-mail ou senha incorretos.' });
      return;
    }
    res.json({ token: authToken, usuario: result.rows[0] });
  });

  app.get('/api/clientes', requireAuth, async (req, res) => {
    const search = typeof req.query['busca'] === 'string' ? req.query['busca'] : '';
    const result = await pool.query(
      `SELECT id, nome, documento, COALESCE(email, '') AS email,
              COALESCE(telefone, '') AS telefone
       FROM clientes
       WHERE $1 = '' OR nome ILIKE '%' || $1 || '%' OR documento ILIKE '%' || $1 || '%'
       ORDER BY nome`,
      [search.trim()],
    );
    res.json(result.rows);
  });

  app.post('/api/clientes', requireAuth, async (req, res) => {
    const body = req.body as Record<string, unknown>;
    const validationError = validateClient(body);
    if (validationError) {
      res.status(400).json({ message: validationError });
      return;
    }
    const result = await pool.query(
      `INSERT INTO clientes (nome, documento, email, telefone)
       VALUES ($1, $2, NULLIF($3, ''), NULLIF($4, ''))
       RETURNING id, nome, documento, COALESCE(email, '') AS email,
                 COALESCE(telefone, '') AS telefone`,
      [
        (body['nome'] as string).trim(),
        (body['documento'] as string).trim(),
        String(body['email'] || '').trim(),
        String(body['telefone'] || '').trim(),
      ],
    );
    res.status(201).json(result.rows[0]);
  });

  app.put('/api/clientes/:id', requireAuth, async (req, res) => {
    const id = validId(req.params['id']);
    const body = req.body as Record<string, unknown>;
    const validationError = validateClient(body);
    if (!id || validationError) {
      res.status(400).json({ message: validationError || 'Cliente inválido.' });
      return;
    }
    const result = await pool.query(
      `UPDATE clientes
       SET nome = $1, documento = $2, email = NULLIF($3, ''),
           telefone = NULLIF($4, ''), atualizado_em = now()
       WHERE id = $5
       RETURNING id, nome, documento, COALESCE(email, '') AS email,
                 COALESCE(telefone, '') AS telefone`,
      [
        (body['nome'] as string).trim(),
        (body['documento'] as string).trim(),
        String(body['email'] || '').trim(),
        String(body['telefone'] || '').trim(),
        id,
      ],
    );
    if (!result.rowCount) {
      res.status(404).json({ message: 'Cliente não encontrado.' });
      return;
    }
    res.json(result.rows[0]);
  });

  app.delete('/api/clientes/:id', requireAuth, async (req, res) => {
    const id = validId(req.params['id']);
    if (!id) {
      res.status(400).json({ message: 'Cliente inválido.' });
      return;
    }
    const result = await pool.query('DELETE FROM clientes WHERE id = $1', [id]);
    if (!result.rowCount) {
      res.status(404).json({ message: 'Cliente não encontrado.' });
      return;
    }
    res.status(204).send();
  });

  app.get('/api/consultores', requireAuth, async (_req, res) => {
    const result = await pool.query(
      `SELECT id, nome, especialidade
       FROM consultores WHERE ativo = true
       ORDER BY especialidade, nome`,
    );
    res.json(result.rows);
  });

  app.get('/api/agendamentos', requireAuth, async (_req, res) => {
    const result = await pool.query(`${appointmentSelect} ORDER BY a.data, a.hora, co.nome`);
    res.json(result.rows);
  });

  app.post('/api/agendamentos', requireAuth, async (req, res) => {
    const body = req.body as Record<string, unknown>;
    const validationError = validateAppointment(body);
    if (validationError) {
      res.status(400).json({ message: validationError });
      return;
    }
    const result = await pool.query(
      `INSERT INTO agendamentos
         (cliente_id, consultor_id, data, hora, observacoes)
       VALUES ($1, $2, $3, $4, NULLIF($5, ''))
       RETURNING id`,
      [
        Number(body['clienteId']),
        Number(body['consultorId']),
        body['data'],
        body['hora'],
        String(body['observacoes'] || '').trim(),
      ],
    );
    res.status(201).json(await getAppointment(result.rows[0].id));
  });

  app.put('/api/agendamentos/:id', requireAuth, async (req, res) => {
    const id = validId(req.params['id']);
    const body = req.body as Record<string, unknown>;
    const validationError = validateAppointment(body);
    if (!id || validationError) {
      res.status(400).json({ message: validationError || 'Agendamento inválido.' });
      return;
    }
    const result = await pool.query(
      `UPDATE agendamentos
       SET cliente_id = $1, consultor_id = $2, data = $3, hora = $4,
           observacoes = NULLIF($5, ''), atualizado_em = now()
       WHERE id = $6 RETURNING id`,
      [
        Number(body['clienteId']),
        Number(body['consultorId']),
        body['data'],
        body['hora'],
        String(body['observacoes'] || '').trim(),
        id,
      ],
    );
    if (!result.rowCount) {
      res.status(404).json({ message: 'Agendamento não encontrado.' });
      return;
    }
    res.json(await getAppointment(id));
  });

  app.delete('/api/agendamentos/:id', requireAuth, async (req, res) => {
    const id = validId(req.params['id']);
    if (!id) {
      res.status(400).json({ message: 'Agendamento inválido.' });
      return;
    }
    const result = await pool.query('DELETE FROM agendamentos WHERE id = $1', [id]);
    if (!result.rowCount) {
      res.status(404).json({ message: 'Agendamento não encontrado.' });
      return;
    }
    res.status(204).send();
  });

  app.use('/api', (error: ApiError, _req: Request, res: Response, _next: NextFunction) => {
    if (error.code === '23505') {
      const message = error.message.includes('agendamentos_consultor_data_hora_key')
        ? 'Este consultor já possui um agendamento nesta data e horário.'
        : 'Já existe um cadastro com estes dados.';
      res.status(409).json({ message });
      return;
    }
    if (error.code === '23503') {
      res.status(409).json({
        message: 'O registro está vinculado a outro cadastro e não pode ser excluído.',
      });
      return;
    }
    console.error('API error:', error);
    res.status(error.status || 500).json({
      message:
        error.code?.startsWith('28') || error.code === '3D000'
          ? 'Não foi possível conectar ao banco. Confira a configuração do PostgreSQL.'
          : 'Erro interno ao processar a solicitação.',
    });
  });
}
