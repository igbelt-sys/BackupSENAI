# Beltramo — Agenda Jurídica

Sistema full stack de agendamento para escritório de advocacia e consultoria, desenvolvido para o tema **17** da avaliação prática SAEP. O frontend foi construído em Angular e a API REST em Node.js/Express, com persistência PostgreSQL.

O sistema oferece login administrativo, CRUD de clientes, busca por nome/documento, CRUD e histórico de agendamentos e seleção dinâmica dos consultores cadastrados no banco. A regra central impede dois compromissos para o mesmo consultor na mesma data e hora, tanto na API quanto por restrição `UNIQUE` no PostgreSQL.

## Execução

Pré-requisitos: Node.js 20+, npm e PostgreSQL 14+ com o comando `psql` disponível.

1. Instale as dependências:

   ```bash
   npm install
   ```

2. Crie e popule o banco:

   ```bash
   npm run db:init
   ```

3. Se as credenciais locais forem diferentes dos valores padrão, configure o ambiente. Exemplo no PowerShell:

   ```powershell
   $env:PGHOST="localhost"
   $env:PGPORT="5432"
   $env:PGDATABASE="saep_agendamento_db"
   $env:PGUSER="postgres"
   $env:PGPASSWORD="sua_senha"
   ```

4. Compile e inicie o sistema completo (Angular SSR + API):

   ```bash
   npm start
   ```

5. Acesse `http://localhost:4000` e utilize:

   - E-mail: `admin@beltramo.com.br`
   - Senha: `admin123`

O `npm start` sobe o frontend e a API juntos na porta 4000; `ng serve` isoladamente não fornece as rotas `/api`. As configurações padrão da API são `localhost:5432`, banco `saep_agendamento_db`, usuário `postgres` e senha `postgres`. Também é possível informar `DATABASE_URL`. Para produção, altere `AUTH_TOKEN`, a senha inicial e as credenciais do banco.

## API REST

| Método       | Rota                    | Finalidade                      |
| ------------ | ----------------------- | ------------------------------- |
| `GET`        | `/api/health`           | Verificar conexão com o banco   |
| `POST`       | `/api/auth/login`       | Autenticar administrador        |
| `GET/POST`   | `/api/clientes`         | Listar e cadastrar clientes     |
| `PUT/DELETE` | `/api/clientes/:id`     | Editar e excluir cliente        |
| `GET`        | `/api/consultores`      | Listar recursos disponíveis     |
| `GET/POST`   | `/api/agendamentos`     | Listar e cadastrar agendamentos |
| `PUT/DELETE` | `/api/agendamentos/:id` | Editar e excluir agendamento    |

Após o login, as rotas operacionais exigem o cabeçalho `Authorization: Bearer <token>`.

## Entregas e documentação

- [Requisitos funcionais](documentacao/requisitos.md)
- [Diagrama entidade-relacionamento](documentacao/der.png)
- [Script de criação e população do banco](database/init.sql)
- [Casos de teste](documentacao/testes.md)
- [Requisitos de infraestrutura](documentacao/infra.md)

O modelo relcional usaa `clientes 1:N agendamentos` e `consultores 1:N agendamentos`. A combinação `consultor_id + data + hora` é única, eliminando _double-booking_ mesmo quando duas solicitações chegam simultaneamente.
