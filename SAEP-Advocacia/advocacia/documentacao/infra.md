# Requisitos de infraestrutura

| Item                | Requisito                                                                                                                     |
| ------------------- | ----------------------------------------------------------------------------------------------------------------------------- |
| Frontend            | Angular 21.2, TypeScript 5.9 e navegador moderno                                                                              |
| Backend             | Node.js 20 ou superior, Express 5                                                                                             |
| SGBD                | PostgreSQL 14 ou superior com extensão `pgcrypto`                                                                             |
| Dependências        | npm 10 ou superior                                                                                                            |
| Sistema operacional | Windows 10/11, Linux ou macOS                                                                                                 |
| Porta padrão        | HTTP 4000 e PostgreSQL 5432                                                                                                   |
| Memória recomendada | 2 GB livres                                                                                                                   |
| Variáveis           | `PGHOST`, `PGPORT`, `PGDATABASE`, `PGUSER`, `PGPASSWORD`; opcionalmente `DATABASE_URL`, `DATABASE_SSL`, `AUTH_TOKEN` e `PORT` |

Para produção, use credenciais próprias, altere `AUTH_TOKEN`, habilite TLS no proxy reverso e não utilize a senha inicial de demonstração.
