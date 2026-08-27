# Requisitos funcionais

- **RF01 — Autenticação:** permitir o acesso do administrador por e-mail e senha e informar o motivo em caso de falha.
- **RF02 — Sessão:** exibir o nome do usuário autenticado e permitir logout.
- **RF03 — Clientes:** cadastrar, listar, editar e excluir clientes.
- **RF04 — Busca:** filtrar clientes por nome ou documento.
- **RF05 — Validação de clientes:** destacar os campos obrigatórios antes do envio.
- **RF06 — Consultores:** listar dinamicamente os consultores cadastrados no banco, agrupados pela área de atendimento.
- **RF07 — Agendamentos:** cadastrar, listar, editar e excluir agendamentos com cliente, data, hora e consultor.
- **RF08 — Histórico:** identificar em cada registro a data, a hora, o cliente, a área e o consultor.
- **RF09 — Conflito:** impedir dois agendamentos para o mesmo consultor, data e hora e apresentar um alerta ao usuário.
- **RF10 — Persistência:** consumir todos os dados operacionais por meio da API REST e persistir no PostgreSQL.
